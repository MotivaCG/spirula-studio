#pragma once

#include "generated/slang.cuh"

struct DiffPair_float_0
{
    float primal_0;
    float differential_0;
};

inline __device__ void _d_min_0(DiffPair_float_0 * dpx_0, DiffPair_float_0 * dpy_0, float dOut_0)
{
    DiffPair_float_0 _S1 = *dpx_0;
    float _S2;
    if(((*dpx_0).primal_0) < ((*dpy_0).primal_0))
    {
        _S2 = dOut_0;
    }
    else
    {
        if(((*dpx_0).primal_0) > ((*dpy_0).primal_0))
        {
            _S2 = 0.0f;
        }
        else
        {
            _S2 = 0.5f * dOut_0;
        }
    }
    dpx_0->primal_0 = _S1.primal_0;
    dpx_0->differential_0 = _S2;
    DiffPair_float_0 _S3 = *dpy_0;
    if(((*dpy_0).primal_0) < (_S1.primal_0))
    {
        _S2 = dOut_0;
    }
    else
    {
        if(((*dpy_0).primal_0) > ((*dpx_0).primal_0))
        {
            _S2 = 0.0f;
        }
        else
        {
            _S2 = 0.5f * dOut_0;
        }
    }
    dpy_0->primal_0 = _S3.primal_0;
    dpy_0->differential_0 = _S2;
    return;
}

inline __device__ void _d_max_0(DiffPair_float_0 * dpx_1, DiffPair_float_0 * dpy_1, float dOut_1)
{
    DiffPair_float_0 _S4 = *dpx_1;
    float _S5;
    if(((*dpx_1).primal_0) > ((*dpy_1).primal_0))
    {
        _S5 = dOut_1;
    }
    else
    {
        if(((*dpx_1).primal_0) < ((*dpy_1).primal_0))
        {
            _S5 = 0.0f;
        }
        else
        {
            _S5 = 0.5f * dOut_1;
        }
    }
    dpx_1->primal_0 = _S4.primal_0;
    dpx_1->differential_0 = _S5;
    DiffPair_float_0 _S6 = *dpy_1;
    if(((*dpy_1).primal_0) > (_S4.primal_0))
    {
        _S5 = dOut_1;
    }
    else
    {
        if(((*dpy_1).primal_0) < ((*dpx_1).primal_0))
        {
            _S5 = 0.0f;
        }
        else
        {
            _S5 = 0.5f * dOut_1;
        }
    }
    dpy_1->primal_0 = _S6.primal_0;
    dpy_1->differential_0 = _S5;
    return;
}

inline __device__ void _d_clamp_0(DiffPair_float_0 * dpx_2, DiffPair_float_0 * dpMin_0, DiffPair_float_0 * dpMax_0, float dOut_2)
{
    DiffPair_float_0 _S7 = *dpx_2;
    bool _S8;
    if(((*dpx_2).primal_0) >= ((*dpMin_0).primal_0))
    {
        _S8 = ((*dpx_2).primal_0) <= ((*dpMax_0).primal_0);
    }
    else
    {
        _S8 = false;
    }
    float _S9;
    if(_S8)
    {
        _S9 = dOut_2;
    }
    else
    {
        _S9 = 0.0f;
    }
    dpx_2->primal_0 = _S7.primal_0;
    dpx_2->differential_0 = _S9;
    DiffPair_float_0 _S10 = *dpMin_0;
    if((_S7.primal_0) < ((*dpMin_0).primal_0))
    {
        _S9 = dOut_2;
    }
    else
    {
        _S9 = 0.0f;
    }
    dpMin_0->primal_0 = _S10.primal_0;
    dpMin_0->differential_0 = _S9;
    DiffPair_float_0 _S11 = *dpMax_0;
    if(((*dpx_2).primal_0) > ((*dpMax_0).primal_0))
    {
        _S9 = dOut_2;
    }
    else
    {
        _S9 = 0.0f;
    }
    dpMax_0->primal_0 = _S11.primal_0;
    dpMax_0->differential_0 = _S9;
    return;
}

inline __device__ float clamp_0(float x_0, float minBound_0, float maxBound_0)
{
    return (F32_min(((F32_max((x_0), (minBound_0)))), (maxBound_0)));
}

inline __device__ void _d_lerp_0(DiffPair_float_0 * dpx_3, DiffPair_float_0 * dpy_2, DiffPair_float_0 * dps_0, float dOut_3)
{
    float _S12 = (1.0f - (*dps_0).primal_0) * dOut_3;
    dpx_3->primal_0 = (*dpx_3).primal_0;
    dpx_3->differential_0 = _S12;
    DiffPair_float_0 _S13 = *dpy_2;
    float _S14 = (*dps_0).primal_0 * dOut_3;
    dpy_2->primal_0 = (*dpy_2).primal_0;
    dpy_2->differential_0 = _S14;
    float _S15 = (_S13.primal_0 - (*dpx_3).primal_0) * dOut_3;
    dps_0->primal_0 = _S13.primal_0;
    dps_0->differential_0 = _S15;
    return;
}

inline __device__ float lerp_0(float x_1, float y_0, float s_0)
{
    return x_1 + (y_0 - x_1) * s_0;
}

struct DiffPair_vectorx3Cfloatx2C3x3E_0
{
    float3  primal_0;
    float3  differential_0;
};

inline __device__ void _d_dot_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_4, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpy_3, float dOut_4)
{
    float3  x_d_result_0;
    *&((&x_d_result_0)->x) = (*dpy_3).primal_0.x * dOut_4;
    float3  y_d_result_0;
    *&((&y_d_result_0)->x) = (*dpx_4).primal_0.x * dOut_4;
    *&((&x_d_result_0)->y) = (*dpy_3).primal_0.y * dOut_4;
    *&((&y_d_result_0)->y) = (*dpx_4).primal_0.y * dOut_4;
    *&((&x_d_result_0)->z) = (*dpy_3).primal_0.z * dOut_4;
    *&((&y_d_result_0)->z) = (*dpx_4).primal_0.z * dOut_4;
    dpx_4->primal_0 = (*dpx_4).primal_0;
    dpx_4->differential_0 = x_d_result_0;
    dpy_3->primal_0 = (*dpy_3).primal_0;
    dpy_3->differential_0 = y_d_result_0;
    return;
}

inline __device__ float dot_0(float3  x_2, float3  y_1)
{
    int i_0 = int(0);
    float result_0 = 0.0f;
    for(;;)
    {
        if(i_0 < int(3))
        {
        }
        else
        {
            break;
        }
        float result_1 = result_0 + _slang_vector_get_element(x_2, i_0) * _slang_vector_get_element(y_1, i_0);
        i_0 = i_0 + int(1);
        result_0 = result_1;
    }
    return result_0;
}

inline __device__ void _d_abs_0(DiffPair_float_0 * dpx_5, float dOut_5)
{
    float _S16 = _slang_select(((*dpx_5).primal_0) > 0.0f, 1.0f,_slang_select(((*dpx_5).primal_0) == 0.0f, 0.0f,-1.0f)) * dOut_5;
    dpx_5->primal_0 = (*dpx_5).primal_0;
    dpx_5->differential_0 = _S16;
    return;
}

inline __device__ void _d_abs_vector_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_6, float3  dOut_6)
{
    float3  _S17 = _slang_select(((*dpx_6).primal_0) > make_float3 (0.0f), make_float3 (1.0f),_slang_select(((*dpx_6).primal_0) == make_float3 (0.0f), make_float3 (0.0f),make_float3 (-1.0f))) * dOut_6;
    dpx_6->primal_0 = (*dpx_6).primal_0;
    dpx_6->differential_0 = _S17;
    return;
}

inline __device__ float3  abs_0(float3  x_3)
{
    float3  result_2;
    int i_1 = int(0);
    for(;;)
    {
        if(i_1 < int(3))
        {
        }
        else
        {
            break;
        }
        *_slang_vector_get_element_ptr(&result_2, i_1) = (F32_abs((_slang_vector_get_element(x_3, i_1))));
        i_1 = i_1 + int(1);
    }
    return result_2;
}

inline __device__ void _d_sqrt_0(DiffPair_float_0 * dpx_7, float dOut_7)
{
    float _S18 = 0.5f / (F32_sqrt(((F32_max((1.00000001168609742e-07f), ((*dpx_7).primal_0)))))) * dOut_7;
    dpx_7->primal_0 = (*dpx_7).primal_0;
    dpx_7->differential_0 = _S18;
    return;
}

inline __device__ void _d_rsqrt_0(DiffPair_float_0 * dpx_8, float dOut_8)
{
    float _S19 = -0.5f / ((*dpx_8).primal_0 * (F32_sqrt(((*dpx_8).primal_0)))) * dOut_8;
    dpx_8->primal_0 = (*dpx_8).primal_0;
    dpx_8->differential_0 = _S19;
    return;
}

inline __device__ void _d_log_0(DiffPair_float_0 * dpx_9, float dOut_9)
{
    float _S20 = 1.0f / (*dpx_9).primal_0 * dOut_9;
    dpx_9->primal_0 = (*dpx_9).primal_0;
    dpx_9->differential_0 = _S20;
    return;
}

