import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十八条（节选）　自治州、县（市）农业农村主管部门和乡（镇）人民政府负责指导农业固体废物回收利用体系建设，鼓励和引导有关单位和优质农产品生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境。
指定主体实际经办的核对
-/
def check_bc943311556c_18 : Rule :=
  ⟨"自治州、县（市）农业农村主管部门和乡（镇）人民政府", "自治州、县（市）农业农村主管部门和乡（镇）人民政府", "负责指导农业固体废物回收利用体系建设，鼓励和引导有关单位和优质农产品生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止污染环境", .routine⟩
theorem rule_bc943311556c_18 (e : Evidence) :
    completed check_bc943311556c_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc943311556c_18.scope = .yes ∧
    e.identity check_bc943311556c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc943311556c_18.office check_bc943311556c_18.task = .yes ∧
    e.recorded check_bc943311556c_18.office check_bc943311556c_18.task = .yes ∧ routeCheck check_bc943311556c_18.route e = .yes :=
  completed_iff check_bc943311556c_18 e
example : tests check_bc943311556c_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十三条（节选）　自治州、县（市）文化和旅游主管部门负责本区域大型旅游活动和旅游形象宣传、推广等工作。
指定主体实际经办的核对
-/
def check_a4761baa7bf7_43 : Rule :=
  ⟨"自治州、县（市）文化和旅游主管部门", "自治州、县（市）文化和旅游主管部门", "负责本区域大型旅游活动和旅游形象宣传、推广等工作", .routine⟩
theorem rule_a4761baa7bf7_43 (e : Evidence) :
    completed check_a4761baa7bf7_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4761baa7bf7_43.scope = .yes ∧
    e.identity check_a4761baa7bf7_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4761baa7bf7_43.office check_a4761baa7bf7_43.task = .yes ∧
    e.recorded check_a4761baa7bf7_43.office check_a4761baa7bf7_43.task = .yes ∧ routeCheck check_a4761baa7bf7_43.route e = .yes :=
  completed_iff check_a4761baa7bf7_43 e
example : tests check_a4761baa7bf7_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十三条（节选）　州、县（市）人民政府水行政主管部门按照分级管理权限，负责取水许可制度的组织实施和监督管理。
指定主体实际经办的核对
-/
def check_775e4a0c3ed5_13 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "州、县（市）人民政府水行政主管部门", "按照分级管理权限，负责取水许可制度的组织实施和监督管理", .routine⟩
theorem rule_775e4a0c3ed5_13 (e : Evidence) :
    completed check_775e4a0c3ed5_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_775e4a0c3ed5_13.scope = .yes ∧
    e.identity check_775e4a0c3ed5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_775e4a0c3ed5_13.office check_775e4a0c3ed5_13.task = .yes ∧
    e.recorded check_775e4a0c3ed5_13.office check_775e4a0c3ed5_13.task = .yes ∧ routeCheck check_775e4a0c3ed5_13.route e = .yes :=
  completed_iff check_775e4a0c3ed5_13 e
example : tests check_775e4a0c3ed5_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十六条（节选）　城市绿化、林业和草原主管部门对绿化养护管理责任人履行养护管理责任情况，进行监督和技术指导。
指定主体实际经办的核对
-/
def check_858cca8d8c7f_26 : Rule :=
  ⟨"城市绿化、林业和草原主管部门", "城市绿化、林业和草原主管部门", "对绿化养护管理责任人履行养护管理责任情况，进行监督和技术指导", .routine⟩
theorem rule_858cca8d8c7f_26 (e : Evidence) :
    completed check_858cca8d8c7f_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_858cca8d8c7f_26.scope = .yes ∧
    e.identity check_858cca8d8c7f_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_858cca8d8c7f_26.office check_858cca8d8c7f_26.task = .yes ∧
    e.recorded check_858cca8d8c7f_26.office check_858cca8d8c7f_26.task = .yes ∧ routeCheck check_858cca8d8c7f_26.route e = .yes :=
  completed_iff check_858cca8d8c7f_26 e
example : tests check_858cca8d8c7f_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第三十四条（节选）　各级人民政府对符合农业产业化基地建设和国家造林发展政策的造林绿化项目，按照国家政策优先给予扶持。
指定主体实际经办的核对
-/
def check_858cca8d8c7f_34 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对符合农业产业化基地建设和国家造林发展政策的造林绿化项目，按照国家政策优先给予扶持", .routine⟩
theorem rule_858cca8d8c7f_34 (e : Evidence) :
    completed check_858cca8d8c7f_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_858cca8d8c7f_34.scope = .yes ∧
    e.identity check_858cca8d8c7f_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_858cca8d8c7f_34.office check_858cca8d8c7f_34.task = .yes ∧
    e.recorded check_858cca8d8c7f_34.office check_858cca8d8c7f_34.task = .yes ∧ routeCheck check_858cca8d8c7f_34.route e = .yes :=
  completed_iff check_858cca8d8c7f_34 e
example : tests check_858cca8d8c7f_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十二条（节选）　无法确定管理维护单位的，由县（市）人民政府城乡容貌和环境卫生主管部门负责处理。
指定主体实际经办的核对
-/
def check_9c2b5acbd204_12 : Rule :=
  ⟨"无法确定管理维护单位的，由", "县（市）人民政府城乡容貌和环境卫生主管部门", "负责处理", .routine⟩
theorem rule_9c2b5acbd204_12 (e : Evidence) :
    completed check_9c2b5acbd204_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c2b5acbd204_12.scope = .yes ∧
    e.identity check_9c2b5acbd204_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c2b5acbd204_12.office check_9c2b5acbd204_12.task = .yes ∧
    e.recorded check_9c2b5acbd204_12.office check_9c2b5acbd204_12.task = .yes ∧ routeCheck check_9c2b5acbd204_12.route e = .yes :=
  completed_iff check_9c2b5acbd204_12 e
