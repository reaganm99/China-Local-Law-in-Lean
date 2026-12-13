import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十八条（节选）　非经主席团或者常务主席会议决定，会议日程不得变更。
单项禁止记录核对
-/
def check_0e2a86c0d302_18 : Rule :=
  ⟨"非经主席团或者常务主席会议决定，会议日程", ["不得变更"]⟩
theorem rule_0e2a86c0d302_18 (e : Evidence) :
    (review check_0e2a86c0d302_18 e = .noneOccurred ↔
      check_0e2a86c0d302_18.prohibitions ≠ [] ∧ e.scope check_0e2a86c0d302_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e2a86c0d302_18.prohibitions, e.occurred s = .no) ∧
    (review check_0e2a86c0d302_18 e = .prohibitedSeen ↔
      check_0e2a86c0d302_18.prohibitions ≠ [] ∧ e.scope check_0e2a86c0d302_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e2a86c0d302_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_0e2a86c0d302_18 e
example : tests check_0e2a86c0d302_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十八条（节选）　非公路标志的设置不得影响公路的安全和运行，设置单位负责对其进行维护和管理。
单项禁止记录核对
-/
def check_42190a381f1e_18 : Rule :=
  ⟨"非公路标志的设置", ["不得影响公路的安全和运行，设置单位负责对其进行维护和管理"]⟩
theorem rule_42190a381f1e_18 (e : Evidence) :
    (review check_42190a381f1e_18 e = .noneOccurred ↔
      check_42190a381f1e_18.prohibitions ≠ [] ∧ e.scope check_42190a381f1e_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_42190a381f1e_18.prohibitions, e.occurred s = .no) ∧
    (review check_42190a381f1e_18 e = .prohibitedSeen ↔
      check_42190a381f1e_18.prohibitions ≠ [] ∧ e.scope check_42190a381f1e_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_42190a381f1e_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_42190a381f1e_18 e
example : tests check_42190a381f1e_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第九条（节选）　用人单位招用农民工，不得向其收取或者变相收取抵押金、抵押物、保证金及其他不合理费用和物品，不得扣押居民身份证、暂住证、驾驶证、资格证等证件。
并列禁止记录核对
-/
def check_18d161dd8ce5_9 : Rule :=
  ⟨"用人单位招用农民工，", ["不得向其收取或者变相收取抵押金、抵押物、保证金及其他不合理费用和物品", "不得扣押居民身份证、暂住证、驾驶证、资格证等证件"]⟩
theorem rule_18d161dd8ce5_9 (e : Evidence) :
    (review check_18d161dd8ce5_9 e = .noneOccurred ↔
      check_18d161dd8ce5_9.prohibitions ≠ [] ∧ e.scope check_18d161dd8ce5_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_18d161dd8ce5_9.prohibitions, e.occurred s = .no) ∧
    (review check_18d161dd8ce5_9 e = .prohibitedSeen ↔
      check_18d161dd8ce5_9.prohibitions ≠ [] ∧ e.scope check_18d161dd8ce5_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_18d161dd8ce5_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_18d161dd8ce5_9 e
example : tests check_18d161dd8ce5_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二十六条（节选）　用人单位不得因劳动者在发生紧急情况时自行撤离或者拒绝违章指挥、强令冒险作业，而解除劳动合同或者降低其工资、福利待遇。
单项禁止记录核对
-/
def check_7eb5d47f2ead_26 : Rule :=
  ⟨"用人单位", ["不得因劳动者在发生紧急情况时自行撤离或者拒绝违章指挥、强令冒险作业，而解除劳动合同或者降低其工资、福利待遇"]⟩
theorem rule_7eb5d47f2ead_26 (e : Evidence) :
    (review check_7eb5d47f2ead_26 e = .noneOccurred ↔
      check_7eb5d47f2ead_26.prohibitions ≠ [] ∧ e.scope check_7eb5d47f2ead_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7eb5d47f2ead_26.prohibitions, e.occurred s = .no) ∧
    (review check_7eb5d47f2ead_26 e = .prohibitedSeen ↔
      check_7eb5d47f2ead_26.prohibitions ≠ [] ∧ e.scope check_7eb5d47f2ead_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7eb5d47f2ead_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_7eb5d47f2ead_26 e
example : tests check_7eb5d47f2ead_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十二条（节选）　中央、省、设区的市所属单位分驻数地，其职工应分别参加所在地的选举，不得跨县、市、区划分选区。
单项禁止记录核对
-/
def check_4d4f4eb0ccae_22 : Rule :=
  ⟨"中央、省、设区的市所属单位分驻数地，其职工应分别参加所在地的选举，", ["不得跨县、市、区划分选区"]⟩
theorem rule_4d4f4eb0ccae_22 (e : Evidence) :
    (review check_4d4f4eb0ccae_22 e = .noneOccurred ↔
      check_4d4f4eb0ccae_22.prohibitions ≠ [] ∧ e.scope check_4d4f4eb0ccae_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4d4f4eb0ccae_22.prohibitions, e.occurred s = .no) ∧
    (review check_4d4f4eb0ccae_22 e = .prohibitedSeen ↔
      check_4d4f4eb0ccae_22.prohibitions ≠ [] ∧ e.scope check_4d4f4eb0ccae_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4d4f4eb0ccae_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_4d4f4eb0ccae_22 e
example : tests check_4d4f4eb0ccae_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第三十条（节选）　在规定的城市供水管道及其附属设施的地面和地下的安全保护范围内，禁止挖坑取土或者修建建筑物和构筑物等危害供水设施安全的活动。
单项禁止记录核对
-/
def check_30a492a1f802_30 : Rule :=
  ⟨"在规定的城市供水管道及其附属设施的地面和地下的安全保护范围内，", ["禁止挖坑取土或者修建建筑物和构筑物等危害供水设施安全的活动"]⟩
theorem rule_30a492a1f802_30 (e : Evidence) :
    (review check_30a492a1f802_30 e = .noneOccurred ↔
      check_30a492a1f802_30.prohibitions ≠ [] ∧ e.scope check_30a492a1f802_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_30a492a1f802_30.prohibitions, e.occurred s = .no) ∧
    (review check_30a492a1f802_30 e = .prohibitedSeen ↔
      check_30a492a1f802_30.prohibitions ≠ [] ∧ e.scope check_30a492a1f802_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_30a492a1f802_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_30a492a1f802_30 e
example : tests check_30a492a1f802_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三条（节选）　任何组织和个人不得以职工户籍、就业期限、就业形式等理由，不得以解除劳动合同、降低工资、不缴纳社会保险费等手段，阻挠和限制职工依法参加和组织工会。
并列禁止记录核对
-/
def check_d71271ee31c6_3 : Rule :=
  ⟨"任何组织和个人", ["不得以职工户籍、就业期限、就业形式等理由", "不得以解除劳动合同、降低工资、不缴纳社会保险费等手段，阻挠和限制职工依法参加和组织工会"]⟩
theorem rule_d71271ee31c6_3 (e : Evidence) :
    (review check_d71271ee31c6_3 e = .noneOccurred ↔
      check_d71271ee31c6_3.prohibitions ≠ [] ∧ e.scope check_d71271ee31c6_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d71271ee31c6_3.prohibitions, e.occurred s = .no) ∧
    (review check_d71271ee31c6_3 e = .prohibitedSeen ↔
      check_d71271ee31c6_3.prohibitions ≠ [] ∧ e.scope check_d71271ee31c6_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d71271ee31c6_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_d71271ee31c6_3 e
example : tests check_d71271ee31c6_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十六条（节选）　天然林严禁商品性采伐，禁止任何单位和个人从事足以造成天然林毁坏的活动。
并列禁止记录核对
-/
def check_06e6f8ea9e51_26 : Rule :=
  ⟨"天然林", ["严禁商品性采伐", "禁止任何单位和个人从事足以造成天然林毁坏的活动"]⟩
theorem rule_06e6f8ea9e51_26 (e : Evidence) :
    (review check_06e6f8ea9e51_26 e = .noneOccurred ↔
      check_06e6f8ea9e51_26.prohibitions ≠ [] ∧ e.scope check_06e6f8ea9e51_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_06e6f8ea9e51_26.prohibitions, e.occurred s = .no) ∧
    (review check_06e6f8ea9e51_26 e = .prohibitedSeen ↔
      check_06e6f8ea9e51_26.prohibitions ≠ [] ∧ e.scope check_06e6f8ea9e51_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_06e6f8ea9e51_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_06e6f8ea9e51_26 e
example : tests check_06e6f8ea9e51_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第十四条（节选）　老年人自有或者承租的住房，子女和其他亲属不得侵占，不得强迫、欺骗老年人抵押、改变产权或者租赁关系。
并列禁止记录核对
-/
def check_d192356ce639_14 : Rule :=
  ⟨"老年人自有或者承租的住房，子女和其他亲属", ["不得侵占", "不得强迫、欺骗老年人抵押、改变产权或者租赁关系"]⟩
theorem rule_d192356ce639_14 (e : Evidence) :
    (review check_d192356ce639_14 e = .noneOccurred ↔
      check_d192356ce639_14.prohibitions ≠ [] ∧ e.scope check_d192356ce639_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d192356ce639_14.prohibitions, e.occurred s = .no) ∧
    (review check_d192356ce639_14 e = .prohibitedSeen ↔
      check_d192356ce639_14.prohibitions ≠ [] ∧ e.scope check_d192356ce639_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d192356ce639_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_d192356ce639_14 e
example : tests check_d192356ce639_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十九条（节选）　管理范围内的土地由水工程管理单位依法使用，任何单位和个人不得侵占。
单项禁止记录核对
-/
def check_3de1d05ccfc0_19 : Rule :=
  ⟨"管理范围内的土地由水工程管理单位依法使用，任何单位和个人", ["不得侵占"]⟩
theorem rule_3de1d05ccfc0_19 (e : Evidence) :
    (review check_3de1d05ccfc0_19 e = .noneOccurred ↔
      check_3de1d05ccfc0_19.prohibitions ≠ [] ∧ e.scope check_3de1d05ccfc0_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3de1d05ccfc0_19.prohibitions, e.occurred s = .no) ∧
    (review check_3de1d05ccfc0_19 e = .prohibitedSeen ↔
      check_3de1d05ccfc0_19.prohibitions ≠ [] ∧ e.scope check_3de1d05ccfc0_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3de1d05ccfc0_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_3de1d05ccfc0_19 e
example : tests check_3de1d05ccfc0_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十三条（节选）　采矿权出租后，承租人不得转租。
单项禁止记录核对
-/
def check_d758c040305c_23 : Rule :=
  ⟨"采矿权出租后，承租人", ["不得转租"]⟩
theorem rule_d758c040305c_23 (e : Evidence) :
    (review check_d758c040305c_23 e = .noneOccurred ↔
      check_d758c040305c_23.prohibitions ≠ [] ∧ e.scope check_d758c040305c_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d758c040305c_23.prohibitions, e.occurred s = .no) ∧
    (review check_d758c040305c_23 e = .prohibitedSeen ↔
      check_d758c040305c_23.prohibitions ≠ [] ∧ e.scope check_d758c040305c_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d758c040305c_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_d758c040305c_23 e
example : tests check_d758c040305c_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
