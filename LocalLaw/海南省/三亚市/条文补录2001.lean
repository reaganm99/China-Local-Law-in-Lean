import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第八条（节选）　建设单位对建设施工应当采取下列扬尘污染防治措施：（一）将防治扬尘污染的费用列入工程造价；（二）将施工现场扬尘污染防治措施列入招标文件；（三）在施工承包合同中明确施工单位扬尘污染防治责任，建立扬尘控制责任制度，并监督落实；（四）法律、法规和省、市人民政府规定的其他扬尘污染防治措施。
清单义务适用
-/
def check_b054d8ec9ad5_8 : Rule := ⟨.duty, "建设单位对建设施工应当采取下列扬尘污染防治措施：", ["将防治扬尘污染的费用列入工程造价", "将施工现场扬尘污染防治措施列入招标文件", "在施工承包合同中明确施工单位扬尘污染防治责任，建立扬尘控制责任制度，并监督落实", "法律、法规和省、市人民政府规定的其他扬尘污染防治措施"]⟩
theorem rule_b054d8ec9ad5_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_b054d8ec9ad5_8.items[k]? = some s) (a : eligible e s) :
    review check_b054d8ec9ad5_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b054d8ec9ad5_8 e k s h a
example : tests check_b054d8ec9ad5_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十五条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当符合下列扬尘污染防治要求：（一）保持车身干净，不得带泥上路；（二）采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶；（三）装卸物料应当采取密闭、喷淋或者遮挡等方式防治扬尘污染；（四）运输的物料应当卸载在指定的场所。
清单义务适用
-/
def check_b054d8ec9ad5_15 : Rule := ⟨.duty, "运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当符合下列扬尘污染防治要求：", ["保持车身干净，不得带泥上路", "采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶", "装卸物料应当采取密闭、喷淋或者遮挡等方式防治扬尘污染", "运输的物料应当卸载在指定的场所"]⟩
theorem rule_b054d8ec9ad5_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_b054d8ec9ad5_15.items[k]? = some s) (a : eligible e s) :
    review check_b054d8ec9ad5_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b054d8ec9ad5_15 e k s h a
example : tests check_b054d8ec9ad5_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第五条（节选）　市交通运输主管部门统筹负责本市行政区域内停车场规划、建设和管理工作，组织实施本条例，具体履行下列职责：（一）组织编制、调整、公布、实施停车场专项规划和年度建设计划；（二）负责市人民政府全额投资的公共停车场、临时停车场的建设和管理工作；（三）负责道路临时停车泊位的管理工作；（四）建立、管理停车场基础数据库和停车信息管理平台；（五）建立停车场建设单位、经营者和车辆停放者的信用管理制度；（六）指导停车场行业协会、企业及其从业人员开展自律和服务工作；（七）法律、法规规定的其他职责。
清单职责适用
-/
def check_1c2267857186_5 : Rule := ⟨.responsibility, "市交通运输主管部门统筹负责本市行政区域内停车场规划、建设和管理工作，组织实施本条例，具体履行下列职责：", ["组织编制、调整、公布、实施停车场专项规划和年度建设计划", "负责市人民政府全额投资的公共停车场、临时停车场的建设和管理工作", "负责道路临时停车泊位的管理工作", "建立、管理停车场基础数据库和停车信息管理平台", "建立停车场建设单位、经营者和车辆停放者的信用管理制度", "指导停车场行业协会、企业及其从业人员开展自律和服务工作", "法律、法规规定的其他职责"]⟩
theorem rule_1c2267857186_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c2267857186_5.items[k]? = some s) (a : eligible e s) :
    review check_1c2267857186_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_1c2267857186_5 e k s h a
