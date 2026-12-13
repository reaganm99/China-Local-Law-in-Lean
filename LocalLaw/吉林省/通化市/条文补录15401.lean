import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十五条（节选）　本条例所称业主还包括：（一）尚未登记取得所有权，但是基于买卖、赠与等旨在转移所有权的行为已合法占有建筑物专有部分的单位或者个人；（二）因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得建筑物专有部分所有权的单位或者个人；（三）因继承取得建筑物专有部分所有权的个人；（四）因合法建造取得建筑物专有部分所有权的单位或者个人；（五）其他符合法律法规规定的单位或者个人。
连续编号分项核对·列举事项的分项归属
-/
def check_60b93c32470a_15 : Rule :=
  ⟨"本条例所称业主还包括：", .candidate, ["尚未登记取得所有权，但是基于买卖、赠与等旨在转移所有权的行为已合法占有建筑物专有部分的单位或者个人", "因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得建筑物专有部分所有权的单位或者个人", "因继承取得建筑物专有部分所有权的个人", "因合法建造取得建筑物专有部分所有权的单位或者个人", "其他符合法律法规规定的单位或者个人"]⟩
theorem rule_60b93c32470a_15 (e : Evidence) :
    confirmed check_60b93c32470a_15 e = true ↔ e.sameCase = true ∧ e.common check_60b93c32470a_15.head = .yes ∧
      (∃ s ∈ check_60b93c32470a_15.items, matched check_60b93c32470a_15 e s = true) ∧
      (requiresAll check_60b93c32470a_15.mode = true → ∀ s ∈ check_60b93c32470a_15.items, accounted check_60b93c32470a_15 e s = true) :=
  confirmed_iff check_60b93c32470a_15 e
set_option maxRecDepth 4096 in
example : tests check_60b93c32470a_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十八条（节选）　县级以上人民政府城乡规划主管部门有权采取以下监督检查措施:(一)要求有关单位或者个人提供与监督事项有关的文件、资料，并进行复制；(二)要求有关单位或者个人就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测；(三)责令有关单位或者个人停止违反有关城乡规划法律、法规的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_b6e1b55a61ba_38 : Rule :=
  ⟨"县级以上人民政府城乡规划主管部门有权采取以下监督检查措施:", .candidate, ["要求有关单位或者个人提供与监督事项有关的文件、资料，并进行复制", "要求有关单位或者个人就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测", "责令有关单位或者个人停止违反有关城乡规划法律、法规的行为"]⟩
theorem rule_b6e1b55a61ba_38 (e : Evidence) :
    confirmed check_b6e1b55a61ba_38 e = true ↔ e.sameCase = true ∧ e.common check_b6e1b55a61ba_38.head = .yes ∧
      (∃ s ∈ check_b6e1b55a61ba_38.items, matched check_b6e1b55a61ba_38 e s = true) ∧
      (requiresAll check_b6e1b55a61ba_38.mode = true → ∀ s ∈ check_b6e1b55a61ba_38.items, accounted check_b6e1b55a61ba_38 e s = true) :=
  confirmed_iff check_b6e1b55a61ba_38 e
set_option maxRecDepth 4096 in
example : tests check_b6e1b55a61ba_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
