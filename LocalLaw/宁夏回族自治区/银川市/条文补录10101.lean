import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第十三条（节选）　非公有制经济组织依法取得的名称、字号、注册商标、专利等权利，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_00995239f6f3_13 : Rule :=
  ⟨"非公有制经济组织依法取得的名称、字号、注册商标、专利等权利，任何单位和个人", ["不得侵犯"]⟩
theorem rule_00995239f6f3_13 (e : Evidence) :
    (review check_00995239f6f3_13 e = .noneOccurred ↔
      check_00995239f6f3_13.prohibitions ≠ [] ∧ e.scope check_00995239f6f3_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00995239f6f3_13.prohibitions, e.occurred s = .no) ∧
    (review check_00995239f6f3_13 e = .prohibitedSeen ↔
      check_00995239f6f3_13.prohibitions ≠ [] ∧ e.scope check_00995239f6f3_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00995239f6f3_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_00995239f6f3_13 e
example : tests check_00995239f6f3_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十一条（节选）　任何单位和个人不得非法向房地产开发企业收取费用，不得无偿占用或者强迫压价购买房地产开发企业的商品房。
并列禁止记录核对
-/
def check_1b968d79ad37_11 : Rule :=
  ⟨"任何单位和个人", ["不得非法向房地产开发企业收取费用", "不得无偿占用或者强迫压价购买房地产开发企业的商品房"]⟩
theorem rule_1b968d79ad37_11 (e : Evidence) :
    (review check_1b968d79ad37_11 e = .noneOccurred ↔
      check_1b968d79ad37_11.prohibitions ≠ [] ∧ e.scope check_1b968d79ad37_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1b968d79ad37_11.prohibitions, e.occurred s = .no) ∧
    (review check_1b968d79ad37_11 e = .prohibitedSeen ↔
      check_1b968d79ad37_11.prohibitions ≠ [] ∧ e.scope check_1b968d79ad37_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1b968d79ad37_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_1b968d79ad37_11 e
example : tests check_1b968d79ad37_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第八条（节选）　新建建筑禁止使用实心黏土砖。
单项禁止记录核对
-/
def check_7a9044e63150_8 : Rule :=
  ⟨"新建建筑", ["禁止使用实心黏土砖"]⟩
theorem rule_7a9044e63150_8 (e : Evidence) :
    (review check_7a9044e63150_8 e = .noneOccurred ↔
      check_7a9044e63150_8.prohibitions ≠ [] ∧ e.scope check_7a9044e63150_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7a9044e63150_8.prohibitions, e.occurred s = .no) ∧
    (review check_7a9044e63150_8 e = .prohibitedSeen ↔
      check_7a9044e63150_8.prohibitions ≠ [] ∧ e.scope check_7a9044e63150_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7a9044e63150_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_7a9044e63150_8 e
example : tests check_7a9044e63150_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第十二条（节选）　房地产经纪机构受理的房地产经纪业务，未经委托人同意，不得转让。
单项禁止记录核对
-/
def check_8ceb8cde86d1_12 : Rule :=
  ⟨"房地产经纪机构受理的房地产经纪业务，未经委托人同意，", ["不得转让"]⟩
theorem rule_8ceb8cde86d1_12 (e : Evidence) :
    (review check_8ceb8cde86d1_12 e = .noneOccurred ↔
      check_8ceb8cde86d1_12.prohibitions ≠ [] ∧ e.scope check_8ceb8cde86d1_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8ceb8cde86d1_12.prohibitions, e.occurred s = .no) ∧
    (review check_8ceb8cde86d1_12 e = .prohibitedSeen ↔
      check_8ceb8cde86d1_12.prohibitions ≠ [] ∧ e.scope check_8ceb8cde86d1_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8ceb8cde86d1_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_8ceb8cde86d1_12 e
example : tests check_8ceb8cde86d1_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
