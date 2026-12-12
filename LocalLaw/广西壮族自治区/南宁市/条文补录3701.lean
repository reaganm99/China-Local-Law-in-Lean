import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十四条（节选）　住宅建设项目达到相应人口规模的，应当按照本条例第十一条、第十二条的规定规划设置和配套建设非营利性中小学校、幼儿园。
条件履责分支核对
-/
def check_b0480dd66ff8_14 : Rule := ⟨"住宅建设项目达到相应人口规模的", .caseFact, "", .duty, "按照本条例第十一条、第十二条的规定规划设置和配套建设非营利性中小学校、幼儿园"⟩
theorem rule_b0480dd66ff8_14 (e : Evidence) :
    favorable (review check_b0480dd66ff8_14 e) ↔ supported check_b0480dd66ff8_14 e :=
  review_iff check_b0480dd66ff8_14 e
example : tests check_b0480dd66ff8_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十二条（节选）　对存在权属争议的中小学校、幼儿园用地，在争议解决前，任何单位和个人不得改变其土地利用现状。
事前禁令分支核对
-/
def check_b0480dd66ff8_22 : Rule := ⟨"对存在权属争议的中小学校、幼儿园用地，在争议解决前", .before, "任何单位和个人", .ban, "改变其土地利用现状"⟩
theorem rule_b0480dd66ff8_22 (e : Evidence) :
    favorable (review check_b0480dd66ff8_22 e) ↔ supported check_b0480dd66ff8_22 e :=
  review_iff check_b0480dd66ff8_22 e
example : tests check_b0480dd66ff8_22 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十八条（节选）　市、县（区）人民政府在实施旧区改造时，改造区域内现有中小学校、幼儿园生均校园用地面积低于本条例第十一条、第十二条规定标准的，应当按照标准增加学校、幼儿园用地。
条件履责分支核对
-/
def check_b0480dd66ff8_28 : Rule := ⟨"市、县（区）人民政府在实施旧区改造时，改造区域内现有中小学校、幼儿园生均校园用地面积低于本条例第十一条、第十二条规定标准的", .caseFact, "", .duty, "按照标准增加学校、幼儿园用地"⟩
theorem rule_b0480dd66ff8_28 (e : Evidence) :
    favorable (review check_b0480dd66ff8_28 e) ↔ supported check_b0480dd66ff8_28 e :=
  review_iff check_b0480dd66ff8_28 e
example : tests check_b0480dd66ff8_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十七条（节选）　在五象岭核心保护区和综合利用区范围内进行建设活动的，应当制定包含污染防治和水土保持等环境保护内容的专项施工方案并实施，避免和减少对周边植被、水体、地形地貌等自然景观的影响。
条件履责分支核对
-/
def check_ae646ead47a4_17 : Rule := ⟨"在五象岭核心保护区和综合利用区范围内进行建设活动的", .caseFact, "", .duty, "制定包含污染防治和水土保持等环境保护内容的专项施工方案并实施，避免和减少对周边植被、水体、地形地貌等自然景观的影响"⟩
theorem rule_ae646ead47a4_17 (e : Evidence) :
    favorable (review check_ae646ead47a4_17 e) ↔ supported check_ae646ead47a4_17 e :=
  review_iff check_ae646ead47a4_17 e
example : tests check_ae646ead47a4_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十条（节选）　需要冠以中国、中华、全国、国家、东盟等字样的会展活动以及涉外会展活动，举办单位按照国家有关规定办理审批或者备案手续时，市人民政府商务部门应当予以协助。
当时履责分支核对
-/
def check_b283db976a91_20 : Rule := ⟨"需要冠以中国、中华、全国、国家、东盟等字样的会展活动以及涉外会展活动，举办单位按照国家有关规定办理审批或者备案手续时", .atEvent, "市人民政府商务部门", .duty, "予以协助"⟩
theorem rule_b283db976a91_20 (e : Evidence) :
    favorable (review check_b283db976a91_20 e) ↔ supported check_b283db976a91_20 e :=
  review_iff check_b283db976a91_20 e
example : tests check_b283db976a91_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十条（节选）　严格限制在地质灾害易发区规划建设公园，确需建设的，应当开展建设项目地质灾害危险性评估。
条件履责分支核对
-/
def check_53f630ee850d_10 : Rule := ⟨"严格限制在地质灾害易发区规划建设公园，确需建设的", .caseFact, "", .duty, "开展建设项目地质灾害危险性评估"⟩
theorem rule_53f630ee850d_10 (e : Evidence) :
    favorable (review check_53f630ee850d_10 e) ↔ supported check_53f630ee850d_10 e :=
  review_iff check_53f630ee850d_10 e
