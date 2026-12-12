import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_61756dabb70e_2 : Domain := ⟨"安徽省", "池州市", "优化营商环境工作", false⟩
def check_61756dabb70e_2 := route domain_61756dabb70e_2
theorem rule_61756dabb70e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61756dabb70e_2 p c fact other = .included ↔ territory domain_61756dabb70e_2 p c ∧
    fact domain_61756dabb70e_2.subject = .yes ∧ (domain_61756dabb70e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61756dabb70e_2 p c fact other
example : check_61756dabb70e_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_61756dabb70e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61756dabb70e_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。」
-/
def domain_d5f2004d02a6_2 : Domain := ⟨"安徽省", "池州市", "住宅小区物业管理活动及其监督管理", false⟩
def check_d5f2004d02a6_2 := route domain_d5f2004d02a6_2
theorem rule_d5f2004d02a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5f2004d02a6_2 p c fact other = .included ↔ territory domain_d5f2004d02a6_2 p c ∧
    fact domain_d5f2004d02a6_2.subject = .yes ∧ (domain_d5f2004d02a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5f2004d02a6_2 p c fact other
example : check_d5f2004d02a6_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_d5f2004d02a6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5f2004d02a6_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第五条　市和县、区人民政府住房和城乡建设主管部门负责物业管理活动的监督管理工作，与有关行政管理部门建立工作联动机制，履行下列职责：
（一）拟定、制定和宣传物业管理活动的有关政策措施，指导依法开展物业管理有关工作；
（二）依职权组织制定物业服务质量标准和技术规范；
（三）指导、监督和管理物业管理招投标活动，指导和规范物业管理市场行为，协调处理物业管理纠纷与投诉；
（四）管理建筑物及其附属设施的维修资金（以下简称专项维修资金），监督专项维修资金的使用；
（五）加强对物业服务企业规范经营的常态管理，建立物业服务质量评价机制；
（六）建立健全物业管理诚信档案制度，健全行业信用体系；
（七）建立物业管理信息化系统；
（八）监督建设单位履行建筑工程质量保修责任；
（九）负责物业服务合同、管理规约、物业承接查验、业主大会以及业主委员会有关材料备案和物业配套用房核验工作；
（十）组织开展物业管理业务培训；
（十一）法律、法规规定的其他职责。
分项义务 · 「市和县、区人民政府住房和城乡建设主管部门负责物业管理活动的监督管理工作，与有关行政管理部门建立工作联动机制，履行下列职责：」
-/
def check_d5f2004d02a6_5 := review .obligation 11
theorem rule_d5f2004d02a6_5 (xs : List Item) :
    check_d5f2004d02a6_5 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_d5f2004d02a6_5 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_d5f2004d02a6_5 (List.replicate 11 .yes) = .clear := by decide
example : check_d5f2004d02a6_5 (List.replicate 11 .unknown) = .pending := by decide
example : check_d5f2004d02a6_5 (List.replicate 10 .no) = .wrongCount := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第七条　街道办事处、乡镇人民政府履行下列职责：
（一）指导和协助业主大会的成立、业主委员会的选举和换届；
（二）指导和监督业主大会、业主委员会、物业服务企业开展工作；
（三）协调物业管理与社区管理、服务之间的关系，调处物业管理活动中的纠纷；
（四）协调和监督物业服务企业的交接；
（五）指导开展业主委员会换届审计以及业主委员会主任离任经济责任审计工作；
（六）协调和监督老旧小区物业管理；
（七）法律、法规规定的其他职责。
居民委员会、村民委员会应当协助和配合街道办事处、乡镇人民政府做好本辖区物业管理工作。
分项义务 · 「街道办事处、乡镇人民政府履行下列职责：」
-/
def check_d5f2004d02a6_7 := review .obligation 7
theorem rule_d5f2004d02a6_7 (xs : List Item) :
    check_d5f2004d02a6_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d5f2004d02a6_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d5f2004d02a6_7 (List.replicate 7 .yes) = .clear := by decide
example : check_d5f2004d02a6_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_d5f2004d02a6_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第十六条　业主委员会是业主大会的执行机构，接受业主大会和业主的监督，履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，报告业主委员会工作和物业管理实施情况，报告业主大会、业主委员会工作经费和公共收益的分配与使用情况，制作、保存业主大会会议记录；
（三）拟定物业服务企业选聘、续聘、解聘方案并提请业主大会决定，根据业主大会的决定代表业主与物业服务企业订立、解除物业服务合同；
（四）拟定公共收益的使用、管理方案，提请业主大会决定；
（五）及时了解业主、物业使用人、物业服务企业的意见和建议，监督和协助物业服务企业履行物业服务合同；
（六）监督管理规约的实施；
（七）督促业主交纳物业服务费以及其他有关费用；
（八）组织和监督专项维修资金的筹集和使用；
（九）调解物业使用、维护和管理等方面的纠纷；
（十）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，接受业主大会和业主的监督，履行下列职责：」
-/
def check_d5f2004d02a6_16 := review .obligation 10
theorem rule_d5f2004d02a6_16 (xs : List Item) :
    check_d5f2004d02a6_16 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d5f2004d02a6_16 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d5f2004d02a6_16 (List.replicate 10 .yes) = .clear := by decide
example : check_d5f2004d02a6_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_d5f2004d02a6_16 (List.replicate 9 .no) = .wrongCount := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第三十五条　物业服务企业不得有下列行为：
（一）擅自利用物业共用部位、共用设施设备进行经营；
（二）擅自改变物业服务用房的用途；
（三）擅自撤离物业管理区域；
（四）不按照规定移交资料和财物；
（五）挪用专项维修资金；
（六）侵占属于业主共有的公共收益；
（七）泄露业主个人信息；
（八）强制业主、物业使用人购买其提供或者指定的商品、服务；
（九）将物业服务区域内全部物业管理一并委托他人或者将全部物业服务支解后分别转委托给他人，但是将专项服务业务委托给专业服务企业除外；
（十）法律、法规禁止的其他行为。
分项禁止 · 「物业服务企业不得有下列行为：」
-/
def check_d5f2004d02a6_35 := review .prohibition 10
theorem rule_d5f2004d02a6_35 (xs : List Item) :
    check_d5f2004d02a6_35 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_d5f2004d02a6_35 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_d5f2004d02a6_35 (List.replicate 10 .no) = .clear := by decide
example : check_d5f2004d02a6_35 (List.replicate 10 .unknown) = .pending := by decide
example : check_d5f2004d02a6_35 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文
第四十六条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动房屋建筑主体、承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违法搭建建筑物、构筑物；
（四）违反法律、法规、管理规约或者未经有利害关系的业主同意，改变建筑物及其附属设施的用途；
（五）擅自改变房屋外观；
（六）在建筑物、构筑物上涂写、刻画或者违反规定悬挂、张贴宣传品；
（七）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者发出超过规定标准的噪音；
（八）损坏公共安全防护设施设备、公共绿化及其附属设施；
（九）焚烧垃圾，违反规定倾倒垃圾、污水和杂物；
（十）占用、堵塞、封闭消防通道、安全出口或者其他妨碍安全疏散的行为；
（十一）违反规定摆摊设点、占道经营；
（十二）违反规定饲养动物；
（十三）从建筑物中抛掷物品；
（十四）在建筑物公共门厅、楼梯间、疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放电动自行车、为电动自行车充电；
（十五）违反用电安全要求，在住宅内充电或者私拉电线和插座充电；
（十六）法律、法规禁止的其他行为。
违反前款规定的，业主委员会、物业服务企业应当劝阻、制止；劝阻、制止无效的，业主委员会、物业服务企业应当及时报告有关部门，有关部门应当依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_d5f2004d02a6_46 := review .prohibition 16
theorem rule_d5f2004d02a6_46 (xs : List Item) :
    check_d5f2004d02a6_46 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_d5f2004d02a6_46 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_d5f2004d02a6_46 (List.replicate 16 .no) = .clear := by decide
example : check_d5f2004d02a6_46 (List.replicate 16 .unknown) = .pending := by decide
example : check_d5f2004d02a6_46 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第二条　本条例适用于本市行政区域内住宅电梯的选型配置、安装、改造、修理、使用、维护保养、检验检测、应急处置及其监督管理等活动。
本条例所称住宅电梯，是指住宅楼、商住楼住宅安装使用的公用电梯。
地域和事项 · 「本条例适用于本市行政区域内住宅电梯的选型配置、安装、改造、修理、使用、维护保养、检验检测、应急处置及其监督管理等活动。」
-/
def domain_2f5904455293_2 : Domain := ⟨"安徽省", "池州市", "住宅电梯的选型配置、安装、改造、修理、使用、维护保养、检验检测、应急处置及其监督管理等活动", false⟩
def check_2f5904455293_2 := route domain_2f5904455293_2
theorem rule_2f5904455293_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f5904455293_2 p c fact other = .included ↔ territory domain_2f5904455293_2 p c ∧
    fact domain_2f5904455293_2.subject = .yes ∧ (domain_2f5904455293_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f5904455293_2 p c fact other
example : check_2f5904455293_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_2f5904455293_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f5904455293_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文
第十四条　使用单位应当履行下列义务：
（一）建立安全管理制度和安全技术档案，实行“一梯一档”；
（二）按照国家规定设置安全管理机构、配备安全管理人员，并定期组织培训；
（三）制定应急专项预案，定期开展应急演练；
（四）在住宅电梯显著位置公开维护保养单位的名称和联系电话，张贴使用安全注意事项、应急救援电话、特种设备使用标志和警示标志等；
（五）保持住宅电梯紧急报警装置二十四小时有效应答紧急呼救；
（六）开展日常巡查，保持层门、轿厢内部干净整洁和底坑无渗水、积水；
（七）保证轿厢内部装修、广告设施安装符合安全性能要求；
（八）委托资质单位进行维护保养，对维护保养过程和结果进行监督确认；
（九）对运载装修材料、建筑垃圾、大件物品的，采取防护措施或者安排专人现场管理；
（十）发生乘用人被困故障时，及时采取措施，并立即通知维护保养单位到场救援；
（十一）出现故障、发生异常情况或者存在安全隐患的，立即停止使用并设置警示标志、防护设施，及时组织修复；
（十二）及时落实维护保养单位发出的停止使用通知和隐患整改建议；
（十三）督促乘用人安全文明使用电梯；
（十四）法律、法规和安全技术规范规定的其他义务。
使用单位为物业服务企业的，还应当及时公开住宅电梯更新、改造、修理、维护保养、专项维修资金使用等相关信息。
分项义务 · 「使用单位应当履行下列义务：」
-/
def check_2f5904455293_14 := review .obligation 14
theorem rule_2f5904455293_14 (xs : List Item) :
    check_2f5904455293_14 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_2f5904455293_14 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_2f5904455293_14 (List.replicate 14 .yes) = .clear := by decide
example : check_2f5904455293_14 (List.replicate 14 .unknown) = .pending := by decide
example : check_2f5904455293_14 (List.replicate 13 .no) = .wrongCount := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文
第二十三条　携带犬只出户的，应当由完全民事行为能力人用长度一点五米以下的犬绳牵领，并为犬只佩戴犬牌。
重点管理区内，携带犬只出户应当遵守下列规定：
（一）制止犬只攻击行为；
（二）避让行人；
（三）在人多拥挤场合或者电梯等狭小空间内怀抱犬只或者收紧犬绳并为犬只佩戴嘴套等防护器具；
（四）即时清除犬只粪便；
（五）法律、法规的其他规定。
单位饲养的烈性犬、大型犬不得离开护卫场所；因免疫、诊疗等原因确需离开护卫场所的，应当装入犬袋犬笼。
分项义务 · 「重点管理区内，携带犬只出户应当遵守下列规定：」
-/
def check_97f30cab418c_23 := review .obligation 5
theorem rule_97f30cab418c_23 (xs : List Item) :
    check_97f30cab418c_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_97f30cab418c_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_97f30cab418c_23 (List.replicate 5 .yes) = .clear := by decide
example : check_97f30cab418c_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_97f30cab418c_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文
第二十条　古建筑保护责任人应当履行下列义务：
（一）对古建筑进行养护、维修；
（二）落实古建筑防火、防雷、防虫、防盗等安全措施；
（三）接受文化旅游、住房城乡建设、消防救援等有关部门和单位的监管、指导和培训；
（四）其他依法或者依据约定应当履行的保护义务。
分项义务 · 「古建筑保护责任人应当履行下列义务：」
-/
def check_d8df5b731ae0_20 := review .obligation 4
theorem rule_d8df5b731ae0_20 (xs : List Item) :
    check_d8df5b731ae0_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d8df5b731ae0_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d8df5b731ae0_20 (List.replicate 4 .yes) = .clear := by decide
example : check_d8df5b731ae0_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_d8df5b731ae0_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文
第十六条　建筑物、构筑物应当符合下列要求：
（一）新建、改建和扩建符合规划，并取得许可；
（二）临街房屋及其防护设施整齐美观，风格、造型、色调相协调；
（三）外观保持完好整洁，出现结构损坏、墙面剥离或者外立面污染的，及时修缮、维护和清洗；
（四）城市管理的其他要求。
现有临街房屋及其防护设施不符合要求的，应当逐步改造。市、县、区人民政府应当按照城市综合管理目标，制定建筑物、构筑物外立面综合整治方案，并组织实施。
分项义务 · 「建筑物、构筑物应当符合下列要求：」
-/
def check_9ddf1a8e5ec8_16 := review .obligation 4
theorem rule_9ddf1a8e5ec8_16 (xs : List Item) :
    check_9ddf1a8e5ec8_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ddf1a8e5ec8_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ddf1a8e5ec8_16 (List.replicate 4 .yes) = .clear := by decide
example : check_9ddf1a8e5ec8_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ddf1a8e5ec8_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文
第二条　本条例适用于本市行政区域内居家养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务及其监督管理工作。」
-/
def domain_a25ae08e6792_2 : Domain := ⟨"安徽省", "池州市", "居家养老服务及其监督管理工作", false⟩
def check_a25ae08e6792_2 := route domain_a25ae08e6792_2
theorem rule_a25ae08e6792_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a25ae08e6792_2 p c fact other = .included ↔ territory domain_a25ae08e6792_2 p c ∧
    fact domain_a25ae08e6792_2.subject = .yes ∧ (domain_a25ae08e6792_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a25ae08e6792_2 p c fact other
example : check_a25ae08e6792_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_a25ae08e6792_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a25ae08e6792_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称的文明行为，是指遵守宪法和法律、法规，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_13d2d2e04aa2_2 : Domain := ⟨"安徽省", "池州市", "的文明行为促进工作", false⟩
def check_13d2d2e04aa2_2 := route domain_13d2d2e04aa2_2
theorem rule_13d2d2e04aa2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13d2d2e04aa2_2 p c fact other = .included ↔ territory domain_13d2d2e04aa2_2 p c ∧
    fact domain_13d2d2e04aa2_2.subject = .yes ∧ (domain_13d2d2e04aa2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13d2d2e04aa2_2 p c fact other
example : check_13d2d2e04aa2_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_13d2d2e04aa2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13d2d2e04aa2_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文
第九条　公民应当遵守下列文明行为规范：
（一）尊老爱幼，互敬互爱，家庭和睦，培养和传承优良家风；
（二）遵守公共秩序和公共礼仪，公共场所衣着得体，言行举止文明，爱护公物；
（三）尊崇自然，保护生态环境，维护公共卫生，分类投放垃圾；
（四）尊崇英雄烈士，尊敬道德模范；
（五）遵守劳动纪律和工作制度，恪守职业道德；
（六）尊师重教，立德树人，弘扬社会美德；
（七）文明出行，安全礼让，有序停放交通工具；
（八）文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护旅游资源和设施；
（九）文明经商，诚信经营，保障消费者合法权益；
（十）文明上网，拒绝网络暴力，自觉维护网络秩序，不编造、散布虚假和有害信息，不侵犯他人隐私；
（十一）文明就医，尊重医务人员，遵守医疗秩序，通过合法途径解决医疗纠纷；
（十二）爱护文物古迹，保护历史文化遗产、革命遗址遗迹；
（十三）其他应当遵守的文明行为规范。
分项义务 · 「公民应当遵守下列文明行为规范：」
-/
def check_13d2d2e04aa2_9 := review .obligation 13
theorem rule_13d2d2e04aa2_9 (xs : List Item) :
    check_13d2d2e04aa2_9 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_13d2d2e04aa2_9 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_13d2d2e04aa2_9 (List.replicate 13 .yes) = .clear := by decide
example : check_13d2d2e04aa2_9 (List.replicate 13 .unknown) = .pending := by decide
example : check_13d2d2e04aa2_9 (List.replicate 12 .no) = .wrongCount := by decide

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文
第二条　本办法适用于本市行政区域内旅游垃圾的投放、收集、运输、处理及其监督管理活动。
本办法所称旅游垃圾，是指在A级景区、历史文化街区、省级以上乡村旅游重点村等区域因旅游活动或者旅游服务经营产生的生活垃圾。
地域和事项 · 「本办法适用于本市行政区域内旅游垃圾的投放、收集、运输、处理及其监督管理活动。」
-/
def domain_258bd5866c6b_2 : Domain := ⟨"安徽省", "池州市", "旅游垃圾的投放、收集、运输、处理及其监督管理活动", false⟩
def check_258bd5866c6b_2 := route domain_258bd5866c6b_2
theorem rule_258bd5866c6b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_258bd5866c6b_2 p c fact other = .included ↔ territory domain_258bd5866c6b_2 p c ∧
    fact domain_258bd5866c6b_2.subject = .yes ∧ (domain_258bd5866c6b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_258bd5866c6b_2 p c fact other
example : check_258bd5866c6b_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_258bd5866c6b_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_258bd5866c6b_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文
第二条　本条例适用于本市行政区域内松材线虫病的防治和松科植物及其制品的检疫等活动。
地域和事项 · 「本条例适用于本市行政区域内松材线虫病的防治和松科植物及其制品的检疫等活动。」
-/
def domain_18ad8f5e61a1_2 : Domain := ⟨"安徽省", "池州市", "松材线虫病的防治和松科植物及其制品的检疫等活动", false⟩
def check_18ad8f5e61a1_2 := route domain_18ad8f5e61a1_2
theorem rule_18ad8f5e61a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_18ad8f5e61a1_2 p c fact other = .included ↔ territory domain_18ad8f5e61a1_2 p c ∧
    fact domain_18ad8f5e61a1_2.subject = .yes ∧ (domain_18ad8f5e61a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_18ad8f5e61a1_2 p c fact other
example : check_18ad8f5e61a1_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_18ad8f5e61a1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_18ad8f5e61a1_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第二条　本条例适用于本市行政区域内的河道采砂及其管理活动。
本条例所称河道，包括自然河道、湖泊、水库、人工水道、行洪区、蓄洪区、滞洪区等。
本条例所称河道采砂，是指在河道管理范围内开采砂石、取土等活动。
长江干流河道池州段采砂及其管理活动，按照《长江河道采砂管理条例》的规定执行。
地域和事项 · 「本条例适用于本市行政区域内的河道采砂及其管理活动。」
-/
def domain_5d04df693b27_2 : Domain := ⟨"安徽省", "池州市", "的河道采砂及其管理活动", false⟩
def check_5d04df693b27_2 := route domain_5d04df693b27_2
theorem rule_5d04df693b27_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d04df693b27_2 p c fact other = .included ↔ territory domain_5d04df693b27_2 p c ∧
    fact domain_5d04df693b27_2.subject = .yes ∧ (domain_5d04df693b27_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d04df693b27_2 p c fact other
example : check_5d04df693b27_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_5d04df693b27_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d04df693b27_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第十一条　河道采砂规划应当包括下列内容：
（一）砂石的砂质、分布、储量、可利用总量以及补给量；
（二）可采区、禁采区；
（三）可采期、禁采期；
（四）可采区内年度河道砂石开采控制总量、开采范围和开采高程；
（五）可采区内采砂船舶、设备、工具控制数量及采砂设备功率、开采方式；
（六）临时堆砂场、卸砂点布置及其处置方式；
（七）弃料处理和现场清理、平整要求；
（八）采砂影响分析评价；
（九）采砂管理措施；
（十）其他应当包括的内容。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_5d04df693b27_11 := review .obligation 10
theorem rule_5d04df693b27_11 (xs : List Item) :
    check_5d04df693b27_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_5d04df693b27_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_5d04df693b27_11 (List.replicate 10 .yes) = .clear := by decide
example : check_5d04df693b27_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_5d04df693b27_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第十七条　河道采砂实施方案应当包括下列内容：
（一）采区基本情况；
（二）许可方式、期限；
（三）采区现场监管方案；
（四）采区砂石开采总量、开采范围和开采高程；
（五）采砂作业方式以及采砂船舶、设备、工具数量，采砂设备功率；
（六）临时堆砂场、卸砂点控制数量和布局，存放时限和清理要求；
（七）弃料处理和现场清理、平整措施；
（八）河道清理、修复方案；
（九）采砂影响分析、评价及处理措施；
（十）社会稳定风险评估报告；
（十一）其他需要明确的事项。
分项义务 · 「河道采砂实施方案应当包括下列内容：」
-/
def check_5d04df693b27_17 := review .obligation 11
theorem rule_5d04df693b27_17 (xs : List Item) :
    check_5d04df693b27_17 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_5d04df693b27_17 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_5d04df693b27_17 (List.replicate 11 .yes) = .clear := by decide
example : check_5d04df693b27_17 (List.replicate 11 .unknown) = .pending := by decide
example : check_5d04df693b27_17 (List.replicate 10 .no) = .wrongCount := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文
第二十三条　河道采砂应当遵守下列规定：
（一）按照河道采砂许可证确定的地点、开采总量、范围、开采高程、采砂能力、作业方式和期限等进行开采；
（二）服从有关部门的现场管理，设置采区边界标识，按日统计采砂数量，提供有关资料，接受监督检查；
（三）随采随运，不得在河道内擅自设置砂场、堆积砂石或者废弃物；
（四）在航道和通航水域内采砂，不得违反有关通航安全规定，不得向航道和通航水域抛弃废弃物，不得妨碍航道畅通和通航安全；
（五）不得危及水工程、水文、航道、桥梁、隧道、管线、环境保护等设施以及岸坡安全；
（六）法律、法规的其他规定。
分项义务 · 「河道采砂应当遵守下列规定：」
-/
def check_5d04df693b27_23 := review .obligation 6
theorem rule_5d04df693b27_23 (xs : List Item) :
    check_5d04df693b27_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5d04df693b27_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5d04df693b27_23 (List.replicate 6 .yes) = .clear := by decide
example : check_5d04df693b27_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_5d04df693b27_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_1d40e6196a55_2 : Domain := ⟨"安徽省", "池州市", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_1d40e6196a55_2 := route domain_1d40e6196a55_2
theorem rule_1d40e6196a55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d40e6196a55_2 p c fact other = .included ↔ territory domain_1d40e6196a55_2 p c ∧
    fact domain_1d40e6196a55_2.subject = .yes ∧ (domain_1d40e6196a55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d40e6196a55_2 p c fact other
example : check_1d40e6196a55_2 "安徽省" "池州市" (fun _ => .yes) .no = .included := by decide
example : check_1d40e6196a55_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d40e6196a55_2 "安徽省" "池州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
