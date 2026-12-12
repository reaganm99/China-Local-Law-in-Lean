import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第五条（节选）　市、县（市）教育主管部门应当会同自然资源和规划等有关部门，根据国土空间总体规划和教育事业发展规划，组织编制中小学校布局规划，报本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_88fd3e1c00e3_5 : Rule := ⟨"市、县（市）教育主管部门应当会同自然资源和规划等有关部门，根据国土空间总体规划和教育事业发展规划，组织编制中小学校布局规划，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_88fd3e1c00e3_5 (e : Evidence) : review check_88fd3e1c00e3_5 e = .met ↔ inOrder check_88fd3e1c00e3_5 e :=
  ordered_iff check_88fd3e1c00e3_5 e
example : tests check_88fd3e1c00e3_5 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第五十七条（节选）　镇、村容貌标准由所在的区、县（市）市容环卫部门结合本地实际制定，并报本级人民政府批准后公布施行。
报批后两项程序核对
-/
def check_3dc8d3147aba_57 : Rule := ⟨"镇、村容貌标准由所在的区、县（市）市容环卫部门结合本地实际制定，并", "报", "本级人民政府", .approval, .publish, some .commence⟩
theorem rule_3dc8d3147aba_57 (e : Evidence) : review check_3dc8d3147aba_57 e = .met ↔ inOrder check_3dc8d3147aba_57 e :=
  ordered_iff check_3dc8d3147aba_57 e
example : tests check_3dc8d3147aba_57 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
