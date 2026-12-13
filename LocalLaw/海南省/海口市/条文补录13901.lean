import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第四条（节选）　生态环境行政主管部门对本行政区域内噪声污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_c6b1965e2153_4 : Rule :=
  ⟨"生态环境行政主管部门", "生态环境行政主管部门", "对本行政区域内噪声污染防治实施统一监督管理", .routine⟩
theorem rule_c6b1965e2153_4 (e : Evidence) :
    completed check_c6b1965e2153_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_c6b1965e2153_4.scope = .yes ∧
    e.identity check_c6b1965e2153_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c6b1965e2153_4.office check_c6b1965e2153_4.task = .yes ∧
    e.recorded check_c6b1965e2153_4.office check_c6b1965e2153_4.task = .yes ∧ routeCheck check_c6b1965e2153_4.route e = .yes :=
  completed_iff check_c6b1965e2153_4 e
example : tests check_c6b1965e2153_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第二十五条（节选）　市交通部门对取得公交客运线路经营权的经营者，按照线路经营许可证确定的运营车辆的数量核发车辆运营证。
指定主体实际经办的核对
-/
def check_11d0d8697cc2_25 : Rule :=
  ⟨"市交通部门", "市交通部门", "对取得公交客运线路经营权的经营者，按照线路经营许可证确定的运营车辆的数量核发车辆运营证", .routine⟩
theorem rule_11d0d8697cc2_25 (e : Evidence) :
    completed check_11d0d8697cc2_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_11d0d8697cc2_25.scope = .yes ∧
    e.identity check_11d0d8697cc2_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11d0d8697cc2_25.office check_11d0d8697cc2_25.task = .yes ∧
    e.recorded check_11d0d8697cc2_25.office check_11d0d8697cc2_25.task = .yes ∧ routeCheck check_11d0d8697cc2_25.route e = .yes :=
  completed_iff check_11d0d8697cc2_25 e
example : tests check_11d0d8697cc2_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第三条（节选）　市、区人民政府和特定地区管理机构统一领导本辖区内的综合执法工作。
指定主体实际经办的核对
-/
def check_d98fb19957b8_3 : Rule :=
  ⟨"市、区人民政府和特定地区管理机构", "市、区人民政府和特定地区管理机构", "统一领导本辖区内的综合执法工作", .routine⟩
theorem rule_d98fb19957b8_3 (e : Evidence) :
    completed check_d98fb19957b8_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_d98fb19957b8_3.scope = .yes ∧
    e.identity check_d98fb19957b8_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d98fb19957b8_3.office check_d98fb19957b8_3.task = .yes ∧
    e.recorded check_d98fb19957b8_3.office check_d98fb19957b8_3.task = .yes ∧ routeCheck check_d98fb19957b8_3.route e = .yes :=
  completed_iff check_d98fb19957b8_3 e
example : tests check_d98fb19957b8_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第七条（节选）　镇人民政府、街道办事处协助区房屋行政管理部门在本辖区内开展房屋租赁管理的相关工作。
指定主体实际经办的核对
-/
def check_817aa7a2d896_7 : Rule :=
  ⟨"镇人民政府、街道办事处协助区房屋行政管理部门", "镇人民政府、街道办事处协助区房屋行政管理部门", "在本辖区内开展房屋租赁管理的相关工作", .routine⟩
theorem rule_817aa7a2d896_7 (e : Evidence) :
    completed check_817aa7a2d896_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_817aa7a2d896_7.scope = .yes ∧
    e.identity check_817aa7a2d896_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_817aa7a2d896_7.office check_817aa7a2d896_7.task = .yes ∧
    e.recorded check_817aa7a2d896_7.office check_817aa7a2d896_7.task = .yes ∧ routeCheck check_817aa7a2d896_7.route e = .yes :=
  completed_iff check_817aa7a2d896_7 e
example : tests check_817aa7a2d896_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第四条（节选）　爱国卫生工作实行政府组织、部门协作、属地管理、单位负责、全民参与、科学治理、社会监督的原则。
指定主体实际经办的核对
-/
def check_6b5b02c7cf71_4 : Rule :=
  ⟨"爱国卫生工作实行政府组织、部门协作、属地管理、单位", "爱国卫生工作实行政府组织、部门协作、属地管理、单位", "负责、全民参与、科学治理、社会监督的原则", .routine⟩
theorem rule_6b5b02c7cf71_4 (e : Evidence) :
    completed check_6b5b02c7cf71_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b5b02c7cf71_4.scope = .yes ∧
    e.identity check_6b5b02c7cf71_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b5b02c7cf71_4.office check_6b5b02c7cf71_4.task = .yes ∧
    e.recorded check_6b5b02c7cf71_4.office check_6b5b02c7cf71_4.task = .yes ∧ routeCheck check_6b5b02c7cf71_4.route e = .yes :=
  completed_iff check_6b5b02c7cf71_4 e
example : tests check_6b5b02c7cf71_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十四条（节选）　市、区人民政府对在科普工作中做出突出贡献的组织和个人，给予表彰或奖励。
指定主体实际经办的核对
-/
def check_beea3571e9a6_44 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "对在科普工作中做出突出贡献的组织和个人，给予表彰或奖励", .routine⟩
theorem rule_beea3571e9a6_44 (e : Evidence) :
    completed check_beea3571e9a6_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_beea3571e9a6_44.scope = .yes ∧
    e.identity check_beea3571e9a6_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_beea3571e9a6_44.office check_beea3571e9a6_44.task = .yes ∧
    e.recorded check_beea3571e9a6_44.office check_beea3571e9a6_44.task = .yes ∧ routeCheck check_beea3571e9a6_44.route e = .yes :=
  completed_iff check_beea3571e9a6_44 e
example : tests check_beea3571e9a6_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
