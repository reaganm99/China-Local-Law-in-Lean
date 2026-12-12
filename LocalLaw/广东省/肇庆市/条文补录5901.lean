import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_6712f5221ae7_2 : Rule :=
  ⟨"优化营商环境应当", "遵循", "市场化", "法治化", ["国际化"]⟩
theorem rule_6712f5221ae7_2 (e : Evidence) :
    review check_6712f5221ae7_2 e = .met ↔ confirmed check_6712f5221ae7_2 e :=
  met_iff check_6712f5221ae7_2 e
example : tests check_6712f5221ae7_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三条（节选）　农村人居环境治理坚持政府主导、村民主体、社会支持、系统治理的原则。
多项原则分项复核
-/
def check_2049b3595901_3 : Rule :=
  ⟨"农村人居环境治理", "坚持", "政府主导", "村民主体", ["社会支持", "系统治理"]⟩
theorem rule_2049b3595901_3 (e : Evidence) :
    review check_2049b3595901_3 e = .met ↔ confirmed check_2049b3595901_3 e :=
  met_iff check_2049b3595901_3 e
example : tests check_2049b3595901_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第三条（节选）　扬尘污染防治应当构建政府为主导、企业为主体、社会组织和公众共同参与的环境治理体系，坚持属地管理、预防为主、防治结合、损害担责的原则。
多项原则分项复核
-/
def check_7915c59f7f4d_3 : Rule :=
  ⟨"扬尘污染防治应当构建政府为主导、企业为主体、社会组织和公众共同参与的环境治理体系，", "坚持", "属地管理", "预防为主", ["防治结合", "损害担责"]⟩
theorem rule_7915c59f7f4d_3 (e : Evidence) :
    review check_7915c59f7f4d_3 e = .met ↔ confirmed check_7915c59f7f4d_3 e :=
  met_iff check_7915c59f7f4d_3 e
example : tests check_7915c59f7f4d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三条（节选）　暴雨灾害防御应当遵循以人为本、科学防御、以防为主、防抗救结合的原则，
多项原则分项复核
-/
def check_05738ec084b0_3 : Rule :=
  ⟨"暴雨灾害防御应当", "遵循", "以人为本", "科学防御", ["以防为主", "防抗救结合"]⟩
theorem rule_05738ec084b0_3 (e : Evidence) :
    review check_05738ec084b0_3 e = .met ↔ confirmed check_05738ec084b0_3 e :=
  met_iff check_05738ec084b0_3 e
example : tests check_05738ec084b0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