example : tests check_9c2b5acbd204_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十二条（节选）　居民生活垃圾由环境卫生行政主管部门或者环境卫生专业单位负责清运，日产日清。
指定主体实际经办的核对
-/
def check_9c2b5acbd204_22 : Rule :=
  ⟨"居民生活垃圾由", "环境卫生行政主管部门或者环境卫生专业单位", "负责清运，日产日清", .routine⟩
theorem rule_9c2b5acbd204_22 (e : Evidence) :
    completed check_9c2b5acbd204_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c2b5acbd204_22.scope = .yes ∧
    e.identity check_9c2b5acbd204_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c2b5acbd204_22.office check_9c2b5acbd204_22.task = .yes ∧
    e.recorded check_9c2b5acbd204_22.office check_9c2b5acbd204_22.task = .yes ∧ routeCheck check_9c2b5acbd204_22.route e = .yes :=
  completed_iff check_9c2b5acbd204_22 e
example : tests check_9c2b5acbd204_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十八条（节选）　回收后的农业生产废弃物由专门机构或者组织统一回收，定期规集，做无害化处理。
指定主体实际经办的核对
-/
def check_9c2b5acbd204_28 : Rule :=
  ⟨"回收后的农业生产废弃物由", "专门机构或者组织", "统一回收，定期规集，做无害化处理", .routine⟩
theorem rule_9c2b5acbd204_28 (e : Evidence) :
    completed check_9c2b5acbd204_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c2b5acbd204_28.scope = .yes ∧
    e.identity check_9c2b5acbd204_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c2b5acbd204_28.office check_9c2b5acbd204_28.task = .yes ∧
    e.recorded check_9c2b5acbd204_28.office check_9c2b5acbd204_28.task = .yes ∧ routeCheck check_9c2b5acbd204_28.route e = .yes :=
  completed_iff check_9c2b5acbd204_28 e
example : tests check_9c2b5acbd204_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第六条（节选）　民政部门负责居家养老服务的指导、监督和管理。
指定主体实际经办的核对
-/
def check_9e806c429d3f_6 : Rule :=
  ⟨"民政部门", "民政部门", "负责居家养老服务的指导、监督和管理", .routine⟩
theorem rule_9e806c429d3f_6 (e : Evidence) :
    completed check_9e806c429d3f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9e806c429d3f_6.scope = .yes ∧
    e.identity check_9e806c429d3f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9e806c429d3f_6.office check_9e806c429d3f_6.task = .yes ∧
    e.recorded check_9e806c429d3f_6.office check_9e806c429d3f_6.task = .yes ∧ routeCheck check_9e806c429d3f_6.route e = .yes :=
  completed_iff check_9e806c429d3f_6 e
example : tests check_9e806c429d3f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第四条（节选）　州、县（市）人民政府燃气管理部门负责本行政区域内居民用户燃气安全管理工作。
指定主体实际经办的核对
-/
def check_2604c7f7ecb3_4 : Rule :=
  ⟨"州、县（市）人民政府燃气管理部门", "州、县（市）人民政府燃气管理部门", "负责本行政区域内居民用户燃气安全管理工作", .routine⟩
theorem rule_2604c7f7ecb3_4 (e : Evidence) :
    completed check_2604c7f7ecb3_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2604c7f7ecb3_4.scope = .yes ∧
    e.identity check_2604c7f7ecb3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2604c7f7ecb3_4.office check_2604c7f7ecb3_4.task = .yes ∧
    e.recorded check_2604c7f7ecb3_4.office check_2604c7f7ecb3_4.task = .yes ∧ routeCheck check_2604c7f7ecb3_4.route e = .yes :=
  completed_iff check_2604c7f7ecb3_4 e
example : tests check_2604c7f7ecb3_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十八条（节选）　鼓励用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、见义勇为人员、优秀志愿者等先进人物给予优待。
指定主体实际经办的核对
-/
def check_99fc2cf806ac_18 : Rule :=
  ⟨"鼓励用人单位", "鼓励用人单位", "在招聘录用、职位晋升、待遇激励等方面对道德模范、见义勇为人员、优秀志愿者等先进人物给予优待", .routine⟩
theorem rule_99fc2cf806ac_18 (e : Evidence) :
    completed check_99fc2cf806ac_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_99fc2cf806ac_18.scope = .yes ∧
    e.identity check_99fc2cf806ac_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_99fc2cf806ac_18.office check_99fc2cf806ac_18.task = .yes ∧
    e.recorded check_99fc2cf806ac_18.office check_99fc2cf806ac_18.task = .yes ∧ routeCheck check_99fc2cf806ac_18.route e = .yes :=
  completed_iff check_99fc2cf806ac_18 e
example : tests check_99fc2cf806ac_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第五条（节选）　奇台县人民政府对景区的保护管理实行统一领导。
指定主体实际经办的核对
-/
def check_aa508585ef3c_5 : Rule :=
  ⟨"奇台县人民政府", "奇台县人民政府", "对景区的保护管理实行统一领导", .routine⟩
theorem rule_aa508585ef3c_5 (e : Evidence) :
    completed check_aa508585ef3c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa508585ef3c_5.scope = .yes ∧
    e.identity check_aa508585ef3c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa508585ef3c_5.office check_aa508585ef3c_5.task = .yes ∧
    e.recorded check_aa508585ef3c_5.office check_aa508585ef3c_5.task = .yes ∧ routeCheck check_aa508585ef3c_5.route e = .yes :=
  completed_iff check_aa508585ef3c_5 e
example : tests check_aa508585ef3c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
