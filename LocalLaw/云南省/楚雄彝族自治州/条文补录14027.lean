import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十七条（节选）　取得元谋土林开发利用经营权的单位和个人，应当履行保护元谋土林的义务。
并列主体的行为义务
-/
def check_bbf0491bf909_27 : Rule :=
  ⟨"取得元谋土林开发利用经营权的单位和个人，", [.unit, .individual], .duty, "履行保护元谋土林的义务"⟩
theorem rule_bbf0491bf909_27 (e : Evidence) :
    assess check_bbf0491bf909_27 e = judge check_bbf0491bf909_27.mode .yes ↔ e.applied check_bbf0491bf909_27.context = .yes ∧
      (∃ c ∈ check_bbf0491bf909_27.categories, e.identity c = .yes) ∧ e.observed check_bbf0491bf909_27.action = .yes :=
  observed_iff check_bbf0491bf909_27 e
example : tests check_bbf0491bf909_27 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