inline __device__ void per_pixel_losses(float3  render_rgb_0, float3  ref_rgb_0, float render_depth_0, float ref_depth_0, float3  render_normal_0, float3  depth_normal_0, float3  ref_normal_0, float render_Ts_0, float3  rgb_dist_0, float depth_dist_0, float3  normal_dist_0, float median_depth_0, float3  median_normal_0, bool ref_alpha_0, bool rgb_mask_0, bool has_mask_0, bool alpha_mask_0, float saturation_threshold_0, float clip_cover_0, FixedArray<float, 20>  weights_0, FixedArray<float, 33>  * _S21)
{
    bool _S22;
    bool _S23;
    bool _S24;
    FixedArray<float, 33>  losses_0;
    bool mask_0;
    if(has_mask_0)
    {
        mask_0 = rgb_mask_0;
    }
    else
    {
        mask_0 = true;
    }
    bool keep_0;
    if(has_mask_0)
    {
        keep_0 = ref_alpha_0;
    }
    else
    {
        keep_0 = true;
    }
    bool _S25 = saturation_threshold_0 > 0.0f;
    float3  _S26;
    if(_S25)
    {
        float ring_0 = lerp_0(1.0f, 0.05000000074505806f, clamp_0((clip_cover_0 - 0.0020000000949949f) / 0.01799999922513962f, 0.0f, 1.0f));
        float3  over_0 = render_rgb_0 - ref_rgb_0;
        float _S27;
        if((over_0.x) <= 0.0f)
        {
            _S27 = 1.0f;
        }
        else
        {
            if((ref_rgb_0.x) >= saturation_threshold_0)
            {
                _S27 = 0.0f;
            }
            else
            {
                _S27 = ring_0;
            }
        }
        float _S28;
        if((over_0.y) <= 0.0f)
        {
            _S28 = 1.0f;
        }
        else
        {
            if((ref_rgb_0.y) >= saturation_threshold_0)
            {
                _S28 = 0.0f;
            }
            else
            {
                _S28 = ring_0;
            }
        }
        float _S29;
        if((over_0.z) <= 0.0f)
        {
            _S29 = 1.0f;
        }
        else
        {
            if((ref_rgb_0.z) >= saturation_threshold_0)
            {
                _S29 = 0.0f;
            }
            else
            {
                _S29 = ring_0;
            }
        }
        float3  _S30 = ref_rgb_0 + over_0 * make_float3 (_S27, _S28, _S29);
        _S26 = _S30;
    }
    else
    {
        _S26 = render_rgb_0;
    }
    bool normal_mask_0;
    if(_S25)
    {
        normal_mask_0 = (F32_min(((F32_min((_S26.x), (_S26.y)))), (_S26.z))) > saturation_threshold_0;
    }
    else
    {
        normal_mask_0 = false;
    }
    if(normal_mask_0)
    {
        normal_mask_0 = (F32_min(((F32_min((ref_rgb_0.x), (ref_rgb_0.y)))), (ref_rgb_0.z))) > saturation_threshold_0;
    }
    else
    {
        normal_mask_0 = false;
    }
    if(normal_mask_0)
    {
        mask_0 = false;
    }
    bool depth_mask_0 = ref_depth_0 != 0.0f;
    if((ref_normal_0.x + ref_normal_0.y + ref_normal_0.z) > -2.36599993705749512f)
    {
        normal_mask_0 = (dot_0(ref_normal_0, ref_normal_0)) > 0.25f;
    }
    else
    {
        normal_mask_0 = false;
    }
    float _S31 = _S26.x;
    float _S32 = _S26.y;
    float _S33 = _S26.z;
    float _S34 = ref_rgb_0.x;
    float _S35 = ref_rgb_0.y;
    float _S36 = ref_rgb_0.z;
    float Y_0 = 0.29899999499320984f * _S34 + 0.58700001239776611f * _S35 + 0.11400000005960464f * _S36;
    float dY_0 = 0.29899999499320984f * _S31 + 0.58700001239776611f * _S32 + 0.11400000005960464f * _S33 - Y_0;
    float dU_0 = -0.14712999761104584f * _S31 - 0.28885999321937561f * _S32 + 0.43599998950958252f * _S33 - (-0.14712999761104584f * _S34 - 0.28885999321937561f * _S35 + 0.43599998950958252f * _S36);
    float dV_0 = 0.61500000953674316f * _S31 - 0.51498997211456299f * _S32 - 0.10001000016927719f * _S33 - (0.61500000953674316f * _S34 - 0.51498997211456299f * _S35 - 0.10001000016927719f * _S36);
    float _S37 = float(mask_0);
    float _S38 = _S37 * (1.0f + weights_0[int(19)] * clamp_0(1.0f - Y_0, 0.0f, 1.0f));
    float3  _S39 = ref_rgb_0 - _S26;
    float3  _S40 = abs_0(_S39);
    float _S41 = dot_0(_S39, _S39) * 0.3333333432674408f;
    losses_0[int(0)] = _S38 * (weights_0[int(0)] * ((_S40.x + _S40.y + _S40.z) * 0.3333333432674408f) + weights_0[int(1)] * _S41 + weights_0[int(2)] * (F32_abs((dY_0))) + weights_0[int(3)] * dY_0 * dY_0 + weights_0[int(4)] * dU_0 * dU_0 + weights_0[int(5)] * dV_0 * dV_0);
    losses_0[int(1)] = _S37 * clamp_0(_S41, 0.0f, 1.0f);
    bool mean_median_mask_0;
    if(mask_0)
    {
        mean_median_mask_0 = keep_0;
    }
    else
    {
        mean_median_mask_0 = false;
    }
    float _S42 = float(depth_mask_0 & mean_median_mask_0);
    float _S43 = _S42 * (F32_max((render_depth_0), (0.00009999999747379f)));
    float _S44 = _S42 * (F32_max((ref_depth_0), (0.00009999999747379f)));
    losses_0[int(2)] = _S43;
    losses_0[int(3)] = _S44;
    losses_0[int(4)] = _S43 * _S43;
    losses_0[int(5)] = _S44 * _S44;
    losses_0[int(6)] = _S43 * _S44;
    if(mask_0)
    {
    }
    else
    {
        keep_0 = false;
    }
    bool _S45 = normal_mask_0 & keep_0;
    for(;;)
    {
        float norm2_0 = dot_0(render_normal_0, render_normal_0);
        bool _S46 = norm2_0 == 0.0f;
        _S22 = _S46;
        if(_S46)
        {
            _S26 = make_float3 (0.0f);
            break;
        }
        _S26 = render_normal_0 * make_float3 ((F32_rsqrt((norm2_0))));
        break;
    }
    float3  _S47;
    bool _S48 = !_S22;
    for(;;)
    {
        float norm2_1 = dot_0(depth_normal_0, depth_normal_0);
        bool _S49 = norm2_1 == 0.0f;
        _S23 = _S49;
        if(_S49)
        {
            _S47 = make_float3 (0.0f);
            break;
        }
        _S47 = depth_normal_0 * make_float3 ((F32_rsqrt((norm2_1))));
        break;
    }
    float3  _S50;
    bool _S51 = !_S23;
    for(;;)
    {
        float norm2_2 = dot_0(ref_normal_0, ref_normal_0);
        if(norm2_2 == 0.0f)
        {
            _S50 = make_float3 (0.0f);
            normal_mask_0 = false;
            break;
        }
        _S50 = ref_normal_0 * make_float3 ((F32_rsqrt((norm2_2))));
        normal_mask_0 = _S45;
        break;
    }
    float3  _S52;
    float _S53 = float(_S48 & normal_mask_0);
    float cos_sim_loss_0 = 0.5f - 0.5f * dot_0(_S26, _S50);
    losses_0[int(7)] = weights_0[int(7)] * _S53 * (cos_sim_loss_0 + (F32_sqrt(((F32_max((cos_sim_loss_0), (9.999999960041972e-13f)))))));
    float _S54 = float(_S51 & normal_mask_0);
    float cos_sim_loss_1 = 0.5f - 0.5f * dot_0(_S47, _S50);
    losses_0[int(8)] = weights_0[int(7)] * _S54 * (cos_sim_loss_1 + (F32_sqrt(((F32_max((cos_sim_loss_1), (9.999999960041972e-13f)))))));
    float _S55 = float((_S48 & _S51) & mask_0);
    float cos_sim_loss_2 = 0.5f - 0.5f * dot_0(_S26, _S47);
    losses_0[int(11)] = weights_0[int(10)] * _S55 * (cos_sim_loss_2 + (F32_sqrt(((F32_max((cos_sim_loss_2), (9.999999960041972e-13f)))))));
    for(;;)
    {
        float norm2_3 = dot_0(median_normal_0, median_normal_0);
        bool _S56 = norm2_3 == 0.0f;
        _S24 = _S56;
        if(_S56)
        {
            _S52 = make_float3 (0.0f);
            break;
        }
        _S52 = median_normal_0 * make_float3 ((F32_rsqrt((norm2_3))));
        break;
    }
    bool _S57 = !_S24;
    if(mask_0)
    {
        keep_0 = render_depth_0 > 1.00000001335143196e-10f;
    }
    else
    {
        keep_0 = false;
    }
    if(keep_0)
    {
        mean_median_mask_0 = median_depth_0 > 1.00000001335143196e-10f;
    }
    else
    {
        mean_median_mask_0 = false;
    }
    float _S58 = float(mean_median_mask_0);
    losses_0[int(16)] = weights_0[int(15)] * _S58 * (F32_abs(((F32_log(((F32_max((render_depth_0), (1.00000001335143196e-10f)))))) - (F32_log(((F32_max((median_depth_0), (1.00000001335143196e-10f)))))))));
    float _S59 = float((_S57 & _S51) & mask_0);
    float cos_sim_loss_3 = 0.5f - 0.5f * dot_0(_S52, _S47);
    losses_0[int(17)] = weights_0[int(16)] * _S59 * (cos_sim_loss_3 + (F32_sqrt(((F32_max((cos_sim_loss_3), (9.999999960041972e-13f)))))));
    float _S60 = float(_S57 & normal_mask_0);
    float cos_sim_loss_4 = 0.5f - 0.5f * dot_0(_S52, _S50);
    losses_0[int(18)] = weights_0[int(17)] * _S60 * (cos_sim_loss_4 + (F32_sqrt(((F32_max((cos_sim_loss_4), (9.999999960041972e-13f)))))));
    float _S61 = float((_S57 & _S48) & mask_0);
    float cos_sim_loss_5 = 0.5f - 0.5f * dot_0(_S52, _S26);
    losses_0[int(19)] = weights_0[int(18)] * _S61 * (cos_sim_loss_5 + (F32_sqrt(((F32_max((cos_sim_loss_5), (9.999999960041972e-13f)))))));
    float render_alpha_0 = clamp_0(1.0f - render_Ts_0, 0.0f, 1.0f);
    float _S62 = float(alpha_mask_0);
    float _S63 = float(ref_alpha_0);
    float _S64 = (F32_max((render_alpha_0), (_S63)));
    losses_0[int(9)] = weights_0[int(8)] * _S62 * - lerp_0((F32_log(((F32_max((1.0f - _S64), (9.99999997475242708e-07f)))))), (F32_log(((F32_max((_S64), (9.99999997475242708e-07f)))))), _S63);
    float _S65 = 1.0f - render_alpha_0;
    float _S66 = 1.0f - _S63;
    float _S67 = (F32_max((_S65), (_S66)));
    losses_0[int(10)] = weights_0[int(9)] * _S62 * - lerp_0((F32_log(((F32_max((1.0f - _S67), (9.99999997475242708e-07f)))))), (F32_log(((F32_max((_S67), (9.99999997475242708e-07f)))))), _S66);
    losses_0[int(12)] = weights_0[int(11)] * _S37 * 4.0f * render_alpha_0 * _S65;
    losses_0[int(13)] = weights_0[int(12)] * _S37 * ((rgb_dist_0.x + rgb_dist_0.y + rgb_dist_0.z) * 0.3333333432674408f);
    losses_0[int(14)] = weights_0[int(13)] * _S37 * depth_dist_0;
    losses_0[int(15)] = weights_0[int(14)] * _S37 * ((normal_dist_0.x + normal_dist_0.y + normal_dist_0.z) * 0.3333333432674408f);
    losses_0[int(20)] = 1.0f;
    losses_0[int(21)] = _S37;
    losses_0[int(22)] = _S42;
    losses_0[int(23)] = _S53;
    losses_0[int(24)] = _S54;
    losses_0[int(25)] = _S55;
    if(alpha_mask_0)
    {
        mask_0 = !ref_alpha_0;
    }
    else
    {
        mask_0 = false;
    }
    losses_0[int(26)] = float(mask_0);
    if(alpha_mask_0)
    {
        mask_0 = ref_alpha_0;
    }
    else
    {
        mask_0 = false;
    }
    losses_0[int(27)] = float(mask_0);
    losses_0[int(28)] = _S58;
    losses_0[int(29)] = _S59;
    losses_0[int(30)] = _S60;
    losses_0[int(31)] = _S61;
    losses_0[int(32)] = _S38;
    *_S21 = losses_0;
    return;
}

inline __device__ float s_primal_ctx_clamp_0(float _S68, float _S69, float _S70)
{
    return clamp_0(_S68, _S69, _S70);
}

inline __device__ float s_primal_ctx_lerp_0(float _S71, float _S72, float _S73)
{
    return lerp_0(_S71, _S72, _S73);
}

inline __device__ float s_primal_ctx_dot_0(float3  _S74, float3  _S75)
{
    return dot_0(_S74, _S75);
}

inline __device__ float s_primal_ctx_rsqrt_0(float _S76)
{
    return (F32_rsqrt((_S76)));
}

inline __device__ float s_primal_ctx_log_0(float _S77)
{
    return (F32_log((_S77)));
}

inline __device__ void s_bwd_prop_lerp_0(DiffPair_float_0 * _S78, DiffPair_float_0 * _S79, DiffPair_float_0 * _S80, float _S81)
{
    _d_lerp_0(_S78, _S79, _S80, _S81);
    return;
}

inline __device__ void s_bwd_prop_log_0(DiffPair_float_0 * _S82, float _S83)
{
    _d_log_0(_S82, _S83);
    return;
}

inline __device__ void s_bwd_prop_clamp_0(DiffPair_float_0 * _S84, DiffPair_float_0 * _S85, DiffPair_float_0 * _S86, float _S87)
{
    _d_clamp_0(_S84, _S85, _S86, _S87);
    return;
}

inline __device__ void s_bwd_prop_sqrt_0(DiffPair_float_0 * _S88, float _S89)
{
    _d_sqrt_0(_S88, _S89);
    return;
}

inline __device__ void s_bwd_prop_dot_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S90, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S91, float _S92)
{
    _d_dot_0(_S90, _S91, _S92);
    return;
}

inline __device__ void s_bwd_prop_abs_0(DiffPair_float_0 * _S93, float _S94)
{
    _d_abs_0(_S93, _S94);
    return;
}

inline __device__ void s_bwd_prop_rsqrt_0(DiffPair_float_0 * _S95, float _S96)
{
    _d_rsqrt_0(_S95, _S96);
    return;
}

inline __device__ void s_bwd_prop_abs_1(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S97, float3  _S98)
{
    _d_abs_vector_0(_S97, _S98);
    return;
}

