import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十七条（节选）　利用未向社会开放的珍贵河湟文化档案、资料、实物等，应当依照规定报相关部门批准。
明示办理依据核对
-/
def check_1d37096abfea_27 : Rule :=
  ⟨"利用未向社会开放的珍贵河湟文化档案、资料、实物等，应当", false, "依照规定", "报相关部门批准", .rules, false⟩
theorem rule_1d37096abfea_27 (e : Evidence) :
    review check_1d37096abfea_27 e = .met ↔ observed check_1d37096abfea_27 e :=
  met_iff check_1d37096abfea_27 e
example : tests check_1d37096abfea_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十九条（节选）　境外组织或者个人到本市行政区域内进行河湟文化调查研究，应当依照法定程序报批。
明示办理依据核对
-/
def check_1d37096abfea_29 : Rule :=
  ⟨"境外组织或者个人到本市行政区域内进行河湟文化调查研究，应当", false, "依照法定程序", "报批", .process, false⟩
theorem rule_1d37096abfea_29 (e : Evidence) :
    review check_1d37096abfea_29 e = .met ↔ observed check_1d37096abfea_29 e :=
  met_iff check_1d37096abfea_29 e
example : tests check_1d37096abfea_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
