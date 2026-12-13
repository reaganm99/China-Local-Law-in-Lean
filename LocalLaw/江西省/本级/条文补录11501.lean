import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十六条（节选）　除必要的基础设施和公共服务设施以外，在传统村落核心保护区禁止新建、扩建建筑物、构筑物及其他设施。
禁止分支的明文例外
-/
def check_ec49ceb88006_26 : Rule :=
  ⟨"除必要的基础设施和公共服务设施以外，在传统村落核心保护区禁止新建、扩建建筑物、构筑物及其他设施。", "在传统村落核心保护区禁止新建、扩建建筑物、构筑物及其他设施", "必要的基础设施和公共服务设施以", .ban⟩
theorem rule_ec49ceb88006_26 (e : Evidence) :
    (review check_ec49ceb88006_26 e = .setAside ↔ e.generalCase check_ec49ceb88006_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ec49ceb88006_26.exception = .yes) ∧
    (e.generalCase check_ec49ceb88006_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ec49ceb88006_26.exception = .no → review check_ec49ceb88006_26 e = active check_ec49ceb88006_26 e) :=
  ⟨exception_iff check_ec49ceb88006_26 e, ordinary check_ec49ceb88006_26 e⟩
example : tests check_ec49ceb88006_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二条（节选）　本条例适用于本省城市规划区范围内国有土地使用权（以下简称土地使用权）出让、划拨，以及与划拨有关的转让、出租、抵押活动。但地下的各类自然资源、埋藏物、隐藏物和市政公用设施除外。
适用范围的明文例外
-/
def check_0a05f7f7fd9a_2 : Rule :=
  ⟨"本条例适用于本省城市规划区范围内国有土地使用权（以下简称土地使用权）出让、划拨，以及与划拨有关的转让、出租、抵押活动。但地下的各类自然资源、埋藏物、隐藏物和市政公用设施除外。", "本条例适用于本省城市规划区范围内国有土地使用权（以下简称土地使用权）出让、划拨，以及与划拨有关的转让、出租、抵押活动", "地下的各类自然资源、埋藏物、隐藏物和市政公用设施", .scope⟩
theorem rule_0a05f7f7fd9a_2 (e : Evidence) :
    (review check_0a05f7f7fd9a_2 e = .setAside ↔ e.generalCase check_0a05f7f7fd9a_2.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_0a05f7f7fd9a_2.exception = .yes) ∧
    (e.generalCase check_0a05f7f7fd9a_2.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_0a05f7f7fd9a_2.exception = .no → review check_0a05f7f7fd9a_2 e = active check_0a05f7f7fd9a_2 e) :=
  ⟨exception_iff check_0a05f7f7fd9a_2 e, ordinary check_0a05f7f7fd9a_2 e⟩
example : tests check_0a05f7f7fd9a_2 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .withinScope, .withinScope, .withinScope] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第十四条（节选）　实施高等教育和中等职业技术学历教育的民办学校，可以按照办学宗旨、培养目标和市场需求，自行设置专业、开设课程，自主选用教材，并将所设置的专业、开设的课程、选用的教材报审批机关备案，但设置按照国家有关规定需要报批的专业除外。
选择分支的明文例外
-/
def check_f367c1328ca0_14 : Rule :=
  ⟨"实施高等教育和中等职业技术学历教育的民办学校，可以按照办学宗旨、培养目标和市场需求，自行设置专业、开设课程，自主选用教材，并将所设置的专业、开设的课程、选用的教材报审批机关备案，但设置按照国家有关规定需要报批的专业除外。", "实施高等教育和中等职业技术学历教育的民办学校，可以按照办学宗旨、培养目标和市场需求，自行设置专业、开设课程，自主选用教材，并将所设置的专业、开设的课程、选用的教材报审批机关备案", "设置按照国家有关规定需要报批的专业", .option⟩
theorem rule_f367c1328ca0_14 (e : Evidence) :
    (review check_f367c1328ca0_14 e = .setAside ↔ e.generalCase check_f367c1328ca0_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f367c1328ca0_14.exception = .yes) ∧
    (e.generalCase check_f367c1328ca0_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f367c1328ca0_14.exception = .no → review check_f367c1328ca0_14 e = active check_f367c1328ca0_14 e) :=
  ⟨exception_iff check_f367c1328ca0_14 e, ordinary check_f367c1328ca0_14 e⟩
example : tests check_f367c1328ca0_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十七条（节选）　以工业产权、非专利技术等无形资产作价投资的金额，不得超过企业注册资金的百分之二十，国家对采用高新技术成果有特别规定的除外。
禁止分支的明文例外
-/
def check_05dc7d1961b0_27 : Rule :=
  ⟨"以工业产权、非专利技术等无形资产作价投资的金额，不得超过企业注册资金的百分之二十，国家对采用高新技术成果有特别规定的除外。", "以工业产权、非专利技术等无形资产作价投资的金额，不得超过企业注册资金的百分之二十", "国家对采用高新技术成果有特别规定的", .ban⟩
theorem rule_05dc7d1961b0_27 (e : Evidence) :
    (review check_05dc7d1961b0_27 e = .setAside ↔ e.generalCase check_05dc7d1961b0_27.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_05dc7d1961b0_27.exception = .yes) ∧
    (e.generalCase check_05dc7d1961b0_27.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_05dc7d1961b0_27.exception = .no → review check_05dc7d1961b0_27 e = active check_05dc7d1961b0_27 e) :=
  ⟨exception_iff check_05dc7d1961b0_27 e, ordinary check_05dc7d1961b0_27 e⟩
example : tests check_05dc7d1961b0_27 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