example : tests check_53f630ee850d_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经过两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_1cf7b48db569_37 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经过两次常务委员会会议审议后交付表决"⟩
theorem rule_1cf7b48db569_37 (e : Evidence) :
    favorable (review check_1cf7b48db569_37 e) ↔ supported check_1cf7b48db569_37 e :=
  review_iff check_1cf7b48db569_37 e
example : tests check_1cf7b48db569_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十七条（节选）　城市轨道交通建设需要迁移管廊（线）的，管廊（线）产权单位应当予以配合，迁移费用由城市轨道交通建设单位承担；
条件履责分支核对
-/
def check_809b243de5be_17 : Rule := ⟨"城市轨道交通建设需要迁移管廊（线）的", .caseFact, "管廊（线）产权单位", .duty, "予以配合，迁移费用由城市轨道交通建设单位承担"⟩
theorem rule_809b243de5be_17 (e : Evidence) :
    favorable (review check_809b243de5be_17 e) ↔ supported check_809b243de5be_17 e :=
  review_iff check_809b243de5be_17 e
example : tests check_809b243de5be_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第十条（节选）　城镇排水管道工程和配套建设排水管道的新建、改建、扩建建设工程，在管道工程覆土前，建设单位应当委托有资质的工程测量单位进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图。
事前履责分支核对
-/
def check_67da9d6cf326_10 : Rule := ⟨"城镇排水管道工程和配套建设排水管道的新建、改建、扩建建设工程，在管道工程覆土前", .before, "建设单位", .duty, "委托有资质的工程测量单位进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图"⟩
theorem rule_67da9d6cf326_10 (e : Evidence) :
    favorable (review check_67da9d6cf326_10 e) ↔ supported check_67da9d6cf326_10 e :=
  review_iff check_67da9d6cf326_10 e
example : tests check_67da9d6cf326_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第二十三条（节选）　灭火救援结束后，应当立即返还，造成损失的依法予以补偿。
事后履责分支核对
-/
def check_4ce3e9d15f02_23 : Rule := ⟨"灭火救援结束后", .after, "", .duty, "立即返还，造成损失的依法予以补偿"⟩
theorem rule_4ce3e9d15f02_23 (e : Evidence) :
    favorable (review check_4ce3e9d15f02_23 e) ↔ supported check_4ce3e9d15f02_23 e :=
  review_iff check_4ce3e9d15f02_23 e
example : tests check_4ce3e9d15f02_23 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十六条（节选）　取得清真标识牌的清真食品生产经营者，其生产经营条件符合规划要求的，可以向市民族事务行政主管部门申领清真食品基本供应点标识牌。
条件授权分支核对
-/
def check_5663b490f8fb_16 : Rule := ⟨"取得清真标识牌的清真食品生产经营者，其生产经营条件符合规划要求的", .caseFact, "", .permission, "向市民族事务行政主管部门申领清真食品基本供应点标识牌"⟩
theorem rule_5663b490f8fb_16 (e : Evidence) :
    favorable (review check_5663b490f8fb_16 e) ↔ supported check_5663b490f8fb_16 e :=
  review_iff check_5663b490f8fb_16 e
example : tests check_5663b490f8fb_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第十九条（节选）　新建居民住宅使用管道燃气的，应当配套安装燃气泄漏报警切断装置，相关费用纳入房屋建设成本。
条件履责分支核对
-/
def check_03e98c852a3e_19 : Rule := ⟨"新建居民住宅使用管道燃气的", .caseFact, "", .duty, "配套安装燃气泄漏报警切断装置，相关费用纳入房屋建设成本"⟩
theorem rule_03e98c852a3e_19 (e : Evidence) :
    favorable (review check_03e98c852a3e_19 e) ↔ supported check_03e98c852a3e_19 e :=
  review_iff check_03e98c852a3e_19 e
example : tests check_03e98c852a3e_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十八条（节选）　施工作业向周围生活环境排放噪声的，施工单位应当使用低噪声机械或采取有效的噪声污染防治措施，使噪声的排放符合国家规定的施工场界环境噪声排放标准。
条件履责分支核对
-/
def check_19822b9404c3_18 : Rule := ⟨"施工作业向周围生活环境排放噪声的", .caseFact, "施工单位", .duty, "使用低噪声机械或采取有效的噪声污染防治措施，使噪声的排放符合国家规定的施工场界环境噪声排放标准"⟩
theorem rule_19822b9404c3_18 (e : Evidence) :
    favorable (review check_19822b9404c3_18 e) ↔ supported check_19822b9404c3_18 e :=
  review_iff check_19822b9404c3_18 e