example : tests check_1c2267857186_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第三十三条（节选）　道路临时停车泊位的经营者，应当遵守下列经营服务规范：（一）设置道路临时停车泊位公告牌，公告经营者基本信息、泊位数量、连续停放时限、停放时段、停放方向、停放车辆类型和监督投诉电话等信息；（二）遵守明码标价制度，按照有关规定公示收费信息；（三）保持停车设施设备正常运行和交通标志、标线准确清晰；（四）制定停车秩序巡查和监管制度；（五）通过技术手段实现道路临时停车泊位的智能化管理；（六）向停车信息管理平台实时上传停车泊位使用信息；（七）按照规定标准收取车辆停放服务费，并出具发票；（八）法律、法规规定的其他经营服务规范。
清单义务适用
-/
def check_1c2267857186_33 : Rule := ⟨.duty, "道路临时停车泊位的经营者，应当遵守下列经营服务规范：", ["设置道路临时停车泊位公告牌，公告经营者基本信息、泊位数量、连续停放时限、停放时段、停放方向、停放车辆类型和监督投诉电话等信息", "遵守明码标价制度，按照有关规定公示收费信息", "保持停车设施设备正常运行和交通标志、标线准确清晰", "制定停车秩序巡查和监管制度", "通过技术手段实现道路临时停车泊位的智能化管理", "向停车信息管理平台实时上传停车泊位使用信息", "按照规定标准收取车辆停放服务费，并出具发票", "法律、法规规定的其他经营服务规范"]⟩
theorem rule_1c2267857186_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c2267857186_33.items[k]? = some s) (a : eligible e s) :
    review check_1c2267857186_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1c2267857186_33 e k s h a
example : tests check_1c2267857186_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第十条（节选）　申请餐厨垃圾处置服务行政许可的企业，应当符合以下条件：（一）具备企业法人资格；（二）餐厨垃圾处置设施建设符合有关规划；（三）采用的技术、工艺符合国家有关标准；（四）拥有符合国家规定的专业技术人员；（五）有健全的工艺运行、设备管理、安全生产、环境监测与保护、计量统计、财务管理等方面的制度；（六）有可行的废液、废气、废渣处置技术方案；（七）有控制污染和突发事件的预案；（八）法律、法规和国家规定的其他条件。
清单义务适用
-/
def check_fcd175a53953_10 : Rule := ⟨.duty, "申请餐厨垃圾处置服务行政许可的企业，应当符合以下条件：", ["具备企业法人资格", "餐厨垃圾处置设施建设符合有关规划", "采用的技术、工艺符合国家有关标准", "拥有符合国家规定的专业技术人员", "有健全的工艺运行、设备管理、安全生产、环境监测与保护、计量统计、财务管理等方面的制度", "有可行的废液、废气、废渣处置技术方案", "有控制污染和突发事件的预案", "法律、法规和国家规定的其他条件"]⟩
theorem rule_fcd175a53953_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_fcd175a53953_10.items[k]? = some s) (a : eligible e s) :
    review check_fcd175a53953_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fcd175a53953_10 e k s h a
example : tests check_fcd175a53953_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第五条（节选）　市、区人民政府应当履行下列餐饮业油烟污染防治工作职责：（一）将餐饮业油烟污染防治纳入大气污染防治重点工作，制定餐饮业油烟污染防治目标和年度计划；（二）加大对餐饮业油烟污染防治的财政投入，将餐饮业油烟污染防治经费纳入本级财政预算；（三）建立生态环境、住房和城乡建设、综合行政执法、市场监督管理、自然资源和规划等部门参加的联席会议制度，及时协调、解决餐饮业油烟污染防治工作中的重大事项；（四）将餐饮业油烟污染防治工作纳入环境保护责任制考核，并向社会公开考核结果。
清单义务适用
-/
def check_314e030b4cd6_5 : Rule := ⟨.duty, "市、区人民政府应当履行下列餐饮业油烟污染防治工作职责：", ["将餐饮业油烟污染防治纳入大气污染防治重点工作，制定餐饮业油烟污染防治目标和年度计划", "加大对餐饮业油烟污染防治的财政投入，将餐饮业油烟污染防治经费纳入本级财政预算", "建立生态环境、住房和城乡建设、综合行政执法、市场监督管理、自然资源和规划等部门参加的联席会议制度，及时协调、解决餐饮业油烟污染防治工作中的重大事项", "将餐饮业油烟污染防治工作纳入环境保护责任制考核，并向社会公开考核结果"]⟩
theorem rule_314e030b4cd6_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_314e030b4cd6_5.items[k]? = some s) (a : eligible e s) :
    review check_314e030b4cd6_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_314e030b4cd6_5 e k s h a
example : tests check_314e030b4cd6_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
