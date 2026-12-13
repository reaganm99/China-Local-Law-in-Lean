import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第三十条（节选）　历史风貌建筑的使用用途不得擅自改变，
擅自行为禁止核对
-/
def check_69180cb24895_30 : Rule :=
  ⟨"历史风貌建筑的使用用途不得擅自", "", none, true, "改变"⟩
theorem rule_69180cb24895_30 (e : Evidence) :
    review check_69180cb24895_30 e = .triggered ↔ triggered check_69180cb24895_30 e :=
  triggered_iff check_69180cb24895_30 e
example : tests check_69180cb24895_30 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第八条（节选）　任何组织和个人未经批准不得迁移列入本市气象站网的气象台站。
明示同意或批准门槛核对
-/
def check_791c271d9640_8 : Rule :=
  ⟨"任何组织和个人未经批准不得", "", (some .approval), false, "迁移列入本市气象站网的气象台站"⟩
theorem rule_791c271d9640_8 (e : Evidence) :
    review check_791c271d9640_8 e = .triggered ↔ triggered check_791c271d9640_8 e :=
  triggered_iff check_791c271d9640_8 e
example : tests check_791c271d9640_8 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十八条（节选）　临时使用海域不得擅自改变用途，
擅自行为禁止核对
-/
def check_8d1b01266d62_28 : Rule :=
  ⟨"临时使用海域不得擅自", "", none, true, "改变用途"⟩
theorem rule_8d1b01266d62_28 (e : Evidence) :
    review check_8d1b01266d62_28 e = .triggered ↔ triggered check_8d1b01266d62_28 e :=
  triggered_iff check_8d1b01266d62_28 e
example : tests check_8d1b01266d62_28 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
