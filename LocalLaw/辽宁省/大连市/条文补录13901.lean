import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第五条（节选）　管委会具有独立财政管理权，实行独立核算，并建立健全财政管理制度。
指定主体实际经办的核对
-/
def check_4b01f9299330_5 : Rule :=
  ⟨"管委会具有独立财政", "管委会具有独立财政", "管理权，实行独立核算，并建立健全财政管理制度", .routine⟩
theorem rule_4b01f9299330_5 (e : Evidence) :
    completed check_4b01f9299330_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b01f9299330_5.scope = .yes ∧
    e.identity check_4b01f9299330_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b01f9299330_5.office check_4b01f9299330_5.task = .yes ∧
    e.recorded check_4b01f9299330_5.office check_4b01f9299330_5.task = .yes ∧ routeCheck check_4b01f9299330_5.route e = .yes :=
  completed_iff check_4b01f9299330_5 e
example : tests check_4b01f9299330_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十条（节选）　城市道路及其周边的供水、排水、供气、供热、供电、交通、环卫、邮政、通信以及健身、休闲等公共设施、标识设施,由其所有人或者管理人定期维护，确保设置规范、标识明显、整洁完好，外形、色彩与周边环境协调。
指定主体实际经办的核对
-/
def check_9298c057eda6_10 : Rule :=
  ⟨"城市道路及其周边的供水、排水、供气、供热、供电、交通、环卫、邮政、通信以及健身、休闲等公共设施、标识设施,由", "其所有人或者管理人", "定期维护，确保设置规范、标识明显、整洁完好，外形、色彩与周边环境协调", .routine⟩
theorem rule_9298c057eda6_10 (e : Evidence) :
    completed check_9298c057eda6_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_9298c057eda6_10.scope = .yes ∧
    e.identity check_9298c057eda6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9298c057eda6_10.office check_9298c057eda6_10.task = .yes ∧
    e.recorded check_9298c057eda6_10.office check_9298c057eda6_10.task = .yes ∧ routeCheck check_9298c057eda6_10.route e = .yes :=
  completed_iff check_9298c057eda6_10 e
example : tests check_9298c057eda6_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十三条（节选）　认真执行本条例，在城市绿化的规划、建设和管理工作中作出显著成绩的单位和个人，由市或区(市)、县人民政府给予表彰和奖励。
指定主体实际经办的核对
-/
def check_a3e1d093d421_23 : Rule :=
  ⟨"认真执行本条例，在城市绿化的规划、建设和管理工作中作出显著成绩的单位和个人，由", "市或区(市)、县人民政府", "给予表彰和奖励", .routine⟩
theorem rule_a3e1d093d421_23 (e : Evidence) :
    completed check_a3e1d093d421_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3e1d093d421_23.scope = .yes ∧
    e.identity check_a3e1d093d421_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3e1d093d421_23.office check_a3e1d093d421_23.task = .yes ∧
    e.recorded check_a3e1d093d421_23.office check_a3e1d093d421_23.task = .yes ∧ routeCheck check_a3e1d093d421_23.route e = .yes :=
  completed_iff check_a3e1d093d421_23 e
example : tests check_a3e1d093d421_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第二十二条（节选）　大连经济技术开发区管理委员会根据市人民政府的授权，执行本条例。
指定主体实际经办的核对
-/
def check_d7e5847b1a5c_22 : Rule :=
  ⟨"大连经济技术开发区管理委员会", "大连经济技术开发区管理委员会", "根据市人民政府的授权，执行本条例", .routine⟩
theorem rule_d7e5847b1a5c_22 (e : Evidence) :
    completed check_d7e5847b1a5c_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_d7e5847b1a5c_22.scope = .yes ∧
    e.identity check_d7e5847b1a5c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d7e5847b1a5c_22.office check_d7e5847b1a5c_22.task = .yes ∧
    e.recorded check_d7e5847b1a5c_22.office check_d7e5847b1a5c_22.task = .yes ∧ routeCheck check_d7e5847b1a5c_22.route e = .yes :=
  completed_iff check_d7e5847b1a5c_22 e
example : tests check_d7e5847b1a5c_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第六条（节选）　管委会具有独立财政管理权，实行独立核算，并建立健全财政管理制度。
指定主体实际经办的核对
-/
def check_457948a6f076_6 : Rule :=
  ⟨"管委会具有独立财政", "管委会具有独立财政", "管理权，实行独立核算，并建立健全财政管理制度", .routine⟩
theorem rule_457948a6f076_6 (e : Evidence) :
    completed check_457948a6f076_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_457948a6f076_6.scope = .yes ∧
    e.identity check_457948a6f076_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_457948a6f076_6.office check_457948a6f076_6.task = .yes ∧
    e.recorded check_457948a6f076_6.office check_457948a6f076_6.task = .yes ∧ routeCheck check_457948a6f076_6.route e = .yes :=
  completed_iff check_457948a6f076_6 e
example : tests check_457948a6f076_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十三条（节选）　风险投资机构在高新区对高新技术产业项目进行投资，享受有关优惠政策。
指定主体实际经办的核对
-/
def check_6a15cea3ea74_23 : Rule :=
  ⟨"风险投资机构", "风险投资机构", "在高新区对高新技术产业项目进行投资，享受有关优惠政策", .routine⟩
theorem rule_6a15cea3ea74_23 (e : Evidence) :
    completed check_6a15cea3ea74_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_6a15cea3ea74_23.scope = .yes ∧
    e.identity check_6a15cea3ea74_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6a15cea3ea74_23.office check_6a15cea3ea74_23.task = .yes ∧
    e.recorded check_6a15cea3ea74_23.office check_6a15cea3ea74_23.task = .yes ∧ routeCheck check_6a15cea3ea74_23.route e = .yes :=
  completed_iff check_6a15cea3ea74_23 e
example : tests check_6a15cea3ea74_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
