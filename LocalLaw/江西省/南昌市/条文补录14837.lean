import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
指定主体实际经办的核对
-/
def check_04048ecbfdd0_4 : Rule :=
  ⟨"市人民代表大会会议由", "市人民代表大会常务委员会", "召集", .routine⟩
theorem rule_04048ecbfdd0_4 (e : Evidence) :
    completed check_04048ecbfdd0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_4.scope = .yes ∧
    e.identity check_04048ecbfdd0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_4.office check_04048ecbfdd0_4.task = .yes ∧
    e.recorded check_04048ecbfdd0_4.office check_04048ecbfdd0_4.task = .yes ∧ routeCheck check_04048ecbfdd0_4.route e = .yes :=
  completed_iff check_04048ecbfdd0_4 e
example : tests check_04048ecbfdd0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十一条（节选）　主席团主持市人民代表大会会议。
指定主体实际经办的核对
-/
def check_04048ecbfdd0_11 : Rule :=
  ⟨"主席团", "主席团", "主持市人民代表大会会议", .routine⟩
theorem rule_04048ecbfdd0_11 (e : Evidence) :
    completed check_04048ecbfdd0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_11.scope = .yes ∧
    e.identity check_04048ecbfdd0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_11.office check_04048ecbfdd0_11.task = .yes ∧
    e.recorded check_04048ecbfdd0_11.office check_04048ecbfdd0_11.task = .yes ∧ routeCheck check_04048ecbfdd0_11.route e = .yes :=
  completed_iff check_04048ecbfdd0_11 e
example : tests check_04048ecbfdd0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十六条（节选）　列入会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
指定主体实际经办的核对
-/
def check_04048ecbfdd0_26 : Rule :=
  ⟨"列入会议议程的地方性法规案，大会全体会议听取提案人的说明后，由", "各代表团", "进行审议", .routine⟩
theorem rule_04048ecbfdd0_26 (e : Evidence) :
    completed check_04048ecbfdd0_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_26.scope = .yes ∧
    e.identity check_04048ecbfdd0_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_26.office check_04048ecbfdd0_26.task = .yes ∧
    e.recorded check_04048ecbfdd0_26.office check_04048ecbfdd0_26.task = .yes ∧ routeCheck check_04048ecbfdd0_26.route e = .yes :=
  completed_iff check_04048ecbfdd0_26 e
example : tests check_04048ecbfdd0_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十三条（节选）　市人民代表大会有关专门委员会和会议工作机构根据各代表团的审议意见，向主席团提出工作报告的审查意见和相应的决议草案，由主席团决定提交各代表团审议。
指定主体作出决定的核对
-/
def check_04048ecbfdd0_33 : Rule :=
  ⟨"市人民代表大会有关专门委员会和会议工作机构根据各代表团的审议意见，向主席团提出工作报告的审查意见和相应的决议草案，由", "主席团", "决定提交各代表团审议", .decision⟩
theorem rule_04048ecbfdd0_33 (e : Evidence) :
    completed check_04048ecbfdd0_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_33.scope = .yes ∧
    e.identity check_04048ecbfdd0_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_33.office check_04048ecbfdd0_33.task = .yes ∧
    e.recorded check_04048ecbfdd0_33.office check_04048ecbfdd0_33.task = .yes ∧ routeCheck check_04048ecbfdd0_33.route e = .yes :=
  completed_iff check_04048ecbfdd0_33 e
example : tests check_04048ecbfdd0_33 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十九条（节选）　市人民代表大会会议选举具体办法由主席团提出草案，经各代表团讨论，提请大会全体会议通过。
指定主体实际经办的核对
-/
def check_04048ecbfdd0_39 : Rule :=
  ⟨"市人民代表大会会议选举具体办法由", "主席团", "提出草案，经各代表团讨论，提请大会全体会议通过", .routine⟩
