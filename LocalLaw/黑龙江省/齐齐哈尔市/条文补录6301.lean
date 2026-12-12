import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十一条（节选）　利用水域开发旅游项目、设置浴场、进行养殖的，应当按照审批权限经市、县（市）水行政主管部门批准，
明示办理依据核对
-/
def check_a63113e4cea6_11 : Rule :=
  ⟨"利用水域开发旅游项目、设置浴场、进行养殖的，应当", false, "按照审批权限", "经市、县（市）水行政主管部门批准", .power, false⟩
theorem rule_a63113e4cea6_11 (e : Evidence) :
    review check_a63113e4cea6_11 e = .met ↔ observed check_a63113e4cea6_11 e :=
  met_iff check_a63113e4cea6_11 e
example : tests check_a63113e4cea6_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
