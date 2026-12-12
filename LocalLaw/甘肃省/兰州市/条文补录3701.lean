import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第四十一条（节选）　因学校教师或者其他工作人员在履行职务中故意或者重大过失造成事故的，学校予以赔偿后，可以向有关责任人员依法追偿。
事后授权分支核对
-/
def check_96a78d067c72_41 : Rule := ⟨"因学校教师或者其他工作人员在履行职务中故意或者重大过失造成事故的，学校予以赔偿后", .after, "", .permission, "向有关责任人员依法追偿"⟩
theorem rule_96a78d067c72_41 (e : Evidence) :
    favorable (review check_96a78d067c72_41 e) ↔ supported check_96a78d067c72_41 e :=
  review_iff check_96a78d067c72_41 e
example : tests check_96a78d067c72_41 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三十七条（节选）　供水价格非因供水企业自身经营不善而达不到供水成本，并因此造成经营困难的，市、县（区）人民政府应当对供水企业给予补贴。
条件履责分支核对
-/
def check_e6bc8387b3b0_37 : Rule := ⟨"供水价格非因供水企业自身经营不善而达不到供水成本，并因此造成经营困难的", .caseFact, "市、县（区）人民政府", .duty, "对供水企业给予补贴"⟩
theorem rule_e6bc8387b3b0_37 (e : Evidence) :
    favorable (review check_e6bc8387b3b0_37 e) ↔ supported check_e6bc8387b3b0_37 e :=
  review_iff check_e6bc8387b3b0_37 e
example : tests check_e6bc8387b3b0_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_e40e3e9871ba_39 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_e40e3e9871ba_39 (e : Evidence) :
    favorable (review check_e40e3e9871ba_39 e) ↔ supported check_e40e3e9871ba_39 e :=
  review_iff check_e40e3e9871ba_39 e
example : tests check_e40e3e9871ba_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十一条（节选）　拟提请常务委员会审议通过的法规案，在法制委员会提出审议结果前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e40e3e9871ba_51 : Rule := ⟨"拟提请常务委员会审议通过的法规案，在法制委员会提出审议结果前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e40e3e9871ba_51 (e : Evidence) :
    favorable (review check_e40e3e9871ba_51 e) ↔ supported check_e40e3e9871ba_51 e :=
  review_iff check_e40e3e9871ba_51 e
example : tests check_e40e3e9871ba_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第八条（节选）　市、县（区）人民政府及其规划行政主管部门在组织编制城乡总体规划和控制性详细规划时，应当将公共汽车客运与城乡发展布局、功能分区、用地配置和道路发展同步规划，统筹公共汽车客运与公路、铁路、民航、轨道交通、水路等其他运输方式的衔接，方便市民换乘。
当时履责分支核对
-/
def check_22902c37acd9_8 : Rule := ⟨"市、县（区）人民政府及其规划行政主管部门在组织编制城乡总体规划和控制性详细规划时", .atEvent, "", .duty, "将公共汽车客运与城乡发展布局、功能分区、用地配置和道路发展同步规划，统筹公共汽车客运与公路、铁路、民航、轨道交通、水路等其他运输方式的衔接，方便市民换乘"⟩
theorem rule_22902c37acd9_8 (e : Evidence) :
    favorable (review check_22902c37acd9_8 e) ↔ supported check_22902c37acd9_8 e :=
  review_iff check_22902c37acd9_8 e
example : tests check_22902c37acd9_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十二条（节选）　自建排水管道接入城市排水管网或者因建设工程施工需要迁移、改建城市排水设施的，建设单位应当制定接改方案，报属地市政设施行政主管部门审核，并承担重建、改建和采取临时措施的费用。
条件履责分支核对
-/
def check_2d08586e9de8_42 : Rule := ⟨"自建排水管道接入城市排水管网或者因建设工程施工需要迁移、改建城市排水设施的", .caseFact, "建设单位", .duty, "制定接改方案，报属地市政设施行政主管部门审核，并承担重建、改建和采取临时措施的费用"⟩
theorem rule_2d08586e9de8_42 (e : Evidence) :
    favorable (review check_2d08586e9de8_42 e) ↔ supported check_2d08586e9de8_42 e :=
  review_iff check_2d08586e9de8_42 e