theorem rule_04048ecbfdd0_39 (e : Evidence) :
    completed check_04048ecbfdd0_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_39.scope = .yes ∧
    e.identity check_04048ecbfdd0_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_39.office check_04048ecbfdd0_39.task = .yes ∧
    e.recorded check_04048ecbfdd0_39.office check_04048ecbfdd0_39.task = .yes ∧ routeCheck check_04048ecbfdd0_39.route e = .yes :=
  completed_iff check_04048ecbfdd0_39 e
example : tests check_04048ecbfdd0_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十二条（节选）　市人民代表大会常务委员会组成人员，由市人民代表大会在代表中选举产生。
指定主体实际经办的核对
-/
def check_04048ecbfdd0_42 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员，由", "市人民代表大会", "在代表中选举产生", .routine⟩
theorem rule_04048ecbfdd0_42 (e : Evidence) :
    completed check_04048ecbfdd0_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_42.scope = .yes ∧
    e.identity check_04048ecbfdd0_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_42.office check_04048ecbfdd0_42.task = .yes ∧
    e.recorded check_04048ecbfdd0_42.office check_04048ecbfdd0_42.task = .yes ∧ routeCheck check_04048ecbfdd0_42.route e = .yes :=
  completed_iff check_04048ecbfdd0_42 e
example : tests check_04048ecbfdd0_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十三条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表资格被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
指定主体实际经办的核对
-/
def check_04048ecbfdd0_53 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表资格被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由", "主席团或者市人民代表大会常务委员会", "予以公告", .routine⟩
theorem rule_04048ecbfdd0_53 (e : Evidence) :
    completed check_04048ecbfdd0_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_04048ecbfdd0_53.scope = .yes ∧
    e.identity check_04048ecbfdd0_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04048ecbfdd0_53.office check_04048ecbfdd0_53.task = .yes ∧
    e.recorded check_04048ecbfdd0_53.office check_04048ecbfdd0_53.task = .yes ∧ routeCheck check_04048ecbfdd0_53.route e = .yes :=
  completed_iff check_04048ecbfdd0_53 e
example : tests check_04048ecbfdd0_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第九条（节选）　政务信息公开由市、县（区）人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_f9422a839238_9 : Rule :=
  ⟨"政务信息公开由", "市、县（区）人民政府", "负责组织实施", .routine⟩
theorem rule_f9422a839238_9 (e : Evidence) :
    completed check_f9422a839238_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9422a839238_9.scope = .yes ∧
    e.identity check_f9422a839238_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9422a839238_9.office check_f9422a839238_9.task = .yes ∧
    e.recorded check_f9422a839238_9.office check_f9422a839238_9.task = .yes ∧ routeCheck check_f9422a839238_9.route e = .yes :=
  completed_iff check_f9422a839238_9 e
example : tests check_f9422a839238_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十三条（节选）　对涉及两个以上行政管理部门的审批办证事项，由同级人民政府确定一个主办部门，负责统一受理审批办证申请、送达审批办证结果。
指定主体实际经办的核对
-/
def check_f9422a839238_23 : Rule :=
  ⟨"对涉及两个以上行政管理部门的审批办证事项，由", "同级人民政府", "确定一个主办部门，负责统一受理审批办证申请、送达审批办证结果", .routine⟩
theorem rule_f9422a839238_23 (e : Evidence) :
    completed check_f9422a839238_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9422a839238_23.scope = .yes ∧
    e.identity check_f9422a839238_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9422a839238_23.office check_f9422a839238_23.task = .yes ∧
    e.recorded check_f9422a839238_23.office check_f9422a839238_23.task = .yes ∧ routeCheck check_f9422a839238_23.route e = .yes :=
  completed_iff check_f9422a839238_23 e
example : tests check_f9422a839238_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十四条（节选）　行政检查登记簿由人民政府法制机构统一印制并免费发送企业。
指定主体实际经办的核对
-/
def check_f9422a839238_34 : Rule :=
  ⟨"行政检查登记簿由", "人民政府法制机构", "统一印制并免费发送企业", .routine⟩
