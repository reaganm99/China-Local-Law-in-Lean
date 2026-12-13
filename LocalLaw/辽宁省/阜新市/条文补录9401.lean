import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十一条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_d7aad9c26b2b_11 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_d7aad9c26b2b_11 (e : Evidence) :
    review check_d7aad9c26b2b_11 e = success check_d7aad9c26b2b_11.mode ↔
    e.scope check_d7aad9c26b2b_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d7aad9c26b2b_11.authority = .yes ∧ e.version check_d7aad9c26b2b_11.authority = .yes ∧
    route check_d7aad9c26b2b_11 e = .yes ∧ e.performed check_d7aad9c26b2b_11.act = .yes ∧
    e.conformity check_d7aad9c26b2b_11.authority check_d7aad9c26b2b_11.act = .yes :=
  success_iff check_d7aad9c26b2b_11 e
example : tests check_d7aad9c26b2b_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第二条（节选）　国家和省级工业遗产的申请条件和认定，按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_4ce0517cf3b1_2 : Rule :=
  ⟨"国家和省级工业遗产的申请条件和认定，", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_4ce0517cf3b1_2 (e : Evidence) :
    review check_4ce0517cf3b1_2 e = success check_4ce0517cf3b1_2.mode ↔
    e.scope check_4ce0517cf3b1_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4ce0517cf3b1_2.authority = .yes ∧ e.version check_4ce0517cf3b1_2.authority = .yes ∧
    route check_4ce0517cf3b1_2 e = .yes ∧ e.performed check_4ce0517cf3b1_2.act = .yes ∧
    e.conformity check_4ce0517cf3b1_2.authority check_4ce0517cf3b1_2.act = .yes :=
  success_iff check_4ce0517cf3b1_2 e
example : tests check_4ce0517cf3b1_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
