import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十一条（节选）　（六）机关、团体、企业、事业单位的绿化由各该单位负责。
指定主体实际经办的核对
-/
def check_86d9aa2f4eb2_11 : Rule :=
  ⟨"（六）机关、团体、企业、事业单位的绿化由", "各该单位", "负责", .routine⟩
theorem rule_86d9aa2f4eb2_11 (e : Evidence) :
    completed check_86d9aa2f4eb2_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_86d9aa2f4eb2_11.scope = .yes ∧
    e.identity check_86d9aa2f4eb2_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86d9aa2f4eb2_11.office check_86d9aa2f4eb2_11.task = .yes ∧
    e.recorded check_86d9aa2f4eb2_11.office check_86d9aa2f4eb2_11.task = .yes ∧ routeCheck check_86d9aa2f4eb2_11.route e = .yes :=
  completed_iff check_86d9aa2f4eb2_11 e
example : tests check_86d9aa2f4eb2_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十七条（节选）　保护类野生植物、古树名木和乔木大树由县（市）人民政府公布并建档挂牌，落实管理养护责任。
指定主体实际经办的核对
-/
def check_86d9aa2f4eb2_17 : Rule :=
  ⟨"保护类野生植物、古树名木和乔木大树由", "县（市）人民政府", "公布并建档挂牌，落实管理养护责任", .routine⟩
theorem rule_86d9aa2f4eb2_17 (e : Evidence) :
    completed check_86d9aa2f4eb2_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_86d9aa2f4eb2_17.scope = .yes ∧
    e.identity check_86d9aa2f4eb2_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86d9aa2f4eb2_17.office check_86d9aa2f4eb2_17.task = .yes ∧
    e.recorded check_86d9aa2f4eb2_17.office check_86d9aa2f4eb2_17.task = .yes ∧ routeCheck check_86d9aa2f4eb2_17.route e = .yes :=
  completed_iff check_86d9aa2f4eb2_17 e
example : tests check_86d9aa2f4eb2_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十三条（节选）　网格服务管理人员的配备办法、网格员管理办法，由自治州、县（市）网格化工作机构制定。
指定主体实际经办的核对
-/
def check_689f1197be44_13 : Rule :=
  ⟨"网格服务管理人员的配备办法、网格员管理办法，由", "自治州、县（市）网格化工作机构", "制定", .routine⟩
theorem rule_689f1197be44_13 (e : Evidence) :
    completed check_689f1197be44_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_689f1197be44_13.scope = .yes ∧
    e.identity check_689f1197be44_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_689f1197be44_13.office check_689f1197be44_13.task = .yes ∧
    e.recorded check_689f1197be44_13.office check_689f1197be44_13.task = .yes ∧ routeCheck check_689f1197be44_13.route e = .yes :=
  completed_iff check_689f1197be44_13 e
example : tests check_689f1197be44_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十五条（节选）　记录的标准和程序由州精神文明建设工作机构会同有关部门制定。
指定主体共同办理的核对
-/
def check_26adc26992a1_15 : Rule :=
  ⟨"记录的标准和程序由", "州精神文明建设工作机构", "会同有关部门制定", .coordination⟩
theorem rule_26adc26992a1_15 (e : Evidence) :
    completed check_26adc26992a1_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_26adc26992a1_15.scope = .yes ∧
    e.identity check_26adc26992a1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_26adc26992a1_15.office check_26adc26992a1_15.task = .yes ∧
    e.recorded check_26adc26992a1_15.office check_26adc26992a1_15.task = .yes ∧ routeCheck check_26adc26992a1_15.route e = .yes :=
  completed_iff check_26adc26992a1_15 e
example : tests check_26adc26992a1_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第五条（节选）　乡（镇）人民政府根据法律、法规的规定和上级人民政府的要求，负责组织实施辖区范围内的法治乡村建设工作。
指定主体实际经办的核对
-/
def check_cbceb2a9c5d9_5 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "根据法律、法规的规定和上级人民政府的要求，负责组织实施辖区范围内的法治乡村建设工作", .routine⟩
theorem rule_cbceb2a9c5d9_5 (e : Evidence) :
    completed check_cbceb2a9c5d9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_cbceb2a9c5d9_5.scope = .yes ∧
    e.identity check_cbceb2a9c5d9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cbceb2a9c5d9_5.office check_cbceb2a9c5d9_5.task = .yes ∧
    e.recorded check_cbceb2a9c5d9_5.office check_cbceb2a9c5d9_5.task = .yes ∧ routeCheck check_cbceb2a9c5d9_5.route e = .yes :=
  completed_iff check_cbceb2a9c5d9_5 e
example : tests check_cbceb2a9c5d9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十三条（节选）　自治州、县（市）司法行政部门负责对村法律顾问的选配、指导和监督管理。
指定主体实际经办的核对
-/
def check_cbceb2a9c5d9_23 : Rule :=
  ⟨"自治州、县（市）司法行政部门", "自治州、县（市）司法行政部门", "负责对村法律顾问的选配、指导和监督管理", .routine⟩
