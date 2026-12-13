import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二十条（节选）　因街巷空间限制，无法实行雨污分流的，雨污合流排入城市污水收集系统，不得排入河道。
单项禁止记录核对
-/
def check_f0485f73fb01_20 : Rule :=
  ⟨"因街巷空间限制，无法实行雨污分流的，雨污合流排入城市污水收集系统，", ["不得排入河道"]⟩
theorem rule_f0485f73fb01_20 (e : Evidence) :
    (review check_f0485f73fb01_20 e = .noneOccurred ↔
      check_f0485f73fb01_20.prohibitions ≠ [] ∧ e.scope check_f0485f73fb01_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f0485f73fb01_20.prohibitions, e.occurred s = .no) ∧
    (review check_f0485f73fb01_20 e = .prohibitedSeen ↔
      check_f0485f73fb01_20.prohibitions ≠ [] ∧ e.scope check_f0485f73fb01_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f0485f73fb01_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_f0485f73fb01_20 e
example : tests check_f0485f73fb01_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第十一条（节选）　厨房、卫生间、阳台、车库和地下储藏室不得出租用于居住。
单项禁止记录核对
-/
def check_04ff206d1311_11 : Rule :=
  ⟨"厨房、卫生间、阳台、车库和地下储藏室", ["不得出租用于居住"]⟩
theorem rule_04ff206d1311_11 (e : Evidence) :
    (review check_04ff206d1311_11 e = .noneOccurred ↔
      check_04ff206d1311_11.prohibitions ≠ [] ∧ e.scope check_04ff206d1311_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_04ff206d1311_11.prohibitions, e.occurred s = .no) ∧
    (review check_04ff206d1311_11 e = .prohibitedSeen ↔
      check_04ff206d1311_11.prohibitions ≠ [] ∧ e.scope check_04ff206d1311_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_04ff206d1311_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_04ff206d1311_11 e
example : tests check_04ff206d1311_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第十七条（节选）　市、县级市地名主管部门和交通、水利、园林等专业主管部门，负责编纂本行政区域或者本系统的标准地名出版物，及时向社会提供标准地名，其他部门不得编纂标准化地名工具图书。
单项禁止记录核对
-/
def check_6990b51241d3_17 : Rule :=
  ⟨"市、县级市地名主管部门和交通、水利、园林等专业主管部门，负责编纂本行政区域或者本系统的标准地名出版物，及时向社会提供标准地名，其他部门", ["不得编纂标准化地名工具图书"]⟩
theorem rule_6990b51241d3_17 (e : Evidence) :
    (review check_6990b51241d3_17 e = .noneOccurred ↔
      check_6990b51241d3_17.prohibitions ≠ [] ∧ e.scope check_6990b51241d3_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6990b51241d3_17.prohibitions, e.occurred s = .no) ∧
    (review check_6990b51241d3_17 e = .prohibitedSeen ↔
      check_6990b51241d3_17.prohibitions ≠ [] ∧ e.scope check_6990b51241d3_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6990b51241d3_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_6990b51241d3_17 e
example : tests check_6990b51241d3_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
