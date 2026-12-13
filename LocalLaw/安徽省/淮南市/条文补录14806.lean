import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十三条（节选）　任何单位和个人不得擅自在城市道路范围内摆设摊点。
并列主体的禁止行为
-/
def check_46977e581c83_33 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自在城市道路范围内摆设摊点"⟩
theorem rule_46977e581c83_33 (e : Evidence) :
    assess check_46977e581c83_33 e = judge check_46977e581c83_33.mode .yes ↔ e.applied check_46977e581c83_33.context = .yes ∧
      (∃ c ∈ check_46977e581c83_33.categories, e.identity c = .yes) ∧ e.observed check_46977e581c83_33.action = .yes :=
  observed_iff check_46977e581c83_33 e
example : tests check_46977e581c83_33 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
