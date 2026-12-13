import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第三十八条（节选）　政府投资建设的公共停车场、泊位的经营性收入纳入财政管理和审计监督。
指定主体实际经办的核对
-/
def check_566527715ce2_38 : Rule :=
  ⟨"政府投资建设的公共停车场、泊位的经营性收入纳入财政", "政府投资建设的公共停车场、泊位的经营性收入纳入财政", "管理和审计监督", .routine⟩
theorem rule_566527715ce2_38 (e : Evidence) :
    completed check_566527715ce2_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_566527715ce2_38.scope = .yes ∧
    e.identity check_566527715ce2_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_566527715ce2_38.office check_566527715ce2_38.task = .yes ∧
    e.recorded check_566527715ce2_38.office check_566527715ce2_38.task = .yes ∧ routeCheck check_566527715ce2_38.route e = .yes :=
  completed_iff check_566527715ce2_38 e
example : tests check_566527715ce2_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第五条（节选）　市人民政府城市管理部门牵头实施本行政区域内城乡容貌和环境卫生治理工作。
指定主体实际经办的核对
-/
def check_0ed34c737008_5 : Rule :=
  ⟨"市人民政府城市管理部门", "市人民政府城市管理部门", "牵头实施本行政区域内城乡容貌和环境卫生治理工作", .routine⟩
theorem rule_0ed34c737008_5 (e : Evidence) :
    completed check_0ed34c737008_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ed34c737008_5.scope = .yes ∧
    e.identity check_0ed34c737008_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ed34c737008_5.office check_0ed34c737008_5.task = .yes ∧
    e.recorded check_0ed34c737008_5.office check_0ed34c737008_5.task = .yes ∧ routeCheck check_0ed34c737008_5.route e = .yes :=
  completed_iff check_0ed34c737008_5 e
example : tests check_0ed34c737008_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第十三条（节选）　（八）重大工程建设单位对施工设施设备及其他临时设施等采取加固和防灾措施，必要时停止高空、户外作业和地下工程施工。
指定主体实际经办的核对
-/
def check_bc29fc91a236_13 : Rule :=
  ⟨"（八）重大工程建设单位", "（八）重大工程建设单位", "对施工设施设备及其他临时设施等采取加固和防灾措施，必要时停止高空、户外作业和地下工程施工", .routine⟩
theorem rule_bc29fc91a236_13 (e : Evidence) :
    completed check_bc29fc91a236_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc29fc91a236_13.scope = .yes ∧
    e.identity check_bc29fc91a236_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc29fc91a236_13.office check_bc29fc91a236_13.task = .yes ∧
    e.recorded check_bc29fc91a236_13.office check_bc29fc91a236_13.task = .yes ∧ routeCheck check_bc29fc91a236_13.route e = .yes :=
  completed_iff check_bc29fc91a236_13 e
example : tests check_bc29fc91a236_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二十二条（节选）　市、县级人民政府财政、审计等部门依法对海绵城市建设项目及运行维护的财政资金管理使用情况进行监督。
指定主体实际经办的核对
-/
def check_437c84a13893_22 : Rule :=
  ⟨"市、县级人民政府财政、审计等部门", "市、县级人民政府财政、审计等部门", "依法对海绵城市建设项目及运行维护的财政资金管理使用情况进行监督", .routine⟩
theorem rule_437c84a13893_22 (e : Evidence) :
    completed check_437c84a13893_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_437c84a13893_22.scope = .yes ∧
    e.identity check_437c84a13893_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_437c84a13893_22.office check_437c84a13893_22.task = .yes ∧
    e.recorded check_437c84a13893_22.office check_437c84a13893_22.task = .yes ∧ routeCheck check_437c84a13893_22.route e = .yes :=
  completed_iff check_437c84a13893_22 e
example : tests check_437c84a13893_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第八条（节选）　各级河长、湖长分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管等工作。
指定主体实际经办的核对
-/
def check_53c37b4b4f46_8 : Rule :=
  ⟨"各级河长、湖长分级分段组织", "各级河长、湖长分级分段组织", "领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管等工作", .routine⟩
theorem rule_53c37b4b4f46_8 (e : Evidence) :
    completed check_53c37b4b4f46_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_53c37b4b4f46_8.scope = .yes ∧
    e.identity check_53c37b4b4f46_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_53c37b4b4f46_8.office check_53c37b4b4f46_8.task = .yes ∧
    e.recorded check_53c37b4b4f46_8.office check_53c37b4b4f46_8.task = .yes ∧ routeCheck check_53c37b4b4f46_8.route e = .yes :=
  completed_iff check_53c37b4b4f46_8 e
example : tests check_53c37b4b4f46_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
