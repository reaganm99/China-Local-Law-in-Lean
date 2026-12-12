import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十八条（节选）　违反本条例规定，教育、规划、国土、住建等部门及其工作人员有下列情形之一的，由有关行政部门责令限期改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未组织编制、调整或者擅自变更中小学校、幼儿园布局专项规划的；（二）未按照中小学校、幼儿园布局专项规划规划建设的；（三）中小学校、幼儿园建设不符合本条例规定的用地、选址建设标准的；（四）对不符合法律、法规规定要求建设的中小学校、幼儿园项目办理规划、建设许可、竣工验收手续的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举情形择一核对
-/
def check_664e89766914_38 : Rule := ⟨"违反本条例规定，教育、规划、国土、住建等部门及其工作人员有", "下列情形之一的，由有关行政部门责令限期改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "未组织编制、调整或者擅自变更中小学校、幼儿园布局专项规划的", "未按照中小学校、幼儿园布局专项规划规划建设的", ["中小学校、幼儿园建设不符合本条例规定的用地、选址建设标准的", "对不符合法律、法规规定要求建设的中小学校、幼儿园项目办理规划、建设许可、竣工验收手续的", "其他玩忽职守、滥用职权、徇私舞弊的行为"], some "其他玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_664e89766914_38 (e : Evidence) :
    review check_664e89766914_38 e = .triggered ↔ hit check_664e89766914_38 e :=
  hit_iff check_664e89766914_38 e
example : tests check_664e89766914_38 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五十五条（节选）　违反本条例规定，公共体育设施管理单位和受赠单位有下列行为之一的，由市、县（市、区）人民政府体育行政部门责令限期改正；逾期未改正的，对负有责任的主管人员和直接责任人员，依法给予处分：（一）未按照规定的最低时限对公众开放的；（二）未在醒目位置标明设施的安全使用方法或者注意事项的；（三）未建立健全公共体育设施安全管理制度的。
列举行为择一核对
-/
def check_c7284fbcbe79_55 : Rule := ⟨"违反本条例规定，公共体育设施管理单位和受赠单位有", "下列行为之一的，由市、县（市、区）人民政府体育行政部门责令限期改正；逾期未改正的，对负有责任的主管人员和直接责任人员，依法给予处分",
    "未按照规定的最低时限对公众开放的", "未在醒目位置标明设施的安全使用方法或者注意事项的", ["未建立健全公共体育设施安全管理制度的"], none⟩
theorem rule_c7284fbcbe79_55 (e : Evidence) :
    review check_c7284fbcbe79_55 e = .triggered ↔ hit check_c7284fbcbe79_55 e :=
  hit_iff check_c7284fbcbe79_55 e
example : tests check_c7284fbcbe79_55 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第四十二条（节选）　违反本条例规定，有下列行为之一的，由上一级人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）非经法定程序同意占用公园用地或者改变公园用地性质的；（二）擅自改变公园功能的；（三）未按规定设置防灾避难场所的；（四）未按国家规定标准和规范规划、建设公园的；（五）滥用职权、徇私舞弊、玩忽职守的其他行为。
列举行为择一核对
-/
def check_22daefde6d10_42 : Rule := ⟨"违反本条例规定，有", "下列行为之一的，由上一级人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任",
    "非经法定程序同意占用公园用地或者改变公园用地性质的", "擅自改变公园功能的", ["未按规定设置防灾避难场所的", "未按国家规定标准和规范规划、建设公园的", "滥用职权、徇私舞弊、玩忽职守的其他行为"], none⟩
theorem rule_22daefde6d10_42 (e : Evidence) :
    review check_22daefde6d10_42 e = .triggered ↔ hit check_22daefde6d10_42 e :=
  hit_iff check_22daefde6d10_42 e
