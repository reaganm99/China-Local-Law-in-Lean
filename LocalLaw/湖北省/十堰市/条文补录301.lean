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

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二条　本条例适用于本市行政区域内住宅小区的物业服务及其监督管理活动。
本条例所称物业服务人，包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内住宅小区的物业服务及其监督管理活动。」
-/
def domain_2c1429b4073b_2 : Domain := ⟨"湖北省", "十堰市", "住宅小区的物业服务及其监督管理活动", false⟩
def check_2c1429b4073b_2 := route domain_2c1429b4073b_2
theorem rule_2c1429b4073b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c1429b4073b_2 p c fact other = .included ↔ territory domain_2c1429b4073b_2 p c ∧
    fact domain_2c1429b4073b_2.subject = .yes ∧ (domain_2c1429b4073b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c1429b4073b_2 p c fact other
example : check_2c1429b4073b_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_2c1429b4073b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c1429b4073b_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第二十五条　业主委员会委员应当认真履行职责，不得有下列行为：
（一）拒绝、放弃履行委员职责；
（二）擅自动用专项维修资金、公共收益，或者侵占、挪用业主共有财物；
（三）索取或者非法收受物业服务人、有利害关系的单位或者个人提供的利益，接受减免物业费或者其他费用；
（四）违规使用业主大会、业主委员会印章或者以业主大会、业主委员会名义对外活动；
（五）转移、隐匿、篡改、毁弃或者拒绝提供物业管理有关文件、资料；
（六）打击、报复、诽谤、陷害有关投诉、举报人；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）本人和本人的配偶、父母、子女在为本物业区域提供服务的物业服务人中任职；
（九）其他损害业主共同利益或者妨碍公正履职的行为。
业主委员会委员违反前款规定的，业主委员会应当提请业主大会终止其委员资格；业主委员会未提请的，由街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会终止其委员资格。业主发现业主委员会委员有违反前款规定的，可以向业主委员会或者街道办事处、乡镇人民政府反映。
分项禁止 · 「业主委员会委员应当认真履行职责，不得有下列行为：」
-/
def check_2c1429b4073b_25 := review .prohibition 9
theorem rule_2c1429b4073b_25 (xs : List Item) :
    check_2c1429b4073b_25 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_2c1429b4073b_25 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_2c1429b4073b_25 (List.replicate 9 .no) = .clear := by decide
example : check_2c1429b4073b_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_2c1429b4073b_25 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第四十条　物业区域内有下列情形之一的，物业服务人应当采取应急措施，同时按照有关规定及时向街道办事处、乡镇人民政府或者相关部门、专业经营单位报告：
（一）发生火灾、燃气泄漏、水患、爆炸或者自然灾害；
（二）发生传染病疫情或者群体性不明原因疾病；
（三）建筑物及其附属设施设备出现安全隐患，严重危及业主、物业使用人及建筑物安全；
（四）物业服务人员撤离物业区域，造成物业服务中断，严重影响业主和物业使用人正常生活；
（五）其他可能对业主、物业使用人正常生活造成严重影响的隐患或者事件。
因建设单位施工、物业维护不当、业主违规改造、工程建设等人为活动造成的灾害，由行为人或者相关单位承担责任；危及公共安全的，县（市、区）人民政府应当立即启动应急预案，采取应急措施，消除安全隐患，所产生的费用依法向责任方追偿。
列举情形之一 · 「物业区域内有下列情形之一的，物业服务人应当采取应急措施，同时按照有关规定及时向街道办事处、乡镇人民政府或者相关部门、专业经营单位报告：」
-/
def check_2c1429b4073b_40 := review .alternative 5
theorem rule_2c1429b4073b_40 (xs : List Item) :
    check_2c1429b4073b_40 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_2c1429b4073b_40 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_2c1429b4073b_40 (List.replicate 5 .no) = .clear := by decide
example : check_2c1429b4073b_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_2c1429b4073b_40 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文
第四十三条　物业区域内禁止下列行为：
（一）损坏或者擅自改变房屋承重结构、主体结构，扩大承重墙上原有的门窗尺寸；
（二）将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、餐厅、厨房、卧室、书房的上方；
（三）擅自下挖建筑物内底层地面；
（四）破坏或者擅自改变房屋外观；
（五）应当取得建设工程规划许可证但未取得或者未按照建设工程规划许可证的规定建设建筑物、构筑物或者其他设施；
（六）超荷载存放、铺设物品，严重危害房屋安全；
（七）擅自占用、处分架空层、设备层等共用部位、共用设施设备；
（八）擅自占用、挖掘物业区域内道路、场地，损毁树木、绿地；
（九）违反安全标准存放易燃、易爆、剧毒、放射性等危险物品，擅自占压、迁移燃气管道，损坏或者擅自停用公共消防设施和器材，妨碍公共通道、安全出口、消防通道畅通；
（十）随意弃置垃圾、排放污水、高空抛物或者露天焚烧杂物，制造超过规定标准的噪声、振动、光源等；
（十一）擅自架设电线、电缆；
（十二）在建筑物、构筑物上乱悬挂、张贴、涂写、刻画，擅自在楼道、消防通道等共用部位堆放物品；
（十三）违反规定停放车辆；
（十四）违反消防安全管理规定为电动汽车、电动自行车充电；
（十五）违反规定饲养动物或者种植植物；
（十六）法律法规、规章和管理规约禁止的其他行为。
分项禁止 · 「物业区域内禁止下列行为：」
-/
def check_2c1429b4073b_43 := review .prohibition 16
theorem rule_2c1429b4073b_43 (xs : List Item) :
    check_2c1429b4073b_43 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_2c1429b4073b_43 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_2c1429b4073b_43 (List.replicate 16 .no) = .clear := by decide
example : check_2c1429b4073b_43 (List.replicate 16 .unknown) = .pending := by decide
example : check_2c1429b4073b_43 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第二条　本条例适用于本市行政区域内农业面源污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内农业面源污染防治及其监督管理活动。」
-/
def domain_2fa121d39c19_2 : Domain := ⟨"湖北省", "十堰市", "农业面源污染防治及其监督管理活动", false⟩
def check_2fa121d39c19_2 := route domain_2fa121d39c19_2
theorem rule_2fa121d39c19_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2fa121d39c19_2 p c fact other = .included ↔ territory domain_2fa121d39c19_2 p c ∧
    fact domain_2fa121d39c19_2.subject = .yes ∧ (domain_2fa121d39c19_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2fa121d39c19_2 p c fact other
example : check_2fa121d39c19_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_2fa121d39c19_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2fa121d39c19_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第二十六条　生态环境主管部门依法履行下列职责：
（一）编制实施畜禽养殖污染防治规划；
（二）监督指导畜禽养殖场、养殖专业户、水产养殖场开展生态环境监测；
（三）规范陆基设施水产养殖尾水排污口设置，监督养殖尾水达标排放；
（四）开展生态环境影响评价与排污许可审批，涉及农业面源污染的应当征求相关部门意见；
（五）会同农业农村、水利和湖泊等主管部门对农业面源污染控制断面生态环境质量进行动态监测，并向本级人民政府报告监测结果；
（六）法律法规规定的其他职责。
生态环境主管部门依照《中华人民共和国行政处罚法》，可以在其法定权限内书面委托符合法定条件的组织实施行政处罚。
分项义务 · 「生态环境主管部门依法履行下列职责：」
-/
def check_2fa121d39c19_26 := review .obligation 6
theorem rule_2fa121d39c19_26 (xs : List Item) :
    check_2fa121d39c19_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2fa121d39c19_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2fa121d39c19_26 (List.replicate 6 .yes) = .clear := by decide
example : check_2fa121d39c19_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_2fa121d39c19_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文
第二十七条　农业农村主管部门依法履行下列职责：
（一）对农业投入品使用进行监督管理，建立健全安全使用制度，指导农业生产经营者科学使用；
（二）开展农业废弃物的资源化利用，建设废弃物回收利用体系，引进、示范、推广相关技术与服务；
（三）负责畜禽养殖废弃物综合利用的指导和服务，制定指导性意见，加强对畜禽养殖的监督管理，指导畜禽生产经营者改善畜禽繁育、饲养、运输、屠宰的条件和环境，建设与畜禽粪污无害化处理和资源化利用相适应的设施设备，在职责范围内做好畜禽养殖污染防治相关工作；
（四）根据养殖水域滩涂规划，科学确定水产养殖范围、规模、品种、密度和方式，推广标准化水产养殖技术和健康养殖模式；
（五）推进农业面源污染调查评估，探索推广区域农业面源污染综合治理模式；
（六）以丹江口水库、汉江干流沿线区域为重点，会同生态环境主管部门探索开展农田氮磷流失试点监测、区域农区农业面源污染在线监测；
（七）法律法规规定的其他职责。
分项义务 · 「农业农村主管部门依法履行下列职责：」
-/
def check_2fa121d39c19_27 := review .obligation 7
theorem rule_2fa121d39c19_27 (xs : List Item) :
    check_2fa121d39c19_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2fa121d39c19_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2fa121d39c19_27 (List.replicate 7 .yes) = .clear := by decide
example : check_2fa121d39c19_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_2fa121d39c19_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文
第二条　本条例适用于本市行政区域内恐龙地质遗迹的保护、利用与管理等相关活动。
地域和事项 · 「本条例适用于本市行政区域内恐龙地质遗迹的保护、利用与管理等相关活动。」
-/
def domain_3641c42cccde_2 : Domain := ⟨"湖北省", "十堰市", "恐龙地质遗迹的保护、利用与管理等相关活动", false⟩
def check_3641c42cccde_2 := route domain_3641c42cccde_2
theorem rule_3641c42cccde_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3641c42cccde_2 p c fact other = .included ↔ territory domain_3641c42cccde_2 p c ∧
    fact domain_3641c42cccde_2.subject = .yes ∧ (domain_3641c42cccde_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3641c42cccde_2 p c fact other
example : check_3641c42cccde_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_3641c42cccde_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3641c42cccde_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第二条　本条例适用于本市行政区域内户外广告和招牌的设置与监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内户外广告和招牌的设置与监督管理活动。」
-/
def domain_cc817380cd62_2 : Domain := ⟨"湖北省", "十堰市", "户外广告和招牌的设置与监督管理活动", false⟩
def check_cc817380cd62_2 := route domain_cc817380cd62_2
theorem rule_cc817380cd62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc817380cd62_2 p c fact other = .included ↔ territory domain_cc817380cd62_2 p c ∧
    fact domain_cc817380cd62_2.subject = .yes ∧ (domain_cc817380cd62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc817380cd62_2 p c fact other
example : check_cc817380cd62_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_cc817380cd62_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc817380cd62_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第九条　户外广告设置应当符合下列规定：
（一）户外广告设置专项规划；
（二）安全技术规范和标准；
（三）城市户外广告设施技术规范；
（四）环保和节能要求；
（五）法律法规规定的其他要求。
分项义务 · 「户外广告设置应当符合下列规定：」
-/
def check_cc817380cd62_9 := review .obligation 5
theorem rule_cc817380cd62_9 (xs : List Item) :
    check_cc817380cd62_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc817380cd62_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc817380cd62_9 (List.replicate 5 .yes) = .clear := by decide
example : check_cc817380cd62_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc817380cd62_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文
第十五条　申请大型户外广告设置许可，应当提交下列材料：
（一）设置申请表；
（二）营业执照或者其他证明主体资格合法有效的材料；
（三）设置载体使用权证明；
（四）安全评估报告；
（五）法律法规规定的其他材料。
分项义务 · 「申请大型户外广告设置许可，应当提交下列材料：」
-/
def check_cc817380cd62_15 := review .obligation 5
theorem rule_cc817380cd62_15 (xs : List Item) :
    check_cc817380cd62_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc817380cd62_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc817380cd62_15 (List.replicate 5 .yes) = .clear := by decide
example : check_cc817380cd62_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc817380cd62_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第二条　本条例适用于本市行政区域内扬尘污染的防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染的防治及其监督管理活动。」
-/
def domain_9ac9a2dbc9d8_2 : Domain := ⟨"湖北省", "十堰市", "扬尘污染的防治及其监督管理活动", false⟩
def check_9ac9a2dbc9d8_2 := route domain_9ac9a2dbc9d8_2
theorem rule_9ac9a2dbc9d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ac9a2dbc9d8_2 p c fact other = .included ↔ territory domain_9ac9a2dbc9d8_2 p c ∧
    fact domain_9ac9a2dbc9d8_2.subject = .yes ∧ (domain_9ac9a2dbc9d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ac9a2dbc9d8_2 p c fact other
example : check_9ac9a2dbc9d8_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_9ac9a2dbc9d8_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ac9a2dbc9d8_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第十一条　工程建设单位承担建设过程中的扬尘污染防治责任，应当遵守下列规定：
（一）将扬尘污染防治费用作为不可竞争费用列入工程造价，足额支付；
（二）在施工承包合同中明确施工单位扬尘污染防治责任，对施工单位未按照扬尘污染防治方案施工的，要求施工单位立即改正；
（三）暂时不能开工建设的，应当及时对施工工地内的裸露地面进行覆盖；超过三个月不能开工建设的，进行绿化、铺装或者遮盖；
（四）法律法规规定的其他职责。
分项义务 · 「工程建设单位承担建设过程中的扬尘污染防治责任，应当遵守下列规定：」
-/
def check_9ac9a2dbc9d8_11 := review .obligation 4
theorem rule_9ac9a2dbc9d8_11 (xs : List Item) :
    check_9ac9a2dbc9d8_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ac9a2dbc9d8_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ac9a2dbc9d8_11 (List.replicate 4 .yes) = .clear := by decide
example : check_9ac9a2dbc9d8_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ac9a2dbc9d8_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第十二条　工程施工单位应当遵守下列规定：
（一）制定扬尘污染防治方案，严格执行扬尘污染防治措施，在开工前向扬尘污染防治监督管理主管部门备案；
（二）对扬尘污染防治费用支出明细作出预算，专款专用，建立扬尘污染防治措施实施情况台账；
（三）按照规定安装扬尘在线监测设施并保证正常运行，不得擅自闲置、拆除；
（四）在施工工地出口设置扬尘污染防治公示牌，公示扬尘污染防治措施、负责人、扬尘污染防治监督管理主管部门等信息，接受社会监督；
（五）法律法规规定的其他职责。
分项义务 · 「工程施工单位应当遵守下列规定：」
-/
def check_9ac9a2dbc9d8_12 := review .obligation 5
theorem rule_9ac9a2dbc9d8_12 (xs : List Item) :
    check_9ac9a2dbc9d8_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ac9a2dbc9d8_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ac9a2dbc9d8_12 (List.replicate 5 .yes) = .clear := by decide
example : check_9ac9a2dbc9d8_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ac9a2dbc9d8_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第十五条　房屋建筑施工除符合本条例第十四条的要求外，还应当遵守下列规定：
（一）工地位于城市主要干道、景观地区、繁华区域的，围挡（墙）高度不低于2.5米；其余区域的，围挡（墙）高度不低于1.8米；
（二）施工现场出入口、主要道路、加工区等场地进行硬化处理；
（三）建筑施工脚手架外侧应当设置密目防尘网（布），拆除时采取洒水、喷淋等措施，禁止高空抛掷、扬撒；
（四）城市规划区内应当使用预拌混凝土、预拌水稳混合料和预拌砂浆。
分项义务 · 「房屋建筑施工除符合本条例第十四条的要求外，还应当遵守下列规定：」
-/
def check_9ac9a2dbc9d8_15 := review .obligation 4
theorem rule_9ac9a2dbc9d8_15 (xs : List Item) :
    check_9ac9a2dbc9d8_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ac9a2dbc9d8_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ac9a2dbc9d8_15 (List.replicate 4 .yes) = .clear := by decide
example : check_9ac9a2dbc9d8_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ac9a2dbc9d8_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第二十条　预拌混凝土和预拌砂浆等建筑材料生产企业，应当采取下列措施：
（一）物料堆场采取建设密闭罩棚、挡风墙等永久性防尘措施，场外堆存的砂子、石子应当覆盖防尘网（布）；
（二）装卸物料的操作区域设置喷淋装置对砂石进行预湿处理，罐车安装防止水泥浆撒漏的接料装置。
分项义务 · 「预拌混凝土和预拌砂浆等建筑材料生产企业，应当采取下列措施：」
-/
def check_9ac9a2dbc9d8_20 := review .obligation 2
theorem rule_9ac9a2dbc9d8_20 (xs : List Item) :
    check_9ac9a2dbc9d8_20 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_9ac9a2dbc9d8_20 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_9ac9a2dbc9d8_20 (List.replicate 2 .yes) = .clear := by decide
example : check_9ac9a2dbc9d8_20 (List.replicate 2 .unknown) = .pending := by decide
example : check_9ac9a2dbc9d8_20 (List.replicate 1 .no) = .wrongCount := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第二十三条　城市道路园林绿化施工、建设单位实施绿化作业，应当遵守下列规定：
（一）当日绿化作业完成后，及时清理作业现场；泥土等垃圾不能及时清运的，应当覆盖；
（二）栽植行道树，挖出树穴后不能及时栽植的，对种植土进行覆盖；
（三）道路中心隔离带、分车带以及路边实施绿化，回填土边缘不得高于路缘石；
（四）绿化带、行道树下的裸露土地应当覆盖或者绿化。
分项义务 · 「城市道路园林绿化施工、建设单位实施绿化作业，应当遵守下列规定：」
-/
def check_9ac9a2dbc9d8_23 := review .obligation 4
theorem rule_9ac9a2dbc9d8_23 (xs : List Item) :
    check_9ac9a2dbc9d8_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ac9a2dbc9d8_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ac9a2dbc9d8_23 (List.replicate 4 .yes) = .clear := by decide
example : check_9ac9a2dbc9d8_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ac9a2dbc9d8_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文
第二十四条　矿产资源开采、加工、矿区生态修复等应当采取下列措施：
（一）露天开采、加工矿产资源采取洒水、喷淋、集中开采、运输道路硬化、绿化等措施；
（二）矿山企业对采矿场、排岩场等场地的运输道路进行铺装或者硬化处理，并及时清扫、洒水；
（三）排岩优先采取外围排岩、及时绿化的作业方式，作业时采取洒水、喷淋等措施；
（四）尾矿区、排岩场采取设置围挡、覆盖防尘网（布）、复绿等措施，防治扬尘污染；
（五）法律法规规定的其他措施。
分项义务 · 「矿产资源开采、加工、矿区生态修复等应当采取下列措施：」
-/
def check_9ac9a2dbc9d8_24 := review .obligation 5
theorem rule_9ac9a2dbc9d8_24 (xs : List Item) :
    check_9ac9a2dbc9d8_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ac9a2dbc9d8_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ac9a2dbc9d8_24 (List.replicate 5 .yes) = .clear := by decide
example : check_9ac9a2dbc9d8_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ac9a2dbc9d8_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守法律法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，尊重他人合法权利和自由，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_5a029a726531_2 : Domain := ⟨"湖北省", "十堰市", "的文明行为促进工作", false⟩
def check_5a029a726531_2 := route domain_5a029a726531_2
theorem rule_5a029a726531_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a029a726531_2 p c fact other = .included ↔ territory domain_5a029a726531_2 p c ∧
    fact domain_5a029a726531_2.subject = .yes ∧ (domain_5a029a726531_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a029a726531_2 p c fact other
example : check_5a029a726531_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_5a029a726531_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a029a726531_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文
第五条　市、县（市、区）精神文明建设工作机构统筹推进辖区内的文明行为促进工作，履行下列职责：
（一）拟订文明行为促进工作规划以及年度计划；
（二）指导、协调相关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）定期评估和通报文明行为促进工作情况；
（五）办理文明行为促进工作的建议、投诉；
（六）其他文明行为促进工作。
分项义务 · 「市、县（市、区）精神文明建设工作机构统筹推进辖区内的文明行为促进工作，履行下列职责：」
-/
def check_5a029a726531_5 := review .obligation 6
theorem rule_5a029a726531_5 (xs : List Item) :
    check_5a029a726531_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a029a726531_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a029a726531_5 (List.replicate 6 .yes) = .clear := by decide
example : check_5a029a726531_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a029a726531_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第二十五条　瓶装燃气经营者应当遵守下列规定：
（一）瓶装燃气供应站建设符合国家相关标准；
（二）仅限充装自有产权的气瓶，气瓶上标明供气单位名称和统一服务电话；
（三）为气瓶安装追溯码，运用燃气经营服务信息系统对气瓶充装、储存、配送、检测、使用环境、报废全过程进行记录和管理；
（四）严格执行实名制销售，将服务用户情况纳入燃气经营服务信息系统，定期向燃气主管部门报送；
（五）及时开展气瓶残液抽残处理；
（六）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_0a8b83b4af27_25 := review .obligation 6
theorem rule_0a8b83b4af27_25 (xs : List Item) :
    check_0a8b83b4af27_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0a8b83b4af27_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0a8b83b4af27_25 (List.replicate 6 .yes) = .clear := by decide
example : check_0a8b83b4af27_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_0a8b83b4af27_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文
第二十八条　燃气汽车加气站经营者应当遵守下列规定：
（一）燃气汽车加气站应当按照危险等级划分区域，并在区域显著位置悬挂危险等级标志；
（二）在加气场所的明显位置张贴安全须知；
（三）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；
（四）不得向超期未检验、检验不合格，或者超过设计使用年限的车用气瓶充装燃气；
（五）未经许可不得充装车用气瓶以外的其他装置；
（六）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气；
（七）法律、法规的其他规定。
燃气汽车所有者或者使用者应当定期对车用气瓶和燃气专用装置进行安全检测、维护和保养，确保车辆用气的安全性和稳定性。
分项义务 · 「燃气汽车加气站经营者应当遵守下列规定：」
-/
def check_0a8b83b4af27_28 := review .obligation 7
theorem rule_0a8b83b4af27_28 (xs : List Item) :
    check_0a8b83b4af27_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0a8b83b4af27_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0a8b83b4af27_28 (List.replicate 7 .yes) = .clear := by decide
example : check_0a8b83b4af27_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_0a8b83b4af27_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文
第四条　市人民政府统一领导、组织全市生态文明建设工作，履行下列职责：
（一）制定生态文明建设指标体系、目标责任体系、考核办法和奖惩机制；
（二）制定资源有偿使用、生态产业扶持办法；
（三）建立资源总量管理和全面节约制度，制定生态保护补偿措施；
（四）建立社会资本参与生态环境保护的市场化机制，制定政府购买服务开展生态环境污染第三方治理的办法；
（五）建立生态环境破坏应急反应和生态环境污染公共监测预警机制，组织制定应急和预警方案；
（六）制定生态环境损害赔偿和生态修复的办法；
（七）其他与生态文明建设相关的职责。
县（市、区）人民政府、乡镇人民政府（街道办事处）负责组织实施本行政区域内的生态文明建设工作。
分项义务 · 「市人民政府统一领导、组织全市生态文明建设工作，履行下列职责：」
-/
def check_c55f873407d4_4 := review .obligation 7
theorem rule_c55f873407d4_4 (xs : List Item) :
    check_c55f873407d4_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c55f873407d4_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c55f873407d4_4 (List.replicate 7 .yes) = .clear := by decide
example : check_c55f873407d4_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_c55f873407d4_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文
第二条　本条例适用于本市行政区域内绿松石资源保护、利用及其监督管理活动。
本条例所称绿松石，是指一种含水铜铝磷酸盐的隐晶质矿物集合体。
地域和事项 · 「本条例适用于本市行政区域内绿松石资源保护、利用及其监督管理活动。」
-/
def domain_b0528f446874_2 : Domain := ⟨"湖北省", "十堰市", "绿松石资源保护、利用及其监督管理活动", false⟩
def check_b0528f446874_2 := route domain_b0528f446874_2
theorem rule_b0528f446874_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0528f446874_2 p c fact other = .included ↔ territory domain_b0528f446874_2 p c ∧
    fact domain_b0528f446874_2.subject = .yes ∧ (domain_b0528f446874_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0528f446874_2 p c fact other
example : check_b0528f446874_2 "湖北省" "十堰市" (fun _ => .yes) .no = .included := by decide
example : check_b0528f446874_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0528f446874_2 "湖北省" "十堰市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文
第六条　开采绿松石资源应当符合下列规定：
（一）依法取得采矿许可证和安全生产许可证；
（二）开采行为、作业环境、防护设备设施、应急预案、水土保持方案等应当符合相关法律法规的规定和安全生产要求，建设项目中防治污染的设施、安全防护设施必须与主体工程同时设计、同时施工、同时投产使用；
（三）采取科学合理的开采顺序、开采方法和选矿工艺，开采回采率、选矿回收率、综合利用率应当达到矿山设计要求或者省自然资源主管部门核定的指标；
（四）设置专用贮存场所集中收集、统一处置处理矿渣、废石等固体废物，采取防护性措施收集和处理产生的废水，防止土壤及地表水、地下水污染；
（五）在采矿许可证规定的期限内开采或者依法办理延续登记手续；
（六）建立采矿工程、安全工程、开采回采率、选矿回收率、综合利用率考核、矿产品生产与销售、生态环境恢复等台账，配合政府有关部门监管；
（七）依照有关规定提取矿区生态修复费用，由采矿权人按照经批准的矿区生态修复方案进行矿区生态修复；
（八）法律法规的其他相关规定。
分项义务 · 「开采绿松石资源应当符合下列规定：」
-/
def check_b0528f446874_6 := review .obligation 8
theorem rule_b0528f446874_6 (xs : List Item) :
    check_b0528f446874_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b0528f446874_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b0528f446874_6 (List.replicate 8 .yes) = .clear := by decide
example : check_b0528f446874_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_b0528f446874_6 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
