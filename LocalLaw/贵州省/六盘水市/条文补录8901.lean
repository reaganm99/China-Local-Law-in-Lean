import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十六条（节选）　违反本条例第八条规定，乡、镇人民政府在村寨规划到期前未完成修编的，由县级人民政府责令改正，
责令改正事项核对
-/
def check_772b33a82ed0_36 : Rule :=
  ⟨"违反本条例第八条规定，乡、镇人民政府在村寨规划到期前未完成修编的", "县级人民政府", "改正", .unspecified⟩
theorem rule_772b33a82ed0_36 (e : Evidence) :
    review check_772b33a82ed0_36 e = .matched ↔ confirmed check_772b33a82ed0_36 e :=
  matched_iff check_772b33a82ed0_36 e
example : tests check_772b33a82ed0_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
