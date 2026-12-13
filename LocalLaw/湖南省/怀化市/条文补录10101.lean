import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第十四条（节选）　传统村落核心保护区内不得擅自新建、改建、扩建或者重建。
单项禁止记录核对
-/
def check_d9d0476b263e_14 : Rule :=
  ⟨"传统村落核心保护区内", ["不得擅自新建、改建、扩建或者重建"]⟩
theorem rule_d9d0476b263e_14 (e : Evidence) :
    (review check_d9d0476b263e_14 e = .noneOccurred ↔
      check_d9d0476b263e_14.prohibitions ≠ [] ∧ e.scope check_d9d0476b263e_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d9d0476b263e_14.prohibitions, e.occurred s = .no) ∧
    (review check_d9d0476b263e_14 e = .prohibitedSeen ↔
      check_d9d0476b263e_14.prohibitions ≠ [] ∧ e.scope check_d9d0476b263e_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d9d0476b263e_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_d9d0476b263e_14 e
example : tests check_d9d0476b263e_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第十二条（节选）　规划确定的城市公园用地，除因国家重点工程、城市重大基础设施项目建设外，任何单位和个人不得占用或者改变其用地性质。
单项禁止记录核对
-/
def check_946653ca0774_12 : Rule :=
  ⟨"规划确定的城市公园用地，除因国家重点工程、城市重大基础设施项目建设外，任何单位和个人", ["不得占用或者改变其用地性质"]⟩
theorem rule_946653ca0774_12 (e : Evidence) :
    (review check_946653ca0774_12 e = .noneOccurred ↔
      check_946653ca0774_12.prohibitions ≠ [] ∧ e.scope check_946653ca0774_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_946653ca0774_12.prohibitions, e.occurred s = .no) ∧
    (review check_946653ca0774_12 e = .prohibitedSeen ↔
      check_946653ca0774_12.prohibitions ≠ [] ∧ e.scope check_946653ca0774_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_946653ca0774_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_946653ca0774_12 e
example : tests check_946653ca0774_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第二十二条（节选）　每日十二时三十分至十五时、二十一时至次日七时，禁止在城市公园内使用扩音设备，或者从事其他产生超标噪声干扰周围居民生活环境的活动。
单项禁止记录核对
-/
def check_946653ca0774_22 : Rule :=
  ⟨"每日十二时三十分至十五时、二十一时至次日七时，", ["禁止在城市公园内使用扩音设备，或者从事其他产生超标噪声干扰周围居民生活环境的活动"]⟩
theorem rule_946653ca0774_22 (e : Evidence) :
    (review check_946653ca0774_22 e = .noneOccurred ↔
      check_946653ca0774_22.prohibitions ≠ [] ∧ e.scope check_946653ca0774_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_946653ca0774_22.prohibitions, e.occurred s = .no) ∧
    (review check_946653ca0774_22 e = .prohibitedSeen ↔
      check_946653ca0774_22.prohibitions ≠ [] ∧ e.scope check_946653ca0774_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_946653ca0774_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_946653ca0774_22 e
example : tests check_946653ca0774_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第十二条（节选）　临街建筑物的外立面、屋顶、平台、外走廊，不得设置不符合城市容貌标准的设施，不得吊挂、晾晒和搁置有碍市容市貌、危及安全的物品。
并列禁止记录核对
-/
def check_4aadcdb051c4_12 : Rule :=
  ⟨"临街建筑物的外立面、屋顶、平台、外走廊，", ["不得设置不符合城市容貌标准的设施", "不得吊挂、晾晒和搁置有碍市容市貌、危及安全的物品"]⟩
theorem rule_4aadcdb051c4_12 (e : Evidence) :
    (review check_4aadcdb051c4_12 e = .noneOccurred ↔
      check_4aadcdb051c4_12.prohibitions ≠ [] ∧ e.scope check_4aadcdb051c4_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4aadcdb051c4_12.prohibitions, e.occurred s = .no) ∧
    (review check_4aadcdb051c4_12 e = .prohibitedSeen ↔
      check_4aadcdb051c4_12.prohibitions ≠ [] ∧ e.scope check_4aadcdb051c4_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4aadcdb051c4_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_4aadcdb051c4_12 e
example : tests check_4aadcdb051c4_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
