import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十五条（节选）　市、县（区）林业行政主管部门对已经界定的公益林实行登记，建立专门档案，并在公益林林区主要通道或周边明显位置设立公告牌和标志。
指定主体实际经办的核对
-/
def check_849f0217b32c_15 : Rule :=
  ⟨"市、县（区）林业行政主管部门", "市、县（区）林业行政主管部门", "对已经界定的公益林实行登记，建立专门档案，并在公益林林区主要通道或周边明显位置设立公告牌和标志", .routine⟩
theorem rule_849f0217b32c_15 (e : Evidence) :
    completed check_849f0217b32c_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_849f0217b32c_15.scope = .yes ∧
    e.identity check_849f0217b32c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_849f0217b32c_15.office check_849f0217b32c_15.task = .yes ∧
    e.recorded check_849f0217b32c_15.office check_849f0217b32c_15.task = .yes ∧ routeCheck check_849f0217b32c_15.route e = .yes :=
  completed_iff check_849f0217b32c_15 e
example : tests check_849f0217b32c_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第五十二条（节选）　城市建成区以外实行城市化管理的区域及其适用的容貌和环境卫生标准，由市、县（区）人民政府按管理权限确定。
指定主体实际经办的核对
-/
def check_51533e75f860_52 : Rule :=
  ⟨"城市建成区以外实行城市化管理的区域及其适用的容貌和环境卫生标准，由", "市、县（区）人民政府", "按管理权限确定", .routine⟩
theorem rule_51533e75f860_52 (e : Evidence) :
    completed check_51533e75f860_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_51533e75f860_52.scope = .yes ∧
    e.identity check_51533e75f860_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_51533e75f860_52.office check_51533e75f860_52.task = .yes ∧
    e.recorded check_51533e75f860_52.office check_51533e75f860_52.task = .yes ∧ routeCheck check_51533e75f860_52.route e = .yes :=
  completed_iff check_51533e75f860_52 e
example : tests check_51533e75f860_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第四条（节选）　对见义勇为人员颁发奖金的具体标准，由市、县（市、区）人民政府确定。
指定主体实际经办的核对
-/
def check_d3a0b07802f0_4 : Rule :=
  ⟨"对见义勇为人员颁发奖金的具体标准，由", "市、县（市、区）人民政府", "确定", .routine⟩
theorem rule_d3a0b07802f0_4 (e : Evidence) :
    completed check_d3a0b07802f0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d3a0b07802f0_4.scope = .yes ∧
    e.identity check_d3a0b07802f0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d3a0b07802f0_4.office check_d3a0b07802f0_4.task = .yes ∧
    e.recorded check_d3a0b07802f0_4.office check_d3a0b07802f0_4.task = .yes ∧ routeCheck check_d3a0b07802f0_4.route e = .yes :=
  completed_iff check_d3a0b07802f0_4 e
example : tests check_d3a0b07802f0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第五条（节选）　市、县（区）生态环境主管部门对本行政区域内行驶或者使用的机动车和非道路移动机械排气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_3e0acf13b01c_5 : Rule :=
  ⟨"市、县（区）生态环境主管部门", "市、县（区）生态环境主管部门", "对本行政区域内行驶或者使用的机动车和非道路移动机械排气污染防治实施统一监督管理", .routine⟩
theorem rule_3e0acf13b01c_5 (e : Evidence) :
    completed check_3e0acf13b01c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3e0acf13b01c_5.scope = .yes ∧
    e.identity check_3e0acf13b01c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3e0acf13b01c_5.office check_3e0acf13b01c_5.task = .yes ∧
    e.recorded check_3e0acf13b01c_5.office check_3e0acf13b01c_5.task = .yes ∧ routeCheck check_3e0acf13b01c_5.route e = .yes :=
  completed_iff check_3e0acf13b01c_5 e
example : tests check_3e0acf13b01c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第五条（节选）　各级人民政府领导本行政区域内的献血工作，将献血工作纳入本级政府绩效考核目标管理体系。
指定主体实际经办的核对
-/
def check_5e714a29ce6d_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的献血工作，将献血工作纳入本级政府绩效考核目标管理体系", .routine⟩
theorem rule_5e714a29ce6d_5 (e : Evidence) :
    completed check_5e714a29ce6d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5e714a29ce6d_5.scope = .yes ∧
    e.identity check_5e714a29ce6d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5e714a29ce6d_5.office check_5e714a29ce6d_5.task = .yes ∧
    e.recorded check_5e714a29ce6d_5.office check_5e714a29ce6d_5.task = .yes ∧ routeCheck check_5e714a29ce6d_5.route e = .yes :=
  completed_iff check_5e714a29ce6d_5 e
example : tests check_5e714a29ce6d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
