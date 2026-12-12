import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第十五条（节选）　个人申请养犬初始登记时，应当提交下列材料：（一）居民身份证、户口簿等身份材料；（二）住（居）所相关材料；（三）犬只免疫证；（四）盲人饲养导盲犬、肢体重残的残疾人饲养扶助犬的，还应当提交残疾人证等材料；（五）法律、法规规定的其他材料。
清单义务适用
-/
def check_c99f1a381330_15 : Rule := ⟨.duty, "个人申请养犬初始登记时，应当提交下列材料：", ["居民身份证、户口簿等身份材料", "住（居）所相关材料", "犬只免疫证", "盲人饲养导盲犬、肢体重残的残疾人饲养扶助犬的，还应当提交残疾人证等材料", "法律、法规规定的其他材料"]⟩
theorem rule_c99f1a381330_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_c99f1a381330_15.items[k]? = some s) (a : eligible e s) :
    review check_c99f1a381330_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c99f1a381330_15 e k s h a
example : tests check_c99f1a381330_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十四条（节选）　施工单位应当采取以下扬尘污染防治措施：（一）城市建成区内的大型建设工程，应当在主要扬尘产生点安装视频监控系统，与有关部门监控系统联网，保持正常运行并至少保存三个月以上数据；（二）设置公示牌公示施工扬尘防治措施、负责人、投诉举报电话等信息；（三）按照标准、规范设置围挡，采取覆盖、硬化、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效措施防尘降尘；（四）及时分类清运建筑垃圾，暂时不能清运的应当采取覆盖、压实、临时绿化等防尘措施；（五）撤除遮挡防护网前，对建筑单体楼层内外采取降尘措施；（六）禁止在本市划定范围内现场搅拌混凝土和露天搅拌砂浆。
清单义务适用
-/
def check_0e8a7e200f7a_24 : Rule := ⟨.duty, "施工单位应当采取以下扬尘污染防治措施：", ["城市建成区内的大型建设工程，应当在主要扬尘产生点安装视频监控系统，与有关部门监控系统联网，保持正常运行并至少保存三个月以上数据", "设置公示牌公示施工扬尘防治措施、负责人、投诉举报电话等信息", "按照标准、规范设置围挡，采取覆盖、硬化、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效措施防尘降尘", "及时分类清运建筑垃圾，暂时不能清运的应当采取覆盖、压实、临时绿化等防尘措施", "撤除遮挡防护网前，对建筑单体楼层内外采取降尘措施", "禁止在本市划定范围内现场搅拌混凝土和露天搅拌砂浆"]⟩
theorem rule_0e8a7e200f7a_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_0e8a7e200f7a_24.items[k]? = some s) (a : eligible e s) :
    review check_0e8a7e200f7a_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0e8a7e200f7a_24 e k s h a
