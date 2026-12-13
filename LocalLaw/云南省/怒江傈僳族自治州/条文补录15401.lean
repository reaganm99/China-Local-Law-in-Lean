import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十三条（节选）　倡导、规范下列医疗文明行为：（一）遵守正常的诊疗秩序和诊疗服务制度；（二）恪守医德，尊重患者，不过度诊疗；（三）尊重医务人员，配合开展诊疗活动；（四）医疗纠纷通过合法途径解决。
连续编号分项核对·列举事项的分项归属
-/
def check_52b1ad72c27d_13 : Rule :=
  ⟨"倡导、规范下列医疗文明行为：", .candidate, ["遵守正常的诊疗秩序和诊疗服务制度", "恪守医德，尊重患者，不过度诊疗", "尊重医务人员，配合开展诊疗活动", "医疗纠纷通过合法途径解决"]⟩
theorem rule_52b1ad72c27d_13 (e : Evidence) :
    confirmed check_52b1ad72c27d_13 e = true ↔ e.sameCase = true ∧ e.common check_52b1ad72c27d_13.head = .yes ∧
      (∃ s ∈ check_52b1ad72c27d_13.items, matched check_52b1ad72c27d_13 e s = true) ∧
      (requiresAll check_52b1ad72c27d_13.mode = true → ∀ s ∈ check_52b1ad72c27d_13.items, accounted check_52b1ad72c27d_13 e s = true) :=
  confirmed_iff check_52b1ad72c27d_13 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十八条（节选）　倡导、鼓励下列绿色环保、健康生活文明行为：（一）保护山水林田湖草沙，绿化美化家园，共建共享美丽怒江；（二）低碳生活，节约水、电、油、气等公共资源，减少使用塑料袋和一次性餐具、洗浴用品等；（三）绿色出行，优先选择步行、骑行或者乘坐公共交通工具；（四）注重卫生，控制吸烟，合理膳食，勤于锻炼，崇尚健康、乐观、积极向上的生活方式；（五）文明用餐，文明饮酒，珍惜粮食，践行“光盘行动”；（六）培养良好阅读习惯，提升个人文化修养，自觉抵制低俗不文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_52b1ad72c27d_18 : Rule :=
  ⟨"倡导、鼓励下列绿色环保、健康生活文明行为：", .candidate, ["保护山水林田湖草沙，绿化美化家园，共建共享美丽怒江", "低碳生活，节约水、电、油、气等公共资源，减少使用塑料袋和一次性餐具、洗浴用品等", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具", "注重卫生，控制吸烟，合理膳食，勤于锻炼，崇尚健康、乐观、积极向上的生活方式", "文明用餐，文明饮酒，珍惜粮食，践行“光盘行动”", "培养良好阅读习惯，提升个人文化修养，自觉抵制低俗不文明行为"]⟩
theorem rule_52b1ad72c27d_18 (e : Evidence) :
    confirmed check_52b1ad72c27d_18 e = true ↔ e.sameCase = true ∧ e.common check_52b1ad72c27d_18.head = .yes ∧
      (∃ s ∈ check_52b1ad72c27d_18.items, matched check_52b1ad72c27d_18 e s = true) ∧
      (requiresAll check_52b1ad72c27d_18.mode = true → ∀ s ∈ check_52b1ad72c27d_18.items, accounted check_52b1ad72c27d_18 e s = true) :=
  confirmed_iff check_52b1ad72c27d_18 e
set_option maxRecDepth 4096 in
example : tests check_52b1ad72c27d_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十条（节选）　申报或者推荐为县（市）级以上非物质文化遗产代表性项目的代表性传承人，应当符合下列条件：（一）品行端正，传承谱系清晰，熟练掌握其传承的非物质文化遗产代表性项目；（二）在特定领域内具有代表性，并在一定区域内有较大影响力；（三）积极开展传承、传播活动，培养后继人才。
连续编号分项核对·逐项要求的履行记录
-/
def check_008e04bcb31b_20 : Rule :=
  ⟨"申报或者推荐为县（市）级以上非物质文化遗产代表性项目的代表性传承人，应当符合下列条件：", .duty, ["品行端正，传承谱系清晰，熟练掌握其传承的非物质文化遗产代表性项目", "在特定领域内具有代表性，并在一定区域内有较大影响力", "积极开展传承、传播活动，培养后继人才"]⟩
theorem rule_008e04bcb31b_20 (e : Evidence) :
    confirmed check_008e04bcb31b_20 e = true ↔ e.sameCase = true ∧ e.common check_008e04bcb31b_20.head = .yes ∧
      (∃ s ∈ check_008e04bcb31b_20.items, matched check_008e04bcb31b_20 e s = true) ∧
      (requiresAll check_008e04bcb31b_20.mode = true → ∀ s ∈ check_008e04bcb31b_20.items, accounted check_008e04bcb31b_20 e s = true) :=
  confirmed_iff check_008e04bcb31b_20 e
set_option maxRecDepth 4096 in
example : tests check_008e04bcb31b_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