theorem rule_f9422a839238_34 (e : Evidence) :
    completed check_f9422a839238_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9422a839238_34.scope = .yes ∧
    e.identity check_f9422a839238_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9422a839238_34.office check_f9422a839238_34.task = .yes ∧
    e.recorded check_f9422a839238_34.office check_f9422a839238_34.task = .yes ∧ routeCheck check_f9422a839238_34.route e = .yes :=
  completed_iff check_f9422a839238_34 e
example : tests check_f9422a839238_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十一条（节选）　税务部门实施行政事业性收费使用的票据，按照国家有关规定执行。
指定主体实际经办的核对
-/
def check_f9422a839238_41 : Rule :=
  ⟨"税务部门", "税务部门", "实施行政事业性收费使用的票据，按照国家有关规定执行", .routine⟩
theorem rule_f9422a839238_41 (e : Evidence) :
    completed check_f9422a839238_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9422a839238_41.scope = .yes ∧
    e.identity check_f9422a839238_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9422a839238_41.office check_f9422a839238_41.task = .yes ∧
    e.recorded check_f9422a839238_41.office check_f9422a839238_41.task = .yes ∧ routeCheck check_f9422a839238_41.route e = .yes :=
  completed_iff check_f9422a839238_41 e
example : tests check_f9422a839238_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第七十四条（节选）　本条例由南昌市人民代表大会常务委员会负责解释。
指定主体实际经办的核对
-/
def check_f9422a839238_74 : Rule :=
  ⟨"本条例由", "南昌市人民代表大会常务委员会", "负责解释", .routine⟩
theorem rule_f9422a839238_74 (e : Evidence) :
    completed check_f9422a839238_74 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9422a839238_74.scope = .yes ∧
    e.identity check_f9422a839238_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9422a839238_74.office check_f9422a839238_74.task = .yes ∧
    e.recorded check_f9422a839238_74.office check_f9422a839238_74.task = .yes ∧ routeCheck check_f9422a839238_74.route e = .yes :=
  completed_iff check_f9422a839238_74 e
example : tests check_f9422a839238_74 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十二条（节选）　市人民代表大会专门委员会提出的法规案，需要委托起草的，由常务委员会主任会议决定。
指定主体作出决定的核对
-/
def check_3147a4f1ca12_12 : Rule :=
  ⟨"市人民代表大会专门委员会提出的法规案，需要委托起草的，由", "常务委员会主任会议", "决定", .decision⟩
theorem rule_3147a4f1ca12_12 (e : Evidence) :
    completed check_3147a4f1ca12_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_3147a4f1ca12_12.scope = .yes ∧
    e.identity check_3147a4f1ca12_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3147a4f1ca12_12.office check_3147a4f1ca12_12.task = .yes ∧
    e.recorded check_3147a4f1ca12_12.office check_3147a4f1ca12_12.task = .yes ∧ routeCheck check_3147a4f1ca12_12.route e = .yes :=
  completed_iff check_3147a4f1ca12_12 e
example : tests check_3147a4f1ca12_12 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
指定主体实际经办的核对
-/
def check_3147a4f1ca12_22 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，大会全体会议听取提案人的说明后，由", "各代表团", "进行审议", .routine⟩
theorem rule_3147a4f1ca12_22 (e : Evidence) :
    completed check_3147a4f1ca12_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_3147a4f1ca12_22.scope = .yes ∧
    e.identity check_3147a4f1ca12_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3147a4f1ca12_22.office check_3147a4f1ca12_22.task = .yes ∧
    e.recorded check_3147a4f1ca12_22.office check_3147a4f1ca12_22.task = .yes ∧ routeCheck check_3147a4f1ca12_22.route e = .yes :=
  completed_iff check_3147a4f1ca12_22 e
