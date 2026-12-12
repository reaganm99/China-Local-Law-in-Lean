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

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二条　本条例适用于本市行政区域内住宅小区的物业服务、管理及其监督活动。
本条例所称物业服务人，包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内住宅小区的物业服务、管理及其监督活动。」
-/
def domain_9f9e3262f5df_2 : Domain := ⟨"湖北省", "随州市", "住宅小区的物业服务、管理及其监督活动", false⟩
def check_9f9e3262f5df_2 := route domain_9f9e3262f5df_2
theorem rule_9f9e3262f5df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f9e3262f5df_2 p c fact other = .included ↔ territory domain_9f9e3262f5df_2 p c ∧
    fact domain_9f9e3262f5df_2.subject = .yes ∧ (domain_9f9e3262f5df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f9e3262f5df_2 p c fact other
example : check_9f9e3262f5df_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_9f9e3262f5df_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f9e3262f5df_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第五条　市住房和城市更新部门、县（市、区）住房和城乡建设部门（以下统称物业主管部门）负责本行政区域内物业服务活动的监督管理工作，履行下列职责：
（一）制定物业管理相关政策措施并组织实施；
（二）对物业服务人服务质量进行监督管理，建立物业服务人信用激励和惩戒制度，组织相关考核评价；
（三）建立健全物业服务和管理电子信息平台；
（四）对物业承接查验、物业服务人退出交接活动进行指导和监督；
（五）制定（临时）管理规约、业主大会议事规则、物业服务合同、承接查验协议等示范文本和相关标准；
（六）对住宅专项维修资金的交存、使用进行监督管理；
（七）指导和监督物业行业协会制定和实施自律性规范；
（八）组织、指导物业管理培训与宣传工作；
（九）处理物业服务中的投诉和举报；
（十）法律、法规规定的其他职责。
发展改革、教育、公安、民政、司法行政、自然资源和城乡建设、生态环境、市场监督管理、人民防空、城市管理、消防等部门按照各自职责，做好物业管理相关工作。
分项义务 · 「市住房和城市更新部门、县（市、区）住房和城乡建设部门（以下统称物业主管部门）负责本行政区域内物业服务活动的监督管理工作，履行下列职责：」
-/
def check_9f9e3262f5df_5 := review .obligation 10
theorem rule_9f9e3262f5df_5 (xs : List Item) :
    check_9f9e3262f5df_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_9f9e3262f5df_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_9f9e3262f5df_5 (List.replicate 10 .yes) = .clear := by decide
example : check_9f9e3262f5df_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_9f9e3262f5df_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第六条　街道办事处、乡镇人民政府应当按照国家和省的规定做好物业服务和管理相关工作，履行下列职责：
（一）组织、指导业主成立业主大会、选举业主委员会、组建物业管理委员会；
（二）监督业主大会、业主委员会、物业管理委员会依法履行职责，组织开展业主委员会评价工作；
（三）建立物业服务和管理联席会议制度，及时协调解决物业服务和管理相关问题；
（四）按照赋予的综合行政执法权限，依法处理住宅小区内的违法行为；
（五）建立健全物业服务纠纷多元解决机制，及时调处、化解物业服务矛盾纠纷；
（六）法律、法规规定的其他职责。
居（村）民委员会协助街道办事处、乡镇人民政府做好物业服务和管理相关工作。
分项义务 · 「街道办事处、乡镇人民政府应当按照国家和省的规定做好物业服务和管理相关工作，履行下列职责：」
-/
def check_9f9e3262f5df_6 := review .obligation 6
theorem rule_9f9e3262f5df_6 (xs : List Item) :
    check_9f9e3262f5df_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9f9e3262f5df_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9f9e3262f5df_6 (List.replicate 6 .yes) = .clear := by decide
example : check_9f9e3262f5df_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_9f9e3262f5df_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第十六条　业主委员会成员应当认真履行职责、承担业主委员会安排的工作任务，不得有下列行为：
（一）拒绝、放弃履行委员职责或者阻挠业主委员会履行职责；
（二）擅自动用建筑物及其附属设施的住宅专项维修资金、公共收益，或者侵占、挪用业主共有财物；
（三）利用职务上的便利，索取或者非法收受物业服务人、有利害关系的单位或者个人提供的利益，接受减免物业费或者其他费用；
（四）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（五）违规使用业主大会、业主委员会印章或者以业主大会、业主委员会名义对外活动；
（六）转移、隐匿、篡改、毁弃或者拒绝提供物业管理有关文件、资料；
（七）打击、报复、诽谤、陷害有关投诉、举报人；
（八）其他损害业主共同利益或者妨碍公正履职的行为。
业主委员会成员违反前款规定的，业主委员会应当提请业主大会终止其成员资格；业主委员会未提请的，由街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会终止其成员资格。
分项禁止 · 「业主委员会成员应当认真履行职责、承担业主委员会安排的工作任务，不得有下列行为：」
-/
def check_9f9e3262f5df_16 := review .prohibition 8
theorem rule_9f9e3262f5df_16 (xs : List Item) :
    check_9f9e3262f5df_16 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_9f9e3262f5df_16 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_9f9e3262f5df_16 (List.replicate 8 .no) = .clear := by decide
example : check_9f9e3262f5df_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_9f9e3262f5df_16 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二十八条　物业服务人在物业服务活动中应当履行下列义务：
（一）按照物业服务合同、国家有关物业服务的规定提供物业服务；
（二）在业主、物业使用人使用物业前，将物业的共用部位、共用设施设备的使用方法、维护要求、注意事项等有关规定书面告知业主、物业使用人；
（三）落实安防人员、设施及安保措施，确保安防监控设施正常运转，按照法律、法规规定和物业服务合同约定做好住宅小区内的安全防范工作；
（四）维护住宅小区环境卫生，引导业主进行垃圾分类处理；
（五）定期对物业的共用部位、共用设施设备进行养护，按照物业服务合同约定组织维修；
（六）做好物业维修、养护、更新及其费用收支的各项记录，妥善保管物业档案资料和有关财务账册，建立电子信息档案，为业主提供免费查询服务；
（七）建立和完善物业服务工作应急预案，实行二十四小时值班制，及时处理物业服务中的突发事件；
（八）听取业主委员会、业主、物业使用人的意见，改进和完善物业服务；
（九）法律、法规规定和物业服务合同约定的其他义务。
突发公共事件应对期间，物业服务人应当服从统一指挥，配合居（村）民委员会协助街道办事处、乡镇人民政府和相关部门开展工作，依法落实各项应急措施。
分项义务 · 「物业服务人在物业服务活动中应当履行下列义务：」
-/
def check_9f9e3262f5df_28 := review .obligation 9
theorem rule_9f9e3262f5df_28 (xs : List Item) :
    check_9f9e3262f5df_28 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9f9e3262f5df_28 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9f9e3262f5df_28 (List.replicate 9 .yes) = .clear := by decide
example : check_9f9e3262f5df_28 (List.replicate 9 .unknown) = .pending := by decide
example : check_9f9e3262f5df_28 (List.replicate 8 .no) = .wrongCount := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第三十八条　住宅小区内禁止下列行为：
（一）损坏或者擅自改变房屋承重结构、主体结构，改变承重墙上原有门窗位置，扩大承重墙上原有的门窗尺寸；
（二）将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、厨房、卧室、书房的上方；
（三）违法建设建筑物、构筑物和装饰物，破坏或者擅自改变房屋外观，擅自改变架空层、设备层等共用部位、共用设施设备规划用途，擅自占用、处分共用部位、共用设施设备；
（四）擅自下挖建筑物内底层地面，擅自占用、挖掘住宅小区内道路、场地、公共绿地或者移植、砍伐小区内的绿植、树木等；
（五）超荷载存放、铺设物品，严重危害房屋安全；
（六）违反安全标准存放易燃、易爆、剧毒、放射性等危险物品，擅自占压、迁移燃气管道，损坏或者擅自停用公共消防设施和器材，妨碍公共通道、安全出口、消防通道畅通；
（七）随意丢弃垃圾、排放污水、高空抛物或者露天焚烧杂物，制造超过规定标准的噪声、振动、光源等；
（八）擅自架设电线、电缆为车辆充电或者建设车辆充电设施，在建筑物、构筑物上悬挂、张贴、涂写、刻画，占用公共门厅、楼梯间、走廊、楼道等公共区域；
（九）违反规定停放车辆；
（十）违反规定出租房屋，将住宅改为经营用房；
（十一）违反规定饲养动物或者种植植物；
（十二）法律、法规和管理规约禁止的其他行为。
有前款所列行为的，物业服务人应当及时劝阻、制止；劝阻、制止无效的，应当及时向业主委员会、居（村）民委员会、街道办事处、乡镇人民政府和有关行政主管部门报告，街道办事处、乡镇人民政府和有关行政主管部门应当依法及时处理；业主、物业使用人对侵害自己合法权益的行为，可以依法向人民法院提起诉讼；业主委员会对侵害业主共同利益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「住宅小区内禁止下列行为：」
-/
def check_9f9e3262f5df_38 := review .prohibition 12
theorem rule_9f9e3262f5df_38 (xs : List Item) :
    check_9f9e3262f5df_38 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_9f9e3262f5df_38 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_9f9e3262f5df_38 (List.replicate 12 .no) = .clear := by decide
example : check_9f9e3262f5df_38 (List.replicate 12 .unknown) = .pending := by decide
example : check_9f9e3262f5df_38 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第二条　本市行政区域内历史文化街区和历史建筑的确定、保护及管理，适用本条例。
地域和事项 · 「本市行政区域内历史文化街区和历史建筑的确定、保护及管理，适用本条例。」
-/
def domain_9c8f83b0b965_2 : Domain := ⟨"湖北省", "随州市", "历史文化街区和历史建筑的确定、保护及管理", false⟩
def check_9c8f83b0b965_2 := route domain_9c8f83b0b965_2
theorem rule_9c8f83b0b965_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c8f83b0b965_2 p c fact other = .included ↔ territory domain_9c8f83b0b965_2 p c ∧
    fact domain_9c8f83b0b965_2.subject = .yes ∧ (domain_9c8f83b0b965_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c8f83b0b965_2 p c fact other
example : check_9c8f83b0b965_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_9c8f83b0b965_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c8f83b0b965_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第十七条　历史文化街区保护规划应当包括下列内容：
（一）评估历史文化价值、特点和存在问题；
（二）确定保护原则和保护内容；
（三）确定保护范围，包括核心保护范围和建设控制地带界线，制定相应的保护控制措施；
（四）提出保护范围内建（构）筑物和环境要素的分类保护整治要求，对历史建筑进行编号，分别提出保护利用的内容和要求；
（五）提出延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施；
（六）提出改善交通等基础设施、公共服务设施、居住环境的规划方案；
（七）提出规划实施保障措施。
分项义务 · 「历史文化街区保护规划应当包括下列内容：」
-/
def check_9c8f83b0b965_17 := review .obligation 7
theorem rule_9c8f83b0b965_17 (xs : List Item) :
    check_9c8f83b0b965_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9c8f83b0b965_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9c8f83b0b965_17 (List.replicate 7 .yes) = .clear := by decide
example : check_9c8f83b0b965_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_9c8f83b0b965_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第二十七条　在历史建筑的保护范围内进行的建设施工活动，应当符合下列规定：
（一）不得新建、扩建建（构）筑物，因保护历史建筑确需建造或者改造历史建筑附属设施的，应当符合保护图则要求，并履行报批手续；
（二）不得从事损坏历史建筑主体承重结构和其他危害历史建筑安全的活动；
（三）在历史建筑上设置牌匾、景观灯等外部设施的，应当符合保护图则要求，并与该建筑外部造型及周围环境相协调；
（四）进行道路、交通建设和燃气、供水、供电、通信等管线施工的，有关行政主管部门在依法审批前应当征求住房和城乡建设、自然资源和规划、文化和旅游等部门的意见。
建设单位和施工单位应当在住房和城乡建设部门的指导下采取有效措施，避免对历史建筑造成损害；造成损害的，应当承担赔偿或者修复责任。
分项义务 · 「在历史建筑的保护范围内进行的建设施工活动，应当符合下列规定：」
-/
def check_9c8f83b0b965_27 := review .obligation 4
theorem rule_9c8f83b0b965_27 (xs : List Item) :
    check_9c8f83b0b965_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9c8f83b0b965_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9c8f83b0b965_27 (List.replicate 4 .yes) = .clear := by decide
example : check_9c8f83b0b965_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_9c8f83b0b965_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文
第二条　本条例适用于本市行政区域内古银杏树的保护管理等工作。
前款所称古银杏树是指树龄在一百年以上的银杏树。
地域和事项 · 「本条例适用于本市行政区域内古银杏树的保护管理等工作。」
-/
def domain_c530c4d65959_2 : Domain := ⟨"湖北省", "随州市", "古银杏树的保护管理等工作", false⟩
def check_c530c4d65959_2 := route domain_c530c4d65959_2
theorem rule_c530c4d65959_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c530c4d65959_2 p c fact other = .included ↔ territory domain_c530c4d65959_2 p c ∧
    fact domain_c530c4d65959_2.subject = .yes ∧ (domain_c530c4d65959_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c530c4d65959_2 p c fact other
example : check_c530c4d65959_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_c530c4d65959_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c530c4d65959_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第十一条　饮用水水源准保护区内禁止下列行为：
（一）破坏水源林、护岸林、与水源保护相关植被以及其他破坏水环境生态平衡的活动；
（二）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（三）向水体排放、倾倒工业废渣、垃圾、粪便和其它废弃物；
（四）使用剧毒、高毒和高残留农药（含除草剂）；
（五）围栏围网、投肥、投粪、投药养殖；
（六）清洗装贮过油类或者有毒有害污染物的车辆、容器；
（七）使用炸鱼、毒鱼、电鱼等破坏渔业资源方法捕杀鱼类；
（八）法律、法规禁止的其他行为。
运输有毒有害物质、油类、粪便的船舶和车辆不准进入饮用水水源准保护区，必须进入者应当事先申请并经有关部门批准、登记并设置防渗、防溢、防漏设施。
分项禁止 · 「饮用水水源准保护区内禁止下列行为：」
-/
def check_2700e951775a_11 := review .prohibition 8
theorem rule_2700e951775a_11 (xs : List Item) :
    check_2700e951775a_11 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_2700e951775a_11 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_2700e951775a_11 (List.replicate 8 .no) = .clear := by decide
example : check_2700e951775a_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_2700e951775a_11 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第十二条　饮用水水源二级保护区内，除遵守本条例第十一条的规定外，禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置化工原料、矿物油类、有毒有害矿产品的贮存场所以及装卸垃圾、粪便、油类和有毒有害物品的码头；
（三）设置畜禽养殖场、养殖小区；
（四）堆置和存放工业废渣、生活垃圾、危险废物和其它废弃物；
（五）取土、采石、采砂或者其他开采行为；
（六）修建坟墓；
（七）丢弃或者掩埋动物尸体；
（八）设置排污口；
（九）法律、法规禁止的其他行为。
已建成的排污口及其他排放污染物的建设项目，由县级以上人民政府依法责令限期拆除或者关闭。
分项禁止 · 「饮用水水源二级保护区内，除遵守本条例第十一条的规定外，禁止下列行为：」
-/
def check_2700e951775a_12 := review .prohibition 9
theorem rule_2700e951775a_12 (xs : List Item) :
    check_2700e951775a_12 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_2700e951775a_12 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_2700e951775a_12 (List.replicate 9 .no) = .clear := by decide
example : check_2700e951775a_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_2700e951775a_12 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第十三条　饮用水水源一级保护区内，除遵守本条例第十二条的规定外，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置与供水需要无关的码头，停靠与保护水源无关的船舶；
（三）从事种植、放养畜禽活动；
（四）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（五）法律、法规禁止的其他行为。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府依法责令限期拆除或者关闭。
分项禁止 · 「饮用水水源一级保护区内，除遵守本条例第十二条的规定外，禁止下列行为：」
-/
def check_2700e951775a_13 := review .prohibition 5
theorem rule_2700e951775a_13 (xs : List Item) :
    check_2700e951775a_13 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_2700e951775a_13 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_2700e951775a_13 (List.replicate 5 .no) = .clear := by decide
example : check_2700e951775a_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_2700e951775a_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第十七条　县级以上人民政府在饮用水水源保护管理中应当履行下列职责：
（一）建立饮用水水源保护工作责任机制，将饮用水水源保护工作纳入对政府及相关行政主管部门的年度目标考核内容和领导干部考核评价体系；负责本行政区域饮用水水源的水环境质量，对下级人民政府以及本级人民政府有关部门，在饮用水水源保护方面的工作情况，进行考核评价和绩效评估；
（二）建立部门联动和重大事项会商机制，组织有关部门建立饮用水水源保护联合监测、联合执法、委托执法、应急联动、信息共享的协作机制，并督促下级人民政府及有关部门落实饮用水水源监管职责；
（三）建立公众参与饮用水水源保护工作的机制和渠道，为公众参与饮用水水源保护工作提供便利条件；
（四）建立水质监测预警预报和应急处置机制。
分项义务 · 「县级以上人民政府在饮用水水源保护管理中应当履行下列职责：」
-/
def check_2700e951775a_17 := review .obligation 4
theorem rule_2700e951775a_17 (xs : List Item) :
    check_2700e951775a_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2700e951775a_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2700e951775a_17 (List.replicate 4 .yes) = .clear := by decide
example : check_2700e951775a_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_2700e951775a_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第十八条　生态环境部门对本行政区域内饮用水水源污染防治实施统一监督管理，应当履行下列职责：
（一）会同水利等相关部门编制饮用水水源保护区环境保护和污染防治规划，经本级人民政府批准后组织实施；
（二）会同发展和改革、自然资源和城乡建设、住房和城市更新、水利、卫生健康等有关部门组织编制饮用水水源保护区总体划定方案；
（三）组织对本行政区域内饮用水水源保护区的水环境质量进行监测和评估，定期发布饮用水水源水质信息；
（四）对本行政区域内影响饮用水水源水质的污染物排放行为进行调查、处理。
分项义务 · 「生态环境部门对本行政区域内饮用水水源污染防治实施统一监督管理，应当履行下列职责：」
-/
def check_2700e951775a_18 := review .obligation 4
theorem rule_2700e951775a_18 (xs : List Item) :
    check_2700e951775a_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2700e951775a_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2700e951775a_18 (List.replicate 4 .yes) = .clear := by decide
example : check_2700e951775a_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_2700e951775a_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第二十条　水库、河流等所属的饮用水水源管理机构应当履行下列职责：
（一）负责管理区域的安全巡查、卫生保洁；
（二）负责水源保护与治理工程设施的管理和维护；
（三）对污染水源、毁坏水源保护与治理工程设施等行为进行劝阻、制止，并及时向县级以上人民政府有关部门报告；
（四）配合县级以上人民政府有关部门开展饮用水水源保护与治理；
（五）其他应当履行的管理职责。
分项义务 · 「水库、河流等所属的饮用水水源管理机构应当履行下列职责：」
-/
def check_2700e951775a_20 := review .obligation 5
theorem rule_2700e951775a_20 (xs : List Item) :
    check_2700e951775a_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2700e951775a_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2700e951775a_20 (List.replicate 5 .yes) = .clear := by decide
example : check_2700e951775a_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_2700e951775a_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第二十一条　饮用水供水单位应当履行下列义务：
（一）对饮用水水源取水口进行日常巡查，并设置监控设施实时监控、监测；
（二）加强输配水管网及相关设施的建设和养护管理，采取防渗透、防腐蚀等措施，防止饮用水传输过程中造成的二次或多次污染；
（三）发现异常情况，应当采取有效措施并按照有关规定立即向水利、生态环境等部门报告；
（四）编制本单位的应急方案并报所在地水利部门备案，储备应急物资、建立应急处置机构，定期进行演练。
分项义务 · 「饮用水供水单位应当履行下列义务：」
-/
def check_2700e951775a_21 := review .obligation 4
theorem rule_2700e951775a_21 (xs : List Item) :
    check_2700e951775a_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2700e951775a_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2700e951775a_21 (List.replicate 4 .yes) = .clear := by decide
example : check_2700e951775a_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_2700e951775a_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，遵循社会主义道德要求，践行社会主义核心价值观，维护公序良俗，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_33408a3b4faf_2 : Domain := ⟨"湖北省", "随州市", "的文明行为促进工作", false⟩
def check_33408a3b4faf_2 := route domain_33408a3b4faf_2
theorem rule_33408a3b4faf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33408a3b4faf_2 p c fact other = .included ↔ territory domain_33408a3b4faf_2 p c ∧
    fact domain_33408a3b4faf_2.subject = .yes ∧ (domain_33408a3b4faf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33408a3b4faf_2 p c fact other
example : check_33408a3b4faf_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_33408a3b4faf_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33408a3b4faf_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文
第十二条　建设项目用地有下列情形之一的，应当进行文物考古调查、勘探：
（一）在曾随文化遗址保护范围和建设控制地带内；
（二）前项所列区域以外用地面积五万平方米以上；
（三）法律、法规规定的其他情形。
符合以上情形的建设项目用地，以出让方式供应的，土地收储单位应当在土地出让前向文化和旅游部门申请考古调查、勘探，所需费用由本级财政承担并列入土地收储成本；以划拨方式供应土地或者利用自有土地进行建设的，建设单位应当在办理用地规划许可阶段向文化和旅游部门申请考古调查、勘探，所需费用由建设单位承担。未申请考古调查、勘探的建设项目用地，在施工过程中发现地下文物的，抢救性发掘费用由建设单位承担。
列举情形之一 · 「建设项目用地有下列情形之一的，应当进行文物考古调查、勘探：」
-/
def check_8fa10b9555eb_12 := review .alternative 3
theorem rule_8fa10b9555eb_12 (xs : List Item) :
    check_8fa10b9555eb_12 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8fa10b9555eb_12 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8fa10b9555eb_12 (List.replicate 3 .no) = .clear := by decide
example : check_8fa10b9555eb_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_8fa10b9555eb_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第二条　本市行政区域内县级以上人民政府所在地集中建设区机动车停车设施规划、设置、使用以及停车管理和服务，适用本条例。
地域和事项 · 「本市行政区域内县级以上人民政府所在地集中建设区机动车停车设施规划、设置、使用以及停车管理和服务，适用本条例。」
-/
def domain_daadd49ada24_2 : Domain := ⟨"湖北省", "随州市", "县级以上人民政府所在地集中建设区机动车停车设施规划、设置、使用以及停车管理和服务", false⟩
def check_daadd49ada24_2 := route domain_daadd49ada24_2
theorem rule_daadd49ada24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_daadd49ada24_2 p c fact other = .included ↔ territory domain_daadd49ada24_2 p c ∧
    fact domain_daadd49ada24_2.subject = .yes ∧ (domain_daadd49ada24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_daadd49ada24_2 p c fact other
example : check_daadd49ada24_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_daadd49ada24_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_daadd49ada24_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第二十五条　公共停车设施实行收费使用的，其管理者应当遵守下列规定：
（一）配建停车引导设施、进出车辆信息采集及号牌识别系统，与所在区域智能停车信息系统实时对接；
（二）在显著位置明示停车设施名称、服务项目、收费标准、车位数量和监督电话等事项；
（三）按照公告的标准收费，并出具专用票据；
（四）不得擅自改变停车设施用途；
（五）法律、法规其他相关规定。
分项义务 · 「公共停车设施实行收费使用的，其管理者应当遵守下列规定：」
-/
def check_daadd49ada24_25 := review .obligation 5
theorem rule_daadd49ada24_25 (xs : List Item) :
    check_daadd49ada24_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_daadd49ada24_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_daadd49ada24_25 (List.replicate 5 .yes) = .clear := by decide
example : check_daadd49ada24_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_daadd49ada24_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第二十六条　在城市道路及其沿线区域等地停放机动车辆应当遵守下列规定：
（一）在划定的停车泊位或区域内按照规定的时段、时限、准停车型停放车辆；
（二）不得妨碍其他车辆、行人通行；
（三）按规定缴纳停车费；
（四）法律、法规其他相关规定。
分项义务 · 「在城市道路及其沿线区域等地停放机动车辆应当遵守下列规定：」
-/
def check_daadd49ada24_26 := review .obligation 4
theorem rule_daadd49ada24_26 (xs : List Item) :
    check_daadd49ada24_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_daadd49ada24_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_daadd49ada24_26 (List.replicate 4 .yes) = .clear := by decide
example : check_daadd49ada24_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_daadd49ada24_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第二十七条　任何单位和个人都应当遵守下列规定：
（一）不得擅自在道路上和其他公共区域内设置地桩、地锁、石墩等固定或者可移动障碍物阻碍机动车停放和通行；
（二）不得擅自占用、设置、撤除道路停车泊位；
（三）不得擅自挪移、破坏或者拆除道路停车电子收费的设备设施。
分项义务 · 「任何单位和个人都应当遵守下列规定：」
-/
def check_daadd49ada24_27 := review .obligation 3
theorem rule_daadd49ada24_27 (xs : List Item) :
    check_daadd49ada24_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_daadd49ada24_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_daadd49ada24_27 (List.replicate 3 .yes) = .clear := by decide
example : check_daadd49ada24_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_daadd49ada24_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文
第二条　本条例适用于本市行政区域内电动自行车的生产、销售、维修、登记、通行、停放、充电、租赁以及相关保障与管理活动。
本条例所称电动自行车，是指以车载电池为能源，实现电驱动、电助力功能的两轮自行车。
地域和事项 · 「本条例适用于本市行政区域内电动自行车的生产、销售、维修、登记、通行、停放、充电、租赁以及相关保障与管理活动。」
-/
def domain_fb02ac69ccf7_2 : Domain := ⟨"湖北省", "随州市", "电动自行车的生产、销售、维修、登记、通行、停放、充电、租赁以及相关保障与管理活动", false⟩
def check_fb02ac69ccf7_2 := route domain_fb02ac69ccf7_2
theorem rule_fb02ac69ccf7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb02ac69ccf7_2 p c fact other = .included ↔ territory domain_fb02ac69ccf7_2 p c ∧
    fact domain_fb02ac69ccf7_2.subject = .yes ∧ (domain_fb02ac69ccf7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb02ac69ccf7_2 p c fact other
example : check_fb02ac69ccf7_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_fb02ac69ccf7_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb02ac69ccf7_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文
第九条　电动自行车销售者应当遵守下列规定：
（一）建立进货台账和实名制销售台账；
（二）在销售场所醒目位置、电子商务平台产品主页公示所销售电动自行车符合国家标准并获得强制性产品认证的相关信息，承诺符合登记上牌条件；
（三）向消费者提供产品合格证和购车发票，并在发票中载明所销售的电动自行车的品牌、型号、整车编码、电动机编码；
（四）法律、法规的其他规定。
市、县（市、区）人民政府市场监督管理部门应当向社会公开电动自行车强制性产品认证相关信息的查询途径。
分项义务 · 「电动自行车销售者应当遵守下列规定：」
-/
def check_fb02ac69ccf7_9 := review .obligation 4
theorem rule_fb02ac69ccf7_9 (xs : List Item) :
    check_fb02ac69ccf7_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fb02ac69ccf7_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fb02ac69ccf7_9 (List.replicate 4 .yes) = .clear := by decide
example : check_fb02ac69ccf7_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_fb02ac69ccf7_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文
第二条　本条例适用于本市行政区域内矿山生态修复及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内矿山生态修复及其监督管理等活动。」
-/
def domain_36ecfb962fd3_2 : Domain := ⟨"湖北省", "随州市", "矿山生态修复及其监督管理等活动", false⟩
def check_36ecfb962fd3_2 := route domain_36ecfb962fd3_2
theorem rule_36ecfb962fd3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36ecfb962fd3_2 p c fact other = .included ↔ territory domain_36ecfb962fd3_2 p c ∧
    fact domain_36ecfb962fd3_2.subject = .yes ∧ (domain_36ecfb962fd3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36ecfb962fd3_2 p c fact other
example : check_36ecfb962fd3_2 "湖北省" "随州市" (fun _ => .yes) .no = .included := by decide
example : check_36ecfb962fd3_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36ecfb962fd3_2 "湖北省" "随州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
