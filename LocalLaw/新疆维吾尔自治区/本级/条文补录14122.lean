import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十七条（节选）　使用坎儿井的水需要办理取水许可手续的，依照国家有关规定执行。
按明文援引核对办理
-/
def check_b4af8d981ad3_27 : Rule :=
  ⟨"使用坎儿井的水需要办理取水许可手续的，", "依照", "国家有关规定", "执行", .direct⟩
theorem rule_b4af8d981ad3_27 (e : Evidence) :
    review check_b4af8d981ad3_27 e = success check_b4af8d981ad3_27.mode ↔
    e.scope check_b4af8d981ad3_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b4af8d981ad3_27.authority = .yes ∧ e.version check_b4af8d981ad3_27.authority = .yes ∧
    route check_b4af8d981ad3_27 e = .yes ∧ e.performed check_b4af8d981ad3_27.act = .yes ∧
    e.conformity check_b4af8d981ad3_27.authority check_b4af8d981ad3_27.act = .yes :=
  success_iff check_b4af8d981ad3_27 e
example : tests check_b4af8d981ad3_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第八条（节选）　计量认证合格证书有效期满前三个月，应当按照规定申请复查。
按明文援引核对办理
-/
def check_5b2bb085cd4e_8 : Rule :=
  ⟨"计量认证合格证书有效期满前三个月，应当", "按照", "规定", "申请复查", .direct⟩
theorem rule_5b2bb085cd4e_8 (e : Evidence) :
    review check_5b2bb085cd4e_8 e = success check_5b2bb085cd4e_8.mode ↔
    e.scope check_5b2bb085cd4e_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5b2bb085cd4e_8.authority = .yes ∧ e.version check_5b2bb085cd4e_8.authority = .yes ∧
    route check_5b2bb085cd4e_8 e = .yes ∧ e.performed check_5b2bb085cd4e_8.act = .yes ∧
    e.conformity check_5b2bb085cd4e_8.authority check_5b2bb085cd4e_8.act = .yes :=
  success_iff check_5b2bb085cd4e_8 e
example : tests check_5b2bb085cd4e_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
