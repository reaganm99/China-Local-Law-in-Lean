import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
-/
/- 原文节选　第五十四条　自治州人民代表大会及其常务委员会应当加强各专门委员会和常务委员会工作机构的立法能力建设，并按照政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的要求，加强立法工作队伍建设，推进立法人才队伍的专业化。 -/
def norm_8d757626c2e2_54 : Norm := ⟨"自治州人民代表大会及其常务委员会", "加强各专门委员会和常务委员会工作机构的立法能力建设，并按照政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责的要求，加强立法工作队伍建设，推进立法人才队伍的专业化", .require⟩
theorem cases_8d757626c2e2_54 : Cases norm_8d757626c2e2_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息，介绍情况，回应关切。 -/
def norm_8d757626c2e2_55 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息，介绍情况，回应关切", .require⟩
theorem cases_8d757626c2e2_55 : Cases norm_8d757626c2e2_55 .aligned .opposed := obligation _ _

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
-/
/- 原文节选　第九条　州人民政府应当根据省人民政府下达的用水总量控制指标，制定市（县、行委）用水总量控制指标。 -/
def norm_0c97cf09bbbb_9 : Norm := ⟨"州人民政府", "根据省人民政府下达的用水总量控制指标，制定市（县、行委）用水总量控制指标", .require⟩
theorem cases_0c97cf09bbbb_9 : Cases norm_0c97cf09bbbb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　州人民政府应当根据省人民政府下达的用水效率控制指标，制定市（县、行委）用水效率控制指标。 -/
def norm_0c97cf09bbbb_14 : Norm := ⟨"州人民政府", "根据省人民政府下达的用水效率控制指标，制定市（县、行委）用水效率控制指标", .require⟩
theorem cases_0c97cf09bbbb_14 : Cases norm_0c97cf09bbbb_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　州人民政府生态环境部门应当按照水功能区对水质的要求和水体的自然净化能力，核定水域的纳污能力，提出该水域限制排污总量的意见，并将其作为控制污染物排放总量的依据。 -/
def norm_0c97cf09bbbb_20 : Norm := ⟨"州人民政府生态环境部门", "按照水功能区对水质的要求和水体的自然净化能力，核定水域的纳污能力，提出该水域限制排污总量的意见，并将其作为控制污染物排放总量的依据", .require⟩
theorem cases_0c97cf09bbbb_20 : Cases norm_0c97cf09bbbb_20 .aligned .opposed := obligation _ _

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
-/
/- 原文节选　第十五条　县级以上人民政府及其有关部门应当推进消防数据应用平台建设，将119智能接处警系统等智慧消防建设应用纳入平安海西、智慧城市等数字基础设施建设，为火灾防控、风险监测、预警评估、火灾扑救和应急救援提供技术支持。 -/
def norm_edf68f6de4a6_15 : Norm := ⟨"县级以上人民政府及其有关部门", "推进消防数据应用平台建设，将119智能接处警系统等智慧消防建设应用纳入平安海西、智慧城市等数字基础设施建设，为火灾防控、风险监测、预警评估、火灾扑救和应急救援提供技术支持", .require⟩
theorem cases_edf68f6de4a6_15 : Cases norm_edf68f6de4a6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级消防救援机构应当制定适应城市和社会发展需要的中长期消防装备发展规划，定期开展消防装备建设评估，并将评估结果上报本级人民政府。 -/
def norm_edf68f6de4a6_17 : Norm := ⟨"各级消防救援机构", "制定适应城市和社会发展需要的中长期消防装备发展规划，定期开展消防装备建设评估，并将评估结果上报本级人民政府", .require⟩
theorem cases_edf68f6de4a6_17 : Cases norm_edf68f6de4a6_17 .aligned .opposed := obligation _ _

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
-/
/- 原文节选　第三十六条　旅游经营者应当承担旅游安全主体责任，建立健全安全管理制度。 -/
def norm_4c63a627c2ee_36 : Norm := ⟨"旅游经营者", "承担旅游安全主体责任，建立健全安全管理制度", .require⟩
theorem cases_4c63a627c2ee_36 : Cases norm_4c63a627c2ee_36 .aligned .opposed := obligation _ _

end LocalLaw.Duty
