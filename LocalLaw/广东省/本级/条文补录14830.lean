import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十五条（节选）　从事捕捞生产的单位和个人，应当依法申领渔业捕捞许可证。
并列主体的行为义务
-/
def check_47305c5ca850_25 : Rule :=
  ⟨"从事捕捞生产的单位和个人，", [.unit, .individual], .duty, "依法申领渔业捕捞许可证"⟩
theorem rule_47305c5ca850_25 (e : Evidence) :
    assess check_47305c5ca850_25 e = judge check_47305c5ca850_25.mode .yes ↔ e.applied check_47305c5ca850_25.context = .yes ∧
      (∃ c ∈ check_47305c5ca850_25.categories, e.identity c = .yes) ∧ e.observed check_47305c5ca850_25.action = .yes :=
  observed_iff check_47305c5ca850_25 e
example : tests check_47305c5ca850_25 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
