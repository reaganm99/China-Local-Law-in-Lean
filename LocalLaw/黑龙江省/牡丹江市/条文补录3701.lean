import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_6a4070e826e5_41 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6a4070e826e5_41 (e : Evidence) :
    favorable (review check_6a4070e826e5_41 e) ↔ supported check_6a4070e826e5_41 e :=
  review_iff check_6a4070e826e5_41 e
example : tests check_6a4070e826e5_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十三条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出；
期间授权分支核对
-/
def check_10f051256158_23 : Rule := ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间", .during, "", .permission, "先向常务委员会提出"⟩
theorem rule_10f051256158_23 (e : Evidence) :
    favorable (review check_10f051256158_23 e) ↔ supported check_10f051256158_23 e :=
  review_iff check_10f051256158_23 e
example : tests check_10f051256158_23 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十三条（节选）　常务委员会分组会议对议案或者有关报告进行审议时，应当通知有关部门派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_10f051256158_33 : Rule := ⟨"常务委员会分组会议对议案或者有关报告进行审议时", .atEvent, "", .duty, "通知有关部门派人到会，听取意见，回答询问"⟩
theorem rule_10f051256158_33 (e : Evidence) :
    favorable (review check_10f051256158_33 e) ↔ supported check_10f051256158_33 e :=
  review_iff check_10f051256158_33 e
example : tests check_10f051256158_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十四条（节选）　市人民代表大会举行会议时，秘书处和有关的代表团应当根据需要为少数民族代表提供必要的翻译服务。
当时履责分支核对
-/
def check_4644d65bf309_24 : Rule := ⟨"市人民代表大会举行会议时", .atEvent, "秘书处和有关的代表团", .duty, "根据需要为少数民族代表提供必要的翻译服务"⟩
theorem rule_4644d65bf309_24 (e : Evidence) :
    favorable (review check_4644d65bf309_24 e) ↔ supported check_4644d65bf309_24 e :=
  review_iff check_4644d65bf309_24 e
example : tests check_4644d65bf309_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十二条（节选）　各代表团审议议案和有关报告时，有关机关应当派负责人员到会，听取意见，回答代表提出的询问。
当时履责分支核对
-/
def check_4644d65bf309_52 : Rule := ⟨"各代表团审议议案和有关报告时", .atEvent, "有关机关", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_4644d65bf309_52 (e : Evidence) :
    favorable (review check_4644d65bf309_52 e) ↔ supported check_4644d65bf309_52 e :=
  review_iff check_4644d65bf309_52 e
example : tests check_4644d65bf309_52 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第九条（节选）　市人民政府在组织编制国土空间总体规划时，应当根据本市自然山水格局和城市发展需要，充分考虑城市绿化用地的均衡分布及绿化建设的可行性，确定城市绿化建设目标、绿地布局和绿线范围。
当时履责分支核对
-/
def check_cbc12a4c2d66_9 : Rule := ⟨"市人民政府在组织编制国土空间总体规划时", .atEvent, "", .duty, "根据本市自然山水格局和城市发展需要，充分考虑城市绿化用地的均衡分布及绿化建设的可行性，确定城市绿化建设目标、绿地布局和绿线范围"⟩
theorem rule_cbc12a4c2d66_9 (e : Evidence) :
    favorable (review check_cbc12a4c2d66_9 e) ↔ supported check_cbc12a4c2d66_9 e :=
  review_iff check_cbc12a4c2d66_9 e
example : tests check_cbc12a4c2d66_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
