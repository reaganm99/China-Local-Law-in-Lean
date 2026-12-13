import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十八条（节选）　经依法批准的规划，不得擅自修改。
擅自行为禁止核对
-/
def check_c9ea1e6622f2_18 : Rule :=
  ⟨"经依法批准的规划，不得擅自", "", none, true, "修改"⟩
theorem rule_c9ea1e6622f2_18 (e : Evidence) :
    review check_c9ea1e6622f2_18 e = .triggered ↔ triggered check_c9ea1e6622f2_18 e :=
  triggered_iff check_c9ea1e6622f2_18 e
example : tests check_c9ea1e6622f2_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十一条（节选）　在人行道上不得擅自行驶和停放机动车辆，
擅自行为禁止核对
-/
def check_138cc67b1861_31 : Rule :=
  ⟨"在人行道上不得擅自", "", none, true, "行驶和停放机动车辆"⟩
theorem rule_138cc67b1861_31 (e : Evidence) :
    review check_138cc67b1861_31 e = .triggered ↔ triggered check_138cc67b1861_31 e :=
  triggered_iff check_138cc67b1861_31 e
example : tests check_138cc67b1861_31 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十九条（节选）　建设工程勘察、设计单位不得擅自将所承接的勘察、设计业务转包，
擅自行为禁止核对
-/
def check_09679902a487_19 : Rule :=
  ⟨"建设工程勘察、设计单位不得擅自", "", none, true, "将所承接的勘察、设计业务转包"⟩
theorem rule_09679902a487_19 (e : Evidence) :
    review check_09679902a487_19 e = .triggered ↔ triggered check_09679902a487_19 e :=
  triggered_iff check_09679902a487_19 e
example : tests check_09679902a487_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十一条（节选）　任何单位和个人不得擅自修改设计图纸，
擅自行为禁止核对
-/
def check_d93acc19c5bc_21 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "修改设计图纸"⟩
theorem rule_d93acc19c5bc_21 (e : Evidence) :
    review check_d93acc19c5bc_21 e = .triggered ↔ triggered check_d93acc19c5bc_21 e :=
  triggered_iff check_d93acc19c5bc_21 e
example : tests check_d93acc19c5bc_21 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
