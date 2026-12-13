import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第五十七条（节选）　市监察委员会、市中级人民法院、市人民检察院认为规章存在本条例第五十六条所列情形之一，可以向市人民代表大会常务委员会书面提出审查要求，常务委员会法制工作委员会接收、登记后，由有关专门委员会会同常务委员会有关工作机构进行审查，提出审查意见。
牵头方与会同方的同案记录
-/
def check_650a97aa7304_57 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院认为规章存在本条例第五十六条所列情形之一，可以向市人民代表大会常务委员会书面提出审查要求，常务委员会法制工作委员会接收、登记后，", "有关专门委员会", .joined "常务委员会有关工作机构", "进行审查，提出审查意见"⟩
theorem rule_650a97aa7304_57 (e : Evidence) :
    recorded check_650a97aa7304_57 e = true ↔ e.inScope check_650a97aa7304_57.context = true ∧
      e.sameMatter = true ∧ required check_650a97aa7304_57 e :=
  recorded_iff check_650a97aa7304_57 e
example : tests check_650a97aa7304_57 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
