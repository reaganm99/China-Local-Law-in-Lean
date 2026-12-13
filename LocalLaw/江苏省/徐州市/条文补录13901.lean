import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十六条（节选）　农业农村部门依法对在田间、场院停放或者作业过程中的农业机械实施安全监督检查。
指定主体实际经办的核对
-/
def check_98023ace6ed6_16 : Rule :=
  ⟨"农业农村部门", "农业农村部门", "依法对在田间、场院停放或者作业过程中的农业机械实施安全监督检查", .routine⟩
theorem rule_98023ace6ed6_16 (e : Evidence) :
    completed check_98023ace6ed6_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_98023ace6ed6_16.scope = .yes ∧
    e.identity check_98023ace6ed6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98023ace6ed6_16.office check_98023ace6ed6_16.task = .yes ∧
    e.recorded check_98023ace6ed6_16.office check_98023ace6ed6_16.task = .yes ∧ routeCheck check_98023ace6ed6_16.route e = .yes :=
  completed_iff check_98023ace6ed6_16 e
example : tests check_98023ace6ed6_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十六条（节选）　立法计划在执行中因情况变化需要调整的，由法制工作委员会提出，经主任会议决定，印发常务委员会会议，并及时向省人民代表大会常务委员会书面报告。
指定主体实际经办的核对
-/
def check_c2deb917b3d7_16 : Rule :=
  ⟨"立法计划在执行中因情况变化需要调整的，由", "法制工作委员会", "提出，经主任会议决定，印发常务委员会会议，并及时向省人民代表大会常务委员会书面报告", .routine⟩
theorem rule_c2deb917b3d7_16 (e : Evidence) :
    completed check_c2deb917b3d7_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2deb917b3d7_16.scope = .yes ∧
    e.identity check_c2deb917b3d7_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2deb917b3d7_16.office check_c2deb917b3d7_16.task = .yes ∧
    e.recorded check_c2deb917b3d7_16.office check_c2deb917b3d7_16.task = .yes ∧ routeCheck check_c2deb917b3d7_16.route e = .yes :=
  completed_iff check_c2deb917b3d7_16 e
example : tests check_c2deb917b3d7_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十七条（节选）　地方性法规一般由主任会议、专门委员会、市人民政府根据立法计划和法规内容，按照各自职责组织起草。
指定主体实际经办的核对
-/
def check_c2deb917b3d7_17 : Rule :=
  ⟨"地方性法规一般由", "主任会议、专门委员会、市人民政府", "根据立法计划和法规内容，按照各自职责组织起草", .routine⟩
theorem rule_c2deb917b3d7_17 (e : Evidence) :
    completed check_c2deb917b3d7_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2deb917b3d7_17.scope = .yes ∧
    e.identity check_c2deb917b3d7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2deb917b3d7_17.office check_c2deb917b3d7_17.task = .yes ∧
    e.recorded check_c2deb917b3d7_17.office check_c2deb917b3d7_17.task = .yes ∧ routeCheck check_c2deb917b3d7_17.route e = .yes :=
  completed_iff check_c2deb917b3d7_17 e
example : tests check_c2deb917b3d7_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第四条（节选）　区人民政府按照市人民政府规定的权限，负责辖区内的市容和环境卫生管理工作。
指定主体实际经办的核对
-/
def check_17f102269b67_4 : Rule :=
  ⟨"区人民政府", "区人民政府", "按照市人民政府规定的权限，负责辖区内的市容和环境卫生管理工作", .routine⟩
theorem rule_17f102269b67_4 (e : Evidence) :
    completed check_17f102269b67_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_17f102269b67_4.scope = .yes ∧
    e.identity check_17f102269b67_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17f102269b67_4.office check_17f102269b67_4.task = .yes ∧
    e.recorded check_17f102269b67_4.office check_17f102269b67_4.task = .yes ∧ routeCheck check_17f102269b67_4.route e = .yes :=
  completed_iff check_17f102269b67_4 e
