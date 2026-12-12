import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第三十六条（节选）　公共汽车客运经营企业聘用的从事公共汽车客运运营服务的驾驶员、乘务员，应当具备以下条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病或者病史；（三）无吸毒或者暴力犯罪记录。
清单义务适用
-/
def check_f610e5a9c0ba_36 : Rule := ⟨.duty, "公共汽车客运经营企业聘用的从事公共汽车客运运营服务的驾驶员、乘务员，应当具备以下条件：", ["具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病或者病史", "无吸毒或者暴力犯罪记录"]⟩
theorem rule_f610e5a9c0ba_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_f610e5a9c0ba_36.items[k]? = some s) (a : eligible e s) :
    review check_f610e5a9c0ba_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f610e5a9c0ba_36 e k s h a
example : tests check_f610e5a9c0ba_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十条（节选）　历史文化名城保护规划应当保护下列内容：（一）传统格局和历史风貌的完整性，文物古迹、历史建筑、历史环境要素、传统民居和非物质文化遗产；（二）大运河水利工程遗产、沿线物质文化遗产、聚落遗产、非物质文化遗产、生态和景观环境；（三）古园林、古牌坊、古井、古纤道、古码头、古桥梁、古树名木等历史环境要素与周边环境风貌；（四）传统标志性建筑物、构筑物，通过城市设计对其周边建筑高度、体量、形态和色彩等提出控制要求，整治周围环境，强化其独特的标识性。
清单义务适用
-/
def check_b939f66f4944_20 : Rule := ⟨.duty, "历史文化名城保护规划应当保护下列内容：", ["传统格局和历史风貌的完整性，文物古迹、历史建筑、历史环境要素、传统民居和非物质文化遗产", "大运河水利工程遗产、沿线物质文化遗产、聚落遗产、非物质文化遗产、生态和景观环境", "古园林、古牌坊、古井、古纤道、古码头、古桥梁、古树名木等历史环境要素与周边环境风貌", "传统标志性建筑物、构筑物，通过城市设计对其周边建筑高度、体量、形态和色彩等提出控制要求，整治周围环境，强化其独特的标识性"]⟩
theorem rule_b939f66f4944_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_b939f66f4944_20.items[k]? = some s) (a : eligible e s) :
    review check_b939f66f4944_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b939f66f4944_20 e k s h a
example : tests check_b939f66f4944_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十一条（节选）　历史城区保护规划应当保护下列内容：（一）由古运河、明运河和关河及内子城、外子城、罗城、新城组成的城垣形制；（二）大运河、关河、锁桥河以及其他市河的走向、宽度、驳岸、附属设施，滨水两侧按规划确定的建筑高度和界面；（三）由篦箕巷、西瀛里、青果巷、麻巷等长街和天井巷、正素巷、早科坊、杨柳巷等短巷组成的传统街巷肌理；（四）武青路—文笔塔、小东门桥—文笔塔、桃园路—文笔塔、天宁宝塔—红梅阁—文笔塔、南市河历史文化街区—青果巷历史文化街区—麻巷—天宁寺等视线通廊，沿线按规划确定的建筑高度和风貌。
清单义务适用
-/
def check_b939f66f4944_21 : Rule := ⟨.duty, "历史城区保护规划应当保护下列内容：", ["由古运河、明运河和关河及内子城、外子城、罗城、新城组成的城垣形制", "大运河、关河、锁桥河以及其他市河的走向、宽度、驳岸、附属设施，滨水两侧按规划确定的建筑高度和界面", "由篦箕巷、西瀛里、青果巷、麻巷等长街和天井巷、正素巷、早科坊、杨柳巷等短巷组成的传统街巷肌理", "武青路—文笔塔、小东门桥—文笔塔、桃园路—文笔塔、天宁宝塔—红梅阁—文笔塔、南市河历史文化街区—青果巷历史文化街区—麻巷—天宁寺等视线通廊，沿线按规划确定的建筑高度和风貌"]⟩
theorem rule_b939f66f4944_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_b939f66f4944_21.items[k]? = some s) (a : eligible e s) :
    review check_b939f66f4944_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b939f66f4944_21 e k s h a
