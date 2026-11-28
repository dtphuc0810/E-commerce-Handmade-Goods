package com.example.OneNightProject.product.service;

import com.example.OneNightProject.product.dto.request.SaveCustomizationRequest;
import com.example.OneNightProject.product.dto.response.CustomizationResponse;

public interface CustomizationService {

    void saveCustomization(
            String authHeader,
            Long productId,
            SaveCustomizationRequest request
    );

    CustomizationResponse getCustomization(
            String authHeader,
            Long productId
    );

    /**
     * Lấy cấu hình tùy chỉnh cho khách hàng xem (không kiểm tra quyền sở hữu seller),
     * chỉ trả về các custom field đang active của sản phẩm.
     */
    CustomizationResponse getPublicCustomization(
            Long productId
    );

    CustomizationResponse getCustomizationUserPage(Long productId);
}
