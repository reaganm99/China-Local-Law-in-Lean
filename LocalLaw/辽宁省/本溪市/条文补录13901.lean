import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第三条（节选）　其设立的爱卫会办公室负责日常监督检查工作。
指定主体实际经办的核对
-/
def check_00c9a1bca066_3 : Rule :=
  ⟨"其设立的爱卫会办公室", "其设立的爱卫会办公室", "负责日常监督检查工作", .routine⟩
theorem rule_00c9a1bca066_3 (e : Evidence) :
    completed check_00c9a1bca066_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_00c9a1bca066_3.scope = .yes ∧
    e.identity check_00c9a1bca066_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_00c9a1bca066_3.office check_00c9a1bca066_3.task = .yes ∧
    e.recorded check_00c9a1bca066_3.office check_00c9a1bca066_3.task = .yes ∧ routeCheck check_00c9a1bca066_3.route e = .yes :=
  completed_iff check_00c9a1bca066_3 e
example : tests check_00c9a1bca066_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第十四条（节选）　非政府投资建设的停车场由产权单位管理或者委托停车场经营企业经营管理。
指定主体实际经办的核对
-/
def check_e342a16ff523_14 : Rule :=
  ⟨"非政府投资建设的停车场由", "产权单位", "管理或者委托停车场经营企业经营管理", .routine⟩
theorem rule_e342a16ff523_14 (e : Evidence) :
    completed check_e342a16ff523_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_e342a16ff523_14.scope = .yes ∧
    e.identity check_e342a16ff523_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e342a16ff523_14.office check_e342a16ff523_14.task = .yes ∧
    e.recorded check_e342a16ff523_14.office check_e342a16ff523_14.task = .yes ∧ routeCheck check_e342a16ff523_14.route e = .yes :=
  completed_iff check_e342a16ff523_14 e
example : tests check_e342a16ff523_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十五条（节选）　城市规划区范围内的风景名胜区和文物保护区、工矿区、农场、林场、牧场、渔场的总体规划和详细规划，应在市、自治县城市规划行政主管部门的指导下，根据城市总体规划自行组织编制或由其主管部门依据城市总体规划负责组织编制。
指定主体实际经办的核对
-/
def check_2665932de1b0_15 : Rule :=
  ⟨"城市规划区范围内的风景名胜区和文物保护区、工矿区、农场、林场、牧场、渔场的总体规划和详细规划，应在市、自治县城市规划行政主管部门的指导下，根据城市总体规划自行组织编制或由", "其主管部门", "依据城市总体规划负责组织编制", .routine⟩
theorem rule_2665932de1b0_15 (e : Evidence) :
    completed check_2665932de1b0_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_2665932de1b0_15.scope = .yes ∧
    e.identity check_2665932de1b0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2665932de1b0_15.office check_2665932de1b0_15.task = .yes ∧
    e.recorded check_2665932de1b0_15.office check_2665932de1b0_15.task = .yes ∧ routeCheck check_2665932de1b0_15.route e = .yes :=
  completed_iff check_2665932de1b0_15 e
example : tests check_2665932de1b0_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第五条（节选）　市人民政府在事业单位中设立太子河景区管理机构，负责太子河景区的规划实施、设施建设、开发利用、环境保洁、维修养护等日常管理工作。
指定主体实际经办的核对
-/
def check_a96037fe70b4_5 : Rule :=
  ⟨"市人民政府", "市人民政府", "在事业单位中设立太子河景区管理机构，负责太子河景区的规划实施、设施建设、开发利用、环境保洁、维修养护等日常管理工作", .routine⟩
theorem rule_a96037fe70b4_5 (e : Evidence) :
    completed check_a96037fe70b4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a96037fe70b4_5.scope = .yes ∧
    e.identity check_a96037fe70b4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a96037fe70b4_5.office check_a96037fe70b4_5.task = .yes ∧
    e.recorded check_a96037fe70b4_5.office check_a96037fe70b4_5.task = .yes ∧ routeCheck check_a96037fe70b4_5.route e = .yes :=
  completed_iff check_a96037fe70b4_5 e
example : tests check_a96037fe70b4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第四条（节选）　乡（镇）人民政府和相关街道办事处依法协助林业行政主管部门做好森林资源流转的管理工作。
指定主体实际经办的核对
-/
def check_f68e13a011d1_4 : Rule :=
  ⟨"乡（镇）人民政府和相关街道办事处", "乡（镇）人民政府和相关街道办事处", "依法协助林业行政主管部门做好森林资源流转的管理工作", .routine⟩