example : tests check_19822b9404c3_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十三条（节选）　新建、改建、扩建的高速公路、城市主干道、铁路、轻轨等交通干线，经过已有的噪声敏感建筑物集中区域时，应当采取噪声污染防治措施。
当时履责分支核对
-/
def check_19822b9404c3_23 : Rule := ⟨"新建、改建、扩建的高速公路、城市主干道、铁路、轻轨等交通干线，经过已有的噪声敏感建筑物集中区域时", .atEvent, "", .duty, "采取噪声污染防治措施"⟩
theorem rule_19822b9404c3_23 (e : Evidence) :
    favorable (review check_19822b9404c3_23 e) ↔ supported check_19822b9404c3_23 e :=
  review_iff check_19822b9404c3_23 e
example : tests check_19822b9404c3_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第二十七条（节选）　生活垃圾处置单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类标准的，应当要求生活垃圾收集、运输单位按照规定重新分类；
条件履责分支核对
-/
def check_6a263c1c4962_27 : Rule := ⟨"生活垃圾处置单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类标准的", .caseFact, "", .duty, "要求生活垃圾收集、运输单位按照规定重新分类"⟩
theorem rule_6a263c1c4962_27 (e : Evidence) :
    favorable (review check_6a263c1c4962_27 e) ↔ supported check_6a263c1c4962_27 e :=
  review_iff check_6a263c1c4962_27 e
example : tests check_6a263c1c4962_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十二条（节选）　在室内充电的，应当落实隔离、监护等防范措施，防止发生火灾。
条件履责分支核对
-/
def check_35a80e532b79_32 : Rule := ⟨"在室内充电的", .caseFact, "", .duty, "落实隔离、监护等防范措施，防止发生火灾"⟩
theorem rule_35a80e532b79_32 (e : Evidence) :
    favorable (review check_35a80e532b79_32 e) ↔ supported check_35a80e532b79_32 e :=
  review_iff check_35a80e532b79_32 e
example : tests check_35a80e532b79_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十九条（节选）　在夜间没有路灯、照明不良或者遇有雾、霾、雨等低能见度情况下行驶时，应当开启前照灯。
当时履责分支核对
-/
def check_c0ea741b3101_29 : Rule := ⟨"在夜间没有路灯、照明不良或者遇有雾、霾、雨等低能见度情况下行驶时", .atEvent, "", .duty, "开启前照灯"⟩
theorem rule_c0ea741b3101_29 (e : Evidence) :
    favorable (review check_c0ea741b3101_29 e) ↔ supported check_c0ea741b3101_29 e :=
  review_iff check_c0ea741b3101_29 e
example : tests check_c0ea741b3101_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第三十条（节选）　残疾人机动轮椅车上道路行驶的，驾驶人应当随身携带车辆行驶证，车辆外部明显位置有残疾人专用车标志。
条件履责分支核对
-/
def check_c0ea741b3101_30 : Rule := ⟨"残疾人机动轮椅车上道路行驶的", .caseFact, "驾驶人", .duty, "随身携带车辆行驶证，车辆外部明显位置有残疾人专用车标志"⟩
theorem rule_c0ea741b3101_30 (e : Evidence) :
    favorable (review check_c0ea741b3101_30 e) ↔ supported check_c0ea741b3101_30 e :=
  review_iff check_c0ea741b3101_30 e
example : tests check_c0ea741b3101_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第二十二条（节选）　在邕江滨水区域内下水游泳、垂钓的，应当遵守活动秩序要求，做好安全防护措施。
条件履责分支核对
-/
def check_720546f42490_22 : Rule := ⟨"在邕江滨水区域内下水游泳、垂钓的", .caseFact, "", .duty, "遵守活动秩序要求，做好安全防护措施"⟩
theorem rule_720546f42490_22 (e : Evidence) :
    favorable (review check_720546f42490_22 e) ↔ supported check_720546f42490_22 e :=
  review_iff check_720546f42490_22 e
example : tests check_720546f42490_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第二十五条（节选）　饮用水水源准保护区内新建、改建、扩建和原有的非工业建设项目或者营业场所，其生活污水无法进入生活污水集中处理排水管网的，必须配套建设相应的生活污水处理设施，达标排放。
条件履责分支核对
-/
def check_0c6ee43ad832_25 : Rule := ⟨"饮用水水源准保护区内新建、改建、扩建和原有的非工业建设项目或者营业场所，其生活污水无法进入生活污水集中处理排水管网的", .caseFact, "", .duty, "配套建设相应的生活污水处理设施，达标排放"⟩
theorem rule_0c6ee43ad832_25 (e : Evidence) :
    favorable (review check_0c6ee43ad832_25 e) ↔ supported check_0c6ee43ad832_25 e :=
  review_iff check_0c6ee43ad832_25 e
example : tests check_0c6ee43ad832_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