example : tests check_22daefde6d10_42 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十六条（节选）　国家机关和其他组织有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任：（一）侵占、挪用、截留、私分或者以其他方式侵犯农民专业合作社及其成员合法财产的；（二）强迫农民专业合作社及其成员接受有偿服务的；（三）非法干预农民专业合作社内部事务的；（四）向农民专业合作社及其成员非法集资、收费、摊派的；（五）其他侵害农民专业合作社及其成员合法权益的。
列举行为择一核对
-/
def check_e843eefbe43f_36 : Rule := ⟨"国家机关和其他组织有", "下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任",
    "侵占、挪用、截留、私分或者以其他方式侵犯农民专业合作社及其成员合法财产的", "强迫农民专业合作社及其成员接受有偿服务的", ["非法干预农民专业合作社内部事务的", "向农民专业合作社及其成员非法集资、收费、摊派的", "其他侵害农民专业合作社及其成员合法权益的"], some "其他侵害农民专业合作社及其成员合法权益的"⟩
theorem rule_e843eefbe43f_36 (e : Evidence) :
    review check_e843eefbe43f_36 e = .triggered ↔ hit check_e843eefbe43f_36 e :=
  hit_iff check_e843eefbe43f_36 e
example : tests check_e843eefbe43f_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十七条（节选）　农民专业合作社理事长及其他管理人员有下列行为之一，造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任：（一）弄虚作假，套取财政直接补助资金的；（二）侵占、挪用、私分农民专业合作社财产的；（三）侵犯农民专业合作社成员生产经营自主权和其他合法权益的。
列举行为择一核对
-/
def check_e843eefbe43f_37 : Rule := ⟨"农民专业合作社理事长及其他管理人员有", "下列行为之一，造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任",
    "弄虚作假，套取财政直接补助资金的", "侵占、挪用、私分农民专业合作社财产的", ["侵犯农民专业合作社成员生产经营自主权和其他合法权益的"], none⟩
theorem rule_e843eefbe43f_37 (e : Evidence) :
    review check_e843eefbe43f_37 e = .triggered ↔ hit check_e843eefbe43f_37 e :=
  hit_iff check_e843eefbe43f_37 e
example : tests check_e843eefbe43f_37 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十三条（节选）　国有博物馆有下列行为之一的，由市、县（市、区）人民政府文物主管部门责令限期改正；情节严重的，依法对直接负责的主管人员和其他直接责任人员追究责任：（一）未出具接受捐赠凭证或者未编制、公布受赠目录的；（二）未编制、公布藏品征集规划和年度计划的；（三）未建立健全藏品知识产权保护制度或者未建立知识产权管理体系和风险防范机制的；（四）法律法规规定的其他行为。
列举行为择一核对
-/
def check_d61fdf7a08d0_33 : Rule := ⟨"国有博物馆有", "下列行为之一的，由市、县（市、区）人民政府文物主管部门责令限期改正；情节严重的，依法对直接负责的主管人员和其他直接责任人员追究责任",
    "未出具接受捐赠凭证或者未编制、公布受赠目录的", "未编制、公布藏品征集规划和年度计划的", ["未建立健全藏品知识产权保护制度或者未建立知识产权管理体系和风险防范机制的", "法律法规规定的其他行为"], some "法律法规规定的其他行为"⟩
theorem rule_d61fdf7a08d0_33 (e : Evidence) :
    review check_d61fdf7a08d0_33 e = .triggered ↔ hit check_d61fdf7a08d0_33 e :=
  hit_iff check_d61fdf7a08d0_33 e
example : tests check_d61fdf7a08d0_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第十条（节选）　新建、改建、扩建工程符合下列条件之一的，应当建设和使用中水设施：（一）居民小区建筑面积五万平方米以上；（二）其它建设项目建筑面积在三千平方米以上，且设计用水量每日五十立方米以上。
列举条件择一核对
-/
def check_eb9b05a7743c_10 : Rule := ⟨"新建、改建、扩建工程符合", "下列条件之一的，应当建设和使用中水设施",
    "居民小区建筑面积五万平方米以上", "其它建设项目建筑面积在三千平方米以上，且设计用水量每日五十立方米以上", [], some "其它建设项目建筑面积在三千平方米以上，且设计用水量每日五十立方米以上"⟩
