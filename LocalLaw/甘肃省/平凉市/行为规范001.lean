import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
-/
/- 原文节选　第二十五条　公安机关应当建立养犬登记档案。 -/
def norm_30107d6f4044_25 : Norm := ⟨"公安机关", "建立养犬登记档案", .require⟩
theorem cases_30107d6f4044_25 : Cases norm_30107d6f4044_25 .aligned .opposed := obligation _ _

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
-/
/- 原文节选　第十条　建设单位应当将扬尘污染防治费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任和措施。 -/
def norm_73e2ce57868f_10 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任和措施", .require⟩
theorem cases_73e2ce57868f_10 : Cases norm_73e2ce57868f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　施工单位应当按照施工承包合同的约定，制定具体的扬尘污染防治实施方案，落实扬尘污染防治措施，并报送扬尘污染防治监督管理部门。 -/
def norm_73e2ce57868f_11 : Norm := ⟨"施工单位", "按照施工承包合同的约定，制定具体的扬尘污染防治实施方案，落实扬尘污染防治措施，并报送扬尘污染防治监督管理部门", .require⟩
theorem cases_73e2ce57868f_11 : Cases norm_73e2ce57868f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。 -/
def norm_73e2ce57868f_12 : Norm := ⟨"施工单位", "在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_73e2ce57868f_12 : Cases norm_73e2ce57868f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　道路养护管理及其他道路产权管理单位应当加强道路日常管护和清扫保洁，减少道路扬尘污染。 -/
def norm_73e2ce57868f_18 : Norm := ⟨"道路养护管理及其他道路产权管理单位", "加强道路日常管护和清扫保洁，减少道路扬尘污染", .require⟩
theorem cases_73e2ce57868f_18 : Cases norm_73e2ce57868f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　负有扬尘污染防治监督管理职责的部门应当建立巡查机制，依法对扬尘污染防治工作进行监督管理和现场检查。 -/
def norm_73e2ce57868f_26 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立巡查机制，依法对扬尘污染防治工作进行监督管理和现场检查", .require⟩
theorem cases_73e2ce57868f_26 : Cases norm_73e2ce57868f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境主管部门应当建立扬尘污染监测监控网络，综合分析研判扬尘污染状况，定期公布扬尘污染防治信息，依法确定重点区域和重点扬尘污染源单位，实施重点监管。 -/
def norm_73e2ce57868f_27 : Norm := ⟨"生态环境主管部门", "建立扬尘污染监测监控网络，综合分析研判扬尘污染状况，定期公布扬尘污染防治信息，依法确定重点区域和重点扬尘污染源单位，实施重点监管", .require⟩
theorem cases_73e2ce57868f_27 : Cases norm_73e2ce57868f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市生态环境主管部门及其派出机构和其他负有扬尘污染监督管理职责的部门应当公布举报电话、网络举报平台、电子邮箱等，保证举报渠道畅通。 -/
def norm_73e2ce57868f_28 : Norm := ⟨"市生态环境主管部门及其派出机构和其他负有扬尘污染监督管理职责的部门", "公布举报电话、网络举报平台、电子邮箱等，保证举报渠道畅通", .require⟩
theorem cases_73e2ce57868f_28 : Cases norm_73e2ce57868f_28 .aligned .opposed := obligation _ _

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
-/
/- 原文节选　第十二条　公安机关交通管理部门应当会同城市道路主管部门根据交通状况和停车需求，组织施划道路停车泊位。 -/
def norm_32af51031136_12 : Norm := ⟨"公安机关交通管理部门", "会同城市道路主管部门根据交通状况和停车需求，组织施划道路停车泊位", .require⟩
theorem cases_32af51031136_12 : Cases norm_32af51031136_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市公安机关交通管理部门应当制定并公布道路停车泊位编码规则，对停车泊位进行统一编码管理。 -/
def norm_32af51031136_14 : Norm := ⟨"市公安机关交通管理部门", "制定并公布道路停车泊位编码规则，对停车泊位进行统一编码管理", .require⟩
theorem cases_32af51031136_14 : Cases norm_32af51031136_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　停车设施经营者应当在消防部门的指导下划设消防通道禁停区域，并设置明显的消防通道标志标识，确保消防通道畅通。 -/
def norm_32af51031136_33 : Norm := ⟨"停车设施经营者", "在消防部门的指导下划设消防通道禁停区域，并设置明显的消防通道标志标识，确保消防通道畅通", .require⟩
theorem cases_32af51031136_33 : Cases norm_32af51031136_33 .aligned .opposed := obligation _ _

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
-/
/- 原文节选　第十九条　监理单位应当依照法律法规以及海绵城市技术标准和规范、工程监理合同等实施监理。 -/
def norm_472b7fc01d59_19 : Norm := ⟨"监理单位", "依照法律法规以及海绵城市技术标准和规范、工程监理合同等实施监理", .require⟩
theorem cases_472b7fc01d59_19 : Cases norm_472b7fc01d59_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施。 -/
def norm_472b7fc01d59_24 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施", .forbid⟩
theorem cases_472b7fc01d59_24 : Cases norm_472b7fc01d59_24 .opposed .aligned := prohibition _ _

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
-/
/- 原文节选　第二十四条　业主应当遵守管理规约，按照物业服务合同约定履行缴费义务。 -/
def norm_a9ee6ca36ba4_24 : Norm := ⟨"业主", "遵守管理规约，按照物业服务合同约定履行缴费义务", .require⟩
theorem cases_a9ee6ca36ba4_24 : Cases norm_a9ee6ca36ba4_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　业主和物业使用人应当遵循公序良俗、文明友善、平等和谐、公平合理、不损害公共利益和他人利益的原则，正确处理用水、排水、通行、通风、采光、管线铺设和建筑维修等方面的关系，履行物业附随的配合义务。 -/
def norm_a9ee6ca36ba4_30 : Norm := ⟨"业主和物业使用人", "遵循公序良俗、文明友善、平等和谐、公平合理、不损害公共利益和他人利益的原则，正确处理用水、排水、通行、通风、采光、管线铺设和建筑维修等方面的关系，履行物业附随的配合义务", .require⟩
theorem cases_a9ee6ca36ba4_30 : Cases norm_a9ee6ca36ba4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　业主应当交纳住宅专项维修资金。 -/
def norm_a9ee6ca36ba4_34 : Norm := ⟨"业主", "交纳住宅专项维修资金", .require⟩
theorem cases_a9ee6ca36ba4_34 : Cases norm_a9ee6ca36ba4_34 .aligned .opposed := obligation _ _

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
-/
/- 原文节选　第十三条　饮用水供水单位应当做好取水口和出水口的水质检测工作。 -/
def norm_a55d12502045_13 : Norm := ⟨"饮用水供水单位", "做好取水口和出水口的水质检测工作", .require⟩
theorem cases_a55d12502045_13 : Cases norm_a55d12502045_13 .aligned .opposed := obligation _ _

end LocalLaw.Duty
