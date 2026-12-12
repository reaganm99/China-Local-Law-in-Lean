import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十九条（节选）　新建居住区建设单位未按照规定配建、移交中小学校、幼儿园的，教育、自然资源和规划、住房和城乡建设、营商环境、市场监督管理等部门应当依法将其纳入公共信用信息平台，记入企业信用档案。
条件履责分支核对
-/
def check_b5a4d57e07a4_29 : Rule := ⟨"新建居住区建设单位未按照规定配建、移交中小学校、幼儿园的", .caseFact, "教育、自然资源和规划、住房和城乡建设、营商环境、市场监督管理等部门", .duty, "依法将其纳入公共信用信息平台，记入企业信用档案"⟩
theorem rule_b5a4d57e07a4_29 (e : Evidence) :
    favorable (review check_b5a4d57e07a4_29 e) ↔ supported check_b5a4d57e07a4_29 e :=
  review_iff check_b5a4d57e07a4_29 e
example : tests check_b5a4d57e07a4_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f499fe853f4c_43 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f499fe853f4c_43 (e : Evidence) :
    favorable (review check_f499fe853f4c_43 e) ↔ supported check_f499fe853f4c_43 e :=
  review_iff check_f499fe853f4c_43 e
example : tests check_f499fe853f4c_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四十六条（节选）　常务委员会认为审议的地方性法规案，需要提请市人民代表大会审议的，应当决定提请市人民代表大会审议。
条件履责分支核对
-/
def check_f499fe853f4c_46 : Rule := ⟨"常务委员会认为审议的地方性法规案，需要提请市人民代表大会审议的", .caseFact, "", .duty, "决定提请市人民代表大会审议"⟩
theorem rule_f499fe853f4c_46 (e : Evidence) :
    favorable (review check_f499fe853f4c_46 e) ↔ supported check_f499fe853f4c_46 e :=
  review_iff check_f499fe853f4c_46 e
example : tests check_f499fe853f4c_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四十八条（节选）　地方性法规草案在提请市人民代表大会或者常务委员会会议审议通过的三十日前，应当送省人民代表大会常务委员会法制工作机构征求意见，并附立法依据对照表等参阅资料。
事前履责分支核对
-/
def check_f499fe853f4c_48 : Rule := ⟨"地方性法规草案在提请市人民代表大会或者常务委员会会议审议通过的三十日前", .before, "", .duty, "送省人民代表大会常务委员会法制工作机构征求意见，并附立法依据对照表等参阅资料"⟩
theorem rule_f499fe853f4c_48 (e : Evidence) :
    favorable (review check_f499fe853f4c_48 e) ↔ supported check_f499fe853f4c_48 e :=
  review_iff check_f499fe853f4c_48 e
example : tests check_f499fe853f4c_48 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十二条（节选）　道路和管线铺设施工，实施路面切割、破碎，使用风钻挖掘地面或者清扫施工现场等作业时，应当采取洒水、喷雾等抑尘措施。
当时履责分支核对
-/
def check_b054d8ec9ad5_12 : Rule := ⟨"道路和管线铺设施工，实施路面切割、破碎，使用风钻挖掘地面或者清扫施工现场等作业时", .atEvent, "", .duty, "采取洒水、喷雾等抑尘措施"⟩
theorem rule_b054d8ec9ad5_12 (e : Evidence) :
    favorable (review check_b054d8ec9ad5_12 e) ↔ supported check_b054d8ec9ad5_12 e :=
  review_iff check_b054d8ec9ad5_12 e
example : tests check_b054d8ec9ad5_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十六条（节选）　城市园林绿化单位栽植行道树，所挖树穴在二十四小时内不能栽植，或者迁移绿化植被后在二十四小时内不能补植的，应当对种植土和树穴采取覆盖、洒水等防尘措施。
条件履责分支核对
-/
def check_b054d8ec9ad5_16 : Rule := ⟨"城市园林绿化单位栽植行道树，所挖树穴在二十四小时内不能栽植，或者迁移绿化植被后在二十四小时内不能补植的", .caseFact, "", .duty, "对种植土和树穴采取覆盖、洒水等防尘措施"⟩
theorem rule_b054d8ec9ad5_16 (e : Evidence) :
    favorable (review check_b054d8ec9ad5_16 e) ↔ supported check_b054d8ec9ad5_16 e :=
  review_iff check_b054d8ec9ad5_16 e
example : tests check_b054d8ec9ad5_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第十四条（节选）　本市有关部门和单位在履行管理职责时，应当同时查询、共享信用中国（海南）网站上公示的陵水黎族自治县、乐东黎族自治县、保亭黎族苗族自治县旅游市场严重失信主体名单信息，并依照本规定，对列入旅游市场严重失信主体名单的旅游经营者及其从业人员实施联合惩戒措施。
当时履责分支核对
-/
def check_d585718991e0_14 : Rule := ⟨"本市有关部门和单位在履行管理职责时", .atEvent, "", .duty, "同时查询、共享信用中国（海南）网站上公示的陵水黎族自治县、乐东黎族自治县、保亭黎族苗族自治县旅游市场严重失信主体名单信息，并依照本规定，对列入旅游市场严重失信主体名单的旅游经营者及其从业人员实施联合惩戒措施"⟩
theorem rule_d585718991e0_14 (e : Evidence) :
    favorable (review check_d585718991e0_14 e) ↔ supported check_d585718991e0_14 e :=
  review_iff check_d585718991e0_14 e
example : tests check_d585718991e0_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
