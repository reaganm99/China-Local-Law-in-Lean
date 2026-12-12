import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十六条（节选）　机关、院校以及宾馆、饭店等单位应当按照规定单独收集、存放本单位产生的餐厨垃圾，
明示办理依据核对
-/
def check_c6fdfacb15a4_36 : Rule :=
  ⟨"机关、院校以及宾馆、饭店等单位应当", false, "按照规定", "单独收集、存放本单位产生的餐厨垃圾", .rules, false⟩
theorem rule_c6fdfacb15a4_36 (e : Evidence) :
    review check_c6fdfacb15a4_36 e = .met ↔ observed check_c6fdfacb15a4_36 e :=
  met_iff check_c6fdfacb15a4_36 e
example : tests check_c6fdfacb15a4_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
