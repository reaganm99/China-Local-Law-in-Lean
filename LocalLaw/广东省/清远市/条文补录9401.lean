import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第十二条（节选）　生活垃圾分类投放管理实行管理责任人制度，具体责任人按照《广东省城乡生活垃圾管理条例》的规定确定。
按明文援引核对办理
-/
def check_6192db53dcf2_12 : Rule :=
  ⟨"生活垃圾分类投放管理实行管理责任人制度，具体责任人", "按照", "《广东省城乡生活垃圾管理条例》的规定", "确定", .direct⟩
theorem rule_6192db53dcf2_12 (e : Evidence) :
    review check_6192db53dcf2_12 e = success check_6192db53dcf2_12.mode ↔
    e.scope check_6192db53dcf2_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6192db53dcf2_12.authority = .yes ∧ e.version check_6192db53dcf2_12.authority = .yes ∧
    route check_6192db53dcf2_12 e = .yes ∧ e.performed check_6192db53dcf2_12.act = .yes ∧
    e.conformity check_6192db53dcf2_12.authority check_6192db53dcf2_12.act = .yes :=
  success_iff check_6192db53dcf2_12 e
example : tests check_6192db53dcf2_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
