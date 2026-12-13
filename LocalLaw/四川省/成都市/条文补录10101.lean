import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二十五条（节选）　在外围控制区内，任何单位和个人未经批准不得从事可能污染三岔湖区域水源的生产建设活动。
单项禁止记录核对
-/
def check_fd93cda3a578_25 : Rule :=
  ⟨"在外围控制区内，任何单位和个人未经批准", ["不得从事可能污染三岔湖区域水源的生产建设活动"]⟩
theorem rule_fd93cda3a578_25 (e : Evidence) :
    (review check_fd93cda3a578_25 e = .noneOccurred ↔
      check_fd93cda3a578_25.prohibitions ≠ [] ∧ e.scope check_fd93cda3a578_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fd93cda3a578_25.prohibitions, e.occurred s = .no) ∧
    (review check_fd93cda3a578_25 e = .prohibitedSeen ↔
      check_fd93cda3a578_25.prohibitions ≠ [] ∧ e.scope check_fd93cda3a578_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fd93cda3a578_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_fd93cda3a578_25 e
example : tests check_fd93cda3a578_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第二十三条（节选）　对依法进行的产品质量监督检查，生产者、销售者不得拒绝。
单项禁止记录核对
-/
def check_6c9af649edd1_23 : Rule :=
  ⟨"对依法进行的产品质量监督检查，生产者、销售者", ["不得拒绝"]⟩
theorem rule_6c9af649edd1_23 (e : Evidence) :
    (review check_6c9af649edd1_23 e = .noneOccurred ↔
      check_6c9af649edd1_23.prohibitions ≠ [] ∧ e.scope check_6c9af649edd1_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6c9af649edd1_23.prohibitions, e.occurred s = .no) ∧
    (review check_6c9af649edd1_23 e = .prohibitedSeen ↔
      check_6c9af649edd1_23.prohibitions ≠ [] ∧ e.scope check_6c9af649edd1_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6c9af649edd1_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_6c9af649edd1_23 e
example : tests check_6c9af649edd1_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第三十三条（节选）　游客应文明游园，爱护公物，保护环境，不得影响和妨碍他人游览、休憩。
单项禁止记录核对
-/
def check_150ddaea0c1c_33 : Rule :=
  ⟨"游客应文明游园，爱护公物，保护环境，", ["不得影响和妨碍他人游览、休憩"]⟩
theorem rule_150ddaea0c1c_33 (e : Evidence) :
    (review check_150ddaea0c1c_33 e = .noneOccurred ↔
      check_150ddaea0c1c_33.prohibitions ≠ [] ∧ e.scope check_150ddaea0c1c_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_150ddaea0c1c_33.prohibitions, e.occurred s = .no) ∧
    (review check_150ddaea0c1c_33 e = .prohibitedSeen ↔
      check_150ddaea0c1c_33.prohibitions ≠ [] ∧ e.scope check_150ddaea0c1c_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_150ddaea0c1c_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_150ddaea0c1c_33 e
example : tests check_150ddaea0c1c_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第七条（节选）　摩托车维修、销售、使用者不得拼装或者擅自改装摩托车。
单项禁止记录核对
-/
def check_e4e65d7c4a9f_7 : Rule :=
  ⟨"摩托车维修、销售、使用者", ["不得拼装或者擅自改装摩托车"]⟩
theorem rule_e4e65d7c4a9f_7 (e : Evidence) :
    (review check_e4e65d7c4a9f_7 e = .noneOccurred ↔
      check_e4e65d7c4a9f_7.prohibitions ≠ [] ∧ e.scope check_e4e65d7c4a9f_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4e65d7c4a9f_7.prohibitions, e.occurred s = .no) ∧
    (review check_e4e65d7c4a9f_7 e = .prohibitedSeen ↔
      check_e4e65d7c4a9f_7.prohibitions ≠ [] ∧ e.scope check_e4e65d7c4a9f_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4e65d7c4a9f_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_e4e65d7c4a9f_7 e
example : tests check_e4e65d7c4a9f_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十四条（节选）　行政执法机关依法作出的行政行为，非经法定程序，不得改变和撤销。
单项禁止记录核对
-/
def check_007131cf00a5_24 : Rule :=
  ⟨"行政执法机关依法作出的行政行为，非经法定程序，", ["不得改变和撤销"]⟩
theorem rule_007131cf00a5_24 (e : Evidence) :
    (review check_007131cf00a5_24 e = .noneOccurred ↔
      check_007131cf00a5_24.prohibitions ≠ [] ∧ e.scope check_007131cf00a5_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_007131cf00a5_24.prohibitions, e.occurred s = .no) ∧
    (review check_007131cf00a5_24 e = .prohibitedSeen ↔
      check_007131cf00a5_24.prohibitions ≠ [] ∧ e.scope check_007131cf00a5_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_007131cf00a5_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_007131cf00a5_24 e
example : tests check_007131cf00a5_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