example : tests check_b939f66f4944_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第五条（节选）　市、县级市（区）精神文明建设指导机构负责本行政区域内的文明行为促进工作，履行以下职责：（一）拟订文明行为促进工作规划和计划；（二）指导、协调、督促相关单位开展文明行为促进工作；（三）检查、评估、通报文明行为促进工作实施情况；（四）宣传、推广文明行为促进工作先进典型；（五）办理对文明行为促进工作的建议、投诉；（六）其他文明行为促进工作。
清单职责适用
-/
def check_7972025b1b45_5 : Rule := ⟨.responsibility, "市、县级市（区）精神文明建设指导机构负责本行政区域内的文明行为促进工作，履行以下职责：", ["拟订文明行为促进工作规划和计划", "指导、协调、督促相关单位开展文明行为促进工作", "检查、评估、通报文明行为促进工作实施情况", "宣传、推广文明行为促进工作先进典型", "办理对文明行为促进工作的建议、投诉", "其他文明行为促进工作"]⟩
theorem rule_7972025b1b45_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_7972025b1b45_5.items[k]? = some s) (a : eligible e s) :
    review check_7972025b1b45_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_7972025b1b45_5 e k s h a
example : tests check_7972025b1b45_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十条（节选）　电梯制造单位对电梯安全性能负责，并承担下列义务：（一）明确电梯主要部件的质量保证期限，在质量保证期限内出现质量问题的，予以免费修理或者更换；（二）向电梯使用单位提供电梯备品备件，明示备品备件的价格、质量保证期限和维修价格；（三）为电梯使用单位提供电梯安全运行必需的技术指导和服务，开展应急救援等专业技能培训，协助排除电梯故障；（四）对电梯安全运行情况进行跟踪调查和了解，对运行中存在的问题提出改进建议；（五）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知使用单位，并向特种设备安全监督管理部门报告；（六）法律、法规和安全技术规范规定的其他义务。
清单义务适用
-/
def check_31a59af7b458_10 : Rule := ⟨.duty, "电梯制造单位对电梯安全性能负责，并承担下列义务：", ["明确电梯主要部件的质量保证期限，在质量保证期限内出现质量问题的，予以免费修理或者更换", "向电梯使用单位提供电梯备品备件，明示备品备件的价格、质量保证期限和维修价格", "为电梯使用单位提供电梯安全运行必需的技术指导和服务，开展应急救援等专业技能培训，协助排除电梯故障", "对电梯安全运行情况进行跟踪调查和了解，对运行中存在的问题提出改进建议", "因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知使用单位，并向特种设备安全监督管理部门报告", "法律、法规和安全技术规范规定的其他义务"]⟩
theorem rule_31a59af7b458_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_31a59af7b458_10.items[k]? = some s) (a : eligible e s) :
    review check_31a59af7b458_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_31a59af7b458_10 e k s h a
example : tests check_31a59af7b458_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第二十九条（节选）　轨道交通经营单位应当向乘客提供下列运营服务和安全应急等信息：（一）在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价信息；（二）在站厅或者站台提供列车到达、间隔时间、方向提示、交通换乘、安全提示、无障碍出行等信息；（三）在列车车厢内提供轨道交通线网示意图、列车运行方向、到站、换乘、开关车门提示等信息；（四）首末班车时间调整、车站出入口封闭、设施设备故障、限流、甩站、封站、暂停运营等非正常运营信息。
清单义务适用
-/
def check_29712bb6cde3_29 : Rule := ⟨.duty, "轨道交通经营单位应当向乘客提供下列运营服务和安全应急等信息：", ["在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、交通换乘、安全提示、无障碍出行等信息", "在列车车厢内提供轨道交通线网示意图、列车运行方向、到站、换乘、开关车门提示等信息", "首末班车时间调整、车站出入口封闭、设施设备故障、限流、甩站、封站、暂停运营等非正常运营信息"]⟩
theorem rule_29712bb6cde3_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_29712bb6cde3_29.items[k]? = some s) (a : eligible e s) :
    review check_29712bb6cde3_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_29712bb6cde3_29 e k s h a
example : tests check_29712bb6cde3_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