example : tests check_3147a4f1ca12_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，先由有关专门委员会进行审议，提出审议意见。
指定主体实际经办的核对
-/
def check_3147a4f1ca12_38 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，先由", "有关专门委员会", "进行审议，提出审议意见", .routine⟩
theorem rule_3147a4f1ca12_38 (e : Evidence) :
    completed check_3147a4f1ca12_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_3147a4f1ca12_38.scope = .yes ∧
    e.identity check_3147a4f1ca12_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3147a4f1ca12_38.office check_3147a4f1ca12_38.task = .yes ∧
    e.recorded check_3147a4f1ca12_38.office check_3147a4f1ca12_38.task = .yes ∧ routeCheck check_3147a4f1ca12_38.route e = .yes :=
  completed_iff check_3147a4f1ca12_38 e
example : tests check_3147a4f1ca12_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，解释权属于市人民代表大会常务委员会。
指定主体实际经办的核对
-/
def check_3147a4f1ca12_53 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规，解释权属于市人民代表大会常务委员会", .routine⟩
theorem rule_3147a4f1ca12_53 (e : Evidence) :
    completed check_3147a4f1ca12_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_3147a4f1ca12_53.scope = .yes ∧
    e.identity check_3147a4f1ca12_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3147a4f1ca12_53.office check_3147a4f1ca12_53.task = .yes ∧
    e.recorded check_3147a4f1ca12_53.office check_3147a4f1ca12_53.task = .yes ∧ routeCheck check_3147a4f1ca12_53.route e = .yes :=
  completed_iff check_3147a4f1ca12_53 e
example : tests check_3147a4f1ca12_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十四条（节选）　公共汽车电车客运线路由市人民政府实行线路专营权管理制度。
指定主体实际经办的核对
-/
def check_abe2e8cb0423_14 : Rule :=
  ⟨"公共汽车电车客运线路由", "市人民政府", "实行线路专营权管理制度", .routine⟩
theorem rule_abe2e8cb0423_14 (e : Evidence) :
    completed check_abe2e8cb0423_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_abe2e8cb0423_14.scope = .yes ∧
    e.identity check_abe2e8cb0423_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abe2e8cb0423_14.office check_abe2e8cb0423_14.task = .yes ∧
    e.recorded check_abe2e8cb0423_14.office check_abe2e8cb0423_14.task = .yes ∧ routeCheck check_abe2e8cb0423_14.route e = .yes :=
  completed_iff check_abe2e8cb0423_14 e
example : tests check_abe2e8cb0423_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四十五条（节选）　本条例具体应用中的问题，由市交通运输主管部门负责解释。
指定主体实际经办的核对
-/
def check_abe2e8cb0423_45 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市交通运输主管部门", "负责解释", .routine⟩
theorem rule_abe2e8cb0423_45 (e : Evidence) :
    completed check_abe2e8cb0423_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_abe2e8cb0423_45.scope = .yes ∧
    e.identity check_abe2e8cb0423_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abe2e8cb0423_45.office check_abe2e8cb0423_45.task = .yes ∧
    e.recorded check_abe2e8cb0423_45.office check_abe2e8cb0423_45.task = .yes ∧ routeCheck check_abe2e8cb0423_45.route e = .yes :=
  completed_iff check_abe2e8cb0423_45 e
example : tests check_abe2e8cb0423_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十三条（节选）　市交通运输主管部门对经营者的经营资质证书实行年审制度。
指定主体实际经办的核对
-/
def check_0f9b0e745a36_13 : Rule :=
  ⟨"市交通运输主管部门", "市交通运输主管部门", "对经营者的经营资质证书实行年审制度", .routine⟩
theorem rule_0f9b0e745a36_13 (e : Evidence) :
    completed check_0f9b0e745a36_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_0f9b0e745a36_13.scope = .yes ∧
    e.identity check_0f9b0e745a36_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0f9b0e745a36_13.office check_0f9b0e745a36_13.task = .yes ∧
    e.recorded check_0f9b0e745a36_13.office check_0f9b0e745a36_13.task = .yes ∧ routeCheck check_0f9b0e745a36_13.route e = .yes :=
  completed_iff check_0f9b0e745a36_13 e
