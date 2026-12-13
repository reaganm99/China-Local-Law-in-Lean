import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十一条（节选）　建设工程竣工后，未经国家安全机关验收合格不得投入使用。
单项禁止记录核对
-/
def check_68e7e3060abe_11 : Rule :=
  ⟨"建设工程竣工后，未经国家安全机关验收合格", ["不得投入使用"]⟩
theorem rule_68e7e3060abe_11 (e : Evidence) :
    (review check_68e7e3060abe_11 e = .noneOccurred ↔
      check_68e7e3060abe_11.prohibitions ≠ [] ∧ e.scope check_68e7e3060abe_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68e7e3060abe_11.prohibitions, e.occurred s = .no) ∧
    (review check_68e7e3060abe_11 e = .prohibitedSeen ↔
      check_68e7e3060abe_11.prohibitions ≠ [] ∧ e.scope check_68e7e3060abe_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68e7e3060abe_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_68e7e3060abe_11 e
example : tests check_68e7e3060abe_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十七条（节选）　招标人、招标代理机构发放招标文件时，只能向投标人收取工本费，不得以发放招标文件作为谋取经济利益的手段。
单项禁止记录核对
-/
def check_6abcebca8cd5_17 : Rule :=
  ⟨"招标人、招标代理机构发放招标文件时，只能向投标人收取工本费，", ["不得以发放招标文件作为谋取经济利益的手段"]⟩
theorem rule_6abcebca8cd5_17 (e : Evidence) :
    (review check_6abcebca8cd5_17 e = .noneOccurred ↔
      check_6abcebca8cd5_17.prohibitions ≠ [] ∧ e.scope check_6abcebca8cd5_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6abcebca8cd5_17.prohibitions, e.occurred s = .no) ∧
    (review check_6abcebca8cd5_17 e = .prohibitedSeen ↔
      check_6abcebca8cd5_17.prohibitions ≠ [] ∧ e.scope check_6abcebca8cd5_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6abcebca8cd5_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_6abcebca8cd5_17 e
example : tests check_6abcebca8cd5_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十二条（节选）　确认见义勇为、鉴定行为人的劳动能力以及颁发证书、出具鉴定意见，不得向申请人、举荐人、行为人收取任何费用，相关费用由见义勇为基金承担。
单项禁止记录核对
-/
def check_0e08a8f891a9_32 : Rule :=
  ⟨"确认见义勇为、鉴定行为人的劳动能力以及颁发证书、出具鉴定意见，", ["不得向申请人、举荐人、行为人收取任何费用，相关费用由见义勇为基金承担"]⟩
theorem rule_0e08a8f891a9_32 (e : Evidence) :
    (review check_0e08a8f891a9_32 e = .noneOccurred ↔
      check_0e08a8f891a9_32.prohibitions ≠ [] ∧ e.scope check_0e08a8f891a9_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e08a8f891a9_32.prohibitions, e.occurred s = .no) ∧
    (review check_0e08a8f891a9_32 e = .prohibitedSeen ↔
      check_0e08a8f891a9_32.prohibitions ≠ [] ∧ e.scope check_0e08a8f891a9_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e08a8f891a9_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_0e08a8f891a9_32 e
example : tests check_0e08a8f891a9_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
