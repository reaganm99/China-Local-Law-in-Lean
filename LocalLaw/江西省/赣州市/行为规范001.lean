import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
-/
/- 原文节选　第六十四条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_f0f6c9e5c15a_64 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_f0f6c9e5c15a_64 : Cases norm_f0f6c9e5c15a_64 .aligned .opposed := obligation _ _

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
-/
/- 原文节选　第六条　村（居）民委员会应当加强对文明行为的宣传与引导，协助做好文明行为促进工作。 -/
def norm_f0eecf66679a_6 : Norm := ⟨"村（居）民委员会", "加强对文明行为的宣传与引导，协助做好文明行为促进工作", .require⟩
theorem cases_f0eecf66679a_6 : Cases norm_f0eecf66679a_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当爱党爱国爱社会主义，遵守法律、法规和规章制度，遵守社会公德、职业道德、家庭美德，提升个人品德，维护公序良俗。 -/
def norm_f0eecf66679a_8 : Norm := ⟨"公民", "爱党爱国爱社会主义，遵守法律、法规和规章制度，遵守社会公德、职业道德、家庭美德，提升个人品德，维护公序良俗", .require⟩
theorem cases_f0eecf66679a_8 : Cases norm_f0eecf66679a_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府及有关部门应当完善环境卫生、公共秩序、交通出行、文化体育、无障碍环境等公共服务设施，为单位和个人践行文明行为提供保障。 -/
def norm_f0eecf66679a_29 : Norm := ⟨"各级人民政府及有关部门", "完善环境卫生、公共秩序、交通出行、文化体育、无障碍环境等公共服务设施，为单位和个人践行文明行为提供保障", .require⟩
theorem cases_f0eecf66679a_29 : Cases norm_f0eecf66679a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　有关行政执法部门应当建立不文明行为举报、投诉、查处等工作机制，向社会公布受理举报、投诉的方式和途径。 -/
def norm_f0eecf66679a_36 : Norm := ⟨"有关行政执法部门", "建立不文明行为举报、投诉、查处等工作机制，向社会公布受理举报、投诉的方式和途径", .require⟩
theorem cases_f0eecf66679a_36 : Cases norm_f0eecf66679a_36 .aligned .opposed := obligation _ _

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
-/
/- 原文节选　第二十二条　县级人民政府文物主管部门应当与赣南客家围屋所有人、使用人或者管理人签订保护责任书，依法明确所有人、使用人或者管理人对赣南客家围屋保护的权利义务。 -/
def norm_c6344acd3aa4_22 : Norm := ⟨"县级人民政府文物主管部门", "与赣南客家围屋所有人、使用人或者管理人签订保护责任书，依法明确所有人、使用人或者管理人对赣南客家围屋保护的权利义务", .require⟩
theorem cases_c6344acd3aa4_22 : Cases norm_c6344acd3aa4_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当加强赣南客家围屋所在地的基础设施建设，完善道路、供水、排水、排污、电力、通信、垃圾收集等生活服务设施，优化生态环境。 -/
def norm_c6344acd3aa4_28 : Norm := ⟨"各级人民政府", "加强赣南客家围屋所在地的基础设施建设，完善道路、供水、排水、排污、电力、通信、垃圾收集等生活服务设施，优化生态环境", .require⟩
theorem cases_c6344acd3aa4_28 : Cases norm_c6344acd3aa4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当为纳入保护名录的赣南客家围屋保护提供奖补资金。 -/
def norm_c6344acd3aa4_36 : Norm := ⟨"市人民政府", "为纳入保护名录的赣南客家围屋保护提供奖补资金", .require⟩
theorem cases_c6344acd3aa4_36 : Cases norm_c6344acd3aa4_36 .aligned .opposed := obligation _ _

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
-/
/- 原文节选　第六条　赣南脐橙行业协会应当加强自律管理，提升服务能力，引导会员依法生产经营、参与病虫害统防统治，开展技术培训、技术交流、信息共享、品牌推介、行业诚信建设等活动，保护知识产权，维护品牌信誉，为赣南脐橙生产经营者提供服务。 -/
def norm_b5b0f644db03_6 : Norm := ⟨"赣南脐橙行业协会", "加强自律管理，提升服务能力，引导会员依法生产经营、参与病虫害统防统治，开展技术培训、技术交流、信息共享、品牌推介、行业诚信建设等活动，保护知识产权，维护品牌信誉，为赣南脐橙生产经营者提供服务", .require⟩
theorem cases_b5b0f644db03_6 : Cases norm_b5b0f644db03_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市果业管理机构应当每年根据脐橙生长状况和天气情况，及时向社会发布纽荷尔等中熟脐橙的最早采摘时间，引导赣南脐橙生产者科学合理采摘。 -/
def norm_b5b0f644db03_14 : Norm := ⟨"市果业管理机构", "每年根据脐橙生长状况和天气情况，及时向社会发布纽荷尔等中熟脐橙的最早采摘时间，引导赣南脐橙生产者科学合理采摘", .require⟩
theorem cases_b5b0f644db03_14 : Cases norm_b5b0f644db03_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农药经营者应当建立销售台账，如实记录销售农药的名称、规格、数量、生产企业、购买人、销售日期等内容。 -/
def norm_b5b0f644db03_22 : Norm := ⟨"农药经营者", "建立销售台账，如实记录销售农药的名称、规格、数量、生产企业、购买人、销售日期等内容", .require⟩
theorem cases_b5b0f644db03_22 : Cases norm_b5b0f644db03_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　赣州市赣南脐橙协会应当履行赣南脐橙地理标志证明商标注册人的义务，制定赣南脐橙地理标志证明商标管理规则，加强赣南脐橙地理标志证明商标授权许可使用管理。 -/
def norm_b5b0f644db03_25 : Norm := ⟨"赣州市赣南脐橙协会", "履行赣南脐橙地理标志证明商标注册人的义务，制定赣南脐橙地理标志证明商标管理规则，加强赣南脐橙地理标志证明商标授权许可使用管理", .require⟩
theorem cases_b5b0f644db03_25 : Cases norm_b5b0f644db03_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当加强和规范赣南脐橙赋码溯源体系建设，逐步实现赣南脐橙赋码管理全覆盖。 -/
def norm_b5b0f644db03_27 : Norm := ⟨"市人民政府", "加强和规范赣南脐橙赋码溯源体系建设，逐步实现赣南脐橙赋码管理全覆盖", .require⟩
theorem cases_b5b0f644db03_27 : Cases norm_b5b0f644db03_27 .aligned .opposed := obligation _ _

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
-/
/- 原文节选　第十条　各级人民政府及有关部门应当通过多种形式开展依法文明养犬、狂犬病防治宣传教育活动。 -/
def norm_49e04f2055dd_10 : Norm := ⟨"各级人民政府及有关部门", "通过多种形式开展依法文明养犬、狂犬病防治宣传教育活动", .require⟩
theorem cases_49e04f2055dd_10 : Cases norm_49e04f2055dd_10 .aligned .opposed := obligation _ _

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
-/
/- 原文节选　第八条　乡（镇）人民政府应当依据县（市、区）国土空间总体规划组织编制村庄规划，并报上一级人民政府审批。 -/
def norm_714b3f54f059_8 : Norm := ⟨"乡（镇）人民政府", "依据县（市、区）国土空间总体规划组织编制村庄规划，并报上一级人民政府审批", .require⟩
theorem cases_714b3f54f059_8 : Cases norm_714b3f54f059_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　乡（镇）人民政府和农村集体经济组织应当督促已集中安置或者经批准异地新建住房的村民将原宅基地交还农村集体经济组织。 -/
def norm_714b3f54f059_14 : Norm := ⟨"乡（镇）人民政府和农村集体经济组织", "督促已集中安置或者经批准异地新建住房的村民将原宅基地交还农村集体经济组织", .require⟩
theorem cases_714b3f54f059_14 : Cases norm_714b3f54f059_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　乡（镇）人民政府应当设立便民服务窗口，统一受理农村村民的建房申请，统一发放乡村建设规划许可证和农村宅基地批准书。 -/
def norm_714b3f54f059_20 : Norm := ⟨"乡（镇）人民政府", "设立便民服务窗口，统一受理农村村民的建房申请，统一发放乡村建设规划许可证和农村宅基地批准书", .require⟩
theorem cases_714b3f54f059_20 : Cases norm_714b3f54f059_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　乡（镇）人民政府应当建立动态巡查制度，定期派出工作人员会同村民委员会或者村民理事会到施工现场巡查监管，及时发现、制止和查处农村住房建设违法违规行为，并做好施工过程监管情况记录。 -/
def norm_714b3f54f059_30 : Norm := ⟨"乡（镇）人民政府", "建立动态巡查制度，定期派出工作人员会同村民委员会或者村民理事会到施工现场巡查监管，及时发现、制止和查处农村住房建设违法违规行为，并做好施工过程监管情况记录", .require⟩
theorem cases_714b3f54f059_30 : Cases norm_714b3f54f059_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　乡（镇）人民政府应当建立农村住房建设管理档案，实行一户一档。 -/
def norm_714b3f54f059_34 : Norm := ⟨"乡（镇）人民政府", "建立农村住房建设管理档案，实行一户一档", .require⟩
theorem cases_714b3f54f059_34 : Cases norm_714b3f54f059_34 .aligned .opposed := obligation _ _

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
-/
/- 原文节选　第十八条　任何单位和个人不得将废弃机动车在城市道路、广场、公共停车场等公共场所停放。 -/
def norm_c3134cfab60c_18 : Norm := ⟨"任何单位和个人", "将废弃机动车在城市道路、广场、公共停车场等公共场所停放", .forbid⟩
theorem cases_c3134cfab60c_18 : Cases norm_c3134cfab60c_18 .opposed .aligned := prohibition _ _

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
-/
/- 原文节选　第六条　县级以上人民政府应当引导、支持社会力量和社会资本参与城市管理，推动市政公用设施建设和维护、园林绿化养护、环境卫生等城市管理社会化和公共服务市场化。 -/
def norm_cbe634df6daf_6 : Norm := ⟨"县级以上人民政府", "引导、支持社会力量和社会资本参与城市管理，推动市政公用设施建设和维护、园林绿化养护、环境卫生等城市管理社会化和公共服务市场化", .require⟩
theorem cases_cbe634df6daf_6 : Cases norm_cbe634df6daf_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市管理部门应当依法公开职责范围、执法依据、执法程序、监督方式以及其他有关行政执法信息，接受社会监督。 -/
def norm_cbe634df6daf_7 : Norm := ⟨"城市管理部门", "依法公开职责范围、执法依据、执法程序、监督方式以及其他有关行政执法信息，接受社会监督", .require⟩
theorem cases_cbe634df6daf_7 : Cases norm_cbe634df6daf_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当开展城市文明宣传教育，弘扬社会公德，提升公民文明素质和城市文明程度。 -/
def norm_cbe634df6daf_8 : Norm := ⟨"各级人民政府及有关部门", "开展城市文明宣传教育，弘扬社会公德，提升公民文明素质和城市文明程度", .require⟩
theorem cases_cbe634df6daf_8 : Cases norm_cbe634df6daf_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市管理主管部门应当加强城市道路及周边区域的日常管理巡查。 -/
def norm_cbe634df6daf_25 : Norm := ⟨"城市管理主管部门", "加强城市道路及周边区域的日常管理巡查", .require⟩
theorem cases_cbe634df6daf_25 : Cases norm_cbe634df6daf_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城区餐饮服务业经营者应当使用天然气、液化石油气、电等清洁能源，安装油烟、废气净化等设施并保持正常使用，使污染物达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_cbe634df6daf_37 : Norm := ⟨"城区餐饮服务业经营者", "使用天然气、液化石油气、电等清洁能源，安装油烟、废气净化等设施并保持正常使用，使污染物达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_cbe634df6daf_37 : Cases norm_cbe634df6daf_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当根据城市发展的需要配套建设城市公共停车场所，建立城市公共停车信息系统，并向社会实时公布停车信息。 -/
def norm_cbe634df6daf_45 : Norm := ⟨"县级以上人民政府", "根据城市发展的需要配套建设城市公共停车场所，建立城市公共停车信息系统，并向社会实时公布停车信息", .require⟩
theorem cases_cbe634df6daf_45 : Cases norm_cbe634df6daf_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　城市管理主管部门应当建立和完善执法巡查机制，及时发现、制止和查处城市管理违法行为。 -/
def norm_cbe634df6daf_50 : Norm := ⟨"城市管理主管部门", "建立和完善执法巡查机制，及时发现、制止和查处城市管理违法行为", .require⟩
theorem cases_cbe634df6daf_50 : Cases norm_cbe634df6daf_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　城市管理行政执法人员应当经培训考试合格取得行政执法资格后，方可从事行政执法工作。 -/
def norm_cbe634df6daf_53 : Norm := ⟨"城市管理行政执法人员", "经培训考试合格取得行政执法资格后，方可从事行政执法工作", .require⟩
theorem cases_cbe634df6daf_53 : Cases norm_cbe634df6daf_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当为城市管理主管部门设立必要的办公场所，将城市管理所需经费列入本级财政预算。 -/
def norm_cbe634df6daf_55 : Norm := ⟨"县级以上人民政府", "为城市管理主管部门设立必要的办公场所，将城市管理所需经费列入本级财政预算", .require⟩
theorem cases_cbe634df6daf_55 : Cases norm_cbe634df6daf_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当建立数字化城市管理平台，综合运用物联网、云计算、大数据等现代信息技术，与其他相关领域公共数据信息互联互通、开放共享，构建智慧城市。 -/
def norm_cbe634df6daf_56 : Norm := ⟨"县级以上人民政府", "建立数字化城市管理平台，综合运用物联网、云计算、大数据等现代信息技术，与其他相关领域公共数据信息互联互通、开放共享，构建智慧城市", .require⟩
theorem cases_cbe634df6daf_56 : Cases norm_cbe634df6daf_56 .aligned .opposed := obligation _ _

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
-/
/- 原文节选　第三条　县级以上人民政府应当加强城市道路建设与管理，规范城市道路车辆通行管理。 -/
def norm_ea365291c51e_3 : Norm := ⟨"县级以上人民政府", "加强城市道路建设与管理，规范城市道路车辆通行管理", .require⟩
theorem cases_ea365291c51e_3 : Cases norm_ea365291c51e_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当加强智慧交通建设，推进城市智慧交通平台建设，实现基础路网、实时路况、地面公共交通、停车场所等信息资源共享。 -/
def norm_ea365291c51e_4 : Norm := ⟨"县级以上人民政府", "加强智慧交通建设，推进城市智慧交通平台建设，实现基础路网、实时路况、地面公共交通、停车场所等信息资源共享", .require⟩
theorem cases_ea365291c51e_4 : Cases norm_ea365291c51e_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及相关单位应当加强道路交通安全法律法规的宣传教育。 -/
def norm_ea365291c51e_6 : Norm := ⟨"县级以上人民政府及相关单位", "加强道路交通安全法律法规的宣传教育", .require⟩
theorem cases_ea365291c51e_6 : Cases norm_ea365291c51e_6 .aligned .opposed := obligation _ _

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
-/
/- 原文节选　第七条　企业事业单位和其他生产经营者应当采取有效措施防止、减少生产经营等活动造成的扬尘污染，对污染所造成的损害依法承担责任。 -/
def norm_7c48223a669e_7 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施防止、减少生产经营等活动造成的扬尘污染，对污染所造成的损害依法承担责任", .require⟩
theorem cases_7c48223a669e_7 : Cases norm_7c48223a669e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府生态环境主管部门及其派出机构应当将扬尘污染纳入大气环境质量监测网络，加强对扬尘污染的监控，定期发布扬尘污染信息，与其他主管部门之间实行监测网络和监测信息共享。 -/
def norm_7c48223a669e_25 : Norm := ⟨"市人民政府生态环境主管部门及其派出机构", "将扬尘污染纳入大气环境质量监测网络，加强对扬尘污染的监控，定期发布扬尘污染信息，与其他主管部门之间实行监测网络和监测信息共享", .require⟩
theorem cases_7c48223a669e_25 : Cases norm_7c48223a669e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　负有扬尘污染防治监督管理职责的部门应当建立定期巡查机制，依法对扬尘污染防治工作实施监督管理和现场检查。 -/
def norm_7c48223a669e_26 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立定期巡查机制，依法对扬尘污染防治工作实施监督管理和现场检查", .require⟩
theorem cases_7c48223a669e_26 : Cases norm_7c48223a669e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　负有扬尘污染防治监督管理职责的部门应当依法及时公开扬尘污染防治信息，完善公众参与程序，为公民、法人和其他组织参与和监督扬尘污染防治提供便利。 -/
def norm_7c48223a669e_29 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法及时公开扬尘污染防治信息，完善公众参与程序，为公民、法人和其他组织参与和监督扬尘污染防治提供便利", .require⟩
theorem cases_7c48223a669e_29 : Cases norm_7c48223a669e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　负有扬尘污染防治监督管理职责的部门应当将扬尘控制措施落实不到位、造成扬尘污染的单位的违法信息录入公共信用信息平台，并向社会公布。 -/
def norm_7c48223a669e_30 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "将扬尘控制措施落实不到位、造成扬尘污染的单位的违法信息录入公共信用信息平台，并向社会公布", .require⟩
theorem cases_7c48223a669e_30 : Cases norm_7c48223a669e_30 .aligned .opposed := obligation _ _

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
-/
/- 原文节选　第七条　各级人民政府及其有关部门应当加强水土保持宣传和教育工作，普及水土保持科学知识，增强公众的水土保持意识。 -/
def norm_184970c0b804_7 : Norm := ⟨"各级人民政府及其有关部门", "加强水土保持宣传和教育工作，普及水土保持科学知识，增强公众的水土保持意识", .require⟩
theorem cases_184970c0b804_7 : Cases norm_184970c0b804_7 .aligned .opposed := obligation _ _

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
-/
/- 原文节选　第十二条　燃气经营者应当与用户签订供气合同，明确双方的权利和义务，不向未签订合同的用户提供燃气。 -/
def norm_0193af348d4b_12 : Norm := ⟨"燃气经营者", "与用户签订供气合同，明确双方的权利和义务，不向未签订合同的用户提供燃气", .require⟩
theorem cases_0193af348d4b_12 : Cases norm_0193af348d4b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　瓶装燃气经营者应当与送气服务人员签订合同，并将已签订合同的送气服务人员基本信息报送所在地人民政府燃气主管部门。 -/
def norm_0193af348d4b_20 : Norm := ⟨"瓶装燃气经营者", "与送气服务人员签订合同，并将已签订合同的送气服务人员基本信息报送所在地人民政府燃气主管部门", .require⟩
theorem cases_0193af348d4b_20 : Cases norm_0193af348d4b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　燃气经营者应当履行对燃气用户安全检查和服务的义务，对用户燃气设施和安全用气情况每年至少检查一次，并做好记录。 -/
def norm_0193af348d4b_25 : Norm := ⟨"燃气经营者", "履行对燃气用户安全检查和服务的义务，对用户燃气设施和安全用气情况每年至少检查一次，并做好记录", .require⟩
theorem cases_0193af348d4b_25 : Cases norm_0193af348d4b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　燃气经营者应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离、燃气泄漏报警系统等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_0193af348d4b_26 : Norm := ⟨"燃气经营者", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离、燃气泄漏报警系统等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_0193af348d4b_26 : Cases norm_0193af348d4b_26 .aligned .opposed := obligation _ _

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
-/
/- 原文节选　第八条　医疗机构应当加强临床用血管理，推进临床科学合理用血，保护血液资源，保障临床用血安全和医疗质量。 -/
def norm_393ad164f86e_8 : Norm := ⟨"医疗机构", "加强临床用血管理，推进临床科学合理用血，保护血液资源，保障临床用血安全和医疗质量", .require⟩
theorem cases_393ad164f86e_8 : Cases norm_393ad164f86e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府卫生健康主管部门应当根据省年度献血计划和本市实际，拟定年度献血方案，报市人民政府批准后执行。 -/
def norm_393ad164f86e_9 : Norm := ⟨"市人民政府卫生健康主管部门", "根据省年度献血计划和本市实际，拟定年度献血方案，报市人民政府批准后执行", .require⟩
theorem cases_393ad164f86e_9 : Cases norm_393ad164f86e_9 .aligned .opposed := obligation _ _

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
-/
/- 原文节选　第五条　各级人民政府及平安建设责任单位应当坚持和发展新时代“枫桥经验”，建立健全单位联村、干部联户、法治联基的“寻乌模式”等基层社会治理机制，促进矛盾纠纷多元化解资源向基层倾斜。 -/
def norm_12aaa2da370d_5 : Norm := ⟨"各级人民政府及平安建设责任单位", "坚持和发展新时代“枫桥经验”，建立健全单位联村、干部联户、法治联基的“寻乌模式”等基层社会治理机制，促进矛盾纠纷多元化解资源向基层倾斜", .require⟩
theorem cases_12aaa2da370d_5 : Cases norm_12aaa2da370d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　司法行政部门应当建立健全非诉讼矛盾纠纷化解方式之间的衔接机制，指导非诉讼矛盾纠纷化解方式中的调解工作，促进各类调解之间的衔接联动，完善行政复议、行政裁决等工作机制，推动法律服务机构和法律工作者、法律志愿者共同参与矛盾纠纷预防、排查和化解工作。 -/
def norm_12aaa2da370d_6 : Norm := ⟨"司法行政部门", "建立健全非诉讼矛盾纠纷化解方式之间的衔接机制，指导非诉讼矛盾纠纷化解方式中的调解工作，促进各类调解之间的衔接联动，完善行政复议、行政裁决等工作机制，推动法律服务机构和法律工作者、法律志愿者共同参与矛盾纠纷预防、排查和化解工作", .require⟩
theorem cases_12aaa2da370d_6 : Cases norm_12aaa2da370d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府及有关部门应当依法及时、准确公开信息。 -/
def norm_12aaa2da370d_13 : Norm := ⟨"各级人民政府及有关部门", "依法及时、准确公开信息", .require⟩
theorem cases_12aaa2da370d_13 : Cases norm_12aaa2da370d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府及有关部门应当对重点领域、重点类型案件进行分析研判，通过行政复议意见书、行政执法监督建议书等形式，依法纠正违法或者不当的行政执法行为，预防和减少矛盾纠纷的产生。 -/
def norm_12aaa2da370d_15 : Norm := ⟨"各级人民政府及有关部门", "对重点领域、重点类型案件进行分析研判，通过行政复议意见书、行政执法监督建议书等形式，依法纠正违法或者不当的行政执法行为，预防和减少矛盾纠纷的产生", .require⟩
theorem cases_12aaa2da370d_15 : Cases norm_12aaa2da370d_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　司法行政部门应当加强人民调解员队伍建设，建立健全选聘、培训、考评、奖惩及退出机制，不断提升人民调解员专业服务能力。 -/
def norm_12aaa2da370d_43 : Norm := ⟨"司法行政部门", "加强人民调解员队伍建设，建立健全选聘、培训、考评、奖惩及退出机制，不断提升人民调解员专业服务能力", .require⟩
theorem cases_12aaa2da370d_43 : Cases norm_12aaa2da370d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　司法行政部门应当会同有关部门将人民调解员纳入社会工作专业人才培养和职业水平评价体系。 -/
def norm_12aaa2da370d_44 : Norm := ⟨"司法行政部门", "会同有关部门将人民调解员纳入社会工作专业人才培养和职业水平评价体系", .require⟩
theorem cases_12aaa2da370d_44 : Cases norm_12aaa2da370d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当将矛盾纠纷多元化解工作经费、人民调解委员会补助经费、人民调解员补贴经费、劳动人事争议仲裁工作经费、农村土地承包经营纠纷仲裁工作经费等列入财政预算。 -/
def norm_12aaa2da370d_46 : Norm := ⟨"各级人民政府", "将矛盾纠纷多元化解工作经费、人民调解委员会补助经费、人民调解员补贴经费、劳动人事争议仲裁工作经费、农村土地承包经营纠纷仲裁工作经费等列入财政预算", .require⟩
theorem cases_12aaa2da370d_46 : Cases norm_12aaa2da370d_46 .aligned .opposed := obligation _ _

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
-/
/- 原文节选　第十一条　市人民政府应当设立自然科学基金，聚焦有色金属、生物医药、脐橙、油茶、毛竹等，支持开展基础研究和应用基础研究。 -/
def norm_ebc53005dcdc_11 : Norm := ⟨"市人民政府", "设立自然科学基金，聚焦有色金属、生物医药、脐橙、油茶、毛竹等，支持开展基础研究和应用基础研究", .require⟩
theorem cases_ebc53005dcdc_11 : Cases norm_ebc53005dcdc_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立健全科技人才的培养、使用、流动、评价、激励、保障机制，重点支持战略科学家、科技领军人才和大国工匠、高层次专业技术人才、高技能人才等人才队伍建设。 -/
def norm_ebc53005dcdc_22 : Norm := ⟨"市人民政府", "建立健全科技人才的培养、使用、流动、评价、激励、保障机制，重点支持战略科学家、科技领军人才和大国工匠、高层次专业技术人才、高技能人才等人才队伍建设", .require⟩
theorem cases_ebc53005dcdc_22 : Cases norm_ebc53005dcdc_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立科技创新专家咨询制度，成立由科技、产业、投资、法律、知识产权等领域专家组成的科技创新决策咨询委员会，开展科技创新重大战略问题研究和决策咨询。 -/
def norm_ebc53005dcdc_30 : Norm := ⟨"市人民政府", "建立科技创新专家咨询制度，成立由科技、产业、投资、法律、知识产权等领域专家组成的科技创新决策咨询委员会，开展科技创新重大战略问题研究和决策咨询", .require⟩
theorem cases_ebc53005dcdc_30 : Cases norm_ebc53005dcdc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当按照国家和省有关规定，对在科技创新活动中取得重大成果或者做出突出贡献的单位和个人给予奖励。 -/
def norm_ebc53005dcdc_32 : Norm := ⟨"市人民政府", "按照国家和省有关规定，对在科技创新活动中取得重大成果或者做出突出贡献的单位和个人给予奖励", .require⟩
theorem cases_ebc53005dcdc_32 : Cases norm_ebc53005dcdc_32 .aligned .opposed := obligation _ _

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
-/
/- 原文节选　第九条　各级人民政府及有关部门应当加强饮用水水源保护宣传教育，增强公众对饮用水水源的保护意识。 -/
def norm_a65a7667c67c_9 : Norm := ⟨"各级人民政府及有关部门", "加强饮用水水源保护宣传教育，增强公众对饮用水水源的保护意识", .require⟩
theorem cases_a65a7667c67c_9 : Cases norm_a65a7667c67c_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　单一水源供水城市的人民政府应当建设应急饮用水水源或者备用饮用水水源。 -/
def norm_a65a7667c67c_21 : Norm := ⟨"单一水源供水城市的人民政府", "建设应急饮用水水源或者备用饮用水水源", .require⟩
theorem cases_a65a7667c67c_21 : Cases norm_a65a7667c67c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当在饮用水水源保护区、准保护区内，统筹规划建设工业和生活污水收集管网、污水集中处理设施，以及垃圾收集点、转运站。 -/
def norm_a65a7667c67c_22 : Norm := ⟨"各级人民政府", "在饮用水水源保护区、准保护区内，统筹规划建设工业和生活污水收集管网、污水集中处理设施，以及垃圾收集点、转运站", .require⟩
theorem cases_a65a7667c67c_22 : Cases norm_a65a7667c67c_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
