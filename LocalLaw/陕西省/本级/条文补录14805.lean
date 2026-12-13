import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十七条（节选）　通过审定或者经引种备案、登记的品种，其包装标识和宣传广告不得更改品种名称。
单项禁止记录核对
-/
def check_ca61f025824a_27 : Rule :=
  ⟨"通过审定或者经引种备案、登记的品种，其包装标识和宣传广告", ["不得更改品种名称"]⟩
theorem rule_ca61f025824a_27 (e : Evidence) :
    (review check_ca61f025824a_27 e = .noneOccurred ↔
      check_ca61f025824a_27.prohibitions ≠ [] ∧ e.scope check_ca61f025824a_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca61f025824a_27.prohibitions, e.occurred s = .no) ∧
    (review check_ca61f025824a_27 e = .prohibitedSeen ↔
      check_ca61f025824a_27.prohibitions ≠ [] ∧ e.scope check_ca61f025824a_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca61f025824a_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_ca61f025824a_27 e
example : tests check_ca61f025824a_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十七条（节选）　任何组织和个人不得强行指派志愿服务组织或者志愿者从事志愿服务活动，不得利用志愿服务组织、志愿者及其名义或者志愿服务标识进行非法、营利性、违背社会公德以及与志愿服务无关的活动。
并列禁止记录核对
-/
def check_9a8640773da2_27 : Rule :=
  ⟨"任何组织和个人", ["不得强行指派志愿服务组织或者志愿者从事志愿服务活动", "不得利用志愿服务组织、志愿者及其名义或者志愿服务标识进行非法、营利性、违背社会公德以及与志愿服务无关的活动"]⟩
theorem rule_9a8640773da2_27 (e : Evidence) :
    (review check_9a8640773da2_27 e = .noneOccurred ↔
      check_9a8640773da2_27.prohibitions ≠ [] ∧ e.scope check_9a8640773da2_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9a8640773da2_27.prohibitions, e.occurred s = .no) ∧
    (review check_9a8640773da2_27 e = .prohibitedSeen ↔
      check_9a8640773da2_27.prohibitions ≠ [] ∧ e.scope check_9a8640773da2_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9a8640773da2_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_9a8640773da2_27 e
example : tests check_9a8640773da2_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十四条（节选）　邮政企业营业场所、邮件处理和储运场所门前或者出入通道，禁止摆摊设点、堆物、停车，妨碍用户或者运邮车辆通行。
单项禁止记录核对
-/
def check_1dd78c77459d_34 : Rule :=
  ⟨"邮政企业营业场所、邮件处理和储运场所门前或者出入通道，", ["禁止摆摊设点、堆物、停车，妨碍用户或者运邮车辆通行"]⟩
theorem rule_1dd78c77459d_34 (e : Evidence) :
    (review check_1dd78c77459d_34 e = .noneOccurred ↔
      check_1dd78c77459d_34.prohibitions ≠ [] ∧ e.scope check_1dd78c77459d_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1dd78c77459d_34.prohibitions, e.occurred s = .no) ∧
    (review check_1dd78c77459d_34 e = .prohibitedSeen ↔
      check_1dd78c77459d_34.prohibitions ≠ [] ∧ e.scope check_1dd78c77459d_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1dd78c77459d_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_1dd78c77459d_34 e
example : tests check_1dd78c77459d_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
