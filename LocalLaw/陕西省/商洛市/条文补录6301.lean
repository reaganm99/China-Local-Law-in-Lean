import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第二十一条（节选）　农村居民饮水安全工程竣工后，应当按照相关规定进行验收，
明示办理依据核对
-/
def check_fa45f9e20bd7_21 : Rule :=
  ⟨"农村居民饮水安全工程竣工后，应当", false, "按照相关规定", "进行验收", .rules, false⟩
theorem rule_fa45f9e20bd7_21 (e : Evidence) :
    review check_fa45f9e20bd7_21 e = .met ↔ observed check_fa45f9e20bd7_21 e :=
  met_iff check_fa45f9e20bd7_21 e
example : tests check_fa45f9e20bd7_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
