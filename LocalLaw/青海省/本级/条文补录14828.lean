import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十二条（节选）　自然保护区管理机构负责自然保护区的具体管理工作。
指定主体实际经办的核对
-/
def check_4ca40e61779d_12 : Rule :=
  ⟨"自然保护区管理机构", "自然保护区管理机构", "负责自然保护区的具体管理工作", .routine⟩
theorem rule_4ca40e61779d_12 (e : Evidence) :
    completed check_4ca40e61779d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ca40e61779d_12.scope = .yes ∧
    e.identity check_4ca40e61779d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ca40e61779d_12.office check_4ca40e61779d_12.task = .yes ∧
    e.recorded check_4ca40e61779d_12.office check_4ca40e61779d_12.task = .yes ∧ routeCheck check_4ca40e61779d_12.route e = .yes :=
  completed_iff check_4ca40e61779d_12 e
example : tests check_4ca40e61779d_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十六条（节选）　省人大常委会主任的代理人选，由主任会议在副职中提名。
指定主体实际经办的核对
-/
def check_68dd06430c95_16 : Rule :=
  ⟨"省人大常委会主任的代理人选，由", "主任会议", "在副职中提名", .routine⟩
theorem rule_68dd06430c95_16 (e : Evidence) :
    completed check_68dd06430c95_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_68dd06430c95_16.scope = .yes ∧
    e.identity check_68dd06430c95_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68dd06430c95_16.office check_68dd06430c95_16.task = .yes ∧
    e.recorded check_68dd06430c95_16.office check_68dd06430c95_16.task = .yes ∧ routeCheck check_68dd06430c95_16.route e = .yes :=
  completed_iff check_68dd06430c95_16 e
example : tests check_68dd06430c95_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十七条（节选）　在省人大常委会任命后，由省人民政府报国务院备案。
指定主体实际经办的核对
-/
def check_68dd06430c95_17 : Rule :=
  ⟨"在省人大常委会任命后，由", "省人民政府", "报国务院备案", .routine⟩
theorem rule_68dd06430c95_17 (e : Evidence) :
    completed check_68dd06430c95_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_68dd06430c95_17.scope = .yes ∧
    e.identity check_68dd06430c95_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68dd06430c95_17.office check_68dd06430c95_17.task = .yes ∧
    e.recorded check_68dd06430c95_17.office check_68dd06430c95_17.task = .yes ∧ routeCheck check_68dd06430c95_17.route e = .yes :=
  completed_iff check_68dd06430c95_17 e
example : tests check_68dd06430c95_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十八条（节选）　补充任命省人大专门委员会的个别副主任委员和部分委员，由主任会议在省人大代表中提名。
指定主体实际经办的核对
-/
def check_68dd06430c95_18 : Rule :=
  ⟨"补充任命省人大专门委员会的个别副主任委员和部分委员，由", "主任会议", "在省人大代表中提名", .routine⟩
theorem rule_68dd06430c95_18 (e : Evidence) :
    completed check_68dd06430c95_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_68dd06430c95_18.scope = .yes ∧
    e.identity check_68dd06430c95_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68dd06430c95_18.office check_68dd06430c95_18.task = .yes ∧
    e.recorded check_68dd06430c95_18.office check_68dd06430c95_18.task = .yes ∧ routeCheck check_68dd06430c95_18.route e = .yes :=
  completed_iff check_68dd06430c95_18 e
example : tests check_68dd06430c95_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十一条（节选）　任免案由主任会议决定提请常委会会议审议。
指定主体作出决定的核对
-/
def check_68dd06430c95_31 : Rule :=
  ⟨"任免案由", "主任会议", "决定提请常委会会议审议", .decision⟩
theorem rule_68dd06430c95_31 (e : Evidence) :
    completed check_68dd06430c95_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_68dd06430c95_31.scope = .yes ∧
    e.identity check_68dd06430c95_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68dd06430c95_31.office check_68dd06430c95_31.task = .yes ∧
    e.recorded check_68dd06430c95_31.office check_68dd06430c95_31.task = .yes ∧ routeCheck check_68dd06430c95_31.route e = .yes :=
  completed_iff check_68dd06430c95_31 e
example : tests check_68dd06430c95_31 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第二十七条（节选）　校长由当地教育行政部门按照管理权限聘任。
指定主体实际经办的核对
-/
def check_824ff4829c3a_27 : Rule :=
  ⟨"校长由", "当地教育行政部门", "按照管理权限聘任", .routine⟩
