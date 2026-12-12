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

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文
第五条　高新区管理委员会在其管理区域内行使市人民政府授予的相关市级经济管理权限和相当于县级的社会行政管理职能，主要履行下列职责：
（一）贯彻实施有关法律、法规、规章和政策；
（二）制定区域内科技、经济、社会发展规划，经市人民政府批准后负责组织实施；
（三）受市规划行政部门的委托，编制区域内的总体规划，负责编制区域内控制性详细规划和专业规划，经批准后组织实施；
（四）根据市土地利用总体规划，对区域内的土地使用依法实施管理；
（五）按规定权限对政府投资项目进行审批，对其他投资项目进行核准或备案；
（六）负责区域内的经济贸易、财政、农业、水利、林业、国有资产、科技、统计、审计、物价、外事、人事、劳动和社会保障、安全生产、城市建设、环境保护等方面的管理工作；
（七）负责区域内社会治安综合治理、城市管理、民政、文化、教育、体育、卫生、计划生育等社会行政管理事务；
（八）负责区域内的招商引资、人才引进、知识产权保护、对外经济技术交流工作；
（九）协助有关部门管理设在区域内的分支机构；
（十）承办市人民政府交办的其他事项。
高新区管理委员会管理范围内相关行政区域的经济和社会行政事务管理，市人民政府已有规定的，按照其规定执行。
分项义务 · 「高新区管理委员会在其管理区域内行使市人民政府授予的相关市级经济管理权限和相当于县级的社会行政管理职能，主要履行下列职责：」
-/
def check_97021d2cfcef_5 := review .obligation 10
theorem rule_97021d2cfcef_5 (xs : List Item) :
    check_97021d2cfcef_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_97021d2cfcef_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_97021d2cfcef_5 (List.replicate 10 .yes) = .clear := by decide
