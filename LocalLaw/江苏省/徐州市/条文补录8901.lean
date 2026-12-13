import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第二十条（节选）　公共体育设施管理单位违反本条例第十二条规定的，由体育主管部门责令限期改正；
责令限期改正事项核对
-/
def check_92fbde378dae_20 : Rule :=
  ⟨"公共体育设施管理单位违反本条例第十二条规定的", "体育主管部门", "改正", .deadline⟩
theorem rule_92fbde378dae_20 (e : Evidence) :
    review check_92fbde378dae_20 e = .matched ↔ confirmed check_92fbde378dae_20 e :=
  matched_iff check_92fbde378dae_20 e
example : tests check_92fbde378dae_20 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第二十一条（节选）　未缴纳矿产资源有关费用的，由市、县（市）国土资源行政主管部门责令限期补缴。
责令限期改正事项核对
-/
def check_0080b88d8c11_21 : Rule :=
  ⟨"未缴纳矿产资源有关费用的", "市、县（市）国土资源行政主管部门", "补缴", .deadline⟩
theorem rule_0080b88d8c11_21 (e : Evidence) :
    review check_0080b88d8c11_21 e = .matched ↔ confirmed check_0080b88d8c11_21 e :=
  matched_iff check_0080b88d8c11_21 e
example : tests check_0080b88d8c11_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