inline __device__ void s_bwd_prop_per_pixel_losses_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dprender_rgb_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpref_rgb_0, DiffPair_float_0 * dprender_depth_0, DiffPair_float_0 * dpref_depth_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dprender_normal_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpdepth_normal_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpref_normal_0, DiffPair_float_0 * dprender_Ts_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dprgb_dist_0, DiffPair_float_0 * dpdepth_dist_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpnormal_dist_0, DiffPair_float_0 * dpmedian_depth_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpmedian_normal_0, bool ref_alpha_1, bool rgb_mask_1, bool has_mask_1, bool alpha_mask_1, float saturation_threshold_1, float clip_cover_1, FixedArray<float, 20>  * weights_1, FixedArray<float, 33>  * _s_dOut_0)
{
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S99 = *dprender_rgb_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S100 = *dpref_rgb_0;
    DiffPair_float_0 _S101 = *dprender_depth_0;
    DiffPair_float_0 _S102 = *dpref_depth_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S103 = *dprender_normal_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S104 = *dpdepth_normal_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S105 = *dpref_normal_0;
    DiffPair_float_0 _S106 = *dprender_Ts_0;
    DiffPair_float_0 _S107 = *dpmedian_depth_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S108 = *dpmedian_normal_0;
    float3  _S109 = make_float3 (0.0f);
    bool mask_1;
    if(has_mask_1)
    {
        mask_1 = rgb_mask_1;
    }
    else
    {
        mask_1 = true;
    }
    bool keep_1;
    if(has_mask_1)
    {
        keep_1 = ref_alpha_1;
    }
    else
    {
        keep_1 = true;
    }
    bool _S110 = saturation_threshold_1 > 0.0f;
    float _S111;
    float _S112;
    float _S113;
    float3  _S114;
    float3  _S115;
    if(_S110)
    {
        float _S116 = s_primal_ctx_lerp_0(1.0f, 0.05000000074505806f, s_primal_ctx_clamp_0((clip_cover_1 - 0.0020000000949949f) / 0.01799999922513962f, 0.0f, 1.0f));
        float3  over_1 = _S99.primal_0 - _S100.primal_0;
        if((over_1.x) <= 0.0f)
        {
            _S111 = 1.0f;
        }
        else
        {
            if((_S100.primal_0.x) >= saturation_threshold_1)
            {
                _S111 = 0.0f;
            }
            else
            {
                _S111 = _S116;
            }
        }
        if((over_1.y) <= 0.0f)
        {
            _S112 = 1.0f;
        }
        else
        {
            if((_S100.primal_0.y) >= saturation_threshold_1)
            {
                _S112 = 0.0f;
            }
            else
            {
                _S112 = _S116;
            }
        }
        if((over_1.z) <= 0.0f)
        {
            _S113 = 1.0f;
        }
        else
        {
            if((_S100.primal_0.z) >= saturation_threshold_1)
            {
                _S113 = 0.0f;
            }
            else
            {
                _S113 = _S116;
            }
        }
        float3  keep_2 = make_float3 (_S111, _S112, _S113);
        float3  _S117 = _S100.primal_0 + over_1 * keep_2;
        _S114 = _S117;
        _S115 = keep_2;
    }
    else
    {
        _S114 = _S99.primal_0;
        _S115 = _S109;
    }
    bool _S118;
    float _S119;
    if(_S110)
    {
        float _S120 = _S114.x;
        float _S121 = _S114.y;
        float _S122 = (F32_min((_S120), (_S121)));
        float _S123 = _S114.z;
        _S118 = (F32_min((_S122), (_S123))) > saturation_threshold_1;
        _S111 = _S122;
        _S112 = _S123;
        _S113 = _S120;
        _S119 = _S121;
    }
    else
    {
        _S118 = false;
        _S111 = 0.0f;
        _S112 = 0.0f;
        _S113 = 0.0f;
        _S119 = 0.0f;
    }
    bool normal_mask_1;
    float _S124;
    float _S125;
    float _S126;
    float _S127;
    if(_S118)
    {
        float _S128 = _S100.primal_0.x;
        float _S129 = _S100.primal_0.y;
        float _S130 = (F32_min((_S128), (_S129)));
        float _S131 = _S100.primal_0.z;
        normal_mask_1 = (F32_min((_S130), (_S131))) > saturation_threshold_1;
        _S124 = _S130;
        _S125 = _S131;
        _S126 = _S128;
        _S127 = _S129;
    }
    else
    {
        normal_mask_1 = false;
        _S124 = 0.0f;
        _S125 = 0.0f;
        _S126 = 0.0f;
        _S127 = 0.0f;
    }
    if(normal_mask_1)
    {
        mask_1 = false;
    }
    bool depth_mask_1 = (_S102.primal_0) != 0.0f;
    bool _S132 = (_S105.primal_0.x + _S105.primal_0.y + _S105.primal_0.z) > -2.36599993705749512f;
    if(_S132)
    {
        normal_mask_1 = (s_primal_ctx_dot_0(_S105.primal_0, _S105.primal_0)) > 0.25f;
    }
    else
    {
        normal_mask_1 = false;
    }
    float _S133 = _S114.x;
    float _S134 = _S114.y;
    float _S135 = _S114.z;
    float _S136 = _S100.primal_0.x;
    float _S137 = _S100.primal_0.y;
    float _S138 = _S100.primal_0.z;
    float Y_1 = 0.29899999499320984f * _S136 + 0.58700001239776611f * _S137 + 0.11400000005960464f * _S138;
    float dY_1 = 0.29899999499320984f * _S133 + 0.58700001239776611f * _S134 + 0.11400000005960464f * _S135 - Y_1;
    float dU_1 = -0.14712999761104584f * _S133 - 0.28885999321937561f * _S134 + 0.43599998950958252f * _S135 - (-0.14712999761104584f * _S136 - 0.28885999321937561f * _S137 + 0.43599998950958252f * _S138);
    float dV_1 = 0.61500000953674316f * _S133 - 0.51498997211456299f * _S134 - 0.10001000016927719f * _S135 - (0.61500000953674316f * _S136 - 0.51498997211456299f * _S137 - 0.10001000016927719f * _S138);
    float _S139 = float(mask_1);
    float _S140 = _S139 * (1.0f + (*weights_1)[int(19)] * s_primal_ctx_clamp_0(1.0f - Y_1, 0.0f, 1.0f));
    float _S141 = (*weights_1)[int(0)];
    float3  _S142 = _S100.primal_0 - _S114;
    float _S143 = (*weights_1)[int(1)];
    float _S144 = s_primal_ctx_dot_0(_S142, _S142) * 0.3333333432674408f;
    float _S145 = (*weights_1)[int(2)];
    float _S146 = (*weights_1)[int(3)];
    float _S147 = (*weights_1)[int(3)] * dY_1;
    float _S148 = (*weights_1)[int(4)];
    float _S149 = (*weights_1)[int(4)] * dU_1;
    float _S150 = (*weights_1)[int(5)];
    float _S151 = (*weights_1)[int(5)] * dV_1;
    bool mean_median_mask_1;
    if(mask_1)
    {
        mean_median_mask_1 = keep_1;
    }
    else
    {
        mean_median_mask_1 = false;
    }
    float _S152 = float(depth_mask_1 & mean_median_mask_1);
    float _S153 = _S152 * (F32_max((_S101.primal_0), (0.00009999999747379f)));
    float _S154 = _S152 * (F32_max((_S102.primal_0), (0.00009999999747379f)));
    if(mask_1)
    {
    }
    else
    {
        keep_1 = false;
    }
    bool _S155 = normal_mask_1 & keep_1;
    float _S156 = s_primal_ctx_dot_0(_S103.primal_0, _S103.primal_0);
    bool _S157 = _S156 == 0.0f;
    if(_S157)
    {
        _S114 = make_float3 (0.0f);
    }
    bool _S158 = !_S157;
    float3  _S159;
    if(_S158)
    {
        float _S160 = s_primal_ctx_rsqrt_0(_S156);
        float3  _S161 = make_float3 (_S160);
        _S114 = _S103.primal_0 * make_float3 (_S160);
        _S159 = _S161;
    }
    else
    {
        _S159 = _S109;
    }
    float _S162 = s_primal_ctx_dot_0(_S104.primal_0, _S104.primal_0);
    bool _S163 = _S162 == 0.0f;
    float3  _S164;
    if(_S163)
    {
        _S164 = make_float3 (0.0f);
    }
    bool _S165 = !_S163;
    float3  _S166;
    if(_S165)
    {
        float _S167 = s_primal_ctx_rsqrt_0(_S162);
        float3  _S168 = make_float3 (_S167);
        _S164 = _S104.primal_0 * make_float3 (_S167);
        _S166 = _S168;
    }
    else
    {
        _S166 = _S109;
    }
    float _S169 = s_primal_ctx_dot_0(_S105.primal_0, _S105.primal_0);
    bool _S170 = _S169 == 0.0f;
    float3  _S171;
    if(_S170)
    {
        float3  _S172 = make_float3 (0.0f);
        normal_mask_1 = false;
        _S171 = _S172;
    }
    else
    {
        normal_mask_1 = _S155;
    }
    bool _S173 = !_S170;
    float3  _S174;
    if(_S173)
    {
        float _S175 = s_primal_ctx_rsqrt_0(_S169);
        float3  _S176 = make_float3 (_S175);
        _S171 = _S105.primal_0 * make_float3 (_S175);
        _S174 = _S176;
    }
    else
    {
        _S174 = _S109;
    }
    float _S177 = (*weights_1)[int(7)] * float(_S158 & normal_mask_1);
    float cos_sim_loss_6 = 0.5f - 0.5f * s_primal_ctx_dot_0(_S114, _S171);
    float _S178 = (F32_max((cos_sim_loss_6), (9.999999960041972e-13f)));
    float _S179 = (*weights_1)[int(7)] * float(_S165 & normal_mask_1);
    float cos_sim_loss_7 = 0.5f - 0.5f * s_primal_ctx_dot_0(_S164, _S171);
    float _S180 = (F32_max((cos_sim_loss_7), (9.999999960041972e-13f)));
    float _S181 = (*weights_1)[int(10)] * float((_S158 & _S165) & mask_1);
    float cos_sim_loss_8 = 0.5f - 0.5f * s_primal_ctx_dot_0(_S114, _S164);
    float _S182 = (F32_max((cos_sim_loss_8), (9.999999960041972e-13f)));
    float _S183 = s_primal_ctx_dot_0(_S108.primal_0, _S108.primal_0);
    bool _S184 = _S183 == 0.0f;
    float3  _S185;
    if(_S184)
    {
        _S185 = make_float3 (0.0f);
    }
    bool _S186 = !_S184;
    float3  _S187;
    if(_S186)
    {
        float _S188 = s_primal_ctx_rsqrt_0(_S183);
        float3  _S189 = make_float3 (_S188);
        _S185 = _S108.primal_0 * make_float3 (_S188);
        _S187 = _S189;
    }
    else
    {
        _S187 = _S109;
    }
    if(mask_1)
    {
        keep_1 = (_S101.primal_0) > 1.00000001335143196e-10f;
    }
    else
    {
        keep_1 = false;
    }
    if(keep_1)
    {
        mean_median_mask_1 = (_S107.primal_0) > 1.00000001335143196e-10f;
    }
    else
    {
        mean_median_mask_1 = false;
    }
    float _S190 = (*weights_1)[int(15)] * float(mean_median_mask_1);
    float _S191 = (F32_max((_S101.primal_0), (1.00000001335143196e-10f)));
    float _S192 = (F32_max((_S107.primal_0), (1.00000001335143196e-10f)));
    float _S193 = s_primal_ctx_log_0(_S191) - s_primal_ctx_log_0(_S192);
    float _S194 = (*weights_1)[int(16)] * float((_S186 & _S165) & mask_1);
    float cos_sim_loss_9 = 0.5f - 0.5f * s_primal_ctx_dot_0(_S185, _S164);
    float _S195 = (F32_max((cos_sim_loss_9), (9.999999960041972e-13f)));
    float _S196 = (*weights_1)[int(17)] * float(_S186 & normal_mask_1);
    float cos_sim_loss_10 = 0.5f - 0.5f * s_primal_ctx_dot_0(_S185, _S171);
    float _S197 = (F32_max((cos_sim_loss_10), (9.999999960041972e-13f)));
    float _S198 = (*weights_1)[int(18)] * float((_S186 & _S158) & mask_1);
    float cos_sim_loss_11 = 0.5f - 0.5f * s_primal_ctx_dot_0(_S185, _S114);
    float _S199 = (F32_max((cos_sim_loss_11), (9.999999960041972e-13f)));
    float _S200 = 1.0f - _S106.primal_0;
    float _S201 = s_primal_ctx_clamp_0(_S200, 0.0f, 1.0f);
    float _S202 = float(alpha_mask_1);
    float _S203 = (*weights_1)[int(8)] * _S202;
    float _S204 = float(ref_alpha_1);
    float _S205 = (F32_max((_S201), (_S204)));
    float _S206 = 1.0f - _S205;
    float _S207 = (F32_max((_S206), (9.99999997475242708e-07f)));
    float _S208 = s_primal_ctx_log_0(_S207);
    float _S209 = (F32_max((_S205), (9.99999997475242708e-07f)));
    float _S210 = s_primal_ctx_log_0(_S209);
    float _S211 = (*weights_1)[int(9)] * _S202;
    float _S212 = 1.0f - _S201;
    float _S213 = 1.0f - _S204;
    float _S214 = (F32_max((_S212), (_S213)));
    float _S215 = 1.0f - _S214;
    float _S216 = (F32_max((_S215), (9.99999997475242708e-07f)));
    float _S217 = s_primal_ctx_log_0(_S216);
    float _S218 = (F32_max((_S214), (9.99999997475242708e-07f)));
    float _S219 = s_primal_ctx_log_0(_S218);
    float _S220 = (*weights_1)[int(11)] * _S139 * 4.0f;
    float _S221 = _S220 * _S201;
    float _S222 = (*weights_1)[int(12)] * _S139;
    float _S223 = (*weights_1)[int(13)] * _S139;
    float _S224 = (*weights_1)[int(14)] * _S139;
    float _S225 = (*_s_dOut_0)[int(0)];
    float _S226 = (*_s_dOut_0)[int(1)];
    float _S227 = (*_s_dOut_0)[int(2)];
    float _S228 = (*_s_dOut_0)[int(3)];
    float _S229 = (*_s_dOut_0)[int(4)];
    float _S230 = (*_s_dOut_0)[int(5)];
    float _S231 = (*_s_dOut_0)[int(6)];
    float _S232 = (*_s_dOut_0)[int(7)];
    float _S233 = (*_s_dOut_0)[int(8)];
    float _S234 = (*_s_dOut_0)[int(11)];
    float _S235 = 0.3333333432674408f * (_S224 * (*_s_dOut_0)[int(15)]);
    float _S236 = _S223 * (*_s_dOut_0)[int(14)];
    float _S237 = 0.3333333432674408f * (_S222 * (*_s_dOut_0)[int(13)]);
    float _S238 = _S221 * (*_s_dOut_0)[int(12)];
    float _S239 = _S220 * (_S212 * (*_s_dOut_0)[int(12)]);
    float _S240 = - (_S211 * (*_s_dOut_0)[int(10)]);
    DiffPair_float_0 _S241;
    (&_S241)->primal_0 = _S217;
    (&_S241)->differential_0 = 0.0f;
    DiffPair_float_0 _S242;
    (&_S242)->primal_0 = _S219;
    (&_S242)->differential_0 = 0.0f;
    DiffPair_float_0 _S243;
    (&_S243)->primal_0 = _S213;
    (&_S243)->differential_0 = 0.0f;
    s_bwd_prop_lerp_0(&_S241, &_S242, &_S243, _S240);
    DiffPair_float_0 _S244;
    (&_S244)->primal_0 = _S218;
    (&_S244)->differential_0 = 0.0f;
    s_bwd_prop_log_0(&_S244, _S242.differential_0);
    DiffPair_float_0 _S245;
    (&_S245)->primal_0 = _S214;
    (&_S245)->differential_0 = 0.0f;
    DiffPair_float_0 _S246;
    (&_S246)->primal_0 = 9.99999997475242708e-07f;
    (&_S246)->differential_0 = 0.0f;
    _d_max_0(&_S245, &_S246, _S244.differential_0);
    DiffPair_float_0 _S247;
    (&_S247)->primal_0 = _S216;
    (&_S247)->differential_0 = 0.0f;
    s_bwd_prop_log_0(&_S247, _S241.differential_0);
    DiffPair_float_0 _S248;
    (&_S248)->primal_0 = _S215;
    (&_S248)->differential_0 = 0.0f;
    DiffPair_float_0 _S249;
    (&_S249)->primal_0 = 9.99999997475242708e-07f;
    (&_S249)->differential_0 = 0.0f;
    _d_max_0(&_S248, &_S249, _S247.differential_0);
    float _S250 = _S245.differential_0 + - _S248.differential_0;
    DiffPair_float_0 _S251;
    (&_S251)->primal_0 = _S212;
    (&_S251)->differential_0 = 0.0f;
    DiffPair_float_0 _S252;
    (&_S252)->primal_0 = _S213;
    (&_S252)->differential_0 = 0.0f;
    _d_max_0(&_S251, &_S252, _S250);
    float _S253 = - (_S238 + _S251.differential_0);
    float _S254 = - (_S203 * (*_s_dOut_0)[int(9)]);
    DiffPair_float_0 _S255;
    (&_S255)->primal_0 = _S208;
    (&_S255)->differential_0 = 0.0f;
    DiffPair_float_0 _S256;
    (&_S256)->primal_0 = _S210;
    (&_S256)->differential_0 = 0.0f;
    DiffPair_float_0 _S257;
    (&_S257)->primal_0 = _S204;
    (&_S257)->differential_0 = 0.0f;
    s_bwd_prop_lerp_0(&_S255, &_S256, &_S257, _S254);
    DiffPair_float_0 _S258;
    (&_S258)->primal_0 = _S209;
    (&_S258)->differential_0 = 0.0f;
    s_bwd_prop_log_0(&_S258, _S256.differential_0);
    DiffPair_float_0 _S259;
    (&_S259)->primal_0 = _S205;
    (&_S259)->differential_0 = 0.0f;
    DiffPair_float_0 _S260;
    (&_S260)->primal_0 = 9.99999997475242708e-07f;
    (&_S260)->differential_0 = 0.0f;
    _d_max_0(&_S259, &_S260, _S258.differential_0);
    DiffPair_float_0 _S261;
    (&_S261)->primal_0 = _S207;
    (&_S261)->differential_0 = 0.0f;
    s_bwd_prop_log_0(&_S261, _S255.differential_0);
    DiffPair_float_0 _S262;
    (&_S262)->primal_0 = _S206;
    (&_S262)->differential_0 = 0.0f;
    DiffPair_float_0 _S263;
    (&_S263)->primal_0 = 9.99999997475242708e-07f;
    (&_S263)->differential_0 = 0.0f;
    _d_max_0(&_S262, &_S263, _S261.differential_0);
    float _S264 = _S259.differential_0 + - _S262.differential_0;
    DiffPair_float_0 _S265;
    (&_S265)->primal_0 = _S201;
    (&_S265)->differential_0 = 0.0f;
    DiffPair_float_0 _S266;
    (&_S266)->primal_0 = _S204;
    (&_S266)->differential_0 = 0.0f;
    _d_max_0(&_S265, &_S266, _S264);
    float _S267 = _S239 + _S253 + _S265.differential_0;
    DiffPair_float_0 _S268;
    (&_S268)->primal_0 = _S200;
    (&_S268)->differential_0 = 0.0f;
    DiffPair_float_0 _S269;
    (&_S269)->primal_0 = 0.0f;
    (&_S269)->differential_0 = 0.0f;
    DiffPair_float_0 _S270;
    (&_S270)->primal_0 = 1.0f;
    (&_S270)->differential_0 = 0.0f;
    s_bwd_prop_clamp_0(&_S268, &_S269, &_S270, _S267);
    float _S271 = - _S268.differential_0;
    float _S272 = _S198 * (*_s_dOut_0)[int(19)];
    DiffPair_float_0 _S273;
    (&_S273)->primal_0 = _S199;
    (&_S273)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S273, _S272);
    DiffPair_float_0 _S274;
    (&_S274)->primal_0 = cos_sim_loss_11;
    (&_S274)->differential_0 = 0.0f;
    DiffPair_float_0 _S275;
    (&_S275)->primal_0 = 9.999999960041972e-13f;
    (&_S275)->differential_0 = 0.0f;
    _d_max_0(&_S274, &_S275, _S273.differential_0);
    float _S276 = 0.5f * - (_S272 + _S274.differential_0);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S277;
    (&_S277)->primal_0 = _S185;
    (&_S277)->differential_0 = _S109;
    float3  _S278 = _S114;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S279;
    (&_S279)->primal_0 = _S114;
    (&_S279)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S277, &_S279, _S276);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S280 = _S279;
    float _S281 = _S196 * (*_s_dOut_0)[int(18)];
    DiffPair_float_0 _S282;
    (&_S282)->primal_0 = _S197;
    (&_S282)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S282, _S281);
    DiffPair_float_0 _S283;
    (&_S283)->primal_0 = cos_sim_loss_10;
    (&_S283)->differential_0 = 0.0f;
    DiffPair_float_0 _S284;
    (&_S284)->primal_0 = 9.999999960041972e-13f;
    (&_S284)->differential_0 = 0.0f;
    _d_max_0(&_S283, &_S284, _S282.differential_0);
    float _S285 = 0.5f * - (_S281 + _S283.differential_0);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S286;
    (&_S286)->primal_0 = _S185;
    (&_S286)->differential_0 = _S109;
    float3  _S287 = _S171;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S288;
    (&_S288)->primal_0 = _S171;
    (&_S288)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S286, &_S288, _S285);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S289 = _S288;
    float _S290 = _S194 * (*_s_dOut_0)[int(17)];
    DiffPair_float_0 _S291;
    (&_S291)->primal_0 = _S195;
    (&_S291)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S291, _S290);
    DiffPair_float_0 _S292;
    (&_S292)->primal_0 = cos_sim_loss_9;
    (&_S292)->differential_0 = 0.0f;
    DiffPair_float_0 _S293;
    (&_S293)->primal_0 = 9.999999960041972e-13f;
    (&_S293)->differential_0 = 0.0f;
    _d_max_0(&_S292, &_S293, _S291.differential_0);
    float _S294 = 0.5f * - (_S290 + _S292.differential_0);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S295;
    (&_S295)->primal_0 = _S185;
    (&_S295)->differential_0 = _S109;
    float3  _S296 = _S164;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S297;
    (&_S297)->primal_0 = _S164;
    (&_S297)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S295, &_S297, _S294);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S298 = _S297;
    float _S299 = _S190 * (*_s_dOut_0)[int(16)];
    DiffPair_float_0 _S300;
    (&_S300)->primal_0 = _S193;
    (&_S300)->differential_0 = 0.0f;
    s_bwd_prop_abs_0(&_S300, _S299);
    float _S301 = - _S300.differential_0;
    DiffPair_float_0 _S302;
    (&_S302)->primal_0 = _S192;
    (&_S302)->differential_0 = 0.0f;
    s_bwd_prop_log_0(&_S302, _S301);
    DiffPair_float_0 _S303;
    (&_S303)->primal_0 = _S107.primal_0;
    (&_S303)->differential_0 = 0.0f;
    DiffPair_float_0 _S304;
    (&_S304)->primal_0 = 1.00000001335143196e-10f;
    (&_S304)->differential_0 = 0.0f;
    _d_max_0(&_S303, &_S304, _S302.differential_0);
    DiffPair_float_0 _S305 = _S303;
    DiffPair_float_0 _S306;
    (&_S306)->primal_0 = _S191;
    (&_S306)->differential_0 = 0.0f;
    s_bwd_prop_log_0(&_S306, _S300.differential_0);
    DiffPair_float_0 _S307;
    (&_S307)->primal_0 = _S101.primal_0;
    (&_S307)->differential_0 = 0.0f;
    DiffPair_float_0 _S308;
    (&_S308)->primal_0 = 1.00000001335143196e-10f;
    (&_S308)->differential_0 = 0.0f;
    _d_max_0(&_S307, &_S308, _S306.differential_0);
    DiffPair_float_0 _S309 = _S307;
    float3  _S310 = make_float3 (_S235, _S235, _S235);
    float3  _S311 = make_float3 (_S237, _S237, _S237);
    float3  _S312 = _S277.differential_0 + _S286.differential_0 + _S295.differential_0;
    float _S313;
    if(_S186)
    {
        float3  _S314 = _S108.primal_0 * _S312;
        float3  _S315 = _S187 * _S312;
        float _S316 = _S314.x + _S314.y + _S314.z;
        DiffPair_float_0 _S317;
        (&_S317)->primal_0 = _S183;
        (&_S317)->differential_0 = 0.0f;
        s_bwd_prop_rsqrt_0(&_S317, _S316);
        _S313 = _S317.differential_0;
        _S114 = _S315;
    }
    else
    {
        _S313 = 0.0f;
        _S114 = _S109;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S318;
    (&_S318)->primal_0 = _S108.primal_0;
    (&_S318)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S319;
    (&_S319)->primal_0 = _S108.primal_0;
    (&_S319)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S318, &_S319, _S313);
    float _S320 = _S181 * _S234;
    DiffPair_float_0 _S321;
    (&_S321)->primal_0 = _S182;
    (&_S321)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S321, _S320);
    DiffPair_float_0 _S322;
    (&_S322)->primal_0 = cos_sim_loss_8;
    (&_S322)->differential_0 = 0.0f;
    DiffPair_float_0 _S323;
    (&_S323)->primal_0 = 9.999999960041972e-13f;
    (&_S323)->differential_0 = 0.0f;
    _d_max_0(&_S322, &_S323, _S321.differential_0);
    float _S324 = 0.5f * - (_S320 + _S322.differential_0);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S325;
    (&_S325)->primal_0 = _S278;
    (&_S325)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S326;
    (&_S326)->primal_0 = _S296;
    (&_S326)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S325, &_S326, _S324);
    float _S327 = _S179 * _S233;
    DiffPair_float_0 _S328;
    (&_S328)->primal_0 = _S180;
    (&_S328)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S328, _S327);
    DiffPair_float_0 _S329;
    (&_S329)->primal_0 = cos_sim_loss_7;
    (&_S329)->differential_0 = 0.0f;
    DiffPair_float_0 _S330;
    (&_S330)->primal_0 = 9.999999960041972e-13f;
    (&_S330)->differential_0 = 0.0f;
    _d_max_0(&_S329, &_S330, _S328.differential_0);
    float _S331 = 0.5f * - (_S327 + _S329.differential_0);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S332;
    (&_S332)->primal_0 = _S296;
    (&_S332)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S333;
    (&_S333)->primal_0 = _S287;
    (&_S333)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S332, &_S333, _S331);
    float _S334 = _S177 * _S232;
    DiffPair_float_0 _S335;
    (&_S335)->primal_0 = _S178;
    (&_S335)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S335, _S334);
    DiffPair_float_0 _S336;
    (&_S336)->primal_0 = cos_sim_loss_6;
    (&_S336)->differential_0 = 0.0f;
    DiffPair_float_0 _S337;
    (&_S337)->primal_0 = 9.999999960041972e-13f;
    (&_S337)->differential_0 = 0.0f;
    _d_max_0(&_S336, &_S337, _S335.differential_0);
    float _S338 = 0.5f * - (_S334 + _S336.differential_0);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S339;
    (&_S339)->primal_0 = _S278;
    (&_S339)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S340;
    (&_S340)->primal_0 = _S287;
    (&_S340)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S339, &_S340, _S338);
    float3  _S341 = _S319.differential_0 + _S318.differential_0 + _S114;
    float3  _S342 = _S326.differential_0 + _S332.differential_0 + _S298.differential_0;
    float3  _S343 = _S325.differential_0 + _S339.differential_0 + _S280.differential_0;
    float3  _S344 = _S333.differential_0 + _S340.differential_0 + _S289.differential_0;
    if(_S173)
    {
        float3  _S345 = _S105.primal_0 * _S344;
        float3  _S346 = _S174 * _S344;
        float _S347 = _S345.x + _S345.y + _S345.z;
        DiffPair_float_0 _S348;
        (&_S348)->primal_0 = _S169;
        (&_S348)->differential_0 = 0.0f;
        s_bwd_prop_rsqrt_0(&_S348, _S347);
        _S313 = _S348.differential_0;
        _S114 = _S346;
    }
    else
    {
        _S313 = 0.0f;
        _S114 = _S109;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S349;
    (&_S349)->primal_0 = _S105.primal_0;
    (&_S349)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S350;
    (&_S350)->primal_0 = _S105.primal_0;
    (&_S350)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S349, &_S350, _S313);
    float3  _S351 = _S350.differential_0 + _S349.differential_0 + _S114;
    if(_S165)
    {
        float3  _S352 = _S104.primal_0 * _S342;
        float3  _S353 = _S166 * _S342;
        float _S354 = _S352.x + _S352.y + _S352.z;
        DiffPair_float_0 _S355;
        (&_S355)->primal_0 = _S162;
        (&_S355)->differential_0 = 0.0f;
        s_bwd_prop_rsqrt_0(&_S355, _S354);
        _S313 = _S355.differential_0;
        _S114 = _S353;
    }
    else
    {
        _S313 = 0.0f;
        _S114 = _S109;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S356;
    (&_S356)->primal_0 = _S104.primal_0;
    (&_S356)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S357;
    (&_S357)->primal_0 = _S104.primal_0;
    (&_S357)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S356, &_S357, _S313);
    float3  _S358 = _S357.differential_0 + _S356.differential_0 + _S114;
    if(_S158)
    {
        float3  _S359 = _S103.primal_0 * _S343;
        float3  _S360 = _S159 * _S343;
        float _S361 = _S359.x + _S359.y + _S359.z;
        DiffPair_float_0 _S362;
        (&_S362)->primal_0 = _S156;
        (&_S362)->differential_0 = 0.0f;
        s_bwd_prop_rsqrt_0(&_S362, _S361);
        _S313 = _S362.differential_0;
        _S114 = _S360;
    }
    else
    {
        _S313 = 0.0f;
        _S114 = _S109;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S363;
    (&_S363)->primal_0 = _S103.primal_0;
    (&_S363)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S364;
    (&_S364)->primal_0 = _S103.primal_0;
    (&_S364)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S363, &_S364, _S313);
    float3  _S365 = _S364.differential_0 + _S363.differential_0 + _S114;
    float _S366 = _S154 * _S231;
    float _S367 = _S154 * _S230;
    float _S368 = _S153 * _S229;
    float _S369 = _S152 * (_S153 * _S231 + _S367 + _S367 + _S228);
    DiffPair_float_0 _S370;
    (&_S370)->primal_0 = _S102.primal_0;
    (&_S370)->differential_0 = 0.0f;
    DiffPair_float_0 _S371;
    (&_S371)->primal_0 = 0.00009999999747379f;
    (&_S371)->differential_0 = 0.0f;
    _d_max_0(&_S370, &_S371, _S369);
    DiffPair_float_0 _S372 = _S370;
    float _S373 = _S152 * (_S366 + _S368 + _S368 + _S227);
    DiffPair_float_0 _S374;
    (&_S374)->primal_0 = _S101.primal_0;
    (&_S374)->differential_0 = 0.0f;
    DiffPair_float_0 _S375;
    (&_S375)->primal_0 = 0.00009999999747379f;
    (&_S375)->differential_0 = 0.0f;
    _d_max_0(&_S374, &_S375, _S373);
    float _S376 = _S374.differential_0 + _S309.differential_0;
    float _S377 = _S139 * _S226;
    DiffPair_float_0 _S378;
    (&_S378)->primal_0 = _S144;
    (&_S378)->differential_0 = 0.0f;
    DiffPair_float_0 _S379;
    (&_S379)->primal_0 = 0.0f;
    (&_S379)->differential_0 = 0.0f;
    DiffPair_float_0 _S380;
    (&_S380)->primal_0 = 1.0f;
    (&_S380)->differential_0 = 0.0f;
    s_bwd_prop_clamp_0(&_S378, &_S379, &_S380, _S377);
    float _S381 = _S140 * _S225;
    float _S382 = _S151 * _S381;
    float _S383 = _S150 * (dV_1 * _S381);
    float _S384 = _S149 * _S381;
    float _S385 = _S148 * (dU_1 * _S381);
    float _S386 = _S147 * _S381;
    float _S387 = _S146 * (dY_1 * _S381);
    float _S388 = _S145 * _S381;
    DiffPair_float_0 _S389;
    (&_S389)->primal_0 = dY_1;
    (&_S389)->differential_0 = 0.0f;
    s_bwd_prop_abs_0(&_S389, _S388);
    float _S390 = 0.3333333432674408f * (_S378.differential_0 + _S143 * _S381);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S391;
    (&_S391)->primal_0 = _S142;
    (&_S391)->differential_0 = _S109;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S392;
    (&_S392)->primal_0 = _S142;
    (&_S392)->differential_0 = _S109;
    s_bwd_prop_dot_0(&_S391, &_S392, _S390);
    float _S393 = 0.3333333432674408f * (_S141 * _S381);
    float3  _S394 = make_float3 (_S393, _S393, _S393);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S395;
    (&_S395)->primal_0 = _S142;
    (&_S395)->differential_0 = _S109;
    s_bwd_prop_abs_1(&_S395, _S394);
    float3  _S396 = _S392.differential_0 + _S391.differential_0 + _S395.differential_0;
    float _S397 = _S382 + _S383;
    float s_diff_V_T_0 = - _S397;
    float _S398 = _S384 + _S385;
    float s_diff_U_T_0 = - _S398;
    float _S399 = _S386 + _S387 + _S389.differential_0;
    float s_diff_Y_T_0 = - _S399;
    float _S400 = - s_diff_V_T_0;
    float3  _S401 = _S396 + make_float3 (0.61500000953674316f * s_diff_V_T_0 + -0.14712999761104584f * s_diff_U_T_0 + 0.29899999499320984f * s_diff_Y_T_0, 0.51498997211456299f * _S400 + 0.28885999321937561f * - s_diff_U_T_0 + 0.58700001239776611f * s_diff_Y_T_0, 0.10001000016927719f * _S400 + 0.43599998950958252f * s_diff_U_T_0 + 0.11400000005960464f * s_diff_Y_T_0);
    float3  _S402 = - _S396 + make_float3 (0.61500000953674316f * _S397 + -0.14712999761104584f * _S398 + 0.29899999499320984f * _S399, 0.51498997211456299f * s_diff_V_T_0 + 0.28885999321937561f * s_diff_U_T_0 + 0.58700001239776611f * _S399, 0.10001000016927719f * s_diff_V_T_0 + 0.43599998950958252f * _S398 + 0.11400000005960464f * _S399);
    if(_S132)
    {
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S403;
        (&_S403)->primal_0 = _S105.primal_0;
        (&_S403)->differential_0 = _S109;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S404;
        (&_S404)->primal_0 = _S105.primal_0;
        (&_S404)->differential_0 = _S109;
        s_bwd_prop_dot_0(&_S403, &_S404, 0.0f);
        _S114 = _S404.differential_0 + _S403.differential_0 + _S351;
    }
    else
    {
        _S114 = _S351;
    }
    if(_S118)
    {
        DiffPair_float_0 _S405;
        (&_S405)->primal_0 = _S124;
        (&_S405)->differential_0 = 0.0f;
        DiffPair_float_0 _S406;
        (&_S406)->primal_0 = _S125;
        (&_S406)->differential_0 = 0.0f;
        _d_min_0(&_S405, &_S406, 0.0f);
        DiffPair_float_0 _S407;
        (&_S407)->primal_0 = _S126;
        (&_S407)->differential_0 = 0.0f;
        DiffPair_float_0 _S408;
        (&_S408)->primal_0 = _S127;
        (&_S408)->differential_0 = 0.0f;
        _d_min_0(&_S407, &_S408, _S405.differential_0);
        _S159 = _S401 + make_float3 (_S407.differential_0, _S408.differential_0, _S406.differential_0);
    }
    else
    {
        _S159 = _S401;
    }
    if(_S110)
    {
        DiffPair_float_0 _S409;
        (&_S409)->primal_0 = _S111;
        (&_S409)->differential_0 = 0.0f;
        DiffPair_float_0 _S410;
        (&_S410)->primal_0 = _S112;
        (&_S410)->differential_0 = 0.0f;
        _d_min_0(&_S409, &_S410, 0.0f);
        DiffPair_float_0 _S411;
        (&_S411)->primal_0 = _S113;
        (&_S411)->differential_0 = 0.0f;
        DiffPair_float_0 _S412;
        (&_S412)->primal_0 = _S119;
        (&_S412)->differential_0 = 0.0f;
        _d_min_0(&_S411, &_S412, _S409.differential_0);
        _S164 = _S402 + make_float3 (_S411.differential_0, _S412.differential_0, _S410.differential_0);
    }
    else
    {
        _S164 = _S402;
    }
    if(_S110)
    {
        float3  _S413 = _S115 * _S164;
        _S115 = - _S413 + (_S164 + _S159);
        _S159 = _S413;
    }
    else
    {
        _S115 = _S159;
        _S159 = _S164;
    }
    dpmedian_normal_0->primal_0 = (*dpmedian_normal_0).primal_0;
    dpmedian_normal_0->differential_0 = _S341;
    dpmedian_depth_0->primal_0 = (*dpmedian_depth_0).primal_0;
    dpmedian_depth_0->differential_0 = _S305.differential_0;
    dpnormal_dist_0->primal_0 = (*dpnormal_dist_0).primal_0;
    dpnormal_dist_0->differential_0 = _S310;
    dpdepth_dist_0->primal_0 = (*dpdepth_dist_0).primal_0;
    dpdepth_dist_0->differential_0 = _S236;
    dprgb_dist_0->primal_0 = (*dprgb_dist_0).primal_0;
    dprgb_dist_0->differential_0 = _S311;
    dprender_Ts_0->primal_0 = (*dprender_Ts_0).primal_0;
    dprender_Ts_0->differential_0 = _S271;
    dpref_normal_0->primal_0 = (*dpref_normal_0).primal_0;
    dpref_normal_0->differential_0 = _S114;
    dpdepth_normal_0->primal_0 = (*dpdepth_normal_0).primal_0;
    dpdepth_normal_0->differential_0 = _S358;
    dprender_normal_0->primal_0 = (*dprender_normal_0).primal_0;
    dprender_normal_0->differential_0 = _S365;
    dpref_depth_0->primal_0 = (*dpref_depth_0).primal_0;
    dpref_depth_0->differential_0 = _S372.differential_0;
    dprender_depth_0->primal_0 = (*dprender_depth_0).primal_0;
    dprender_depth_0->differential_0 = _S376;
    dpref_rgb_0->primal_0 = (*dpref_rgb_0).primal_0;
    dpref_rgb_0->differential_0 = _S115;
    dprender_rgb_0->primal_0 = (*dprender_rgb_0).primal_0;
    dprender_rgb_0->differential_0 = _S159;
    return;
}

