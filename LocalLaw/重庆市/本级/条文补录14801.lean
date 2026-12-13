import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十九条（节选）　开垦荒坡地面积在二十亩以上的，应当编制水土流失防治方案，并由区县（自治县）水行政主管部门监督实施。
明列经办方与办理记录
-/
def check_8216a44c56b8_19 : Rule :=
  ⟨"开垦荒坡地面积在二十亩以上的，应当编制水土流失防治方案，并", "区县（自治县）水行政主管部门", .listed, "监督实施"⟩
theorem rule_8216a44c56b8_19 (e : Evidence) :
    recorded check_8216a44c56b8_19 e = true ↔ e.inScope check_8216a44c56b8_19.context = true ∧
      e.sameMatter = true ∧ required check_8216a44c56b8_19 e :=
  recorded_iff check_8216a44c56b8_19 e
example : tests check_8216a44c56b8_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