example : tests check_17f102269b67_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第六条（节选）　市、县（市）、区人民政府教育督导机构对本行政区域内基础教育实施督导。
指定主体实际经办的核对
-/
def check_66676db82969_6 : Rule :=
  ⟨"市、县（市）、区人民政府教育督导机构", "市、县（市）、区人民政府教育督导机构", "对本行政区域内基础教育实施督导", .routine⟩
theorem rule_66676db82969_6 (e : Evidence) :
    completed check_66676db82969_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_66676db82969_6.scope = .yes ∧
    e.identity check_66676db82969_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_66676db82969_6.office check_66676db82969_6.task = .yes ∧
    e.recorded check_66676db82969_6.office check_66676db82969_6.task = .yes ∧ routeCheck check_66676db82969_6.route e = .yes :=
  completed_iff check_66676db82969_6 e
example : tests check_66676db82969_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十条（节选）　市、县（市、区）人民政府教育督导机构对学前教育发展计划的落实、经费投入和使用、保育教育质量、管理水平、教师待遇等进行督查。
指定主体实际经办的核对
-/
def check_1c57a82d2139_20 : Rule :=
  ⟨"市、县（市、区）人民政府教育督导机构", "市、县（市、区）人民政府教育督导机构", "对学前教育发展计划的落实、经费投入和使用、保育教育质量、管理水平、教师待遇等进行督查", .routine⟩
theorem rule_1c57a82d2139_20 (e : Evidence) :
    completed check_1c57a82d2139_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c57a82d2139_20.scope = .yes ∧
    e.identity check_1c57a82d2139_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c57a82d2139_20.office check_1c57a82d2139_20.task = .yes ∧
    e.recorded check_1c57a82d2139_20.office check_1c57a82d2139_20.task = .yes ∧ routeCheck check_1c57a82d2139_20.route e = .yes :=
  completed_iff check_1c57a82d2139_20 e
example : tests check_1c57a82d2139_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第五条（节选）　住房和城乡建设、交通运输、水务等部门对本行业建筑垃圾源头减量、分类处理等活动实施监督管理。
指定主体实际经办的核对
-/
def check_9489090903e0_5 : Rule :=
  ⟨"住房和城乡建设、交通运输、水务等部门", "住房和城乡建设、交通运输、水务等部门", "对本行业建筑垃圾源头减量、分类处理等活动实施监督管理", .routine⟩
theorem rule_9489090903e0_5 (e : Evidence) :
    completed check_9489090903e0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9489090903e0_5.scope = .yes ∧
    e.identity check_9489090903e0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9489090903e0_5.office check_9489090903e0_5.task = .yes ∧
    e.recorded check_9489090903e0_5.office check_9489090903e0_5.task = .yes ∧ routeCheck check_9489090903e0_5.route e = .yes :=
  completed_iff check_9489090903e0_5 e
example : tests check_9489090903e0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第九条（节选）　轨道交通建设规划由市发展和改革主管部门会同市自然资源和规划、住房和城乡建设、交通运输、水务等主管部门和轨道交通经营单位组织编制，并按照规定报请批准。
指定主体共同办理的核对
-/
def check_9394495c249c_9 : Rule :=
  ⟨"轨道交通建设规划由", "市发展和改革主管部门", "会同市自然资源和规划、住房和城乡建设、交通运输、水务等主管部门和轨道交通经营单位组织编制，并按照规定报请批准", .coordination⟩
theorem rule_9394495c249c_9 (e : Evidence) :
    completed check_9394495c249c_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_9394495c249c_9.scope = .yes ∧
    e.identity check_9394495c249c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9394495c249c_9.office check_9394495c249c_9.task = .yes ∧
    e.recorded check_9394495c249c_9.office check_9394495c249c_9.task = .yes ∧ routeCheck check_9394495c249c_9.route e = .yes :=
  completed_iff check_9394495c249c_9 e
example : tests check_9394495c249c_9 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
