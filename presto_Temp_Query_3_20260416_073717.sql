Select 
    item_id,
    shop_id,
    name,
    level1_global_be_category,
    weight as Peso,
    dim_width as Largura,
    dim_length as Comprimento,
    dim_height as Altura,
    'https://admin.listing.shopee.com/product/listing/detail?shopId=' || CAST(shop_id AS varchar) || '&itemId=' || CAST(item_id AS varchar) || '&region=BR' as listing_admin
    From mp_item.dim_item__br_s0_live
where status = 1
AND shop_status = 1
AND seller_status =1
AND level1_global_be_category = 'Home & Living'
AND dim_width > 80
AND dim_length > 80
AND dim_height > 80
AND dim_width = dim_length
AND dim_length = dim_height
limit 1000
;