theorem rule_824ff4829c3a_27 (e : Evidence) :
    completed check_824ff4829c3a_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_824ff4829c3a_27.scope = .yes ∧
    e.identity check_824ff4829c3a_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_824ff4829c3a_27.office check_824ff4829c3a_27.task = .yes ∧
    e.recorded check_824ff4829c3a_27.office check_824ff4829c3a_27.task = .yes ∧ routeCheck check_824ff4829c3a_27.route e = .yes :=
  completed_iff check_824ff4829c3a_27 e
example : tests check_824ff4829c3a_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十七条（节选）　草原承包经营合同、草原承包经营权流转合同等有关资料由乡级人民政府或者全民所有制单位负责管理，并报县级人民政府草原监督管理机构备案。
指定主体实际经办的核对
-/
def check_d4ff5d87c899_17 : Rule :=
  ⟨"草原承包经营合同、草原承包经营权流转合同等有关资料由", "乡级人民政府或者全民所有制单位", "负责管理，并报县级人民政府草原监督管理机构备案", .routine⟩
theorem rule_d4ff5d87c899_17 (e : Evidence) :
    completed check_d4ff5d87c899_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4ff5d87c899_17.scope = .yes ∧
    e.identity check_d4ff5d87c899_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4ff5d87c899_17.office check_d4ff5d87c899_17.task = .yes ∧
    e.recorded check_d4ff5d87c899_17.office check_d4ff5d87c899_17.task = .yes ∧ routeCheck check_d4ff5d87c899_17.route e = .yes :=
  completed_iff check_d4ff5d87c899_17 e
example : tests check_d4ff5d87c899_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十条（节选）　划定的基本草原由县级人民政府统一设立保护标志，并予以公告。
指定主体实际经办的核对
-/
def check_d4ff5d87c899_40 : Rule :=
  ⟨"划定的基本草原由", "县级人民政府", "统一设立保护标志，并予以公告", .routine⟩
theorem rule_d4ff5d87c899_40 (e : Evidence) :
    completed check_d4ff5d87c899_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4ff5d87c899_40.scope = .yes ∧
    e.identity check_d4ff5d87c899_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4ff5d87c899_40.office check_d4ff5d87c899_40.task = .yes ∧
    e.recorded check_d4ff5d87c899_40.office check_d4ff5d87c899_40.task = .yes ∧ routeCheck check_d4ff5d87c899_40.route e = .yes :=
  completed_iff check_d4ff5d87c899_40 e
example : tests check_d4ff5d87c899_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十七条（节选）　草原生态补偿的具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_d4ff5d87c899_67 : Rule :=
  ⟨"草原生态补偿的具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_d4ff5d87c899_67 (e : Evidence) :
    completed check_d4ff5d87c899_67 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4ff5d87c899_67.scope = .yes ∧
    e.identity check_d4ff5d87c899_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4ff5d87c899_67.office check_d4ff5d87c899_67.task = .yes ∧
    e.recorded check_d4ff5d87c899_67.office check_d4ff5d87c899_67.task = .yes ∧ routeCheck check_d4ff5d87c899_67.route e = .yes :=
  completed_iff check_d4ff5d87c899_67 e
example : tests check_d4ff5d87c899_67 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十六条（节选）　运管机构对道路运输和道路运输相关业务经营者的服务内容、服务质量、安全生产、经营行为实行年度考核制度。
指定主体实际经办的核对
-/
def check_2b44766a6920_56 : Rule :=
  ⟨"运管机构", "运管机构", "对道路运输和道路运输相关业务经营者的服务内容、服务质量、安全生产、经营行为实行年度考核制度", .routine⟩
theorem rule_2b44766a6920_56 (e : Evidence) :
    completed check_2b44766a6920_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b44766a6920_56.scope = .yes ∧
    e.identity check_2b44766a6920_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b44766a6920_56.office check_2b44766a6920_56.task = .yes ∧
    e.recorded check_2b44766a6920_56.office check_2b44766a6920_56.task = .yes ∧ routeCheck check_2b44766a6920_56.route e = .yes :=
  completed_iff check_2b44766a6920_56 e
example : tests check_2b44766a6920_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十八条（节选）　本条例应用中的具体问题，由省人民政府交通管理部门负责解释。
指定主体实际经办的核对
-/
def check_2b44766a6920_68 : Rule :=
  ⟨"本条例应用中的具体问题，由", "省人民政府交通管理部门", "负责解释", .routine⟩
theorem rule_2b44766a6920_68 (e : Evidence) :
    completed check_2b44766a6920_68 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b44766a6920_68.scope = .yes ∧
    e.identity check_2b44766a6920_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b44766a6920_68.office check_2b44766a6920_68.task = .yes ∧
    e.recorded check_2b44766a6920_68.office check_2b44766a6920_68.task = .yes ∧ routeCheck check_2b44766a6920_68.route e = .yes :=
  completed_iff check_2b44766a6920_68 e
example : tests check_2b44766a6920_68 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