inline __device__ void s_bwd_per_pixel_losses_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S414, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S415, DiffPair_float_0 * _S416, DiffPair_float_0 * _S417, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S418, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S419, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S420, DiffPair_float_0 * _S421, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S422, DiffPair_float_0 * _S423, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S424, DiffPair_float_0 * _S425, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S426, bool _S427, bool _S428, bool _S429, bool _S430, float _S431, float _S432, FixedArray<float, 20>  * _S433, FixedArray<float, 33>  * _S434)
{
    s_bwd_prop_per_pixel_losses_0(_S414, _S415, _S416, _S417, _S418, _S419, _S420, _S421, _S422, _S423, _S424, _S425, _S426, _S427, _S428, _S429, _S430, _S431, _S432, _S433, _S434);
    return;
}

inline __device__ void per_pixel_losses_bwd(float3  render_rgb_1, float3  ref_rgb_1, float render_depth_1, float ref_depth_1, float3  render_normal_1, float3  depth_normal_1, float3  ref_normal_1, float render_Ts_1, float3  rgb_dist_1, float depth_dist_1, float3  normal_dist_1, float median_depth_1, float3  median_normal_1, bool ref_alpha_2, bool rgb_mask_2, bool has_mask_2, bool alpha_mask_2, float saturation_threshold_2, float clip_cover_2, FixedArray<float, 20>  weights_2, FixedArray<float, 33>  v_losses_0, float3  * v_render_rgb_0, float3  * v_ref_rgb_0, float * v_render_depth_0, float * v_ref_depth_0, float3  * v_render_normal_0, float3  * v_depth_normal_0, float3  * v_ref_normal_0, float * v_render_Ts_0, float3  * v_rgb_dist_0, float * v_depth_dist_0, float3  * v_normal_dist_0, float * v_median_depth_0, float3  * v_median_normal_0)
{
    float3  _S435 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_render_rgb_0;
    (&dp_render_rgb_0)->primal_0 = render_rgb_1;
    (&dp_render_rgb_0)->differential_0 = _S435;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ref_rgb_0;
    (&dp_ref_rgb_0)->primal_0 = ref_rgb_1;
    (&dp_ref_rgb_0)->differential_0 = _S435;
    DiffPair_float_0 dp_render_depth_0;
    (&dp_render_depth_0)->primal_0 = render_depth_1;
    (&dp_render_depth_0)->differential_0 = 0.0f;
    DiffPair_float_0 dp_ref_depth_0;
    (&dp_ref_depth_0)->primal_0 = ref_depth_1;
    (&dp_ref_depth_0)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_render_normal_0;
    (&dp_render_normal_0)->primal_0 = render_normal_1;
    (&dp_render_normal_0)->differential_0 = _S435;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_depth_normal_0;
    (&dp_depth_normal_0)->primal_0 = depth_normal_1;
    (&dp_depth_normal_0)->differential_0 = _S435;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ref_normal_0;
    (&dp_ref_normal_0)->primal_0 = ref_normal_1;
    (&dp_ref_normal_0)->differential_0 = _S435;
    DiffPair_float_0 dp_render_Ts_0;
    (&dp_render_Ts_0)->primal_0 = render_Ts_1;
    (&dp_render_Ts_0)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_rgb_dist_0;
    (&dp_rgb_dist_0)->primal_0 = rgb_dist_1;
    (&dp_rgb_dist_0)->differential_0 = _S435;
    DiffPair_float_0 dp_depth_dist_0;
    (&dp_depth_dist_0)->primal_0 = depth_dist_1;
    (&dp_depth_dist_0)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_normal_dist_0;
    (&dp_normal_dist_0)->primal_0 = normal_dist_1;
    (&dp_normal_dist_0)->differential_0 = _S435;
    DiffPair_float_0 dp_median_depth_0;
    (&dp_median_depth_0)->primal_0 = median_depth_1;
    (&dp_median_depth_0)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_median_normal_0;
    (&dp_median_normal_0)->primal_0 = median_normal_1;
    (&dp_median_normal_0)->differential_0 = _S435;
    FixedArray<float, 20>  _S436 = weights_2;
    FixedArray<float, 33>  _S437 = v_losses_0;
    s_bwd_per_pixel_losses_0(&dp_render_rgb_0, &dp_ref_rgb_0, &dp_render_depth_0, &dp_ref_depth_0, &dp_render_normal_0, &dp_depth_normal_0, &dp_ref_normal_0, &dp_render_Ts_0, &dp_rgb_dist_0, &dp_depth_dist_0, &dp_normal_dist_0, &dp_median_depth_0, &dp_median_normal_0, ref_alpha_2, rgb_mask_2, has_mask_2, alpha_mask_2, saturation_threshold_2, clip_cover_2, &_S436, &_S437);
    *v_render_rgb_0 = dp_render_rgb_0.differential_0;
    *v_ref_rgb_0 = dp_ref_rgb_0.differential_0;
    *v_render_depth_0 = dp_render_depth_0.differential_0;
    *v_ref_depth_0 = dp_ref_depth_0.differential_0;
    *v_render_normal_0 = dp_render_normal_0.differential_0;
    *v_depth_normal_0 = dp_depth_normal_0.differential_0;
    *v_ref_normal_0 = dp_ref_normal_0.differential_0;
    *v_render_Ts_0 = dp_render_Ts_0.differential_0;
    *v_rgb_dist_0 = dp_rgb_dist_0.differential_0;
    *v_depth_dist_0 = dp_depth_dist_0.differential_0;
    *v_normal_dist_0 = dp_normal_dist_0.differential_0;
    *v_median_depth_0 = dp_median_depth_0.differential_0;
    *v_median_normal_0 = dp_median_normal_0.differential_0;
    return;
}