example : tests check_0f9b0e745a36_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十六条（节选）　本规定具体应用中的问题，由市城市绿化主管部门负责解释。
指定主体实际经办的核对
-/
def check_a6ecceefda9d_46 : Rule :=
  ⟨"本规定具体应用中的问题，由", "市城市绿化主管部门", "负责解释", .routine⟩
theorem rule_a6ecceefda9d_46 (e : Evidence) :
    completed check_a6ecceefda9d_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_a6ecceefda9d_46.scope = .yes ∧
    e.identity check_a6ecceefda9d_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a6ecceefda9d_46.office check_a6ecceefda9d_46.task = .yes ∧
    e.recorded check_a6ecceefda9d_46.office check_a6ecceefda9d_46.task = .yes ∧ routeCheck check_a6ecceefda9d_46.route e = .yes :=
  completed_iff check_a6ecceefda9d_46 e
example : tests check_a6ecceefda9d_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第六条（节选）　市城市防洪规划，由市人民政府组织市水主管部门和其他有关部门根据本市实际，按照防御外洪和治理内涝并重的原则依法编制，纳入城市总体规划，并将市城市防洪规划范围向社会公布。
指定主体实际经办的核对
-/
def check_0baf3510cd0c_6 : Rule :=
  ⟨"市城市防洪规划，由", "市人民政府", "组织市水主管部门和其他有关部门根据本市实际，按照防御外洪和治理内涝并重的原则依法编制，纳入城市总体规划，并将市城市防洪规划范围向社会公布", .routine⟩
theorem rule_0baf3510cd0c_6 (e : Evidence) :
    completed check_0baf3510cd0c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_0baf3510cd0c_6.scope = .yes ∧
    e.identity check_0baf3510cd0c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0baf3510cd0c_6.office check_0baf3510cd0c_6.task = .yes ∧
    e.recorded check_0baf3510cd0c_6.office check_0baf3510cd0c_6.task = .yes ∧ routeCheck check_0baf3510cd0c_6.route e = .yes :=
  completed_iff check_0baf3510cd0c_6 e
example : tests check_0baf3510cd0c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第五十七条（节选）　本条例具体应用中的问题，由市水主管部门负责解释。
指定主体实际经办的核对
-/
def check_0baf3510cd0c_57 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市水主管部门", "负责解释", .routine⟩
theorem rule_0baf3510cd0c_57 (e : Evidence) :
    completed check_0baf3510cd0c_57 e = true ↔ e.sameMatter = true ∧ e.conditions check_0baf3510cd0c_57.scope = .yes ∧
    e.identity check_0baf3510cd0c_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0baf3510cd0c_57.office check_0baf3510cd0c_57.task = .yes ∧
    e.recorded check_0baf3510cd0c_57.office check_0baf3510cd0c_57.task = .yes ∧ routeCheck check_0baf3510cd0c_57.route e = .yes :=
  completed_iff check_0baf3510cd0c_57 e
example : tests check_0baf3510cd0c_57 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第七条（节选）　市、县（区）安全生产监督管理部门依法对本行政区域内安全生产工作实施综合监督管理，指导、协调和督促其他负有安全生产监督管理职责的部门履行安全生产监督管理职责。
指定主体实际经办的核对
-/
def check_4731334622b0_7 : Rule :=
  ⟨"市、县（区）安全生产监督管理部门", "市、县（区）安全生产监督管理部门", "依法对本行政区域内安全生产工作实施综合监督管理，指导、协调和督促其他负有安全生产监督管理职责的部门履行安全生产监督管理职责", .routine⟩
