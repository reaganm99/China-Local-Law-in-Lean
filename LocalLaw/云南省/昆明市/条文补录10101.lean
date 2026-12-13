import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十九条（节选）　核心保护范围内，除了新建、扩建必要的基础设施和公共服务设施外，不得进行新建、扩建活动。
单项禁止记录核对
-/
def check_1fb030bb8a9d_29 : Rule :=
  ⟨"核心保护范围内，除了新建、扩建必要的基础设施和公共服务设施外，", ["不得进行新建、扩建活动"]⟩
theorem rule_1fb030bb8a9d_29 (e : Evidence) :
    (review check_1fb030bb8a9d_29 e = .noneOccurred ↔
      check_1fb030bb8a9d_29.prohibitions ≠ [] ∧ e.scope check_1fb030bb8a9d_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1fb030bb8a9d_29.prohibitions, e.occurred s = .no) ∧
    (review check_1fb030bb8a9d_29 e = .prohibitedSeen ↔
      check_1fb030bb8a9d_29.prohibitions ≠ [] ∧ e.scope check_1fb030bb8a9d_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1fb030bb8a9d_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_1fb030bb8a9d_29 e
example : tests check_1fb030bb8a9d_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十九条（节选）　在规定的城市公共供水管道及其附属设施设备的地面和地下的安全保护范围内，禁止挖坑取土或者修建建筑物、构筑物等危害供水设施设备安全的活动。
单项禁止记录核对
-/
def check_bc9b53592022_29 : Rule :=
  ⟨"在规定的城市公共供水管道及其附属设施设备的地面和地下的安全保护范围内，", ["禁止挖坑取土或者修建建筑物、构筑物等危害供水设施设备安全的活动"]⟩
theorem rule_bc9b53592022_29 (e : Evidence) :
    (review check_bc9b53592022_29 e = .noneOccurred ↔
      check_bc9b53592022_29.prohibitions ≠ [] ∧ e.scope check_bc9b53592022_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc9b53592022_29.prohibitions, e.occurred s = .no) ∧
    (review check_bc9b53592022_29 e = .prohibitedSeen ↔
      check_bc9b53592022_29.prohibitions ≠ [] ∧ e.scope check_bc9b53592022_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc9b53592022_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_bc9b53592022_29 e
example : tests check_bc9b53592022_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十一条（节选）　具有转输功能的排水设施，其产权单位或者使用单位不得妨碍上游雨水、污水的排放，不得擅自阻塞、填埋、缩小断面、改变功能和高程。
并列禁止记录核对
-/
def check_b731d81dfe0d_11 : Rule :=
  ⟨"具有转输功能的排水设施，其产权单位或者使用单位", ["不得妨碍上游雨水、污水的排放", "不得擅自阻塞、填埋、缩小断面、改变功能和高程"]⟩
theorem rule_b731d81dfe0d_11 (e : Evidence) :
    (review check_b731d81dfe0d_11 e = .noneOccurred ↔
      check_b731d81dfe0d_11.prohibitions ≠ [] ∧ e.scope check_b731d81dfe0d_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b731d81dfe0d_11.prohibitions, e.occurred s = .no) ∧
    (review check_b731d81dfe0d_11 e = .prohibitedSeen ↔
      check_b731d81dfe0d_11.prohibitions ≠ [] ∧ e.scope check_b731d81dfe0d_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b731d81dfe0d_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_b731d81dfe0d_11 e
example : tests check_b731d81dfe0d_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十八条（节选）　封存的电子档案载体不得查阅。
单项禁止记录核对
-/
def check_89fe06818301_38 : Rule :=
  ⟨"封存的电子档案载体", ["不得查阅"]⟩
theorem rule_89fe06818301_38 (e : Evidence) :
    (review check_89fe06818301_38 e = .noneOccurred ↔
      check_89fe06818301_38.prohibitions ≠ [] ∧ e.scope check_89fe06818301_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89fe06818301_38.prohibitions, e.occurred s = .no) ∧
    (review check_89fe06818301_38 e = .prohibitedSeen ↔
      check_89fe06818301_38.prohibitions ≠ [] ∧ e.scope check_89fe06818301_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89fe06818301_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_89fe06818301_38 e
example : tests check_89fe06818301_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十九条（节选）　任何单位和个人严禁在建筑内的疏散通道、楼梯间、安全出口等公共区域停放电动车或者为电动车充电。
单项禁止记录核对
-/
def check_30b2145e9465_19 : Rule :=
  ⟨"任何单位和个人", ["严禁在建筑内的疏散通道、楼梯间、安全出口等公共区域停放电动车或者为电动车充电"]⟩
theorem rule_30b2145e9465_19 (e : Evidence) :
    (review check_30b2145e9465_19 e = .noneOccurred ↔
      check_30b2145e9465_19.prohibitions ≠ [] ∧ e.scope check_30b2145e9465_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_30b2145e9465_19.prohibitions, e.occurred s = .no) ∧
    (review check_30b2145e9465_19 e = .prohibitedSeen ↔
      check_30b2145e9465_19.prohibitions ≠ [] ∧ e.scope check_30b2145e9465_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_30b2145e9465_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_30b2145e9465_19 e
example : tests check_30b2145e9465_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第三十八条（节选）　叉车、挖掘机、装载机以及景区、企业内部使用的车辆，除特别许可外，不得上道路行驶。
单项禁止记录核对
-/
def check_fbea430a187b_38 : Rule :=
  ⟨"叉车、挖掘机、装载机以及景区、企业内部使用的车辆，除特别许可外，", ["不得上道路行驶"]⟩
theorem rule_fbea430a187b_38 (e : Evidence) :
    (review check_fbea430a187b_38 e = .noneOccurred ↔
      check_fbea430a187b_38.prohibitions ≠ [] ∧ e.scope check_fbea430a187b_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbea430a187b_38.prohibitions, e.occurred s = .no) ∧
    (review check_fbea430a187b_38 e = .prohibitedSeen ↔
      check_fbea430a187b_38.prohibitions ≠ [] ∧ e.scope check_fbea430a187b_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbea430a187b_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_fbea430a187b_38 e
example : tests check_fbea430a187b_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
