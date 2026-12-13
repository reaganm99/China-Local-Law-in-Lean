import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第七条（节选）　有关机关、组织及其工作人员在研究办理代表建议、批评和意见过程中不得向代表请托与办理无关的事项，不得利用职权或者职务上的影响为本人或者他人牟取利益。
并列禁止记录核对
-/
def check_9fc243516b90_7 : Rule :=
  ⟨"有关机关、组织及其工作人员在研究办理代表建议、批评和意见过程中", ["不得向代表请托与办理无关的事项", "不得利用职权或者职务上的影响为本人或者他人牟取利益"]⟩
theorem rule_9fc243516b90_7 (e : Evidence) :
    (review check_9fc243516b90_7 e = .noneOccurred ↔
      check_9fc243516b90_7.prohibitions ≠ [] ∧ e.scope check_9fc243516b90_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9fc243516b90_7.prohibitions, e.occurred s = .no) ∧
    (review check_9fc243516b90_7 e = .prohibitedSeen ↔
      check_9fc243516b90_7.prohibitions ≠ [] ∧ e.scope check_9fc243516b90_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9fc243516b90_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_9fc243516b90_7 e
example : tests check_9fc243516b90_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第十三条（节选）　所得收入全部留归本单位，纳入单位预算，不上缴国库，财政主管部门不得因科技成果转化所得收入核减该单位资金预算。
单项禁止记录核对
-/
def check_f430d07044b0_13 : Rule :=
  ⟨"所得收入全部留归本单位，纳入单位预算，不上缴国库，财政主管部门", ["不得因科技成果转化所得收入核减该单位资金预算"]⟩
theorem rule_f430d07044b0_13 (e : Evidence) :
    (review check_f430d07044b0_13 e = .noneOccurred ↔
      check_f430d07044b0_13.prohibitions ≠ [] ∧ e.scope check_f430d07044b0_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f430d07044b0_13.prohibitions, e.occurred s = .no) ∧
    (review check_f430d07044b0_13 e = .prohibitedSeen ↔
      check_f430d07044b0_13.prohibitions ≠ [] ∧ e.scope check_f430d07044b0_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f430d07044b0_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_f430d07044b0_13 e
example : tests check_f430d07044b0_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十六条（节选）　二十一时至次日八时，在街道、广场、公园等公共场所，不得组织或者开展产生噪声污染、影响周边居民正常休息的娱乐、健身等活动。
单项禁止记录核对
-/
def check_66d365ca3cf3_26 : Rule :=
  ⟨"二十一时至次日八时，在街道、广场、公园等公共场所，", ["不得组织或者开展产生噪声污染、影响周边居民正常休息的娱乐、健身等活动"]⟩
theorem rule_66d365ca3cf3_26 (e : Evidence) :
    (review check_66d365ca3cf3_26 e = .noneOccurred ↔
      check_66d365ca3cf3_26.prohibitions ≠ [] ∧ e.scope check_66d365ca3cf3_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_66d365ca3cf3_26.prohibitions, e.occurred s = .no) ∧
    (review check_66d365ca3cf3_26 e = .prohibitedSeen ↔
      check_66d365ca3cf3_26.prohibitions ≠ [] ∧ e.scope check_66d365ca3cf3_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_66d365ca3cf3_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_66d365ca3cf3_26 e
example : tests check_66d365ca3cf3_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第八条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_cb61adabdd67_8 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_cb61adabdd67_8 (e : Evidence) :
    (review check_cb61adabdd67_8 e = .noneOccurred ↔
      check_cb61adabdd67_8.prohibitions ≠ [] ∧ e.scope check_cb61adabdd67_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cb61adabdd67_8.prohibitions, e.occurred s = .no) ∧
    (review check_cb61adabdd67_8 e = .prohibitedSeen ↔
      check_cb61adabdd67_8.prohibitions ≠ [] ∧ e.scope check_cb61adabdd67_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cb61adabdd67_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_cb61adabdd67_8 e
example : tests check_cb61adabdd67_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
