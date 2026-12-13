import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第五十六条（节选）　市人民政府规章的备案审查，依照《福建省各级人民代表大会常务委员会规范性文件备案审查条例》的有关规定执行。
按明文援引核对办理
-/
def check_be098a8d2e5b_56 : Rule :=
  ⟨"市人民政府规章的备案审查，", "依照", "《福建省各级人民代表大会常务委员会规范性文件备案审查条例》的有关规定", "执行", .direct⟩
theorem rule_be098a8d2e5b_56 (e : Evidence) :
    review check_be098a8d2e5b_56 e = success check_be098a8d2e5b_56.mode ↔
    e.scope check_be098a8d2e5b_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_be098a8d2e5b_56.authority = .yes ∧ e.version check_be098a8d2e5b_56.authority = .yes ∧
    route check_be098a8d2e5b_56 e = .yes ∧ e.performed check_be098a8d2e5b_56.act = .yes ∧
    e.conformity check_be098a8d2e5b_56.authority check_be098a8d2e5b_56.act = .yes :=
  success_iff check_be098a8d2e5b_56 e
example : tests check_be098a8d2e5b_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十八条（节选）　由政府投资建设的公共停车场按照公共资源市场配置的有关规定确定经营管理主体。
按明文援引核对办理
-/
def check_9fa9361329b2_18 : Rule :=
  ⟨"由政府投资建设的公共停车场", "按照", "公共资源市场配置的有关规定", "确定经营管理主体", .direct⟩
theorem rule_9fa9361329b2_18 (e : Evidence) :
    review check_9fa9361329b2_18 e = success check_9fa9361329b2_18.mode ↔
    e.scope check_9fa9361329b2_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9fa9361329b2_18.authority = .yes ∧ e.version check_9fa9361329b2_18.authority = .yes ∧
    route check_9fa9361329b2_18 e = .yes ∧ e.performed check_9fa9361329b2_18.act = .yes ∧
    e.conformity check_9fa9361329b2_18.authority check_9fa9361329b2_18.act = .yes :=
  success_iff check_9fa9361329b2_18 e
example : tests check_9fa9361329b2_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
