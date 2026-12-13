import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十三条（节选）　行政机关对企业依法取得的行政许可，非因法定事由并经法定程序不得擅自改变；
擅自行为禁止核对
-/
def check_369c706ad985_13 : Rule :=
  ⟨"行政机关对企业依法取得的行政许可，非因法定事由并经法定程序不得擅自", "", none, true, "改变"⟩
theorem rule_369c706ad985_13 (e : Evidence) :
    review check_369c706ad985_13 e = .triggered ↔ triggered check_369c706ad985_13 e :=
  triggered_iff check_369c706ad985_13 e
example : tests check_369c706ad985_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第三十三条（节选）　县道、乡道用地上的树木不得擅自砍伐，
擅自行为禁止核对
-/
def check_c8ff79c0c7bf_33 : Rule :=
  ⟨"县道、乡道用地上的树木不得擅自", "", none, true, "砍伐"⟩
theorem rule_c8ff79c0c7bf_33 (e : Evidence) :
    review check_c8ff79c0c7bf_33 e = .triggered ↔ triggered check_c8ff79c0c7bf_33 e :=
  triggered_iff check_c8ff79c0c7bf_33 e
example : tests check_c8ff79c0c7bf_33 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十五条（节选）　任何组织和个人未经授权不得使用红十字标志和名称，
明示同意或批准门槛核对
-/
def check_4a2b9f1a077d_35 : Rule :=
  ⟨"任何组织和个人未经授权不得", "", (some .authority), false, "使用红十字标志和名称"⟩
theorem rule_4a2b9f1a077d_35 (e : Evidence) :
    review check_4a2b9f1a077d_35 e = .triggered ↔ triggered check_4a2b9f1a077d_35 e :=
  triggered_iff check_4a2b9f1a077d_35 e
example : tests check_4a2b9f1a077d_35 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .notTriggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
