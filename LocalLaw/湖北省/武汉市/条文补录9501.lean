import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十九条（节选）　在风景区开展大型群众性活动和水上体育、娱乐等活动，应当报经风景区管委会审核后依法办理相关手续，并且不得破坏风景区内的景物、水体、山体等景观和生态。
对应履行行为与禁止行为
-/
def check_423e666bec29_39 : Rule :=
  ⟨"在风景区开展大型群众性活动和水上体育、娱乐等活动，", "报经风景区管委会审核后依法办理相关手续", "破坏风景区内的景物、水体、山体等景观和生态"⟩
theorem rule_423e666bec29_39 (e : Evidence) :
    (review check_423e666bec29_39 e = .bothMet ↔
      e.scope check_423e666bec29_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_423e666bec29_39.required = .yes ∧ e.occurred check_423e666bec29_39.forbidden = .no) ∧
    (review check_423e666bec29_39 e = .bothFailed ↔
      e.scope check_423e666bec29_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_423e666bec29_39.required = .no ∧ e.occurred check_423e666bec29_39.forbidden = .yes) :=
  outcomes check_423e666bec29_39 e
example : tests check_423e666bec29_39 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十六条（节选）　居民用水户应当节约用水，采用节水型器具，不得将生活用水用于生产、经营。
对应履行行为与禁止行为
-/
def check_6282b8a740fe_26 : Rule :=
  ⟨"居民用水户", "节约用水，采用节水型器具", "将生活用水用于生产、经营"⟩
theorem rule_6282b8a740fe_26 (e : Evidence) :
    (review check_6282b8a740fe_26 e = .bothMet ↔
      e.scope check_6282b8a740fe_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6282b8a740fe_26.required = .yes ∧ e.occurred check_6282b8a740fe_26.forbidden = .no) ∧
    (review check_6282b8a740fe_26 e = .bothFailed ↔
      e.scope check_6282b8a740fe_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6282b8a740fe_26.required = .no ∧ e.occurred check_6282b8a740fe_26.forbidden = .yes) :=
  outcomes check_6282b8a740fe_26 e
example : tests check_6282b8a740fe_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十五条（节选）　城市管理主管部门、城市管理执法部门和其他相关职能部门及其工作人员应当严格履行职责，不得损害公民、法人或者其他组织的合法权益。
对应履行行为与禁止行为
-/
def check_9ac0f760eb03_55 : Rule :=
  ⟨"城市管理主管部门、城市管理执法部门和其他相关职能部门及其工作人员", "严格履行职责", "损害公民、法人或者其他组织的合法权益"⟩
theorem rule_9ac0f760eb03_55 (e : Evidence) :
    (review check_9ac0f760eb03_55 e = .bothMet ↔
      e.scope check_9ac0f760eb03_55.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9ac0f760eb03_55.required = .yes ∧ e.occurred check_9ac0f760eb03_55.forbidden = .no) ∧
    (review check_9ac0f760eb03_55 e = .bothFailed ↔
      e.scope check_9ac0f760eb03_55.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9ac0f760eb03_55.required = .no ∧ e.occurred check_9ac0f760eb03_55.forbidden = .yes) :=
  outcomes check_9ac0f760eb03_55 e
example : tests check_9ac0f760eb03_55 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十四条（节选）　新建、改建、扩建建筑工程项目的立项报告、设计任务书、规划设计方案和初步设计，应当包括建筑节能的专题论证，有关部门对不符合节能标准的项目，不得批准建设。
对应履行行为与禁止行为
-/
def check_72b048b017f6_14 : Rule :=
  ⟨"新建、改建、扩建建筑工程项目的立项报告、设计任务书、规划设计方案和初步设计，", "包括建筑节能的专题论证，有关部门对不符合节能标准的项目", "批准建设"⟩
theorem rule_72b048b017f6_14 (e : Evidence) :
    (review check_72b048b017f6_14 e = .bothMet ↔
      e.scope check_72b048b017f6_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_72b048b017f6_14.required = .yes ∧ e.occurred check_72b048b017f6_14.forbidden = .no) ∧
    (review check_72b048b017f6_14 e = .bothFailed ↔
      e.scope check_72b048b017f6_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_72b048b017f6_14.required = .no ∧ e.occurred check_72b048b017f6_14.forbidden = .yes) :=
  outcomes check_72b048b017f6_14 e
example : tests check_72b048b017f6_14 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十六条（节选）　有关单位和人员应当配合，如实说明相关情况，提供必要资料，不得以任何方式或者手段妨碍、阻挠。
对应履行行为与禁止行为
-/
def check_382b34c31b66_16 : Rule :=
  ⟨"有关单位和人员", "配合，如实说明相关情况，提供必要资料", "以任何方式或者手段妨碍、阻挠"⟩
theorem rule_382b34c31b66_16 (e : Evidence) :
    (review check_382b34c31b66_16 e = .bothMet ↔
      e.scope check_382b34c31b66_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_382b34c31b66_16.required = .yes ∧ e.occurred check_382b34c31b66_16.forbidden = .no) ∧
    (review check_382b34c31b66_16 e = .bothFailed ↔
      e.scope check_382b34c31b66_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_382b34c31b66_16.required = .no ∧ e.occurred check_382b34c31b66_16.forbidden = .yes) :=
  outcomes check_382b34c31b66_16 e
example : tests check_382b34c31b66_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十一条（节选）　因见义勇为致残不能适应原工作岗位的人员，所在单位应当根据实际情况适当调整其工作岗位，非因法定事由、非经法定程序，不得辞退、解除劳动合同或者聘用合同。
对应履行行为与禁止行为
-/
def check_1de8a7f27c28_21 : Rule :=
  ⟨"因见义勇为致残不能适应原工作岗位的人员，所在单位", "根据实际情况适当调整其工作岗位，非因法定事由、非经法定程序", "辞退、解除劳动合同或者聘用合同"⟩
theorem rule_1de8a7f27c28_21 (e : Evidence) :
    (review check_1de8a7f27c28_21 e = .bothMet ↔
      e.scope check_1de8a7f27c28_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_1de8a7f27c28_21.required = .yes ∧ e.occurred check_1de8a7f27c28_21.forbidden = .no) ∧
    (review check_1de8a7f27c28_21 e = .bothFailed ↔
      e.scope check_1de8a7f27c28_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_1de8a7f27c28_21.required = .no ∧ e.occurred check_1de8a7f27c28_21.forbidden = .yes) :=
  outcomes check_1de8a7f27c28_21 e
example : tests check_1de8a7f27c28_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
