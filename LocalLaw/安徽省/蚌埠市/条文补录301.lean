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

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文
第二条　本条例适用于本市行政区域内的优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内的优化营商环境工作。」
-/
def domain_5888c4d61225_2 : Domain := ⟨"安徽省", "蚌埠市", "的优化营商环境工作", false⟩
def check_5888c4d61225_2 := route domain_5888c4d61225_2
theorem rule_5888c4d61225_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5888c4d61225_2 p c fact other = .included ↔ territory domain_5888c4d61225_2 p c ∧
    fact domain_5888c4d61225_2.subject = .yes ∧ (domain_5888c4d61225_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5888c4d61225_2 p c fact other
example : check_5888c4d61225_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_5888c4d61225_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5888c4d61225_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第二条　本条例适用于本市行政区域内住宅物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内住宅物业管理活动及其监督管理。」
-/
def domain_95f0f617c283_2 : Domain := ⟨"安徽省", "蚌埠市", "住宅物业管理活动及其监督管理", false⟩
def check_95f0f617c283_2 := route domain_95f0f617c283_2
theorem rule_95f0f617c283_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_95f0f617c283_2 p c fact other = .included ↔ territory domain_95f0f617c283_2 p c ∧
    fact domain_95f0f617c283_2.subject = .yes ∧ (domain_95f0f617c283_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_95f0f617c283_2 p c fact other
example : check_95f0f617c283_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_95f0f617c283_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_95f0f617c283_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第五条　市、县（区）人民政府住房和城乡建设部门是物业管理主管部门，负责本行政区域内住宅物业管理活动的监督管理工作，履行下列职责：
（一）拟定、制定和宣传物业管理相关政策措施；
（二）依照职权制定物业服务质量标准和技术规范；
（三）指导街道办事处、乡镇人民政府依法开展物业管理相关工作；
（四）指导、监督和管理物业管理招投标，负责规范招投标程序和标后履约监管；
（五）组织实施新建住宅物业现场综合查验；
（六）指导、监督物业承接查验活动；
（七）监督、管理建筑物及其附属设施的维修资金（以下简称专项维修资金）；
（八）依法建立服务企业及其从业人员信用管理制度；
（九）加强物业管理专业人才队伍建设；
（十）法律、法规规定的其他职责。
市人民政府物业管理主管部门应当加强前期物业招投标、物业承接查验、智慧物业管理公共服务平台和物业服务质量考核等事项的统一组织和监督。区人民政府物业管理主管部门应当按照法律法规、政策规定和市人民政府物业管理主管部门要求，履行物业管理职责。县人民政府物业管理主管部门可以结合县域特点依法依规开展物业管理活动。
分项义务 · 「市、县（区）人民政府住房和城乡建设部门是物业管理主管部门，负责本行政区域内住宅物业管理活动的监督管理工作，履行下列职责：」
-/
def check_95f0f617c283_5 := review .obligation 10
theorem rule_95f0f617c283_5 (xs : List Item) :
    check_95f0f617c283_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_95f0f617c283_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_95f0f617c283_5 (List.replicate 10 .yes) = .clear := by decide
example : check_95f0f617c283_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_95f0f617c283_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第六条　市、县（区）人民政府相关管理部门或者机构履行下列职责：
（一）发展改革部门负责监管电力设施、电能保护，住宅小区前期物业服务收费标准的制定、调整和监督等工作；
（二）公安机关负责依法查处住宅小区内高空抛物、违规燃放烟花爆竹等影响公共安全、公共秩序的违法行为，按照法律法规相关规定对监控安防、养犬等开展监督检查，参与矛盾纠纷处理，做好流动人口监管等工作；
（三）自然资源和规划部门负责物业服务用房规划的核实以及违法建设的认定；
（四）生态环境部门负责住宅小区以及周边环境保护工作的监管，依法查处违反环保法律、法规的行为；
（五）城市管理部门负责查处装饰装修过程中擅自变动房屋承重结构、乱贴广告和违法搭建建筑物、构筑物等违法行为，监管生活垃圾分类、住宅小区园林绿化验收、绿地占用、树木砍伐移植等行为；
（六）市场监督管理部门负责电梯等特种设备安全监察和物业服务违规收费的查处；
（七）公共资源交易监督管理部门负责物业管理招投标活动的监督管理；
（八）人民防空部门负责住宅小区内人防工程设施建设与使用的监督管理；
（九）消防救援机构负责住宅小区内影响消防设施、消防通道安全行为的监督管理。
民政、司法行政、财政、应急管理等部门按照各自职责，做好相关监管保障工作。
分项义务 · 「市、县（区）人民政府相关管理部门或者机构履行下列职责：」
-/
def check_95f0f617c283_6 := review .obligation 9
theorem rule_95f0f617c283_6 (xs : List Item) :
    check_95f0f617c283_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_95f0f617c283_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_95f0f617c283_6 (List.replicate 9 .yes) = .clear := by decide
example : check_95f0f617c283_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_95f0f617c283_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第十九条　业主委员会及其成员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚增、截留由业主支付的建筑物及其附属设施的维修、检测等费用；
（三）转移、隐匿、篡改、毁弃或者拖延提供物业管理有关文件、资料；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务企业签订、修改物业服务合同；
（六）索取、收受建设单位、物业服务企业或者利害关系人的不正当利益；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）利用职务之便减免物业费或者煽动业主不支付物业费；
（九）将业主共有财产借给他人或者设定担保等挪用、侵占业主共有财产；
（十）侵害业主合法权益的其他行为。
业主委员会违反前款规定的，物业管理主管部门或者街道办事处、乡镇人民政府应当责令限期改正；拒不改正的，依法撤销，并向全体业主通告；严重损害业主权益的，街道办事处、乡镇人民政府可以应五分之一以上业主要求，在三个月内指导召开业主大会会议，重新选举业主委员会。
业主委员会成员有本条第一款规定行为之一的，业主委员会应当提请业主大会终止其成员资格。
分项禁止 · 「业主委员会及其成员不得实施下列行为：」
-/
def check_95f0f617c283_19 := review .prohibition 10
theorem rule_95f0f617c283_19 (xs : List Item) :
    check_95f0f617c283_19 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_95f0f617c283_19 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_95f0f617c283_19 (List.replicate 10 .no) = .clear := by decide
example : check_95f0f617c283_19 (List.replicate 10 .unknown) = .pending := by decide
example : check_95f0f617c283_19 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第三十条　物业服务企业应当履行下列义务：
（一）按照法律、法规规定和物业服务合同约定提供物业服务，做好住宅小区内绿化养护、环境卫生、秩序维护等综合服务工作；
（二）加强共用设施设备管理，委托符合资质的专业机构对电梯、消防等具有专业技术要求的设施设备进行维修和养护；
（三）做好安全隐患排查和防范工作，制定安全防范应急预案；
（四）加强对物业管理区域的巡查，及时对违法违规以及不文明行为进行劝阻，并向有关部门报告，配合执法活动；
（五）物业管理区域发生传染病疫情、火灾、燃气安全事故等突发性事件时，应当及时按照有关规定开展应急处置，并向街道办事处、乡镇人民政府和有关部门报告，协助开展应急防控和救助工作；
（六）接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务；
（七）协助有关部门提供社区服务，开展社区文化活动；
（八）法律、法规规定和物业服务合同约定的其他义务。
分项义务 · 「物业服务企业应当履行下列义务：」
-/
def check_95f0f617c283_30 := review .obligation 8
theorem rule_95f0f617c283_30 (xs : List Item) :
    check_95f0f617c283_30 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_95f0f617c283_30 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_95f0f617c283_30 (List.replicate 8 .yes) = .clear := by decide
example : check_95f0f617c283_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_95f0f617c283_30 (List.replicate 7 .no) = .wrongCount := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第三十四条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定减少服务内容，降低服务标准；
（二）违反物业服务合同约定提高物业服务收费标准、增加收费项目；
（三）未经业主大会同意或者物业服务合同约定，处分业主共有财产或者利用业主共有部分开展经营活动；
（四）采取停止供电、供水、供热、供燃气，或者在开启门禁、乘用电梯等方面采取限制措施等方式催交物业费；
（五）违反规定对建筑物及其附属设施进行改造；
（六）干扰业主大会成立、业主大会会议召开和业主委员会选举；
（七）损坏、擅自停用公共安全防护设施设备；
（八）强制或者变相强制业主、物业使用人通过指纹、人脸识别等生物信息方式开启门禁、乘用电梯及使用其他共用设施设备；
（九）擅自撤离物业管理区域，停止物业服务；
（十）篡改、泄露、出售业主、物业使用人的个人信息；
（十一）强制或者变相收取保证金、押金等费用；
（十二）其他损害业主合法权益的行为。
有前款规定行为之一的，业主或者物业使用人可以向县（区）人民政府物业管理主管部门或者街道办事处、乡镇人民政府投诉。县（区）人民政府物业管理主管部门或者街道办事处、乡镇人民政府应当及时进行核查，依法作出处理并告知业主。
分项禁止 · 「物业服务企业不得有下列行为：」
-/
def check_95f0f617c283_34 := review .prohibition 12
theorem rule_95f0f617c283_34 (xs : List Item) :
    check_95f0f617c283_34 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_95f0f617c283_34 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_95f0f617c283_34 (List.replicate 12 .no) = .clear := by decide
example : check_95f0f617c283_34 (List.replicate 12 .unknown) = .pending := by decide
example : check_95f0f617c283_34 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第三十六条　在物业管理区域内，不得有下列行为：
（一）将没有防水要求的房间或者阳台改为卫生间、厨房间；
（二）违法搭建建筑物、构筑物或者擅自挖掘地下空间；
（三）擅自在建筑物外墙新增门窗、破坏外立面；
（四）损坏公共绿化及其附属设施或者公共安全防护设施设备；
（五）将电动自行车、摩托车、三轮车带入载人电梯；
（六）不按照规定停放机动车、非机动车，或者占用公共区域长期停放车辆；
（七）违反用电安全要求私拉电线和插座为新能源汽车、电动自行车充电；
（八）占用、堵塞、封闭消防车通道、疏散通道等共用部位，或者损坏消防设施等共用设施设备；
（九）擅自将住宅、车位（库）、储藏间等改变为经营性用房；
（十）违规存放易燃、易爆、剧毒、放射性物质或者超过楼面荷载等违反安全规定的物品；
（十一）制造超过规定标准的噪音、振动，制造影响他人的异味、光污染等；
（十二）在建筑物、构筑物上涂写、刻画或者违反规定悬挂、张贴宣传品；
（十三）违反规定饲养动物，或者饲养动物影响公共环境和居住环境；
（十四）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（十五）从建筑物中抛掷物品；
（十六）法律、法规和管理规约或者临时管理规约禁止的其他行为。
有前款规定行为之一的，利害关系人有权投诉、举报，物业服务企业、业主委员会、物业管理委员会应当及时采取合理措施劝阻、制止；劝阻、制止无效的，应当告知街道办事处、乡镇人民政府。街道办事处、乡镇人民政府应当及时处理，不属于街道办事处、乡镇人民政府职责范围的，移交有关部门处理。
分项禁止 · 「在物业管理区域内，不得有下列行为：」
-/
def check_95f0f617c283_36 := review .prohibition 16
theorem rule_95f0f617c283_36 (xs : List Item) :
    check_95f0f617c283_36 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_95f0f617c283_36 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_95f0f617c283_36 (List.replicate 16 .no) = .clear := by decide
example : check_95f0f617c283_36 (List.replicate 16 .unknown) = .pending := by decide
example : check_95f0f617c283_36 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文
第二条　本条例适用于本市行政区域内智能传感产业体系建设、科技创新、场景拓展、服务保障等活动。
本条例所称智能传感产业，主要包括智能传感器的设计、制造、应用和相关的核心材料、装备、服务等全链条产业，以及与智能传感产业融合发展的传统传感产业。具体范围由市人民政府确定，可以动态调整。
地域和事项 · 「本条例适用于本市行政区域内智能传感产业体系建设、科技创新、场景拓展、服务保障等活动。」
-/
def domain_7617de8bee8e_2 : Domain := ⟨"安徽省", "蚌埠市", "智能传感产业体系建设、科技创新、场景拓展、服务保障等活动", false⟩
def check_7617de8bee8e_2 := route domain_7617de8bee8e_2
theorem rule_7617de8bee8e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7617de8bee8e_2 p c fact other = .included ↔ territory domain_7617de8bee8e_2 p c ∧
    fact domain_7617de8bee8e_2.subject = .yes ∧ (domain_7617de8bee8e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7617de8bee8e_2 p c fact other
example : check_7617de8bee8e_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_7617de8bee8e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7617de8bee8e_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文
第二条　本条例适用于本市行政区域内实施城市化管理区域停车设施的规划、建设、管理和停车行为管理等活动。
地域和事项 · 「本条例适用于本市行政区域内实施城市化管理区域停车设施的规划、建设、管理和停车行为管理等活动。」
-/
def domain_ee42c72bc1f9_2 : Domain := ⟨"安徽省", "蚌埠市", "实施城市化管理区域停车设施的规划、建设、管理和停车行为管理等活动", false⟩
def check_ee42c72bc1f9_2 := route domain_ee42c72bc1f9_2
theorem rule_ee42c72bc1f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee42c72bc1f9_2 p c fact other = .included ↔ territory domain_ee42c72bc1f9_2 p c ∧
    fact domain_ee42c72bc1f9_2.subject = .yes ∧ (domain_ee42c72bc1f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee42c72bc1f9_2 p c fact other
example : check_ee42c72bc1f9_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_ee42c72bc1f9_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee42c72bc1f9_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文
第二十六条　机动车驾驶人停放车辆应当遵守下列规定：
（一）在允许停放的时段停放；
（二）在停车泊位内停放；
（三）按照标识方向或者道路顺行方向停放；
（四）不得占用、堵塞消防车通道，妨碍消防车通行；
（五）不得占用新能源车辆充电专用泊位；
（六）服从管理；
（七）按照规定交纳停车服务费；
（八）法律、法规关于机动车停放的其他规定。
违反第一项、第二项规定的，由城市管理行政执法部门、公安机关交通管理部门按照管理职责，责令立即改正；机动车驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百元罚款，并可以将机动车拖移至指定地点停放。
违反第七项规定，未按照规定交纳停车服务费的，依法处理。
物业服务人应当加强对本服务区域内车辆停放的管理，发现违反规定停放机动车的，应当予以劝阻；不听劝阻的，应当及时通知城市管理行政执法、消防救援等有关管理部门依法处理。
分项义务 · 「机动车驾驶人停放车辆应当遵守下列规定：」
-/
def check_ee42c72bc1f9_26 := review .obligation 8
theorem rule_ee42c72bc1f9_26 (xs : List Item) :
    check_ee42c72bc1f9_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ee42c72bc1f9_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ee42c72bc1f9_26 (List.replicate 8 .yes) = .clear := by decide
example : check_ee42c72bc1f9_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_ee42c72bc1f9_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第二条　本条例适用于本市行政区域内公共资源的交易及其监督管理活动。
本条例所称公共资源交易，包括工程建设项目招标投标、政府采购、土地使用权和矿业权出让、国有产权交易以及其他公共资源的交易活动。
地域和事项 · 「本条例适用于本市行政区域内公共资源的交易及其监督管理活动。」
-/
def domain_394f4cc1c28f_2 : Domain := ⟨"安徽省", "蚌埠市", "公共资源的交易及其监督管理活动", false⟩
def check_394f4cc1c28f_2 := route domain_394f4cc1c28f_2
theorem rule_394f4cc1c28f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_394f4cc1c28f_2 p c fact other = .included ↔ territory domain_394f4cc1c28f_2 p c ∧
    fact domain_394f4cc1c28f_2.subject = .yes ∧ (domain_394f4cc1c28f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_394f4cc1c28f_2 p c fact other
example : check_394f4cc1c28f_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_394f4cc1c28f_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_394f4cc1c28f_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第五条　市、县人民政府公共资源交易综合监督管理部门是公共资源交易的主管部门，对本行政区域内公共资源交易实行统一指导、协调和监督管理，依据法律、法规和有关规定履行下列职责：
（一）制定公共资源交易管理制度；
（二）推动公共资源交易全过程信息化；
（三）监督公共资源交易平台运行服务机构的工作；
（四）受理公共资源交易中的投诉，查处公共资源交易中的违法行为；
（五）实施公共资源交易信用管理；
（六）法律、法规规定的其他职责。
市、县、区人民政府发展改革、经济和信息化、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、水利、城市管理、市场监管等有关行业主管部门，按照职责对公共资源交易活动有关事项实施监督管理。
分项义务 · 「市、县人民政府公共资源交易综合监督管理部门是公共资源交易的主管部门，对本行政区域内公共资源交易实行统一指导、协调和监督管理，依据法律、法规和有关规定履行下列职责：」
-/
def check_394f4cc1c28f_5 := review .obligation 6
theorem rule_394f4cc1c28f_5 (xs : List Item) :
    check_394f4cc1c28f_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_394f4cc1c28f_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_394f4cc1c28f_5 (List.replicate 6 .yes) = .clear := by decide
example : check_394f4cc1c28f_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_394f4cc1c28f_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第十七条　携带犬只出户，应当遵守下列规定：
（一）为犬只佩戴智能犬牌；
（二）为犬只束犬绳，长度不超过一点五米；
（三）不得由十四周岁以下的未成年人单独牵引；
（四）法律、法规的其他规定。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_43cdc5e12ee2_17 := review .obligation 4
theorem rule_43cdc5e12ee2_17 (xs : List Item) :
    check_43cdc5e12ee2_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_43cdc5e12ee2_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_43cdc5e12ee2_17 (List.replicate 4 .yes) = .clear := by decide
example : check_43cdc5e12ee2_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_43cdc5e12ee2_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第十八条　从事犬只养殖、销售、诊疗、美容等经营活动的，应当遵守下列规定：
（一）经营场所应当符合国家规定的动物防疫条件和环保要求；
（二）依法办理相关许可；
（三）不得占用道路、桥梁、人行天桥、地下通道等场所；
（四）按照规定建立病死犬只处理台账和记录，并至少保存两年；
（五）法律、法规的其他规定。
分项义务 · 「从事犬只养殖、销售、诊疗、美容等经营活动的，应当遵守下列规定：」
-/
def check_43cdc5e12ee2_18 := review .obligation 5
theorem rule_43cdc5e12ee2_18 (xs : List Item) :
    check_43cdc5e12ee2_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_43cdc5e12ee2_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_43cdc5e12ee2_18 (List.replicate 5 .yes) = .clear := by decide
example : check_43cdc5e12ee2_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_43cdc5e12ee2_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文
第二条　本条例适用于本市行政区域内农业生产过程中农药包装废弃物的回收处置活动及其监督管理。
本条例所称农药包装废弃物，是指农药使用后被废弃的与农药直接接触或者含有农药残余物的包装物，包括瓶、罐、桶、袋等。
地域和事项 · 「本条例适用于本市行政区域内农业生产过程中农药包装废弃物的回收处置活动及其监督管理。」
-/
def domain_2746e1b58431_2 : Domain := ⟨"安徽省", "蚌埠市", "农业生产过程中农药包装废弃物的回收处置活动及其监督管理", false⟩
def check_2746e1b58431_2 := route domain_2746e1b58431_2
theorem rule_2746e1b58431_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2746e1b58431_2 p c fact other = .included ↔ territory domain_2746e1b58431_2 p c ∧
    fact domain_2746e1b58431_2.subject = .yes ∧ (domain_2746e1b58431_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2746e1b58431_2 p c fact other
example : check_2746e1b58431_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_2746e1b58431_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2746e1b58431_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第二条　本条例适用于本市行政区域内实施城市化管理的区域生活垃圾源头减量、投放、收集、运输、处置及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内实施城市化管理的区域生活垃圾源头减量、投放、收集、运输、处置及其监督管理等活动。」
-/
def domain_d3ef94b8b963_2 : Domain := ⟨"安徽省", "蚌埠市", "实施城市化管理的区域生活垃圾源头减量、投放、收集、运输、处置及其监督管理等活动", false⟩
def check_d3ef94b8b963_2 := route domain_d3ef94b8b963_2
theorem rule_d3ef94b8b963_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3ef94b8b963_2 p c fact other = .included ↔ territory domain_d3ef94b8b963_2 p c ∧
    fact domain_d3ef94b8b963_2.subject = .yes ∧ (domain_d3ef94b8b963_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3ef94b8b963_2 p c fact other
example : check_d3ef94b8b963_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_d3ef94b8b963_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3ef94b8b963_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十一条　临时性农贸产品摊点经营应当遵守下列规定：
（一）在划定的区域、时段内经营；
（二）保持卫生整洁，摆放整齐；
（三）不得经营禽畜、水产品、生肉、屠宰等。
县（区）城市管理行政执法部门应当在季节性较强的农贸产品上市前划定经营区域和时段。
分项义务 · 「临时性农贸产品摊点经营应当遵守下列规定：」
-/
def check_06a49b6dc57f_21 := review .obligation 3
theorem rule_06a49b6dc57f_21 (xs : List Item) :
    check_06a49b6dc57f_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_06a49b6dc57f_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_06a49b6dc57f_21 (List.replicate 3 .yes) = .clear := by decide
example : check_06a49b6dc57f_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_06a49b6dc57f_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十四条　设置户外广告应当遵守下列规定：
（一）电子显示牌（屏）应当合理控制亮度和音量，开启时段为六时至二十二时；
（二）不影响公共交通安全和公共设施的使用；
（三）广告设施临时空置的，应当及时设置公益广告；
（四）批准期限届满时予以拆除；
（五）法律、法规关于户外广告设置的其他规定。
分项义务 · 「设置户外广告应当遵守下列规定：」
-/
def check_06a49b6dc57f_24 := review .obligation 5
theorem rule_06a49b6dc57f_24 (xs : List Item) :
    check_06a49b6dc57f_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_06a49b6dc57f_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_06a49b6dc57f_24 (List.replicate 5 .yes) = .clear := by decide
example : check_06a49b6dc57f_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_06a49b6dc57f_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十五条　设置店招标牌应当遵守下列规定：
（一）使用的文字、商标、图案规范，与其注册登记名称相一致，符合地名管理的相关规定；
（二）在其生产、经营场所或者建筑物法定控制范围内；
（三）设置建筑名称、单位名称等，色彩、风格应当与建筑主体相协调，不得损坏建筑物外立面。
违反前款规定的，责令改正。
分项义务 · 「设置店招标牌应当遵守下列规定：」
-/
def check_06a49b6dc57f_25 := review .obligation 3
theorem rule_06a49b6dc57f_25 (xs : List Item) :
    check_06a49b6dc57f_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_06a49b6dc57f_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_06a49b6dc57f_25 (List.replicate 3 .yes) = .clear := by decide
example : check_06a49b6dc57f_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_06a49b6dc57f_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十八条　组织或者参加广场舞、健步走等文化体育活动，应当遵守下列规定：
（一）不得影响车辆、行人正常通行；
（二）不得影响活动场所和周边环境卫生；
（三）有音乐伴奏或者其他高噪声的，应当控制音量，不得影响居民生活。
分项义务 · 「组织或者参加广场舞、健步走等文化体育活动，应当遵守下列规定：」
-/
def check_06a49b6dc57f_38 := review .obligation 3
theorem rule_06a49b6dc57f_38 (xs : List Item) :
    check_06a49b6dc57f_38 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_06a49b6dc57f_38 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_06a49b6dc57f_38 (List.replicate 3 .yes) = .clear := by decide
example : check_06a49b6dc57f_38 (List.replicate 3 .unknown) = .pending := by decide
example : check_06a49b6dc57f_38 (List.replicate 2 .no) = .wrongCount := by decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文
第二条　本条例适用于本市行政区域内大遗址的保护及其监督管理等活动。
本条例所称大遗址，是指蚌埠双墩遗址（含蚌埠双墩春秋墓）等被国务院文物行政部门列入国家大遗址保护项目库，具有规模宏大、价值重大、影响深远等特点的遗址、遗址群。
地域和事项 · 「本条例适用于本市行政区域内大遗址的保护及其监督管理等活动。」
-/
def domain_6d5f6a366d15_2 : Domain := ⟨"安徽省", "蚌埠市", "大遗址的保护及其监督管理等活动", false⟩
def check_6d5f6a366d15_2 := route domain_6d5f6a366d15_2
theorem rule_6d5f6a366d15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d5f6a366d15_2 p c fact other = .included ↔ territory domain_6d5f6a366d15_2 p c ∧
    fact domain_6d5f6a366d15_2.subject = .yes ∧ (domain_6d5f6a366d15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d5f6a366d15_2 p c fact other
example : check_6d5f6a366d15_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_6d5f6a366d15_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d5f6a366d15_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文
第五条　市、县人民政府设立的大遗址专门管理机构负责大遗址的具体保护工作，履行下列职责：
（一）具体实施大遗址保护规划；
（二）对涉及大遗址的规划建设项目提出意见和建议；
（三）开展巡视检查，及时发现、制止影响或者可能影响大遗址安全及其环境的活动；
（四）对大遗址各类遗产元素开展日常监测、维护，并建立日志；
（五）展示出土文物和有关资料，向社会提供大遗址信息展示服务；
（六）开展学术研究和科普宣传教育，阐释大遗址所承载的优秀历史文化；
（七）配合考古发掘，会同有关部门对考古发掘活动进行监督；
（八）按照规定应当履行的其他职责。
分项义务 · 「市、县人民政府设立的大遗址专门管理机构负责大遗址的具体保护工作，履行下列职责：」
-/
def check_6d5f6a366d15_5 := review .obligation 8
theorem rule_6d5f6a366d15_5 (xs : List Item) :
    check_6d5f6a366d15_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6d5f6a366d15_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6d5f6a366d15_5 (List.replicate 8 .yes) = .clear := by decide
example : check_6d5f6a366d15_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_6d5f6a366d15_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文
第二条　本条例适用于本市行政区域内居家养老服务以及相关扶持保障、监督管理等活动。
本条例所称居家养老服务，是指在家庭成员承担赡养、扶养义务的基础上，政府和社会为居家老年人提供的生活照料、紧急救援、文体活动、康复护理、健康管理、精神慰藉、心理咨询等服务，由政府提供基本养老服务，社会机构提供专业化服务，群众自治组织和志愿者提供公益、互助服务共同组成。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务以及相关扶持保障、监督管理等活动。」
-/
def domain_6bc60f43a4a2_2 : Domain := ⟨"安徽省", "蚌埠市", "居家养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_6bc60f43a4a2_2 := route domain_6bc60f43a4a2_2
theorem rule_6bc60f43a4a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6bc60f43a4a2_2 p c fact other = .included ↔ territory domain_6bc60f43a4a2_2 p c ∧
    fact domain_6bc60f43a4a2_2.subject = .yes ∧ (domain_6bc60f43a4a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6bc60f43a4a2_2 p c fact other
example : check_6bc60f43a4a2_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_6bc60f43a4a2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6bc60f43a4a2_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文
第四条　居家养老服务应当包括下列内容：
（一）日间托养、短期照护、助餐、助浴、助洁、助行、代办等生活照料服务；
（二）家庭护理、健康体检、保健指导、医疗康复等医疗卫生和健康护理服务；
（三）关怀访视、心理咨询、情绪疏导等精神慰藉服务；
（四）文化娱乐、体育健身、知识讲座等文化体育服务；
（五）安全防护、紧急救援、临终关怀等特殊服务；
（六）法律咨询、公证、人民调解、防诈宣传等法律服务；
（七）法律、法规规定的其他居家养老服务。
分项义务 · 「居家养老服务应当包括下列内容：」
-/
def check_6bc60f43a4a2_4 := review .obligation 7
theorem rule_6bc60f43a4a2_4 (xs : List Item) :
    check_6bc60f43a4a2_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6bc60f43a4a2_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6bc60f43a4a2_4 (List.replicate 7 .yes) = .clear := by decide
example : check_6bc60f43a4a2_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_6bc60f43a4a2_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_21fdee3ac3dc_2 : Domain := ⟨"安徽省", "蚌埠市", "的文明行为促进工作", false⟩
def check_21fdee3ac3dc_2 := route domain_21fdee3ac3dc_2
theorem rule_21fdee3ac3dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21fdee3ac3dc_2 p c fact other = .included ↔ territory domain_21fdee3ac3dc_2 p c ∧
    fact domain_21fdee3ac3dc_2.subject = .yes ∧ (domain_21fdee3ac3dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21fdee3ac3dc_2 p c fact other
example : check_21fdee3ac3dc_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_21fdee3ac3dc_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21fdee3ac3dc_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第八条　公民应当遵守下列行为规范：
（一）积极参加爱国主义教育实践活动，遵守国旗升挂、国徽使用、国歌奏唱礼仪，尊重、爱护和正确使用国旗、国徽、国歌；
（二）崇尚科学，反对迷信，自觉抵制非法宗教活动；
（三）爱护文物古迹，保护历史文化遗址，弘扬优秀传统文化；
（四）爱护革命遗址遗迹和烈士陵园等纪念设施，传承和弘扬英雄、烈士精神；
（五）遵守劳动纪律和工作制度，恪守职业道德；
（六）遵守市民公约、居民公约、村规民约、物业管理规约；
（七）邻里之间互相尊重、互相帮助、和睦相处；
（八）家庭成员之间互相关爱、互相扶持、平等相待，培育良好家风；
（九）文明上网，自觉维护网络秩序，净化网络环境；
（十）文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，遵守景区管理制度，爱护旅游资源和设施；
（十一）尊师重教，服从教育教学管理，支持教育教学活动；
（十二）遵守医疗机构管理制度，尊重医务人员，通过合法途径解决医疗纠纷；
（十三）法律、法规和文明公约确定的其他文明行为规范。
分项义务 · 「公民应当遵守下列行为规范：」
-/
def check_21fdee3ac3dc_8 := review .obligation 13
theorem rule_21fdee3ac3dc_8 (xs : List Item) :
    check_21fdee3ac3dc_8 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_21fdee3ac3dc_8 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_21fdee3ac3dc_8 (List.replicate 13 .yes) = .clear := by decide
example : check_21fdee3ac3dc_8 (List.replicate 13 .unknown) = .pending := by decide
example : check_21fdee3ac3dc_8 (List.replicate 12 .no) = .wrongCount := by decide

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文
第二条　本规定适用于本市行政区域内的电动自行车销售、登记、通行、停放、充电以及相关安全管理活动。
地域和事项 · 「本规定适用于本市行政区域内的电动自行车销售、登记、通行、停放、充电以及相关安全管理活动。」
-/
def domain_e43c8de0c809_2 : Domain := ⟨"安徽省", "蚌埠市", "的电动自行车销售、登记、通行、停放、充电以及相关安全管理活动", false⟩
def check_e43c8de0c809_2 := route domain_e43c8de0c809_2
theorem rule_e43c8de0c809_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e43c8de0c809_2 p c fact other = .included ↔ territory domain_e43c8de0c809_2 p c ∧
    fact domain_e43c8de0c809_2.subject = .yes ∧ (domain_e43c8de0c809_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e43c8de0c809_2 p c fact other
example : check_e43c8de0c809_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_e43c8de0c809_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e43c8de0c809_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文
第十二条　电动自行车应当规范停放、安全充电，不得有下列行为：
（一）使用老化、破损或者功率不匹配的充电器、插座为电动自行车充电；
（二）违反安全用电要求，私拉电线和插座为电动自行车充电；
（三）在建筑物公共门厅、楼梯间、疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放、充电，或者在住宅内、商铺内充电；
（四）在未落实防火分隔、监护等防范措施的地下车库和地下室、半地下室内停放电动自行车或者为电动自行车充电；
（五）携带电动自行车或者蓄电池进入载人电梯；
（六）法律、法规禁止的其他行为。
物业服务企业或者其他管理人应当做好管理区域内电动自行车停放、充电等安全管理工作。
分项禁止 · 「电动自行车应当规范停放、安全充电，不得有下列行为：」
-/
def check_e43c8de0c809_12 := review .prohibition 6
theorem rule_e43c8de0c809_12 (xs : List Item) :
    check_e43c8de0c809_12 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_e43c8de0c809_12 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_e43c8de0c809_12 (List.replicate 6 .no) = .clear := by decide
example : check_e43c8de0c809_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_e43c8de0c809_12 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第二条　本条例适用于本市行政区域内的院前医疗急救相关活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的院前医疗急救相关活动及其监督管理。」
-/
def domain_58d3bbc0e1b1_2 : Domain := ⟨"安徽省", "蚌埠市", "的院前医疗急救相关活动及其监督管理", false⟩
def check_58d3bbc0e1b1_2 := route domain_58d3bbc0e1b1_2
theorem rule_58d3bbc0e1b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58d3bbc0e1b1_2 p c fact other = .included ↔ territory domain_58d3bbc0e1b1_2 p c ∧
    fact domain_58d3bbc0e1b1_2.subject = .yes ∧ (domain_58d3bbc0e1b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58d3bbc0e1b1_2 p c fact other
example : check_58d3bbc0e1b1_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_58d3bbc0e1b1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58d3bbc0e1b1_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第五条　市、县（区）卫生健康部门是院前医疗急救工作的主管部门，负责组织、协调、监督管理本行政区域内的院前医疗急救活动，履行下列职责：
（一）组织编制实施医疗急救网络设置规划；
（二）组织实施院前医疗急救服务规范和质量控制标准；
（三）对院前医疗急救机构履职情况进行指导、检查、考核；
（四）负责院前医疗急救信息化建设；
（五）开展院前医疗急救工作的宣传、教育和培训；
（六）依法查处院前医疗急救违法行为；
（七）法律、法规规定的其他职责。
分项义务 · 「市、县（区）卫生健康部门是院前医疗急救工作的主管部门，负责组织、协调、监督管理本行政区域内的院前医疗急救活动，履行下列职责：」
-/
def check_58d3bbc0e1b1_5 := review .obligation 7
theorem rule_58d3bbc0e1b1_5 (xs : List Item) :
    check_58d3bbc0e1b1_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_58d3bbc0e1b1_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_58d3bbc0e1b1_5 (List.replicate 7 .yes) = .clear := by decide
example : check_58d3bbc0e1b1_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_58d3bbc0e1b1_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第六条　市、县（区）相关部门和单位应当履行下列职责：
（一）公安机关负责依法处理扰乱院前医疗急救秩序的违法行为，协助对身份不明的患者进行身份核查认定，开展急救车辆注册登记、路检路查等日常工作，保障执行急救任务的急救车辆优先通行等；
（二）民政部门负责按照社会救助的有关规定及时做好符合社会救助条件患者的认定和救助工作；
（三）自然资源和规划部门负责协调保障急救站建设用地；
（四）人力资源和社会保障部门负责指导院前医疗急救人员招聘、待遇等工作；
（五）医疗保障部门负责制定、落实院前医疗急救医保支付政策；
（六）红十字会负责依法开展应急救护培训，普及应急救护和卫生健康知识。
发展改革、教育、工业和信息化、财政、交通运输、应急管理、城市管理、消防救援等部门按照职责做好院前医疗急救相关工作。
分项义务 · 「市、县（区）相关部门和单位应当履行下列职责：」
-/
def check_58d3bbc0e1b1_6 := review .obligation 6
theorem rule_58d3bbc0e1b1_6 (xs : List Item) :
    check_58d3bbc0e1b1_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_58d3bbc0e1b1_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_58d3bbc0e1b1_6 (List.replicate 6 .yes) = .clear := by decide
example : check_58d3bbc0e1b1_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_58d3bbc0e1b1_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第九条　市急救中心统一组织、指挥、调度本行政区域内院前医疗急救具体工作，负责龙子湖区、蚌山区、禹会区、淮上和蚌埠高新技术产业开发区、蚌埠经济开发区的院前医疗急救服务；县急救中心负责本行政区域内院前医疗急救服务，并服从市急救中心的业务指导和指挥调度。
急救中心应当履行下列职责：
（一）承担院前医疗急救任务，负责院前医疗急救的日常组织和指挥调度；
（二）承担院前医疗急救信息化建设具体工作；
（三）参与重大活动医疗保障、突发事件的紧急医疗救援工作；
（四）组织开展医疗急救专业培训和社会培训、医疗急救知识科普宣传、急救医学新技术的研究和推广；
（五）法律、法规规定的其他职责。
分项义务 · 「急救中心应当履行下列职责：」
-/
def check_58d3bbc0e1b1_9 := review .obligation 5
theorem rule_58d3bbc0e1b1_9 (xs : List Item) :
    check_58d3bbc0e1b1_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_58d3bbc0e1b1_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_58d3bbc0e1b1_9 (List.replicate 5 .yes) = .clear := by decide
example : check_58d3bbc0e1b1_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_58d3bbc0e1b1_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第十条　急救网络医院、急救站应当履行下列职责：
（一）服从急救中心的指挥调度，承担指定的院前医疗急救任务；
（二）实行院前医疗急救二十四小时值班制度；
（三）按照相关规定做好院前医疗急救资料和信息的登记、保管和上报工作；
（四）定期开展急救知识、技能培训和演练；
（五）法律、法规规定的其他职责。
分项义务 · 「急救网络医院、急救站应当履行下列职责：」
-/
def check_58d3bbc0e1b1_10 := review .obligation 5
theorem rule_58d3bbc0e1b1_10 (xs : List Item) :
    check_58d3bbc0e1b1_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_58d3bbc0e1b1_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_58d3bbc0e1b1_10 (List.replicate 5 .yes) = .clear := by decide
example : check_58d3bbc0e1b1_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_58d3bbc0e1b1_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的保护、传承、利用和发展等活动。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的保护、传承、利用和发展等活动。」
-/
def domain_c1217b4f2188_2 : Domain := ⟨"安徽省", "蚌埠市", "非物质文化遗产的保护、传承、利用和发展等活动", false⟩
def check_c1217b4f2188_2 := route domain_c1217b4f2188_2
theorem rule_c1217b4f2188_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1217b4f2188_2 p c fact other = .included ↔ territory domain_c1217b4f2188_2 p c ∧
    fact domain_c1217b4f2188_2.subject = .yes ∧ (domain_c1217b4f2188_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1217b4f2188_2 p c fact other
example : check_c1217b4f2188_2 "安徽省" "蚌埠市" (fun _ => .yes) .no = .included := by decide
example : check_c1217b4f2188_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1217b4f2188_2 "安徽省" "蚌埠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文
第六条　市、县、区人民政府文化行政主管部门负责组织、协调、监督和管理本行政区域内的非物质文化遗产工作，具体履行下列职责：
（一）编制非物质文化遗产保护和发展专项规划，报同级人民政府批准后公布实施；
（二）制定非物质文化遗产年度保护工作计划，监督非物质文化遗产项目保护规划实施；
（三）会同有关部门和单位对非物质文化遗产进行调查、收集、整理、研究和宣传；
（四）组织申报、评审、推荐非物质文化遗产代表性项目，认定代表性传承人；
（五）组织抢救濒危的非物质文化遗产项目；
（六）建设非物质文化遗产工作队伍和培养专业人才；
（七）依法查处违反非物质文化遗产法律、法规的行为；
（八）法律、法规规定的其他职责。
发展和改革、教育、经济和信息化、民族宗教、民政、财政、人力资源和社会保障、农业、商务、卫生计生、城乡规划、体育等有关行政管理部门在各自职责范围内，做好有关非物质文化遗产工作。
乡镇人民政府、街道办事处（社区服务中心）在其职责范围内做好非物质文化遗产工作。
分项义务 · 「市、县、区人民政府文化行政主管部门负责组织、协调、监督和管理本行政区域内的非物质文化遗产工作，具体履行下列职责：」
-/
def check_c1217b4f2188_6 := review .obligation 8
theorem rule_c1217b4f2188_6 (xs : List Item) :
    check_c1217b4f2188_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c1217b4f2188_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c1217b4f2188_6 (List.replicate 8 .yes) = .clear := by decide
example : check_c1217b4f2188_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_c1217b4f2188_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第二十二条　景区内禁止下列行为：
（一）在划定的水域、时段外垂钓或者游泳，携动物进入水体；
（二）在水体及沿岸清洗车辆，洗涮器具或者衣物；
（三）擅自捕捞水生动植物；
（四）在水域内炸鱼、毒鱼、电鱼；
（五）猎捕鸟类等陆生野生动物；
（六）栽植、放生外来物种和破坏景区生态平衡的本地物种；
（七）擅自驾驶摩托艇、船舶和从事空气动力飞行；
（八）损坏绿地、草坪，攀折、钉拴林木，擅自采摘花草、果实；
（九）露天烧烤，或者在山林内使用明火、丢弃火种；
（十）随地吐痰；
（十一）在景物、设施上刻划、涂污，悬挂、张贴影响景观的物品；
（十二）在道路两侧和公共场地堆放物料、摆摊设点、出店经营；
（十三）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾和建筑垃圾，或者其他固体废弃物；
（十四）其他破坏景区资源、损毁公共设施、妨碍游览、违反公共秩序的行为。
分项禁止 · 「景区内禁止下列行为：」
-/
def check_71a5902281b4_22 := review .prohibition 14
theorem rule_71a5902281b4_22 (xs : List Item) :
    check_71a5902281b4_22 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_71a5902281b4_22 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_71a5902281b4_22 (List.replicate 14 .no) = .clear := by decide
example : check_71a5902281b4_22 (List.replicate 14 .unknown) = .pending := by decide
example : check_71a5902281b4_22 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第十六条　乘客应当遵守电梯安全使用规定，不得实施下列行为：
（一）乘用明示处于禁止使用状态的电梯；
（二）乘用超过额定载荷的电梯；
（三）将电动自行车、摩托车、三轮车带入载人电梯；
（四）采用非安全方法开启电梯层门、轿厢门；
（五）用尖锐物体点击电梯按钮或者随意启动紧急报警装置；
（六）吸烟、蹦跳，或者涂改、污损、撕毁电梯使用标志、安全警示标志等；
（七）在运行的自动扶梯、自动人行道上逆行、追逐或者在出入口处滞留；
（八）损坏、拆除电梯部件及其附属设施；
（九）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（十）扰乱电梯使用秩序、危及电梯运行安全的其他行为。
监护人应当履行对被监护人安全乘用电梯的监护义务。
分项禁止 · 「乘客应当遵守电梯安全使用规定，不得实施下列行为：」
-/
def check_ec22b26bd359_16 := review .prohibition 10
theorem rule_ec22b26bd359_16 (xs : List Item) :
    check_ec22b26bd359_16 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_ec22b26bd359_16 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_ec22b26bd359_16 (List.replicate 10 .no) = .clear := by decide
example : check_ec22b26bd359_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_ec22b26bd359_16 (List.replicate 9 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
