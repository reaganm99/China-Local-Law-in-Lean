import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十六条（节选）　挖掘单位或者个人应当按照相关规定回填，
明示办理依据核对
-/
def check_8fee130c769f_16 : Rule :=
  ⟨"挖掘单位或者个人应当", false, "按照相关规定", "回填", .rules, false⟩
theorem rule_8fee130c769f_16 (e : Evidence) :
    review check_8fee130c769f_16 e = .met ↔ observed check_8fee130c769f_16 e :=
  met_iff check_8fee130c769f_16 e
example : tests check_8fee130c769f_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第四条（节选）　黑土层深厚、土壤性状良好的黑土地应当按照规定的标准划入永久基本农田，
明示办理依据核对
-/
def check_fb7463be5e37_4 : Rule :=
  ⟨"黑土层深厚、土壤性状良好的黑土地应当", false, "按照规定的标准", "划入永久基本农田", .standard, false⟩
theorem rule_fb7463be5e37_4 (e : Evidence) :
    review check_fb7463be5e37_4 e = .met ↔ observed check_fb7463be5e37_4 e :=
  met_iff check_fb7463be5e37_4 e
example : tests check_fb7463be5e37_4 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