example : check_97021d2cfcef_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_97021d2cfcef_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文
第二条　本条例适用于本市行政区域内的人民调解活动。
本条例所称人民调解，是指人民调解委员会通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决民间纠纷的活动。
地域和事项 · 「本条例适用于本市行政区域内的人民调解活动。」
-/
def domain_059b6c9e0ed7_2 : Domain := ⟨"浙江省", "宁波市", "的人民调解活动", false⟩
def check_059b6c9e0ed7_2 := route domain_059b6c9e0ed7_2
theorem rule_059b6c9e0ed7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_059b6c9e0ed7_2 p c fact other = .included ↔ territory domain_059b6c9e0ed7_2 p c ∧
    fact domain_059b6c9e0ed7_2.subject = .yes ∧ (domain_059b6c9e0ed7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_059b6c9e0ed7_2 p c fact other
example : check_059b6c9e0ed7_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_059b6c9e0ed7_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_059b6c9e0ed7_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文
第二十四条　经人民调解委员会调解达成协议的，可以制作调解协议书。有下列情形之一的，应当制作调解协议书：
（一）当事人要求制作的；
（二）协议内容未能即时履行完毕的；
（三）重大、复杂、疑难的民间纠纷。
当事人认为无需制作调解协议书的，可以采取口头协议方式，由人民调解员记录协议内容，并建立相应卷宗予以保存。
列举情形之一 · 「有下列情形之一的，应当制作调解协议书：」
-/
def check_059b6c9e0ed7_24 := review .alternative 3
theorem rule_059b6c9e0ed7_24 (xs : List Item) :
    check_059b6c9e0ed7_24 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_059b6c9e0ed7_24 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_059b6c9e0ed7_24 (List.replicate 3 .no) = .clear := by decide
example : check_059b6c9e0ed7_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_059b6c9e0ed7_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文
第二条　本市行政区域内企业的技术秘密保护活动，适用本条例。
本条例所称企业技术秘密，是指不为公众所知悉、具有商业价值并经企业采取相应保密措施的技术信息，包括但不限于以物理的、化学的、生物的或者其他形式的载体所表现的设计、工艺、数据、配方、程序等。
地域和事项 · 「本市行政区域内企业的技术秘密保护活动，适用本条例。」
-/
def domain_5bdcca577067_2 : Domain := ⟨"浙江省", "宁波市", "企业的技术秘密保护活动", false⟩
def check_5bdcca577067_2 := route domain_5bdcca577067_2
theorem rule_5bdcca577067_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5bdcca577067_2 p c fact other = .included ↔ territory domain_5bdcca577067_2 p c ∧
    fact domain_5bdcca577067_2.subject = .yes ∧ (domain_5bdcca577067_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5bdcca577067_2 p c fact other
example : check_5bdcca577067_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_5bdcca577067_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5bdcca577067_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二条　本市行政区域内住宅小区物业管理（以下称物业管理）活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内住宅小区物业管理（以下称物业管理）活动及其监督管理，适用本条例。」
-/
def domain_b4d71d310d83_2 : Domain := ⟨"浙江省", "宁波市", "住宅小区物业管理（以下称物业管理）活动及其监督管理", false⟩
def check_b4d71d310d83_2 := route domain_b4d71d310d83_2
theorem rule_b4d71d310d83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b4d71d310d83_2 p c fact other = .included ↔ territory domain_b4d71d310d83_2 p c ∧
    fact domain_b4d71d310d83_2.subject = .yes ∧ (domain_b4d71d310d83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b4d71d310d83_2 p c fact other
example : check_b4d71d310d83_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_b4d71d310d83_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b4d71d310d83_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二十四条　业主大会会议每年至少召开一次。有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）经百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要业主大会决定的；
（三）业主大会议事规则规定的其他情形。
业主大会定期会议或者临时会议未按照规定召开的，物业所在地的镇（乡）人民政府、街道办事处应当督促业主委员会限期组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_b4d71d310d83_24 := review .alternative 3
theorem rule_b4d71d310d83_24 (xs : List Item) :
    check_b4d71d310d83_24 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b4d71d310d83_24 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b4d71d310d83_24 (List.replicate 3 .no) = .clear := by decide
example : check_b4d71d310d83_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_b4d71d310d83_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二十七条　业主委员会是业主大会的执行机构，由业主大会会议选举产生。业主委员会应当执行业主大会的决定，接受业主大会、业主的监督，并履行下列职责：
（一）按照规定组织召开业主大会会议，报告物业管理实施情况、业主委员会履职情况；
（二）拟订物业服务合同；
（三）代表业主与业主大会选聘的物业服务企业订立物业服务合同，或者与业主大会解聘和不再续聘的物业服务企业进行交接；
（四）根据业主大会决定组织实施或者监督物业服务企业实施物业共用部位、共用设施设备的经营活动及其收益的使用、管理，并建立健全经营活动管理、经营收支公布等相关制度；
（五）组织筹集专项维修资金，监督专项维修资金的使用；
（六）建立健全质价相符的物业服务评价机制和物业服务收费标准调节机制；
（七）监督物业服务企业履行物业服务合同，协助物业服务企业督促业主履行交纳物业服务相关费用的义务；
（八）督促业主遵守业主大会决定，监督管理规约的实施，制止业主、物业使用人违反物业管理法律、法规和管理规约的行为；
（九）制作和保管业主大会、业主委员会会议记录，保管共有部分配置、使用、管理的档案；
（十）制作和保管物业管理活动的会计凭证、账簿、财务报表等有关文件资料，建立规范的财务制度；
（十一）建立物业服务投诉、举报渠道，及时了解业主、物业使用人的意见和建议，协调解决物业服务纠纷；
（十二）配合有关主管部门在物业管理区域内依法履行职责；
（十三）配合镇（乡）人民政府、街道办事处和居（村）民委员会依法履行职责，并接受其指导和监督；
（十四）业主大会赋予的其他职责。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会、业主的监督，并履行下列职责：」
-/
def check_b4d71d310d83_27 := review .obligation 14
theorem rule_b4d71d310d83_27 (xs : List Item) :
    check_b4d71d310d83_27 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_b4d71d310d83_27 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_b4d71d310d83_27 (List.replicate 14 .yes) = .clear := by decide
example : check_b4d71d310d83_27 (List.replicate 14 .unknown) = .pending := by decide
example : check_b4d71d310d83_27 (List.replicate 13 .no) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第三十二条　业主委员会会议应当按照业主大会议事规则的约定定期召开。有下列情形之一的，应当及时召开业主委员会临时会议：
（一）经百分之二十以上业主提议的；
（二）经三分之一以上业主委员会成员提议的。
法律、法规和业主大会议事规则对业主委员会临时会议召开另有规定的，从其规定。
列举情形之一 · 「有下列情形之一的，应当及时召开业主委员会临时会议：」
-/
def check_b4d71d310d83_32 := review .alternative 2
theorem rule_b4d71d310d83_32 (xs : List Item) :
    check_b4d71d310d83_32 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_b4d71d310d83_32 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_b4d71d310d83_32 (List.replicate 2 .no) = .clear := by decide
example : check_b4d71d310d83_32 (List.replicate 2 .unknown) = .pending := by decide
example : check_b4d71d310d83_32 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第三十五条　业主委员会成员有下列情形之一的，其成员职务自行终止，由业主委员会确认并向全体业主公布：
（一）不再是本物业管理区域业主的；
（二）因健康或者其他原因丧失履行职责能力的；
（三）以书面形式向业主委员会提出辞职的；
（四）法律、法规和业主大会议事规则规定的其他情形。
业主委员会及其成员有本条例第三十四条情形，或者业主委员会成员不符合业主大会议事规则约定的任职条件的，业主可以依照法律、法规和业主大会议事规则的规定，提议业主大会定期会议或者临时会议审议决定终止业主委员会或者其成员职务。
依照本条第一款、第二款规定终止业主委员会或者其成员职务的，业主大会应当根据业主大会议事规则的约定及时选举产生新的业主委员会或者补选成员缺额。
列举情形之一 · 「业主委员会成员有下列情形之一的，其成员职务自行终止，由业主委员会确认并向全体业主公布：」
-/
def check_b4d71d310d83_35 := review .alternative 4
theorem rule_b4d71d310d83_35 (xs : List Item) :
    check_b4d71d310d83_35 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b4d71d310d83_35 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b4d71d310d83_35 (List.replicate 4 .no) = .clear := by decide
example : check_b4d71d310d83_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_b4d71d310d83_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第四十三条　前期物业服务企业应当履行下列职责：
（一）参与物业共用部位、共用设施设备等建设工程的检查，对发现的工程质量问题和其他不利于物业使用和管理的问题，及时向建设单位或者相关专业单位提出整改建议，并协助专业单位督促落实；
（二）对物业共用设施设备的安装位置、管线走向等事宜向建设单位提出建议，并参与物业共用设施设备的安装、调试等工作；
（三）建立物业共用部位、共用设施设备等工程资料和日常管理档案并供业主查询；
（四）按照临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序；
（五）配合所在地的镇（乡）人民政府、街道办事处做好业主大会的成立工作。
分项义务 · 「前期物业服务企业应当履行下列职责：」
-/
def check_b4d71d310d83_43 := review .obligation 5
theorem rule_b4d71d310d83_43 (xs : List Item) :
    check_b4d71d310d83_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b4d71d310d83_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b4d71d310d83_43 (List.replicate 5 .yes) = .clear := by decide
example : check_b4d71d310d83_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4d71d310d83_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第五十二条　物业服务企业应当按照物业服务合同约定提供物业服务，并履行下列职责：
（一）按照国家和省、市规定的标准、规范提供物业服务；
（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（三）听取业主的意见和建议，接受业主监督，改进和完善服务质量；
（四）采取合理措施，及时劝阻、制止业主、物业使用人违反国土空间规划、建筑、房屋安全、环境卫生、绿化、饲养动物、治安管理、环境保护、消防安全等法律、法规和管理规约的行为；劝阻、制止无效的，及时报告业主委员会、居（村）民委员会、有关主管部门，协助有关主管部门依法处理；
（五）维护、管理物业管理区域内道路交通、停车秩序并及时劝阻、制止道路交通违法违规行为；
（六）发现物业安全风险隐患，及时设置警示标志，采取措施排除隐患或者报告有关专业机构处理，并按照规定向有关主管部门报告；
（七）保护在物业服务活动中获取的业主信息和其他个人隐私，不得擅自泄露、公开；
（八）按照规定配合所在地政府及其部门做好基层治理相关工作；
（九）法律、法规和物业服务合同规定的其他职责。
未经业主大会决定，物业服务企业不得擅自改变物业共用部位、共用设施设备的用途，不得擅自利用物业共用部位、共用设施设备从事经营活动。
分项义务 · 「物业服务企业应当按照物业服务合同约定提供物业服务，并履行下列职责：」
-/
def check_b4d71d310d83_52 := review .obligation 9
theorem rule_b4d71d310d83_52 (xs : List Item) :
    check_b4d71d310d83_52 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b4d71d310d83_52 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b4d71d310d83_52 (List.replicate 9 .yes) = .clear := by decide
example : check_b4d71d310d83_52 (List.replicate 9 .unknown) = .pending := by decide
example : check_b4d71d310d83_52 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第五十九条　物业服务合同终止的，原物业服务企业不得实施下列行为：
（一）以业主欠交物业服务相关费用，或者垫支物业共用部位、共用设施设备维修费用为由，拒绝办理交接手续；
（二）以业主大会决定存在瑕疵为由，拒绝办理交接手续；
（三）故意损坏或者妨碍新选聘的物业服务企业使用物业共用部位、共用设施设备等；
（四）在办理物业服务交接手续期间或者物业服务合同终止前，停止提供物业服务；
（五）阻挠新选聘的物业服务企业按照物业服务合同约定进场提供物业服务；
（六）损毁、隐匿本条例第五十六条规定的有关档案资料；
（七）法律、法规规定的其他违法行为。
分项禁止 · 「物业服务合同终止的，原物业服务企业不得实施下列行为：」
-/
def check_b4d71d310d83_59 := review .prohibition 7
theorem rule_b4d71d310d83_59 (xs : List Item) :
    check_b4d71d310d83_59 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b4d71d310d83_59 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b4d71d310d83_59 (List.replicate 7 .no) = .clear := by decide
example : check_b4d71d310d83_59 (List.replicate 7 .unknown) = .pending := by decide
example : check_b4d71d310d83_59 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第六十三条　物业管理区域内车辆的通行、停放，应当遵守法律、法规的规定和临时管理规约、管理规约的约定，并接受物业服务企业的管理。其中，机动车通行、停放还应当遵守下列规定：
（一）按照指定的行车路线慢速通行、禁止鸣号，遇到行人和非机动车避让；
（二）在规划车位、车库，停车泊位以及人民防空工程停车位内规范停放，禁止在消防车通道、绿地和其他妨碍行人、车辆通行的道路和场地上停放；
（三）停放期间关闭车辆防盗报警器；
（四）禁止除垃圾清运、应急救援、医疗救护、施工作业、快递邮政、家私和装修材料搬运以外的载重零点七五吨以上车辆驶入，禁止危险物品车辆驶入。
鼓励业主委员会与周边商场、机关、学校、企业等配建停车场的管理单位协商建立停车资源共享机制，缓解物业管理区域停车供需矛盾。镇（乡）人民政府、街道办事处应当给予支持和配合。
分项义务 · 「其中，机动车通行、停放还应当遵守下列规定：」
-/
def check_b4d71d310d83_63 := review .obligation 4
theorem rule_b4d71d310d83_63 (xs : List Item) :
    check_b4d71d310d83_63 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b4d71d310d83_63 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b4d71d310d83_63 (List.replicate 4 .yes) = .clear := by decide
example : check_b4d71d310d83_63 (List.replicate 4 .unknown) = .pending := by decide
example : check_b4d71d310d83_63 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第七十一条　物业管理区域应当按照国家、省规定的首期专项维修资金交存总额的比例设立应急备用金。物业共用部位、共用设施设备有下列情形之一，需要立即维修的，由物业服务企业或者相关业主提出建议，经业主委员会或者居（村）民委员会证明核实，可以从应急备用金中直接拨付：
（一）消防、排水管道及其相关设施设备严重故障的；
（二）电梯因故障停止运行，或者经检验、评估确认存在严重安全隐患，可能危及人身、财产安全的；
（三）较大面积建筑幕墙、外墙墙面以及建筑附属构件脱落或者有脱落危险的；
（四）屋顶、露台、外墙严重漏水，影响正常使用的；
（五）危及房屋安全和人身财产安全的其他紧急情况。
应急维修工程竣工验收后，业主委员会应当将工程结算和应急备用金使用情况在物业管理区域内公共信息宣传栏等显著位置公示，接受业主监督并每年向业主大会报告。
列举情形之一 · 「物业共用部位、共用设施设备有下列情形之一，需要立即维修的，由物业服务企业或者相关业主提出建议，经业主委员会或者居（村）民委员会证明核实，可以从应急备用金中直接拨付：」
-/
def check_b4d71d310d83_71 := review .alternative 5
theorem rule_b4d71d310d83_71 (xs : List Item) :
    check_b4d71d310d83_71 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b4d71d310d83_71 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b4d71d310d83_71 (List.replicate 5 .no) = .clear := by decide
example : check_b4d71d310d83_71 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4d71d310d83_71 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第八十二条　有下列情形之一的，镇（乡）人民政府、街道办事处应当组建物业管理委员会，作为临时机构依照本条例规定承担业主委员会的相关职责，组织业主共同决定、执行物业管理事项，并组织召开业主大会，选举产生业主委员会：
（一）未选举产生业主委员会，或者业主委员会成员少于五人且补选业主委员会成员未果的；
（二）业主委员会不履行职责达一年以上、无法正常开展工作，需要调整或者重新选举业主委员会，经物业所在地的镇（乡）人民政府、街道办事处指导两次后仍不能选举产生新一届业主委员会的。
物业管理委员会由业主、镇（乡）人民政府、街道办事处、社区党组织、居（村）民委员会代表等五人以上单数组成，其中业主代表不少于物业管理委员会成员人数的二分之一。具体成员由镇（乡）人民政府、街道办事处确定，并向全体业主公布。
列举情形之一 · 「有下列情形之一的，镇（乡）人民政府、街道办事处应当组建物业管理委员会，作为临时机构依照本条例规定承担业主委员会的相关职责，组织业主共同决定、执行物业管理事项，并组织召开业主大会，选举产生业主委员会：」
-/
def check_b4d71d310d83_82 := review .alternative 2
theorem rule_b4d71d310d83_82 (xs : List Item) :
    check_b4d71d310d83_82 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_b4d71d310d83_82 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_b4d71d310d83_82 (List.replicate 2 .no) = .clear := by decide
example : check_b4d71d310d83_82 (List.replicate 2 .unknown) = .pending := by decide
example : check_b4d71d310d83_82 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文
第十五条　在余姚江饮用水水源一级保护区内，应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目，已建成的，由县级以上人民政府责令拆除或者关闭；
（二）禁止从事网箱养殖、种植和放养禽畜；
（三）禁止设置排污口，已设置的排污口应当拆除；
（四）禁止从事游泳、游艇、旅游、垂钓等活动；
（五）禁止运载油类、粪便、垃圾、有毒物质的船舶进入；
（六）禁止从事法律、法规规定的其他活动。
分项义务 · 「在余姚江饮用水水源一级保护区内，应当遵守下列规定：」
-/
def check_9ffaadf3ac04_15 := review .obligation 6
theorem rule_9ffaadf3ac04_15 (xs : List Item) :
    check_9ffaadf3ac04_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9ffaadf3ac04_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9ffaadf3ac04_15 (List.replicate 6 .yes) = .clear := by decide
example : check_9ffaadf3ac04_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_9ffaadf3ac04_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文
第十六条　在余姚江饮用水水源二级保护区内，应当遵守下列规定：
（一）不得建设码头；
（二）不得从事网箱养殖、种植和放养禽畜；
（三）不得新建、改建、扩建排放污染物的建设项目，已建成的，由县级以上人民政府责令拆除或者关闭；
（四）不得设置排污口，已设置的排污口应当拆除；
（五）不得从事法律、法规规定的其他活动。
分项义务 · 「在余姚江饮用水水源二级保护区内，应当遵守下列规定：」
-/
def check_9ffaadf3ac04_16 := review .obligation 5
theorem rule_9ffaadf3ac04_16 (xs : List Item) :
    check_9ffaadf3ac04_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ffaadf3ac04_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ffaadf3ac04_16 (List.replicate 5 .yes) = .clear := by decide
example : check_9ffaadf3ac04_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ffaadf3ac04_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第二条　本市行政区域内从事供水工作、使用供水、节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事供水工作、使用供水、节约用水及其监督管理活动，适用本条例。」
-/
def domain_6a34b440c0dd_2 : Domain := ⟨"浙江省", "宁波市", "从事供水工作、使用供水、节约用水及其监督管理活动", false⟩
def check_6a34b440c0dd_2 := route domain_6a34b440c0dd_2
theorem rule_6a34b440c0dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a34b440c0dd_2 p c fact other = .included ↔ territory domain_6a34b440c0dd_2 p c ∧
    fact domain_6a34b440c0dd_2.subject = .yes ∧ (domain_6a34b440c0dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a34b440c0dd_2 p c fact other
example : check_6a34b440c0dd_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_6a34b440c0dd_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a34b440c0dd_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文
第二条　本市行政区域内的信息化规划、信息基础设施建设、信息化工程建设、信息产业发展、信息资源开发利用、信息技术应用、信息安全保护等活动，适用本条例。
地域和事项 · 「本市行政区域内的信息化规划、信息基础设施建设、信息化工程建设、信息产业发展、信息资源开发利用、信息技术应用、信息安全保护等活动，适用本条例。」
-/
def domain_ee8ab006d478_2 : Domain := ⟨"浙江省", "宁波市", "的信息化规划、信息基础设施建设、信息化工程建设、信息产业发展、信息资源开发利用、信息技术应用、信息安全保护等活动", false⟩
def check_ee8ab006d478_2 := route domain_ee8ab006d478_2
theorem rule_ee8ab006d478_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee8ab006d478_2 p c fact other = .included ↔ territory domain_ee8ab006d478_2 p c ∧
    fact domain_ee8ab006d478_2.subject = .yes ∧ (domain_ee8ab006d478_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee8ab006d478_2 p c fact other
example : check_ee8ab006d478_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_ee8ab006d478_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee8ab006d478_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第二条　本条例适用于本市行政区域内城市和镇规划区停车场的规划、建设和管理。
本条例所称停车场，是指供各类机动车和非机动车停放的露天或者室内场所。
停车场分为公共停车场和专用停车场。公共停车场，是指为社会车辆提供停车服务的场所，包括独立建设的公共停车场、建设工程配建公共停车场和道路停车泊位等；专用停车场，是指为本单位、本居住区车辆提供停车服务的场所，包括建设工程配建专用停车场、建筑区划内共有部位施划的停车位等。
地域和事项 · 「本条例适用于本市行政区域内城市和镇规划区停车场的规划、建设和管理。」
-/
def domain_26dac7a75827_2 : Domain := ⟨"浙江省", "宁波市", "城市和镇规划区停车场的规划、建设和管理", false⟩
def check_26dac7a75827_2 := route domain_26dac7a75827_2
theorem rule_26dac7a75827_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26dac7a75827_2 p c fact other = .included ↔ territory domain_26dac7a75827_2 p c ∧
    fact domain_26dac7a75827_2.subject = .yes ∧ (domain_26dac7a75827_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26dac7a75827_2 p c fact other
example : check_26dac7a75827_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_26dac7a75827_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26dac7a75827_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第二十四条　公共停车场经营报备案时，应当提供下列材料：
（一）经营者的身份证明和营业执照；
（二）停车场竣工验收合格证明；
（三）符合规定要求的停车场设施和经营管理设施清单。
分项义务 · 「公共停车场经营报备案时，应当提供下列材料：」
-/
def check_26dac7a75827_24 := review .obligation 3
theorem rule_26dac7a75827_24 (xs : List Item) :
    check_26dac7a75827_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_26dac7a75827_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_26dac7a75827_24 (List.replicate 3 .yes) = .clear := by decide
example : check_26dac7a75827_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_26dac7a75827_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第二十八条　公共停车场经营者应当履行下列职责：
（一）在停车场出入口的显著位置公示经营管理人员的姓名、营业执照、营业时间、收费依据、收费标准、车辆停放规则和投诉、举报电话；
（二）负责进出车辆查验、登记；
（三）维护场内车辆停放秩序和行驶秩序，保持停车场环境整洁，秩序良好；
（四）禁止装载易燃、易爆、有毒等危险物品和垃圾、渣土的车辆在场内停放；
（五）定期清理场内车辆，发现长期停放的或者可疑的车辆，应当及时向公安机关报告；
（六）不得出售或者以专用车位形式出租公共停车位；
（七）做好停车场防火、防盗等安全防范工作。
分项义务 · 「公共停车场经营者应当履行下列职责：」
-/
def check_26dac7a75827_28 := review .obligation 7
theorem rule_26dac7a75827_28 (xs : List Item) :
    check_26dac7a75827_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_26dac7a75827_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_26dac7a75827_28 (List.replicate 7 .yes) = .clear := by decide
example : check_26dac7a75827_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_26dac7a75827_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文
第二条　本市行政区域内全民健身设施的规划、建设、维护、开放和全民健身活动的组织促进以及服务保障，适用本条例。
地域和事项 · 「本市行政区域内全民健身设施的规划、建设、维护、开放和全民健身活动的组织促进以及服务保障，适用本条例。」
-/
def domain_9278970dc434_2 : Domain := ⟨"浙江省", "宁波市", "全民健身设施的规划、建设、维护、开放和全民健身活动的组织促进以及服务保障", false⟩
def check_9278970dc434_2 := route domain_9278970dc434_2
theorem rule_9278970dc434_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9278970dc434_2 p c fact other = .included ↔ territory domain_9278970dc434_2 p c ∧
    fact domain_9278970dc434_2.subject = .yes ∧ (domain_9278970dc434_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9278970dc434_2 p c fact other
example : check_9278970dc434_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_9278970dc434_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9278970dc434_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文
第十八条　全民健身设施管理维护责任单位应当履行下列职责：
（一）建立全民健身设施安全管理制度和服务制度；
（二）公示服务项目、开放时间、收费标准和联系方式等事项；
（三）在醒目位置标明设施的使用方法、注意事项以及安全警示标志；
（四）使用符合国家标准的设施，并定期检查、维护，保证设施的安全完好和正常使用；
（五）向未成年人、老年人、残疾人开放的设施，应当根据未成年人、老年人、残疾人的生理和心理特点采取必要的安全防护措施；
（六）其他依法应当履行的职责。
全民健身设施管理维护责任单位应当按照规定配备必要的急救设施和防疫用品，并定期开展急救技能培训。
分项义务 · 「全民健身设施管理维护责任单位应当履行下列职责：」
-/
def check_9278970dc434_18 := review .obligation 6
theorem rule_9278970dc434_18 (xs : List Item) :
    check_9278970dc434_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9278970dc434_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9278970dc434_18 (List.replicate 6 .yes) = .clear := by decide
example : check_9278970dc434_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_9278970dc434_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文
第二条　本条例适用于本市行政区域内全民阅读服务设施建设、阅读推广及其保障和监督等促进工作。
地域和事项 · 「本条例适用于本市行政区域内全民阅读服务设施建设、阅读推广及其保障和监督等促进工作。」
-/
def domain_5d7c07634606_2 : Domain := ⟨"浙江省", "宁波市", "全民阅读服务设施建设、阅读推广及其保障和监督等促进工作", false⟩
def check_5d7c07634606_2 := route domain_5d7c07634606_2
theorem rule_5d7c07634606_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d7c07634606_2 p c fact other = .included ↔ territory domain_5d7c07634606_2 p c ∧
    fact domain_5d7c07634606_2.subject = .yes ∧ (domain_5d7c07634606_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d7c07634606_2 p c fact other
example : check_5d7c07634606_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_5d7c07634606_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d7c07634606_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第二条　本市行政区域内公安机关警务辅助人员的招聘、使用、管理、保障和监督，适用本规定。
本规定所称的公安机关警务辅助人员（以下简称辅警），是指由公安机关依照本规定公开招聘，为公安机关警务活动和日常运转提供辅助支持的非人民警察身份人员。辅警分为勤务辅警和文职辅警。
地域和事项 · 「本市行政区域内公安机关警务辅助人员的招聘、使用、管理、保障和监督，适用本规定。」
-/
def domain_8a100655474b_2 : Domain := ⟨"浙江省", "宁波市", "公安机关警务辅助人员的招聘、使用、管理、保障和监督", false⟩
def check_8a100655474b_2 := route domain_8a100655474b_2
theorem rule_8a100655474b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8a100655474b_2 p c fact other = .included ↔ territory domain_8a100655474b_2 p c ∧
    fact domain_8a100655474b_2.subject = .yes ∧ (domain_8a100655474b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8a100655474b_2 p c fact other
example : check_8a100655474b_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_8a100655474b_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8a100655474b_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市公筷使用规定》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
原文
第二条　本规定适用于本市行政区域内公筷使用及其监督管理活动。
本规定所称公筷，是指具有公用功能、用于分取菜点的公用筷子以及具有相同功能的其他餐具。
地域和事项 · 「本规定适用于本市行政区域内公筷使用及其监督管理活动。」
-/
def domain_f59c03f3795c_2 : Domain := ⟨"浙江省", "宁波市", "公筷使用及其监督管理活动", false⟩
def check_f59c03f3795c_2 := route domain_f59c03f3795c_2
theorem rule_f59c03f3795c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f59c03f3795c_2 p c fact other = .included ↔ territory domain_f59c03f3795c_2 p c ∧
    fact domain_f59c03f3795c_2.subject = .yes ∧ (domain_f59c03f3795c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f59c03f3795c_2 p c fact other
example : check_f59c03f3795c_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_f59c03f3795c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f59c03f3795c_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第三十条　从事犬只养殖、交易经营活动的单位和个人，应当遵守下列规定：
（一）做好犬只经营场所消毒工作；
（二）按照规定建立和保存犬只经营台账，确保证票齐全；
（三）销售的犬只应当具有动物检疫合格证明，并按照规定接种犬只狂犬病疫苗。
分项义务 · 「从事犬只养殖、交易经营活动的单位和个人，应当遵守下列规定：」
-/
def check_7b35da58f37a_30 := review .obligation 3
theorem rule_7b35da58f37a_30 (xs : List Item) :
    check_7b35da58f37a_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7b35da58f37a_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7b35da58f37a_30 (List.replicate 3 .yes) = .clear := by decide
example : check_7b35da58f37a_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_7b35da58f37a_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第三十一条　重点管理区内的经营者在经营场所内以犬只招揽顾客的，应当遵守下列规定：
（一）犬只取得养犬登记证；
（二）安排专人看管；
（三）在经营场所外显著位置对犬只情况予以明示说明。
分项义务 · 「重点管理区内的经营者在经营场所内以犬只招揽顾客的，应当遵守下列规定：」
-/
def check_7b35da58f37a_31 := review .obligation 3
theorem rule_7b35da58f37a_31 (xs : List Item) :
    check_7b35da58f37a_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7b35da58f37a_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7b35da58f37a_31 (List.replicate 3 .yes) = .clear := by decide
example : check_7b35da58f37a_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_7b35da58f37a_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文
第二条　本条例适用于本市行政区域内再生资源的回收经营、利用促进及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内再生资源的回收经营、利用促进及其监督管理活动。」
-/
def domain_d560f8826a40_2 : Domain := ⟨"浙江省", "宁波市", "再生资源的回收经营、利用促进及其监督管理活动", false⟩
def check_d560f8826a40_2 := route domain_d560f8826a40_2
theorem rule_d560f8826a40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d560f8826a40_2 p c fact other = .included ↔ territory domain_d560f8826a40_2 p c ∧
    fact domain_d560f8826a40_2.subject = .yes ∧ (domain_d560f8826a40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d560f8826a40_2 p c fact other
example : check_d560f8826a40_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_d560f8826a40_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d560f8826a40_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文
第十六条　再生资源回收站点经营者，应当遵守下列规定：
（一）不得占用城市道路、桥梁、地下通道等公共场地设点回收、堆放回收物品、实施分拣作业；
（二）不得在回收站点内从事清洗、拆解等加工业务；
（三）及时清运回收物品、保持回收站点周围环境整洁和回收设施正常运行；
（四）落实安全生产、消防、市容环卫和环境保护等法律、法规的规定。
回收生产性废旧金属的再生资源回收企业，应当依法对物品的名称、数量、规格、新旧程度及出售单位名称、经办人姓名等信息进行如实登记。
分项义务 · 「再生资源回收站点经营者，应当遵守下列规定：」
-/
def check_d560f8826a40_16 := review .obligation 4
theorem rule_d560f8826a40_16 (xs : List Item) :
    check_d560f8826a40_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d560f8826a40_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d560f8826a40_16 (List.replicate 4 .yes) = .clear := by decide
example : check_d560f8826a40_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_d560f8826a40_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文
第十七条　再生资源分拣中心经营者，应当遵守下列规定：
（一）依法制定安全生产制度和操作规程，配备安全管理人员、必要的特种设备作业人员以及其他专业技术人员，落实安全生产责任制；
（二）建立健全消防安全管理制度，制定消防应急预案，按照规定配置消防设施、器材，确保完好有效；
（三）分拣、贮存场所应当有外墙围挡，具备防止废液、废气、粉尘、恶臭等污染地面水体、地下水体、空气及土壤的设施，防止环境污染；
（四）对分拣作业产生的不能利用的固体废物，按照规定进行无害化处理或者依法委托处理，不得擅自倾倒、堆放、丢弃、遗撒或者焚烧；
（五）其他法律、法规规定。
分项义务 · 「再生资源分拣中心经营者，应当遵守下列规定：」
-/
def check_d560f8826a40_17 := review .obligation 5
theorem rule_d560f8826a40_17 (xs : List Item) :
    check_d560f8826a40_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d560f8826a40_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d560f8826a40_17 (List.replicate 5 .yes) = .clear := by decide
example : check_d560f8826a40_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_d560f8826a40_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文
第二条　在本市行政区域内从事农业机械科研、推广、生产、销售、使用、维修、培训、安全监理等活动，适用本条例。
本条例所称的农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械和设备。
地域和事项 · 「在本市行政区域内从事农业机械科研、推广、生产、销售、使用、维修、培训、安全监理等活动，适用本条例。」
-/
def domain_4c123555cc00_2 : Domain := ⟨"浙江省", "宁波市", "从事农业机械科研、推广、生产、销售、使用、维修、培训、安全监理等活动", false⟩
def check_4c123555cc00_2 := route domain_4c123555cc00_2
theorem rule_4c123555cc00_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c123555cc00_2 p c fact other = .included ↔ territory domain_4c123555cc00_2 p c ∧
    fact domain_4c123555cc00_2.subject = .yes ∧ (domain_4c123555cc00_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c123555cc00_2 p c fact other
example : check_4c123555cc00_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_4c123555cc00_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c123555cc00_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第二条　本市行政区域内出租房的消防、治安、租赁等安全管理及其监督活动，适用本条例。
本条例所称出租房，是指出租人交付承租人使用、收益，承租人支付租金，用于居住、生产经营的房屋。
地域和事项 · 「本市行政区域内出租房的消防、治安、租赁等安全管理及其监督活动，适用本条例。」
-/
def domain_51ede8742c23_2 : Domain := ⟨"浙江省", "宁波市", "出租房的消防、治安、租赁等安全管理及其监督活动", false⟩
def check_51ede8742c23_2 := route domain_51ede8742c23_2
theorem rule_51ede8742c23_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51ede8742c23_2 p c fact other = .included ↔ territory domain_51ede8742c23_2 p c ∧
    fact domain_51ede8742c23_2.subject = .yes ∧ (domain_51ede8742c23_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51ede8742c23_2 p c fact other
example : check_51ede8742c23_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_51ede8742c23_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51ede8742c23_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第十三条　居住人数较多的出租房，除符合本条例第九条规定外，还应当符合下列规定：
（一）按要求配备火灾探测报警装置、燃气泄漏报警装置和应急照明，并设置疏散指示标志，在醒目位置张贴应急疏散路线图；
（二）使用明火的，居住区域与使用明火区域应当进行有效分隔；
（三）按照规范设置集中或者相对集中的电动自行车停放、充电场所；
（四）法律、法规和相关消防技术规范规定的其他要求。
居住人数较多的出租房出租人应当建立安全管理制度，确定管理人员，组织承租人定期开展安全疏散演练。
居住人数较多的出租房，是指在用于出租的商品房同一套间内同时设置十个以上出租床位，或者在其他居住出租房的单幢建筑内同时设置十个以上出租床位的。
分项义务 · 「居住人数较多的出租房，除符合本条例第九条规定外，还应当符合下列规定：」
-/
def check_51ede8742c23_13 := review .obligation 4
theorem rule_51ede8742c23_13 (xs : List Item) :
    check_51ede8742c23_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_51ede8742c23_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_51ede8742c23_13 (List.replicate 4 .yes) = .clear := by decide
example : check_51ede8742c23_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_51ede8742c23_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第十条　取得出租汽车营运权的经营者在投入营运前，应当取得出租汽车管理机构核发的经营许可证。申请经营许可证，应当符合下列条件：
（一）具备符合规定条件的驾驶员、经检测合格的车辆及与经营规模相适应的管理人员；
（二）具备健全的安全生产管理制度、服务质量保障制度及相应的责任承担能力；
（三）法律、法规规定的其他条件。
出租汽车经营者凭营运权证、经营许可证办理车辆入户、领取出租汽车专用牌照，并向工商行政管理、税务等部门办理登记手续。
分项义务 · 「申请经营许可证，应当符合下列条件：」
-/
def check_3235b669d0ec_10 := review .obligation 3
theorem rule_3235b669d0ec_10 (xs : List Item) :
    check_3235b669d0ec_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3235b669d0ec_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3235b669d0ec_10 (List.replicate 3 .yes) = .clear := by decide
example : check_3235b669d0ec_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_3235b669d0ec_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第十四条　有下列情形之一的，出租汽车管理机构应当依法办理出租汽车营运权证注销手续：
（一）出租汽车营运权证有效期届满后，出租汽车经营者未申请继续经营的；
（二）出租汽车经营者主体资格消亡的；
（三）出租汽车经营者申请终止经营的；
（四）法律、法规规定的其他应当注销的情形。
出租汽车经营者申请终止经营的，应当在终止经营三十日前向出租汽车管理机构办理注销手续，并向工商行政管理、税务等部门办理注销或变更登记手续，向公安部门交回出租汽车专用牌照。
出租汽车经营者需要合并或者变更法定代表人、名称的，应当向出租汽车管理机构提出申请，符合法定条件的，出租汽车管理机构应当依法办理相关许可手续。
列举情形之一 · 「有下列情形之一的，出租汽车管理机构应当依法办理出租汽车营运权证注销手续：」
-/
def check_3235b669d0ec_14 := review .alternative 4
theorem rule_3235b669d0ec_14 (xs : List Item) :
    check_3235b669d0ec_14 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3235b669d0ec_14 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3235b669d0ec_14 (List.replicate 4 .no) = .clear := by decide
example : check_3235b669d0ec_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_3235b669d0ec_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第二十二条　出租汽车驾驶员应当遵守下列规定：
（一）携带出租汽车管理机构和公安机关依法颁发的有效证件上岗；
（二）不得在车内吸烟；
（三）遵守交通规则，保证乘客人身、财产安全，禁止在行驶过程中接听手提电话或从事其他影响行车安全的行为；
（四）按规定使用营运标志标识、服务设施设备和具有行驶记录功能的卫星定位、视频监控等终端设备；
（五）车内无乘客时，显示空车待租标志，暂停营运或者约定候客时，在规定位置显示统一的暂停营运标志；
（六）营运中使用语音提示器、安全技术防范装置，按乘客意愿使用空调、音响等车内设施，并在夜间行驶时开亮顶灯；
（七）规范使用计价器并主动出具本车次专用有效发票，收取运费不得超过计价器明示的金额，但价格主管部门核准可以收取其他费用的除外；
（八）不得在禁止停车的路段上下客、候客、揽客；
（九）按照乘客指定的到达地点，选择合理线路或者乘客要求的线路行驶，因故需绕道行驶时，应当征得乘客同意；
（十）未经乘客同意不得拼载，不得强拉强运、途中甩客；
（十一）对老、弱、病、残、孕等特殊群体优先服务，及时救助急需抢救的人员；
（十二）在核定的经营区域内营运，不得异地驻点经营；
（十三）在出租汽车候客区域，服从管理人员的统一指挥管理，依次候客、上下客，按序出车。
分项义务 · 「出租汽车驾驶员应当遵守下列规定：」
-/
def check_3235b669d0ec_22 := review .obligation 13
theorem rule_3235b669d0ec_22 (xs : List Item) :
    check_3235b669d0ec_22 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_3235b669d0ec_22 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_3235b669d0ec_22 (List.replicate 13 .yes) = .clear := by decide
example : check_3235b669d0ec_22 (List.replicate 13 .unknown) = .pending := by decide
example : check_3235b669d0ec_22 (List.replicate 12 .no) = .wrongCount := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第二十四条　投放的出租汽车车辆应当符合安全舒适、节能环保和营运车辆综合性能的要求，适量投放配备无障碍设施的出租汽车车辆。车辆的具体条件、车型标准由市或县（市）交通运输主管部门确定并及时公布。
出租汽车营运车辆应当符合下列规定：
（一）车容车貌整洁、卫生，座套使用规范；
（二）配置出租汽车专用牌照，专用牌照清晰、有效；
（三）车身两侧喷印经营者名称或姓名、服务监督电话等标志，在醒目位置标明起步价和车公里运价等运费标准，张贴禁烟标识，无擅自张贴、安装其他物品；
（四）安装经质量技术监督部门检定合格并处于检定有效期内的计价器、车用气瓶等；
（五）顶灯、待租标志、语音提示器、安全防范及智能技术装置等服务设施设备完好无损，功能正常；
（六）车辆专用标志标识和颜色符合规定标准。
分项义务 · 「出租汽车营运车辆应当符合下列规定：」
-/
def check_3235b669d0ec_24 := review .obligation 6
theorem rule_3235b669d0ec_24 (xs : List Item) :
    check_3235b669d0ec_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3235b669d0ec_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3235b669d0ec_24 (List.replicate 6 .yes) = .clear := by decide
example : check_3235b669d0ec_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_3235b669d0ec_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第二条　本市行政区域内的医疗纠纷预防与处置工作，适用本条例。本条例所称医疗纠纷，是指医疗机构和患方之间因诊疗、护理等医疗活动引发的争议。
地域和事项 · 「本市行政区域内的医疗纠纷预防与处置工作，适用本条例。」
-/
def domain_50d1ce11ad48_2 : Domain := ⟨"浙江省", "宁波市", "的医疗纠纷预防与处置工作", false⟩
def check_50d1ce11ad48_2 := route domain_50d1ce11ad48_2
theorem rule_50d1ce11ad48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50d1ce11ad48_2 p c fact other = .included ↔ territory domain_50d1ce11ad48_2 p c ∧
    fact domain_50d1ce11ad48_2.subject = .yes ∧ (domain_50d1ce11ad48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50d1ce11ad48_2 p c fact other
example : check_50d1ce11ad48_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_50d1ce11ad48_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50d1ce11ad48_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文
第四十七条　历史建筑确定公布后，市和区（县、市）历史建筑保护主管部门应当会同同级文物、自然资源规划主管部门，编制每处历史建筑的保护图则，报本级人民政府批准后公布。历史建筑保护图则应当包括下列内容：
（一）历史建筑的风貌特色及其相关环境要素；
（二）历史建筑保护范围和必要的建设控制地带；
（三）历史建筑保护和使用要求，包括保护类型、功能用途、重点保护内容以及内外部设施设置等要求。
市和区（县、市）历史建筑保护主管部门应当根据历史建筑保护图则，将历史建筑的保护和使用要求，书面告知所有权人、使用人和物业管理单位。
所有权人转让历史建筑产权或者使用权人变更的，应当将有关保护和使用要求告知受让人、变更后的使用权人。
分项义务 · 「历史建筑保护图则应当包括下列内容：」
-/
def check_584f3ba643b1_47 := review .obligation 3
theorem rule_584f3ba643b1_47 (xs : List Item) :
    check_584f3ba643b1_47 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_584f3ba643b1_47 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_584f3ba643b1_47 (List.replicate 3 .yes) = .clear := by decide
example : check_584f3ba643b1_47 (List.replicate 3 .unknown) = .pending := by decide
example : check_584f3ba643b1_47 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文
第二条　本市行政区域内古树名木的保护，适用本规定。
本规定所称古树，是指树龄在一百年以上的树木。
本规定所称名木，是指稀有、珍贵树木和具有历史价值或者重要纪念意义的树木。
地域和事项 · 「本市行政区域内古树名木的保护，适用本规定。」
-/
def domain_e3bf2e6c2ac3_2 : Domain := ⟨"浙江省", "宁波市", "古树名木的保护", false⟩
def check_e3bf2e6c2ac3_2 := route domain_e3bf2e6c2ac3_2
theorem rule_e3bf2e6c2ac3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3bf2e6c2ac3_2 p c fact other = .included ↔ territory domain_e3bf2e6c2ac3_2 p c ∧
    fact domain_e3bf2e6c2ac3_2.subject = .yes ∧ (domain_e3bf2e6c2ac3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3bf2e6c2ac3_2 p c fact other
example : check_e3bf2e6c2ac3_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_e3bf2e6c2ac3_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3bf2e6c2ac3_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文
第十六条　禁止擅自移植古树名木。
有下列情形之一的，可以向古树名木主管部门申请移植，按照国家、省相关规定办理审批手续后，实行异地保护：
（一）生长环境已不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）古树名木的生长状况对公众生命安全和重大公共利益可能造成危害，且采取防护措施无法消除安全隐患的；
（三）因国家和省重点建设项目实施，确实无法避让的。
移植古树名木应当制定移植保护方案，落实移植、养护费用。
移植古树名木应当委托具有古树名木保护能力的施工单位实施。
列举情形之一 · 「有下列情形之一的，可以向古树名木主管部门申请移植，按照国家、省相关规定办理审批手续后，实行异地保护：」
-/
def check_e3bf2e6c2ac3_16 := review .alternative 3
theorem rule_e3bf2e6c2ac3_16 (xs : List Item) :
    check_e3bf2e6c2ac3_16 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e3bf2e6c2ac3_16 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e3bf2e6c2ac3_16 (List.replicate 3 .no) = .clear := by decide
example : check_e3bf2e6c2ac3_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_e3bf2e6c2ac3_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第二条　本条例适用于本市行政区域内国土空间规划的制定、修改、实施，以及国土空间用途管制与监督检查等活动。
本条例所称的国土空间规划，是融合主体功能区规划、土地利用规划、城乡规划等空间规划，对本行政区域国土空间开发保护在空间和时间上作出的安排，包括国土空间总体规划、详细规划和相关专项规划。
地域和事项 · 「本条例适用于本市行政区域内国土空间规划的制定、修改、实施，以及国土空间用途管制与监督检查等活动。」
-/
def domain_b3a1bd18e58b_2 : Domain := ⟨"浙江省", "宁波市", "国土空间规划的制定、修改、实施，以及国土空间用途管制与监督检查等活动", false⟩
def check_b3a1bd18e58b_2 := route domain_b3a1bd18e58b_2
theorem rule_b3a1bd18e58b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3a1bd18e58b_2 p c fact other = .included ↔ territory domain_b3a1bd18e58b_2 p c ∧
    fact domain_b3a1bd18e58b_2.subject = .yes ∧ (domain_b3a1bd18e58b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3a1bd18e58b_2 p c fact other
example : check_b3a1bd18e58b_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_b3a1bd18e58b_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3a1bd18e58b_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第十四条　依据国土空间总体规划编制的详细规划，是对具体地块用途、开发建设强度和管控要求等作出的实施性安排，是开展国土空间保护开发、实施国土空间用途管制、核发建设项目规划许可、进行各项建设活动的法定依据。
详细规划的编制与审批应当符合下列规定：
（一）城镇开发边界内市辖区地块的详细规划，由市自然资源和规划主管部门组织编制，报市人民政府审批；城镇开发边界内其他地块的详细规划，由县（市）自然资源和规划主管部门组织编制，报同级人民政府审批；其中镇（乡）辖区内地块的详细规划由市或者县（市）自然资源和规划主管部门会同镇（乡）人民政府组织编制，报同级人民政府审批；
（二）城镇开发边界外乡村地区以一个或者相邻几个行政村为单位的村庄规划，由镇（乡）人民政府组织编制，经有关行政村村民会议或者村民代表会议讨论同意后，作为详细规划，报市或者县（市）人民政府审批；
（三）城镇开发边界外的城乡接合区域，可以根据实际需要编制郊野单元详细规划，郊野单元详细规划由市或者县（市）自然资源和规划主管部门会同镇（乡）人民政府组织编制，经有关行政村村民会议或者村民代表会议讨论同意后，报同级人民政府审批；
（四）城镇开发边界外的生态保护区、重点海域、无居民海岛、林场等区域，可以编制特定功能单元详细规划，特定功能单元详细规划由市或者县（市）自然资源和规划主管部门会同镇（乡）人民政府组织编制，报同级人民政府审批。
已经编制郊野单元详细规划的区域不再编制村庄规划。
分项义务 · 「详细规划的编制与审批应当符合下列规定：」
-/
def check_b3a1bd18e58b_14 := review .obligation 4
theorem rule_b3a1bd18e58b_14 (xs : List Item) :
    check_b3a1bd18e58b_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b3a1bd18e58b_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b3a1bd18e58b_14 (List.replicate 4 .yes) = .clear := by decide
example : check_b3a1bd18e58b_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_b3a1bd18e58b_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第四十条　建设单位或者个人应当按照规划条件进行建设。确需变更规划条件的，建设单位或者个人可以向自然资源和规划主管部门申请变更规划条件。
申请变更规划条件有下列情形之一的，不予批准：
（一）不符合详细规划的强制性内容的；
（二）不符合国土空间总体规划或者相关专项规划的强制性内容的；
（三）以出让方式提供国有土地使用权的住宅、商业、办公类建设项目，改变规划条件确定的用地性质，提高规划条件确定的容积率、建筑高度或者建筑密度，降低规划条件确定的绿地率，或者减少规划条件确定的基础设施、公共服务配套的。
依照本条规定变更规划条件的，可以根据实际情况对出让合同的有关内容作相应调整。
列举情形之一 · 「申请变更规划条件有下列情形之一的，不予批准：」
-/
def check_b3a1bd18e58b_40 := review .alternative 3
theorem rule_b3a1bd18e58b_40 (xs : List Item) :
    check_b3a1bd18e58b_40 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b3a1bd18e58b_40 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b3a1bd18e58b_40 (List.replicate 3 .no) = .clear := by decide
example : check_b3a1bd18e58b_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_b3a1bd18e58b_40 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第九条　地名命名、更名应当遵循下列原则：
（一）不得损害国家主权与领土完整，不得有损民族尊严，不得破坏民族团结与社会稳定，不得违背国家有关法律、法规、政策；
（二）含义明确、健康，不得违背社会公序良俗；
（三）符合地名方案要求，反映我市地理、历史和文化特征；
（四）尊重群众意愿，方便群众生产生活。
分项义务 · 「地名命名、更名应当遵循下列原则：」
-/
def check_f0863ea7d5ca_9 := review .obligation 4
theorem rule_f0863ea7d5ca_9 (xs : List Item) :
    check_f0863ea7d5ca_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f0863ea7d5ca_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f0863ea7d5ca_9 (List.replicate 4 .yes) = .clear := by decide
example : check_f0863ea7d5ca_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_f0863ea7d5ca_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第十条　地名命名应当遵循下列规定：
（一）地名用字应当使用规范汉字；
（二）汉语地名的罗马字母拼写，应当适用《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》等；
（三）含有行政区域、区片或者街路巷名称的命名，应当与其所处的地理位置相符合；
（四）具有重要地理方位意义的住宅区、楼宇的通名应当与用地面积、总建筑面积、高度、绿地率等条件相适应；
（五）法律、行政法规的其他规定。
分项义务 · 「地名命名应当遵循下列规定：」
-/
def check_f0863ea7d5ca_10 := review .obligation 5
theorem rule_f0863ea7d5ca_10 (xs : List Item) :
    check_f0863ea7d5ca_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f0863ea7d5ca_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f0863ea7d5ca_10 (List.replicate 5 .yes) = .clear := by decide
example : check_f0863ea7d5ca_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0863ea7d5ca_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第二十三条　门楼牌号的编排应当符合下列规定：
（一）使用阿拉伯数字编号；
（二）同一标准地名范围内的住宅区、楼宇，按照坐落顺序统一编排，不得跳号、同号；
（三）城镇街路巷两侧的楼宇按照规定的间距标准编排，相邻建筑间距超过规定标准的，预留备用门牌号；
（四）门号、楼栋号、楼单元号、户室号按照统一序列编排。
分项义务 · 「门楼牌号的编排应当符合下列规定：」
-/
def check_f0863ea7d5ca_23 := review .obligation 4
theorem rule_f0863ea7d5ca_23 (xs : List Item) :
    check_f0863ea7d5ca_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f0863ea7d5ca_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f0863ea7d5ca_23 (List.replicate 4 .yes) = .clear := by decide
example : check_f0863ea7d5ca_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_f0863ea7d5ca_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第二十五条　任何单位和个人不得有下列行为：
（一）擅自涂改地名标志；
（二）在地名标志上悬挂物品；
（三）擅自设置、更换地名标志；
（四）擅自移动、拆除、遮挡、覆盖、损毁地名标志；
（五）其他损害地名标志行为。
因施工等原因确需移动、拆除、遮拦、覆盖地名标志的，建设单位应当在施工结束前恢复原状，并承担所需费用。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_f0863ea7d5ca_25 := review .prohibition 5
theorem rule_f0863ea7d5ca_25 (xs : List Item) :
    check_f0863ea7d5ca_25 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_f0863ea7d5ca_25 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_f0863ea7d5ca_25 (List.replicate 5 .no) = .clear := by decide
example : check_f0863ea7d5ca_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0863ea7d5ca_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文
第二条　本条例适用于本市行政区域内地理信息资源的采集获取、共享开放、开发利用以及其他相关管理工作。
地域和事项 · 「本条例适用于本市行政区域内地理信息资源的采集获取、共享开放、开发利用以及其他相关管理工作。」
-/
def domain_e85c6ecd56fb_2 : Domain := ⟨"浙江省", "宁波市", "地理信息资源的采集获取、共享开放、开发利用以及其他相关管理工作", false⟩
def check_e85c6ecd56fb_2 := route domain_e85c6ecd56fb_2
theorem rule_e85c6ecd56fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e85c6ecd56fb_2 p c fact other = .included ↔ territory domain_e85c6ecd56fb_2 p c ∧
    fact domain_e85c6ecd56fb_2.subject = .yes ∧ (domain_e85c6ecd56fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e85c6ecd56fb_2 p c fact other
example : check_e85c6ecd56fb_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_e85c6ecd56fb_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e85c6ecd56fb_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文
第二条　本市行政区域内城乡网格化服务管理以及相关活动，适用本条例。
本条例所称网格，是指在城市社区、农村以及其他特定区域内，按照一定标准划分的基层治理单元。
本条例所称网格化服务管理，是指在党组织领导下，以网格为依托，综合运用各类资源，提供服务、实施管理的基层治理方式。
地域和事项 · 「本市行政区域内城乡网格化服务管理以及相关活动，适用本条例。」
-/
def domain_17b46ae77474_2 : Domain := ⟨"浙江省", "宁波市", "城乡网格化服务管理以及相关活动", false⟩
def check_17b46ae77474_2 := route domain_17b46ae77474_2
theorem rule_17b46ae77474_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17b46ae77474_2 p c fact other = .included ↔ territory domain_17b46ae77474_2 p c ∧
    fact domain_17b46ae77474_2.subject = .yes ∧ (domain_17b46ae77474_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17b46ae77474_2 p c fact other
example : check_17b46ae77474_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_17b46ae77474_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17b46ae77474_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文
第十五条　市和区（县、市）网格化主管单位应当制定网格服务管理人员岗位职责和工作规范，为其发放工作证件、配备标志标识。
网格服务管理人员在履行职责过程中应当佩戴标志标识，主动出示工作证件。
网格服务管理人员不得实施下列行为：
（一）泄露国家秘密、商业秘密、工作秘密、个人隐私以及其他不宜公开的信息；
（二）利用工作之便为自己或者他人牟取利益；
（三）在工作中弄虚作假、推诿塞责，故意瞒报、迟报、谎报网格事件；
（四）在工作中刁难服务管理对象；
（五）其他违反网格化服务管理规范的行为。
分项禁止 · 「网格服务管理人员不得实施下列行为：」
-/
def check_17b46ae77474_15 := review .prohibition 5
theorem rule_17b46ae77474_15 (xs : List Item) :
    check_17b46ae77474_15 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_17b46ae77474_15 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_17b46ae77474_15 (List.replicate 5 .no) = .clear := by decide
example : check_17b46ae77474_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_17b46ae77474_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第二十三条　住宅（含与住宅结构相连的非住宅）房屋装修中禁止下列危害房屋使用安全的行为：
（一）拆改房屋基础、梁、柱、楼板、墙体（户内填充墙除外）等建筑主体和承重结构构件；
（二）在楼面板上砌墙等，超过设计标准增加房屋使用荷载；
（三）在承重墙体、梁柱构件和楼面、楼梯结构层凿槽、钻孔，危害结构安全和耐久性；
（四）将不具备防水要求的房间、阳台等改为卫生间、厨房间,或者改变车库、车棚设计使用功能；
（五）擅自挖建地下室或者降低房屋地坪标高；
（六）在房屋顶面上擅自加层建房搭棚；
（七）违反法律、法规和设计要求，破坏房屋结构、危害房屋使用安全的其他行为。
分项禁止 · 「住宅（含与住宅结构相连的非住宅）房屋装修中禁止下列危害房屋使用安全的行为：」
-/
def check_2106932b6914_23 := review .prohibition 7
theorem rule_2106932b6914_23 (xs : List Item) :
    check_2106932b6914_23 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_2106932b6914_23 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_2106932b6914_23 (List.replicate 7 .no) = .clear := by decide
example : check_2106932b6914_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_2106932b6914_23 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第三十条　有下列情形之一的，房屋使用安全责任人应当申请房屋安全鉴定：
（一）达到或者超过合理使用年限继续使用的；
（二）承重构件出现结构裂缝、变形、腐蚀等结构损伤的；
（三）出现地基不均匀沉降导致房屋倾斜或者承重结构受损的；
（四）因火灾、爆炸、垮塌等突发事件或者地震、洪水、台风等自然灾害造成房屋出现裂缝、变形、不均匀沉降等损坏情形的；
（五）拟进行结构改造或者改变使用性质的；
（六）其他可能危及房屋使用安全需要鉴定的情形。
建筑幕墙的面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂等损坏现象的，房屋使用安全责任人应当及时委托具有建筑幕墙检测与设计资质的机构进行安全鉴定。
列举情形之一 · 「有下列情形之一的，房屋使用安全责任人应当申请房屋安全鉴定：」
-/
def check_2106932b6914_30 := review .alternative 6
theorem rule_2106932b6914_30 (xs : List Item) :
    check_2106932b6914_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_2106932b6914_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_2106932b6914_30 (List.replicate 6 .no) = .clear := by decide
example : check_2106932b6914_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_2106932b6914_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第三十二条　有下列情形之一的，建设单位应当在桩基施工或者基坑开挖前提出周边房屋结构安全影响鉴定申请，对施工影响源作用前和消除后周边房屋是否受施工等使用环境因素影响而发生结构状况变化进行鉴别和判定：
（一）挤土桩施工，距最近桩基一倍半桩身长度范围内的浅基础房屋；
（二）开挖深度为三米以上的基坑，距基坑边三倍基坑深度范围内的浅基础房屋。
施工期间，建设单位应当自行或者委托有资质的单位进行周边房屋结构安全影响跟踪监测，按照规定采取安全防护措施。
对受到工程建设影响出现裂缝、变形、不均匀沉降等异常现象的房屋，房屋所有权人、使用人要求房屋安全鉴定的，建设单位应当申请房屋安全鉴定。
列举情形之一 · 「有下列情形之一的，建设单位应当在桩基施工或者基坑开挖前提出周边房屋结构安全影响鉴定申请，对施工影响源作用前和消除后周边房屋是否受施工等使用环境因素影响而发生结构状况变化进行鉴别和判定：」
-/
def check_2106932b6914_32 := review .alternative 2
theorem rule_2106932b6914_32 (xs : List Item) :
    check_2106932b6914_32 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2106932b6914_32 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2106932b6914_32 (List.replicate 2 .no) = .clear := by decide
example : check_2106932b6914_32 (List.replicate 2 .unknown) = .pending := by decide
example : check_2106932b6914_32 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第二十二条　建设项目有下列情形之一的，建设单位应当配套建设再生水利用设施：
（一）新建、改（扩）建城市污水集中处理设施；
（二）新建年用水量超过三十万吨的工业企业；
（三）其他按照城市排水和再生水利用专项规划需要建设再生水利用设施的情形。
鼓励其他建设项目配套建设再生水利用设施。
配套建设的再生水利用设施，其建设资金应当列入建设项目总投资，并与主体工程同时设计、同时施工、同时投入使用。
列举情形之一 · 「建设项目有下列情形之一的，建设单位应当配套建设再生水利用设施：」
-/
def check_6ce645655e0c_22 := review .alternative 3
theorem rule_6ce645655e0c_22 (xs : List Item) :
    check_6ce645655e0c_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6ce645655e0c_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6ce645655e0c_22 (List.replicate 3 .no) = .clear := by decide
example : check_6ce645655e0c_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_6ce645655e0c_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第二十九条　公共排水和再生水利用设施维护责任主体应当履行下列职责：
（一）制定年度维护计划，并依照法律、法规和有关技术标准对设施进行维护；
（二）建立健全安全生产管理制度，对设施进行日常巡查，开展清淤、养护、维修等工作，保障设施正常、安全运行；
（三）在发生污水冒溢、管道破裂、井盖破损丢失等情况时，立即赶到现场并采取相应处理措施，避免或者减轻对周边生产生活秩序的影响，并及时报告排水主管部门；
（四）对排水和再生水利用设施进行周期性检测评估，根据检测评估结果，发现存在运行安全隐患的，立即组织实施维修；
（五）发现排水单位有雨水管道和污水管道混接、混排行为的，应当予以劝阻，并向排水主管部门报告；
（六）其他依法应当履行的职责。
专用排水和再生水利用设施维护责任主体应当依照法律、法规和有关技术标准建立相关运行管理制度，做好日常的巡查、养护和维修工作，确保设施正常、安全运行。排水主管部门应当对专用排水设施中的雨水污水排入公共排水设施加强监督指导。
分项义务 · 「公共排水和再生水利用设施维护责任主体应当履行下列职责：」
-/
def check_6ce645655e0c_29 := review .obligation 6
theorem rule_6ce645655e0c_29 (xs : List Item) :
    check_6ce645655e0c_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6ce645655e0c_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6ce645655e0c_29 (List.replicate 6 .yes) = .clear := by decide
example : check_6ce645655e0c_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_6ce645655e0c_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文
第二条　本条例适用于本市行政区域内的城市更新活动及其监督管理。
本条例所称城市更新，是指在城镇开发边界内开展的持续完善、优化调整城市空间形态和功能的活动，包括：
（一）改善老旧小区、城中村、危旧住房等人居环境品质的居住类城市更新；
（二）推动老旧街区、老旧厂区、老旧商业广场、老旧商务楼宇等存量、低效产业空间资源转型提质的产业类城市更新；
（三）提升老旧市政基础设施、公共安全设施、公共服务设施等安全保障和服务能力的设施类城市更新；
（四）加强历史文化名城、名镇、名村和历史文化街区、不可移动文物、历史建筑等历史文化空间和设施保护、利用的保护传承类城市更新；
（五）提升滨水空间、公园、绿地、桥下空间等城市环境品质的公共空间类城市更新；
（六）优化存量资源配置、城市功能布局等实现片区可持续发展的区域综合类城市更新；
（七）市人民政府认定的其他城市更新活动。
《浙江省城镇社区更新条例》对城市、镇社区范围内相关更新活动已有规定的，从其规定。
地域和事项 · 「本条例适用于本市行政区域内的城市更新活动及其监督管理。」
-/
def domain_f29068d5e79f_2 : Domain := ⟨"浙江省", "宁波市", "的城市更新活动及其监督管理", false⟩
def check_f29068d5e79f_2 := route domain_f29068d5e79f_2
theorem rule_f29068d5e79f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f29068d5e79f_2 p c fact other = .included ↔ territory domain_f29068d5e79f_2 p c ∧
    fact domain_f29068d5e79f_2.subject = .yes ∧ (domain_f29068d5e79f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f29068d5e79f_2 p c fact other
example : check_f29068d5e79f_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_f29068d5e79f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f29068d5e79f_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文
第二条　本条例适用于本市行政区域内基层公共卫生规划建设、健康服务、疾病预防、应急处置及其保障和监督管理等活动。
本条例所称的基层公共卫生服务，是指基层医疗卫生机构、专业公共卫生机构和其他相关主体面向城乡居民提供基本公共卫生服务以及相关健康服务、开展疾病预防与应急处置等工作。
本条例所称的基层医疗卫生机构，是指乡镇卫生院、街道社区卫生服务中心、村卫生室、社区卫生服务站等。
本条例所称的专业公共卫生机构，是指妇幼保健、精神卫生等专科疾病防治机构和疾病预防控制中心、急救中心等。
地域和事项 · 「本条例适用于本市行政区域内基层公共卫生规划建设、健康服务、疾病预防、应急处置及其保障和监督管理等活动。」
-/
def domain_13ec7d6d111d_2 : Domain := ⟨"浙江省", "宁波市", "基层公共卫生规划建设、健康服务、疾病预防、应急处置及其保障和监督管理等活动", false⟩
def check_13ec7d6d111d_2 := route domain_13ec7d6d111d_2
theorem rule_13ec7d6d111d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13ec7d6d111d_2 p c fact other = .included ↔ territory domain_13ec7d6d111d_2 p c ∧
    fact domain_13ec7d6d111d_2.subject = .yes ∧ (domain_13ec7d6d111d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13ec7d6d111d_2 p c fact other
example : check_13ec7d6d111d_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_13ec7d6d111d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13ec7d6d111d_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文
第二条　本条例适用于本市行政区域内的学前教育。
本条例所称学前教育，是指学前教育机构对学龄前儿童实施的保育和教育。
本条例所称学前教育机构，是指对学龄前儿童实施保育和教育的幼儿园。
地域和事项 · 「本条例适用于本市行政区域内的学前教育。」
-/
def domain_7fec29b3729d_2 : Domain := ⟨"浙江省", "宁波市", "的学前教育", false⟩
def check_7fec29b3729d_2 := route domain_7fec29b3729d_2
theorem rule_7fec29b3729d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fec29b3729d_2 p c fact other = .included ↔ territory domain_7fec29b3729d_2 p c ∧
    fact domain_7fec29b3729d_2.subject = .yes ∧ (domain_7fec29b3729d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fec29b3729d_2 p c fact other
example : check_7fec29b3729d_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_7fec29b3729d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fec29b3729d_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文
第二条　本条例适用于本市行政区域内的学校安全工作及与学校安全工作有关的活动。
地域和事项 · 「本条例适用于本市行政区域内的学校安全工作及与学校安全工作有关的活动。」
-/
def domain_d0bbd11e06a9_2 : Domain := ⟨"浙江省", "宁波市", "的学校安全工作及与学校安全工作有关的活动", false⟩
def check_d0bbd11e06a9_2 := route domain_d0bbd11e06a9_2
theorem rule_d0bbd11e06a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0bbd11e06a9_2 p c fact other = .included ↔ territory domain_d0bbd11e06a9_2 p c ∧
    fact domain_d0bbd11e06a9_2.subject = .yes ∧ (domain_d0bbd11e06a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0bbd11e06a9_2 p c fact other
example : check_d0bbd11e06a9_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_d0bbd11e06a9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0bbd11e06a9_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文
第四条　学校安全工作应当遵循下列原则：
（一）安全优先；
（二）预防为主，防治结合；
（三）教育与保护相结合；
（四）及时、合法、公正处理安全事故。
分项义务 · 「学校安全工作应当遵循下列原则：」
-/
def check_d0bbd11e06a9_4 := review .obligation 4
theorem rule_d0bbd11e06a9_4 (xs : List Item) :
    check_d0bbd11e06a9_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0bbd11e06a9_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0bbd11e06a9_4 (List.replicate 4 .yes) = .clear := by decide
example : check_d0bbd11e06a9_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0bbd11e06a9_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文
第二条　本市行政区域内的宗教活动场所管理，适用本办法。
前款所称的宗教活动场所,包括寺观教堂和其他固定宗教活动处所。
地域和事项 · 「本市行政区域内的宗教活动场所管理，适用本办法。」
-/
def domain_674c77bc9eb8_2 : Domain := ⟨"浙江省", "宁波市", "的宗教活动场所管理", false⟩
def check_674c77bc9eb8_2 := route domain_674c77bc9eb8_2
theorem rule_674c77bc9eb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_674c77bc9eb8_2 p c fact other = .included ↔ territory domain_674c77bc9eb8_2 p c ∧
    fact domain_674c77bc9eb8_2.subject = .yes ∧ (domain_674c77bc9eb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_674c77bc9eb8_2 p c fact other
example : check_674c77bc9eb8_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_674c77bc9eb8_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_674c77bc9eb8_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第二条　本市行政区域内居家养老服务及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_ee6df81f37b6_2 : Domain := ⟨"浙江省", "宁波市", "居家养老服务及其监督管理工作", false⟩
def check_ee6df81f37b6_2 := route domain_ee6df81f37b6_2
theorem rule_ee6df81f37b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee6df81f37b6_2 p c fact other = .included ↔ territory domain_ee6df81f37b6_2 p c ∧
    fact domain_ee6df81f37b6_2.subject = .yes ∧ (domain_ee6df81f37b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee6df81f37b6_2 p c fact other
example : check_ee6df81f37b6_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_ee6df81f37b6_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee6df81f37b6_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第六条　市和区县（市）人民政府应当把居家养老服务作为养老服务的主要模式，并履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划；
（二）建立与老年人口增长和经济社会发展水平相适应的财政投入增长机制；
（三）完善与居家养老服务相关的社会保障制度；
（四）统筹规划和配置居家养老服务设施；
（五）明确政府部门居家养老服务工作职责，并加强协调、监督、检查和考核；
（六）引导、鼓励企业和社会组织参与居家养老服务。
分项义务 · 「市和区县（市）人民政府应当把居家养老服务作为养老服务的主要模式，并履行下列职责：」
-/
def check_ee6df81f37b6_6 := review .obligation 6
theorem rule_ee6df81f37b6_6 (xs : List Item) :
    check_ee6df81f37b6_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ee6df81f37b6_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ee6df81f37b6_6 (List.replicate 6 .yes) = .clear := by decide
example : check_ee6df81f37b6_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_ee6df81f37b6_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第八条　镇（乡）人民政府、街道办事处履行下列职责：
（一）协调和落实辖区内居家养老服务工作；
（二）管理居家养老服务设施；
（三）落实政府购买服务、经费补贴等扶持政策；
（四）协助做好社会养老服务需求评估、服务质量评估等工作；
（五）法律、法规规定的其他职责。
镇（乡）人民政府、街道办事处应当配备专门的工作人员，并指导村民委员会、居民委员会和其他社会组织开展居家养老服务，协助做好居家养老服务监督管理等工作。
分项义务 · 「镇（乡）人民政府、街道办事处履行下列职责：」
-/
def check_ee6df81f37b6_8 := review .obligation 5
theorem rule_ee6df81f37b6_8 (xs : List Item) :
    check_ee6df81f37b6_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ee6df81f37b6_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ee6df81f37b6_8 (List.replicate 5 .yes) = .clear := by decide
example : check_ee6df81f37b6_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_ee6df81f37b6_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文
第三条　本市行政区域内的工会劳动保障法律监督，适用本条例。
地域和事项 · 「本市行政区域内的工会劳动保障法律监督，适用本条例。」
-/
def domain_832f856add25_3 : Domain := ⟨"浙江省", "宁波市", "的工会劳动保障法律监督", false⟩
def check_832f856add25_3 := route domain_832f856add25_3
theorem rule_832f856add25_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_832f856add25_3 p c fact other = .included ↔ territory domain_832f856add25_3 p c ∧
    fact domain_832f856add25_3.subject = .yes ∧ (domain_832f856add25_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_832f856add25_3 p c fact other
example : check_832f856add25_3 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_832f856add25_3 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_832f856add25_3 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文
第二条　本市行政区域内广播电视设施建设和管理、广播电视节目管理、广播电视运营服务等活动，适用本条例。
地域和事项 · 「本市行政区域内广播电视设施建设和管理、广播电视节目管理、广播电视运营服务等活动，适用本条例。」
-/
def domain_645e77e2a964_2 : Domain := ⟨"浙江省", "宁波市", "广播电视设施建设和管理、广播电视节目管理、广播电视运营服务等活动", false⟩
def check_645e77e2a964_2 := route domain_645e77e2a964_2
theorem rule_645e77e2a964_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_645e77e2a964_2 p c fact other = .included ↔ territory domain_645e77e2a964_2 p c ∧
    fact domain_645e77e2a964_2.subject = .yes ∧ (domain_645e77e2a964_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_645e77e2a964_2 p c fact other
example : check_645e77e2a964_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_645e77e2a964_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_645e77e2a964_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第二条　本条例适用于本市行政区域内建筑垃圾源头减量、收集、贮存、运输、利用和消纳处置等处理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾源头减量、收集、贮存、运输、利用和消纳处置等处理活动及其监督管理。」
-/
def domain_4308aac2db1e_2 : Domain := ⟨"浙江省", "宁波市", "建筑垃圾源头减量、收集、贮存、运输、利用和消纳处置等处理活动及其监督管理", false⟩
def check_4308aac2db1e_2 := route domain_4308aac2db1e_2
theorem rule_4308aac2db1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4308aac2db1e_2 p c fact other = .included ↔ territory domain_4308aac2db1e_2 p c ∧
    fact domain_4308aac2db1e_2.subject = .yes ∧ (domain_4308aac2db1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4308aac2db1e_2 p c fact other
example : check_4308aac2db1e_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_4308aac2db1e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4308aac2db1e_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第十六条　建设工程垃圾处理方案由施工单位负责编制，并在施工开始十五日前通过政务服务网或者政务服务窗口等报市容环境卫生主管部门备案。建设工程垃圾处理方案应当包括下列内容：
（一）建筑垃圾产生的总量、类型和清运工期；
（二）建筑垃圾就地利用、直接利用、资源化利用、消纳处置的类型、数量以及场所，并附与相关单位签订的书面协议；
（三）符合本条例规定的建筑垃圾运输单位以及车辆数量、号牌，并附与运输单位签订的书面协议；
（四）法律、法规规定的其他内容。
建设工程垃圾处理方案的示范文本，由市市容环境卫生主管部门制定并公布。
分项义务 · 「建设工程垃圾处理方案应当包括下列内容：」
-/
def check_4308aac2db1e_16 := review .obligation 4
theorem rule_4308aac2db1e_16 (xs : List Item) :
    check_4308aac2db1e_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4308aac2db1e_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4308aac2db1e_16 (List.replicate 4 .yes) = .clear := by decide
example : check_4308aac2db1e_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_4308aac2db1e_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第二十二条　从事建筑垃圾道路运输的单位，取得市容环境卫生主管部门核发的处置核准文件，应当具备下列条件：
（一）拥有符合建筑垃圾运输车辆车型、限载规定的自有车辆，机动车登记证书、号牌、行驶证、检验合格标志合法有效；
（二）运输车辆已安装符合相应技术规范的密闭运输、卫星定位、自动计重、安全管理监控等车载装置设备，并接入建筑垃圾管理服务信息平台；
（三）有污染防治和突发事件处置预案等；
（四）法律、法规和国家、省规定的其他条件。
前款第一项、第二项规定的车辆车型、限载标准和技术规范，由市市容环境卫生主管部门会同公安、交通运输等有关主管部门根据国家、省有关规定另行制定并公布。
分项义务 · 「从事建筑垃圾道路运输的单位，取得市容环境卫生主管部门核发的处置核准文件，应当具备下列条件：」
-/
def check_4308aac2db1e_22 := review .obligation 4
theorem rule_4308aac2db1e_22 (xs : List Item) :
    check_4308aac2db1e_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4308aac2db1e_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4308aac2db1e_22 (List.replicate 4 .yes) = .clear := by decide
example : check_4308aac2db1e_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_4308aac2db1e_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第二十六条　建筑垃圾道路运输作业，应当遵守下列规定：
（一）开启卫星定位、自动计重、安全管理监控等车载装置设备，保持正常运行，并接入建筑垃圾管理服务信息平台；
（二）建设工程垃圾按照核定的时间、路线清运；
（三）车辆保持密闭，不得沿途滴漏、遗撒；
（四）不得车轮带泥、车体挂泥上路行驶；
（五）不得超限超载，不得擅自改变利用、消纳场所；
（六）法律、法规的其他规定。
分项义务 · 「建筑垃圾道路运输作业，应当遵守下列规定：」
-/
def check_4308aac2db1e_26 := review .obligation 6
theorem rule_4308aac2db1e_26 (xs : List Item) :
    check_4308aac2db1e_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4308aac2db1e_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4308aac2db1e_26 (List.replicate 6 .yes) = .clear := by decide
example : check_4308aac2db1e_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_4308aac2db1e_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第三十二条　建筑垃圾车船驳运码头和直接利用、资源化利用、消纳场所经营管理单位，应当遵守下列规定：
（一）按照规定使用安装的视频监控、号牌识别、车货称重检测等技术检测监控设备，记录车辆出入、卸载、称重以及建筑垃圾类型等检测监控信息，实时传输至建筑垃圾管理服务信息平台；
（二）车船驳运码头和直接利用、消纳场所不得接收非建筑垃圾的其他固体废物；
（三）对出场车辆进行清洁冲洗，制止车轮带泥、车体挂泥的车辆出场上路；
（四）法律、法规的其他规定。
分项义务 · 「建筑垃圾车船驳运码头和直接利用、资源化利用、消纳场所经营管理单位，应当遵守下列规定：」
-/
def check_4308aac2db1e_32 := review .obligation 4
theorem rule_4308aac2db1e_32 (xs : List Item) :
    check_4308aac2db1e_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4308aac2db1e_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4308aac2db1e_32 (List.replicate 4 .yes) = .clear := by decide
example : check_4308aac2db1e_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_4308aac2db1e_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第二条　本市行政区域内征收集体所有土地过程中，对房屋及其附属设施实施补偿的活动（以下简称征地房屋补偿），适用本条例。
本条例所称被补偿人，是指征收集体所有土地范围内房屋及其附属设施的所有权人以及其他依法享有补偿权利的人员。
地域和事项 · 「本市行政区域内征收集体所有土地过程中，对房屋及其附属设施实施补偿的活动（以下简称征地房屋补偿），适用本条例。」
-/
def domain_1c9aab94460e_2 : Domain := ⟨"浙江省", "宁波市", "征收集体所有土地过程中，对房屋及其附属设施实施补偿的活动（以下简称征地房屋补偿）", false⟩
def check_1c9aab94460e_2 := route domain_1c9aab94460e_2
theorem rule_1c9aab94460e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c9aab94460e_2 p c fact other = .included ↔ territory domain_1c9aab94460e_2 p c ∧
    fact domain_1c9aab94460e_2.subject = .yes ∧ (domain_1c9aab94460e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c9aab94460e_2 p c fact other
example : check_1c9aab94460e_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_1c9aab94460e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c9aab94460e_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文
第二条　在本市行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。
本条例所称志愿服务，是指志愿者、志愿服务组织、志愿服务团队和其他组织自愿、无偿向社会或者他人提供的公益服务。
地域和事项 · 「在本市行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。」
-/
def domain_47fe2886eb36_2 : Domain := ⟨"浙江省", "宁波市", "开展志愿服务以及与志愿服务有关的活动", false⟩
def check_47fe2886eb36_2 := route domain_47fe2886eb36_2
theorem rule_47fe2886eb36_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47fe2886eb36_2 p c fact other = .included ↔ territory domain_47fe2886eb36_2 p c ∧
    fact domain_47fe2886eb36_2.subject = .yes ∧ (domain_47fe2886eb36_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47fe2886eb36_2 p c fact other
example : check_47fe2886eb36_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_47fe2886eb36_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47fe2886eb36_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文
第十二条　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。申请成立志愿服务组织的，应当依法向民政部门进行登记。
志愿服务组织应当履行下列职责：
（一）制定、完善志愿服务工作制度；
（二）依照章程和宗旨组织实施志愿服务活动；
（三）招募、登记、培训、管理志愿者并做好志愿者的注册、志愿服务记录等工作；
（四）建立志愿服务档案并为志愿者无偿、如实、及时出具志愿服务记录证明；
（五）筹集、使用和管理志愿服务活动资金、物资；
（六）维护志愿者的合法权益；
（七）法律、法规和志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_47fe2886eb36_12 := review .obligation 7
theorem rule_47fe2886eb36_12 (xs : List Item) :
    check_47fe2886eb36_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_47fe2886eb36_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_47fe2886eb36_12 (List.replicate 7 .yes) = .clear := by decide
example : check_47fe2886eb36_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_47fe2886eb36_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文
第十七条　市教育督导机构应当加强教育督导数字化建设，建立教育督导数字化平台，对教育督导和评估监测数据进行统一归集、管理使用和共享交换，并为学生、家长、教师和社会公众提供信息查询、问题反映和投诉、处理结果反馈等服务，其中提供查询的信息应当包括下列事项：
（一）教育督导法律、法规、国家方针政策和相关规范性文件；
（二）教育督导评价指标体系；
（三）督学任命、聘任以及教育督导责任区划分、督学动态调整等情况；
（四）教育督导报告以及教育评估监测结果；
（五）开展综合、专项、经常性教育督导的动态工作信息；
（六）其他与教育督导相关的信息。
市和区县（市）人民政府及其职能部门、教育督导机构、学校和其他教育机构应当按照规定将有关信息及时录入教育督导数字化平台，并依法向社会公开。
分项义务 · 「市教育督导机构应当加强教育督导数字化建设，建立教育督导数字化平台，对教育督导和评估监测数据进行统一归集、管理使用和共享交换，并为学生、家长、教师和社会公众提供信息查询、问题反映和投诉、处理结果反馈等服务，其中提供查询的信息应当包括下列事项：」
-/
def check_d3bba3643b31_17 := review .obligation 6
theorem rule_d3bba3643b31_17 (xs : List Item) :
    check_d3bba3643b31_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d3bba3643b31_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d3bba3643b31_17 (List.replicate 6 .yes) = .clear := by decide
example : check_d3bba3643b31_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_d3bba3643b31_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文
第二条　本条例适用于本市行政区域内数据共享开放、流通交易、产业发展等数据应用以及权益保护、保障与安全等相关活动。
地域和事项 · 「本条例适用于本市行政区域内数据共享开放、流通交易、产业发展等数据应用以及权益保护、保障与安全等相关活动。」
-/
def domain_17a0f069791d_2 : Domain := ⟨"浙江省", "宁波市", "数据共享开放、流通交易、产业发展等数据应用以及权益保护、保障与安全等相关活动", false⟩
def check_17a0f069791d_2 := route domain_17a0f069791d_2
theorem rule_17a0f069791d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17a0f069791d_2 p c fact other = .included ↔ territory domain_17a0f069791d_2 p c ∧
    fact domain_17a0f069791d_2.subject = .yes ∧ (domain_17a0f069791d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17a0f069791d_2 p c fact other
example : check_17a0f069791d_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_17a0f069791d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17a0f069791d_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文
第二条　本条例适用于本市行政区域内文明行为的促进工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为的促进工作。」
-/
def domain_c76c2ac3b521_2 : Domain := ⟨"浙江省", "宁波市", "文明行为的促进工作", false⟩
def check_c76c2ac3b521_2 := route domain_c76c2ac3b521_2
theorem rule_c76c2ac3b521_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c76c2ac3b521_2 p c fact other = .included ↔ territory domain_c76c2ac3b521_2 p c ∧
    fact domain_c76c2ac3b521_2.subject = .yes ∧ (domain_c76c2ac3b521_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c76c2ac3b521_2 p c fact other
example : check_c76c2ac3b521_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_c76c2ac3b521_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c76c2ac3b521_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第二条　本市行政区域内文物保护点的公布、保护、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内文物保护点的公布、保护、利用和管理，适用本条例。」
-/
def domain_d78dbc6c625a_2 : Domain := ⟨"浙江省", "宁波市", "文物保护点的公布、保护、利用和管理", false⟩
def check_d78dbc6c625a_2 := route domain_d78dbc6c625a_2
theorem rule_d78dbc6c625a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d78dbc6c625a_2 p c fact other = .included ↔ territory domain_d78dbc6c625a_2 p c ∧
    fact domain_d78dbc6c625a_2.subject = .yes ∧ (domain_d78dbc6c625a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d78dbc6c625a_2 p c fact other
example : check_d78dbc6c625a_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_d78dbc6c625a_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d78dbc6c625a_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第十二条　文物保护点保护管理责任人应当履行下列责任：
（一）按照文物保护要求对文物保护点进行日常保养、维护；
（二）落实防火、防盗、防水、防虫、防坍塌等安全措施；
（三）配合文物行政部门依法开展的各类文物保护检查工作。
文物行政部门及文物保护管理机构应当为文物保护点保护管理责任人提供文物保护业务指导和培训。责任人承担日常保养和落实有关安全措施确实存在困难的，可以向文物行政部门提出申请，文物行政部门应当给予帮助。
文物行政部门应当与保护管理责任人协商签订保护管理责任书。保护管理责任书应当载明责任人的保护管理义务和依法获得指导、帮助、资助等权利。
分项义务 · 「文物保护点保护管理责任人应当履行下列责任：」
-/
def check_d78dbc6c625a_12 := review .obligation 3
theorem rule_d78dbc6c625a_12 (xs : List Item) :
    check_d78dbc6c625a_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d78dbc6c625a_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d78dbc6c625a_12 (List.replicate 3 .yes) = .clear := by decide
example : check_d78dbc6c625a_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_d78dbc6c625a_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第二十一条　任何单位和个人不得实施下列危害文物保护点安全的行为：
（一）在文物保护点内存放易燃、易爆和腐蚀性等危险物品；
（二）在文物保护点内擅自安装影响文物使用寿命的有关设备设施；
（三）刻划、涂污或者损坏文物保护点；
（四）其他危害文物保护点安全的行为。
分项禁止 · 「任何单位和个人不得实施下列危害文物保护点安全的行为：」
-/
def check_d78dbc6c625a_21 := review .prohibition 4
theorem rule_d78dbc6c625a_21 (xs : List Item) :
    check_d78dbc6c625a_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d78dbc6c625a_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d78dbc6c625a_21 (List.replicate 4 .no) = .clear := by decide
example : check_d78dbc6c625a_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_d78dbc6c625a_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文
第二条　本规定适用于本市行政区域内施工噪声污染的防治。
本规定所称施工噪声污染，包括：
（一）在建筑施工过程中超过噪声排放标准，产生干扰他人正常生活、工作和学习的建筑施工噪声污染；
（二）在已竣工交付使用的建筑物室内装修活动中未依法采取防控措施，产生干扰他人正常生活、工作和学习的室内装修噪声污染。
地域和事项 · 「本规定适用于本市行政区域内施工噪声污染的防治。」
-/
def domain_ded307e0fa1f_2 : Domain := ⟨"浙江省", "宁波市", "施工噪声污染的防治", false⟩
def check_ded307e0fa1f_2 := route domain_ded307e0fa1f_2
theorem rule_ded307e0fa1f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ded307e0fa1f_2 p c fact other = .included ↔ territory domain_ded307e0fa1f_2 p c ∧
    fact domain_ded307e0fa1f_2.subject = .yes ∧ (domain_ded307e0fa1f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ded307e0fa1f_2 p c fact other
example : check_ded307e0fa1f_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_ded307e0fa1f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ded307e0fa1f_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文
第十九条　旅游景区的经营管理者应当遵守下列规定：
（一）依法做好自然、人文景观和历史文化遗产的保护工作；
（二）制定景区管理的有关制度、措施和具体应急预案，并负责落实；
（三）按照有关规范和标准设置游客服务中心和建筑物无障碍标志等公共信息图形标志；
（四）公开旅游收费项目和收费标准，保证服务质量，不得对旅游者进行诱骗、纠缠、胁迫或者误导，并在显著位置公布咨询、投诉、急救电话；
（五）建立旅游安全管理制度，配备与安全管理相适应的工作人员和必需的安全设施、设备；对具有危险性的场所或项目设立明显的提示或者警示标志，并采取必要的安全防护措施；
（六）履行法律、法规规定的其他义务。
分项义务 · 「旅游景区的经营管理者应当遵守下列规定：」
-/
def check_3973bc4a6843_19 := review .obligation 6
theorem rule_3973bc4a6843_19 (xs : List Item) :
    check_3973bc4a6843_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3973bc4a6843_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3973bc4a6843_19 (List.replicate 6 .yes) = .clear := by decide
example : check_3973bc4a6843_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_3973bc4a6843_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文
第二条　本条例适用于本市行政区域内的丧葬活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内的丧葬活动及其管理。」
-/
def domain_75aea8d96bfc_2 : Domain := ⟨"浙江省", "宁波市", "的丧葬活动及其管理", false⟩
def check_75aea8d96bfc_2 := route domain_75aea8d96bfc_2
theorem rule_75aea8d96bfc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_75aea8d96bfc_2 p c fact other = .included ↔ territory domain_75aea8d96bfc_2 p c ∧
    fact domain_75aea8d96bfc_2.subject = .yes ∧ (domain_75aea8d96bfc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_75aea8d96bfc_2 p c fact other
example : check_75aea8d96bfc_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_75aea8d96bfc_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_75aea8d96bfc_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文
第二条　本条例适用于本市行政区域内民办学校的设立、组织、教育教学活动及其扶持和保障。
地域和事项 · 「本条例适用于本市行政区域内民办学校的设立、组织、教育教学活动及其扶持和保障。」
-/
def domain_3ee3c60b51c1_2 : Domain := ⟨"浙江省", "宁波市", "民办学校的设立、组织、教育教学活动及其扶持和保障", false⟩
def check_3ee3c60b51c1_2 := route domain_3ee3c60b51c1_2
theorem rule_3ee3c60b51c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ee3c60b51c1_2 p c fact other = .included ↔ territory domain_3ee3c60b51c1_2 p c ∧
    fact domain_3ee3c60b51c1_2.subject = .yes ∧ (domain_3ee3c60b51c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ee3c60b51c1_2 p c fact other
example : check_3ee3c60b51c1_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_3ee3c60b51c1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ee3c60b51c1_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文
第二条　本条例适用于本市行政区域内气象灾害的预防、监测、预警和应急处置等防御活动。
本条例所称气象灾害，是指台风、暴雨（雪）、寒潮、大风（含龙卷风）、大雾、雷电、冰雹、霜冻、高温、干旱、低温（冰冻）、霾等造成的灾害。
因气象因素作用引发的海洋灾害、洪涝灾害、地质灾害、森林火灾等气象次生、衍生灾害的防御，依照本条例的有关规定执行；有关法律、法规对气象次生、衍生灾害的防御已有规定的，从其规定。
地域和事项 · 「本条例适用于本市行政区域内气象灾害的预防、监测、预警和应急处置等防御活动。」
-/
def domain_8699ace607c4_2 : Domain := ⟨"浙江省", "宁波市", "气象灾害的预防、监测、预警和应急处置等防御活动", false⟩
def check_8699ace607c4_2 := route domain_8699ace607c4_2
theorem rule_8699ace607c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8699ace607c4_2 p c fact other = .included ↔ territory domain_8699ace607c4_2 p c ∧
    fact domain_8699ace607c4_2.subject = .yes ∧ (domain_8699ace607c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8699ace607c4_2 p c fact other
example : check_8699ace607c4_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_8699ace607c4_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8699ace607c4_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文
第十九条　有下列情形之一的，水行政主管部门有权对取水许可证持有人的取水量进行调整、核减或限制：
（一）因自然原因，水源不能满足正常供水的；
（二）公共事业和社会总需水量增加而又无法另得水源的；
（三）地下水严重超采或因地下水开采引起地面沉降加剧的；
（四）产品、产量或生产工艺发生变化使取水量发生变化的；
（五）出现其他特殊情况的。
调整、核减或限制取水，除特殊情况无法提前通知外，应当提前通知取水许可证持有人。
列举情形之一 · 「有下列情形之一的，水行政主管部门有权对取水许可证持有人的取水量进行调整、核减或限制：」
-/
def check_684860845023_19 := review .alternative 5
theorem rule_684860845023_19 (xs : List Item) :
    check_684860845023_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_684860845023_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_684860845023_19 (List.replicate 5 .no) = .clear := by decide
example : check_684860845023_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_684860845023_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文
第二十一条　在河道管理范围内,不得实施下列行为：
（一）弃置、倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等抬高河床、缩窄河道、污染水体的废弃物；
（二）利用涉河建设工程、河道整治工程、清淤疏浚等活动采挖河道砂石，谋取非法利益；
（三）侵占、损毁河道堤防、护岸、水闸、泵站等水工程以及护栏、防汛设施、水文监测、工程监测、通讯照明、监控设备等附属设施；
（四）在市、区县（市）人民政府依法划定的禁止养殖区域内从事畜禽养殖活动；
（五）利用船舶、船坞等水上设施侵占水域从事餐饮、住宿、休闲娱乐等经营性活动或者其他影响河道功能的活动；
（六）法律、法规规定的其他情形。
在城市主要景观河道管理范围内，除禁止实施前款规定的行为外，并不得实施洗涤、游泳、设立洗车点等危害水体、损害市容环境的行为。城市主要景观河道的范围和具体管理办法，由市人民政府另行规定。
分项禁止 · 「在河道管理范围内,不得实施下列行为：」
-/
def check_4b613b7f200e_21 := review .prohibition 6
theorem rule_4b613b7f200e_21 (xs : List Item) :
    check_4b613b7f200e_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_4b613b7f200e_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_4b613b7f200e_21 (List.replicate 6 .no) = .clear := by decide
example : check_4b613b7f200e_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_4b613b7f200e_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文
第二条　本市行政区域内的国家机关、社会团体、企事业单位和其他组织开展法制宣传教育工作和活动，适用本条例。
地域和事项 · 「本市行政区域内的国家机关、社会团体、企事业单位和其他组织开展法制宣传教育工作和活动，适用本条例。」
-/
def domain_ad434c1bc0a2_2 : Domain := ⟨"浙江省", "宁波市", "的国家机关、社会团体、企事业单位和其他组织开展法制宣传教育工作和活动", false⟩
def check_ad434c1bc0a2_2 := route domain_ad434c1bc0a2_2
theorem rule_ad434c1bc0a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ad434c1bc0a2_2 p c fact other = .included ↔ territory domain_ad434c1bc0a2_2 p c ∧
    fact domain_ad434c1bc0a2_2.subject = .yes ∧ (domain_ad434c1bc0a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ad434c1bc0a2_2 p c fact other
example : check_ad434c1bc0a2_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_ad434c1bc0a2_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ad434c1bc0a2_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第三十条　燃气燃烧器具安装维修企业不得从事下列行为：
（一）违反国家标准和技术规范从事安装维修；
（二）聘用未经考核合格的安装维修人员；
（三）擅自移动燃气计量表和表前燃气设施；
（四）违反法律、法规规定的其他行为。
分项禁止 · 「燃气燃烧器具安装维修企业不得从事下列行为：」
-/
def check_96e9ff15fea7_30 := review .prohibition 4
theorem rule_96e9ff15fea7_30 (xs : List Item) :
    check_96e9ff15fea7_30 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_96e9ff15fea7_30 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_96e9ff15fea7_30 (List.replicate 4 .no) = .clear := by decide
example : check_96e9ff15fea7_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_96e9ff15fea7_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第三十五条　燃气用户和相关单位、个人不得从事下列行为：
（一）盗用燃气、擅自变更燃气用途或者转供燃气；
（二）擅自安装、改装、拆除户内燃气设施和燃气计量器具；
（三）使用国家明令淘汰的、达到报废标准的或者与当地燃气气源不相适配的燃气燃烧器具；
（四）擅自操作公用燃气阀门；
（五）使用非法制造、报废、改装的气瓶或者超期限未检验、经检验不合格的气瓶；
（六）将燃气管道作为负重支架或者接地引线；
（七）在不具备安全条件的场所储存、使用燃气；
（八）加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志；
（九）进行暗埋、封闭燃气管道等危害燃气设施安全的装饰、装修活动；
（十）倾倒燃气残液或者用气瓶相互倒灌。
分项禁止 · 「燃气用户和相关单位、个人不得从事下列行为：」
-/
def check_96e9ff15fea7_35 := review .prohibition 10
theorem rule_96e9ff15fea7_35 (xs : List Item) :
    check_96e9ff15fea7_35 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_96e9ff15fea7_35 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_96e9ff15fea7_35 (List.replicate 10 .no) = .clear := by decide
example : check_96e9ff15fea7_35 (List.replicate 10 .unknown) = .pending := by decide
example : check_96e9ff15fea7_35 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文
第二条　本市行政区域内献血活动和献血管理工作，适用本条例。
地域和事项 · 「本市行政区域内献血活动和献血管理工作，适用本条例。」
-/
def domain_34e2718ac47e_2 : Domain := ⟨"浙江省", "宁波市", "献血活动和献血管理工作", false⟩
def check_34e2718ac47e_2 := route domain_34e2718ac47e_2
theorem rule_34e2718ac47e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34e2718ac47e_2 p c fact other = .included ↔ territory domain_34e2718ac47e_2 p c ∧
    fact domain_34e2718ac47e_2.subject = .yes ∧ (domain_34e2718ac47e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34e2718ac47e_2 p c fact other
example : check_34e2718ac47e_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_34e2718ac47e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34e2718ac47e_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第二十三条　企业事业单位和其他生产经营者、个人排放社会生活噪声应当遵守下列规定：
（一）在城市市区噪声敏感建筑物集中区域内，不得使用高音广播喇叭或者其他发出高噪声的音响器材；
（二）在城市市区街道、广场、公园等公共场所组织娱乐、集会等活动，不得使用音响器材产生干扰周围生活环境的过大音量；
（三）使用家用电器、乐器或者进行其他家庭室内娱乐活动，不得从室内发出严重干扰周围居民生活的环境噪声；
（四）在已竣工交付使用的住宅楼内，十二时至十四时、二十时至次日七时，不得使用电钻、电锯、电刨等工具进行产生环境噪声污染影响他人正常休息的装修活动；
（五）在商业经营活动中，不得使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客；
（六）经营中的文化娱乐场所，边界噪声不得超过国家规定的环境噪声排放标准；
（七）在商业经营活动中使用空调器、冷却塔等设备、设施的，边界噪声不得超过国家规定的环境噪声排放标准；
（八）在城市市区噪声敏感建筑物集中区域内进行货物装卸、汽车修理、门窗加工、石材加工、制冰轧冰等商业经营活动的，不得产生妨碍他人正常生活、学习和工作的环境噪声污染。
分项义务 · 「企业事业单位和其他生产经营者、个人排放社会生活噪声应当遵守下列规定：」
-/
def check_2acdb610d04e_23 := review .obligation 8
theorem rule_2acdb610d04e_23 (xs : List Item) :
    check_2acdb610d04e_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2acdb610d04e_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2acdb610d04e_23 (List.replicate 8 .yes) = .clear := by decide
example : check_2acdb610d04e_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_2acdb610d04e_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第二条　本市行政区域内从事生产经营活动的单位（含个体工商户，以下统称生产经营单位）履行安全生产主体责任，适用本规定。法律、法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内从事生产经营活动的单位（含个体工商户，以下统称生产经营单位）履行安全生产主体责任，适用本规定。法律、法规另有规定的，从其规定。」
-/
def domain_5502998de470_2 : Domain := ⟨"浙江省", "宁波市", "从事生产经营活动的单位（含个体工商户，以下统称生产经营单位）履行安全生产主体责任", true⟩
def check_5502998de470_2 := route domain_5502998de470_2
theorem rule_5502998de470_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5502998de470_2 p c fact other = .included ↔ territory domain_5502998de470_2 p c ∧
    fact domain_5502998de470_2.subject = .yes ∧ (domain_5502998de470_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5502998de470_2 p c fact other
example : check_5502998de470_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_5502998de470_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5502998de470_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_5502998de470_2 "浙江省" "宁波市" (fun _ => .yes) .yes = .refer := by decide
example : check_5502998de470_2 "浙江省" "宁波市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第五条　生产经营单位主要负责人应当对本单位安全生产工作全面负责，履行下列职责：
（一）建立、健全本单位安全生产责任制；
（二）组织制定并督促落实本单位安全生产规章制度和操作规程；
（三）组织制定并实施本单位安全生产教育和培训计划；
（四）保证本单位安全生产投入的有效实施；
（五）督促、检查本单位的安全生产工作，督办本单位生产安全事故隐患治理，及时消除生产安全事故隐患；
（六）组织制定并实施本单位的生产安全事故应急救援预案，定期组织或者参与生产安全事故应急救援演练；
（七）及时、如实报告生产安全事故；
（八）每月至少组织研究一次安全生产工作；每季度至少组织落实一次安全生产工作全面检查；
（九）每年向职工大会、职工代表大会、股东会或者股东大会报告本单位安全生产情况，接受工会、从业人员、股东对安全生产工作的监督；未成立职工大会或者职工代表大会的，每年向从业人员通报安全生产工作情况；
（十）法律、法规规定的其他职责。
生产经营单位其他从业人员应当按照安全生产责任制的要求，承担相应的安全生产职责。造成生产安全事故的，依法按照有关规定处理。
分项义务 · 「生产经营单位主要负责人应当对本单位安全生产工作全面负责，履行下列职责：」
-/
def check_5502998de470_5 := review .obligation 10
theorem rule_5502998de470_5 (xs : List Item) :
    check_5502998de470_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_5502998de470_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_5502998de470_5 (List.replicate 10 .yes) = .clear := by decide
example : check_5502998de470_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_5502998de470_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第二十七条　生活垃圾的收集、运输作业，应当遵守下列规定：
（一）使用符合国家规定和本市生活垃圾类别标示、标识的密闭化车辆，防止污水滴漏、扬尘等；
（二）按照规定的时间、地点、线路分类收集、运输，并按照规定运输至指定场所；
（三）收集、运输过程中不得沿途丢弃、遗撒生活垃圾；
（四）按照市容环境卫生主管部门的规定，实时、如实记录收集的生活垃圾类别、数量和运输去向；
（五）其他有关法律、法规的规定和行业规范、操作规程。
再生资源回收经营者，应当按照相关规定，做好接收的可回收物的登记工作。
分项义务 · 「生活垃圾的收集、运输作业，应当遵守下列规定：」
-/
def check_1532cc55f251_27 := review .obligation 5
theorem rule_1532cc55f251_27 (xs : List Item) :
    check_1532cc55f251_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1532cc55f251_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1532cc55f251_27 (List.replicate 5 .yes) = .clear := by decide
example : check_1532cc55f251_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_1532cc55f251_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第三十三条　厨余垃圾、其他垃圾经营性处置单位，应当遵守下列规定：
（一）按照国家、省有关规定和技术标准，配备处置设施设备，保持设施设备正常运行；
（二）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（三）按照处置经营协议，接收交付处置的生活垃圾；
（四）按照规定对处置设施的性能和环保指标进行检测、评价，定期进行水、气、土壤等环境影响监测，并向市容环境卫生主管部门报告；
（五）按照市容环境卫生主管部门的规定，如实记录接收处置的生活垃圾来源、种类、质量、数量，以及再生产品的品种、数量等信息；
（六）法律、法规的其他规定。
分项义务 · 「厨余垃圾、其他垃圾经营性处置单位，应当遵守下列规定：」
-/
def check_1532cc55f251_33 := review .obligation 6
theorem rule_1532cc55f251_33 (xs : List Item) :
    check_1532cc55f251_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1532cc55f251_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1532cc55f251_33 (List.replicate 6 .yes) = .clear := by decide
example : check_1532cc55f251_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_1532cc55f251_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文
第二条　本市行政区域内矛盾纠纷多元化解工作及有关活动，适用本条例。
本条例所称矛盾纠纷多元化解，是指通过建立健全和解、调解、仲裁、行政裁决、行政复议、诉讼等化解方式有机衔接、协调联动的工作机制，及时有效化解矛盾纠纷。
地域和事项 · 「本市行政区域内矛盾纠纷多元化解工作及有关活动，适用本条例。」
-/
def domain_0e4e72e7324c_2 : Domain := ⟨"浙江省", "宁波市", "矛盾纠纷多元化解工作及有关活动", false⟩
def check_0e4e72e7324c_2 := route domain_0e4e72e7324c_2
theorem rule_0e4e72e7324c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e4e72e7324c_2 p c fact other = .included ↔ territory domain_0e4e72e7324c_2 p c ∧
    fact domain_0e4e72e7324c_2.subject = .yes ∧ (domain_0e4e72e7324c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e4e72e7324c_2 p c fact other
example : check_0e4e72e7324c_2 "浙江省" "宁波市" (fun _ => .yes) .no = .included := by decide
example : check_0e4e72e7324c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e4e72e7324c_2 "浙江省" "宁波市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