example : tests check_0e8a7e200f7a_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第五条（节选）　市、县（市、区）人民政府应当做好下列居家和社区养老服务工作：（一）纳入国民经济和社会发展规划，制定专项规划，统筹组织实施；（二）按标准配置养老服务设施；（三）建立工作协调机制，研究解决工作中遇到的重大问题；（四）建立完善相关的社会保障制度和投入保障机制；（五）纳入政府购买服务指导性目录并公开。
清单义务适用
-/
def check_640fdb30557a_5 : Rule := ⟨.duty, "市、县（市、区）人民政府应当做好下列居家和社区养老服务工作：", ["纳入国民经济和社会发展规划，制定专项规划，统筹组织实施", "按标准配置养老服务设施", "建立工作协调机制，研究解决工作中遇到的重大问题", "建立完善相关的社会保障制度和投入保障机制", "纳入政府购买服务指导性目录并公开"]⟩
theorem rule_640fdb30557a_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_5.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_5 e k s h a
example : tests check_640fdb30557a_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责组织落实辖区内居家和社区养老服务，应当做好下列工作：（一）制定本辖区年度工作计划并组织实施；（二）指导社区居民委员会、村民委员会开展养老服务；（三）指导督促养老服务组织、基层医疗卫生机构、志愿服务组织、企业事业单位以及其他社会组织依法开展养老服务；（四）运营、管理、维护养老服务设施；（五）配合有关部门单位完善养老服务网络，协助做好监督管理工作。
清单义务适用
-/
def check_640fdb30557a_6 : Rule := ⟨.duty, "乡镇人民政府、街道办事处负责组织落实辖区内居家和社区养老服务，应当做好下列工作：", ["制定本辖区年度工作计划并组织实施", "指导社区居民委员会、村民委员会开展养老服务", "指导督促养老服务组织、基层医疗卫生机构、志愿服务组织、企业事业单位以及其他社会组织依法开展养老服务", "运营、管理、维护养老服务设施", "配合有关部门单位完善养老服务网络，协助做好监督管理工作"]⟩
theorem rule_640fdb30557a_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_6.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_6 e k s h a
example : tests check_640fdb30557a_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第七条（节选）　民政部门是居家和社区养老服务工作的主管部门，负责统筹推进、督促指导和监督管理，并应当做好下列工作：（一）建立健全养老服务体系，制定居家和社区养老服务行业的相关标准、制度并组织实施；（二）指导协调老年人权益保障工作，推动落实老年人优待政策；（三）承担老年人福利和特殊困难老年人救助工作，制定养老服务补贴和优惠政策并组织实施；（四）健全完善养老服务质量评估、组织等级评定等制度，将养老服务情况纳入社会诚信建设体系；（五）指导养老服务人才队伍建设，组织开展养老服务活动；（六）会同有关部门单位建立健全养老服务协同监管机制，完善事中事后监管措施。
清单义务适用
-/
def check_640fdb30557a_7 : Rule := ⟨.duty, "民政部门是居家和社区养老服务工作的主管部门，负责统筹推进、督促指导和监督管理，并应当做好下列工作：", ["建立健全养老服务体系，制定居家和社区养老服务行业的相关标准、制度并组织实施", "指导协调老年人权益保障工作，推动落实老年人优待政策", "承担老年人福利和特殊困难老年人救助工作，制定养老服务补贴和优惠政策并组织实施", "健全完善养老服务质量评估、组织等级评定等制度，将养老服务情况纳入社会诚信建设体系", "指导养老服务人才队伍建设，组织开展养老服务活动", "会同有关部门单位建立健全养老服务协同监管机制，完善事中事后监管措施"]⟩
theorem rule_640fdb30557a_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_7.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_7 e k s h a
example : tests check_640fdb30557a_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第八条（节选）　卫生健康部门应当做好下列工作：（一）按照常住人口数量统筹医疗资源，建立健全基层医疗卫生服务网络；（二）完善家庭医生签约服务制度，加强家庭医生团队建设，逐步扩大重点人群签约服务覆盖面；（三）推动医疗卫生与养老服务融合发展；（四）指导督促基层医疗卫生机构为老年人提供基本医疗卫生服务。
清单义务适用
-/
def check_640fdb30557a_8 : Rule := ⟨.duty, "卫生健康部门应当做好下列工作：", ["按照常住人口数量统筹医疗资源，建立健全基层医疗卫生服务网络", "完善家庭医生签约服务制度，加强家庭医生团队建设，逐步扩大重点人群签约服务覆盖面", "推动医疗卫生与养老服务融合发展", "指导督促基层医疗卫生机构为老年人提供基本医疗卫生服务"]⟩
theorem rule_640fdb30557a_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_8.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_8 e k s h a
example : tests check_640fdb30557a_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第九条（节选）　医疗保障部门应当做好下列工作：（一）完善基本医疗保险报销制度；（二）将家庭病床、家庭巡诊等医疗费用逐步纳入基本医疗保险保障范围；（三）将符合条件的养老机构设置的医疗卫生机构，按照规定纳入基本医疗保险定点范围；（四）组织推行长期护理保险制度，完善定点管理措施，并逐步扩大保障范围。
清单义务适用
-/
def check_640fdb30557a_9 : Rule := ⟨.duty, "医疗保障部门应当做好下列工作：", ["完善基本医疗保险报销制度", "将家庭病床、家庭巡诊等医疗费用逐步纳入基本医疗保险保障范围", "将符合条件的养老机构设置的医疗卫生机构，按照规定纳入基本医疗保险定点范围", "组织推行长期护理保险制度，完善定点管理措施，并逐步扩大保障范围"]⟩
theorem rule_640fdb30557a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_9.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_9 e k s h a
example : tests check_640fdb30557a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十条（节选）　人力资源社会保障部门应当做好下列工作：（一）将养老服务人员技能培训纳入城乡就业培训体系，开展职业技能培训；（二）组织开展养老护理员等从业人员职业技能等级认定工作，纳入人才统计范围；（三）扩大养老保险覆盖面，逐步实现基本养老保险法定人员全覆盖，按时足额发放相关待遇；（四）对养老服务组织落实劳动合同、劳动报酬、社会保险、劳动用工等进行监督检查。
清单义务适用
-/
def check_640fdb30557a_10 : Rule := ⟨.duty, "人力资源社会保障部门应当做好下列工作：", ["将养老服务人员技能培训纳入城乡就业培训体系，开展职业技能培训", "组织开展养老护理员等从业人员职业技能等级认定工作，纳入人才统计范围", "扩大养老保险覆盖面，逐步实现基本养老保险法定人员全覆盖，按时足额发放相关待遇", "对养老服务组织落实劳动合同、劳动报酬、社会保险、劳动用工等进行监督检查"]⟩
theorem rule_640fdb30557a_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_10.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_10 e k s h a
example : tests check_640fdb30557a_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当向老年人提供下列基本公共服务：（一）为六十五周岁以上老年人提供能力综合评估，每年提供一次免费健康管理服务，建立健康档案；（二）推进落实八十周岁以上老年人高龄津贴制度；（三）对分散供养的特困老年人、符合条件的经济困难老年人给予适当生活补贴和护理补贴；（四）对纳入分散供养特困人员范围的高龄、失能、残疾老年人家庭实施适老化改造，有条件的县（市、区）可以扩大到城乡低保对象中的高龄、失能、留守、空巢、残疾和计划生育特殊家庭老年人；（五）为符合条件的经济困难失能老年人提供适当的免费居家养老服务，优先安排入住公办养老机构；（六）老年人就医时，在就诊、化验、检查、交费、取药、住院等方面优先；（七）国家、省和市规定的其他服务。
清单义务适用
-/
def check_640fdb30557a_23 : Rule := ⟨.duty, "市、县（市、区）人民政府应当向老年人提供下列基本公共服务：", ["为六十五周岁以上老年人提供能力综合评估，每年提供一次免费健康管理服务，建立健康档案", "推进落实八十周岁以上老年人高龄津贴制度", "对分散供养的特困老年人、符合条件的经济困难老年人给予适当生活补贴和护理补贴", "对纳入分散供养特困人员范围的高龄、失能、残疾老年人家庭实施适老化改造，有条件的县（市、区）可以扩大到城乡低保对象中的高龄、失能、留守、空巢、残疾和计划生育特殊家庭老年人", "为符合条件的经济困难失能老年人提供适当的免费居家养老服务，优先安排入住公办养老机构", "老年人就医时，在就诊、化验、检查、交费、取药、住院等方面优先", "国家、省和市规定的其他服务"]⟩
theorem rule_640fdb30557a_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_640fdb30557a_23.items[k]? = some s) (a : eligible e s) :
    review check_640fdb30557a_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_640fdb30557a_23 e k s h a
example : tests check_640fdb30557a_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十七条（节选）　城市管理等相关行政主管部门对户外广告设施和招牌进行监督管理时，可以采取下列措施：（一）要求有关单位和人员提供与监督事项有关的文件、资料，就监督事项涉及的相关问题作出解释或者说明；（二）进行现场勘验；（三）责令户外广告设施和招牌设置人履行日常管理、安全维护责任。
清单许可适用
-/
def check_95b86cd61084_27 : Rule := ⟨.option, "城市管理等相关行政主管部门对户外广告设施和招牌进行监督管理时，可以采取下列措施：", ["要求有关单位和人员提供与监督事项有关的文件、资料，就监督事项涉及的相关问题作出解释或者说明", "进行现场勘验", "责令户外广告设施和招牌设置人履行日常管理、安全维护责任"]⟩
theorem rule_95b86cd61084_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_95b86cd61084_27.items[k]? = some s) (a : eligible e s) :
    review check_95b86cd61084_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_95b86cd61084_27 e k s h a
example : tests check_95b86cd61084_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
