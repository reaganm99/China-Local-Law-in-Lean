import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十五条（节选）　开展森林景观利用活动，不得擅自采伐林木，
擅自行为禁止核对
-/
def check_9233738b5baf_25 : Rule :=
  ⟨"开展森林景观利用活动，不得擅自", "", none, true, "采伐林木"⟩
theorem rule_9233738b5baf_25 (e : Evidence) :
    review check_9233738b5baf_25 e = .triggered ↔ triggered check_9233738b5baf_25 e :=
  triggered_iff check_9233738b5baf_25 e
example : tests check_9233738b5baf_25 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十一条（节选）　任何单位和个人不得擅自改变公园的功能，
擅自行为禁止核对
-/
def check_ddf273c16e37_11 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "改变公园的功能"⟩
theorem rule_ddf273c16e37_11 (e : Evidence) :
    review check_ddf273c16e37_11 e = .triggered ↔ triggered check_ddf273c16e37_11 e :=
  triggered_iff check_ddf273c16e37_11 e
example : tests check_ddf273c16e37_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第二十二条（节选）　原古树名木保护范围不得擅自作为建设用地。
擅自行为禁止核对
-/
def check_f821c3e47422_22 : Rule :=
  ⟨"原古树名木保护范围不得擅自", "", none, true, "作为建设用地"⟩
theorem rule_f821c3e47422_22 (e : Evidence) :
    review check_f821c3e47422_22 e = .triggered ↔ triggered check_f821c3e47422_22 e :=
  triggered_iff check_f821c3e47422_22 e
example : tests check_f821c3e47422_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十八条（节选）　更换下的配件、总成未经托修方同意，不得擅自处理。
明示同意或批准门槛核对
-/
def check_80728dd05c7f_38 : Rule :=
  ⟨"更换下的配件、总成未经托修方同意，不得擅自", "托修方", (some .consent), true, "处理"⟩
theorem rule_80728dd05c7f_38 (e : Evidence) :
    review check_80728dd05c7f_38 e = .triggered ↔ triggered check_80728dd05c7f_38 e :=
  triggered_iff check_80728dd05c7f_38 e
example : tests check_80728dd05c7f_38 =
    [.triggered, .notTriggered, .pending, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
