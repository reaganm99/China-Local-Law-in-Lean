import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第三十三条（节选）　违反本办法第二十六条第一款、第二款规定，未按规定缴纳生活垃圾处理费的，由市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门责令限期缴纳，
责令限期改正事项核对
-/
def check_cbaa54626751_33 : Rule :=
  ⟨"违反本办法第二十六条第一款、第二款规定，未按规定缴纳生活垃圾处理费的", "市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门", "缴纳", .deadline⟩
theorem rule_cbaa54626751_33 (e : Evidence) :
    review check_cbaa54626751_33 e = .matched ↔ confirmed check_cbaa54626751_33 e :=
  matched_iff check_cbaa54626751_33 e
example : tests check_cbaa54626751_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
