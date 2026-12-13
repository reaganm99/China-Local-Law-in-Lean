import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第十八条（节选）　任何组织或者个人不得在学校传教布道，不得强制中小学生加入宗教组织或者参加宗教活动，不得利用宗教进行妨碍国家教育制度的活动。
并列禁止记录核对
-/
def check_4a7065597de8_18 : Rule :=
  ⟨"任何组织或者个人", ["不得在学校传教布道", "不得强制中小学生加入宗教组织或者参加宗教活动", "不得利用宗教进行妨碍国家教育制度的活动"]⟩
theorem rule_4a7065597de8_18 (e : Evidence) :
    (review check_4a7065597de8_18 e = .noneOccurred ↔
      check_4a7065597de8_18.prohibitions ≠ [] ∧ e.scope check_4a7065597de8_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a7065597de8_18.prohibitions, e.occurred s = .no) ∧
    (review check_4a7065597de8_18 e = .prohibitedSeen ↔
      check_4a7065597de8_18.prohibitions ≠ [] ∧ e.scope check_4a7065597de8_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a7065597de8_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_4a7065597de8_18 e
example : tests check_4a7065597de8_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十九条（节选）　新型墙体材料生产企业生产产品、销售者销售产品，不得掺杂、掺假，不得以假充真、以次充好，不得以不合格产品冒充合格产品。
并列禁止记录核对
-/
def check_fa05841297a5_19 : Rule :=
  ⟨"新型墙体材料生产企业生产产品、销售者销售产品，", ["不得掺杂、掺假", "不得以假充真、以次充好", "不得以不合格产品冒充合格产品"]⟩
theorem rule_fa05841297a5_19 (e : Evidence) :
    (review check_fa05841297a5_19 e = .noneOccurred ↔
      check_fa05841297a5_19.prohibitions ≠ [] ∧ e.scope check_fa05841297a5_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fa05841297a5_19.prohibitions, e.occurred s = .no) ∧
    (review check_fa05841297a5_19 e = .prohibitedSeen ↔
      check_fa05841297a5_19.prohibitions ≠ [] ∧ e.scope check_fa05841297a5_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fa05841297a5_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_fa05841297a5_19 e
example : tests check_fa05841297a5_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第二十九条（节选）　客运出租汽车停车场、站、专用候客区和临时停靠站点禁止其他车辆使用。
单项禁止记录核对
-/
def check_3d90e3285a65_29 : Rule :=
  ⟨"客运出租汽车停车场、站、专用候客区和临时停靠站点", ["禁止其他车辆使用"]⟩
theorem rule_3d90e3285a65_29 (e : Evidence) :
    (review check_3d90e3285a65_29 e = .noneOccurred ↔
      check_3d90e3285a65_29.prohibitions ≠ [] ∧ e.scope check_3d90e3285a65_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3d90e3285a65_29.prohibitions, e.occurred s = .no) ∧
    (review check_3d90e3285a65_29 e = .prohibitedSeen ↔
      check_3d90e3285a65_29.prohibitions ≠ [] ∧ e.scope check_3d90e3285a65_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3d90e3285a65_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_3d90e3285a65_29 e
example : tests check_3d90e3285a65_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十六条（节选）　公民、法人或者其他组织禁止生产、销售、使用不符合国家或者太原绿色标准的环保建筑、装饰、装修材料。
单项禁止记录核对
-/
def check_85861e3d6f3a_26 : Rule :=
  ⟨"公民、法人或者其他组织", ["禁止生产、销售、使用不符合国家或者太原绿色标准的环保建筑、装饰、装修材料"]⟩
theorem rule_85861e3d6f3a_26 (e : Evidence) :
    (review check_85861e3d6f3a_26 e = .noneOccurred ↔
      check_85861e3d6f3a_26.prohibitions ≠ [] ∧ e.scope check_85861e3d6f3a_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_85861e3d6f3a_26.prohibitions, e.occurred s = .no) ∧
    (review check_85861e3d6f3a_26 e = .prohibitedSeen ↔
      check_85861e3d6f3a_26.prohibitions ≠ [] ∧ e.scope check_85861e3d6f3a_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_85861e3d6f3a_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_85861e3d6f3a_26 e
example : tests check_85861e3d6f3a_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十三条（节选）　成年子女或者其他亲属，不得以任何理由，强行索取、克扣老年人的财物。
单项禁止记录核对
-/
def check_8a3ff8ccc4bd_13 : Rule :=
  ⟨"成年子女或者其他亲属，", ["不得以任何理由，强行索取、克扣老年人的财物"]⟩
theorem rule_8a3ff8ccc4bd_13 (e : Evidence) :
    (review check_8a3ff8ccc4bd_13 e = .noneOccurred ↔
      check_8a3ff8ccc4bd_13.prohibitions ≠ [] ∧ e.scope check_8a3ff8ccc4bd_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8a3ff8ccc4bd_13.prohibitions, e.occurred s = .no) ∧
    (review check_8a3ff8ccc4bd_13 e = .prohibitedSeen ↔
      check_8a3ff8ccc4bd_13.prohibitions ≠ [] ∧ e.scope check_8a3ff8ccc4bd_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8a3ff8ccc4bd_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_8a3ff8ccc4bd_13 e
example : tests check_8a3ff8ccc4bd_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
