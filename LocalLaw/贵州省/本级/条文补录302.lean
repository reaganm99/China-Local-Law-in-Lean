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

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第四十五条　旅游景区内禁止下列行为：
（一）破坏地形地貌、林草植被；
（二）破坏、毁损文物古迹、风景名胜等旅游资源；
（三）擅自修建、改建各种建筑物或者构筑物；
（四）擅自设立广告设施、张贴广告；
（五）违规排放各种污染物；
（六）车辆、船舶不按照设置的线路行驶以及随意停放；
（七）圈地占点，妨碍旅游者观光、摄影；
（八）擅自摆摊设点，尾随兜售；
（九）法律、法规禁止的其他行为。
有前款规定行为的，旅游景区管理者应当按照规定予以制止；属于其他部门管理事项的，应当及时报告。
分项禁止 · 「旅游景区内禁止下列行为：」
-/
def check_c368abf7ef45_45 := review .prohibition 9
theorem rule_c368abf7ef45_45 (xs : List Item) :
    check_c368abf7ef45_45 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_c368abf7ef45_45 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_c368abf7ef45_45 (List.replicate 9 .no) = .clear := by decide
example : check_c368abf7ef45_45 (List.replicate 9 .unknown) = .pending := by decide
example : check_c368abf7ef45_45 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文
第二条　本省行政区域内未成年人家庭教育（以下简称家庭教育）的实施、指导、服务和社会参与，适用本条例。
地域和事项 · 「本省行政区域内未成年人家庭教育（以下简称家庭教育）的实施、指导、服务和社会参与，适用本条例。」
-/
def domain_fa3cc8e38677_2 : Domain := ⟨"贵州省", "", "未成年人家庭教育（以下简称家庭教育）的实施、指导、服务和社会参与", false⟩
def check_fa3cc8e38677_2 := route domain_fa3cc8e38677_2
theorem rule_fa3cc8e38677_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa3cc8e38677_2 p c fact other = .included ↔ territory domain_fa3cc8e38677_2 p c ∧
    fact domain_fa3cc8e38677_2.subject = .yes ∧ (domain_fa3cc8e38677_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa3cc8e38677_2 p c fact other
example : check_fa3cc8e38677_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_fa3cc8e38677_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa3cc8e38677_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文
第二十二条　父母或者其他家庭成员有下列情形之一的，未成年人可以向学校、父母或者其他家庭成员所在乡镇人民政府、街道办事处（社区）、村（居）民委员会、妇女联合会以及民政、公安等部门反映、求助，有关单位和组织应当及时予以处理：
（一）不履行家庭教育责任的；
（二）因父母死亡、失踪、重病、重度残疾，或者父母双方服刑、强制戒毒等其他不能履行家庭教育责任的；
（三）家庭教育方式不当，危害未成年人身心健康的。
其他单位和个人发现前款规定情形的，可以向有关单位和组织反映。
列举情形之一 · 「父母或者其他家庭成员有下列情形之一的，未成年人可以向学校、父母或者其他家庭成员所在乡镇人民政府、街道办事处（社区）、村（居）民委员会、妇女联合会以及民政、公安等部门反映、求助，有关单位和组织应当及时予以处理：」
-/
def check_fa3cc8e38677_22 := review .alternative 3
theorem rule_fa3cc8e38677_22 (xs : List Item) :
    check_fa3cc8e38677_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_fa3cc8e38677_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_fa3cc8e38677_22 (List.replicate 3 .no) = .clear := by decide
example : check_fa3cc8e38677_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa3cc8e38677_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第十一条　村民选举委员会履行下列职责：
（一）宣传有关法律、法规和政策，解答有关选举咨询；
（二）制定选举工作方案；
（三）研究确定和培训工作人员；
（四）公布投票方式和日程安排；
（五）组织选民登记，审查村民选举资格，公布选民名单，发放参选证；
（六）组织候选人提名工作，明确候选人提名方式，审查候选人资格，公布候选人名单，组织候选人与村民见面；
（七）办理委托投票手续，公布委托人和受托人名单，发放委托投票证；
（八）制作或者领取选票，制作票箱，布置选举场地；
（九）主持选举大会，组织投票，确认选举是否有效，宣布并上报投票结果，公布当选名单；
（十）建立选举工作档案；
（十一）受理申诉，处理选举纠纷；
（十二）主持新老村民委员会工作移交；
（十三）办理选举工作中的其他事项。
选举工作方案内容主要包括时间安排、工作程序、人选资格条件、选举办法、纪律要求等。选举工作方案在乡、民族乡、镇换届选举领导和工作机制指导下，经村民会议或者村民代表会议通过后，由村民选举委员会公布。
村民选举委员会行使职权从组成之日起，至新一届村民委员会产生并完成工作移交时终止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_62ffca8ef43f_11 := review .obligation 13
theorem rule_62ffca8ef43f_11 (xs : List Item) :
    check_62ffca8ef43f_11 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_62ffca8ef43f_11 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_62ffca8ef43f_11 (List.replicate 13 .yes) = .clear := by decide
example : check_62ffca8ef43f_11 (List.replicate 13 .unknown) = .pending := by decide
example : check_62ffca8ef43f_11 (List.replicate 12 .no) = .wrongCount := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第二十四条　除法律、法规另有规定外，禁止任何单位和个人无林木种苗的生产经营许可证或者违反林木种苗的生产经营许可证的规定生产、经营种苗。禁止伪造、变造、买卖、租借林木种苗的生产经营许可证。
有下列情形之一的，不需要办理林木种苗的生产经营许可证：
（一）只从事非主要林木种苗生产的；
（二）农民个人自繁自用的常规林木种苗有剩余，在当地集贸市场上出售、串换的；
（三）林木种苗生产经营者在林木种苗的生产经营许可证载明的有效区域设立分支机构的；
（四）林木种苗经营者在林木种苗的生产经营许可证载明的有效区域专门经营不再分装的包装林木种苗的；
（五）受具有林木种苗的生产经营许可证的生产经营者在其许可证载明的有效区域内，以书面委托生产、代销其林木种苗的。
前款第三项、第四项、第五项规定的情形应当向当地县级人民政府林业主管部门备案。
列举情形之一 · 「有下列情形之一的，不需要办理林木种苗的生产经营许可证：」
-/
def check_bf9b91065aed_24 := review .alternative 5
theorem rule_bf9b91065aed_24 (xs : List Item) :
    check_bf9b91065aed_24 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bf9b91065aed_24 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bf9b91065aed_24 (List.replicate 5 .no) = .clear := by decide
example : check_bf9b91065aed_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_bf9b91065aed_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_97a7792f7b11_2 : Domain := ⟨"贵州省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_97a7792f7b11_2 := route domain_97a7792f7b11_2
theorem rule_97a7792f7b11_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97a7792f7b11_2 p c fact other = .included ↔ territory domain_97a7792f7b11_2 p c ∧
    fact domain_97a7792f7b11_2.subject = .yes ∧ (domain_97a7792f7b11_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97a7792f7b11_2 p c fact other
example : check_97a7792f7b11_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_97a7792f7b11_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97a7792f7b11_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文
第十条　县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定本行政区域档案事业发展规划和档案工作制度规范，并组织实施；
（三）监督、指导本行政区域档案工作，对有关法律、法规、规章和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）组织、指导本行政区域档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训；
（五）法律、行政法规规定的其他职责。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：」
-/
def check_97a7792f7b11_10 := review .obligation 5
theorem rule_97a7792f7b11_10 (xs : List Item) :
    check_97a7792f7b11_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_97a7792f7b11_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_97a7792f7b11_10 (List.replicate 5 .yes) = .clear := by decide
example : check_97a7792f7b11_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_97a7792f7b11_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文
第十二条　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全本单位档案工作制度规范；
（二）指导本单位相关材料的形成、积累、整理和归档，统一管理本单位的档案，并按照规定向有关档案馆移交档案；
（三）监督、指导所属单位的档案工作。
开发区、综合保税区、风景名胜区等功能区，应当按照国家有关规定依法履行档案工作职责。
省有关国家机关经省档案主管部门同意，可以制定本系统专业档案的具体管理制度和办法。
分项义务 · 「机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，依法履行下列职责：」
-/
def check_97a7792f7b11_12 := review .obligation 3
theorem rule_97a7792f7b11_12 (xs : List Item) :
    check_97a7792f7b11_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_97a7792f7b11_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_97a7792f7b11_12 (List.replicate 3 .yes) = .clear := by decide
example : check_97a7792f7b11_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_97a7792f7b11_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文
第十三条　县级以上国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能。
按照国家有关规定设置的其他各类档案馆，参照前款规定依法履行相应职责。
分项义务 · 「县级以上国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_97a7792f7b11_13 := review .obligation 4
theorem rule_97a7792f7b11_13 (xs : List Item) :
    check_97a7792f7b11_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_97a7792f7b11_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_97a7792f7b11_13 (List.replicate 4 .yes) = .clear := by decide
example : check_97a7792f7b11_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_97a7792f7b11_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第十一条　设立省级森林公园，应当具备下列条件：
（一）符合全省森林公园发展规划；
（二）面积在100公顷以上，森林覆盖率在65％以上，森林风景资源质量等级应当达到国家森林风景资源质量等级评定二级以上；
（三）森林、林木、林地及其他土地权属清楚，林地界线明确；
（四）有相应的管理组织和技术、管理人员；
（五）法律、法规规定的其他条件。
设立国家级森林公园，按照国家规定的条件和程序执行。
分项义务 · 「设立省级森林公园，应当具备下列条件：」
-/
def check_3449659e2555_11 := review .obligation 5
theorem rule_3449659e2555_11 (xs : List Item) :
    check_3449659e2555_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3449659e2555_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3449659e2555_11 (List.replicate 5 .yes) = .clear := by decide
example : check_3449659e2555_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_3449659e2555_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文
第十五条　森林、林木、林地的流转，当事人应当签订书面合同。涉及多个出让方的，受让方应当分别与每个出让方签订流转合同。
流转合同示范文本由省人民政府林业主管部门制定。流转合同应当包括下列内容：
（一）当事人姓名（名称）、住所；
（二）流转的森林、林木、林地的座落、四至、面积及示意图、林种、主要树种、蓄积量等；
（三）流转价款和支付方式、支付时间；
（四）流转期限及起止日期；
（五）当事人的权利和义务；
（六）合同期满时森林、林木、林地的处置方式；
（七）合同有效期内，林地被征收、征用，所得补偿费用的分配比例及处理方式；
（八）违约责任；
（九）解决争议的方式；
（十）当事人约定的其他内容。
分项义务 · 「流转合同应当包括下列内容：」
-/
def check_99079c04de67_15 := review .obligation 10
theorem rule_99079c04de67_15 (xs : List Item) :
    check_99079c04de67_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_99079c04de67_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_99079c04de67_15 (List.replicate 10 .yes) = .clear := by decide
example : check_99079c04de67_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_99079c04de67_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文
第二条　本省行政区域内森林火灾的预防、扑救、灾后处置，适用本条例。
地域和事项 · 「本省行政区域内森林火灾的预防、扑救、灾后处置，适用本条例。」
-/
def domain_ac5a545a3520_2 : Domain := ⟨"贵州省", "", "森林火灾的预防、扑救、灾后处置", false⟩
def check_ac5a545a3520_2 := route domain_ac5a545a3520_2
theorem rule_ac5a545a3520_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac5a545a3520_2 p c fact other = .included ↔ territory domain_ac5a545a3520_2 p c ∧
    fact domain_ac5a545a3520_2.subject = .yes ∧ (domain_ac5a545a3520_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac5a545a3520_2 p c fact other
example : check_ac5a545a3520_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac5a545a3520_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac5a545a3520_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文
第二条　本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民。
地域和事项 · 「本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民。」
-/
def domain_c1eca703cd1d_2 : Domain := ⟨"贵州省", "", "的国家机关、社会团体、企业事业单位及其他组织和公民", false⟩
def check_c1eca703cd1d_2 := route domain_c1eca703cd1d_2
theorem rule_c1eca703cd1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1eca703cd1d_2 p c fact other = .included ↔ territory domain_c1eca703cd1d_2 p c ∧
    fact domain_c1eca703cd1d_2.subject = .yes ∧ (domain_c1eca703cd1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1eca703cd1d_2 p c fact other
example : check_c1eca703cd1d_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_c1eca703cd1d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1eca703cd1d_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文
第二条　本省行政区域内促进民营经济发展工作，适用本条例。
地域和事项 · 「本省行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_8717252db81a_2 : Domain := ⟨"贵州省", "", "促进民营经济发展工作", false⟩
def check_8717252db81a_2 := route domain_8717252db81a_2
theorem rule_8717252db81a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8717252db81a_2 p c fact other = .included ↔ territory domain_8717252db81a_2 p c ∧
    fact domain_8717252db81a_2.subject = .yes ∧ (domain_8717252db81a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8717252db81a_2 p c fact other
example : check_8717252db81a_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_8717252db81a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8717252db81a_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文
第五十二条　民营经济组织的名称权、名誉权、荣誉权和民营经济组织经营者的名誉权、荣誉权、隐私权、个人信息等人格权益受法律保护。
任何单位和个人不得实施下列行为：
（一）利用互联网等传播渠道对民营经济组织及其经营者进行侮辱、诽谤等；
（二）编造、传播有关民营经济组织及其经营者的虚假信息或者误导性信息；
（三）以删帖、消除影响等名义向民营经济组织及其经营者索要财物或者牟取其他不当利益；
（四）其他损害民营经济组织及其经营者人格权益的行为。
民营经济组织及其经营者的人格权益受到恶意侵害致使民营经济组织生产经营、投资融资等活动遭受实际损失的，侵权人依法承担赔偿责任。
网络服务提供者应当依照有关法律法规规定，加强网络信息内容管理，建立健全投诉、举报机制，及时处置恶意侵害当事人合法权益的违法信息，并向有关主管部门报告。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_8717252db81a_52 := review .prohibition 4
theorem rule_8717252db81a_52 (xs : List Item) :
    check_8717252db81a_52 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8717252db81a_52 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8717252db81a_52 (List.replicate 4 .no) = .clear := by decide
example : check_8717252db81a_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_8717252db81a_52 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文
第十二条　因特殊原因确需迁移国家基准气候站、基本气象站和一般气象站或者其设施的，应当符合下列条件：
（一）符合土地利用总体规划、城乡规划；
（二）国家基准气候站、基本气象站的迁移应当符合国家重点工程用地的有关规定；
（三）新选的气象台站址应当符合本条例第九条的规定；
（四）迁移或者重建气象台站所需费用由建设单位承担，所需土地依法办理用地手续。
迁移国家一般气象站或者其设施的，建设单位应当向省气象主管机构提出申请，省气象主管机构应当在收到申请之日起20日内作出是否批准的决定。决定批准的，向申请人出具批准文件；决定不予批准的，应当书面通知申请人，并说明理由。
迁移国家基准气候站、基本气象站或者其设施的，建设单位应当向省气象主管机构提出申请，省气象主管机构应当在收到申请之日起20日内将初审意见和全部申请材料报送国务院气象主管机构审批。
迁移气象台站应当按照国家有关规定进行对比观测。
分项义务 · 「因特殊原因确需迁移国家基准气候站、基本气象站和一般气象站或者其设施的，应当符合下列条件：」
-/
def check_f284913e1242_12 := review .obligation 4
theorem rule_f284913e1242_12 (xs : List Item) :
    check_f284913e1242_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f284913e1242_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f284913e1242_12 (List.replicate 4 .yes) = .clear := by decide
example : check_f284913e1242_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_f284913e1242_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文
第二条　本省行政区域内的气象灾害防御活动，适用本条例。
地域和事项 · 「本省行政区域内的气象灾害防御活动，适用本条例。」
-/
def domain_4b4f544c5e69_2 : Domain := ⟨"贵州省", "", "的气象灾害防御活动", false⟩
def check_4b4f544c5e69_2 := route domain_4b4f544c5e69_2
theorem rule_4b4f544c5e69_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b4f544c5e69_2 p c fact other = .included ↔ territory domain_4b4f544c5e69_2 p c ∧
    fact domain_4b4f544c5e69_2.subject = .yes ∧ (domain_4b4f544c5e69_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b4f544c5e69_2 p c fact other
example : check_4b4f544c5e69_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b4f544c5e69_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b4f544c5e69_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第二条　本条例适用于本省行政区域内水利工程的管理、保护和利用。
本条例所称水利工程，是指水库、水电站、水闸、堤防、拦河坝、山塘、水池、水窖、泵站、机井、渠道等蓄水、引水、提水、供排水工程及其附属设施、设备。
城镇供排水、航运、污水处理、尾矿坝工程的管理，按照有关法律、法规规定执行。
地域和事项 · 「本条例适用于本省行政区域内水利工程的管理、保护和利用。」
-/
def domain_7a1225cc6167_2 : Domain := ⟨"贵州省", "", "水利工程的管理、保护和利用", false⟩
def check_7a1225cc6167_2 := route domain_7a1225cc6167_2
theorem rule_7a1225cc6167_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a1225cc6167_2 p c fact other = .included ↔ territory domain_7a1225cc6167_2 p c ∧
    fact domain_7a1225cc6167_2.subject = .yes ∧ (domain_7a1225cc6167_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a1225cc6167_2 p c fact other
example : check_7a1225cc6167_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_7a1225cc6167_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a1225cc6167_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第二条　本条例适用于本省行政区域内的江河、湖泊、水库、渠道、塘堰、水井等地表水体和地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内的江河、湖泊、水库、渠道、塘堰、水井等地表水体和地下水体的污染防治。」
-/
def domain_065fd24002b8_2 : Domain := ⟨"贵州省", "", "的江河、湖泊、水库、渠道、塘堰、水井等地表水体和地下水体的污染防治", false⟩
def check_065fd24002b8_2 := route domain_065fd24002b8_2
theorem rule_065fd24002b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_065fd24002b8_2 p c fact other = .included ↔ territory domain_065fd24002b8_2 p c ∧
    fact domain_065fd24002b8_2.subject = .yes ∧ (domain_065fd24002b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_065fd24002b8_2 p c fact other
example : check_065fd24002b8_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_065fd24002b8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_065fd24002b8_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文
第二条　本省行政区域内保护、节约、开发、利用和管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「本省行政区域内保护、节约、开发、利用和管理水资源，适用本条例。」
-/
def domain_1f2bc661ef49_2 : Domain := ⟨"贵州省", "", "保护、节约、开发、利用和管理水资源", false⟩
def check_1f2bc661ef49_2 := route domain_1f2bc661ef49_2
theorem rule_1f2bc661ef49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f2bc661ef49_2 p c fact other = .included ↔ territory domain_1f2bc661ef49_2 p c ∧
    fact domain_1f2bc661ef49_2.subject = .yes ∧ (domain_1f2bc661ef49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f2bc661ef49_2 p c fact other
example : check_1f2bc661ef49_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f2bc661ef49_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f2bc661ef49_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文
第二十六条　有下列情形之一的，禁止新建、扩建、改建地下水取水工程或者设施：
（一）地表水能够满足用水需要的；
（二）公共供水管网覆盖范围内能够满足用水需要的；
（三）地下水开采达到或者超过年度取水计划可采总量控制的；
（四）因地下水开采引起地面沉降的；
（五）地下水水位低于规定控制水位的。
作为应急开采的地下水，只能作为应急时使用。
列举情形之一 · 「有下列情形之一的，禁止新建、扩建、改建地下水取水工程或者设施：」
-/
def check_1f2bc661ef49_26 := review .alternative 5
theorem rule_1f2bc661ef49_26 (xs : List Item) :
    check_1f2bc661ef49_26 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1f2bc661ef49_26 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1f2bc661ef49_26 (List.replicate 5 .no) = .clear := by decide
example : check_1f2bc661ef49_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_1f2bc661ef49_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第二条　本省行政区域内水路交通规划与建设、运输与运输服务、航道管理与保护、港口经营与管理、水上交通安全等活动，适用本条例。
地域和事项 · 「本省行政区域内水路交通规划与建设、运输与运输服务、航道管理与保护、港口经营与管理、水上交通安全等活动，适用本条例。」
-/
def domain_0b4121f8d584_2 : Domain := ⟨"贵州省", "", "水路交通规划与建设、运输与运输服务、航道管理与保护、港口经营与管理、水上交通安全等活动", false⟩
def check_0b4121f8d584_2 := route domain_0b4121f8d584_2
theorem rule_0b4121f8d584_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b4121f8d584_2 p c fact other = .included ↔ territory domain_0b4121f8d584_2 p c ∧
    fact domain_0b4121f8d584_2.subject = .yes ∧ (domain_0b4121f8d584_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b4121f8d584_2 p c fact other
example : check_0b4121f8d584_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_0b4121f8d584_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b4121f8d584_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第三十八条　乡镇人民政府、街道办事处对本辖区内的水上交通安全管理履行下列职责：
（一）建立、健全行政村和船主的船舶安全责任制；
（二）落实渡口船舶、船员、旅客定额的安全管理责任制；
（三）落实船舶水上交通安全管理的专门人员；
（四）督促船舶所有人、经营人和船员遵守有关水上交通安全的规定；
（五）按照国家和省的规定履行乡镇自用船舶的安全管理职责。
分项义务 · 「乡镇人民政府、街道办事处对本辖区内的水上交通安全管理履行下列职责：」
-/
def check_0b4121f8d584_38 := review .obligation 5
theorem rule_0b4121f8d584_38 (xs : List Item) :
    check_0b4121f8d584_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0b4121f8d584_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0b4121f8d584_38 (List.replicate 5 .yes) = .clear := by decide
example : check_0b4121f8d584_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_0b4121f8d584_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第二条　本条例适用于本省行政区域内河道（包括河流、湖泊、岩溶暗河、水库库区、人工水道）的保护、管理等相关活动。
地域和事项 · 「本条例适用于本省行政区域内河道（包括河流、湖泊、岩溶暗河、水库库区、人工水道）的保护、管理等相关活动。」
-/
def domain_e26f067e61cc_2 : Domain := ⟨"贵州省", "", "河道（包括河流、湖泊、岩溶暗河、水库库区、人工水道）的保护、管理等相关活动", false⟩
def check_e26f067e61cc_2 := route domain_e26f067e61cc_2
theorem rule_e26f067e61cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e26f067e61cc_2 p c fact other = .included ↔ territory domain_e26f067e61cc_2 p c ∧
    fact domain_e26f067e61cc_2.subject = .yes ∧ (domain_e26f067e61cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e26f067e61cc_2 p c fact other
example : check_e26f067e61cc_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_e26f067e61cc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e26f067e61cc_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第二十八条　在河道管理范围内，禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物；
（二）修建围堤、阻水渠道、阻水道路；
（三）种植高秆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；
（四）设置拦河渔具；
（五）弃置矿渣、石渣、煤灰、泥土等，倾倒垃圾、渣土；
（六）在山区河道有山体滑坡、崩岸、泥石流等自然灾害或者灾害隐患的河段进行开山采石、采矿、开荒等活动；
（七）堆放、倾倒、掩埋、排放污染水体的物体以及在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
（八）利用船舶、船坞等水上设施占用河道水域从事餐饮、娱乐等经营活动；
（九）向岩溶暗河出入口、消水洞、洼地倾倒垃圾、渣土、矿渣、固体废物和排放污水等；
（十）法律、法规规定的其他行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_e26f067e61cc_28 := review .prohibition 10
theorem rule_e26f067e61cc_28 (xs : List Item) :
    check_e26f067e61cc_28 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_e26f067e61cc_28 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_e26f067e61cc_28 (List.replicate 10 .no) = .clear := by decide
example : check_e26f067e61cc_28 (List.replicate 10 .unknown) = .pending := by decide
example : check_e26f067e61cc_28 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文
第二条　本省行政区域内的法治宣传教育，适用本条例。
地域和事项 · 「本省行政区域内的法治宣传教育，适用本条例。」
-/
def domain_5b26eb0e5cc7_2 : Domain := ⟨"贵州省", "", "的法治宣传教育", false⟩
def check_5b26eb0e5cc7_2 := route domain_5b26eb0e5cc7_2
theorem rule_5b26eb0e5cc7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b26eb0e5cc7_2 p c fact other = .included ↔ territory domain_5b26eb0e5cc7_2 p c ∧
    fact domain_5b26eb0e5cc7_2.subject = .yes ∧ (domain_5b26eb0e5cc7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b26eb0e5cc7_2 p c fact other
example : check_5b26eb0e5cc7_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_5b26eb0e5cc7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b26eb0e5cc7_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第十八条　经营者应当按照国家有关规定使用检定合格的计量器具，以法定计量单位作为结算标准，在显著位置清晰、醒目标注商品计量单位，并保证计量结果准确，不得拒绝消费者复核计量结果。
商品交易市场应当在市场主要出入口等显著位置设置经检定合格的公用计量器具并定期检定。
经营者提供商品以量值作为结算依据的，不得有下列行为：
（一）使用国家明令淘汰或者具有作弊功能的计量器具；
（二）破坏计量器具准确度、铅（签）封或者伪造数据；
（三）使用铅（签）封已损坏的计量器具；
（四）将商品包装物重量计入商品净含量；
（五）违反法律、法规规定的其他行为。
定量包装商品的生产者、经营者应当在其商品包装的显著位置准确、清晰、明白标注定量包装商品的净含量。
分项禁止 · 「经营者提供商品以量值作为结算依据的，不得有下列行为：」
-/
def check_e89378e5bdcf_18 := review .prohibition 5
theorem rule_e89378e5bdcf_18 (xs : List Item) :
    check_e89378e5bdcf_18 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e89378e5bdcf_18 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e89378e5bdcf_18 (List.replicate 5 .no) = .clear := by decide
example : check_e89378e5bdcf_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_e89378e5bdcf_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第三十二条　非学历教育培训服务经营者，应当具备法律、法规规定的办学资格和办学条件；应当在招生广告、招生简章中如实载明有关课程设置、师资状况、培训地点、教学设施、培训费收取的项目及标准等信息；不得擅自改变授课教师、授课地点、开班时间、课程设置及课时安排，确需改变的，应当征得受教育者及监护人的同意。
经营者有下列行为之一的，应当在受教育者及监护人提出退学要求之日起十日内，退还已收取的全部费用：
（一）不具备合法资格招收受教育者；
（二）在招生简章、招生广告中作虚假宣传；
（三）以虚构的保证就业等承诺诱使受教育者接受教育；
（四）安排不具备相应资格资质的人员从事教学活动；
（五）不能提供能保障人身安全和符合教学要求的教学场所、教学设备和设施；
（六）以不正当手段迫使受教育者终止学业；
（七）违反法律、法规和国家规定的其他情形。
经营者擅自提高收费标准或者增加收费项目的，应当在受教育者及监护人提出退学要求之日起十日内，退还已收取的全部费用，受教育者及监护人未要求退学的，应当退还多收取的费用。
经营者未经审批开展校外培训、职业培训的，由教育行政部门、人力资源社会保障部门会同市场监管、公安等部门依法进行处理。
列举情形之一 · 「经营者有下列行为之一的，应当在受教育者及监护人提出退学要求之日起十日内，退还已收取的全部费用：」
-/
def check_e89378e5bdcf_32 := review .alternative 7
theorem rule_e89378e5bdcf_32 (xs : List Item) :
    check_e89378e5bdcf_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_e89378e5bdcf_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_e89378e5bdcf_32 (List.replicate 7 .no) = .clear := by decide
example : check_e89378e5bdcf_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_e89378e5bdcf_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第四十九条　消费者协会履行下列职责：
（一）向消费者提供消费信息和法律咨询等服务，提高消费者维护自身合法权益的能力，引导文明、健康、节约资源和保护环境的消费方式；
（二）参与制定有关消费者权益的法规、政府规章、行政规范性文件和地方标准，加强消费普法宣传；
（三）对商品和服务的质量、价格、售后服务以及消费者的意见进行调查，发布消费提示警示，开展比较试验、消费评议、消费引导等并公布结果，指导消费者合理选择商品和服务，参与有关行政部门对商品和服务的监督、检查；
（四）就有关消费者合法权益的问题，向各级人民政府、有关部门、经营者、行业组织反映、查询，提出建议；
（五）受理消费者的投诉，并对投诉事项进行调查、调解；
（六）投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当告知鉴定意见；
（七）就损害消费者合法权益的行为，支持受损害的消费者提起诉讼、申请仲裁；
（八）对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评；
（九）法律、法规规定的其他事项。
分项义务 · 「消费者协会履行下列职责：」
-/
def check_e89378e5bdcf_49 := review .obligation 9
theorem rule_e89378e5bdcf_49 (xs : List Item) :
    check_e89378e5bdcf_49 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e89378e5bdcf_49 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e89378e5bdcf_49 (List.replicate 9 .yes) = .clear := by decide
example : check_e89378e5bdcf_49 (List.replicate 9 .unknown) = .pending := by decide
example : check_e89378e5bdcf_49 (List.replicate 8 .no) = .wrongCount := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第二条　在本省行政区域内从事养殖、捕捞水生动物、水生植物等渔业生产活动，适用本条例。
地域和事项 · 「在本省行政区域内从事养殖、捕捞水生动物、水生植物等渔业生产活动，适用本条例。」
-/
def domain_b1f26de35566_2 : Domain := ⟨"贵州省", "", "从事养殖、捕捞水生动物、水生植物等渔业生产活动", false⟩
def check_b1f26de35566_2 := route domain_b1f26de35566_2
theorem rule_b1f26de35566_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1f26de35566_2 p c fact other = .included ↔ territory domain_b1f26de35566_2 p c ∧
    fact domain_b1f26de35566_2.subject = .yes ∧ (domain_b1f26de35566_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1f26de35566_2 p c fact other
example : check_b1f26de35566_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_b1f26de35566_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1f26de35566_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第二条　本省行政区域内的物业管理活动及其监督管理，适用本条例。
本条例所称物业管理，是指业主通过委托物业服务人管理或者自行管理的方式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本省行政区域内的物业管理活动及其监督管理，适用本条例。」
-/
def domain_6294190bf7d2_2 : Domain := ⟨"贵州省", "", "的物业管理活动及其监督管理", false⟩
def check_6294190bf7d2_2 := route domain_6294190bf7d2_2
theorem rule_6294190bf7d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6294190bf7d2_2 p c fact other = .included ↔ territory domain_6294190bf7d2_2 p c ∧
    fact domain_6294190bf7d2_2.subject = .yes ∧ (domain_6294190bf7d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6294190bf7d2_2 p c fact other
example : check_6294190bf7d2_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_6294190bf7d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6294190bf7d2_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第五条　县级以上人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）贯彻、执行物业管理法律、法规和相关规定；
（二）制定物业管理相关政策并组织实施；
（三）对物业服务行为进行监督管理；
（四）指导维修资金的交存、管理和使用；
（五）组织物业管理相关人员业务培训；
（六）指导街道办事处或者乡镇人民政府物业管理相关工作；
（七）法律、法规规定的其他物业管理相关职责。
发展改革、公安、民政、司法行政、财政、自然资源、生态环境、卫生健康、应急管理、市场监管、消防救援、国防动员、城市管理等有关部门和单位，按照各自职责负责物业管理活动的监督管理工作。
分项义务 · 「县级以上人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_6294190bf7d2_5 := review .obligation 7
theorem rule_6294190bf7d2_5 (xs : List Item) :
    check_6294190bf7d2_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6294190bf7d2_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6294190bf7d2_5 (List.replicate 7 .yes) = .clear := by decide
example : check_6294190bf7d2_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_6294190bf7d2_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第六条　街道办事处或者乡镇人民政府履行下列职责：
（一）推动、指导和协助业主大会的设立、业主委员会的选举和换届；
（二）指导和监督业主大会、业主委员会、物业服务人依法履行职责；
（三）按照规定负责组建物业管理委员会并监督其运行；
（四）监督前期物业服务承接查验和物业服务人变更交接；
（五）协调处理业主反映的问题；
（六）组织协调辖区内公安派出所、司法所、居（村）民委员会和调解组织等，开展物业管理矛盾纠纷预防、排查和化解；
（七）法律、法规规定的其他物业管理相关职责。
居（村）民委员会协助街道办事处或者乡镇人民政府开展物业管理相关工作，组织人民调解员、网格长、网格员、联户长、法律顾问等就地预防、排查和化解物业管理矛盾纠纷，并引导发挥居民公约、村规民约在基层矛盾纠纷多元化解中的作用。
分项义务 · 「街道办事处或者乡镇人民政府履行下列职责：」
-/
def check_6294190bf7d2_6 := review .obligation 7
theorem rule_6294190bf7d2_6 (xs : List Item) :
    check_6294190bf7d2_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6294190bf7d2_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6294190bf7d2_6 (List.replicate 7 .yes) = .clear := by decide
example : check_6294190bf7d2_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_6294190bf7d2_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第二十六条　业主大会可以设立经费审查委员会。经费审查委员会履行下列职责：
（一）定期检查财务和会计资料；
（二）审查共有部分经营收支情况；
（三）审查维修资金的筹集和使用情况；
（四）审查业主大会和业主委员会工作经费、业主委员会成员工作补贴的开支情况。
对经费审查委员会通过审查发现的问题，业主委员会应当根据业主大会议事规则进行整改，并将整改结果在物业管理区域内显著位置以及通过网络向业主公示。
业主大会设立经费审查委员会的，其任期与业主委员会相同，成员不得相互兼任。
分项义务 · 「经费审查委员会履行下列职责：」
-/
def check_6294190bf7d2_26 := review .obligation 4
theorem rule_6294190bf7d2_26 (xs : List Item) :
    check_6294190bf7d2_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6294190bf7d2_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6294190bf7d2_26 (List.replicate 4 .yes) = .clear := by decide
example : check_6294190bf7d2_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_6294190bf7d2_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第三十八条　业主委员会成员有下列情形之一的，人数占比百分之二十以上业主联名或者业主委员会可以提请业主大会按照议事规则终止其成员资格：
（一）侵占、挪用业主共有部分、共有收益或者维修资金；
（二）索取、收受建设单位、物业服务人的不正当利益；
（三）利用职务之便接受减免物业费、停车费等相关物业服务费用；
（四）虚构、隐匿、篡改、毁坏物业管理活动中形成的文件资料；
（五）擅自使用业主大会、业主委员会印章；
（六）伪造或者指使他人伪造其他业主签名；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）法律、法规规定或者业主大会议事规则约定的其他情形。
业主委员会成员任职期间提出辞职请求的，按照业主大会议事规则的约定终止其成员资格。
业主委员会成员、候补成员丧失业主身份或者单位业主撤销授权的，其成员或者候补成员资格自行终止。
列举情形之一 · 「业主委员会成员有下列情形之一的，人数占比百分之二十以上业主联名或者业主委员会可以提请业主大会按照议事规则终止其成员资格：」
-/
def check_6294190bf7d2_38 := review .alternative 8
theorem rule_6294190bf7d2_38 (xs : List Item) :
    check_6294190bf7d2_38 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_6294190bf7d2_38 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_6294190bf7d2_38 (List.replicate 8 .no) = .clear := by decide
example : check_6294190bf7d2_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_6294190bf7d2_38 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第六十九条　业主、物业使用人对专有部分进行装饰装修，不得实施下列行为：
（一）损坏或者擅自改动建筑物的承重结构、主体结构；
（二）扩大承重墙上原有的门窗尺寸；
（三）将卫生间、厨房等生活污水接入雨水处理管道；
（四）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户卧室、起居室（厅）、书房和厨房等上方；
（五）损坏房屋原有节能设施，降低节能效果；
（六）未经供水、供气、供暖管理单位的批准，擅自拆改供水、供气、供暖管道或者设施；
（七）法律、法规和管理规约禁止的其他行为。
分项禁止 · 「业主、物业使用人对专有部分进行装饰装修，不得实施下列行为：」
-/
def check_6294190bf7d2_69 := review .prohibition 7
theorem rule_6294190bf7d2_69 (xs : List Item) :
    check_6294190bf7d2_69 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_6294190bf7d2_69 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_6294190bf7d2_69 (List.replicate 7 .no) = .clear := by decide
example : check_6294190bf7d2_69 (List.replicate 7 .unknown) = .pending := by decide
example : check_6294190bf7d2_69 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第七十一条　物业管理区域内禁止下列行为：
（一）违法搭建建筑物、构筑物；
（二）擅自占用、挖掘道路、场地，毁坏绿化植物和绿化设施；
（三）在高层民用建筑公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道，埋压、圈占、遮挡消火栓或者占用防火间距，损坏、挪用、拆除、停用消防设施、器材；
（五）将原设计为厨房、卫生间、阳台、地下储藏室等的非居住空间单独用于出租居住；
（六）擅自安装用水、用电、用气计量装置；
（七）任意弃置垃圾、排放污水；
（八）从建筑物中抛掷物品；
（九）违反规定饲养动物；
（十）法律、法规和管理规约禁止的其他行为。
有前款所列行为之一的，物业服务人、业主委员会或者物业管理委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告相关行政主管部门，相关行政主管部门应当依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_6294190bf7d2_71 := review .prohibition 10
theorem rule_6294190bf7d2_71 (xs : List Item) :
    check_6294190bf7d2_71 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_6294190bf7d2_71 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_6294190bf7d2_71 (List.replicate 10 .no) = .clear := by decide
example : check_6294190bf7d2_71 (List.replicate 10 .unknown) = .pending := by decide
example : check_6294190bf7d2_71 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文
第二条　本省行政区域内的生态文明建设和相关活动，适用本条例。
地域和事项 · 「本省行政区域内的生态文明建设和相关活动，适用本条例。」
-/
def domain_7dcdcdea39ef_2 : Domain := ⟨"贵州省", "", "的生态文明建设和相关活动", false⟩
def check_7dcdcdea39ef_2 := route domain_7dcdcdea39ef_2
theorem rule_7dcdcdea39ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7dcdcdea39ef_2 p c fact other = .included ↔ territory domain_7dcdcdea39ef_2 p c ∧
    fact domain_7dcdcdea39ef_2.subject = .yes ∧ (domain_7dcdcdea39ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7dcdcdea39ef_2 p c fact other
example : check_7dcdcdea39ef_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_7dcdcdea39ef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7dcdcdea39ef_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第二条　本条例适用于本省行政区域内生态环境保护及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内生态环境保护及其相关活动。」
-/
def domain_99ecb89ee271_2 : Domain := ⟨"贵州省", "", "生态环境保护及其相关活动", false⟩
def check_99ecb89ee271_2 := route domain_99ecb89ee271_2
theorem rule_99ecb89ee271_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99ecb89ee271_2 p c fact other = .included ↔ territory domain_99ecb89ee271_2 p c ∧
    fact domain_99ecb89ee271_2.subject = .yes ∧ (domain_99ecb89ee271_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99ecb89ee271_2 p c fact other
example : check_99ecb89ee271_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_99ecb89ee271_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99ecb89ee271_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第二十三条　有下列情形之一的，省人民政府有关负责人应当约谈市、州人民政府主要负责人：
（一）年度环境质量恶化的；
（二）未完成年度环境质量改善任务的；
（三）未完成年度重点污染物排放控制任务的；
（四）发生重大、特别重大突发环境事件的；
（五）存在公众反映强烈、影响社会稳定的突出环境问题的；
（六）其他依法应当约谈的情形。
有前款所列情形之一的，市州和县级人民政府有关负责人应当约谈下级人民政府主要负责人，省人民政府生态环境保护主管部门负责人可以约谈县级人民政府负责人。
列举情形之一 · 「有下列情形之一的，省人民政府有关负责人应当约谈市、州人民政府主要负责人：」
-/
def check_99ecb89ee271_23 := review .alternative 6
theorem rule_99ecb89ee271_23 (xs : List Item) :
    check_99ecb89ee271_23 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_99ecb89ee271_23 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_99ecb89ee271_23 (List.replicate 6 .no) = .clear := by decide
example : check_99ecb89ee271_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_99ecb89ee271_23 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第三十七条　排放污染物的企业事业单位和其他生产经营者应当履行下列义务：
（一）防治环境污染和生态破坏，对造成的生态环境损害依法承担赔偿责任；
（二）遵守生态环境影响评价和建设项目环境保护制度；
（三）建立生态环境保护责任制度，明确单位负责人和相关人员的责任，强化生态环境风险防范；
（四）严格按照排污许可证的要求排放污染物，并完整记录与污染物排放相关的台账；
（五）不得通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物；
（六）配合生态环境主管部门执法人员进行现场检查，如实反映情况，提供必要的资料；
（七）优先使用清洁能源，主动实施清洁生产，减少污染物的产生；
（八）依法缴纳环境保护税；
（九）依法公开生态环境信息，接受社会监督；
（十）法律、法规规定的其他义务。
实行排污许可重点管理的企业事业单位和其他生产经营者除履行前款义务外，还应当按照国家有关规定和监测规范安装使用监测设备，保证监测设备正常运行，保存原始监测记录。
分项义务 · 「排放污染物的企业事业单位和其他生产经营者应当履行下列义务：」
-/
def check_99ecb89ee271_37 := review .obligation 10
theorem rule_99ecb89ee271_37 (xs : List Item) :
    check_99ecb89ee271_37 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_99ecb89ee271_37 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_99ecb89ee271_37 (List.replicate 10 .yes) = .clear := by decide
example : check_99ecb89ee271_37 (List.replicate 10 .unknown) = .pending := by decide
example : check_99ecb89ee271_37 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第六十五条　各级人民政府及其生态环境主管部门和其他负有生态环境保护监督管理职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未依法作出行政许可或者办理批准文件的；
（二）依法应当作出责令停业、关闭的决定而未作出或者包庇环境违法行为的；
（三）违反法定程序擅自修改、调整或者废除生态环境保护规划的；
（四）违反生态保护红线，擅自引进、批准污染生态环境、破坏生态的建设项目的；
（五）违反规定设立和调整国家公园、自然保护区、自然公园的；
（六）违反规定擅自批准在非标准化的垃圾填埋场或者危险废物贮存场填埋、贮存、处置垃圾或者危险废物的；
（七）建设单位未依法提交建设项目生态环境影响报告书、生态环境影响报告表或者生态环境影响报告书、生态环境影响报告表未经批准，擅自批准、指使、纵容建设单位开工建设或者投产使用的；
（八）违反建设项目生态环境准入负面清单制度，擅自批准引进严重污染、严重破坏生态环境建设项目的；
（九）违法批准引进不符合国家和本省生态环境保护规定的技术、工艺、设备、材料和产品的；
（十）对超标排放污染物、采用逃避监管的方式排放污染物、造成环境事故以及不落实生态保护措施造成生态环境破坏等行为，发现或者接到举报未及时查处的；
（十一）违反有关规定，查封、扣押企业事业单位和其他生产经营者的设施、设备的；
（十二）篡改、伪造或者指使篡改、伪造监测数据的；
（十三）应当依法公开生态环境信息而未公开的；
（十四）法律、法规规定的其他违法情形。
列举情形之一 · 「各级人民政府及其生态环境主管部门和其他负有生态环境保护监督管理职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_99ecb89ee271_65 := review .alternative 14
theorem rule_99ecb89ee271_65 (xs : List Item) :
    check_99ecb89ee271_65 xs = .matched ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 14 xs
example : check_99ecb89ee271_65 (.yes :: List.replicate 13 .unknown) = .matched := by decide
example : check_99ecb89ee271_65 (List.replicate 14 .no) = .clear := by decide
example : check_99ecb89ee271_65 (List.replicate 14 .unknown) = .pending := by decide
example : check_99ecb89ee271_65 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第二十六条　使用电梯时应当遵守下列行为规范：
（一）阅读电梯使用安全注意事项、注意警示标志，文明乘梯，不做危及电梯运行安全的行为；
（二）不得乘用明示处于非正常状态下的电梯；
（三）不得采用非正常手段开启电梯层门、轿门；
（四）不得携带易燃易爆等危险物品；
（五）遇有电梯运行不正常时，按照安全指引有序撤离；
（六）被困电梯时，被困人员应当通过轿厢内紧急报警装置或者救援电话呼叫救援，并服从有关工作人员指挥，不得采取危及自身和他人安全的行为；
（七）不得乘坐超过额定载重的电梯；
（八）不得超过额定载重运送货物；
（九）不得在电梯轿厢内吸烟；
（十）不得在自动扶梯、自动人行道及出入口逆行、嬉戏打闹、滞留；
（十一）无民事行为能力人以及不能控制自身行为的人乘梯，应当由完全民事行为能力人陪护；
（十二）不得拆除、破坏电梯的部件或者标志、标识；
（十三）法律、法规和国家有关规定要求的其他行为规范。
分项义务 · 「使用电梯时应当遵守下列行为规范：」
-/
def check_66b9ba44518c_26 := review .obligation 13
theorem rule_66b9ba44518c_26 (xs : List Item) :
    check_66b9ba44518c_26 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_66b9ba44518c_26 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_66b9ba44518c_26 (List.replicate 13 .yes) = .clear := by decide
example : check_66b9ba44518c_26 (List.replicate 13 .unknown) = .pending := by decide
example : check_66b9ba44518c_26 (List.replicate 12 .no) = .wrongCount := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第三十一条　电梯有下列情形之一的，电梯使用单位或者电梯所有权人可以委托电梯检验检测机构进行安全评估，并根据安全评估意见对电梯进行更新、改造、修理：
（一）发生事故导致电梯部件损坏的；
（二）电梯故障率高，影响正常使用的；
（三）受水灾、火灾、地震等灾害影响电梯安全运行的；
（四）电梯使用单位或者电梯所有权人认为需要进行安全评估的。
电梯使用单位应当在电梯的显著位置公布安全评估结论。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位或者电梯所有权人可以委托电梯检验检测机构进行安全评估，并根据安全评估意见对电梯进行更新、改造、修理：」
-/
def check_66b9ba44518c_31 := review .alternative 4
theorem rule_66b9ba44518c_31 (xs : List Item) :
    check_66b9ba44518c_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_66b9ba44518c_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_66b9ba44518c_31 (List.replicate 4 .no) = .clear := by decide
example : check_66b9ba44518c_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_66b9ba44518c_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第二条　本省行政区域内的畜禽屠宰及其监督管理活动，适用本条例。
本条例所称畜禽，是指人工饲养的猪、牛、羊和鸡、鸭、鹅。
本条例所称畜禽产品，是指畜禽屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头（颈）、蹄（爪）、皮、尾、翅等。
地域和事项 · 「本省行政区域内的畜禽屠宰及其监督管理活动，适用本条例。」
-/
def domain_a05095de9da9_2 : Domain := ⟨"贵州省", "", "的畜禽屠宰及其监督管理活动", false⟩
def check_a05095de9da9_2 := route domain_a05095de9da9_2
theorem rule_a05095de9da9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a05095de9da9_2 p c fact other = .included ↔ territory domain_a05095de9da9_2 p c ∧
    fact domain_a05095de9da9_2.subject = .yes ∧ (domain_a05095de9da9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a05095de9da9_2 p c fact other
example : check_a05095de9da9_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_a05095de9da9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a05095de9da9_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第二十六条　运输畜禽产品，除符合动物防疫法相关规定外，还应当遵守下列规定：
（一）使用专用的密闭运载工具；
（二）牲畜胴体或者片鲜肉应当吊挂运输；
（三）畜禽分割产品应当使用专用容器或者专用包装；
（四）运输有温度要求的畜禽产品应当使用相应的低温运输工具。
分项义务 · 「运输畜禽产品，除符合动物防疫法相关规定外，还应当遵守下列规定：」
-/
def check_a05095de9da9_26 := review .obligation 4
theorem rule_a05095de9da9_26 (xs : List Item) :
    check_a05095de9da9_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a05095de9da9_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a05095de9da9_26 (List.replicate 4 .yes) = .clear := by decide
example : check_a05095de9da9_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_a05095de9da9_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文
第二条　在本省行政区域内勘查、开采矿产资源，开展矿区生态修复等活动，适用本条例。
地域和事项 · 「在本省行政区域内勘查、开采矿产资源，开展矿区生态修复等活动，适用本条例。」
-/
def domain_7d8b127ab40a_2 : Domain := ⟨"贵州省", "", "勘查、开采矿产资源，开展矿区生态修复等活动", false⟩
def check_7d8b127ab40a_2 := route domain_7d8b127ab40a_2
theorem rule_7d8b127ab40a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d8b127ab40a_2 p c fact other = .included ↔ territory domain_7d8b127ab40a_2 p c ∧
    fact domain_7d8b127ab40a_2.subject = .yes ∧ (domain_7d8b127ab40a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d8b127ab40a_2 p c fact other
example : check_7d8b127ab40a_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_7d8b127ab40a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d8b127ab40a_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第二条　本省行政区域内社会信用信息的记录、归集、共享、公开、使用、修复和监督管理，守信激励与失信惩戒，信用主体权益保护，信用服务行业规范与发展，社会信用环境建设等活动，适用本条例。
地域和事项 · 「本省行政区域内社会信用信息的记录、归集、共享、公开、使用、修复和监督管理，守信激励与失信惩戒，信用主体权益保护，信用服务行业规范与发展，社会信用环境建设等活动，适用本条例。」
-/
def domain_12718b360098_2 : Domain := ⟨"贵州省", "", "社会信用信息的记录、归集、共享、公开、使用、修复和监督管理，守信激励与失信惩戒，信用主体权益保护，信用服务行业规范与发展，社会信用环境建设等活动", false⟩
def check_12718b360098_2 := route domain_12718b360098_2
theorem rule_12718b360098_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12718b360098_2 p c fact other = .included ↔ territory domain_12718b360098_2 p c ∧
    fact domain_12718b360098_2.subject = .yes ∧ (domain_12718b360098_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12718b360098_2 p c fact other
example : check_12718b360098_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_12718b360098_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12718b360098_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第二十四条　发展改革部门、公共信用信息提供单位、市场信用信息提供单位及其工作人员不得实施下列行为：
（一）越权查询社会信用信息；
（二）篡改、虚构、窃取、违法买卖和违规删除社会信用信息；
（三）泄露未经授权公开的社会信用信息；
（四）泄露涉及国家秘密、商业秘密、个人隐私的社会信用信息；
（五）法律、法规禁止的其他行为。
分项禁止 · 「发展改革部门、公共信用信息提供单位、市场信用信息提供单位及其工作人员不得实施下列行为：」
-/
def check_12718b360098_24 := review .prohibition 5
theorem rule_12718b360098_24 (xs : List Item) :
    check_12718b360098_24 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_12718b360098_24 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_12718b360098_24 (List.replicate 5 .no) = .clear := by decide
example : check_12718b360098_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_12718b360098_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文
第二条　本省行政区域内开展社会科学普及活动，适用本条例。
本条例所称社会科学普及，是指采取公众易于理解、接受和参与的方式，普及社会科学知识，传播科学思想，倡导科学方法，传承人类文明，弘扬科学精神和人文精神的活动。
地域和事项 · 「本省行政区域内开展社会科学普及活动，适用本条例。」
-/
def domain_fe6b11dfd193_2 : Domain := ⟨"贵州省", "", "开展社会科学普及活动", false⟩
def check_fe6b11dfd193_2 := route domain_fe6b11dfd193_2
theorem rule_fe6b11dfd193_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe6b11dfd193_2 p c fact other = .included ↔ territory domain_fe6b11dfd193_2 p c ∧
    fact domain_fe6b11dfd193_2.subject = .yes ∧ (domain_fe6b11dfd193_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe6b11dfd193_2 p c fact other
example : check_fe6b11dfd193_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_fe6b11dfd193_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe6b11dfd193_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文
第七条　县级以上社会科学界联合会或者负责社会科学普及工作的机构，履行下列职责：
（一）制订并组织实施社会科学普及规划、计划和政策措施；
（二）组织、指导单位和个人开展社会科学普及活动；
（三）负责社会科学普及工作的综合协调、监督检查；
（四）组织社会科学普及研究、人才培训和对外合作交流；
（五）承担社会科学普及的其他工作。
高等院校（职校）可以建立社会科学界联合会，鼓励在机关、企业事业单位建立社会科学工作委员会。
分项义务 · 「县级以上社会科学界联合会或者负责社会科学普及工作的机构，履行下列职责：」
-/
def check_fe6b11dfd193_7 := review .obligation 5
theorem rule_fe6b11dfd193_7 (xs : List Item) :
    check_fe6b11dfd193_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fe6b11dfd193_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fe6b11dfd193_7 (List.replicate 5 .yes) = .clear := by decide
example : check_fe6b11dfd193_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_fe6b11dfd193_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第二十二条　吸毒成瘾人员有下列情形之一的，由县级、市州人民政府公安机关作出强制隔离戒毒的决定：
（一）拒绝接受社区戒毒的；
（二）在社区戒毒期间吸食、注射毒品的；
（三）严重违反社区戒毒协议的；
（四）经社区戒毒、强制隔离戒毒后再次吸食、注射毒品的；
（五）初次查获吸毒成瘾严重的。
吸毒成瘾人员自愿接受强制隔离戒毒的，经公安机关同意，可以进入强制隔离戒毒场所戒毒，但应当与其他强制隔离戒毒人员分开管理。
列举情形之一 · 「吸毒成瘾人员有下列情形之一的，由县级、市州人民政府公安机关作出强制隔离戒毒的决定：」
-/
def check_e776f1680922_22 := review .alternative 5
theorem rule_e776f1680922_22 (xs : List Item) :
    check_e776f1680922_22 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e776f1680922_22 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e776f1680922_22 (List.replicate 5 .no) = .clear := by decide
example : check_e776f1680922_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_e776f1680922_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文
第三条　本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民。
地域和事项 · 「本条例适用于本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民。」
-/
def domain_6256590e2fc5_3 : Domain := ⟨"贵州省", "", "的国家机关、社会团体、企业事业单位及其他组织和公民", false⟩
def check_6256590e2fc5_3 := route domain_6256590e2fc5_3
theorem rule_6256590e2fc5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6256590e2fc5_3 p c fact other = .included ↔ territory domain_6256590e2fc5_3 p c ∧
    fact domain_6256590e2fc5_3.subject = .yes ∧ (domain_6256590e2fc5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6256590e2fc5_3 p c fact other
example : check_6256590e2fc5_3 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_6256590e2fc5_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6256590e2fc5_3 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文
第二条　本省行政区域内从事科学技术进步及其管理服务活动，适用本条例。
地域和事项 · 「本省行政区域内从事科学技术进步及其管理服务活动，适用本条例。」
-/
def domain_48c96caf5639_2 : Domain := ⟨"贵州省", "", "从事科学技术进步及其管理服务活动", false⟩
def check_48c96caf5639_2 := route domain_48c96caf5639_2
theorem rule_48c96caf5639_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48c96caf5639_2 p c fact other = .included ↔ territory domain_48c96caf5639_2 p c ∧
    fact domain_48c96caf5639_2.subject = .yes ∧ (domain_48c96caf5639_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48c96caf5639_2 p c fact other
example : check_48c96caf5639_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_48c96caf5639_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48c96caf5639_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文
第二条　在本省行政区域内从事与粮食安全保障有关的粮食生产、储备、流通以及调控等活动，适用本条例。
本条例所称粮食，是指稻谷、玉米、小麦、杂粮及其成品粮。
本条例所称粮食安全保障，是指保证粮食生产稳定发展，粮食供求基本平衡，市场粮食价格基本稳定，人民生产和生活对粮食的需求基本满足，粮食质量安全符合国家规定。
地域和事项 · 「在本省行政区域内从事与粮食安全保障有关的粮食生产、储备、流通以及调控等活动，适用本条例。」
-/
def domain_4955515a8833_2 : Domain := ⟨"贵州省", "", "从事与粮食安全保障有关的粮食生产、储备、流通以及调控等活动", false⟩
def check_4955515a8833_2 := route domain_4955515a8833_2
theorem rule_4955515a8833_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4955515a8833_2 p c fact other = .included ↔ territory domain_4955515a8833_2 p c ∧
    fact domain_4955515a8833_2.subject = .yes ∧ (domain_4955515a8833_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4955515a8833_2 p c fact other
example : check_4955515a8833_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_4955515a8833_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4955515a8833_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第十条　在两湖饮用水水源准保护区禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）破坏水源涵养林、护岸林及与水源保护相关植被的活动；
（四）向水体排放、倾倒油渍、酸液、碱液和其他有毒有害液体；
（五）在水体中清洗装储过油渍或者有毒有害污染物的车辆和容器；
（六）向水体排放、倾倒工业固体废物和城市生活垃圾、污水及其他废弃物；
（七）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（八）炸鱼、电鱼、毒鱼，用非法渔具捕鱼；
（九）采矿；
（十）生产、销售、使用含磷洗涤剂；
（十一）在两湖水域内网箱养殖、围栏养殖、投饵养殖、施肥养殖，使用违禁渔药；
（十二）使用未采取有效防污措施的船舶；
（十三）其他破坏水资源环境的行为。
分项禁止 · 「在两湖饮用水水源准保护区禁止下列行为：」
-/
def check_cc8208665eda_10 := review .prohibition 13
theorem rule_cc8208665eda_10 (xs : List Item) :
    check_cc8208665eda_10 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_cc8208665eda_10 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_cc8208665eda_10 (List.replicate 13 .no) = .clear := by decide
example : check_cc8208665eda_10 (List.replicate 13 .unknown) = .pending := by decide
example : check_cc8208665eda_10 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文
第十九条　红色资源实行保护责任人制度。红色资源所有人、管理人或者使用人为保护责任人。权属不明确的，由有权的县级以上人民政府指定保护责任人；未指定保护责任人的，所在地乡镇人民政府、街道办事处为保护责任人。
保护责任人应当履行下列责任：
（一）开展日常巡查、保养、维护；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即采取相应抢救保护措施，并向所在地县级以上人民政府报告；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_de3c6091d0b1_19 := review .obligation 5
theorem rule_de3c6091d0b1_19 (xs : List Item) :
    check_de3c6091d0b1_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_de3c6091d0b1_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_de3c6091d0b1_19 (List.replicate 5 .yes) = .clear := by decide
example : check_de3c6091d0b1_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_de3c6091d0b1_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第二条　本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动与统计监督管理。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动与统计监督管理。」
-/
def domain_5cb2b48239ab_2 : Domain := ⟨"贵州省", "", "各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动与统计监督管理", false⟩
def check_5cb2b48239ab_2 := route domain_5cb2b48239ab_2
theorem rule_5cb2b48239ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5cb2b48239ab_2 p c fact other = .included ↔ territory domain_5cb2b48239ab_2 p c ∧
    fact domain_5cb2b48239ab_2.subject = .yes ∧ (domain_5cb2b48239ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5cb2b48239ab_2 p c fact other
example : check_5cb2b48239ab_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_5cb2b48239ab_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5cb2b48239ab_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文
第二条　本条例适用于本省行政区域内老年教育及其相关活动。
本条例所称老年教育，是指以老年人为对象，为满足老年人终身学习需求所开展的教育活动。
本条例所称老年教育机构，是指由政府、企业事业单位以及其他组织、个人依法举办，从事老年教育的机构，包括各级各类老年大学、老年开放大学、老年学校以及其他开展老年教育活动的组织。
地域和事项 · 「本条例适用于本省行政区域内老年教育及其相关活动。」
-/
def domain_ea27cbe79a97_2 : Domain := ⟨"贵州省", "", "老年教育及其相关活动", false⟩
def check_ea27cbe79a97_2 := route domain_ea27cbe79a97_2
theorem rule_ea27cbe79a97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea27cbe79a97_2 p c fact other = .included ↔ territory domain_ea27cbe79a97_2 p c ∧
    fact domain_ea27cbe79a97_2.subject = .yes ∧ (domain_ea27cbe79a97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea27cbe79a97_2 p c fact other
example : check_ea27cbe79a97_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_ea27cbe79a97_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea27cbe79a97_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文
第二条　本省行政区域内自然灾害防治规划、风险防控、应急准备、监测预警、救援救灾、恢复重建等活动，适用本条例。
本条例所称自然灾害，包括洪涝、干旱等水旱灾害，大风、冰雹、暴雨（雪）、低温冷冻、雷电和大雾等气象灾害，崩塌、滑坡、泥石流等地质灾害，地震灾害，森林草原火灾以及农作物病虫害等。
地域和事项 · 「本省行政区域内自然灾害防治规划、风险防控、应急准备、监测预警、救援救灾、恢复重建等活动，适用本条例。」
-/
def domain_46c6e8b741f1_2 : Domain := ⟨"贵州省", "", "自然灾害防治规划、风险防控、应急准备、监测预警、救援救灾、恢复重建等活动", false⟩
def check_46c6e8b741f1_2 := route domain_46c6e8b741f1_2
theorem rule_46c6e8b741f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46c6e8b741f1_2 p c fact other = .included ↔ territory domain_46c6e8b741f1_2 p c ∧
    fact domain_46c6e8b741f1_2.subject = .yes ∧ (domain_46c6e8b741f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46c6e8b741f1_2 p c fact other
example : check_46c6e8b741f1_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_46c6e8b741f1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46c6e8b741f1_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第二条　本条例适用于本省行政区域内的节约用水及其监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内的节约用水及其监督管理等活动。」
-/
def domain_ee156d4894e9_2 : Domain := ⟨"贵州省", "", "的节约用水及其监督管理等活动", false⟩
def check_ee156d4894e9_2 := route domain_ee156d4894e9_2
theorem rule_ee156d4894e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee156d4894e9_2 p c fact other = .included ↔ territory domain_ee156d4894e9_2 p c ∧
    fact domain_ee156d4894e9_2.subject = .yes ∧ (domain_ee156d4894e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee156d4894e9_2 p c fact other
example : check_ee156d4894e9_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_ee156d4894e9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee156d4894e9_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第三条　本条例适用于本省行政区域内的节能管理、能源使用和节能技术的开发、利用等活动。
地域和事项 · 「本条例适用于本省行政区域内的节能管理、能源使用和节能技术的开发、利用等活动。」
-/
def domain_ff441e9bcb99_3 : Domain := ⟨"贵州省", "", "的节能管理、能源使用和节能技术的开发、利用等活动", false⟩
def check_ff441e9bcb99_3 := route domain_ff441e9bcb99_3
theorem rule_ff441e9bcb99_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff441e9bcb99_3 p c fact other = .included ↔ territory domain_ff441e9bcb99_3 p c ∧
    fact domain_ff441e9bcb99_3.subject = .yes ∧ (domain_ff441e9bcb99_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff441e9bcb99_3 p c fact other
example : check_ff441e9bcb99_3 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff441e9bcb99_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff441e9bcb99_3 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第五十一条　节能主管部门和有关部门实施节能监督检查，履行下列职责：
（一）宣传、贯彻节能相关法律、法规和标准；
（二）监督被监察单位执行节能相关法律、法规和标准，指导被监察单位合理用能；
（三）受理节能违法行为的举报和投诉，并组织调查；
（四）依法查处违反节能相关法律、法规和标准的行为；
（五）履行法律、法规等赋予的其他职责。
分项义务 · 「节能主管部门和有关部门实施节能监督检查，履行下列职责：」
-/
def check_ff441e9bcb99_51 := review .obligation 5
theorem rule_ff441e9bcb99_51 (xs : List Item) :
    check_ff441e9bcb99_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ff441e9bcb99_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ff441e9bcb99_51 (List.replicate 5 .yes) = .clear := by decide
example : check_ff441e9bcb99_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_ff441e9bcb99_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第五十三条　节能主管部门和有关部门进行节能监督检查，不得实施下列行为：
（一）非法干扰监督检查对象的生产经营活动；
（二）泄露监督检查对象的商业秘密；
（三）向监督检查对象收取费用或者谋取其他非法利益。
分项禁止 · 「节能主管部门和有关部门进行节能监督检查，不得实施下列行为：」
-/
def check_ff441e9bcb99_53 := review .prohibition 3
theorem rule_ff441e9bcb99_53 (xs : List Item) :
    check_ff441e9bcb99_53 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_ff441e9bcb99_53 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_ff441e9bcb99_53 (List.replicate 3 .no) = .clear := by decide
example : check_ff441e9bcb99_53 (List.replicate 3 .unknown) = .pending := by decide
example : check_ff441e9bcb99_53 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文
第二条　本省行政区域内从事茶产业相关活动，适用本条例。
本条例所称茶产业包括茶树种植、茶叶加工、品牌建设、文化活动及其相关扶持与服务。
本条例所称茶叶是指用山茶科山茶属茶组植物的鲜叶加工而成的产品。
地域和事项 · 「本省行政区域内从事茶产业相关活动，适用本条例。」
-/
def domain_4d625032bfb3_2 : Domain := ⟨"贵州省", "", "从事茶产业相关活动", false⟩
def check_4d625032bfb3_2 := route domain_4d625032bfb3_2
theorem rule_4d625032bfb3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d625032bfb3_2 p c fact other = .included ↔ territory domain_4d625032bfb3_2 p c ∧
    fact domain_4d625032bfb3_2.subject = .yes ∧ (domain_4d625032bfb3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d625032bfb3_2 p c fact other
example : check_4d625032bfb3_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_4d625032bfb3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d625032bfb3_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文
第四条　街道人大工委履行下列职责：
（一）宣传贯彻宪法、法律、法规和县级以上人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内的人大代表，建设和管理人大代表联络站，密切同人民群众的联系；
（三）听取和反映人大代表和人民群众的建议、批评和意见，协助人大代表提出议案和建议、批评和意见，协调和督促涉及本街道工作的建议、批评和意见的办理；
（四）服务保障县级人大代表做好县级人民代表大会会议期间的工作、参加闭会期间的活动；
（五）指导街道辖区内人民群众有序参与民主管理；
（六）依法承担的其他工作。
分项义务 · 「街道人大工委履行下列职责：」
-/
def check_50b3d0a9dc2a_4 := review .obligation 6
theorem rule_50b3d0a9dc2a_4 (xs : List Item) :
    check_50b3d0a9dc2a_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_50b3d0a9dc2a_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_50b3d0a9dc2a_4 (List.replicate 6 .yes) = .clear := by decide
example : check_50b3d0a9dc2a_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_50b3d0a9dc2a_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第四十条　赤水河流域禁止下列行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆、容器、包装物；
（三）向水体排放、倾倒工业废渣、城镇垃圾或者其他废物；
（四）在流域沿河滩地和岸坡倾倒、堆放、存贮、填埋垃圾等固体废物或者其他污染物；
（五）使用国家明令禁止的农药，随地丢弃农药包装物、废物；
（六）生产、销售、使用含磷洗涤剂；
（七）侵占河道建设建筑物、构筑物；
（八）在赤水河航运船舶和码头装卸、储存、运输危化、剧毒物品；
（九）向水体排放、倾倒船舶垃圾、残油、废油和生活污水；
（十）法律、法规禁止的其他行为。
单位和个人设置的废物储存、处理设施或者场所，应当采取必要的措施，防止堆放的废物产生的污水渗漏、溢流和废物散落等对水环境造成污染。
分项禁止 · 「赤水河流域禁止下列行为：」
-/
def check_346715be7abf_40 := review .prohibition 10
theorem rule_346715be7abf_40 (xs : List Item) :
    check_346715be7abf_40 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_346715be7abf_40 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_346715be7abf_40 (List.replicate 10 .no) = .clear := by decide
example : check_346715be7abf_40 (List.replicate 10 .unknown) = .pending := by decide
example : check_346715be7abf_40 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文
第六条　赤水河流域县级以上人民政府有关部门应当履行下列职责：
（一）工业主管部门负责编制酱香型白酒产业发展规划，推动酱香型白酒产业集群集聚、转型升级等工作；
（二）自然资源主管部门负责酱香型白酒生产企业项目规划许可证核发及监管等工作；
（三）生态环境主管部门负责相关建设项目环境影响评价、排污许可、入河排污口审批及监管等工作；
（四）水行政主管部门负责酱香型白酒生产企业水土保持、取水许可、洪水影响评价类审批及监管等工作；
（五）市场监督管理部门负责酱香型白酒生产企业食品生产经营许可及监管等工作；
（六）林业主管部门负责公益林地和珍稀物种保护，加强赤水河流域林地、湿地及森林林木监管等工作。
发展改革、财政、住房城乡建设、交通运输、农业农村、文化和旅游、应急等有关部门在各自职责范围内做好酱香型白酒生产环境保护、规划和治理等工作。
分项义务 · 「赤水河流域县级以上人民政府有关部门应当履行下列职责：」
-/
def check_8d2333d41077_6 := review .obligation 6
theorem rule_8d2333d41077_6 (xs : List Item) :
    check_8d2333d41077_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8d2333d41077_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8d2333d41077_6 (List.replicate 6 .yes) = .clear := by decide
example : check_8d2333d41077_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_8d2333d41077_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第二十七条　机动车通行应当遵守下列规定：
（一）在同方向划有2条以上机动车道的道路上，大型载客汽车、载货汽车、摩托车、拖拉机、低速载货汽车、三轮汽车、轮式专用机械车、实习期内的驾驶人驾驶的机动车，不得在快速车道上行驶，但按照规定超越前方车辆时除外；
（二）在设有主路、辅路的道路上，拖拉机、低速载货汽车、三轮汽车、轮式专用机械车和摩托车，不得在主路上行驶；
（三）在行人遇人行道有障碍需要借用车行道通行时，应当避让行人。
分项义务 · 「机动车通行应当遵守下列规定：」
-/
def check_38af5d638033_27 := review .obligation 3
theorem rule_38af5d638033_27 (xs : List Item) :
    check_38af5d638033_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_38af5d638033_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_38af5d638033_27 (List.replicate 3 .yes) = .clear := by decide
example : check_38af5d638033_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_38af5d638033_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第三十三条　牵引故障机动车应当遵守下列规定：
（一）牵引车与被牵引车由实习期满的驾驶人驾驶；
（二）同方向设有2条以上机动车道的，在最右侧车道内行驶；
（三）道路设有主路、辅路的，在辅路上行驶；
（四）拖斗车、载运危险和剧毒化学品的车辆不得牵引。
分项义务 · 「牵引故障机动车应当遵守下列规定：」
-/
def check_38af5d638033_33 := review .obligation 4
theorem rule_38af5d638033_33 (xs : List Item) :
    check_38af5d638033_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_38af5d638033_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_38af5d638033_33 (List.replicate 4 .yes) = .clear := by decide
example : check_38af5d638033_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_38af5d638033_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第三十四条　非机动车通行应当遵守下列规定：
（一）在非机动车道内顺向行驶；
（二）不得进入高等级公路、城市快速路、高架路或者其他封闭的机动车专用道；
（三）与相邻行驶的非机动车保持安全距离，在与行人混行的道路上避让行人；
（四）行经人行横道避让行人；
（五）不得在车行道上停车滞留；
（六）设有转向灯的，转弯前应当开启转向灯；
（七）自行车、电动自行车、三轮车不得在人行道上骑行，制动器失效的、夜间无有效照明条件的，不得骑行；
（八）未成年人驾驶自行车不得载人，成年人驾驶自行车可以在固定座椅内载1名儿童。
分项义务 · 「非机动车通行应当遵守下列规定：」
-/
def check_38af5d638033_34 := review .obligation 8
theorem rule_38af5d638033_34 (xs : List Item) :
    check_38af5d638033_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_38af5d638033_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_38af5d638033_34 (List.replicate 8 .yes) = .clear := by decide
example : check_38af5d638033_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_38af5d638033_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第三十五条　行人应当遵守下列规定：
（一）不得进入高等级公路、城市快速路、高架路或者其他封闭的机动车专用道；
（二）不得将牲畜赶入高等级公路；
（三）不得在行车道上兜售、发送物品；
（四）在没有人行道的道路上，应当在距离道路边缘线1米的范围内行走。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_38af5d638033_35 := review .obligation 4
theorem rule_38af5d638033_35 (xs : List Item) :
    check_38af5d638033_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_38af5d638033_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_38af5d638033_35 (List.replicate 4 .yes) = .clear := by decide
example : check_38af5d638033_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_38af5d638033_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第三十六条　乘车人应当遵守下列规定：
（一）乘坐载客汽车，应当待车辆停稳后上下车；
（二）明知驾驶人无驾驶证、饮酒驾驶机动车的不得乘坐；
（三）不得搭乘电动自行车、货运三轮车、轻便摩托车、拖拉机；
（四）不得违反规定搭乘自行车、残疾人机动轮椅车。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_38af5d638033_36 := review .obligation 4
theorem rule_38af5d638033_36 (xs : List Item) :
    check_38af5d638033_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_38af5d638033_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_38af5d638033_36 (List.replicate 4 .yes) = .clear := by decide
example : check_38af5d638033_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_38af5d638033_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第二十条　机动车驾驶人有下列行为之一的，处以200元至1000元罚款：
（一）驾驶摩托车、拖拉机与驾驶证载明的准驾车型不相符合的，处以200元罚款；
（二）未取得驾驶证或者驾驶证被暂扣、被吊销期间驾驶拖拉机、摩托车的，处以200元罚款；
（三）在驾驶证暂扣期间仍驾驶低速载货汽车、三轮汽车的，处以250元罚款；
（四）在驾驶证暂扣期间仍驾驶其他机动车的，处以300元罚款；
（五）把摩托车、拖拉机交给无驾驶证、驾驶证被吊销或者驾驶证被暂扣的人驾驶的，处以200元罚款；
（六）驾驶其他机动车与驾驶证载明的准驾车型不相符合的，处以250元罚款；
（七）未取得驾驶证或者驾驶证被吊销期间驾驶低速载货汽车、三轮汽车的，处以500元罚款；
（八）超过规定时速50%以上的，中型以上载客汽车载货汽车、校车、危险物品运输车处以1000元罚款；其他车辆处以500元罚款；
（九）机动车驾驶证被依法扣押、扣留或者暂扣期间，采用隐瞒、欺骗手段补领机动车驾驶证的，处以200元罚款；
（十）机动车驾驶人身体条件发生变化不适合驾驶机动车，仍驾驶机动车的，处以200元罚款；
（十一）逾期不参加审验仍驾驶机动车的，处以200元罚款；
（十二）把低速载货汽车、三轮汽车交给无驾驶证、驾驶证被吊销或者驾驶证被暂扣的人驾驶的，处以500元罚款；
（十三）驾驶营运客车与驾驶证载明的准驾车型不相符合的，处以1000元罚款；
（十四）未取得驾驶证或者驾驶证被吊销期间驾驶其他机动车的，处以1000元罚款；
（十五）把其他机动车交给无驾驶证或者驾驶证被吊销、被暂扣的人驾驶的，处以1000元罚款。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处以200元至1000元罚款：」
-/
def check_7470114e96e0_20 := review .alternative 15
theorem rule_7470114e96e0_20 (xs : List Item) :
    check_7470114e96e0_20 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_7470114e96e0_20 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_7470114e96e0_20 (List.replicate 15 .no) = .clear := by decide
example : check_7470114e96e0_20 (List.replicate 15 .unknown) = .pending := by decide
example : check_7470114e96e0_20 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第二十五条　在高速公路上驾驶机动车有下列行为之一的，处以100元罚款：
（一）发生故障或者交通事故后，不按规定使用灯光或者设置警告标志的；
（二）从匝道进入或者驶离高速公路时不按规定使用灯光的；
（三）从匝道进入高速公路时妨碍已在高速公路内的机动车正常行驶的；
（四）在高速公路上的车道内停车的；
（五）非紧急情况下在应急车道上行驶或者停车的；
（六）超速不足50％的；
（七）驾驶禁止进入高速公路的机动车驶入高速公路的；
（八）违反规定拖曳故障车、肇事车的；
（九）正常情况下驾车低于规定最低时速行驶的；
（十）载货汽车车厢载人或者二轮摩托车载人的；
（十一）骑、轧车行道分界线或者在路肩上行驶的；
（十二）低能见度气象条件下不按规定行驶的；
（十三）驾驶人在实习期内驾驶机动车上高速公路行驶，无持有相应或者更高准驾车型驾驶证三年以上的驾驶人陪同的。
列举情形之一 · 「在高速公路上驾驶机动车有下列行为之一的，处以100元罚款：」
-/
def check_7470114e96e0_25 := review .alternative 13
theorem rule_7470114e96e0_25 (xs : List Item) :
    check_7470114e96e0_25 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_7470114e96e0_25 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_7470114e96e0_25 (List.replicate 13 .no) = .clear := by decide
example : check_7470114e96e0_25 (List.replicate 13 .unknown) = .pending := by decide
example : check_7470114e96e0_25 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第十四条　客运经营者及其从业人员不得有下列行为：
（一）欺骗旅客、强迫旅客乘车、途中甩客、未经旅客同意擅自更换运输车辆；
（二）站外揽客；
（三）妨碍依法实施的道路运输管理工作；
（四）欺行霸市、干扰他人合法经营；
（五）无正当理由停运、阻碍交通、堵塞车站扰乱公共秩序；
（六）其他侵害旅客合法权益和管理秩序，社会影响恶劣的行为。
客运经营者应当落实安全生产主体责任，其所属客运车辆不得有超员行驶、超速行驶的违法行为。
分项禁止 · 「客运经营者及其从业人员不得有下列行为：」
-/
def check_af7c70afe5e8_14 := review .prohibition 6
theorem rule_af7c70afe5e8_14 (xs : List Item) :
    check_af7c70afe5e8_14 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_af7c70afe5e8_14 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_af7c70afe5e8_14 (List.replicate 6 .no) = .clear := by decide
example : check_af7c70afe5e8_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_af7c70afe5e8_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第四十二条　有下列行为之一的，县级以上人民政府道路运输管理机构可以责令停驶或者暂扣车辆和设备：
（一）从事道路运输经营的车辆无道路运输证的；
（二）营运客货车辆超范围经营的；
（三）无客运标志牌、道路客运班线经营许可证明；
（四）违反规定承运限运、禁运物品和危险品的；
（五）无从业资格证从事营运的；
（六）未经许可从事机动车维修经营的。
道路运输管理机构责令停驶或者暂扣的，应当采取相应措施将停驶或者暂扣车辆所载的客、货及时接驳，所发生的接驳费用由违法行为人承担。
列举情形之一 · 「有下列行为之一的，县级以上人民政府道路运输管理机构可以责令停驶或者暂扣车辆和设备：」
-/
def check_af7c70afe5e8_42 := review .alternative 6
theorem rule_af7c70afe5e8_42 (xs : List Item) :
    check_af7c70afe5e8_42 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_af7c70afe5e8_42 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_af7c70afe5e8_42 (List.replicate 6 .no) = .clear := by decide
example : check_af7c70afe5e8_42 (List.replicate 6 .unknown) = .pending := by decide
example : check_af7c70afe5e8_42 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第二条　本条例适用于本省行政区域内的邮政设施建设、邮政服务与保障、邮政市场监督管理及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的邮政设施建设、邮政服务与保障、邮政市场监督管理及其相关活动。」
-/
def domain_9f258ebe6e1e_2 : Domain := ⟨"贵州省", "", "的邮政设施建设、邮政服务与保障、邮政市场监督管理及其相关活动", false⟩
def check_9f258ebe6e1e_2 := route domain_9f258ebe6e1e_2
theorem rule_9f258ebe6e1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f258ebe6e1e_2 p c fact other = .included ↔ territory domain_9f258ebe6e1e_2 p c ∧
    fact domain_9f258ebe6e1e_2.subject = .yes ∧ (domain_9f258ebe6e1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f258ebe6e1e_2 p c fact other
example : check_9f258ebe6e1e_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_9f258ebe6e1e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f258ebe6e1e_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文
第二条　本省行政区域内长征国家文化公园的保护、建设、利用和管理等活动，适用本条例。
本条例所称的长征国家文化公园是指中央红军以及红二、红六军团在贵州行经、驻扎、战斗过的区域，其范围包括中央红军与红二、红六军团在贵州活动的地方和线路及其周边与红军长征相关联的重要不可移动文物、会议会址、活动遗址、纪念设施、村落以及相关旅游景区、景点等。具体范围由省人民政府划定并公布。
地域和事项 · 「本省行政区域内长征国家文化公园的保护、建设、利用和管理等活动，适用本条例。」
-/
def domain_19b0f537fac5_2 : Domain := ⟨"贵州省", "", "长征国家文化公园的保护、建设、利用和管理等活动", false⟩
def check_19b0f537fac5_2 := route domain_19b0f537fac5_2
theorem rule_19b0f537fac5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_19b0f537fac5_2 p c fact other = .included ↔ territory domain_19b0f537fac5_2 p c ∧
    fact domain_19b0f537fac5_2.subject = .yes ∧ (domain_19b0f537fac5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_19b0f537fac5_2 p c fact other
example : check_19b0f537fac5_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_19b0f537fac5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_19b0f537fac5_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文
第二条　在本省行政区域内从事防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事防震减灾活动，适用本条例。」
-/
def domain_b1002372d816_2 : Domain := ⟨"贵州省", "", "从事防震减灾活动", false⟩
def check_b1002372d816_2 := route domain_b1002372d816_2
theorem rule_b1002372d816_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1002372d816_2 p c fact other = .included ↔ territory domain_b1002372d816_2 p c ∧
    fact domain_b1002372d816_2.subject = .yes ∧ (domain_b1002372d816_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1002372d816_2 p c fact other
example : check_b1002372d816_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_b1002372d816_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1002372d816_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第十九条　保护责任单位应当履行下列职责：
（一）收集该项目的实物、资料，并登记、整理、建档；
（二）保护该项目相关的文化场所；
（三）开展该项目的展示展演活动；
（四）为该项目传承及相关活动提供必要条件；
（五）定期报告项目保护实施情况，并接受监督。
分项义务 · 「保护责任单位应当履行下列职责：」
-/
def check_7fb59c48724e_19 := review .obligation 5
theorem rule_7fb59c48724e_19 (xs : List Item) :
    check_7fb59c48724e_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7fb59c48724e_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7fb59c48724e_19 (List.replicate 5 .yes) = .clear := by decide
example : check_7fb59c48724e_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_7fb59c48724e_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文
第十四条　法治副校长、校外法治辅导员应当熟悉法学知识、善于做未成年学生思想教育工作、具有相关工作经验，积极履行下列职责：
（一）配合学校研究制订预防未成年学生犯罪教育计划，开展预防未成年学生犯罪教育等活动；
（二）协助学校建立健全学生欺凌、暴力伤害和性侵害的预防处置机制、校内纠纷解决机制、突发事件应急处理机制，以及与家庭、乡镇人民政府、街道办事处、村（居）民委员会的联系沟通制度；
（三）参与校园及其周边综合治理；
（四）每学期至少开展两次专题法治宣传教育。
分项义务 · 「法治副校长、校外法治辅导员应当熟悉法学知识、善于做未成年学生思想教育工作、具有相关工作经验，积极履行下列职责：」
-/
def check_6cdc7d1cd61b_14 := review .obligation 4
theorem rule_6cdc7d1cd61b_14 (xs : List Item) :
    check_6cdc7d1cd61b_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6cdc7d1cd61b_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6cdc7d1cd61b_14 (List.replicate 4 .yes) = .clear := by decide
example : check_6cdc7d1cd61b_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_6cdc7d1cd61b_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文
第二十八条　有下列情形之一的，公安机关、人民检察院、人民法院可以依法责令未成年人的父母或者其他监护人接受家庭教育指导：
（一）未成年人被公安机关处以行政处罚，或者因未达到法定年龄不予行政处罚的；
（二）未成年人因犯罪情节轻微被人民检察院依法作出不起诉决定，或者被人民检察院依法作出附条件不起诉决定的；
（三）未成年人被追究刑事责任，或者因未达到刑事责任年龄不予刑事处罚的；
（四）采取暴力、羞辱等不当方式实施家庭教育，侵害未成年人合法权益的；
（五）妨碍阻挠矫治教育措施实施或者放任不管等拒不履行家庭教育责任的。
未成年人的父母或者其他监护人拒不接受家庭教育指导的，公安机关、人民检察院可以依职权向其发出依法履行监护职责的告诫书或督促监护令。人民法院可以根据有关人员和单位的申请，依法对未成年人作出人身安全保护令。
列举情形之一 · 「有下列情形之一的，公安机关、人民检察院、人民法院可以依法责令未成年人的父母或者其他监护人接受家庭教育指导：」
-/
def check_6cdc7d1cd61b_28 := review .alternative 5
theorem rule_6cdc7d1cd61b_28 (xs : List Item) :
    check_6cdc7d1cd61b_28 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6cdc7d1cd61b_28 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6cdc7d1cd61b_28 (List.replicate 5 .no) = .clear := by decide
example : check_6cdc7d1cd61b_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_6cdc7d1cd61b_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第二条　本省行政区域内风景名胜区的设立、规划、保护、建设、利用和管理，适用本条例。
本条例所称风景名胜区，是指具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供游览或者进行科学、文化活动的区域。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、建设、利用和管理，适用本条例。」
-/
def domain_5398ec2875e1_2 : Domain := ⟨"贵州省", "", "风景名胜区的设立、规划、保护、建设、利用和管理", false⟩
def check_5398ec2875e1_2 := route domain_5398ec2875e1_2
theorem rule_5398ec2875e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5398ec2875e1_2 p c fact other = .included ↔ territory domain_5398ec2875e1_2 p c ∧
    fact domain_5398ec2875e1_2.subject = .yes ∧ (domain_5398ec2875e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5398ec2875e1_2 p c fact other
example : check_5398ec2875e1_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_5398ec2875e1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5398ec2875e1_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第四条　县级以上人民政府对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域内的食品安全监督管理和突发事件应对工作，并履行下列职责：
（一）将食品安全工作纳入国民经济和社会发展规划，并将食品安全工作经费列入本级财政预算；
（二）依法推进食品安全守信联合激励和失信联合惩戒机制以及共治机制建设，建立健全行政监管、生产经营者自律、社会监督有机结合的食品安全全程监督管理工作机制；
（三）完善落实食品安全监督管理责任制，将食品安全纳入政府年度工作目标考核；
（四）加强食品安全检验检测能力建设，配备食品安全检验检测设备、设施，建设食品安全检验检测公共平台，实现信息互通共享，为食品安全风险监测和食品安全监督管理提供技术保障；
（五）法律、法规规定的其他职责。
乡镇人民政府、街道办事处应当将食品安全工作纳入基层治理网格化服务管理体系，建立健全食品安全管理议事协调机制，加强食品安全协管员、信息员队伍建设，支持、协助县级人民政府食品安全监督管理部门及其派出机构依法开展辖区内的食品安全监督管理工作。
村（居）民委员会协助乡镇人民政府、街道办事处做好食品安全监督管理工作，及时报告食品安全情况。
分项义务 · 「县级以上人民政府对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域内的食品安全监督管理和突发事件应对工作，并履行下列职责：」
-/
def check_fe71c29d6ed8_4 := review .obligation 5
theorem rule_fe71c29d6ed8_4 (xs : List Item) :
    check_fe71c29d6ed8_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fe71c29d6ed8_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_4 (List.replicate 5 .yes) = .clear := by decide
example : check_fe71c29d6ed8_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第十七条　集中交易市场开办者、柜台出租者和展销会举办者，应当履行下列职责：
（一）建立食品安全管理制度，明确入场食品经营者的食品安全管理责任；
（二）配备专职或者兼职食品安全管理员，查验从事接触直接入口食品工作人员的健康证明；
（三）建立食品经营者档案，记载食品经营者的基本情况、主要进货渠道、经营品种、品牌等信息；
（四）设置信息公示媒介，及时发布市场内食品安全管理信息；
（五）协助市场监督管理和其他有关部门做好监督管理工作；
（六）法律、法规规定的其他职责。
分项义务 · 「集中交易市场开办者、柜台出租者和展销会举办者，应当履行下列职责：」
-/
def check_fe71c29d6ed8_17 := review .obligation 6
theorem rule_fe71c29d6ed8_17 (xs : List Item) :
    check_fe71c29d6ed8_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fe71c29d6ed8_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_17 (List.replicate 6 .yes) = .clear := by decide
example : check_fe71c29d6ed8_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第二十七条　食用农产品批发市场开办者应当履行下列管理职责：
（一）建立健全食用农产品安全管理、承诺达标合格证查验等制度，配备食用农产品安全管理人员、专业技术人员，开展食用农产品安全知识培训，加强食用农产品检验工作；
（二）建立食用农产品销售者档案，记录销售者的基本情况和食用农产品的品种、进货渠道、产地等信息；
（三）与进入市场的食用农产品销售者签订质量安全协议；
（四）查验并留存进入市场销售食用农产品的合格证明；
（五）制定食品安全事故处置方案；
（六）保证经营场所清洁卫生，对场地及设施设备定期消毒；
（七）设置信息公示媒介，及时发布食用农产品安全管理和抽样检验信息；
（八）法律、法规规定的其他管理职责。
分项义务 · 「食用农产品批发市场开办者应当履行下列管理职责：」
-/
def check_fe71c29d6ed8_27 := review .obligation 8
theorem rule_fe71c29d6ed8_27 (xs : List Item) :
    check_fe71c29d6ed8_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fe71c29d6ed8_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_27 (List.replicate 8 .yes) = .clear := by decide
example : check_fe71c29d6ed8_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第三十三条　食品生产加工小作坊、小餐饮申请登记时，应当提交下列材料：
（一）登记申请书；
（二）营业执照；
（三）从业人员健康证明；
（四）法律、法规规定的其他材料。
分项义务 · 「食品生产加工小作坊、小餐饮申请登记时，应当提交下列材料：」
-/
def check_fe71c29d6ed8_33 := review .obligation 4
theorem rule_fe71c29d6ed8_33 (xs : List Item) :
    check_fe71c29d6ed8_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fe71c29d6ed8_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_33 (List.replicate 4 .yes) = .clear := by decide
example : check_fe71c29d6ed8_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第三十五条　食品生产加工小作坊的生产加工活动，应当遵守下列规定：
（一）在登记证书载明的食品类别范围内生产；
（二）食品原料、食品添加剂、食品包装材料符合食品安全标准；
（三）待加工食品与直接入口食品、原料与成品不得交叉污染；
（四）不得将食品接触有毒有害物质；
（五）用水符合国家规定的生活饮用水卫生标准；
（六）使用对人体安全、无害的洗涤剂、消毒剂，按照规定使用并妥善保管杀虫剂、灭鼠剂等，防止对食品造成污染；
（七）从业人员每年进行健康检查并持有效健康证明；
（八）法律、法规规定的其他要求。
分项义务 · 「食品生产加工小作坊的生产加工活动，应当遵守下列规定：」
-/
def check_fe71c29d6ed8_35 := review .obligation 8
theorem rule_fe71c29d6ed8_35 (xs : List Item) :
    check_fe71c29d6ed8_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fe71c29d6ed8_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_35 (List.replicate 8 .yes) = .clear := by decide
example : check_fe71c29d6ed8_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第三十六条　小餐饮食品经营活动，应当遵守下列规定：
（一）在登记证书载明的经营项目范围内生产经营；
（二）不得进行生食水产品、裱花类糕点制售；
（三）待加工食品与直接入口食品、原料与成品不得交叉污染；
（四）食品原料、食品添加剂、食品包装材料符合食品安全标准；
（五）从业人员每年进行健康检查并持有效健康证明；
（六）不得将食品接触有毒有害物质；
（七）用水符合国家规定的生活饮用水卫生标准；
（八）使用对人体安全、无害的洗涤剂、消毒剂，按照规定使用并妥善保管杀虫剂、灭鼠剂等，防止对食品造成污染；
（九）不得在餐饮服务场所内饲养和宰杀畜禽类动物；
（十）法律、法规规定的其他要求。
分项义务 · 「小餐饮食品经营活动，应当遵守下列规定：」
-/
def check_fe71c29d6ed8_36 := review .obligation 10
theorem rule_fe71c29d6ed8_36 (xs : List Item) :
    check_fe71c29d6ed8_36 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_fe71c29d6ed8_36 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_36 (List.replicate 10 .yes) = .clear := by decide
example : check_fe71c29d6ed8_36 (List.replicate 10 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_36 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第四十五条　食品摊贩向乡镇人民政府、街道办事处备案时，应当提交下列材料：
（一）备案表；
（二）从业人员的身份证明和健康证明。
分项义务 · 「食品摊贩向乡镇人民政府、街道办事处备案时，应当提交下列材料：」
-/
def check_fe71c29d6ed8_45 := review .obligation 2
theorem rule_fe71c29d6ed8_45 (xs : List Item) :
    check_fe71c29d6ed8_45 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_fe71c29d6ed8_45 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_45 (List.replicate 2 .yes) = .clear := by decide
example : check_fe71c29d6ed8_45 (List.replicate 2 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_45 (List.replicate 1 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第五十六条　举办农村集体聚餐应当遵守下列规定：
（一）场所、设备设施和用水等符合食品安全要求，使用的餐饮具应当洗净、消毒、保洁；
（二）主动接受、配合食品安全指导，并按照指导意见加工制作食品；
（三）按照食品安全承诺书要求做好留样并记录；
（四）不得在食品加工场所及就餐场所放置农药、鼠药等有毒有害物质；
（五）使用醇基液体作燃料，应当加入颜色进行警示，并使用有危险化学品标签标识的容器贮存，防止作为白酒误饮；
（六）患有国务院卫生行政部门规定的有碍食品安全疾病的人员不得从事食品加工制作；
（七）食品加工制作人员应当保持个人卫生，穿戴清洁的衣、帽、口罩；
（八）法律、法规规定的其他要求。
分项义务 · 「举办农村集体聚餐应当遵守下列规定：」
-/
def check_fe71c29d6ed8_56 := review .obligation 8
theorem rule_fe71c29d6ed8_56 (xs : List Item) :
    check_fe71c29d6ed8_56 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fe71c29d6ed8_56 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_56 (List.replicate 8 .yes) = .clear := by decide
example : check_fe71c29d6ed8_56 (List.replicate 8 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_56 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第五十七条　农村集体聚餐的举办者、承办者不得实施下列行为：
（一）采购使用法律法规禁止生产经营的食品、食品添加剂、食品相关产品；
（二）采购使用野生菌等高风险食品原材料；
（三）使用亚硝酸钠、亚硝酸钾等亚硝酸盐，使用非食用物质加工制作食品；
（四）提供无合法来源的散装白酒；
（五）法律、法规规定的其他行为。
分项禁止 · 「农村集体聚餐的举办者、承办者不得实施下列行为：」
-/
def check_fe71c29d6ed8_57 := review .prohibition 5
theorem rule_fe71c29d6ed8_57 (xs : List Item) :
    check_fe71c29d6ed8_57 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_fe71c29d6ed8_57 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_fe71c29d6ed8_57 (List.replicate 5 .no) = .clear := by decide
example : check_fe71c29d6ed8_57 (List.replicate 5 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_57 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第六十二条　网络食品交易第三方平台提供者应当遵守下列规定：
（一）在我省注册登记的网络食品交易第三方平台提供者应当在通信主管部门批准后三十个工作日内，向省人民政府市场监督管理部门备案；在省外注册登记的网络食品交易第三方平台提供者应当在我省提供网络食品交易第三方平台服务之日起三十个工作日内，将其在我省的实际运营机构名称、地址、负责人、联系方式等相关信息向省人民政府市场监督管理部门备案；
（二）建立并执行入网食品生产经营者审查登记、食品安全自查、食品安全违法行为制止及报告、严重违法行为平台服务停止、食品安全投诉举报处理、食品安全事故处置等制度，并在网络平台上公开；
（三）设置网络食品安全管理机构或者指定专职食品安全管理人员，对平台上的食品经营行为及信息进行检查；
（四）对入网食品生产经营者食品生产经营许可证或者食品生产加工小作坊、小餐饮登记证，入网食品添加剂生产企业生产许可证等材料进行审查，如实记录并及时更新；
（五）对入网食用农产品生产经营者、食品添加剂经营者营业执照以及入网交易食用农产品的个人的身份证号码、住址、联系方式等信息进行登记，如实记录并及时更新；
（六）法律、法规规定的其他要求。
分项义务 · 「网络食品交易第三方平台提供者应当遵守下列规定：」
-/
def check_fe71c29d6ed8_62 := review .obligation 6
theorem rule_fe71c29d6ed8_62 (xs : List Item) :
    check_fe71c29d6ed8_62 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fe71c29d6ed8_62 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fe71c29d6ed8_62 (List.replicate 6 .yes) = .clear := by decide
example : check_fe71c29d6ed8_62 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe71c29d6ed8_62 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第二条　本省行政区域内从事食盐生产、采购、运输、存储、销售、储备等活动，适用本条例。
地域和事项 · 「本省行政区域内从事食盐生产、采购、运输、存储、销售、储备等活动，适用本条例。」
-/
def domain_573fc46674df_2 : Domain := ⟨"贵州省", "", "从事食盐生产、采购、运输、存储、销售、储备等活动", false⟩
def check_573fc46674df_2 := route domain_573fc46674df_2
theorem rule_573fc46674df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_573fc46674df_2 p c fact other = .included ↔ territory domain_573fc46674df_2 p c ∧
    fact domain_573fc46674df_2.subject = .yes ∧ (domain_573fc46674df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_573fc46674df_2 p c fact other
example : check_573fc46674df_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_573fc46674df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_573fc46674df_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文
第二条　在本省行政区域内从事高新技术产业以及与高新技术产业相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事高新技术产业以及与高新技术产业相关的活动，适用本条例。」
-/
def domain_bb0aaecca007_2 : Domain := ⟨"贵州省", "", "从事高新技术产业以及与高新技术产业相关的活动", false⟩
def check_bb0aaecca007_2 := route domain_bb0aaecca007_2
theorem rule_bb0aaecca007_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb0aaecca007_2 p c fact other = .included ↔ territory domain_bb0aaecca007_2 p c ∧
    fact domain_bb0aaecca007_2.subject = .yes ∧ (domain_bb0aaecca007_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb0aaecca007_2 p c fact other
example : check_bb0aaecca007_2 "贵州省" "" (fun _ => .yes) .no = .included := by decide
example : check_bb0aaecca007_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb0aaecca007_2 "贵州省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第二十条　高速公路经营者应当建立健全各项规章制度，依法经营，规范收费，提供优质服务。
高速公路经营者及其收费人员在收费活动中不得有下列行为：
（一）擅自设立收费项目、提高收费标准和扩大收费范围；
（二）在车辆通行费以外代收任何其他费用，通行凭证赔偿费用除外；
（三）收费不出具合法有效足额票据；
（四）违规操作收费系统或者擅自减免车辆通行费；
（五）刁难、勒索驾乘人员；
（六）擅离职守，影响车辆正常通行；
（七）其他违反收费规范的行为。
有前款所列第一项、第二项和第三项行为之一的，车辆驾驶人有权拒绝交纳车辆通行费。
分项禁止 · 「高速公路经营者及其收费人员在收费活动中不得有下列行为：」
-/
def check_286b61528f3a_20 := review .prohibition 7
theorem rule_286b61528f3a_20 (xs : List Item) :
    check_286b61528f3a_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_286b61528f3a_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_286b61528f3a_20 (List.replicate 7 .no) = .clear := by decide
example : check_286b61528f3a_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_286b61528f3a_20 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
