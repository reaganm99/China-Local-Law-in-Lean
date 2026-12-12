import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十七条（节选）　夜景照明和路灯照明的管理单位或者设置单位应当按照规定开闭夜景照明和路灯照明设施。
明示办理依据核对
-/
def check_aca150766727_27 : Rule :=
  ⟨"夜景照明和路灯照明的管理单位或者设置单位应当", false, "按照规定", "开闭夜景照明和路灯照明设施", .rules, false⟩
theorem rule_aca150766727_27 (e : Evidence) :
    review check_aca150766727_27 e = .met ↔ observed check_aca150766727_27 e :=
  met_iff check_aca150766727_27 e
example : tests check_aca150766727_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
