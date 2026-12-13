import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第五十条（节选）　常务委员会设立基层立法联系点和立法咨询专家库，深入听取基层群众和有关方面对立法、备案审查工作的意见。
指定主体实际经办的核对
-/
def check_10332f7df3b4_50 : Rule :=
  ⟨"常务委员会", "常务委员会", "设立基层立法联系点和立法咨询专家库，深入听取基层群众和有关方面对立法、备案审查工作的意见", .routine⟩
theorem rule_10332f7df3b4_50 (e : Evidence) :
    completed check_10332f7df3b4_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_10332f7df3b4_50.scope = .yes ∧
    e.identity check_10332f7df3b4_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_10332f7df3b4_50.office check_10332f7df3b4_50.task = .yes ∧
    e.recorded check_10332f7df3b4_50.office check_10332f7df3b4_50.task = .yes ∧ routeCheck check_10332f7df3b4_50.route e = .yes :=
  completed_iff check_10332f7df3b4_50 e
example : tests check_10332f7df3b4_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十一条（节选）　梅里斯达斡尔族区国家机关根据国家和上一级政府有关规定，结合本区实际情况，编制预、决算和调剂各项收支，超收和节余资金自主安排使用。
指定主体实际经办的核对
-/
def check_9ebc8a4e6165_21 : Rule :=
  ⟨"梅里斯达斡尔族区国家机关", "梅里斯达斡尔族区国家机关", "根据国家和上一级政府有关规定，结合本区实际情况，编制预、决算和调剂各项收支，超收和节余资金自主安排使用", .routine⟩
theorem rule_9ebc8a4e6165_21 (e : Evidence) :
    completed check_9ebc8a4e6165_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ebc8a4e6165_21.scope = .yes ∧
    e.identity check_9ebc8a4e6165_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ebc8a4e6165_21.office check_9ebc8a4e6165_21.task = .yes ∧
    e.recorded check_9ebc8a4e6165_21.office check_9ebc8a4e6165_21.task = .yes ∧ routeCheck check_9ebc8a4e6165_21.route e = .yes :=
  completed_iff check_9ebc8a4e6165_21 e
example : tests check_9ebc8a4e6165_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十六条（节选）　金融部门对梅里斯达斡尔族区的各种贷款应优先安排，并给予优惠。
指定主体实际经办的核对
-/
def check_9ebc8a4e6165_26 : Rule :=
  ⟨"金融部门", "金融部门", "对梅里斯达斡尔族区的各种贷款应优先安排，并给予优惠", .routine⟩
theorem rule_9ebc8a4e6165_26 (e : Evidence) :
    completed check_9ebc8a4e6165_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ebc8a4e6165_26.scope = .yes ∧
    e.identity check_9ebc8a4e6165_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ebc8a4e6165_26.office check_9ebc8a4e6165_26.task = .yes ∧
    e.recorded check_9ebc8a4e6165_26.office check_9ebc8a4e6165_26.task = .yes ∧ routeCheck check_9ebc8a4e6165_26.route e = .yes :=
  completed_iff check_9ebc8a4e6165_26 e
example : tests check_9ebc8a4e6165_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十八条（节选）　市人民政府在教育经费、教育设施建设方面应给予梅里斯达斡尔族区适当照顾。
指定主体实际经办的核对
-/
def check_9ebc8a4e6165_28 : Rule :=
  ⟨"市人民政府", "市人民政府", "在教育经费、教育设施建设方面应给予梅里斯达斡尔族区适当照顾", .routine⟩
theorem rule_9ebc8a4e6165_28 (e : Evidence) :
    completed check_9ebc8a4e6165_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ebc8a4e6165_28.scope = .yes ∧
    e.identity check_9ebc8a4e6165_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ebc8a4e6165_28.office check_9ebc8a4e6165_28.task = .yes ∧
    e.recorded check_9ebc8a4e6165_28.office check_9ebc8a4e6165_28.task = .yes ∧ routeCheck check_9ebc8a4e6165_28.route e = .yes :=
  completed_iff check_9ebc8a4e6165_28 e
example : tests check_9ebc8a4e6165_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第三十条（节选）　市人民政府对梅里斯达斡尔族区文化事业管理机构的编制和基础设施建设应给予照顾，并支持办好民族语言广播电视节目。
指定主体实际经办的核对
-/
def check_9ebc8a4e6165_30 : Rule :=
  ⟨"市人民政府", "市人民政府", "对梅里斯达斡尔族区文化事业管理机构的编制和基础设施建设应给予照顾，并支持办好民族语言广播电视节目", .routine⟩
theorem rule_9ebc8a4e6165_30 (e : Evidence) :
    completed check_9ebc8a4e6165_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ebc8a4e6165_30.scope = .yes ∧
    e.identity check_9ebc8a4e6165_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ebc8a4e6165_30.office check_9ebc8a4e6165_30.task = .yes ∧
    e.recorded check_9ebc8a4e6165_30.office check_9ebc8a4e6165_30.task = .yes ∧ routeCheck check_9ebc8a4e6165_30.route e = .yes :=
  completed_iff check_9ebc8a4e6165_30 e
example : tests check_9ebc8a4e6165_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三条（节选）　残疾人保障工作遵循政府主导、部门负责、社会参与、市场推动的原则，增强残疾人自身的生存发展和社会融入能力。
指定主体实际经办的核对
-/
def check_c2108b97db0c_3 : Rule :=
  ⟨"残疾人保障工作遵循政府主导、部门", "残疾人保障工作遵循政府主导、部门", "负责、社会参与、市场推动的原则，增强残疾人自身的生存发展和社会融入能力", .routine⟩
theorem rule_c2108b97db0c_3 (e : Evidence) :
    completed check_c2108b97db0c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2108b97db0c_3.scope = .yes ∧
    e.identity check_c2108b97db0c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2108b97db0c_3.office check_c2108b97db0c_3.task = .yes ∧
    e.recorded check_c2108b97db0c_3.office check_c2108b97db0c_3.task = .yes ∧ routeCheck check_c2108b97db0c_3.route e = .yes :=
  completed_iff check_c2108b97db0c_3 e
example : tests check_c2108b97db0c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
