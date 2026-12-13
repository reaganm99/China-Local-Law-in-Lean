import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第六条（节选）　申请挖掘新建、扩建、改建交付使用后5年内和大修竣工后3年内城市道路，或者申请在当年十一月一日至翌年四月十五日期间挖掘的，住房和城乡建设部门应当报请本级人民政府批准后，按照前款规定作出决定。
按明文援引核对办理
-/
def check_8fee130c769f_6 : Rule :=
  ⟨"申请挖掘新建、扩建、改建交付使用后5年内和大修竣工后3年内城市道路，或者申请在当年十一月一日至翌年四月十五日期间挖掘的，住房和城乡建设部门应当报请本级人民政府批准后，", "按照", "前款规定", "作出决定", .direct⟩
theorem rule_8fee130c769f_6 (e : Evidence) :
    review check_8fee130c769f_6 e = success check_8fee130c769f_6.mode ↔
    e.scope check_8fee130c769f_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8fee130c769f_6.authority = .yes ∧ e.version check_8fee130c769f_6.authority = .yes ∧
    route check_8fee130c769f_6 e = .yes ∧ e.performed check_8fee130c769f_6.act = .yes ∧
    e.conformity check_8fee130c769f_6.authority check_8fee130c769f_6.act = .yes :=
  success_iff check_8fee130c769f_6 e
example : tests check_8fee130c769f_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
