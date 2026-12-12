import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第二十六条（节选）　机动车、非机动车应当按照规定有序停放。
明示办理依据核对
-/
def check_7431e7d7edf4_26 : Rule :=
  ⟨"机动车、非机动车应当", false, "按照规定", "有序停放", .rules, false⟩
theorem rule_7431e7d7edf4_26 (e : Evidence) :
    review check_7431e7d7edf4_26 e = .met ↔ observed check_7431e7d7edf4_26 e :=
  met_iff check_7431e7d7edf4_26 e
example : tests check_7431e7d7edf4_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第二十五条（节选）　机动车停放设施经营者、停放人的违法行为，应当按照相关规定录入公共信用信息系统。
明示办理依据核对
-/
def check_0fe9c2265cb7_25 : Rule :=
  ⟨"机动车停放设施经营者、停放人的违法行为，应当", false, "按照相关规定", "录入公共信用信息系统", .rules, false⟩
theorem rule_0fe9c2265cb7_25 (e : Evidence) :
    review check_0fe9c2265cb7_25 e = .met ↔ observed check_0fe9c2265cb7_25 e :=
  met_iff check_0fe9c2265cb7_25 e
example : tests check_0fe9c2265cb7_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
