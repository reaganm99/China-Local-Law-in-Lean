import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第十五条（节选）　户外广告设施招投标、拍卖等公告的内容，应当包括发布公益广告的数量、时限、形式等条件。
明确事项核对
-/
def check_25818a237a10_15 : Rule := ⟨"户外广告设施招投标、拍卖等公告的内容，", .specify, none, "包括", "发布公益广告的数量、时限、形式等条件", []⟩
theorem rule_25818a237a10_15 (e : Evidence) :
    review check_25818a237a10_15 e = .unmet ↔ deficient check_25818a237a10_15 e :=
  gap_iff check_25818a237a10_15 e
example : tests check_25818a237a10_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
