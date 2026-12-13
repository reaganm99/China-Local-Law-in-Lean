import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第七条（节选）　两个以上机关联合制定的规范性文件，由牵头制定机关按照国家和省市有关规定负责报送备案。
按明文援引核对办理
-/
def check_f87f02e04862_7 : Rule :=
  ⟨"两个以上机关联合制定的规范性文件，由牵头制定机关", "按照", "国家和省市有关规定", "负责报送备案", .direct⟩
theorem rule_f87f02e04862_7 (e : Evidence) :
    review check_f87f02e04862_7 e = success check_f87f02e04862_7.mode ↔
    e.scope check_f87f02e04862_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f87f02e04862_7.authority = .yes ∧ e.version check_f87f02e04862_7.authority = .yes ∧
    route check_f87f02e04862_7 e = .yes ∧ e.performed check_f87f02e04862_7.act = .yes ∧
    e.conformity check_f87f02e04862_7.authority check_f87f02e04862_7.act = .yes :=
  success_iff check_f87f02e04862_7 e
example : tests check_f87f02e04862_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
