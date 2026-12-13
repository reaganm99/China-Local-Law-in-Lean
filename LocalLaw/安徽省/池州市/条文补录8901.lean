import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第五十二条（节选）　业主委员会及其委员有违反本条例第十七条规定行为的，由住房和城乡建设主管部门或者街道办事处、乡镇人民政府责令改正；
责令改正事项核对
-/
def check_d5f2004d02a6_52 : Rule :=
  ⟨"业主委员会及其委员有违反本条例第十七条规定行为的", "住房和城乡建设主管部门或者街道办事处、乡镇人民政府", "改正", .unspecified⟩
theorem rule_d5f2004d02a6_52 (e : Evidence) :
    review check_d5f2004d02a6_52 e = .matched ↔ confirmed check_d5f2004d02a6_52 e :=
  matched_iff check_d5f2004d02a6_52 e
example : tests check_d5f2004d02a6_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
