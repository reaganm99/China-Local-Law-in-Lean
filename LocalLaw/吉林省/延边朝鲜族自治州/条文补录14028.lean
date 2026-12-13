import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十条（节选）　任何单位和个人不得在建（构）筑物违法搭建附属设施。
并列主体的禁止行为
-/
def check_ee8032f9c823_10 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "在建（构）筑物违法搭建附属设施"⟩
theorem rule_ee8032f9c823_10 (e : Evidence) :
    assess check_ee8032f9c823_10 e = judge check_ee8032f9c823_10.mode .yes ↔ e.applied check_ee8032f9c823_10.context = .yes ∧
      (∃ c ∈ check_ee8032f9c823_10.categories, e.identity c = .yes) ∧ e.observed check_ee8032f9c823_10.action = .yes :=
  observed_iff check_ee8032f9c823_10 e
example : tests check_ee8032f9c823_10 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第八条（节选）　单位和个人应当积极参与文明行为促进工作。
并列主体的行为义务
-/
def check_79ab1049284c_8 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .duty, "积极参与文明行为促进工作"⟩
theorem rule_79ab1049284c_8 (e : Evidence) :
    assess check_79ab1049284c_8 e = judge check_79ab1049284c_8.mode .yes ↔ e.applied check_79ab1049284c_8.context = .yes ∧
      (∃ c ∈ check_79ab1049284c_8.categories, e.identity c = .yes) ∧ e.observed check_79ab1049284c_8.action = .yes :=
  observed_iff check_79ab1049284c_8 e
example : tests check_79ab1049284c_8 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
