import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十八条（节选）　使用水工程供应水的单位和个人，应当按照规定向供水单位缴纳水费。
明示办理依据核对
-/
def check_0c97cf09bbbb_28 : Rule :=
  ⟨"使用水工程供应水的单位和个人，应当", false, "按照规定", "向供水单位缴纳水费", .rules, false⟩
theorem rule_0c97cf09bbbb_28 (e : Evidence) :
    review check_0c97cf09bbbb_28 e = .met ↔ observed check_0c97cf09bbbb_28 e :=
  met_iff check_0c97cf09bbbb_28 e
example : tests check_0c97cf09bbbb_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