inline __device__ void _d_log10_0(DiffPair_float_0 * dpx_10, float dOut_10)
{
    float _S438 = 1.0f / ((*dpx_10).primal_0 * 2.30258512496948242f) * dOut_10;
    dpx_10->primal_0 = (*dpx_10).primal_0;
    dpx_10->differential_0 = _S438;
    return;
}

inline __device__ void per_pixel_losses_reduce(FixedArray<float, 33>  raw_losses_0, FixedArray<float, 20>  weights_3, FixedArray<float, 14>  * _S439)
{
    FixedArray<float, 14>  losses_1;
    losses_1[int(0)] = raw_losses_0[int(0)] / (F32_max((raw_losses_0[int(32)]), (1.0f)));
    float _S440;
    if((raw_losses_0[int(21)]) > 0.0f)
    {
        _S440 = -10.0f * (F32_log10(((F32_max((raw_losses_0[int(1)] / (F32_max((raw_losses_0[int(21)]), (1.0f)))), (1.00000001335143196e-10f))))));
    }
    else
    {
        _S440 = 0.0f;
    }
    losses_1[int(1)] = _S440;
    bool _S441;
    if((raw_losses_0[int(22)]) > 0.0f)
    {
        _S441 = (raw_losses_0[int(3)]) != 0.0f;
    }
    else
    {
        _S441 = false;
    }
    if(_S441)
    {
        _S440 = weights_3[int(6)] * clamp_0(1.0f - (raw_losses_0[int(6)] - raw_losses_0[int(2)] * raw_losses_0[int(3)] / raw_losses_0[int(22)]) / (F32_sqrt(((F32_max((9.999999960041972e-13f), ((raw_losses_0[int(4)] - raw_losses_0[int(2)] * raw_losses_0[int(2)] / raw_losses_0[int(22)]) * (raw_losses_0[int(5)] - raw_losses_0[int(3)] * raw_losses_0[int(3)] / raw_losses_0[int(22)]) + 1.0f)))))), 0.0f, 2.0f);
    }
    else
    {
        _S440 = 0.0f;
    }
    losses_1[int(2)] = _S440;
    losses_1[int(3)] = (raw_losses_0[int(7)] / (F32_max((raw_losses_0[int(23)]), (1.0f))) + raw_losses_0[int(8)] / (F32_max((raw_losses_0[int(24)]), (1.0f)))) / float((I32_max((int((raw_losses_0[int(23)]) > 0.5f) + int((raw_losses_0[int(24)]) > 0.5f)), (int(1)))));
    losses_1[int(4)] = raw_losses_0[int(9)] / (F32_max((raw_losses_0[int(26)]), (1.0f))) + raw_losses_0[int(10)] / (F32_max((raw_losses_0[int(27)]), (1.0f)));
    losses_1[int(5)] = raw_losses_0[int(11)] / (F32_max((raw_losses_0[int(25)]), (1.0f)));
    float _S442 = (F32_max((raw_losses_0[int(21)]), (1.0f)));
    losses_1[int(6)] = raw_losses_0[int(12)] / _S442;
    losses_1[int(7)] = raw_losses_0[int(13)] / _S442;
    losses_1[int(8)] = raw_losses_0[int(14)] / _S442;
    losses_1[int(9)] = raw_losses_0[int(15)] / _S442;
    losses_1[int(10)] = raw_losses_0[int(16)] / (F32_max((raw_losses_0[int(28)]), (1.0f)));
    losses_1[int(11)] = raw_losses_0[int(17)] / (F32_max((raw_losses_0[int(29)]), (1.0f)));
    losses_1[int(12)] = raw_losses_0[int(18)] / (F32_max((raw_losses_0[int(30)]), (1.0f)));
    losses_1[int(13)] = raw_losses_0[int(19)] / (F32_max((raw_losses_0[int(31)]), (1.0f)));
    *_S439 = losses_1;
    return;
}

struct DiffPair_arrayx3Cfloatx2C33x3E_0
{
    FixedArray<float, 33>  primal_0;
    FixedArray<float, 33>  differential_0;
};