theorem rule_f68e13a011d1_4 (e : Evidence) :
    completed check_f68e13a011d1_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f68e13a011d1_4.scope = .yes ∧
    e.identity check_f68e13a011d1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f68e13a011d1_4.office check_f68e13a011d1_4.task = .yes ∧
    e.recorded check_f68e13a011d1_4.office check_f68e13a011d1_4.task = .yes ∧ routeCheck check_f68e13a011d1_4.route e = .yes :=
  completed_iff check_f68e13a011d1_4 e
example : tests check_f68e13a011d1_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二十一条（节选）　政府对考入全日制高等院校的残疾学生及困难残疾人家庭子女实行全程资助。
指定主体实际经办的核对
-/
def check_c08150552c65_21 : Rule :=
  ⟨"政府", "政府", "对考入全日制高等院校的残疾学生及困难残疾人家庭子女实行全程资助", .routine⟩
theorem rule_c08150552c65_21 (e : Evidence) :
    completed check_c08150552c65_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_c08150552c65_21.scope = .yes ∧
    e.identity check_c08150552c65_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c08150552c65_21.office check_c08150552c65_21.task = .yes ∧
    e.recorded check_c08150552c65_21.office check_c08150552c65_21.task = .yes ∧ routeCheck check_c08150552c65_21.route e = .yes :=
  completed_iff check_c08150552c65_21 e
example : tests check_c08150552c65_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十三条（节选）　市、县（区）水行政主管部门按照管理权限，负责本级水利工程建设安全生产的监督管理。
指定主体实际经办的核对
-/
def check_7c9f19a6f197_13 : Rule :=
  ⟨"市、县（区）水行政主管部门", "市、县（区）水行政主管部门", "按照管理权限，负责本级水利工程建设安全生产的监督管理", .routine⟩
theorem rule_7c9f19a6f197_13 (e : Evidence) :
    completed check_7c9f19a6f197_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c9f19a6f197_13.scope = .yes ∧
    e.identity check_7c9f19a6f197_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c9f19a6f197_13.office check_7c9f19a6f197_13.task = .yes ∧
    e.recorded check_7c9f19a6f197_13.office check_7c9f19a6f197_13.task = .yes ∧ routeCheck check_7c9f19a6f197_13.route e = .yes :=
  completed_iff check_7c9f19a6f197_13 e
example : tests check_7c9f19a6f197_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十七条（节选）　重点排污单位由市环境保护行政主管部门根据国家、省有关规定和本行政区域的环境容量、重点水污染物排放总量控制指标的要求以及排污单位排放水污染物的种类、数量和浓度等因素，商同级有关部门确定。
指定主体实际经办的核对
-/
def check_cc71a3922a2c_17 : Rule :=
  ⟨"重点排污单位由", "市环境保护行政主管部门", "根据国家、省有关规定和本行政区域的环境容量、重点水污染物排放总量控制指标的要求以及排污单位排放水污染物的种类、数量和浓度等因素，商同级有关部门确定", .routine⟩
theorem rule_cc71a3922a2c_17 (e : Evidence) :
    completed check_cc71a3922a2c_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_cc71a3922a2c_17.scope = .yes ∧
    e.identity check_cc71a3922a2c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cc71a3922a2c_17.office check_cc71a3922a2c_17.task = .yes ∧
    e.recorded check_cc71a3922a2c_17.office check_cc71a3922a2c_17.task = .yes ∧ routeCheck check_cc71a3922a2c_17.route e = .yes :=
  completed_iff check_cc71a3922a2c_17 e
example : tests check_cc71a3922a2c_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十一条（节选）　准保护区内已建成的对水体污染严重的建设项目，由县人民政府组织制定迁出方案并逐步实施。
指定主体实际经办的核对
-/
def check_ddc9b75de941_11 : Rule :=
  ⟨"准保护区内已建成的对水体污染严重的建设项目，由", "县人民政府", "组织制定迁出方案并逐步实施", .routine⟩
theorem rule_ddc9b75de941_11 (e : Evidence) :
    completed check_ddc9b75de941_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_ddc9b75de941_11.scope = .yes ∧
    e.identity check_ddc9b75de941_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ddc9b75de941_11.office check_ddc9b75de941_11.task = .yes ∧
    e.recorded check_ddc9b75de941_11.office check_ddc9b75de941_11.task = .yes ∧ routeCheck check_ddc9b75de941_11.route e = .yes :=
  completed_iff check_ddc9b75de941_11 e
example : tests check_ddc9b75de941_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
