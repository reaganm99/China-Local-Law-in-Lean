import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十条（节选）　在分散式饮用水水源保护范围禁止从事法律、法规规定的可能污染饮用水水源的行为。
单项禁止记录核对
-/
def check_89277aa35227_10 : Rule :=
  ⟨"在分散式饮用水水源保护范围", ["禁止从事法律、法规规定的可能污染饮用水水源的行为"]⟩
theorem rule_89277aa35227_10 (e : Evidence) :
    (review check_89277aa35227_10 e = .noneOccurred ↔
      check_89277aa35227_10.prohibitions ≠ [] ∧ e.scope check_89277aa35227_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89277aa35227_10.prohibitions, e.occurred s = .no) ∧
    (review check_89277aa35227_10 e = .prohibitedSeen ↔
      check_89277aa35227_10.prohibitions ≠ [] ∧ e.scope check_89277aa35227_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89277aa35227_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_89277aa35227_10 e
example : tests check_89277aa35227_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十六条（节选）　在伊犁河河道管理范围内，除符合伊犁河谷生态环境保护规划的公共基础设施、文物保护设施、旅游配套设施建设以及已有居民在原址上依法翻建外，不得采砂、取土、新建或者扩建建筑物。
单项禁止记录核对
-/
def check_b9019dab9155_46 : Rule :=
  ⟨"在伊犁河河道管理范围内，除符合伊犁河谷生态环境保护规划的公共基础设施、文物保护设施、旅游配套设施建设以及已有居民在原址上依法翻建外，", ["不得采砂、取土、新建或者扩建建筑物"]⟩
theorem rule_b9019dab9155_46 (e : Evidence) :
    (review check_b9019dab9155_46 e = .noneOccurred ↔
      check_b9019dab9155_46.prohibitions ≠ [] ∧ e.scope check_b9019dab9155_46.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b9019dab9155_46.prohibitions, e.occurred s = .no) ∧
    (review check_b9019dab9155_46 e = .prohibitedSeen ↔
      check_b9019dab9155_46.prohibitions ≠ [] ∧ e.scope check_b9019dab9155_46.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b9019dab9155_46.prohibitions, e.occurred s = .yes) :=
  outcomes check_b9019dab9155_46 e
example : tests check_b9019dab9155_46 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
