import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五条（节选）　市人民代表大会及其常务委员会的立法活动应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；（二）坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平；（三）坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，发展新质生产力，推动高质量发展，保障以中国式现代化全面推进中华民族伟大复兴；（四）符合宪法的规定、原则和精神，依照法定权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威，不同宪法、法律、行政法规和自治区地方性法规、自治条例、单行条例相抵触；（五）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_68191288a642_5 : Rule := ⟨.duty, "市人民代表大会及其常务委员会的立法活动应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家", "坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平", "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，发展新质生产力，推动高质量发展，保障以中国式现代化全面推进中华民族伟大复兴", "符合宪法的规定、原则和精神，依照法定权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威，不同宪法、法律、行政法规和自治区地方性法规、自治条例、单行条例相抵触", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_68191288a642_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_68191288a642_5.items[k]? = some s) (a : eligible e s) :
    review check_68191288a642_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_68191288a642_5 e k s h a
example : tests check_68191288a642_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第八条（节选）　建设单位应当承担下列建设项目扬尘污染防治责任：（一）将扬尘污染防治费用列入工程造价，在施工承包合同中明确数额和用途，并及时足额支付；（二）在施工承包合同中明确施工单位扬尘污染防治责任，监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监理责任；（三）负责已经取得使用权但暂时不能开工的建设用地裸露土地的扬尘污染防治。
清单义务适用
-/
def check_ae57c8ed8677_8 : Rule := ⟨.duty, "建设单位应当承担下列建设项目扬尘污染防治责任：", ["将扬尘污染防治费用列入工程造价，在施工承包合同中明确数额和用途，并及时足额支付", "在施工承包合同中明确施工单位扬尘污染防治责任，监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监理责任", "负责已经取得使用权但暂时不能开工的建设用地裸露土地的扬尘污染防治"]⟩
theorem rule_ae57c8ed8677_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_ae57c8ed8677_8.items[k]? = some s) (a : eligible e s) :
    review check_ae57c8ed8677_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ae57c8ed8677_8 e k s h a
example : tests check_ae57c8ed8677_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第九条（节选）　施工单位应当承担下列工程施工扬尘污染防治责任：（一）根据施工承包合同制定施工作业、运输等扬尘污染防治实施方案，报工程建设单位和有关监督管理部门备案，并具体实施；（二）制定重污染天气扬尘污染防治应对预案，根据所在地人民政府发布的重污染天气应对预案和预警等级，采取相应的应对措施；（三）施工现场应当明确扬尘污染防治管理人员，按日做好扬尘污染防治措施实施情况记录；（四）施工工地出入口附近应当设置标准的扬尘污染防治公示牌，公示扬尘污染防治措施，建设单位、施工单位、监理单位负责人及联系电话，监督管理部门及举报方式等信息，接受社会监督。
清单义务适用
-/
def check_ae57c8ed8677_9 : Rule := ⟨.duty, "施工单位应当承担下列工程施工扬尘污染防治责任：", ["根据施工承包合同制定施工作业、运输等扬尘污染防治实施方案，报工程建设单位和有关监督管理部门备案，并具体实施", "制定重污染天气扬尘污染防治应对预案，根据所在地人民政府发布的重污染天气应对预案和预警等级，采取相应的应对措施", "施工现场应当明确扬尘污染防治管理人员，按日做好扬尘污染防治措施实施情况记录", "施工工地出入口附近应当设置标准的扬尘污染防治公示牌，公示扬尘污染防治措施，建设单位、施工单位、监理单位负责人及联系电话，监督管理部门及举报方式等信息，接受社会监督"]⟩
theorem rule_ae57c8ed8677_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_ae57c8ed8677_9.items[k]? = some s) (a : eligible e s) :
    review check_ae57c8ed8677_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ae57c8ed8677_9 e k s h a
