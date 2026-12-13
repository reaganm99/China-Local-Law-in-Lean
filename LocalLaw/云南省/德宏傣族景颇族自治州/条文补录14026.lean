import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十五条（节选）　从事犬只饲养、运输、经营、诊疗等活动出现犬只死亡的，相关单位和个人应当按照有关规定进行无害化处理。
并列主体的行为义务
-/
def check_a0f84fdbd3e2_15 : Rule :=
  ⟨"从事犬只饲养、运输、经营、诊疗等活动出现犬只死亡的，相关单位和个人", [.unit, .individual], .duty, "按照有关规定进行无害化处理"⟩
theorem rule_a0f84fdbd3e2_15 (e : Evidence) :
    assess check_a0f84fdbd3e2_15 e = judge check_a0f84fdbd3e2_15.mode .yes ↔ e.applied check_a0f84fdbd3e2_15.context = .yes ∧
      (∃ c ∈ check_a0f84fdbd3e2_15.categories, e.identity c = .yes) ∧ e.observed check_a0f84fdbd3e2_15.action = .yes :=
  observed_iff check_a0f84fdbd3e2_15 e
example : tests check_a0f84fdbd3e2_15 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
