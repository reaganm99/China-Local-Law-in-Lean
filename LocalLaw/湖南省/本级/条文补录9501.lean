import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第三十三条（节选）　县级以上人民政府价格主管部门进行监督检查，应当有两名以上工作人员参加，佩戴执法标志，出示有效执法证件，文明执法，并不得泄露当事人的商业秘密。
对应履行行为与禁止行为
-/
def check_44b241a4025d_33 : Rule :=
  ⟨"县级以上人民政府价格主管部门进行监督检查，", "有两名以上工作人员参加，佩戴执法标志，出示有效执法证件，文明执法", "泄露当事人的商业秘密"⟩
theorem rule_44b241a4025d_33 (e : Evidence) :
    (review check_44b241a4025d_33 e = .bothMet ↔
      e.scope check_44b241a4025d_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_44b241a4025d_33.required = .yes ∧ e.occurred check_44b241a4025d_33.forbidden = .no) ∧
    (review check_44b241a4025d_33 e = .bothFailed ↔
      e.scope check_44b241a4025d_33.context = .yes ∧ e.linked = .yes ∧
      e.performed check_44b241a4025d_33.required = .no ∧ e.occurred check_44b241a4025d_33.forbidden = .yes) :=
  outcomes check_44b241a4025d_33 e
example : tests check_44b241a4025d_33 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十七条（节选）　建设单位或者个人应当按照建设用地规划条件和规划许可的内容进行建设，不得擅自变更。
对应履行行为与禁止行为
-/
def check_b1c5fb2e22f5_27 : Rule :=
  ⟨"建设单位或者个人", "按照建设用地规划条件和规划许可的内容进行建设", "擅自变更"⟩
theorem rule_b1c5fb2e22f5_27 (e : Evidence) :
    (review check_b1c5fb2e22f5_27 e = .bothMet ↔
      e.scope check_b1c5fb2e22f5_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b1c5fb2e22f5_27.required = .yes ∧ e.occurred check_b1c5fb2e22f5_27.forbidden = .no) ∧
    (review check_b1c5fb2e22f5_27 e = .bothFailed ↔
      e.scope check_b1c5fb2e22f5_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b1c5fb2e22f5_27.required = .no ∧ e.occurred check_b1c5fb2e22f5_27.forbidden = .yes) :=
  outcomes check_b1c5fb2e22f5_27 e
example : tests check_b1c5fb2e22f5_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十四条（节选）　用人单位应当根据残疾职工自身特点安排适当的工种和岗位，提供适应其身体状况的劳动条件和劳动保护，不得以职工身体残疾为由解除、终止劳动合同。
对应履行行为与禁止行为
-/
def check_8ff6bb81b949_24 : Rule :=
  ⟨"用人单位", "根据残疾职工自身特点安排适当的工种和岗位，提供适应其身体状况的劳动条件和劳动保护", "以职工身体残疾为由解除、终止劳动合同"⟩
theorem rule_8ff6bb81b949_24 (e : Evidence) :
    (review check_8ff6bb81b949_24 e = .bothMet ↔
      e.scope check_8ff6bb81b949_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8ff6bb81b949_24.required = .yes ∧ e.occurred check_8ff6bb81b949_24.forbidden = .no) ∧
    (review check_8ff6bb81b949_24 e = .bothFailed ↔
      e.scope check_8ff6bb81b949_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8ff6bb81b949_24.required = .no ∧ e.occurred check_8ff6bb81b949_24.forbidden = .yes) :=
  outcomes check_8ff6bb81b949_24 e
example : tests check_8ff6bb81b949_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十三条（节选）　消耗木材为主的煤炭、造纸、木材加工等企业，应当依法提取一定数额的资金营造用材林，资金由该企业建立专门账户储存，专款专用，不得挪作他用。
对应履行行为与禁止行为
-/
def check_fd04f3864540_13 : Rule :=
  ⟨"消耗木材为主的煤炭、造纸、木材加工等企业，", "依法提取一定数额的资金营造用材林，资金由该企业建立专门账户储存，专款专用", "挪作他用"⟩
theorem rule_fd04f3864540_13 (e : Evidence) :
    (review check_fd04f3864540_13 e = .bothMet ↔
      e.scope check_fd04f3864540_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fd04f3864540_13.required = .yes ∧ e.occurred check_fd04f3864540_13.forbidden = .no) ∧
    (review check_fd04f3864540_13 e = .bothFailed ↔
      e.scope check_fd04f3864540_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fd04f3864540_13.required = .no ∧ e.occurred check_fd04f3864540_13.forbidden = .yes) :=
  outcomes check_fd04f3864540_13 e
example : tests check_fd04f3864540_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第三十条（节选）　用户应当按照用电计量装置的计量值及时足额缴纳电费，并不得危害供用电安全和扰乱供用电秩序。
对应履行行为与禁止行为
-/
def check_bde946273f03_30 : Rule :=
  ⟨"用户", "按照用电计量装置的计量值及时足额缴纳电费", "危害供用电安全和扰乱供用电秩序"⟩
theorem rule_bde946273f03_30 (e : Evidence) :
    (review check_bde946273f03_30 e = .bothMet ↔
      e.scope check_bde946273f03_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_bde946273f03_30.required = .yes ∧ e.occurred check_bde946273f03_30.forbidden = .no) ∧
    (review check_bde946273f03_30 e = .bothFailed ↔
      e.scope check_bde946273f03_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_bde946273f03_30.required = .no ∧ e.occurred check_bde946273f03_30.forbidden = .yes) :=
  outcomes check_bde946273f03_30 e
example : tests check_bde946273f03_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十六条（节选）　财政监督人员应当秉公执法，廉洁自律，不得泄露知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息。
对应履行行为与禁止行为
-/
def check_08176057a61a_16 : Rule :=
  ⟨"财政监督人员", "秉公执法，廉洁自律", "泄露知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息"⟩
theorem rule_08176057a61a_16 (e : Evidence) :
    (review check_08176057a61a_16 e = .bothMet ↔
      e.scope check_08176057a61a_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_08176057a61a_16.required = .yes ∧ e.occurred check_08176057a61a_16.forbidden = .no) ∧
    (review check_08176057a61a_16 e = .bothFailed ↔
      e.scope check_08176057a61a_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_08176057a61a_16.required = .no ∧ e.occurred check_08176057a61a_16.forbidden = .yes) :=
  outcomes check_08176057a61a_16 e
example : tests check_08176057a61a_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
