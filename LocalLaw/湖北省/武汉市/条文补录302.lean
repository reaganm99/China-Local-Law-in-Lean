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

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文
第五条　街道办事处以辖区内的公共管理、公共服务、公共安全为工作重点，履行下列职责：
（一）统筹落实辖区发展的重大决策，参与社区（村）建设规划、公共服务设施建设规划的编制和实施；
（二）组织、协调开展与居民生活密切相关的公共服务，协助相关部门宣传实施有关法律、法规、规章和政策；
（三）统筹协调辖区内的城市管理、人口管理、住宅小区管理和文明创建等社会管理工作；
（四）指导、支持和帮助辖区内居民委员会、村民委员会等基层群众性自治组织建设，健全自治平台，组织、动员居民（村民）、各类单位和社会组织参与社区（村）建设和治理；
（五）组织、协调辖区内社会治安综合治理工作，化解矛盾纠纷，维护社区平安，向上级人民政府和有关部门及时反映群众的意见、建议和要求；
（六）负责采集辖区内企业信息、服务企业和优化投资环境等经济服务工作；
（七）法律、法规和规章规定的其他职责。
分项义务 · 「街道办事处以辖区内的公共管理、公共服务、公共安全为工作重点，履行下列职责：」
-/
def check_c6903295ebfb_5 := review .obligation 7
theorem rule_c6903295ebfb_5 (xs : List Item) :
    check_c6903295ebfb_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c6903295ebfb_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c6903295ebfb_5 (List.replicate 7 .yes) = .clear := by decide
example : check_c6903295ebfb_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_c6903295ebfb_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文
第九条　申请、举荐见义勇为人员，应当提供下列材料：
（一）申请书或者举荐书；
（二）申请人或者举荐人的身份证明；
（三）见义勇为事实材料。
见义勇为社会组织应当积极协助见义勇为申请人或举荐人提供相关材料，在申请人、举荐人取得相关证明有困难时及时提供帮助。
分项义务 · 「申请、举荐见义勇为人员，应当提供下列材料：」
-/
def check_1de8a7f27c28_9 := review .obligation 3
theorem rule_1de8a7f27c28_9 (xs : List Item) :
    check_1de8a7f27c28_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1de8a7f27c28_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1de8a7f27c28_9 (List.replicate 3 .yes) = .clear := by decide