theorem rule_eb9b05a7743c_10 (e : Evidence) :
    review check_eb9b05a7743c_10 e = .triggered ↔ hit check_eb9b05a7743c_10 e :=
  hit_iff check_eb9b05a7743c_10 e
example : tests check_eb9b05a7743c_10 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第四十条（节选）　违反本条例规定，教育行政部门有下列行为之一的，由上级机关责令其改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）已受理设立申请，逾期不予答复的；（二）批准不符合本条例规定申请的；（三）侵犯学前教育机构合法权益的；（四）其他滥用职权、徇私舞弊的。
列举行为择一核对
-/
def check_b700a3725558_40 : Rule := ⟨"违反本条例规定，教育行政部门有", "下列行为之一的，由上级机关责令其改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任",
    "已受理设立申请，逾期不予答复的", "批准不符合本条例规定申请的", ["侵犯学前教育机构合法权益的", "其他滥用职权、徇私舞弊的"], some "其他滥用职权、徇私舞弊的"⟩
theorem rule_b700a3725558_40 (e : Evidence) :
    review check_b700a3725558_40 e = .triggered ↔ hit check_b700a3725558_40 e :=
  hit_iff check_b700a3725558_40 e
example : tests check_b700a3725558_40 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第三十九条（节选）　违反本条例规定，营运中的客运出租汽车有下列情形之一的，由客运出租汽车管理机构对客运出租汽车经营者予以警告，责令限期改正；逾期不改正的，暂扣客运出租汽车营运证：（一）年度审验不合格的；（二）擅自更改车体颜色的；（三）顶灯和空车待租标志不符合规定的；（四）车载通讯、安全监控和电子调度服务设施不规范的；（五）未在规定位置公开经营者名称、租价标准、监督电话和驾驶员从业资格证件的；（六）其他不符合客运服务规范要求的。
列举情形择一核对
-/
def check_3d90e3285a65_39 : Rule := ⟨"违反本条例规定，营运中的客运出租汽车有", "下列情形之一的，由客运出租汽车管理机构对客运出租汽车经营者予以警告，责令限期改正；逾期不改正的，暂扣客运出租汽车营运证",
    "年度审验不合格的", "擅自更改车体颜色的", ["顶灯和空车待租标志不符合规定的", "车载通讯、安全监控和电子调度服务设施不规范的", "未在规定位置公开经营者名称、租价标准、监督电话和驾驶员从业资格证件的", "其他不符合客运服务规范要求的"], some "其他不符合客运服务规范要求的"⟩
theorem rule_3d90e3285a65_39 (e : Evidence) :
    review check_3d90e3285a65_39 e = .triggered ↔ hit check_3d90e3285a65_39 e :=
  hit_iff check_3d90e3285a65_39 e
example : tests check_3d90e3285a65_39 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三十九条（节选）　违反本条例规定，法律援助机构及其工作人员有下列情形之一的，由司法行政部门对直接负责的主管人员以及其他直接责任人员依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：（一）为不符合法律援助条件的人员提供法律援助，或者拒绝为符合法律援助条件的人员提供法律援助的；（二）办理法律援助案件收取财物或者牟取其他不正当利益的；（三）从事有偿法律服务的；（四）对受援人隐瞒法律援助案件进展情况的；（五）泄露当事人隐私的；（六）侵占、私分、挪用法律援助经费的；（七）其他违反法律、法规的行为。
列举情形择一核对
-/
def check_7b021c09fea8_39 : Rule := ⟨"违反本条例规定，法律援助机构及其工作人员有", "下列情形之一的，由司法行政部门对直接负责的主管人员以及其他直接责任人员依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任",
    "为不符合法律援助条件的人员提供法律援助，或者拒绝为符合法律援助条件的人员提供法律援助的", "办理法律援助案件收取财物或者牟取其他不正当利益的", ["从事有偿法律服务的", "对受援人隐瞒法律援助案件进展情况的", "泄露当事人隐私的", "侵占、私分、挪用法律援助经费的", "其他违反法律、法规的行为"], some "其他违反法律、法规的行为"⟩
