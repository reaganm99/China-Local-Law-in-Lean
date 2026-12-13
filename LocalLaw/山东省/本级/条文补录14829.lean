import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第二十六条（节选）　学校应当对学生进行心理健康教育，按照规定的标准配备心理健康教育教师、辅导人员，设立心理健康辅导场所，向学生传授心理健康知识，开展心理辅导，不得泄露在心理辅导中知悉的学生个人信息。
对应履行行为与禁止行为
-/
def check_a63d5fe1ef8c_26 : Rule :=
  ⟨"学校", "对学生进行心理健康教育，按照规定的标准配备心理健康教育教师、辅导人员，设立心理健康辅导场所，向学生传授心理健康知识，开展心理辅导", "泄露在心理辅导中知悉的学生个人信息"⟩
theorem rule_a63d5fe1ef8c_26 (e : Evidence) :
    (review check_a63d5fe1ef8c_26 e = .bothMet ↔
      e.scope check_a63d5fe1ef8c_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a63d5fe1ef8c_26.required = .yes ∧ e.occurred check_a63d5fe1ef8c_26.forbidden = .no) ∧
    (review check_a63d5fe1ef8c_26 e = .bothFailed ↔
      e.scope check_a63d5fe1ef8c_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a63d5fe1ef8c_26.required = .no ∧ e.occurred check_a63d5fe1ef8c_26.forbidden = .yes) :=
  outcomes check_a63d5fe1ef8c_26 e
example : tests check_a63d5fe1ef8c_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十五条（节选）　因见义勇为致残不能适应原工作岗位的人员，所在单位应当根据实际情况适当调整其工作岗位，非因法定事由、非经法定程序，不得辞退、解除劳动合同或者聘用合同。
对应履行行为与禁止行为
-/
def check_0e08a8f891a9_25 : Rule :=
  ⟨"因见义勇为致残不能适应原工作岗位的人员，所在单位", "根据实际情况适当调整其工作岗位，非因法定事由、非经法定程序", "辞退、解除劳动合同或者聘用合同"⟩
theorem rule_0e08a8f891a9_25 (e : Evidence) :
    (review check_0e08a8f891a9_25 e = .bothMet ↔
      e.scope check_0e08a8f891a9_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0e08a8f891a9_25.required = .yes ∧ e.occurred check_0e08a8f891a9_25.forbidden = .no) ∧
    (review check_0e08a8f891a9_25 e = .bothFailed ↔
      e.scope check_0e08a8f891a9_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0e08a8f891a9_25.required = .no ∧ e.occurred check_0e08a8f891a9_25.forbidden = .yes) :=
  outcomes check_0e08a8f891a9_25 e
example : tests check_0e08a8f891a9_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十七条（节选）　在文化生态保护区内从事生产建设，开展特色文化旅游和其他特色文化项目等开发经营活动，应当遵循非物质文化遗产保护和传承规律，符合文化生态保护区总体规划，不得破坏非物质文化遗产代表性项目所涉及的实物、场所。
对应履行行为与禁止行为
-/
def check_362e5db5185c_37 : Rule :=
  ⟨"在文化生态保护区内从事生产建设，开展特色文化旅游和其他特色文化项目等开发经营活动，", "遵循非物质文化遗产保护和传承规律，符合文化生态保护区总体规划", "破坏非物质文化遗产代表性项目所涉及的实物、场所"⟩
theorem rule_362e5db5185c_37 (e : Evidence) :
    (review check_362e5db5185c_37 e = .bothMet ↔
      e.scope check_362e5db5185c_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_362e5db5185c_37.required = .yes ∧ e.occurred check_362e5db5185c_37.forbidden = .no) ∧
    (review check_362e5db5185c_37 e = .bothFailed ↔
      e.scope check_362e5db5185c_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_362e5db5185c_37.required = .no ∧ e.occurred check_362e5db5185c_37.forbidden = .yes) :=
  outcomes check_362e5db5185c_37 e
example : tests check_362e5db5185c_37 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