theorem rule_4731334622b0_7 (e : Evidence) :
    completed check_4731334622b0_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_4731334622b0_7.scope = .yes ∧
    e.identity check_4731334622b0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4731334622b0_7.office check_4731334622b0_7.task = .yes ∧
    e.recorded check_4731334622b0_7.office check_4731334622b0_7.task = .yes ∧ routeCheck check_4731334622b0_7.route e = .yes :=
  completed_iff check_4731334622b0_7 e
example : tests check_4731334622b0_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门的主要负责人对本辖区、本行业的安全生产管理工作承担主要责任，分管安全生产工作的负责人承担相应责任。
指定主体实际经办的核对
-/
def check_4731334622b0_30 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门的主要负责人", "市、县（区）人民政府及其有关部门的主要负责人", "对本辖区、本行业的安全生产管理工作承担主要责任，分管安全生产工作的负责人承担相应责任", .routine⟩
theorem rule_4731334622b0_30 (e : Evidence) :
    completed check_4731334622b0_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_4731334622b0_30.scope = .yes ∧
    e.identity check_4731334622b0_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4731334622b0_30.office check_4731334622b0_30.task = .yes ∧
    e.recorded check_4731334622b0_30.office check_4731334622b0_30.task = .yes ∧ routeCheck check_4731334622b0_30.route e = .yes :=
  completed_iff check_4731334622b0_30 e
example : tests check_4731334622b0_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十一条（节选）　安全生产监督管理部门和其他负有安全生产监督管理职责的部门对生产经营单位安全生产情况和安全生产责任制的落实情况进行监督检查。
指定主体实际经办的核对
-/
def check_4731334622b0_31 : Rule :=
  ⟨"安全生产监督管理部门和其他负有安全生产监督管理职责的部门", "安全生产监督管理部门和其他负有安全生产监督管理职责的部门", "对生产经营单位安全生产情况和安全生产责任制的落实情况进行监督检查", .routine⟩
theorem rule_4731334622b0_31 (e : Evidence) :
    completed check_4731334622b0_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_4731334622b0_31.scope = .yes ∧
    e.identity check_4731334622b0_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4731334622b0_31.office check_4731334622b0_31.task = .yes ∧
    e.recorded check_4731334622b0_31.office check_4731334622b0_31.task = .yes ∧ routeCheck check_4731334622b0_31.route e = .yes :=
  completed_iff check_4731334622b0_31 e
example : tests check_4731334622b0_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第五十条（节选）　本条例具体应用中的问题，由市民政主管部门负责解释。
指定主体实际经办的核对
-/
def check_0929beb286f5_50 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市民政主管部门", "负责解释", .routine⟩
theorem rule_0929beb286f5_50 (e : Evidence) :
    completed check_0929beb286f5_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_0929beb286f5_50.scope = .yes ∧
    e.identity check_0929beb286f5_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0929beb286f5_50.office check_0929beb286f5_50.task = .yes ∧
    e.recorded check_0929beb286f5_50.office check_0929beb286f5_50.task = .yes ∧ routeCheck check_0929beb286f5_50.route e = .yes :=
  completed_iff check_0929beb286f5_50 e
example : tests check_0929beb286f5_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第二十三条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
指定主体实际经办的核对
-/
def check_93f65d7999e0_23 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市人民政府", "负责解释", .routine⟩
theorem rule_93f65d7999e0_23 (e : Evidence) :
    completed check_93f65d7999e0_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_93f65d7999e0_23.scope = .yes ∧
    e.identity check_93f65d7999e0_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_93f65d7999e0_23.office check_93f65d7999e0_23.task = .yes ∧
    e.recorded check_93f65d7999e0_23.office check_93f65d7999e0_23.task = .yes ∧ routeCheck check_93f65d7999e0_23.route e = .yes :=
  completed_iff check_93f65d7999e0_23 e
