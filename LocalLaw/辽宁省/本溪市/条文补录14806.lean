import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第六条（节选）　单位和个人应当积极参与文明行为促进工作，推动形成良好社会风气。
并列主体的行为义务
-/
def check_757fea11c5aa_6 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .duty, "积极参与文明行为促进工作，推动形成良好社会风气"⟩
theorem rule_757fea11c5aa_6 (e : Evidence) :
    assess check_757fea11c5aa_6 e = judge check_757fea11c5aa_6.mode .yes ↔ e.applied check_757fea11c5aa_6.context = .yes ∧
      (∃ c ∈ check_757fea11c5aa_6.categories, e.identity c = .yes) ∧ e.observed check_757fea11c5aa_6.action = .yes :=
  observed_iff check_757fea11c5aa_6 e
example : tests check_757fea11c5aa_6 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