example : check_1de8a7f27c28_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_1de8a7f27c28_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文
第二条　本条例适用于本市行政区域内轨道交通的规划、建设、运营及有关管理活动。
地域和事项 · 「本条例适用于本市行政区域内轨道交通的规划、建设、运营及有关管理活动。」
-/
def domain_172e9ad8f38b_2 : Domain := ⟨"湖北省", "武汉市", "轨道交通的规划、建设、运营及有关管理活动", false⟩
def check_172e9ad8f38b_2 := route domain_172e9ad8f38b_2
theorem rule_172e9ad8f38b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_172e9ad8f38b_2 p c fact other = .included ↔ territory domain_172e9ad8f38b_2 p c ∧
    fact domain_172e9ad8f38b_2.subject = .yes ∧ (domain_172e9ad8f38b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_172e9ad8f38b_2 p c fact other
example : check_172e9ad8f38b_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_172e9ad8f38b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_172e9ad8f38b_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文
第二条　本条例适用于本市行政区域内遗体的捐献、接受、利用及其管理活动。
地域和事项 · 「本条例适用于本市行政区域内遗体的捐献、接受、利用及其管理活动。」
-/
def domain_40e4c52f193b_2 : Domain := ⟨"湖北省", "武汉市", "遗体的捐献、接受、利用及其管理活动", false⟩
def check_40e4c52f193b_2 := route domain_40e4c52f193b_2
theorem rule_40e4c52f193b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40e4c52f193b_2 p c fact other = .included ↔ territory domain_40e4c52f193b_2 p c ∧
    fact domain_40e4c52f193b_2.subject = .yes ∧ (domain_40e4c52f193b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40e4c52f193b_2 p c fact other
example : check_40e4c52f193b_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_40e4c52f193b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40e4c52f193b_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文
第十条　办理遗体捐献登记手续时应当填写遗体捐献登记表，登记表应当载明下列事项：
（一）捐献人的姓名、性别、年龄、职业、家庭住址、身份证件；
（二）捐献遗体全部或者部分及其用途；
（三）遗体捐献执行人的姓名、联系方式、负责通知遗体捐献接受单位的时限及同意执行的意见；
（四）遗体利用后的处理；
（五）其他事项。
登记人在登记表中未注明可以公开的事项，登记机构、利用单位应予保密。
分项义务 · 「办理遗体捐献登记手续时应当填写遗体捐献登记表，登记表应当载明下列事项：」
-/
def check_40e4c52f193b_10 := review .obligation 5
theorem rule_40e4c52f193b_10 (xs : List Item) :
    check_40e4c52f193b_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_40e4c52f193b_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_40e4c52f193b_10 (List.replicate 5 .yes) = .clear := by decide
example : check_40e4c52f193b_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_40e4c52f193b_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文
第二条　本规定适用于本市行政区域内的防洪管理工作。
地域和事项 · 「本规定适用于本市行政区域内的防洪管理工作。」
-/
def domain_2c2158b685c1_2 : Domain := ⟨"湖北省", "武汉市", "的防洪管理工作", false⟩
def check_2c2158b685c1_2 := route domain_2c2158b685c1_2
theorem rule_2c2158b685c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c2158b685c1_2 p c fact other = .included ↔ territory domain_2c2158b685c1_2 p c ∧
    fact domain_2c2158b685c1_2.subject = .yes ∧ (domain_2c2158b685c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c2158b685c1_2 p c fact other
example : check_2c2158b685c1_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_2c2158b685c1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c2158b685c1_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文
第二条　本条例适用于本市行政区域内的院前医疗急救活动。
本条例所称院前医疗急救，是指对伤病员在送达医院内救治前开展的以现场抢救和转运途中救治、监护为主的急救服务活动。
地域和事项 · 「本条例适用于本市行政区域内的院前医疗急救活动。」
-/
def domain_be3d90d59304_2 : Domain := ⟨"湖北省", "武汉市", "的院前医疗急救活动", false⟩
def check_be3d90d59304_2 := route domain_be3d90d59304_2
theorem rule_be3d90d59304_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be3d90d59304_2 p c fact other = .included ↔ territory domain_be3d90d59304_2 p c ∧
    fact domain_be3d90d59304_2.subject = .yes ∧ (domain_be3d90d59304_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be3d90d59304_2 p c fact other
example : check_be3d90d59304_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_be3d90d59304_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be3d90d59304_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文
第八条　市急救中心应当履行下列职责：
（一）负责全市院前医疗急救的组织、指挥、调度及实施工作；
（二）通过院前医疗急救呼救专用电话二十四小时接受呼救，收集、处理和贮存院前医疗急救信息；
（三）建立、健全院前医疗急救网络的管理、统计报告等制度，保障院前医疗急救网络的正常运作；
（四）组织开展急救知识、技能宣传培训和急救医学科研、学术交流；
（五）接受同级人民政府或者卫生主管部门指派参与重大活动的院前医疗急救保障及突发事件的紧急医疗救援工作；
（六）法律、法规规定的其他职责。
区急救中心在区卫生主管部门领导下，服从市急救中心的行业管理和急救指挥调度，负责本行政区院前医疗急救的组织、协调、调度和指挥工作，检查、督促网络医疗机构执行本规定，并履行前款第二、三、四、五、六项规定职责。
分项义务 · 「市急救中心应当履行下列职责：」
-/
def check_be3d90d59304_8 := review .obligation 6
theorem rule_be3d90d59304_8 (xs : List Item) :
    check_be3d90d59304_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_be3d90d59304_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_be3d90d59304_8 (List.replicate 6 .yes) = .clear := by decide
example : check_be3d90d59304_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_be3d90d59304_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文
第十条　急救站应当履行下列职责：
（一）服从急救中心的指挥、调度，承担院前医疗急救任务；
（二）实行二十四小时应诊制，及时救治急、危、重伤病员；
（三）按照有关规定做好院前医疗急救资料的登记、保管和上报工作；
（四）开展急救知识宣传、急救技能培训等工作；
（五）法律、法规规定的其他职责。
分项义务 · 「急救站应当履行下列职责：」
-/
def check_be3d90d59304_10 := review .obligation 5
theorem rule_be3d90d59304_10 (xs : List Item) :
    check_be3d90d59304_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_be3d90d59304_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_be3d90d59304_10 (List.replicate 5 .yes) = .clear := by decide
example : check_be3d90d59304_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_be3d90d59304_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文
第二条　本市行政区域内非物质文化遗产的保护、传承、利用和发展及相关管理工作，适用本条例。
本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
地域和事项 · 「本市行政区域内非物质文化遗产的保护、传承、利用和发展及相关管理工作，适用本条例。」
-/
def domain_4d444733aee1_2 : Domain := ⟨"湖北省", "武汉市", "非物质文化遗产的保护、传承、利用和发展及相关管理工作", false⟩
def check_4d444733aee1_2 := route domain_4d444733aee1_2
theorem rule_4d444733aee1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d444733aee1_2 p c fact other = .included ↔ territory domain_4d444733aee1_2 p c ∧
    fact domain_4d444733aee1_2.subject = .yes ∧ (domain_4d444733aee1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d444733aee1_2 p c fact other
example : check_4d444733aee1_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_4d444733aee1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d444733aee1_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文
第二条　本条例适用于本市行政区域内预防职务犯罪工作。
本条例所称预防职务犯罪，是指预防国家工作人员贪污贿赂犯罪，国家机关工作人员渎职犯罪、利用职权实施侵犯公民人身权利和民主权利犯罪以及利用职权实施的其他犯罪。
地域和事项 · 「本条例适用于本市行政区域内预防职务犯罪工作。」
-/
def domain_2017ff9a155f_2 : Domain := ⟨"湖北省", "武汉市", "预防职务犯罪工作", false⟩
def check_2017ff9a155f_2 := route domain_2017ff9a155f_2
theorem rule_2017ff9a155f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2017ff9a155f_2 p c fact other = .included ↔ territory domain_2017ff9a155f_2 p c ∧
    fact domain_2017ff9a155f_2.subject = .yes ∧ (domain_2017ff9a155f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2017ff9a155f_2 p c fact other
example : check_2017ff9a155f_2 "湖北省" "武汉市" (fun _ => .yes) .no = .included := by decide
example : check_2017ff9a155f_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2017ff9a155f_2 "湖北省" "武汉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文
第六条　国家机关、国有企业事业单位、人民团体负责本单位、本部门、本系统、本行业的预防职务犯罪工作，履行下列职责：
（一）结合实际制定预防职务犯罪的具体措施，并组织实施；
（二）对所管理的工作人员进行法制、纪律和职业道德教育；
（三）建立并健全人、财、物等管理制度，对易发职务犯罪的岗位和环节加强监督；
（四）严格执行国家工作人员选拔任用规定和有关责任追究制度；
（五）严格执行预算内和预算外资金、行政事业性收费和罚没收入等财经管理制度，实行领导干部经济责任审计制度；
（六）实行政务公开、审务公开、检务公开和厂务公开等公开制度，接受社会监督；
（七）对下级单位的预防职务犯罪工作进行监督、检查；
（八）其他预防职务犯罪职责。
分项义务 · 「国家机关、国有企业事业单位、人民团体负责本单位、本部门、本系统、本行业的预防职务犯罪工作，履行下列职责：」
-/
def check_2017ff9a155f_6 := review .obligation 8
theorem rule_2017ff9a155f_6 (xs : List Item) :
    check_2017ff9a155f_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2017ff9a155f_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2017ff9a155f_6 (List.replicate 8 .yes) = .clear := by decide
example : check_2017ff9a155f_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_2017ff9a155f_6 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
