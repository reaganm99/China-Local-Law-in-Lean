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

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文
第十三条　设立专用水文测站，不得与国家基本水文测站重复。在国家基本水文测站覆盖的区域，确需设立专用水文测站的，应当按照管理权限报流域管理机构或者省水文机 构批准。其中，因交通、航运、环境保护等需要设立专用水文测站的，有关主管部门在批准前，应当征求流域管理机构或者省水文机构的意见。
申请设立专用水文测站应当具备下列条件：
（一）有满足开展水文监测所需的场地和设施；
（二）有具备水文专业知识的技术人员；
（三）有必要的水文监测技术装备和计量器具；
（四）法律、法规规定的其他条件。
撤销专用水文测站应当报原批准机关批准。
分项义务 · 「申请设立专用水文测站应当具备下列条件：」
-/
def check_fdf66984b7a3_13 := review .obligation 4
theorem rule_fdf66984b7a3_13 (xs : List Item) :
    check_fdf66984b7a3_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fdf66984b7a3_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fdf66984b7a3_13 (List.replicate 4 .yes) = .clear := by decide
example : check_fdf66984b7a3_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_fdf66984b7a3_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文
第二条　本省行政区域内水能资源开发、利用、管理活动，适用本条例。
地域和事项 · 「本省行政区域内水能资源开发、利用、管理活动，适用本条例。」
-/
def domain_a85a2dc4d327_2 : Domain := ⟨"吉林省", "", "水能资源开发、利用、管理活动", false⟩
def check_a85a2dc4d327_2 := route domain_a85a2dc4d327_2
theorem rule_a85a2dc4d327_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a85a2dc4d327_2 p c fact other = .included ↔ territory domain_a85a2dc4d327_2 p c ∧
    fact domain_a85a2dc4d327_2.subject = .yes ∧ (domain_a85a2dc4d327_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a85a2dc4d327_2 p c fact other
example : check_a85a2dc4d327_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_a85a2dc4d327_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a85a2dc4d327_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第十四条　在河道管理范围内，禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植树木和高杆农作物、芦苇、杞柳、荻柴（护堤护岸工程林木除外）；
（三）设置拦河渔具；
（四）弃置矿渣、石渣、煤灰、泥土、粪污、垃圾等；
（五）可能导致水体污染的行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_01dab53e3469_14 := review .prohibition 5
theorem rule_01dab53e3469_14 (xs : List Item) :
    check_01dab53e3469_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_01dab53e3469_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_01dab53e3469_14 (List.replicate 5 .no) = .clear := by decide
example : check_01dab53e3469_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_01dab53e3469_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第二条　本条例适用于本省行政区域内的法律援助活动。
地域和事项 · 「本条例适用于本省行政区域内的法律援助活动。」
-/
def domain_b04da6b8ebff_2 : Domain := ⟨"吉林省", "", "的法律援助活动", false⟩
def check_b04da6b8ebff_2 := route domain_b04da6b8ebff_2
theorem rule_b04da6b8ebff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b04da6b8ebff_2 p c fact other = .included ↔ territory domain_b04da6b8ebff_2 p c ∧
    fact domain_b04da6b8ebff_2.subject = .yes ∧ (domain_b04da6b8ebff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b04da6b8ebff_2 p c fact other
example : check_b04da6b8ebff_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_b04da6b8ebff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b04da6b8ebff_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第二十五条　公民申请法律援助应当采用书面形式，填写申请表；以书面形式提出申请确有困难的，可以口头申请，由法律援助机构工作人员或者代为转交申请的有关机构工作人员代为填写并作书面记录，由申请人确认。
公民申请法律援助应当提交下列材料：
（一）居民身份证或者其他有效身份证明，代理申请人还应当提交有代理权的证明，并载明代理人的基本情况；
（二）申请人住所地或者经常居住地的乡镇人民政府、街道办事处或者相关单位出具的申请人及与其共同生活的家庭成员经济状况证明，申请人向与其共同生活的家庭成员主张权益的，无须提交家庭成员经济状况证明，但应当出具本人的经济状况证明；
（三）与所申请法律援助事项有关的材料。
法律援助机构受理法律援助申请后，应当向申请人出具收到申请材料的书面凭证，载明收到申请材料的名称、数量、日期。
分项义务 · 「公民申请法律援助应当提交下列材料：」
-/
def check_b04da6b8ebff_25 := review .obligation 3
theorem rule_b04da6b8ebff_25 (xs : List Item) :
    check_b04da6b8ebff_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b04da6b8ebff_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b04da6b8ebff_25 (List.replicate 3 .yes) = .clear := by decide
example : check_b04da6b8ebff_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_b04da6b8ebff_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第三十九条　有下列情形之一的，应当终止法律援助：
（一）受援人的经济收入状况发生变化，不再符合法律援助条件的；
（二）受援人以提供虚假申请材料或者其他不正当手段获得法律援助的；
（三）案件依法终止审理或者被撤销的；
（四）受援人自行委托其他代理人或者辩护人的；
（五）受援人要求终止法律援助的，但应当通知辩护的情形除外；
（六）受援人利用法律援助从事违法活动的；
（七）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据的；
（八）受援人拒不签署应当由其本人签字的法律文书和有关材料，导致法律援助事项无法办理的；
（九）获得先予援助的受援人未按规定补交材料的；
（十）法律、法规规定的应当终止的其他情形。
法律援助机构终止法律援助的，应当作出书面决定并通知受援人，同时书面告知有关机关、单位。
列举情形之一 · 「有下列情形之一的，应当终止法律援助：」
-/
def check_b04da6b8ebff_39 := review .alternative 10
theorem rule_b04da6b8ebff_39 (xs : List Item) :
    check_b04da6b8ebff_39 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_b04da6b8ebff_39 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_b04da6b8ebff_39 (List.replicate 10 .no) = .clear := by decide
example : check_b04da6b8ebff_39 (List.replicate 10 .unknown) = .pending := by decide
example : check_b04da6b8ebff_39 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第二条　本条例适用于本省行政区域内的消防安全活动和应急救援工作。
地域和事项 · 「本条例适用于本省行政区域内的消防安全活动和应急救援工作。」
-/
def domain_25a3e998ed82_2 : Domain := ⟨"吉林省", "", "的消防安全活动和应急救援工作", false⟩
def check_25a3e998ed82_2 := route domain_25a3e998ed82_2
theorem rule_25a3e998ed82_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25a3e998ed82_2 p c fact other = .included ↔ territory domain_25a3e998ed82_2 p c ∧
    fact domain_25a3e998ed82_2.subject = .yes ∧ (domain_25a3e998ed82_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25a3e998ed82_2 p c fact other
example : check_25a3e998ed82_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_25a3e998ed82_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25a3e998ed82_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第十一条　公安机关消防机构履行下列职责：
（一）贯彻、执行消防法律法规，依法开展消防监督检查工作，督促整改火灾隐患；
（二）负责建设工程消防设计的审核、备案，建设工程竣工后的消防验收、备案，公众聚集场所投入使用、营业前的消防安全检查；
（三）开展消防法律法规宣传，组织消防安全专门培训，管理或者指导消防队伍的建设和训练，根据需要指导单位开展消防演练；
（四）负责消防产品使用、维修环节的监督检查；
（五）对消防技术服务机构进行监督指导；
（六）组织、指挥、承担火灾扑救工作，负责调查火灾原因，统计火灾损失；
（七）参加政府统一领导的应急救援工作；
（八）法律法规规定的其他职责。
公安派出所依据本条例和国家有关规定开展消防监督检查、火灾事故调查和消防宣传教育。
分项义务 · 「公安机关消防机构履行下列职责：」
-/
def check_25a3e998ed82_11 := review .obligation 8
theorem rule_25a3e998ed82_11 (xs : List Item) :
    check_25a3e998ed82_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_25a3e998ed82_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_25a3e998ed82_11 (List.replicate 8 .yes) = .clear := by decide
example : check_25a3e998ed82_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_25a3e998ed82_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第十二条　机关、团体、企业、事业等单位应当履行消防法第十六条规定的消防安全责任。
单位制定的灭火和应急疏散预案应当包括下列内容：
（一）确定灭火行动、通讯联络、疏散引导、安全防护救护等人员分工；
（二）报警和接警处置措施；
（三）扑救初起火灾和应急疏散措施；
（四）通信联络、安全防护救护措施。
学校、幼儿园、养老院、福利院、医院等单位制定的灭火和应急疏散预案应当包含火灾发生时优先保护未成年人、老年人、残疾人、病人的相应措施。
单位的主要负责人是本单位的消防安全责任人。
分项义务 · 「单位制定的灭火和应急疏散预案应当包括下列内容：」
-/
def check_25a3e998ed82_12 := review .obligation 4
theorem rule_25a3e998ed82_12 (xs : List Item) :
    check_25a3e998ed82_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_25a3e998ed82_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_25a3e998ed82_12 (List.replicate 4 .yes) = .clear := by decide
example : check_25a3e998ed82_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_25a3e998ed82_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文
第九条　备案、领取清真标识，应当提交下列材料：
（一）企业从业人员总数及具有清真饮食习惯的民族的从业人员的名单、身份证及其复印件；
（二）企业生产经营活动的负责人中具有清真饮食习惯的民族的人员的身份证、聘任书及其复印件；
（三）个体工商户的身份证及其复印件。
分项义务 · 「备案、领取清真标识，应当提交下列材料：」
-/
def check_218f4dce1bfa_9 := review .obligation 3
theorem rule_218f4dce1bfa_9 (xs : List Item) :
    check_218f4dce1bfa_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_218f4dce1bfa_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_218f4dce1bfa_9 (List.replicate 3 .yes) = .clear := by decide
example : check_218f4dce1bfa_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_218f4dce1bfa_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第二条　本条例适用于本省行政区域内从事渔业活动的单位和个人。
地域和事项 · 「本条例适用于本省行政区域内从事渔业活动的单位和个人。」
-/
def domain_cd30c5ab4628_2 : Domain := ⟨"吉林省", "", "从事渔业活动的单位和个人", false⟩
def check_cd30c5ab4628_2 := route domain_cd30c5ab4628_2
theorem rule_cd30c5ab4628_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd30c5ab4628_2 p c fact other = .included ↔ territory domain_cd30c5ab4628_2 p c ∧
    fact domain_cd30c5ab4628_2.subject = .yes ∧ (domain_cd30c5ab4628_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd30c5ab4628_2 p c fact other
example : check_cd30c5ab4628_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_cd30c5ab4628_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd30c5ab4628_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第二条　本条例适用于本省行政区域内燃气的规划、建设、经营、燃气器具的安装、维修、销售和燃气的使用及安全管理。
地域和事项 · 「本条例适用于本省行政区域内燃气的规划、建设、经营、燃气器具的安装、维修、销售和燃气的使用及安全管理。」
-/
def domain_9211ee88d043_2 : Domain := ⟨"吉林省", "", "燃气的规划、建设、经营、燃气器具的安装、维修、销售和燃气的使用及安全管理", false⟩
def check_9211ee88d043_2 := route domain_9211ee88d043_2
theorem rule_9211ee88d043_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9211ee88d043_2 p c fact other = .included ↔ territory domain_9211ee88d043_2 p c ∧
    fact domain_9211ee88d043_2.subject = .yes ∧ (domain_9211ee88d043_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9211ee88d043_2 p c fact other
example : check_9211ee88d043_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_9211ee88d043_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9211ee88d043_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第十七条　使用液化石油气钢瓶供应燃气的经营企业，应当遵守下列规定：
（一）不得用不合格的液化石油气钢瓶充装液化石油气；
（二）不得用液化石油气槽车直接向液化石油气钢瓶充装液化石油气；
（三）不得用液化石油气钢瓶相互转充液化石油气；
（四）不得购销无出厂合格证的液化石油气；
（五）不得在公共建筑和居民住宅建筑内集中存放装有液化石油气的钢瓶；
（六）按法定计量单位计量，保证足量，并公开价格；
（七）应当抽出残液后充装液化石油气；
（八）制定和公示服务标准。
分项义务 · 「使用液化石油气钢瓶供应燃气的经营企业，应当遵守下列规定：」
-/
def check_9211ee88d043_17 := review .obligation 8
theorem rule_9211ee88d043_17 (xs : List Item) :
    check_9211ee88d043_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9211ee88d043_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9211ee88d043_17 (List.replicate 8 .yes) = .clear := by decide
example : check_9211ee88d043_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_9211ee88d043_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第三十一条　燃气用户不得实施下列行为：
（一）损坏公用燃气设施；
（二）在不具备安全用气条件的公共场所使用燃气；
（三）自行拆卸、安装、改装燃气设施；
（四）将燃气设施作为负重支架或电器设施的接地导体；
（五）自行倾倒液化石油气钢瓶残液或者自行倒换液化石油气钢瓶之间的燃气；
（六）自行改换液化石油气钢瓶检验标志；
（七）盗用、转供燃气；
（八）其他影响燃气使用安全的行为。
分项禁止 · 「燃气用户不得实施下列行为：」
-/
def check_9211ee88d043_31 := review .prohibition 8
theorem rule_9211ee88d043_31 (xs : List Item) :
    check_9211ee88d043_31 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_9211ee88d043_31 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_9211ee88d043_31 (List.replicate 8 .no) = .clear := by decide
example : check_9211ee88d043_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_9211ee88d043_31 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第二条　本条例适用于本省行政区域内的物业管理活动及其监督管理。
本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护，管理、维护环境卫生和相关秩序的活动。物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本省行政区域内的物业管理活动及其监督管理。」
-/
def domain_98bb4f2a7df6_2 : Domain := ⟨"吉林省", "", "的物业管理活动及其监督管理", false⟩
def check_98bb4f2a7df6_2 := route domain_98bb4f2a7df6_2
theorem rule_98bb4f2a7df6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98bb4f2a7df6_2 p c fact other = .included ↔ territory domain_98bb4f2a7df6_2 p c ∧
    fact domain_98bb4f2a7df6_2.subject = .yes ∧ (domain_98bb4f2a7df6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98bb4f2a7df6_2 p c fact other
example : check_98bb4f2a7df6_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_98bb4f2a7df6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98bb4f2a7df6_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五条　县级以上人民政府物业主管部门负责本行政区域内物业管理活动的监督管理工作，依法履行下列职责：
（一）制定物业管理相关政策和措施；
（二）指导街道办事处、乡镇人民政府对物业管理活动进行监督管理；
（三）指导街道办事处、乡镇人民政府调解物业管理纠纷；
（四）建立健全物业服务规范与质量考核体系；
（五）建立健全物业服务信用管理体系；
（六）建立健全物业管理电子信息平台；
（七）对物业招投标活动进行监督管理；
（八）对建筑物及其附属设施的维修资金（以下统称专项维修资金）交存、使用情况进行监督管理；
（九）组织开展物业管理相关培训；
（十）实施法律、法规规定的物业管理方面的其他监督管理职责。
分项义务 · 「县级以上人民政府物业主管部门负责本行政区域内物业管理活动的监督管理工作，依法履行下列职责：」
-/
def check_98bb4f2a7df6_5 := review .obligation 10
theorem rule_98bb4f2a7df6_5 (xs : List Item) :
    check_98bb4f2a7df6_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_98bb4f2a7df6_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_98bb4f2a7df6_5 (List.replicate 10 .yes) = .clear := by decide
example : check_98bb4f2a7df6_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_98bb4f2a7df6_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第六条　街道办事处、乡镇人民政府负责本行政区域内物业管理活动的指导和监督管理工作，依法履行下列职责：
（一）组织成立首次业主大会会议筹备组；
（二）指导和协助业主大会的成立、业主委员会的选举和换届；
（三）指导和监督业主大会、业主委员会、物业服务人依法履行职责；
（四）对物业管理区域内的物业服务实施监督检查；
（五）指导和监督物业承接查验、物业服务人退出交接活动；
（六）建立物业管理纠纷调解、投诉和举报处理机制，调解物业管理纠纷，处理物业管理相关投诉和举报；
（七）协调和监督老旧住宅小区物业管理；
（八）实施法律、法规规定的物业管理方面的其他监督管理职责。
分项义务 · 「街道办事处、乡镇人民政府负责本行政区域内物业管理活动的指导和监督管理工作，依法履行下列职责：」
-/
def check_98bb4f2a7df6_6 := review .obligation 8
theorem rule_98bb4f2a7df6_6 (xs : List Item) :
    check_98bb4f2a7df6_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_98bb4f2a7df6_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_98bb4f2a7df6_6 (List.replicate 8 .yes) = .clear := by decide
example : check_98bb4f2a7df6_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_98bb4f2a7df6_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第三十三条　业主、物业使用人应当遵守管理规约。管理规约应当包括下列内容：
（一）物业的使用、维护和管理；
（二）专项维修资金的筹集、使用和管理；
（三）业主共有部分的经营与收益分配；
（四）业主共同利益的维护；
（五）业主共同管理权的行使；
（六）业主应当履行的义务；
（七）违反管理规约应当承担的责任。
对未及时支付物业费等情形，管理规约可以规定由业主委员会或者物业服务人采取合法方式，在物业管理区域内就相关情况予以公告。
本条例所称物业使用人，是指除业主以外合法占有、使用物业的单位或者个人，包括但是不限于物业的承租人。
分项义务 · 「管理规约应当包括下列内容：」
-/
def check_98bb4f2a7df6_33 := review .obligation 7
theorem rule_98bb4f2a7df6_33 (xs : List Item) :
    check_98bb4f2a7df6_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_98bb4f2a7df6_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_98bb4f2a7df6_33 (List.replicate 7 .yes) = .clear := by decide
example : check_98bb4f2a7df6_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_98bb4f2a7df6_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第四十一条　业主委员会是业主大会的执行机构，由业主大会会议选举产生。业主委员会应当依法履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与物业服务企业或者其他管理人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）督促业主按时支付物业费以及其他相关费用；
（六）起草共有部分、共有资金使用与管理办法，并提请业主大会决定；
（七）组织和监督专项维修资金的筹集和使用；
（八）调解业主之间、业主与物业服务人之间因物业使用、维护和管理产生的纠纷；
（九）配合街道办事处、乡镇人民政府、居（村）民委员会等做好物业管理区域内的社区建设、社会治安和公益宣传等工作；
（十）制定印章管理和档案管理制度，并建立相关档案供业主查询；
（十一）存档业主大会、业主委员会会议记录和会议决定；
（十二）法律、法规以及业主大会赋予的其他职责。
分项义务 · 「业主委员会应当依法履行下列职责：」
-/
def check_98bb4f2a7df6_41 := review .obligation 12
theorem rule_98bb4f2a7df6_41 (xs : List Item) :
    check_98bb4f2a7df6_41 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_98bb4f2a7df6_41 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_98bb4f2a7df6_41 (List.replicate 12 .yes) = .clear := by decide
example : check_98bb4f2a7df6_41 (List.replicate 12 .unknown) = .pending := by decide
example : check_98bb4f2a7df6_41 (List.replicate 11 .no) = .wrongCount := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十二条　业主委员会成员、候补成员有下列情形之一的，业主委员会应当提请业主大会罢免其成员资格：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定的；
（二）业主委员会成员一年内缺席业主委员会会议总次数达到一半的；
（三）利用职务之便接受减免物业费、停车费等相关物业服务费用的；
（四）非法收受建设单位、物业服务人或者其他利害关系人提供的利益、报酬或者向其索取利益、报酬的；
（五）利用成员资格谋取私利损害业主共同利益的；
（六）泄露业主信息的；
（七）虚构、篡改、隐匿、销毁物业管理活动中形成的文件资料的；
（八）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作的；
（九）擅自使用业主大会、业主委员会印章的；
（十）违反业主大会议事规则或者未经业主大会授权，与物业服务人签订、修改物业服务合同的；
（十一）将业主共有财产借给他人、设定担保等挪用、侵占业主共有财产的；
（十二）不宜担任业主委员会成员、候补成员的其他情形。
业主委员会未提请业主大会罢免其成员资格的，物业所在地的街道办事处、乡镇人民政府调查核实后，应当责令该成员暂停履行职责，由业主大会决定终止其成员资格。
列举情形之一 · 「业主委员会成员、候补成员有下列情形之一的，业主委员会应当提请业主大会罢免其成员资格：」
-/
def check_98bb4f2a7df6_52 := review .alternative 12
theorem rule_98bb4f2a7df6_52 (xs : List Item) :
    check_98bb4f2a7df6_52 xs = .matched ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 12 xs
example : check_98bb4f2a7df6_52 (.yes :: List.replicate 11 .unknown) = .matched := by decide
example : check_98bb4f2a7df6_52 (List.replicate 12 .no) = .clear := by decide
example : check_98bb4f2a7df6_52 (List.replicate 12 .unknown) = .pending := by decide
example : check_98bb4f2a7df6_52 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第五十五条　有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但是因各种原因未能成立的；
（三）召开业主大会会议，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，但是因各种原因未能选举产生的。
物业管理委员会作为临时机构，依照本条例承担业主委员会的相关职责，组织业主共同决定物业管理事项，推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
列举情形之一 · 「有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：」
-/
def check_98bb4f2a7df6_55 := review .alternative 4
theorem rule_98bb4f2a7df6_55 (xs : List Item) :
    check_98bb4f2a7df6_55 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_98bb4f2a7df6_55 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_98bb4f2a7df6_55 (List.replicate 4 .no) = .clear := by decide
example : check_98bb4f2a7df6_55 (List.replicate 4 .unknown) = .pending := by decide
example : check_98bb4f2a7df6_55 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第二条　本条例适用于本省行政区域内生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内生态环境保护及其监督管理活动。」
-/
def domain_e8d0998cc9fc_2 : Domain := ⟨"吉林省", "", "生态环境保护及其监督管理活动", false⟩
def check_e8d0998cc9fc_2 := route domain_e8d0998cc9fc_2
theorem rule_e8d0998cc9fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e8d0998cc9fc_2 p c fact other = .included ↔ territory domain_e8d0998cc9fc_2 p c ∧
    fact domain_e8d0998cc9fc_2.subject = .yes ∧ (domain_e8d0998cc9fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e8d0998cc9fc_2 p c fact other
example : check_e8d0998cc9fc_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_e8d0998cc9fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e8d0998cc9fc_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第三十四条　重点排污单位的主要负责人负责本单位的生态环境保护工作，明确相关人员责任，并履行下列职责：
（一）组织建立健全本单位生态环境保护管理责任制度；
（二）定期研究解决生态环境保护有关问题；
（三）保障污染防治设施、设备正常运行；
（四）配合各级人民政府及其有关部门开展生态环境保护工作方面的检查和调查，落实整改措施；
（五）负责组织编制、实施本单位的突发生态环境事件应急预案和事故应急处置工作；
（六）法律法规规定的其他职责。
其他企业事业单位和其他生产经营者的主要负责人应当按照有关规定建立相应制度，明确单位负责人和相关人员的责任。
分项义务 · 「重点排污单位的主要负责人负责本单位的生态环境保护工作，明确相关人员责任，并履行下列职责：」
-/
def check_e8d0998cc9fc_34 := review .obligation 6
theorem rule_e8d0998cc9fc_34 (xs : List Item) :
    check_e8d0998cc9fc_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e8d0998cc9fc_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e8d0998cc9fc_34 (List.replicate 6 .yes) = .clear := by decide
example : check_e8d0998cc9fc_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_e8d0998cc9fc_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第二条　本省行政区域内电力设施的保护及其相关活动，适用本条例。
本条例所称的电力设施包括发电设施、变电设施、电力线路设施及其有关辅助设施。
地域和事项 · 「本省行政区域内电力设施的保护及其相关活动，适用本条例。」
-/
def domain_d70b7ebaa6e2_2 : Domain := ⟨"吉林省", "", "电力设施的保护及其相关活动", false⟩
def check_d70b7ebaa6e2_2 := route domain_d70b7ebaa6e2_2
theorem rule_d70b7ebaa6e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d70b7ebaa6e2_2 p c fact other = .included ↔ territory domain_d70b7ebaa6e2_2 p c ∧
    fact domain_d70b7ebaa6e2_2.subject = .yes ∧ (domain_d70b7ebaa6e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d70b7ebaa6e2_2 p c fact other
example : check_d70b7ebaa6e2_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_d70b7ebaa6e2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d70b7ebaa6e2_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第十七条　任何单位和个人不得从事下列危害发电设施、变电设施的行为：
（一）闯入发电厂、变电站、风力和太阳能等新能源发电场、换流站、开关站内，扰乱生产和工作秩序，移动、损坏标志物；
（二）危及输水、输油、供热、排灰等管道（沟）的安全运行；
（三）影响专用铁路、公路、桥梁、码头的使用；
（四）在用于水力发电的水库内，进入距水工建筑物300米区域内炸鱼、捕鱼、游泳、划船及其他可能危及水工建筑物安全的行为；
（五）其他危害发电设施、变电设施的行为。
禁止在发电厂、变电站围墙外侧5米区域内堆放易爆物。在发电厂、变电站围墙外侧5米区域内露天堆放谷物、草料、木材、秸秆、垃圾、矿渣、易燃物的，应当采取覆盖遮挡等安全措施，并及时清理。
禁止在发电厂、变电站围墙外侧300米区域内施放风筝、气球等空中漂移物。
禁止向发电设施、变电设施的排水排洪渠道上倾倒残土、垃圾等杂物，阻塞沟道。在发电设施、变电设施周围挖掘沟渠应当采取措施防止危害发电设施、变电设施安全。
分项禁止 · 「任何单位和个人不得从事下列危害发电设施、变电设施的行为：」
-/
def check_d70b7ebaa6e2_17 := review .prohibition 5
theorem rule_d70b7ebaa6e2_17 (xs : List Item) :
    check_d70b7ebaa6e2_17 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_d70b7ebaa6e2_17 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_d70b7ebaa6e2_17 (List.replicate 5 .no) = .clear := by decide
example : check_d70b7ebaa6e2_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_d70b7ebaa6e2_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第二十四条　任何单位和个人不得从事下列危害电力设施建设的行为：
（一）非法占用电力设施建设项目用地；
（二）涂改、移动、损坏、拔除电力设施建设的测量标桩和标记；
（三）破坏、封堵施工道路，截断施工水源或者电源。
分项禁止 · 「任何单位和个人不得从事下列危害电力设施建设的行为：」
-/
def check_d70b7ebaa6e2_24 := review .prohibition 3
theorem rule_d70b7ebaa6e2_24 (xs : List Item) :
    check_d70b7ebaa6e2_24 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d70b7ebaa6e2_24 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d70b7ebaa6e2_24 (List.replicate 3 .no) = .clear := by decide
example : check_d70b7ebaa6e2_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_d70b7ebaa6e2_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第二条　本省行政区域内的畜禽屠宰及其监督管理活动，适用本条例。
本条例所称畜禽是指列入国家畜禽遗传资源目录的猪、牛、马、驴、羊、鹿、兔、鸡、鸭、鹅。
本条例所称畜禽产品包括畜禽屠宰分割后未经加工的胴体、肉、脂、脏器、血液、骨、头（颈）、蹄（爪）、皮、尾、翅等。
地域和事项 · 「本省行政区域内的畜禽屠宰及其监督管理活动，适用本条例。」
-/
def domain_4345d502c9a6_2 : Domain := ⟨"吉林省", "", "的畜禽屠宰及其监督管理活动", false⟩
def check_4345d502c9a6_2 := route domain_4345d502c9a6_2
theorem rule_4345d502c9a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4345d502c9a6_2 p c fact other = .included ↔ territory domain_4345d502c9a6_2 p c ∧
    fact domain_4345d502c9a6_2.subject = .yes ∧ (domain_4345d502c9a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4345d502c9a6_2 p c fact other
example : check_4345d502c9a6_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_4345d502c9a6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4345d502c9a6_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文
第二条　本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。」
-/
def domain_ac3a896e93af_2 : Domain := ⟨"吉林省", "", "知识产权创造、运用、保护、管理、服务以及相关活动", false⟩
def check_ac3a896e93af_2 := route domain_ac3a896e93af_2
theorem rule_ac3a896e93af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac3a896e93af_2 p c fact other = .included ↔ territory domain_ac3a896e93af_2 p c ∧
    fact domain_ac3a896e93af_2.subject = .yes ∧ (domain_ac3a896e93af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac3a896e93af_2 p c fact other
example : check_ac3a896e93af_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac3a896e93af_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac3a896e93af_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第十六条　娱乐场所和旅馆、洗浴、会所、茶馆、酒吧、网吧等场所的经营者、管理者，应当建立并执行内部管理制度，加强日常巡查，防止场所内发生毒品违法犯罪行为。
前款所列场所从业人员不得实施下列行为：
（一）贩卖、提供毒品；
（二）组织、强迫、教唆、引诱、欺骗、容留他人吸食、注射毒品；
（三）为进入场所的人员实施上述行为提供条件。
本条第一款所列场所从业人员发现场所内有贩毒、吸毒等违法犯罪活动的，应当立即报告公安机关并协助调查取证。
分项禁止 · 「前款所列场所从业人员不得实施下列行为：」
-/
def check_d544f69c1a05_16 := review .prohibition 3
theorem rule_d544f69c1a05_16 (xs : List Item) :
    check_d544f69c1a05_16 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d544f69c1a05_16 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d544f69c1a05_16 (List.replicate 3 .no) = .clear := by decide
example : check_d544f69c1a05_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_d544f69c1a05_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文
第二条　在本省行政区域内从事科学技术研究与开发、技术创新与应用、成果转化与推广、人才培养与引进、科学技术普及与交流以及相关的服务与管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事科学技术研究与开发、技术创新与应用、成果转化与推广、人才培养与引进、科学技术普及与交流以及相关的服务与管理活动，适用本条例。」
-/
def domain_513a1b55672b_2 : Domain := ⟨"吉林省", "", "从事科学技术研究与开发、技术创新与应用、成果转化与推广、人才培养与引进、科学技术普及与交流以及相关的服务与管理活动", false⟩
def check_513a1b55672b_2 := route domain_513a1b55672b_2
theorem rule_513a1b55672b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_513a1b55672b_2 p c fact other = .included ↔ territory domain_513a1b55672b_2 p c ∧
    fact domain_513a1b55672b_2.subject = .yes ∧ (domain_513a1b55672b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_513a1b55672b_2 p c fact other
example : check_513a1b55672b_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_513a1b55672b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_513a1b55672b_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第二条　本条例适用于本省行政区域内从事粮食的收购、储存、运输、加工、销售、进出口等经营活动（以下统称粮食经营活动）及其安全保障和监督管理。
本条例所称粮食，是指小麦、稻谷、玉米、大豆、杂粮及其成品粮。
地域和事项 · 「本条例适用于本省行政区域内从事粮食的收购、储存、运输、加工、销售、进出口等经营活动（以下统称粮食经营活动）及其安全保障和监督管理。」
-/
def domain_48e77c1b2f4f_2 : Domain := ⟨"吉林省", "", "从事粮食的收购、储存、运输、加工、销售、进出口等经营活动（以下统称粮食经营活动）及其安全保障和监督管理", false⟩
def check_48e77c1b2f4f_2 := route domain_48e77c1b2f4f_2
theorem rule_48e77c1b2f4f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48e77c1b2f4f_2 p c fact other = .included ↔ territory domain_48e77c1b2f4f_2 p c ∧
    fact domain_48e77c1b2f4f_2.subject = .yes ∧ (domain_48e77c1b2f4f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48e77c1b2f4f_2 p c fact other
example : check_48e77c1b2f4f_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_48e77c1b2f4f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48e77c1b2f4f_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第九条　粮食收购者收购粮食，应当遵守下列规定：
（一）告知售粮者或者在收购场所公示收购粮食的品种、质量标准和价格；
（二）执行国家粮食质量标准，按质论价，不得损害农民和其他粮食生产者的利益；
（三）及时向售粮者支付售粮款，不得拖欠；
（四）不得接受任何组织或者个人的委托代扣、代缴任何税、费和其他款项；
（五）按照国家有关规定进行质量安全检验，确保粮食质量安全，对不符合食品安全标准的粮食应当作为非食用用途单独储存。
分项义务 · 「粮食收购者收购粮食，应当遵守下列规定：」
-/
def check_48e77c1b2f4f_9 := review .obligation 5
theorem rule_48e77c1b2f4f_9 (xs : List Item) :
    check_48e77c1b2f4f_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_48e77c1b2f4f_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_48e77c1b2f4f_9 (List.replicate 5 .yes) = .clear := by decide
example : check_48e77c1b2f4f_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_48e77c1b2f4f_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第十一条　粮食收购者、从事粮食储存的企业（以下简称粮食储存企业），应当遵守下列规定：
（一）仓储设施符合粮食储存有关标准和技术规范、污染源和危险源安全距离规定，以及安全生产法律、法规的要求，具有与储存品种、规模、周期等相适应的仓储条件；
（二）不同品种、性质、生产年份、等级、安全水分、食用和非食用的粮食分类存放；
（三）不得将粮食与可能对粮食产生污染的有毒有害物质混存；
（四）储存粮食不得使用国家禁止使用的化学药剂或者超量使用化学药剂；
（五）国家和省有关粮食储存的其他规定。
分项义务 · 「粮食收购者、从事粮食储存的企业（以下简称粮食储存企业），应当遵守下列规定：」
-/
def check_48e77c1b2f4f_11 := review .obligation 5
theorem rule_48e77c1b2f4f_11 (xs : List Item) :
    check_48e77c1b2f4f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_48e77c1b2f4f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_48e77c1b2f4f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_48e77c1b2f4f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_48e77c1b2f4f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第十八条　粮食经纪人应当遵守下列规定：
（一）遵守法律、法规，执行粮食收购政策；
（二）坚持优质优价、按质论价、公平交易，不散布虚假信息，自觉维护粮食收购市场收购秩序；
（三）向售粮农民提供有关国家粮食收购政策、价格、质量标准等咨询服务，及时支付售粮款。
鼓励粮食行业协会对粮食经纪人开展培训，提升粮食经纪人职业素质和从业能力。
分项义务 · 「粮食经纪人应当遵守下列规定：」
-/
def check_48e77c1b2f4f_18 := review .obligation 3
theorem rule_48e77c1b2f4f_18 (xs : List Item) :
    check_48e77c1b2f4f_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48e77c1b2f4f_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48e77c1b2f4f_18 (List.replicate 3 .yes) = .clear := by decide
example : check_48e77c1b2f4f_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_48e77c1b2f4f_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文
第二条　本条例适用于本省行政区域内开展红十字工作及相关活动。
地域和事项 · 「本条例适用于本省行政区域内开展红十字工作及相关活动。」
-/
def domain_bdbe34b4f9a2_2 : Domain := ⟨"吉林省", "", "开展红十字工作及相关活动", false⟩
def check_bdbe34b4f9a2_2 := route domain_bdbe34b4f9a2_2
theorem rule_bdbe34b4f9a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bdbe34b4f9a2_2 p c fact other = .included ↔ territory domain_bdbe34b4f9a2_2 p c ∧
    fact domain_bdbe34b4f9a2_2.subject = .yes ∧ (domain_bdbe34b4f9a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bdbe34b4f9a2_2 p c fact other
example : check_bdbe34b4f9a2_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_bdbe34b4f9a2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bdbe34b4f9a2_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文
第十五条　县级以上红十字会依法履行下列职责：
（一）宣传和贯彻《中华人民共和国红十字会法》等有关法律法规；
（二）开展救援、救灾的相关工作，建立红十字应急救援体系，在战争、武装冲突和自然灾害、事故灾难、公共卫生事件等突发事件中，对伤病人员和其他受害者提供紧急救援和人道救助；
（三）开展应急救护培训，普及应急救护、防灾避险和卫生健康知识，组织志愿者参与现场救护；
（四）参与、推动无偿献血、遗体和人体器官（组织）捐献工作，参与开展造血干细胞捐献的相关工作；
（五）组织开展红十字志愿服务、红十字青少年工作；
（六）宣传红十字运动基本知识，弘扬红十字精神；
（七）按照中国红十字会总会的部署，参与国际人道救援工作；
（八）完成人民政府委托事宜，协助人民政府开展与其职责相关的其他人道主义活动。
依据中国红十字会章程，县级以上红十字会可以根据实际通过红十字服务站、红十字博爱家园等，对易受损人群进行救助，为困难群众提供服务；依法开展募捐活动；兴办符合红十字运动宗旨的公益事业。
分项义务 · 「县级以上红十字会依法履行下列职责：」
-/
def check_bdbe34b4f9a2_15 := review .obligation 8
theorem rule_bdbe34b4f9a2_15 (xs : List Item) :
    check_bdbe34b4f9a2_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bdbe34b4f9a2_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bdbe34b4f9a2_15 (List.replicate 8 .yes) = .clear := by decide
example : check_bdbe34b4f9a2_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_bdbe34b4f9a2_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文
第二十六条　保护责任人应当履行下列责任：
（一）开展日常巡查、保护、保养、维护；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现安全隐患或者重大险情，立即向有关部门报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修；
（五）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_72d025b3457e_26 := review .obligation 5
theorem rule_72d025b3457e_26 (xs : List Item) :
    check_72d025b3457e_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_72d025b3457e_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_72d025b3457e_26 (List.replicate 5 .yes) = .clear := by decide
example : check_72d025b3457e_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_72d025b3457e_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文
第二条　本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。」
-/
def domain_b0296096f321_2 : Domain := ⟨"吉林省", "", "各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动", false⟩
def check_b0296096f321_2 := route domain_b0296096f321_2
theorem rule_b0296096f321_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0296096f321_2 p c fact other = .included ↔ territory domain_b0296096f321_2 p c ∧
    fact domain_b0296096f321_2.subject = .yes ∧ (domain_b0296096f321_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0296096f321_2 p c fact other
example : check_b0296096f321_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_b0296096f321_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0296096f321_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文
第八条　各级人民政府、县级以上人民政府统计机构和有关部门及其负责人应当保障统计活动依法进行，不得实施下列行为：
（一）侵犯统计机构、统计人员独立行使统计调查、统计报告、统计监督职权；
（二）自行修改统计机构、统计人员依法搜集、整理的统计资料或者编造虚假统计数据；
（三）以任何方式要求统计机构、统计人员或者其他单位、人员伪造、篡改统计资料；
（四）以任何方式授意、指使、强令统计调查对象或者其他单位、人员编造虚假统计资料；
（五）对依法履行职责或者拒绝、抵制统计违法行为的统计人员打击报复。
统计调查对象应当依照统计法律、法规和国家有关规定，真实、准确、完整、及时地提供统计资料，拒绝、抵制弄虚作假等违法行为，不得提供不真实或者不完整的统计资料，不得迟报、拒报统计资料。
分项禁止 · 「各级人民政府、县级以上人民政府统计机构和有关部门及其负责人应当保障统计活动依法进行，不得实施下列行为：」
-/
def check_b0296096f321_8 := review .prohibition 5
theorem rule_b0296096f321_8 (xs : List Item) :
    check_b0296096f321_8 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b0296096f321_8 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b0296096f321_8 (List.replicate 5 .no) = .clear := by decide
example : check_b0296096f321_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_b0296096f321_8 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文
第三条　本条例适用于本省行政区域内的绿化规划、建设、保护和管理。
地域和事项 · 「本条例适用于本省行政区域内的绿化规划、建设、保护和管理。」
-/
def domain_7d0bac280339_3 : Domain := ⟨"吉林省", "", "的绿化规划、建设、保护和管理", false⟩
def check_7d0bac280339_3 := route domain_7d0bac280339_3
theorem rule_7d0bac280339_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d0bac280339_3 p c fact other = .included ↔ territory domain_7d0bac280339_3 p c ∧
    fact domain_7d0bac280339_3.subject = .yes ∧ (domain_7d0bac280339_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d0bac280339_3 p c fact other
example : check_7d0bac280339_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_7d0bac280339_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d0bac280339_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第二条　本省行政区域内绿色建筑的规划、设计、建设、运营、改造以及与此相关的技术推广、引导激励和监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内绿色建筑的规划、设计、建设、运营、改造以及与此相关的技术推广、引导激励和监督管理等活动，适用本条例。」
-/
def domain_f4c0d6af6ef0_2 : Domain := ⟨"吉林省", "", "绿色建筑的规划、设计、建设、运营、改造以及与此相关的技术推广、引导激励和监督管理等活动", false⟩
def check_f4c0d6af6ef0_2 := route domain_f4c0d6af6ef0_2
theorem rule_f4c0d6af6ef0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4c0d6af6ef0_2 p c fact other = .included ↔ territory domain_f4c0d6af6ef0_2 p c ∧
    fact domain_f4c0d6af6ef0_2.subject = .yes ∧ (domain_f4c0d6af6ef0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4c0d6af6ef0_2 p c fact other
example : check_f4c0d6af6ef0_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_f4c0d6af6ef0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4c0d6af6ef0_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第二十五条　绿色建筑的运营应当符合下列要求：
（一）运行管理制度完备；
（二）屋顶、外墙、外门窗、外保温等建筑围护结构完好；
（三）采暖通风、空调、给排水、照明、供配电、电梯等设备系统运行正常；
（四）节能、节水和建筑用能、用水分项计量及监测等设施设备运行正常；
（五）绿地率和室内的温湿度、噪声、空气品质等环境指标达到绿色建筑相应标准；
（六）废气、污水、固体废弃物及其他有害物质排放和处置符合国家和省的规定。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_f4c0d6af6ef0_25 := review .obligation 6
theorem rule_f4c0d6af6ef0_25 (xs : List Item) :
    check_f4c0d6af6ef0_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f4c0d6af6ef0_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f4c0d6af6ef0_25 (List.replicate 6 .yes) = .clear := by decide
example : check_f4c0d6af6ef0_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4c0d6af6ef0_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文
第三条　本省行政区域内校企合作的组织、实施、保障、监督等工作，适用本条例。
地域和事项 · 「本省行政区域内校企合作的组织、实施、保障、监督等工作，适用本条例。」
-/
def domain_0cf2fb8e93ea_3 : Domain := ⟨"吉林省", "", "校企合作的组织、实施、保障、监督等工作", false⟩
def check_0cf2fb8e93ea_3 := route domain_0cf2fb8e93ea_3
theorem rule_0cf2fb8e93ea_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0cf2fb8e93ea_3 p c fact other = .included ↔ territory domain_0cf2fb8e93ea_3 p c ∧
    fact domain_0cf2fb8e93ea_3.subject = .yes ∧ (domain_0cf2fb8e93ea_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_0cf2fb8e93ea_3 p c fact other
example : check_0cf2fb8e93ea_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_0cf2fb8e93ea_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0cf2fb8e93ea_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文
第二条　在本省行政区域内从事肉牛遗传资源保护与利用、品种培育、种牛及其遗传材料生产经营等活动及其监督管理，适用本条例。
本条例所称肉牛遗传资源，是指肉牛及其卵子、精液、胚胎、基因物质等遗传材料。
本条例所称种牛是指经过选育、具有种用价值、适于繁殖后代、有显著品种优势的肉牛。
地域和事项 · 「在本省行政区域内从事肉牛遗传资源保护与利用、品种培育、种牛及其遗传材料生产经营等活动及其监督管理，适用本条例。」
-/
def domain_e6a6128832ef_2 : Domain := ⟨"吉林省", "", "从事肉牛遗传资源保护与利用、品种培育、种牛及其遗传材料生产经营等活动及其监督管理", false⟩
def check_e6a6128832ef_2 := route domain_e6a6128832ef_2
theorem rule_e6a6128832ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6a6128832ef_2 p c fact other = .included ↔ territory domain_e6a6128832ef_2 p c ∧
    fact domain_e6a6128832ef_2.subject = .yes ∧ (domain_e6a6128832ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6a6128832ef_2 p c fact other
example : check_e6a6128832ef_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_e6a6128832ef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6a6128832ef_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文
第二条　本条例适用于本省行政区域内的艾滋病防治及其监督管理工作。
地域和事项 · 「本条例适用于本省行政区域内的艾滋病防治及其监督管理工作。」
-/
def domain_5bf8b144e547_2 : Domain := ⟨"吉林省", "", "的艾滋病防治及其监督管理工作", false⟩
def check_5bf8b144e547_2 := route domain_5bf8b144e547_2
theorem rule_5bf8b144e547_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5bf8b144e547_2 p c fact other = .included ↔ territory domain_5bf8b144e547_2 p c ∧
    fact domain_5bf8b144e547_2.subject = .yes ∧ (domain_5bf8b144e547_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5bf8b144e547_2 p c fact other
example : check_5bf8b144e547_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_5bf8b144e547_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5bf8b144e547_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第二条　本省行政区域内的节约用水及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内的节约用水及其管理活动，适用本条例。」
-/
def domain_79cf5b887d7a_2 : Domain := ⟨"吉林省", "", "的节约用水及其管理活动", false⟩
def check_79cf5b887d7a_2 := route domain_79cf5b887d7a_2
theorem rule_79cf5b887d7a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_79cf5b887d7a_2 p c fact other = .included ↔ territory domain_79cf5b887d7a_2 p c ∧
    fact domain_79cf5b887d7a_2.subject = .yes ∧ (domain_79cf5b887d7a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_79cf5b887d7a_2 p c fact other
example : check_79cf5b887d7a_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_79cf5b887d7a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_79cf5b887d7a_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文
第二条　在本省行政区域内从事能源节约、利用、监督管理及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事能源节约、利用、监督管理及其相关活动，适用本条例。」
-/
def domain_208942c30fe6_2 : Domain := ⟨"吉林省", "", "从事能源节约、利用、监督管理及其相关活动", false⟩
def check_208942c30fe6_2 := route domain_208942c30fe6_2
theorem rule_208942c30fe6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_208942c30fe6_2 p c fact other = .included ↔ territory domain_208942c30fe6_2 p c ∧
    fact domain_208942c30fe6_2.subject = .yes ∧ (domain_208942c30fe6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_208942c30fe6_2 p c fact other
example : check_208942c30fe6_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_208942c30fe6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_208942c30fe6_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第二条　在本省行政区域内从事药品研制、生产、经营、使用和监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事药品研制、生产、经营、使用和监督管理活动，适用本条例。」
-/
def domain_2ec210b2fe84_2 : Domain := ⟨"吉林省", "", "从事药品研制、生产、经营、使用和监督管理活动", false⟩
def check_2ec210b2fe84_2 := route domain_2ec210b2fe84_2
theorem rule_2ec210b2fe84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ec210b2fe84_2 p c fact other = .included ↔ territory domain_2ec210b2fe84_2 p c ∧
    fact domain_2ec210b2fe84_2.subject = .yes ∧ (domain_2ec210b2fe84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ec210b2fe84_2 p c fact other
example : check_2ec210b2fe84_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_2ec210b2fe84_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ec210b2fe84_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第二条　本条例适用于本省行政区域内的行政复议活动。
地域和事项 · 「本条例适用于本省行政区域内的行政复议活动。」
-/
def domain_f7e7571aa064_2 : Domain := ⟨"吉林省", "", "的行政复议活动", false⟩
def check_f7e7571aa064_2 := route domain_f7e7571aa064_2
theorem rule_f7e7571aa064_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7e7571aa064_2 p c fact other = .included ↔ territory domain_f7e7571aa064_2 p c ∧
    fact domain_f7e7571aa064_2.subject = .yes ∧ (domain_f7e7571aa064_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7e7571aa064_2 p c fact other
example : check_f7e7571aa064_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_f7e7571aa064_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7e7571aa064_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二条　在本省行政区域内进行贸易计量活动及监督工作，适用本条例。
地域和事项 · 「在本省行政区域内进行贸易计量活动及监督工作，适用本条例。」
-/
def domain_b7724ec948d2_2 : Domain := ⟨"吉林省", "", "进行贸易计量活动及监督工作", false⟩
def check_b7724ec948d2_2 := route domain_b7724ec948d2_2
theorem rule_b7724ec948d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7724ec948d2_2 p c fact other = .included ↔ territory domain_b7724ec948d2_2 p c ∧
    fact domain_b7724ec948d2_2.subject = .yes ∧ (domain_b7724ec948d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7724ec948d2_2 p c fact other
example : check_b7724ec948d2_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7724ec948d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7724ec948d2_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第九条　经营者使用计量器具不得实施下列行为：
（一）破坏计量器具准确度或者破坏防作弊装置；
（二）使用不合格计量器具；
（三）伪造或者破坏计量器具检定标记、封缄；
（四）使用超过检定周期的计量器具；
（五）擅自改装计量器具，改变计量性能。
分项禁止 · 「经营者使用计量器具不得实施下列行为：」
-/
def check_b7724ec948d2_9 := review .prohibition 5
theorem rule_b7724ec948d2_9 (xs : List Item) :
    check_b7724ec948d2_9 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b7724ec948d2_9 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b7724ec948d2_9 (List.replicate 5 .no) = .clear := by decide
example : check_b7724ec948d2_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_b7724ec948d2_9 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第三条　本条例适用于本省行政区域内辐射污染防治活动。
地域和事项 · 「本条例适用于本省行政区域内辐射污染防治活动。」
-/
def domain_480a04fad682_3 : Domain := ⟨"吉林省", "", "辐射污染防治活动", false⟩
def check_480a04fad682_3 := route domain_480a04fad682_3
theorem rule_480a04fad682_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_480a04fad682_3 p c fact other = .included ↔ territory domain_480a04fad682_3 p c ∧
    fact domain_480a04fad682_3.subject = .yes ∧ (domain_480a04fad682_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_480a04fad682_3 p c fact other
example : check_480a04fad682_3 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_480a04fad682_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_480a04fad682_3 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第二十条　有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈市、县（市）人民政府的主要负责人，并暂停审批新增重点水污染物建设项目的环境影响评价文件：
（一）超过重点水污染物总量控制指标的地区；
（二）未完成水环境质量改善目标的地区；
（三）法律、行政法规规定的其他情形。
符合前款第一项、第二项情形之一的，约谈情况应当向社会公开。
列举情形之一 · 「有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈市、县（市）人民政府的主要负责人，并暂停审批新增重点水污染物建设项目的环境影响评价文件：」
-/
def check_219ff7648ca9_20 := review .alternative 3
theorem rule_219ff7648ca9_20 (xs : List Item) :
    check_219ff7648ca9_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_219ff7648ca9_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_219ff7648ca9_20 (List.replicate 3 .no) = .clear := by decide
example : check_219ff7648ca9_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_219ff7648ca9_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第三十一条　企业事业单位和其他生产经营者的主要负责人对本单位的水环境保护工作负总责，并履行下列职责：
(一) 组织建立健全本单位水环境保护管理责任制度；
(二) 研究解决水环境保护有关问题；
(三) 落实水环境保护经费投入；
(四) 保障水污染防治设施正常运行，达标排放；
(五) 配合各级人民政府及其有关部门开展水环境保护工作方面的检查和调查；
(六) 负责本单位水环境保护责任管理的监督考核；
(七) 法律法规规定的其他职责。
分项义务 · 「企业事业单位和其他生产经营者的主要负责人对本单位的水环境保护工作负总责，并履行下列职责：」
-/
def check_219ff7648ca9_31 := review .obligation 7
theorem rule_219ff7648ca9_31 (xs : List Item) :
    check_219ff7648ca9_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_219ff7648ca9_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_219ff7648ca9_31 (List.replicate 7 .yes) = .clear := by decide
example : check_219ff7648ca9_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_219ff7648ca9_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第二条　本省行政区域内通信设施的规划、建设、保护及其监督管理等活动，适用本条例。
本条例所称通信设施，是指向公众提供通信服务的通信传输光（电）缆、基站、微波站、交换机、接入设备、无线室内覆盖系统等通信线路、通信设备，以及与之配套的通信管道（孔）、杆路、机房、铁塔、配电设备等设备设施。
地域和事项 · 「本省行政区域内通信设施的规划、建设、保护及其监督管理等活动，适用本条例。」
-/
def domain_f9868d94c22d_2 : Domain := ⟨"吉林省", "", "通信设施的规划、建设、保护及其监督管理等活动", false⟩
def check_f9868d94c22d_2 := route domain_f9868d94c22d_2
theorem rule_f9868d94c22d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9868d94c22d_2 p c fact other = .included ↔ territory domain_f9868d94c22d_2 p c ∧
    fact domain_f9868d94c22d_2.subject = .yes ∧ (domain_f9868d94c22d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9868d94c22d_2 p c fact other
example : check_f9868d94c22d_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9868d94c22d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9868d94c22d_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第二条　本省行政区域内邮政业的规划、建设、服务、安全及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内邮政业的规划、建设、服务、安全及其监督管理等活动，适用本条例。」
-/
def domain_efd5e265efff_2 : Domain := ⟨"吉林省", "", "邮政业的规划、建设、服务、安全及其监督管理等活动", false⟩
def check_efd5e265efff_2 := route domain_efd5e265efff_2
theorem rule_efd5e265efff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efd5e265efff_2 p c fact other = .included ↔ territory domain_efd5e265efff_2 p c ∧
    fact domain_efd5e265efff_2.subject = .yes ∧ (domain_efd5e265efff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efd5e265efff_2 p c fact other
example : check_efd5e265efff_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_efd5e265efff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efd5e265efff_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第二十六条　邮政企业及其从业人员不得实施下列行为：
（一）冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查、非法扣留邮件，撕揭邮票；
（二）冒领、非法扣留用户汇款；
（三）无正当理由拒绝、拖延、中断邮政业务；
（四）擅自变更邮政普遍服务收费标准或者增加收费项目，强迫、误导用户使用高资费邮政业务；
（五）转让、出租、出借邮政专用品或者邮政专用标志；
（六）利用带有邮政专用标志的车船从事邮件运递以外的经营性活动；
（七）强行搭售集邮票品及其他商品或者强迫订阅报纸杂志等；
（八）限定用户对信件、印刷品和包裹等邮件的资费支付方式；
（九）泄露用户使用邮政服务的信息；
（十）法律、法规禁止的其他行为。
分项禁止 · 「邮政企业及其从业人员不得实施下列行为：」
-/
def check_efd5e265efff_26 := review .prohibition 10
theorem rule_efd5e265efff_26 (xs : List Item) :
    check_efd5e265efff_26 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_efd5e265efff_26 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_efd5e265efff_26 (List.replicate 10 .no) = .clear := by decide
example : check_efd5e265efff_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_efd5e265efff_26 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第三十二条　经营快递业务的企业及其从业人员不得实施下列行为：
（一）相互串通操纵市场价格，损害其他快递企业或者用户的合法权益；
（二）冒用他人名称、商标标识或者企业标识，扰乱市场经营秩序；
（三）冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查、非法扣留快件；
（四）抛扔、踩踏快件；
（五）无正当理由以低于成本价格提供快递服务；
（六）违法虚构快递服务信息或者明知他人从事非法活动仍配合提供快递服务；
（七）将信件打包作为包裹寄递；
（八）出售、泄露或者非法提供快递服务过程中知悉的用户信息；
（九）法律、法规禁止的其他行为。
分项禁止 · 「经营快递业务的企业及其从业人员不得实施下列行为：」
-/
def check_efd5e265efff_32 := review .prohibition 9
theorem rule_efd5e265efff_32 (xs : List Item) :
    check_efd5e265efff_32 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_efd5e265efff_32 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_efd5e265efff_32 (List.replicate 9 .no) = .clear := by decide
example : check_efd5e265efff_32 (List.replicate 9 .unknown) = .pending := by decide
example : check_efd5e265efff_32 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第四十八条　任何单位和个人不得实施下列行为：
（一）擅自迁移或者损毁邮政信筒（箱）、邮政报刊亭等邮政设施；
（二）擅自开启、封闭邮政信筒（箱）或者向邮政信筒（箱）内投放易燃、易爆、腐蚀性物品或者其他杂物；
（三）在邮政出入通道设摊、堆物，妨害用邮或者影响运邮车辆通行；
（四）影响邮政设施正常使用的其他违法行为。
任何单位和个人对破坏邮政设施、危害邮政通信安全的行为有权予以制止、举报。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_efd5e265efff_48 := review .prohibition 4
theorem rule_efd5e265efff_48 (xs : List Item) :
    check_efd5e265efff_48 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_efd5e265efff_48 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_efd5e265efff_48 (List.replicate 4 .no) = .clear := by decide
example : check_efd5e265efff_48 (List.replicate 4 .unknown) = .pending := by decide
example : check_efd5e265efff_48 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文
第二条　本条例适用于本省行政区域内的铁路安全管理活动。法律、法规另有规定的，从其规定。
地域及另有规定 · 「本条例适用于本省行政区域内的铁路安全管理活动。法律、法规另有规定的，从其规定。」
-/
def domain_72b5d14dd88c_2 : Domain := ⟨"吉林省", "", "的铁路安全管理活动", true⟩
def check_72b5d14dd88c_2 := route domain_72b5d14dd88c_2
theorem rule_72b5d14dd88c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72b5d14dd88c_2 p c fact other = .included ↔ territory domain_72b5d14dd88c_2 p c ∧
    fact domain_72b5d14dd88c_2.subject = .yes ∧ (domain_72b5d14dd88c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72b5d14dd88c_2 p c fact other
example : check_72b5d14dd88c_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_72b5d14dd88c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72b5d14dd88c_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_72b5d14dd88c_2 "吉林省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_72b5d14dd88c_2 "吉林省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文
第十三条　在铁路线路安全保护区内不得实施下列行为：
（一）排污、倾倒垃圾以及其他危害铁路安全的物质；
（二）燃放烟花爆竹、烧荒；
（三）放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物；
（四）法律、法规禁止的其他危及铁路安全的行为。
分项禁止 · 「在铁路线路安全保护区内不得实施下列行为：」
-/
def check_72b5d14dd88c_13 := review .prohibition 4
theorem rule_72b5d14dd88c_13 (xs : List Item) :
    check_72b5d14dd88c_13 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_72b5d14dd88c_13 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_72b5d14dd88c_13 (List.replicate 4 .no) = .clear := by decide
example : check_72b5d14dd88c_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_72b5d14dd88c_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文
第三十条　禁止实施下列危害铁路安全的行为：
（一）非法攀爬、钻越车站防护设施；
（二）擅自进入列车司机室、机械室等工作区域；
（三）擅自进入设备管理和行车调度等工作场所；
（四）阻碍发车和妨碍铁路工作人员正常工作；
（五）在禁止吸烟的列车和铁路车站的禁烟区域内吸烟，或者使用能够产生烟雾的香烟替代品及其他物品；
（六）法律、法规规定的其他危害行为。
分项禁止 · 「禁止实施下列危害铁路安全的行为：」
-/
def check_72b5d14dd88c_30 := review .prohibition 6
theorem rule_72b5d14dd88c_30 (xs : List Item) :
    check_72b5d14dd88c_30 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_72b5d14dd88c_30 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_72b5d14dd88c_30 (List.replicate 6 .no) = .clear := by decide
example : check_72b5d14dd88c_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_72b5d14dd88c_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文
第二条　在本省行政区域内从事地震、火山活动监测预报、灾害预防、应急救援、灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事地震、火山活动监测预报、灾害预防、应急救援、灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。」
-/
def domain_2d817a16367d_2 : Domain := ⟨"吉林省", "", "从事地震、火山活动监测预报、灾害预防、应急救援、灾后过渡性安置和恢复重建等防震减灾活动", false⟩
def check_2d817a16367d_2 := route domain_2d817a16367d_2
theorem rule_2d817a16367d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d817a16367d_2 p c fact other = .included ↔ territory domain_2d817a16367d_2 p c ∧
    fact domain_2d817a16367d_2.subject = .yes ∧ (domain_2d817a16367d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d817a16367d_2 p c fact other
example : check_2d817a16367d_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_2d817a16367d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d817a16367d_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文
第二条　本省行政区域内非物质文化遗产的保存、认定、传承、传播、开发等保护活动以及相关管理工作，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保存、认定、传承、传播、开发等保护活动以及相关管理工作，适用本条例。」
-/
def domain_fbe185460fad_2 : Domain := ⟨"吉林省", "", "非物质文化遗产的保存、认定、传承、传播、开发等保护活动以及相关管理工作", false⟩
def check_fbe185460fad_2 := route domain_fbe185460fad_2
theorem rule_fbe185460fad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fbe185460fad_2 p c fact other = .included ↔ territory domain_fbe185460fad_2 p c ∧
    fact domain_fbe185460fad_2.subject = .yes ∧ (domain_fbe185460fad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fbe185460fad_2 p c fact other
example : check_fbe185460fad_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_fbe185460fad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fbe185460fad_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文
第五条　县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产的保护、保存工作，履行下列职责：
（一）宣传贯彻非物质文化遗产保护的法律、法规；
（二）制定并组织实施非物质文化遗产保护规划；
（三）组织非物质文化遗产的普查、认定、记录并建立档案；
（四）组织协调非物质文化遗产相关实物的征集和保管工作；
（五）组织认定、推荐非物质文化遗产的代表性项目和认定代表性传承人；
（六）监督检查非物质文化遗产的保护、管理和利用情况；
（七）开展非物质文化遗产保护的其他工作。
分项义务 · 「县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产的保护、保存工作，履行下列职责：」
-/
def check_fbe185460fad_5 := review .obligation 7
theorem rule_fbe185460fad_5 (xs : List Item) :
    check_fbe185460fad_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fbe185460fad_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fbe185460fad_5 (List.replicate 7 .yes) = .clear := by decide
example : check_fbe185460fad_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_fbe185460fad_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文
第十一条　对列入代表性项目名录的非物质文化遗产，由本级人民政府文化主管部门明确保护单位。
代表性项目保护单位履行下列职责：
（一）制定并实施项目保护与传承计划；
（二）全面收集与项目相关的实物、资料，并整理建档；
（三）确保项目不失去作为非物质文化遗产保护的传统工艺、技艺或者特点，开展传承、展示、展演、培训以及学术交流等活动；
（四）为项目传承以及相关活动提供必要的条件；
（五）按照规定使用保护资金；
（六）向文化主管部门报告保护、传承等工作情况。
分项义务 · 「代表性项目保护单位履行下列职责：」
-/
def check_fbe185460fad_11 := review .obligation 6
theorem rule_fbe185460fad_11 (xs : List Item) :
    check_fbe185460fad_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fbe185460fad_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fbe185460fad_11 (List.replicate 6 .yes) = .clear := by decide
example : check_fbe185460fad_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_fbe185460fad_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第二条　本省行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理活动，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_3ca79ad0afe8_2 : Domain := ⟨"吉林省", "", "食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理活动", true⟩
def check_3ca79ad0afe8_2 := route domain_3ca79ad0afe8_2
theorem rule_3ca79ad0afe8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ca79ad0afe8_2 p c fact other = .included ↔ territory domain_3ca79ad0afe8_2 p c ∧
    fact domain_3ca79ad0afe8_2.subject = .yes ∧ (domain_3ca79ad0afe8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ca79ad0afe8_2 p c fact other
example : check_3ca79ad0afe8_2 "吉林省" "" (fun _ => .yes) .no = .included := by decide
example : check_3ca79ad0afe8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ca79ad0afe8_2 "吉林省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_3ca79ad0afe8_2 "吉林省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_3ca79ad0afe8_2 "吉林省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第三十二条　食品摊贩从事食品生产经营，应当符合下列要求：
（一）具有与其经营的食品品种、数量相适应的工具、容器、工作台面以及防蝇、防雨、防尘等设备或者设施，和符合卫生要求的食品销售、加工、废弃物收集的设施；
（二）销售散装直接入口食品的，有防尘、防蝇、防虫的设施；
（三）餐具、饮具使用前应当洗净、消毒；
（四）生产经营过程中应当保持生熟隔离，防止原料与成品交叉污染；
（五）法律、法规规定的其他要求。
分项义务 · 「食品摊贩从事食品生产经营，应当符合下列要求：」
-/
def check_3ca79ad0afe8_32 := review .obligation 5
theorem rule_3ca79ad0afe8_32 (xs : List Item) :
    check_3ca79ad0afe8_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3ca79ad0afe8_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3ca79ad0afe8_32 (List.replicate 5 .yes) = .clear := by decide
example : check_3ca79ad0afe8_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_3ca79ad0afe8_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第十九条　保护区内禁止下列行为：
（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；
（二）非因科研需要从事采脂、掘根、剥树皮、采挖花草树木、采集植物籽实等活动；
（三）破坏妨碍野生动物栖息繁衍、擅自放生、收购和贩卖野生动物等活动；
（四）探矿、取土、修建坟墓、焚烧物品、倾倒垃圾、弃土等活动；
（五）在文物、树木、岩石上刻划、涂污；
（六）其他法律法规禁止的行为。
法律、行政法规有规定的，从其规定。
分项禁止 · 「保护区内禁止下列行为：」
-/
def check_9c86af92abd7_19 := review .prohibition 6
theorem rule_9c86af92abd7_19 (xs : List Item) :
    check_9c86af92abd7_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_9c86af92abd7_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_9c86af92abd7_19 (List.replicate 6 .no) = .clear := by decide
example : check_9c86af92abd7_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_9c86af92abd7_19 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