theorem rule_7b021c09fea8_39 (e : Evidence) :
    review check_7b021c09fea8_39 e = .triggered ↔ hit check_7b021c09fea8_39 e :=
  hit_iff check_7b021c09fea8_39 e
example : tests check_7b021c09fea8_39 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第十八条（节选）　建设工程项目符合下列条件之一的，可以不进行海绵城市建设：（一）投资额在三十万元以下或者建筑面积在三百平方米以下的建筑工程；（二）文物保护工程、抢险救灾工程、临时性建筑、军用房屋建筑等特殊工程；（三）已正式交付使用的建筑小区、学校、医院、办公场所等区域配建养老、健身、停车、变配电室、水气热力加压站、食堂等配套公共建筑；（四）不涉及室外工程的旧建筑物的翻新、改造、加固、加层等工程。
列举条件择一核对
-/
def check_1364724a2e98_18 : Rule := ⟨"建设工程项目符合", "下列条件之一的，可以不进行海绵城市建设",
    "投资额在三十万元以下或者建筑面积在三百平方米以下的建筑工程", "文物保护工程、抢险救灾工程、临时性建筑、军用房屋建筑等特殊工程", ["已正式交付使用的建筑小区、学校、医院、办公场所等区域配建养老、健身、停车、变配电室、水气热力加压站、食堂等配套公共建筑", "不涉及室外工程的旧建筑物的翻新、改造、加固、加层等工程"], none⟩
theorem rule_1364724a2e98_18 (e : Evidence) :
    review check_1364724a2e98_18 e = .triggered ↔ hit check_1364724a2e98_18 e :=
  hit_iff check_1364724a2e98_18 e
example : tests check_1364724a2e98_18 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第三十四条（节选）　违反本条例规定，有下列情形之一，情节轻微的，由教育行政部门责令改正；情节严重的，由监察机关依法追究其主要负责人和有关责任人员的行政责任；构成犯罪的，依法追究刑事责任：（一）侵占、截留或者挪用终身教育经费的；（二）擅自改变捐赠款物性质、用途的；（三）其他违反本条例规定的情形。
列举情形择一核对
-/
def check_13ee6d05dd8e_34 : Rule := ⟨"违反本条例规定，有", "下列情形之一，情节轻微的，由教育行政部门责令改正；情节严重的，由监察机关依法追究其主要负责人和有关责任人员的行政责任；构成犯罪的，依法追究刑事责任",
    "侵占、截留或者挪用终身教育经费的", "擅自改变捐赠款物性质、用途的", ["其他违反本条例规定的情形"], some "其他违反本条例规定的情形"⟩
theorem rule_13ee6d05dd8e_34 (e : Evidence) :
    review check_13ee6d05dd8e_34 e = .triggered ↔ hit check_13ee6d05dd8e_34 e :=
  hit_iff check_13ee6d05dd8e_34 e
example : tests check_13ee6d05dd8e_34 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十八条（节选）　机动车上道路行驶，有下列情形之一的,不得使用远光灯:（一）照明状况良好时;（二）可能影响同向机动车行驶时;（三）与对向行驶的车辆会车时;（四）临时停止行驶时。
列举情形择一核对
-/
def check_58a46af76686_28 : Rule := ⟨"机动车上道路行驶，有", "下列情形之一的,不得使用远光灯",
    "照明状况良好时", "可能影响同向机动车行驶时", ["与对向行驶的车辆会车时", "临时停止行驶时"], none⟩
theorem rule_58a46af76686_28 (e : Evidence) :
    review check_58a46af76686_28 e = .triggered ↔ hit check_58a46af76686_28 e :=
  hit_iff check_58a46af76686_28 e
example : tests check_58a46af76686_28 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