inline __device__ float s_primal_ctx_sqrt_0(float _S443)
{
    return (F32_sqrt((_S443)));
}

inline __device__ void s_bwd_prop_log10_0(DiffPair_float_0 * _S444, float _S445)
{
    _d_log10_0(_S444, _S445);
    return;
}

inline __device__ void s_bwd_prop_per_pixel_losses_reduce_0(DiffPair_arrayx3Cfloatx2C33x3E_0 * dpraw_losses_0, FixedArray<float, 20>  * weights_4, FixedArray<float, 14>  * _s_dOut_1)
{
    FixedArray<float, 33>  _S446 = dpraw_losses_0->primal_0;
    float _S447 = (F32_max((dpraw_losses_0->primal_0[int(32)]), (1.0f)));
    float _S448 = _S447 * _S447;
    bool _S449 = (dpraw_losses_0->primal_0[int(21)]) > 0.0f;
    float _S450;
    float _S451;
    float _S452;
    float _S453;
    float _S454;
    if(_S449)
    {
        float _S455 = (F32_max((_S446[int(21)]), (1.0f)));
        float _S456 = _S446[int(1)] / _S455;
        float _S457 = _S455 * _S455;
        _S450 = (F32_max((_S456), (1.00000001335143196e-10f)));
        _S451 = _S456;
        _S452 = _S457;
        _S453 = _S446[int(1)];
        _S454 = _S455;
    }
    else
    {
        _S450 = 0.0f;
        _S451 = 0.0f;
        _S452 = 0.0f;
        _S453 = 0.0f;
        _S454 = 0.0f;
    }
    bool _S458 = (_S446[int(22)]) > 0.0f;
    bool _S459;
    if(_S458)
    {
        _S459 = (_S446[int(3)]) != 0.0f;
    }
    else
    {
        _S459 = false;
    }
    float _S460;
    float _S461;
    float _S462;
    float _S463;
    float _S464;
    float _S465;
    float _S466;
    float _S467;
    float _S468;
    float _S469;
    float _S470;
    float _S471;
    float _S472;
    float _S473;
    float _S474;
    if(_S459)
    {
        float _S475 = _S446[int(2)] * _S446[int(3)];
        float _S476 = _S446[int(22)] * _S446[int(22)];
        float _S477 = _S446[int(6)] - _S475 / _S446[int(22)];
        float _S478 = _S446[int(2)] * _S446[int(2)];
        float _S479 = _S446[int(4)] - _S478 / _S446[int(22)];
        float _S480 = _S446[int(3)] * _S446[int(3)];
        float _S481 = _S446[int(5)] - _S480 / _S446[int(22)];
        float _S482 = _S479 * _S481 + 1.0f;
        float _S483 = (F32_max((9.999999960041972e-13f), (_S482)));
        float _S484 = s_primal_ctx_sqrt_0(_S483);
        float _S485 = _S484 * _S484;
        float _S486 = 1.0f - _S477 / _S484;
        _S460 = (*weights_4)[int(6)];
        _S461 = _S486;
        _S462 = _S485;
        _S463 = _S477;
        _S464 = _S484;
        _S465 = _S483;
        _S466 = _S482;
        _S467 = _S479;
        _S468 = _S481;
        _S469 = _S476;
        _S470 = _S480;
        _S471 = _S446[int(3)];
        _S472 = _S478;
        _S473 = _S446[int(2)];
        _S474 = _S475;
    }
    else
    {
        _S460 = 0.0f;
        _S461 = 0.0f;
        _S462 = 0.0f;
        _S463 = 0.0f;
        _S464 = 0.0f;
        _S465 = 0.0f;
        _S466 = 0.0f;
        _S467 = 0.0f;
        _S468 = 0.0f;
        _S469 = 0.0f;
        _S470 = 0.0f;
        _S471 = 0.0f;
        _S472 = 0.0f;
        _S473 = 0.0f;
        _S474 = 0.0f;
    }
    float _S487 = (F32_max((_S446[int(23)]), (1.0f)));
    float _S488 = _S487 * _S487;
    float _S489 = (F32_max((_S446[int(24)]), (1.0f)));
    float _S490 = _S489 * _S489;
    float _S491 = float((I32_max((int((_S446[int(23)]) > 0.5f) + int((_S446[int(24)]) > 0.5f)), (int(1)))));
    float _S492 = (F32_max((_S446[int(26)]), (1.0f)));
    float _S493 = _S492 * _S492;
    float _S494 = (F32_max((_S446[int(27)]), (1.0f)));
    float _S495 = _S494 * _S494;
    float _S496 = (F32_max((_S446[int(25)]), (1.0f)));
    float _S497 = _S496 * _S496;
    float _S498 = (F32_max((_S446[int(21)]), (1.0f)));
    float _S499 = _S498 * _S498;
    float _S500 = (F32_max((_S446[int(28)]), (1.0f)));
    float _S501 = _S500 * _S500;
    float _S502 = (F32_max((_S446[int(29)]), (1.0f)));
    float _S503 = _S502 * _S502;
    float _S504 = (F32_max((_S446[int(30)]), (1.0f)));
    float _S505 = _S504 * _S504;
    float _S506 = (F32_max((_S446[int(31)]), (1.0f)));
    float _S507 = _S506 * _S506;
    float _S508 = (*_s_dOut_1)[int(0)];
    float _S509 = (*_s_dOut_1)[int(1)];
    float _S510 = (*_s_dOut_1)[int(2)];
    float _S511 = (*_s_dOut_1)[int(13)] / _S507;
    float _S512 = _S446[int(19)] * - _S511;
    float _S513 = _S506 * _S511;
    DiffPair_float_0 _S514;
    (&_S514)->primal_0 = _S446[int(31)];
    (&_S514)->differential_0 = 0.0f;
    DiffPair_float_0 _S515;
    (&_S515)->primal_0 = 1.0f;
    (&_S515)->differential_0 = 0.0f;
    _d_max_0(&_S514, &_S515, _S512);
    float _S516 = (*_s_dOut_1)[int(12)] / _S505;
    float _S517 = _S446[int(18)] * - _S516;
    float _S518 = _S504 * _S516;
    DiffPair_float_0 _S519;
    (&_S519)->primal_0 = _S446[int(30)];
    (&_S519)->differential_0 = 0.0f;
    DiffPair_float_0 _S520;
    (&_S520)->primal_0 = 1.0f;
    (&_S520)->differential_0 = 0.0f;
    _d_max_0(&_S519, &_S520, _S517);
    float _S521 = (*_s_dOut_1)[int(11)] / _S503;
    float _S522 = _S446[int(17)] * - _S521;
    float _S523 = _S502 * _S521;
    DiffPair_float_0 _S524;
    (&_S524)->primal_0 = _S446[int(29)];
    (&_S524)->differential_0 = 0.0f;
    DiffPair_float_0 _S525;
    (&_S525)->primal_0 = 1.0f;
    (&_S525)->differential_0 = 0.0f;
    _d_max_0(&_S524, &_S525, _S522);
    float _S526 = (*_s_dOut_1)[int(10)] / _S501;
    float _S527 = _S446[int(16)] * - _S526;
    float _S528 = _S500 * _S526;
    DiffPair_float_0 _S529;
    (&_S529)->primal_0 = _S446[int(28)];
    (&_S529)->differential_0 = 0.0f;
    DiffPair_float_0 _S530;
    (&_S530)->primal_0 = 1.0f;
    (&_S530)->differential_0 = 0.0f;
    _d_max_0(&_S529, &_S530, _S527);
    float _S531 = (*_s_dOut_1)[int(9)] / _S499;
    float _S532 = _S498 * _S531;
    float _S533 = (*_s_dOut_1)[int(8)] / _S499;
    float _S534 = _S498 * _S533;
    float _S535 = (*_s_dOut_1)[int(7)] / _S499;
    float _S536 = _S498 * _S535;
    float _S537 = (*_s_dOut_1)[int(6)] / _S499;
    float _S538 = _S498 * _S537;
    float _S539 = _S446[int(15)] * - _S531 + _S446[int(14)] * - _S533 + _S446[int(13)] * - _S535 + _S446[int(12)] * - _S537;
    DiffPair_float_0 _S540;
    (&_S540)->primal_0 = _S446[int(21)];
    (&_S540)->differential_0 = 0.0f;
    DiffPair_float_0 _S541;
    (&_S541)->primal_0 = 1.0f;
    (&_S541)->differential_0 = 0.0f;
    _d_max_0(&_S540, &_S541, _S539);
    DiffPair_float_0 _S542 = _S540;
    float _S543 = (*_s_dOut_1)[int(5)] / _S497;
    float _S544 = _S446[int(11)] * - _S543;
    float _S545 = _S496 * _S543;
    DiffPair_float_0 _S546;
    (&_S546)->primal_0 = _S446[int(25)];
    (&_S546)->differential_0 = 0.0f;
    DiffPair_float_0 _S547;
    (&_S547)->primal_0 = 1.0f;
    (&_S547)->differential_0 = 0.0f;
    _d_max_0(&_S546, &_S547, _S544);
    float _S548 = (*_s_dOut_1)[int(4)] / _S495;
    float _S549 = _S446[int(10)] * - _S548;
    float _S550 = _S494 * _S548;
    DiffPair_float_0 _S551;
    (&_S551)->primal_0 = _S446[int(27)];
    (&_S551)->differential_0 = 0.0f;
    DiffPair_float_0 _S552;
    (&_S552)->primal_0 = 1.0f;
    (&_S552)->differential_0 = 0.0f;
    _d_max_0(&_S551, &_S552, _S549);
    float _S553 = (*_s_dOut_1)[int(4)] / _S493;
    float _S554 = _S446[int(9)] * - _S553;
    float _S555 = _S492 * _S553;
    DiffPair_float_0 _S556;
    (&_S556)->primal_0 = _S446[int(26)];
    (&_S556)->differential_0 = 0.0f;
    DiffPair_float_0 _S557;
    (&_S557)->primal_0 = 1.0f;
    (&_S557)->differential_0 = 0.0f;
    _d_max_0(&_S556, &_S557, _S554);
    float _S558 = (*_s_dOut_1)[int(3)] / _S491;
    float _S559 = _S558 / _S490;
    float _S560 = _S446[int(8)] * - _S559;
    float _S561 = _S489 * _S559;
    DiffPair_float_0 _S562;
    (&_S562)->primal_0 = _S446[int(24)];
    (&_S562)->differential_0 = 0.0f;
    DiffPair_float_0 _S563;
    (&_S563)->primal_0 = 1.0f;
    (&_S563)->differential_0 = 0.0f;
    _d_max_0(&_S562, &_S563, _S560);
    float _S564 = _S558 / _S488;
    float _S565 = _S446[int(7)] * - _S564;
    float _S566 = _S487 * _S564;
    DiffPair_float_0 _S567;
    (&_S567)->primal_0 = _S446[int(23)];
    (&_S567)->differential_0 = 0.0f;
    DiffPair_float_0 _S568;
    (&_S568)->primal_0 = 1.0f;
    (&_S568)->differential_0 = 0.0f;
    _d_max_0(&_S567, &_S568, _S565);
    FixedArray<float, 33>  _S569;
    _S569[int(0)] = 0.0f;
    _S569[int(1)] = 0.0f;
    _S569[int(2)] = 0.0f;
    _S569[int(3)] = 0.0f;
    _S569[int(4)] = 0.0f;
    _S569[int(5)] = 0.0f;
    _S569[int(6)] = 0.0f;
    _S569[int(7)] = 0.0f;
    _S569[int(8)] = 0.0f;
    _S569[int(9)] = 0.0f;
    _S569[int(10)] = 0.0f;
    _S569[int(11)] = 0.0f;
    _S569[int(12)] = 0.0f;
    _S569[int(13)] = 0.0f;
    _S569[int(14)] = 0.0f;
    _S569[int(15)] = 0.0f;
    _S569[int(16)] = 0.0f;
    _S569[int(17)] = 0.0f;
    _S569[int(18)] = 0.0f;
    _S569[int(19)] = 0.0f;
    _S569[int(20)] = 0.0f;
    _S569[int(21)] = 0.0f;
    _S569[int(22)] = 0.0f;
    _S569[int(23)] = 0.0f;
    _S569[int(24)] = 0.0f;
    _S569[int(25)] = 0.0f;
    _S569[int(26)] = 0.0f;
    _S569[int(27)] = 0.0f;
    _S569[int(28)] = 0.0f;
    _S569[int(29)] = 0.0f;
    _S569[int(30)] = 0.0f;
    _S569[int(31)] = 0.0f;
    _S569[int(32)] = 0.0f;
    _S569[int(31)] = _S514.differential_0;
    _S569[int(19)] = _S513;
    _S569[int(30)] = _S519.differential_0;
    _S569[int(18)] = _S518;
    _S569[int(29)] = _S524.differential_0;
    _S569[int(17)] = _S523;
    _S569[int(28)] = _S529.differential_0;
    _S569[int(16)] = _S528;
    _S569[int(15)] = _S532;
    _S569[int(14)] = _S534;
    _S569[int(13)] = _S536;
    _S569[int(12)] = _S538;
    _S569[int(25)] = _S546.differential_0;
    _S569[int(11)] = _S545;
    _S569[int(27)] = _S551.differential_0;
    _S569[int(10)] = _S550;
    _S569[int(26)] = _S556.differential_0;
    _S569[int(9)] = _S555;
    _S569[int(24)] = _S562.differential_0;
    _S569[int(8)] = _S561;
    _S569[int(23)] = _S567.differential_0;
    _S569[int(7)] = _S566;
    float _S570 = _S569[int(0)];
    float _S571 = _S569[int(1)];
    float _S572 = _S569[int(2)];
    float _S573 = _S569[int(3)];
    float _S574 = _S569[int(4)];
    float _S575 = _S569[int(5)];
    float _S576 = _S569[int(6)];
    float _S577 = _S569[int(7)];
    float _S578 = _S569[int(8)];
    float _S579 = _S569[int(9)];
    float _S580 = _S569[int(10)];
    float _S581 = _S569[int(11)];
    float _S582 = _S569[int(12)];
    float _S583 = _S569[int(13)];
    float _S584 = _S569[int(14)];
    float _S585 = _S569[int(15)];
    float _S586 = _S569[int(16)];
    float _S587 = _S569[int(17)];
    float _S588 = _S569[int(18)];
    float _S589 = _S569[int(19)];
    float _S590 = _S569[int(20)];
    float _S591 = _S569[int(21)];
    float _S592 = _S569[int(22)];
    float _S593 = _S569[int(23)];
    float _S594 = _S569[int(24)];
    float _S595 = _S569[int(25)];
    float _S596 = _S569[int(26)];
    float _S597 = _S569[int(27)];
    float _S598 = _S569[int(28)];
    float _S599 = _S569[int(29)];
    float _S600 = _S569[int(30)];
    float _S601 = _S569[int(31)];
    float _S602 = _S569[int(32)];
    FixedArray<float, 33>  _S603;
    if(_S459)
    {
        float _S604 = _S460 * _S510;
        DiffPair_float_0 _S605;
        (&_S605)->primal_0 = _S461;
        (&_S605)->differential_0 = 0.0f;
        DiffPair_float_0 _S606;
        (&_S606)->primal_0 = 0.0f;
        (&_S606)->differential_0 = 0.0f;
        DiffPair_float_0 _S607;
        (&_S607)->primal_0 = 2.0f;
        (&_S607)->differential_0 = 0.0f;
        s_bwd_prop_clamp_0(&_S605, &_S606, &_S607, _S604);
        float _S608 = - _S605.differential_0 / _S462;
        float _S609 = _S463 * - _S608;
        float _S610 = _S464 * _S608;
        DiffPair_float_0 _S611;
        (&_S611)->primal_0 = _S465;
        (&_S611)->differential_0 = 0.0f;
        s_bwd_prop_sqrt_0(&_S611, _S609);
        DiffPair_float_0 _S612;
        (&_S612)->primal_0 = 9.999999960041972e-13f;
        (&_S612)->differential_0 = 0.0f;
        DiffPair_float_0 _S613;
        (&_S613)->primal_0 = _S466;
        (&_S613)->differential_0 = 0.0f;
        _d_max_0(&_S612, &_S613, _S611.differential_0);
        float _S614 = _S467 * _S613.differential_0;
        float _S615 = _S468 * _S613.differential_0;
        float _S616 = - _S614 / _S469;
        float _S617 = _S471 * (_S446[int(22)] * _S616);
        float _S618 = - _S615 / _S469;
        float _S619 = _S473 * (_S446[int(22)] * _S618);
        float _S620 = - _S610 / _S469;
        float _S621 = _S446[int(22)] * _S620;
        float _S622 = _S617 + _S617 + _S473 * _S621;
        float _S623 = _S619 + _S619 + _S471 * _S621;
        float _S624 = _S470 * - _S616 + _S472 * - _S618 + _S474 * - _S620;
        FixedArray<float, 33>  _S625;
        _S625[int(0)] = 0.0f;
        _S625[int(1)] = 0.0f;
        _S625[int(2)] = 0.0f;
        _S625[int(3)] = 0.0f;
        _S625[int(4)] = 0.0f;
        _S625[int(5)] = 0.0f;
        _S625[int(6)] = 0.0f;
        _S625[int(7)] = 0.0f;
        _S625[int(8)] = 0.0f;
        _S625[int(9)] = 0.0f;
        _S625[int(10)] = 0.0f;
        _S625[int(11)] = 0.0f;
        _S625[int(12)] = 0.0f;
        _S625[int(13)] = 0.0f;
        _S625[int(14)] = 0.0f;
        _S625[int(15)] = 0.0f;
        _S625[int(16)] = 0.0f;
        _S625[int(17)] = 0.0f;
        _S625[int(18)] = 0.0f;
        _S625[int(19)] = 0.0f;
        _S625[int(20)] = 0.0f;
        _S625[int(21)] = 0.0f;
        _S625[int(22)] = 0.0f;
        _S625[int(23)] = 0.0f;
        _S625[int(24)] = 0.0f;
        _S625[int(25)] = 0.0f;
        _S625[int(26)] = 0.0f;
        _S625[int(27)] = 0.0f;
        _S625[int(28)] = 0.0f;
        _S625[int(29)] = 0.0f;
        _S625[int(30)] = 0.0f;
        _S625[int(31)] = 0.0f;
        _S625[int(32)] = 0.0f;
        _S625[int(5)] = _S614;
        _S625[int(4)] = _S615;
        _S625[int(3)] = _S622;
        _S625[int(2)] = _S623;
        _S625[int(6)] = _S610;
        float _S626 = _S571 + _S625[int(1)];
        float _S627 = _S572 + _S625[int(2)];
        float _S628 = _S573 + _S625[int(3)];
        float _S629 = _S574 + _S625[int(4)];
        float _S630 = _S575 + _S625[int(5)];
        float _S631 = _S576 + _S625[int(6)];
        float _S632 = _S577 + _S625[int(7)];
        float _S633 = _S578 + _S625[int(8)];
        float _S634 = _S579 + _S625[int(9)];
        float _S635 = _S580 + _S625[int(10)];
        float _S636 = _S581 + _S625[int(11)];
        float _S637 = _S582 + _S625[int(12)];
        float _S638 = _S583 + _S625[int(13)];
        float _S639 = _S584 + _S625[int(14)];
        float _S640 = _S585 + _S625[int(15)];
        float _S641 = _S586 + _S625[int(16)];
        float _S642 = _S587 + _S625[int(17)];
        float _S643 = _S588 + _S625[int(18)];
        float _S644 = _S589 + _S625[int(19)];
        float _S645 = _S590 + _S625[int(20)];
        float _S646 = _S591 + _S625[int(21)];
        float _S647 = _S592 + _S625[int(22)];
        float _S648 = _S593 + _S625[int(23)];
        float _S649 = _S594 + _S625[int(24)];
        float _S650 = _S595 + _S625[int(25)];
        float _S651 = _S596 + _S625[int(26)];
        float _S652 = _S597 + _S625[int(27)];
        float _S653 = _S598 + _S625[int(28)];
        float _S654 = _S599 + _S625[int(29)];
        float _S655 = _S600 + _S625[int(30)];
        float _S656 = _S601 + _S625[int(31)];
        float _S657 = _S602 + _S625[int(32)];
        _S603[int(0)] = _S570 + _S625[int(0)];
        _S603[int(1)] = _S626;
        _S603[int(2)] = _S627;
        _S603[int(3)] = _S628;
        _S603[int(4)] = _S629;
        _S603[int(5)] = _S630;
        _S603[int(6)] = _S631;
        _S603[int(7)] = _S632;
        _S603[int(8)] = _S633;
        _S603[int(9)] = _S634;
        _S603[int(10)] = _S635;
        _S603[int(11)] = _S636;
        _S603[int(12)] = _S637;
        _S603[int(13)] = _S638;
        _S603[int(14)] = _S639;
        _S603[int(15)] = _S640;
        _S603[int(16)] = _S641;
        _S603[int(17)] = _S642;
        _S603[int(18)] = _S643;
        _S603[int(19)] = _S644;
        _S603[int(20)] = _S645;
        _S603[int(21)] = _S646;
        _S603[int(22)] = _S647;
        _S603[int(23)] = _S648;
        _S603[int(24)] = _S649;
        _S603[int(25)] = _S650;
        _S603[int(26)] = _S651;
        _S603[int(27)] = _S652;
        _S603[int(28)] = _S653;
        _S603[int(29)] = _S654;
        _S603[int(30)] = _S655;
        _S603[int(31)] = _S656;
        _S603[int(32)] = _S657;
        _S460 = _S624;
    }
    else
    {
        _S603[int(0)] = _S570;
        _S603[int(1)] = _S571;
        _S603[int(2)] = _S572;
        _S603[int(3)] = _S573;
        _S603[int(4)] = _S574;
        _S603[int(5)] = _S575;
        _S603[int(6)] = _S576;
        _S603[int(7)] = _S577;
        _S603[int(8)] = _S578;
        _S603[int(9)] = _S579;
        _S603[int(10)] = _S580;
        _S603[int(11)] = _S581;
        _S603[int(12)] = _S582;
        _S603[int(13)] = _S583;
        _S603[int(14)] = _S584;
        _S603[int(15)] = _S585;
        _S603[int(16)] = _S586;
        _S603[int(17)] = _S587;
        _S603[int(18)] = _S588;
        _S603[int(19)] = _S589;
        _S603[int(20)] = _S590;
        _S603[int(21)] = _S591;
        _S603[int(22)] = _S592;
        _S603[int(23)] = _S593;
        _S603[int(24)] = _S594;
        _S603[int(25)] = _S595;
        _S603[int(26)] = _S596;
        _S603[int(27)] = _S597;
        _S603[int(28)] = _S598;
        _S603[int(29)] = _S599;
        _S603[int(30)] = _S600;
        _S603[int(31)] = _S601;
        _S603[int(32)] = _S602;
        _S460 = 0.0f;
    }
    if(_S458)
    {
        FixedArray<float, 33>  _S658;
        _S658[int(0)] = 0.0f;
        _S658[int(1)] = 0.0f;
        _S658[int(2)] = 0.0f;
        _S658[int(3)] = 0.0f;
        _S658[int(4)] = 0.0f;
        _S658[int(5)] = 0.0f;
        _S658[int(6)] = 0.0f;
        _S658[int(7)] = 0.0f;
        _S658[int(8)] = 0.0f;
        _S658[int(9)] = 0.0f;
        _S658[int(10)] = 0.0f;
        _S658[int(11)] = 0.0f;
        _S658[int(12)] = 0.0f;
        _S658[int(13)] = 0.0f;
        _S658[int(14)] = 0.0f;
        _S658[int(15)] = 0.0f;
        _S658[int(16)] = 0.0f;
        _S658[int(17)] = 0.0f;
        _S658[int(18)] = 0.0f;
        _S658[int(19)] = 0.0f;
        _S658[int(20)] = 0.0f;
        _S658[int(21)] = 0.0f;
        _S658[int(22)] = 0.0f;
        _S658[int(23)] = 0.0f;
        _S658[int(24)] = 0.0f;
        _S658[int(25)] = 0.0f;
        _S658[int(26)] = 0.0f;
        _S658[int(27)] = 0.0f;
        _S658[int(28)] = 0.0f;
        _S658[int(29)] = 0.0f;
        _S658[int(30)] = 0.0f;
        _S658[int(31)] = 0.0f;
        _S658[int(32)] = 0.0f;
        _S658[int(3)] = 0.0f;
        float _S659 = _S603[int(1)] + _S658[int(1)];
        float _S660 = _S603[int(2)] + _S658[int(2)];
        float _S661 = _S603[int(3)] + _S658[int(3)];
        float _S662 = _S603[int(4)] + _S658[int(4)];
        float _S663 = _S603[int(5)] + _S658[int(5)];
        float _S664 = _S603[int(6)] + _S658[int(6)];
        float _S665 = _S603[int(7)] + _S658[int(7)];
        float _S666 = _S603[int(8)] + _S658[int(8)];
        float _S667 = _S603[int(9)] + _S658[int(9)];
        float _S668 = _S603[int(10)] + _S658[int(10)];
        float _S669 = _S603[int(11)] + _S658[int(11)];
        float _S670 = _S603[int(12)] + _S658[int(12)];
        float _S671 = _S603[int(13)] + _S658[int(13)];
        float _S672 = _S603[int(14)] + _S658[int(14)];
        float _S673 = _S603[int(15)] + _S658[int(15)];
        float _S674 = _S603[int(16)] + _S658[int(16)];
        float _S675 = _S603[int(17)] + _S658[int(17)];
        float _S676 = _S603[int(18)] + _S658[int(18)];
        float _S677 = _S603[int(19)] + _S658[int(19)];
        float _S678 = _S603[int(20)] + _S658[int(20)];
        float _S679 = _S603[int(21)] + _S658[int(21)];
        float _S680 = _S603[int(22)] + _S658[int(22)];
        float _S681 = _S603[int(23)] + _S658[int(23)];
        float _S682 = _S603[int(24)] + _S658[int(24)];
        float _S683 = _S603[int(25)] + _S658[int(25)];
        float _S684 = _S603[int(26)] + _S658[int(26)];
        float _S685 = _S603[int(27)] + _S658[int(27)];
        float _S686 = _S603[int(28)] + _S658[int(28)];
        float _S687 = _S603[int(29)] + _S658[int(29)];
        float _S688 = _S603[int(30)] + _S658[int(30)];
        float _S689 = _S603[int(31)] + _S658[int(31)];
        float _S690 = _S603[int(32)] + _S658[int(32)];
        _S603[int(0)] = _S603[int(0)] + _S658[int(0)];
        _S603[int(1)] = _S659;
        _S603[int(2)] = _S660;
        _S603[int(3)] = _S661;
        _S603[int(4)] = _S662;
        _S603[int(5)] = _S663;
        _S603[int(6)] = _S664;
        _S603[int(7)] = _S665;
        _S603[int(8)] = _S666;
        _S603[int(9)] = _S667;
        _S603[int(10)] = _S668;
        _S603[int(11)] = _S669;
        _S603[int(12)] = _S670;
        _S603[int(13)] = _S671;
        _S603[int(14)] = _S672;
        _S603[int(15)] = _S673;
        _S603[int(16)] = _S674;
        _S603[int(17)] = _S675;
        _S603[int(18)] = _S676;
        _S603[int(19)] = _S677;
        _S603[int(20)] = _S678;
        _S603[int(21)] = _S679;
        _S603[int(22)] = _S680;
        _S603[int(23)] = _S681;
        _S603[int(24)] = _S682;
        _S603[int(25)] = _S683;
        _S603[int(26)] = _S684;
        _S603[int(27)] = _S685;
        _S603[int(28)] = _S686;
        _S603[int(29)] = _S687;
        _S603[int(30)] = _S688;
        _S603[int(31)] = _S689;
        _S603[int(32)] = _S690;
    }
    FixedArray<float, 33>  _S691;
    _S691[int(0)] = 0.0f;
    _S691[int(1)] = 0.0f;
    _S691[int(2)] = 0.0f;
    _S691[int(3)] = 0.0f;
    _S691[int(4)] = 0.0f;
    _S691[int(5)] = 0.0f;
    _S691[int(6)] = 0.0f;
    _S691[int(7)] = 0.0f;
    _S691[int(8)] = 0.0f;
    _S691[int(9)] = 0.0f;
    _S691[int(10)] = 0.0f;
    _S691[int(11)] = 0.0f;
    _S691[int(12)] = 0.0f;
    _S691[int(13)] = 0.0f;
    _S691[int(14)] = 0.0f;
    _S691[int(15)] = 0.0f;
    _S691[int(16)] = 0.0f;
    _S691[int(17)] = 0.0f;
    _S691[int(18)] = 0.0f;
    _S691[int(19)] = 0.0f;
    _S691[int(20)] = 0.0f;
    _S691[int(21)] = 0.0f;
    _S691[int(22)] = 0.0f;
    _S691[int(23)] = 0.0f;
    _S691[int(24)] = 0.0f;
    _S691[int(25)] = 0.0f;
    _S691[int(26)] = 0.0f;
    _S691[int(27)] = 0.0f;
    _S691[int(28)] = 0.0f;
    _S691[int(29)] = 0.0f;
    _S691[int(30)] = 0.0f;
    _S691[int(31)] = 0.0f;
    _S691[int(32)] = 0.0f;
    _S691[int(22)] = _S460;
    float _S692 = _S603[int(0)] + _S691[int(0)];
    float _S693 = _S603[int(1)] + _S691[int(1)];
    float _S694 = _S603[int(2)] + _S691[int(2)];
    float _S695 = _S603[int(3)] + _S691[int(3)];
    float _S696 = _S603[int(4)] + _S691[int(4)];
    float _S697 = _S603[int(5)] + _S691[int(5)];
    float _S698 = _S603[int(6)] + _S691[int(6)];
    float _S699 = _S603[int(7)] + _S691[int(7)];
    float _S700 = _S603[int(8)] + _S691[int(8)];
    float _S701 = _S603[int(9)] + _S691[int(9)];
    float _S702 = _S603[int(10)] + _S691[int(10)];
    float _S703 = _S603[int(11)] + _S691[int(11)];
    float _S704 = _S603[int(12)] + _S691[int(12)];
    float _S705 = _S603[int(13)] + _S691[int(13)];
    float _S706 = _S603[int(14)] + _S691[int(14)];
    float _S707 = _S603[int(15)] + _S691[int(15)];
    float _S708 = _S603[int(16)] + _S691[int(16)];
    float _S709 = _S603[int(17)] + _S691[int(17)];
    float _S710 = _S603[int(18)] + _S691[int(18)];
    float _S711 = _S603[int(19)] + _S691[int(19)];
    float _S712 = _S603[int(20)] + _S691[int(20)];
    float _S713 = _S603[int(21)] + _S691[int(21)];
    float _S714 = _S603[int(22)] + _S691[int(22)];
    float _S715 = _S603[int(23)] + _S691[int(23)];
    float _S716 = _S603[int(24)] + _S691[int(24)];
    float _S717 = _S603[int(25)] + _S691[int(25)];
    float _S718 = _S603[int(26)] + _S691[int(26)];
    float _S719 = _S603[int(27)] + _S691[int(27)];
    float _S720 = _S603[int(28)] + _S691[int(28)];
    float _S721 = _S603[int(29)] + _S691[int(29)];
    float _S722 = _S603[int(30)] + _S691[int(30)];
    float _S723 = _S603[int(31)] + _S691[int(31)];
    float _S724 = _S603[int(32)] + _S691[int(32)];
    if(_S449)
    {
        float _S725 = -10.0f * _S509;
        DiffPair_float_0 _S726;
        (&_S726)->primal_0 = _S450;
        (&_S726)->differential_0 = 0.0f;
        s_bwd_prop_log10_0(&_S726, _S725);
        DiffPair_float_0 _S727;
        (&_S727)->primal_0 = _S451;
        (&_S727)->differential_0 = 0.0f;
        DiffPair_float_0 _S728;
        (&_S728)->primal_0 = 1.00000001335143196e-10f;
        (&_S728)->differential_0 = 0.0f;
        _d_max_0(&_S727, &_S728, _S726.differential_0);
        float _S729 = _S727.differential_0 / _S452;
        float _S730 = _S453 * - _S729;
        float _S731 = _S454 * _S729;
        DiffPair_float_0 _S732;
        (&_S732)->primal_0 = _S446[int(21)];
        (&_S732)->differential_0 = 0.0f;
        DiffPair_float_0 _S733;
        (&_S733)->primal_0 = 1.0f;
        (&_S733)->differential_0 = 0.0f;
        _d_max_0(&_S732, &_S733, _S730);
        float _S734 = _S732.differential_0 + _S542.differential_0;
        FixedArray<float, 33>  _S735;
        _S735[int(0)] = 0.0f;
        _S735[int(1)] = 0.0f;
        _S735[int(2)] = 0.0f;
        _S735[int(3)] = 0.0f;
        _S735[int(4)] = 0.0f;
        _S735[int(5)] = 0.0f;
        _S735[int(6)] = 0.0f;
        _S735[int(7)] = 0.0f;
        _S735[int(8)] = 0.0f;
        _S735[int(9)] = 0.0f;
        _S735[int(10)] = 0.0f;
        _S735[int(11)] = 0.0f;
        _S735[int(12)] = 0.0f;
        _S735[int(13)] = 0.0f;
        _S735[int(14)] = 0.0f;
        _S735[int(15)] = 0.0f;
        _S735[int(16)] = 0.0f;
        _S735[int(17)] = 0.0f;
        _S735[int(18)] = 0.0f;
        _S735[int(19)] = 0.0f;
        _S735[int(20)] = 0.0f;
        _S735[int(21)] = 0.0f;
        _S735[int(22)] = 0.0f;
        _S735[int(23)] = 0.0f;
        _S735[int(24)] = 0.0f;
        _S735[int(25)] = 0.0f;
        _S735[int(26)] = 0.0f;
        _S735[int(27)] = 0.0f;
        _S735[int(28)] = 0.0f;
        _S735[int(29)] = 0.0f;
        _S735[int(30)] = 0.0f;
        _S735[int(31)] = 0.0f;
        _S735[int(32)] = 0.0f;
        _S735[int(1)] = _S731;
        float _S736 = _S692 + _S735[int(0)];
        float _S737 = _S693 + _S735[int(1)];
        float _S738 = _S694 + _S735[int(2)];
        float _S739 = _S695 + _S735[int(3)];
        float _S740 = _S696 + _S735[int(4)];
        float _S741 = _S697 + _S735[int(5)];
        float _S742 = _S698 + _S735[int(6)];
        float _S743 = _S699 + _S735[int(7)];
        float _S744 = _S700 + _S735[int(8)];
        float _S745 = _S701 + _S735[int(9)];
        float _S746 = _S702 + _S735[int(10)];
        float _S747 = _S703 + _S735[int(11)];
        float _S748 = _S704 + _S735[int(12)];
        float _S749 = _S705 + _S735[int(13)];
        float _S750 = _S706 + _S735[int(14)];
        float _S751 = _S707 + _S735[int(15)];
        float _S752 = _S708 + _S735[int(16)];
        float _S753 = _S709 + _S735[int(17)];
        float _S754 = _S710 + _S735[int(18)];
        float _S755 = _S711 + _S735[int(19)];
        float _S756 = _S712 + _S735[int(20)];
        float _S757 = _S713 + _S735[int(21)];
        float _S758 = _S714 + _S735[int(22)];
        float _S759 = _S715 + _S735[int(23)];
        float _S760 = _S716 + _S735[int(24)];
        float _S761 = _S717 + _S735[int(25)];
        float _S762 = _S718 + _S735[int(26)];
        float _S763 = _S719 + _S735[int(27)];
        float _S764 = _S720 + _S735[int(28)];
        float _S765 = _S721 + _S735[int(29)];
        float _S766 = _S722 + _S735[int(30)];
        float _S767 = _S723 + _S735[int(31)];
        float _S768 = _S724 + _S735[int(32)];
        _S450 = _S734;
        _S603[int(0)] = _S736;
        _S603[int(1)] = _S737;
        _S603[int(2)] = _S738;
        _S603[int(3)] = _S739;
        _S603[int(4)] = _S740;
        _S603[int(5)] = _S741;
        _S603[int(6)] = _S742;
        _S603[int(7)] = _S743;
        _S603[int(8)] = _S744;
        _S603[int(9)] = _S745;
        _S603[int(10)] = _S746;
        _S603[int(11)] = _S747;
        _S603[int(12)] = _S748;
        _S603[int(13)] = _S749;
        _S603[int(14)] = _S750;
        _S603[int(15)] = _S751;
        _S603[int(16)] = _S752;
        _S603[int(17)] = _S753;
        _S603[int(18)] = _S754;
        _S603[int(19)] = _S755;
        _S603[int(20)] = _S756;
        _S603[int(21)] = _S757;
        _S603[int(22)] = _S758;
        _S603[int(23)] = _S759;
        _S603[int(24)] = _S760;
        _S603[int(25)] = _S761;
        _S603[int(26)] = _S762;
        _S603[int(27)] = _S763;
        _S603[int(28)] = _S764;
        _S603[int(29)] = _S765;
        _S603[int(30)] = _S766;
        _S603[int(31)] = _S767;
        _S603[int(32)] = _S768;
    }
    else
    {
        _S450 = _S542.differential_0;
        _S603[int(0)] = _S692;
        _S603[int(1)] = _S693;
        _S603[int(2)] = _S694;
        _S603[int(3)] = _S695;
        _S603[int(4)] = _S696;
        _S603[int(5)] = _S697;
        _S603[int(6)] = _S698;
        _S603[int(7)] = _S699;
        _S603[int(8)] = _S700;
        _S603[int(9)] = _S701;
        _S603[int(10)] = _S702;
        _S603[int(11)] = _S703;
        _S603[int(12)] = _S704;
        _S603[int(13)] = _S705;
        _S603[int(14)] = _S706;
        _S603[int(15)] = _S707;
        _S603[int(16)] = _S708;
        _S603[int(17)] = _S709;
        _S603[int(18)] = _S710;
        _S603[int(19)] = _S711;
        _S603[int(20)] = _S712;
        _S603[int(21)] = _S713;
        _S603[int(22)] = _S714;
        _S603[int(23)] = _S715;
        _S603[int(24)] = _S716;
        _S603[int(25)] = _S717;
        _S603[int(26)] = _S718;
        _S603[int(27)] = _S719;
        _S603[int(28)] = _S720;
        _S603[int(29)] = _S721;
        _S603[int(30)] = _S722;
        _S603[int(31)] = _S723;
        _S603[int(32)] = _S724;
    }
    float _S769 = _S508 / _S448;
    float _S770 = _S446[int(0)] * - _S769;
    float _S771 = _S447 * _S769;
    DiffPair_float_0 _S772;
    (&_S772)->primal_0 = _S446[int(32)];
    (&_S772)->differential_0 = 0.0f;
    DiffPair_float_0 _S773;
    (&_S773)->primal_0 = 1.0f;
    (&_S773)->differential_0 = 0.0f;
    _d_max_0(&_S772, &_S773, _S770);
    FixedArray<float, 33>  _S774;
    _S774[int(0)] = 0.0f;
    _S774[int(1)] = 0.0f;
    _S774[int(2)] = 0.0f;
    _S774[int(3)] = 0.0f;
    _S774[int(4)] = 0.0f;
    _S774[int(5)] = 0.0f;
    _S774[int(6)] = 0.0f;
    _S774[int(7)] = 0.0f;
    _S774[int(8)] = 0.0f;
    _S774[int(9)] = 0.0f;
    _S774[int(10)] = 0.0f;
    _S774[int(11)] = 0.0f;
    _S774[int(12)] = 0.0f;
    _S774[int(13)] = 0.0f;
    _S774[int(14)] = 0.0f;
    _S774[int(15)] = 0.0f;
    _S774[int(16)] = 0.0f;
    _S774[int(17)] = 0.0f;
    _S774[int(18)] = 0.0f;
    _S774[int(19)] = 0.0f;
    _S774[int(20)] = 0.0f;
    _S774[int(21)] = 0.0f;
    _S774[int(22)] = 0.0f;
    _S774[int(23)] = 0.0f;
    _S774[int(24)] = 0.0f;
    _S774[int(25)] = 0.0f;
    _S774[int(26)] = 0.0f;
    _S774[int(27)] = 0.0f;
    _S774[int(28)] = 0.0f;
    _S774[int(29)] = 0.0f;
    _S774[int(30)] = 0.0f;
    _S774[int(31)] = 0.0f;
    _S774[int(32)] = 0.0f;
    _S774[int(21)] = _S450;
    _S774[int(32)] = _S772.differential_0;
    _S774[int(0)] = _S771;
    FixedArray<float, 33>  _S775 = {
        _S603[int(0)] + _S774[int(0)], _S603[int(1)] + _S774[int(1)], _S603[int(2)] + _S774[int(2)], _S603[int(3)] + _S774[int(3)], _S603[int(4)] + _S774[int(4)], _S603[int(5)] + _S774[int(5)], _S603[int(6)] + _S774[int(6)], _S603[int(7)] + _S774[int(7)], _S603[int(8)] + _S774[int(8)], _S603[int(9)] + _S774[int(9)], _S603[int(10)] + _S774[int(10)], _S603[int(11)] + _S774[int(11)], _S603[int(12)] + _S774[int(12)], _S603[int(13)] + _S774[int(13)], _S603[int(14)] + _S774[int(14)], _S603[int(15)] + _S774[int(15)], _S603[int(16)] + _S774[int(16)], _S603[int(17)] + _S774[int(17)], _S603[int(18)] + _S774[int(18)], _S603[int(19)] + _S774[int(19)], _S603[int(20)] + _S774[int(20)], _S603[int(21)] + _S774[int(21)], _S603[int(22)] + _S774[int(22)], _S603[int(23)] + _S774[int(23)], _S603[int(24)] + _S774[int(24)], _S603[int(25)] + _S774[int(25)], _S603[int(26)] + _S774[int(26)], _S603[int(27)] + _S774[int(27)], _S603[int(28)] + _S774[int(28)], _S603[int(29)] + _S774[int(29)], _S603[int(30)] + _S774[int(30)], _S603[int(31)] + _S774[int(31)], _S603[int(32)] + _S774[int(32)]
    };
    dpraw_losses_0->primal_0 = dpraw_losses_0->primal_0;
    dpraw_losses_0->differential_0 = _S775;
    return;
}

inline __device__ void s_bwd_per_pixel_losses_reduce_0(DiffPair_arrayx3Cfloatx2C33x3E_0 * _S776, FixedArray<float, 20>  * _S777, FixedArray<float, 14>  * _S778)
{
    s_bwd_prop_per_pixel_losses_reduce_0(_S776, _S777, _S778);
    return;
}

inline __device__ void per_pixel_losses_reduce_bwd(FixedArray<float, 33>  raw_losses_1, FixedArray<float, 20>  weights_5, FixedArray<float, 14>  v_losses_1, FixedArray<float, 33>  * _S779)
{
    FixedArray<float, 33>  _S780 = { 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f };
    DiffPair_arrayx3Cfloatx2C33x3E_0 dp_raw_losses_0;
    (&dp_raw_losses_0)->primal_0 = raw_losses_1;
    (&dp_raw_losses_0)->differential_0 = _S780;
    FixedArray<float, 20>  _S781 = weights_5;
    FixedArray<float, 14>  _S782 = v_losses_1;
    s_bwd_per_pixel_losses_reduce_0(&dp_raw_losses_0, &_S781, &_S782);
    *_S779 = (&dp_raw_losses_0)->differential_0;
    return;
}