example : tests check_ae57c8ed8677_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十五条（节选）　物料堆放应当采取下列扬尘污染防治措施：（一）除生活垃圾填埋场、建筑垃圾消纳场、灰场、废石场、排土石场、排矸场、尾矿库等外，堆放场地地面应当硬化，并保持堆放区域和道路整洁；（二）贮存煤炭、煤灰、煤矸石、煤渣、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料应当密闭堆放，不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施；（三）堆放土方采取覆盖、固化、绿化等措施；（四）物料装卸作业频繁的，在密闭车间进行，不能密闭的，采取有效措施防治扬尘污染；（五）法律、法规规定的其他污染防治措施。
清单义务适用
-/
def check_ae57c8ed8677_15 : Rule := ⟨.duty, "物料堆放应当采取下列扬尘污染防治措施：", ["除生活垃圾填埋场、建筑垃圾消纳场、灰场、废石场、排土石场、排矸场、尾矿库等外，堆放场地地面应当硬化，并保持堆放区域和道路整洁", "贮存煤炭、煤灰、煤矸石、煤渣、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料应当密闭堆放，不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施", "堆放土方采取覆盖、固化、绿化等措施", "物料装卸作业频繁的，在密闭车间进行，不能密闭的，采取有效措施防治扬尘污染", "法律、法规规定的其他污染防治措施"]⟩
theorem rule_ae57c8ed8677_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ae57c8ed8677_15.items[k]? = some s) (a : eligible e s) :
    review check_ae57c8ed8677_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ae57c8ed8677_15 e k s h a
example : tests check_ae57c8ed8677_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十九条（节选）　矿山企业除采取本条例第十八条规定的措施外，还应当采取下列扬尘污染防治措施：（一）矿山尾矿应当采取分散放矿、喷洒固化剂、覆盖、洒水、绿化等措施；（二）废石等应当集中堆放，并采取喷淋、覆盖、绿化等措施；（三）外部运输道路应当硬化；（四）矿山地质环境治理施工应当采取有效措施防治扬尘污染；（五）法律、法规规定的其他污染防治措施。
清单义务适用
-/
def check_ae57c8ed8677_19 : Rule := ⟨.duty, "矿山企业除采取本条例第十八条规定的措施外，还应当采取下列扬尘污染防治措施：", ["矿山尾矿应当采取分散放矿、喷洒固化剂、覆盖、洒水、绿化等措施", "废石等应当集中堆放，并采取喷淋、覆盖、绿化等措施", "外部运输道路应当硬化", "矿山地质环境治理施工应当采取有效措施防治扬尘污染", "法律、法规规定的其他污染防治措施"]⟩
theorem rule_ae57c8ed8677_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_ae57c8ed8677_19.items[k]? = some s) (a : eligible e s) :
    review check_ae57c8ed8677_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ae57c8ed8677_19 e k s h a
example : tests check_ae57c8ed8677_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十一条（节选）　园林绿化作业应当采取下列扬尘污染防治措施：（一）栽植行道树所挖树穴不能及时栽植的，应当对作业土和树穴采取覆盖等措施；（二）弃土应当当日清运，不能清运的，应当采取覆盖措施；（三）行道树下的裸露地面应当覆盖或者绿化；（四）法律、法规规定的其他污染防治措施。
清单义务适用
-/
def check_ae57c8ed8677_21 : Rule := ⟨.duty, "园林绿化作业应当采取下列扬尘污染防治措施：", ["栽植行道树所挖树穴不能及时栽植的，应当对作业土和树穴采取覆盖等措施", "弃土应当当日清运，不能清运的，应当采取覆盖措施", "行道树下的裸露地面应当覆盖或者绿化", "法律、法规规定的其他污染防治措施"]⟩
theorem rule_ae57c8ed8677_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_ae57c8ed8677_21.items[k]? = some s) (a : eligible e s) :
    review check_ae57c8ed8677_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ae57c8ed8677_21 e k s h a
example : tests check_ae57c8ed8677_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第五条（节选）　市、旗县区精神文明建设委员会工作机构应当履行以下职责：（一）拟定文明行为促进工作相关规划和计划；（二）指导、协调、督促、考核文明行为促进工作；（三）督导相关单位受理并按照规定办理有关建议、投诉；（四）组织开展文明行为先进典型宣传、表彰活动；（五）开展其他有关文明行为促进工作。
清单义务适用
-/
def check_ca1911cce052_5 : Rule := ⟨.duty, "市、旗县区精神文明建设委员会工作机构应当履行以下职责：", ["拟定文明行为促进工作相关规划和计划", "指导、协调、督促、考核文明行为促进工作", "督导相关单位受理并按照规定办理有关建议、投诉", "组织开展文明行为先进典型宣传、表彰活动", "开展其他有关文明行为促进工作"]⟩
theorem rule_ca1911cce052_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_ca1911cce052_5.items[k]? = some s) (a : eligible e s) :
    review check_ca1911cce052_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ca1911cce052_5 e k s h a
example : tests check_ca1911cce052_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