theorem rule_cbceb2a9c5d9_23 (e : Evidence) :
    completed check_cbceb2a9c5d9_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_cbceb2a9c5d9_23.scope = .yes ∧
    e.identity check_cbceb2a9c5d9_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cbceb2a9c5d9_23.office check_cbceb2a9c5d9_23.task = .yes ∧
    e.recorded check_cbceb2a9c5d9_23.office check_cbceb2a9c5d9_23.task = .yes ∧ routeCheck check_cbceb2a9c5d9_23.route e = .yes :=
  completed_iff check_cbceb2a9c5d9_23 e
example : tests check_cbceb2a9c5d9_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三十一条（节选）　自治州、县（市）人民政府司法行政部门负责基层行政执法人员的公共法律知识培训，行业主管部门负责基层行政执法人员的业务知识和行政执法技能培训，乡镇人民政府负责村民委员会成员以及其他村务工作者的法治培训。
指定主体实际经办的核对
-/
def check_cbceb2a9c5d9_31 : Rule :=
  ⟨"自治州、县（市）人民政府司法行政部门", "自治州、县（市）人民政府司法行政部门", "负责基层行政执法人员的公共法律知识培训，行业主管部门负责基层行政执法人员的业务知识和行政执法技能培训，乡镇人民政府负责村民委员会成员以及其他村务工作者的法治培训", .routine⟩
theorem rule_cbceb2a9c5d9_31 (e : Evidence) :
    completed check_cbceb2a9c5d9_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_cbceb2a9c5d9_31.scope = .yes ∧
    e.identity check_cbceb2a9c5d9_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cbceb2a9c5d9_31.office check_cbceb2a9c5d9_31.task = .yes ∧
    e.recorded check_cbceb2a9c5d9_31.office check_cbceb2a9c5d9_31.task = .yes ∧ routeCheck check_cbceb2a9c5d9_31.route e = .yes :=
  completed_iff check_cbceb2a9c5d9_31 e
example : tests check_cbceb2a9c5d9_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十二条（节选）　划定的保护区，由芒市人民政府设置保护界桩和标志，予以公告。
指定主体实际经办的核对
-/
def check_75ff19f9805e_12 : Rule :=
  ⟨"划定的保护区，由", "芒市人民政府", "设置保护界桩和标志，予以公告", .routine⟩
theorem rule_75ff19f9805e_12 (e : Evidence) :
    completed check_75ff19f9805e_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_75ff19f9805e_12.scope = .yes ∧
    e.identity check_75ff19f9805e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75ff19f9805e_12.office check_75ff19f9805e_12.task = .yes ∧
    e.recorded check_75ff19f9805e_12.office check_75ff19f9805e_12.task = .yes ∧ routeCheck check_75ff19f9805e_12.route e = .yes :=
  completed_iff check_75ff19f9805e_12 e
example : tests check_75ff19f9805e_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十六条（节选）　民族传统文化生态保护区实行属地管理原则，由所在地县（市）人民政府进行管理和保护。
指定主体实际经办的核对
-/
def check_1e943acc02a0_16 : Rule :=
  ⟨"民族传统文化生态保护区实行属地管理原则，由", "所在地县（市）人民政府", "进行管理和保护", .routine⟩
theorem rule_1e943acc02a0_16 (e : Evidence) :
    completed check_1e943acc02a0_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_1e943acc02a0_16.scope = .yes ∧
    e.identity check_1e943acc02a0_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1e943acc02a0_16.office check_1e943acc02a0_16.task = .yes ∧
    e.recorded check_1e943acc02a0_16.office check_1e943acc02a0_16.task = .yes ∧ routeCheck check_1e943acc02a0_16.route e = .yes :=
  completed_iff check_1e943acc02a0_16 e
example : tests check_1e943acc02a0_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十八条（节选）　自治州、县（市）文化和旅游行政主管部门根据非物质文化遗产保护工作的实际需要，经机构编制管理机关批准，设立非物质文化遗产保护工作机构，配备专门人才，开展非物质文化遗产的保护工作。
指定主体实际经办的核对
-/
def check_1e943acc02a0_28 : Rule :=
  ⟨"自治州、县（市）文化和旅游行政主管部门", "自治州、县（市）文化和旅游行政主管部门", "根据非物质文化遗产保护工作的实际需要，经机构编制管理机关批准，设立非物质文化遗产保护工作机构，配备专门人才，开展非物质文化遗产的保护工作", .routine⟩
theorem rule_1e943acc02a0_28 (e : Evidence) :
    completed check_1e943acc02a0_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_1e943acc02a0_28.scope = .yes ∧
    e.identity check_1e943acc02a0_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1e943acc02a0_28.office check_1e943acc02a0_28.task = .yes ∧
    e.recorded check_1e943acc02a0_28.office check_1e943acc02a0_28.task = .yes ∧ routeCheck check_1e943acc02a0_28.route e = .yes :=
  completed_iff check_1e943acc02a0_28 e
example : tests check_1e943acc02a0_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