example : tests check_2d08586e9de8_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十九条（节选）　发现不符合安全质量标准的无公害蔬菜产品时，农业行政主管部门应当会同有关部门，追溯发生问题的环节，追究有关责任单位和人员的责任。
当时履责分支核对
-/
def check_903d833d992e_29 : Rule := ⟨"发现不符合安全质量标准的无公害蔬菜产品时", .atEvent, "农业行政主管部门", .duty, "会同有关部门，追溯发生问题的环节，追究有关责任单位和人员的责任"⟩
theorem rule_903d833d992e_29 (e : Evidence) :
    favorable (review check_903d833d992e_29 e) ↔ supported check_903d833d992e_29 e :=
  review_iff check_903d833d992e_29 e
example : tests check_903d833d992e_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十一条（节选）　对已建小水电工程，不符合生态保护要求的，市、县（区）人民政府应当组织分类整改或者采取措施逐步退出。
条件履责分支核对
-/
def check_f772148ff8c2_21 : Rule := ⟨"对已建小水电工程，不符合生态保护要求的", .caseFact, "市、县（区）人民政府", .duty, "组织分类整改或者采取措施逐步退出"⟩
theorem rule_f772148ff8c2_21 (e : Evidence) :
    favorable (review check_f772148ff8c2_21 e) ↔ supported check_f772148ff8c2_21 e :=
  review_iff check_f772148ff8c2_21 e
example : tests check_f772148ff8c2_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十九条（节选）　经评审对道路交通有不利影响的，建设单位应当提出改进措施，消除不利影响。
条件履责分支核对
-/
def check_8e6dd975685d_29 : Rule := ⟨"经评审对道路交通有不利影响的", .caseFact, "建设单位", .duty, "提出改进措施，消除不利影响"⟩
theorem rule_8e6dd975685d_29 (e : Evidence) :
    favorable (review check_8e6dd975685d_29 e) ↔ supported check_8e6dd975685d_29 e :=
  review_iff check_8e6dd975685d_29 e
example : tests check_8e6dd975685d_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第二十四条（节选）　因修建道路、堤防、通信、供水、排水、供电、供气等基础设施以及应急等安全保障设施或者为改善交通服务设施和游览条件等，确需砍伐、移植树木和临时占用林地、绿化用地的，应当征求大景区管理机构的意见，并报林草主管部门审批。
条件履责分支核对
-/
def check_02bf2fd9aeaf_24 : Rule := ⟨"因修建道路、堤防、通信、供水、排水、供电、供气等基础设施以及应急等安全保障设施或者为改善交通服务设施和游览条件等，确需砍伐、移植树木和临时占用林地、绿化用地的", .caseFact, "", .duty, "征求大景区管理机构的意见，并报林草主管部门审批"⟩
theorem rule_02bf2fd9aeaf_24 (e : Evidence) :
    favorable (review check_02bf2fd9aeaf_24 e) ↔ supported check_02bf2fd9aeaf_24 e :=
  review_iff check_02bf2fd9aeaf_24 e
example : tests check_02bf2fd9aeaf_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三十条（节选）　经批准在大景区内举办活动，搭建舞台、展台等临时设施的，不得影响景区景观。
条件禁令分支核对
-/
def check_02bf2fd9aeaf_30 : Rule := ⟨"经批准在大景区内举办活动，搭建舞台、展台等临时设施的", .caseFact, "", .ban, "影响景区景观"⟩
theorem rule_02bf2fd9aeaf_30 (e : Evidence) :
    favorable (review check_02bf2fd9aeaf_30 e) ↔ supported check_02bf2fd9aeaf_30 e :=
  review_iff check_02bf2fd9aeaf_30 e
example : tests check_02bf2fd9aeaf_30 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