example : tests check_93f65d7999e0_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十五条（节选）　见义勇为牺牲人员，符合革命烈士条件的，由民政部门按照国家有关规定报请批准为革命烈士。
指定主体实际经办的核对
-/
def check_9d688e19a9fb_25 : Rule :=
  ⟨"见义勇为牺牲人员，符合革命烈士条件的，由", "民政部门", "按照国家有关规定报请批准为革命烈士", .routine⟩
theorem rule_9d688e19a9fb_25 (e : Evidence) :
    completed check_9d688e19a9fb_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_9d688e19a9fb_25.scope = .yes ∧
    e.identity check_9d688e19a9fb_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9d688e19a9fb_25.office check_9d688e19a9fb_25.task = .yes ∧
    e.recorded check_9d688e19a9fb_25.office check_9d688e19a9fb_25.task = .yes ∧ routeCheck check_9d688e19a9fb_25.route e = .yes :=
  completed_iff check_9d688e19a9fb_25 e
example : tests check_9d688e19a9fb_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十七条（节选）　保护区内的经营服务网点，由市城市管理主管部门统一规划、合理布局。
指定主体实际经办的核对
-/
def check_69694ad9599f_17 : Rule :=
  ⟨"保护区内的经营服务网点，由", "市城市管理主管部门", "统一规划、合理布局", .routine⟩
theorem rule_69694ad9599f_17 (e : Evidence) :
    completed check_69694ad9599f_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_69694ad9599f_17.scope = .yes ∧
    e.identity check_69694ad9599f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_69694ad9599f_17.office check_69694ad9599f_17.task = .yes ∧
    e.recorded check_69694ad9599f_17.office check_69694ad9599f_17.task = .yes ∧ routeCheck check_69694ad9599f_17.route e = .yes :=
  completed_iff check_69694ad9599f_17 e
example : tests check_69694ad9599f_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十五条（节选）　本条例具体应用中的问题，由市城市管理主管部门负责解释。
指定主体实际经办的核对
-/
def check_69694ad9599f_25 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市城市管理主管部门", "负责解释", .routine⟩
theorem rule_69694ad9599f_25 (e : Evidence) :
    completed check_69694ad9599f_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_69694ad9599f_25.scope = .yes ∧
    e.identity check_69694ad9599f_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_69694ad9599f_25.office check_69694ad9599f_25.task = .yes ∧
    e.recorded check_69694ad9599f_25.office check_69694ad9599f_25.task = .yes ∧ routeCheck check_69694ad9599f_25.route e = .yes :=
  completed_iff check_69694ad9599f_25 e
example : tests check_69694ad9599f_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十六条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
指定主体实际经办的核对
-/
def check_7a9ee90f8115_26 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市人民政府", "负责解释", .routine⟩
theorem rule_7a9ee90f8115_26 (e : Evidence) :
    completed check_7a9ee90f8115_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_7a9ee90f8115_26.scope = .yes ∧
    e.identity check_7a9ee90f8115_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7a9ee90f8115_26.office check_7a9ee90f8115_26.task = .yes ∧
    e.recorded check_7a9ee90f8115_26.office check_7a9ee90f8115_26.task = .yes ∧ routeCheck check_7a9ee90f8115_26.route e = .yes :=
  completed_iff check_7a9ee90f8115_26 e
example : tests check_7a9ee90f8115_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十六条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
指定主体实际经办的核对
-/
def check_047e107cf487_56 : Rule :=
  ⟨"本条例具体应用中的问题，由", "市人民政府", "负责解释", .routine⟩
theorem rule_047e107cf487_56 (e : Evidence) :
    completed check_047e107cf487_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_047e107cf487_56.scope = .yes ∧
    e.identity check_047e107cf487_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_047e107cf487_56.office check_047e107cf487_56.task = .yes ∧
    e.recorded check_047e107cf487_56.office check_047e107cf487_56.task = .yes ∧ routeCheck check_047e107cf487_56.route e = .yes :=
  completed_iff check_047e107cf487_56 e
example : tests check_047e107cf487_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
