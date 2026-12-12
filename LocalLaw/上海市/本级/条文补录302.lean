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

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第二十八条　有下列情形之一的，原认定该宗教教职人员身份的宗教团体应当到原备案部门办理注销备案手续：
（一）宗教团体依照法律、法规和本宗教有关规定解除宗教教职人员身份的；
（二）宗教教职人员放弃宗教教职人员身份的；
（三）因其他原因丧失宗教教职人员身份的。
宗教事务部门发现宗教教职人员存在违法行为的，应当建议宗教团体解除其宗教教职人员身份，并按照程序办理注销备案手续。
列举情形之一 · 「有下列情形之一的，原认定该宗教教职人员身份的宗教团体应当到原备案部门办理注销备案手续：」
-/
def check_d24e8c610dab_28 := review .alternative 3
theorem rule_d24e8c610dab_28 (xs : List Item) :
    check_d24e8c610dab_28 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d24e8c610dab_28 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d24e8c610dab_28 (List.replicate 3 .no) = .clear := by decide
example : check_d24e8c610dab_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_d24e8c610dab_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文
第二条　本市行政区域内义务教育的实施及其有关管理活动，适用本办法。
地域和事项 · 「本市行政区域内义务教育的实施及其有关管理活动，适用本办法。」
-/
def domain_3cfef4b3db1f_2 : Domain := ⟨"上海市", "", "义务教育的实施及其有关管理活动", false⟩
def check_3cfef4b3db1f_2 := route domain_3cfef4b3db1f_2
theorem rule_3cfef4b3db1f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3cfef4b3db1f_2 p c fact other = .included ↔ territory domain_3cfef4b3db1f_2 p c ∧
    fact domain_3cfef4b3db1f_2.subject = .yes ∧ (domain_3cfef4b3db1f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3cfef4b3db1f_2 p c fact other
example : check_3cfef4b3db1f_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_3cfef4b3db1f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3cfef4b3db1f_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律、法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律、法规的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律、法规规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_862463fa6200_8 := review .obligation 8
theorem rule_862463fa6200_8 (xs : List Item) :
    check_862463fa6200_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_862463fa6200_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_862463fa6200_8 (List.replicate 8 .yes) = .clear := by decide
example : check_862463fa6200_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_862463fa6200_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文
第六十五条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向市、区人民代表大会常务委员会或者乡、镇人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
市人民代表大会代表暂时停止执行代表职务或者在代表任期内恢复执行代表职务的，市人民代表大会常务委员会应当通知代表本人，并通报代表原选举单位及其所在的代表小组。
区和乡、镇人民代表大会代表暂时停止执行代表职务或者在任期内恢复执行代表职务的，区人民代表大会常务委员会或者乡、镇人民代表大会主席团应当通知代表本人，并通报代表原选区及其所在的代表小组。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向市、区人民代表大会常务委员会或者乡、镇人民代表大会报告：」
-/
def check_862463fa6200_65 := review .alternative 2
theorem rule_862463fa6200_65 (xs : List Item) :
    check_862463fa6200_65 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_862463fa6200_65 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_862463fa6200_65 (List.replicate 2 .no) = .clear := by decide
example : check_862463fa6200_65 (List.replicate 2 .unknown) = .pending := by decide
example : check_862463fa6200_65 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文
第六十七条　代表有下列情形之一的，其代表资格终止：
（一）迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
市、区人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会常务委员会，由本级人民代表大会常务委员会予以公告。
乡、镇人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会，由本级人民代表大会予以公告。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_862463fa6200_67 := review .alternative 7
theorem rule_862463fa6200_67 (xs : List Item) :
    check_862463fa6200_67 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_862463fa6200_67 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_862463fa6200_67 (List.replicate 7 .no) = .clear := by decide
example : check_862463fa6200_67 (List.replicate 7 .unknown) = .pending := by decide
example : check_862463fa6200_67 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文
第七条　农业技术推广应当遵循下列原则：
（一）有利于高产、优质、高效农业的发展；
（二）尊重农业劳动者的意愿；
（三）因地制宜，经过试验、示范；
（四）国家、农村集体经济组织扶持；
（五）实行有关科研单位、学校、推广机构、村级农业服务组织与群众性科技组织、农村专业协会、科技人员、农业劳动者相结合；
（六）讲求农业生产的经济效益、社会效益和生态效益。
分项义务 · 「农业技术推广应当遵循下列原则：」
-/
def check_ddc7d9b8d56c_7 := review .obligation 6
theorem rule_ddc7d9b8d56c_7 (xs : List Item) :
    check_ddc7d9b8d56c_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ddc7d9b8d56c_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ddc7d9b8d56c_7 (List.replicate 6 .yes) = .clear := by decide
example : check_ddc7d9b8d56c_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_ddc7d9b8d56c_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文
第二条　本市行政区域内农民专业合作社的设立、运行以及相关的扶持、管理等活动，适用本办法。
本办法所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
地域和事项 · 「本市行政区域内农民专业合作社的设立、运行以及相关的扶持、管理等活动，适用本办法。」
-/
def domain_e04cbaf9dbe2_2 : Domain := ⟨"上海市", "", "农民专业合作社的设立、运行以及相关的扶持、管理等活动", false⟩
def check_e04cbaf9dbe2_2 := route domain_e04cbaf9dbe2_2
theorem rule_e04cbaf9dbe2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e04cbaf9dbe2_2 p c fact other = .included ↔ territory domain_e04cbaf9dbe2_2 p c ∧
    fact domain_e04cbaf9dbe2_2.subject = .yes ∧ (domain_e04cbaf9dbe2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e04cbaf9dbe2_2 p c fact other
example : check_e04cbaf9dbe2_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_e04cbaf9dbe2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e04cbaf9dbe2_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文
第二条　本市行政区域内反恐怖主义安全防范、情报信息、应对处置等工作，适用本办法。
地域和事项 · 「本市行政区域内反恐怖主义安全防范、情报信息、应对处置等工作，适用本办法。」
-/
def domain_aad980fae7a9_2 : Domain := ⟨"上海市", "", "反恐怖主义安全防范、情报信息、应对处置等工作", false⟩
def check_aad980fae7a9_2 := route domain_aad980fae7a9_2
theorem rule_aad980fae7a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aad980fae7a9_2 p c fact other = .included ↔ territory domain_aad980fae7a9_2 p c ∧
    fact domain_aad980fae7a9_2.subject = .yes ∧ (domain_aad980fae7a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aad980fae7a9_2 p c fact other
example : check_aad980fae7a9_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_aad980fae7a9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aad980fae7a9_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文
第二条　本市行政区域内国家通用语言文字的使用及其管理和监督，适用本办法。
地域和事项 · 「本市行政区域内国家通用语言文字的使用及其管理和监督，适用本办法。」
-/
def domain_073535fbf1cb_2 : Domain := ⟨"上海市", "", "国家通用语言文字的使用及其管理和监督", false⟩
def check_073535fbf1cb_2 := route domain_073535fbf1cb_2
theorem rule_073535fbf1cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_073535fbf1cb_2 p c fact other = .included ↔ territory domain_073535fbf1cb_2 p c ∧
    fact domain_073535fbf1cb_2.subject = .yes ∧ (domain_073535fbf1cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_073535fbf1cb_2 p c fact other
example : check_073535fbf1cb_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_073535fbf1cb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_073535fbf1cb_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第十条　村民委员会应当履行下列职责：
（一）宣传和贯彻宪法、法律、法规和国家政策，建立健全村民开展自治活动的各项制度，教育和督促村民履行法律、法规规定的义务、遵守村民自治章程和村规民约，维护村民的合法权益；
（二）召集村民会议、村民代表会议，执行村民会议、村民代表会议的决定；
（三）编制并实施本村发展规划和年度计划，发展文化教育，普及科技知识，促进男女平等，做好计划生育工作，调解矛盾纠纷；
（四）办理本村的公共事务和公益事业，动员和组织村民、驻村企业事业单位、非本村户籍居民等参与农村社区建设，支持服务性、公益性、互助性社会组织依法开展活动；
（五）教育引导村民、非本村户籍居民增进团结、互相尊重、互相帮助，开展多种形式的社会主义精神文明建设活动；
（六）做好本村财务管理工作，建立预算、决算制度，实现收支平衡；
（七）协助人民政府做好本村社区公共服务、公共管理、公共安全等有关工作；
（八）向人民政府反映村民的意见、要求和提出建议；
（九）法律、法规规定应当由村民委员会履行的其他职责。
突发事件发生时，村民委员会应当按照所在地人民政府的决定和要求，组织、动员村民，开展自救和互救，配合人民政府开展突发事件应对工作。
区人民政府应当建立行政事务委托村民委员会的准入、退出制度，编制村民委员会依法协助行政事务清单。
分项义务 · 「村民委员会应当履行下列职责：」
-/
def check_0fb7a48fcc14_10 := review .obligation 9
theorem rule_0fb7a48fcc14_10 (xs : List Item) :
    check_0fb7a48fcc14_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0fb7a48fcc14_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0fb7a48fcc14_10 (List.replicate 9 .yes) = .clear := by decide
example : check_0fb7a48fcc14_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_0fb7a48fcc14_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第二十八条　村民委员会及其成员有下列行为之一的，村民和村务监督委员会有权向乡、镇人民政府或者区人民政府及其有关部门反映：
（一）不及时公布应当公布的事项或者公布的事项不真实的；
（二）无正当理由不执行村民会议或者村民代表会议的决定的；
（三）对应当由村民会议或者村民代表会议决定的事项擅自作出决定或者处理的；
（四）对村民、村务监督委员会成员打击报复的。
乡、镇人民政府或者区人民政府及其有关部门对村民和村务监督委员会反映的前款所列行为，应当负责调查核实。查证属实的，应当责令公布或者改正；发现违法行为的，应当依法追究有关人员的责任。
列举情形之一 · 「村民委员会及其成员有下列行为之一的，村民和村务监督委员会有权向乡、镇人民政府或者区人民政府及其有关部门反映：」
-/
def check_0fb7a48fcc14_28 := review .alternative 4
theorem rule_0fb7a48fcc14_28 (xs : List Item) :
    check_0fb7a48fcc14_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0fb7a48fcc14_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0fb7a48fcc14_28 (List.replicate 4 .no) = .clear := by decide
example : check_0fb7a48fcc14_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_0fb7a48fcc14_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文
第四条　市和区人民政府是突发事件应对工作的行政领导机关，履行下列职责：
（一）将突发事件应急体系建设规划纳入国民经济和社会发展规划，保障突发事件应对工作所需的经费；
（二）统一领导本行政区域内突发事件应对工作，发布应对突发事件的命令、决定；
（三）建立和完善突发事件应对工作责任制，加强监督检查和评估考核；
（四）其他依法应当履行的职责。
分项义务 · 「市和区人民政府是突发事件应对工作的行政领导机关，履行下列职责：」
-/
def check_65cd11a7a5ee_4 := review .obligation 4
theorem rule_65cd11a7a5ee_4 (xs : List Item) :
    check_65cd11a7a5ee_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65cd11a7a5ee_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65cd11a7a5ee_4 (List.replicate 4 .yes) = .clear := by decide
example : check_65cd11a7a5ee_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_65cd11a7a5ee_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文
第四十五条　行政机关及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正，并根据情节对直接负责的主管人员和其他直接责任人员依法给予警告、记过等处分：
（一）未按照规定公布突发事件相关信息的；
（二）未按照规定履行应急联动处置职责的；
（三）不服从现场指挥长的指挥、调度的；
（四）未按照规定对超出其处置能力范围的突发事件紧急求助信息进行登记转送的；
（五）违反规定程序实施突发事件应急征用的。
列举情形之一 · 「行政机关及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正，并根据情节对直接负责的主管人员和其他直接责任人员依法给予警告、记过等处分：」
-/
def check_65cd11a7a5ee_45 := review .alternative 5
theorem rule_65cd11a7a5ee_45 (xs : List Item) :
    check_65cd11a7a5ee_45 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_65cd11a7a5ee_45 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_65cd11a7a5ee_45 (List.replicate 5 .no) = .clear := by decide
example : check_65cd11a7a5ee_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_65cd11a7a5ee_45 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文
第二条　本市行政区域内邮政设施的规划和建设、邮政服务、快递业务经营以及相关监督管理活动，适用本办法。
地域和事项 · 「本市行政区域内邮政设施的规划和建设、邮政服务、快递业务经营以及相关监督管理活动，适用本办法。」
-/
def domain_363926a23f66_2 : Domain := ⟨"上海市", "", "邮政设施的规划和建设、邮政服务、快递业务经营以及相关监督管理活动", false⟩
def check_363926a23f66_2 := route domain_363926a23f66_2
theorem rule_363926a23f66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_363926a23f66_2 p c fact other = .included ↔ territory domain_363926a23f66_2 p c ∧
    fact domain_363926a23f66_2.subject = .yes ∧ (domain_363926a23f66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_363926a23f66_2 p c fact other
example : check_363926a23f66_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_363926a23f66_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_363926a23f66_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文
第二条　在本市行政区域内从事防震减灾活动，适用本办法。
地域和事项 · 「在本市行政区域内从事防震减灾活动，适用本办法。」
-/
def domain_5883591698f6_2 : Domain := ⟨"上海市", "", "从事防震减灾活动", false⟩
def check_5883591698f6_2 := route domain_5883591698f6_2
theorem rule_5883591698f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5883591698f6_2 p c fact other = .included ↔ territory domain_5883591698f6_2 p c ∧
    fact domain_5883591698f6_2.subject = .yes ∧ (domain_5883591698f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5883591698f6_2 p c fact other
example : check_5883591698f6_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_5883591698f6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5883591698f6_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文
第十一条　审计机关对本级预算执行情况和其他财政收支情况进行审计，应当包括下列事项：
（一）财政部门具体组织本级预算执行情况；
（二）预算收入征收部门征收预算收入情况；
（三）各部门（含直属单位）预算执行情况；
（四）基本建设支出预算执行情况；
（五）财政专项资金预算执行情况；
（六）政府性基金预算执行情况；
（七）国有资本经营预算执行情况；
（八）社会保险基金预算执行情况；
（九）政府举借债务筹措的资金等其他财政收支情况。
分项义务 · 「审计机关对本级预算执行情况和其他财政收支情况进行审计，应当包括下列事项：」
-/
def check_6bc15019d46f_11 := review .obligation 9
theorem rule_6bc15019d46f_11 (xs : List Item) :
    check_6bc15019d46f_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6bc15019d46f_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6bc15019d46f_11 (List.replicate 9 .yes) = .clear := by decide
example : check_6bc15019d46f_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_6bc15019d46f_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文
第二条　本市行政区域内，开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作，适用本条例。
本条例所称的家政服务，是指以家庭为服务对象，进入家庭成员住所，提供保洁、烹饪、生活照护等各类满足家庭日常生活需求的有偿服务活动。
地域和事项 · 「本市行政区域内，开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作，适用本条例。」
-/
def domain_473182527b7b_2 : Domain := ⟨"上海市", "", "，开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作", false⟩
def check_473182527b7b_2 := route domain_473182527b7b_2
theorem rule_473182527b7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_473182527b7b_2 p c fact other = .included ↔ territory domain_473182527b7b_2 p c ∧
    fact domain_473182527b7b_2.subject = .yes ∧ (domain_473182527b7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_473182527b7b_2 p c fact other
example : check_473182527b7b_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_473182527b7b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_473182527b7b_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文
第二条　本市行政区域内就业促进相关服务与管理活动，适用本条例。
地域和事项 · 「本市行政区域内就业促进相关服务与管理活动，适用本条例。」
-/
def domain_cec54cbf2876_2 : Domain := ⟨"上海市", "", "就业促进相关服务与管理活动", false⟩
def check_cec54cbf2876_2 := route domain_cec54cbf2876_2
theorem rule_cec54cbf2876_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cec54cbf2876_2 p c fact other = .included ↔ territory domain_cec54cbf2876_2 p c ∧
    fact domain_cec54cbf2876_2.subject = .yes ∧ (domain_cec54cbf2876_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cec54cbf2876_2 p c fact other
example : check_cec54cbf2876_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_cec54cbf2876_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cec54cbf2876_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文
第二条　本市行政区域内居民委员会组织运行、履行自治职能、协助相关工作及保障机制等，适用本条例。
地域和事项 · 「本市行政区域内居民委员会组织运行、履行自治职能、协助相关工作及保障机制等，适用本条例。」
-/
def domain_142b5a1330fc_2 : Domain := ⟨"上海市", "", "居民委员会组织运行、履行自治职能、协助相关工作及保障机制等", false⟩
def check_142b5a1330fc_2 := route domain_142b5a1330fc_2
theorem rule_142b5a1330fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_142b5a1330fc_2 p c fact other = .included ↔ territory domain_142b5a1330fc_2 p c ∧
    fact domain_142b5a1330fc_2.subject = .yes ∧ (domain_142b5a1330fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_142b5a1330fc_2 p c fact other
example : check_142b5a1330fc_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_142b5a1330fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_142b5a1330fc_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二条　本市行政区域内市容环境卫生管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内市容环境卫生管理及其相关活动，适用本条例。」
-/
def domain_99d08ad3a950_2 : Domain := ⟨"上海市", "", "市容环境卫生管理及其相关活动", false⟩
def check_99d08ad3a950_2 := route domain_99d08ad3a950_2
theorem rule_99d08ad3a950_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99d08ad3a950_2 p c fact other = .included ↔ territory domain_99d08ad3a950_2 p c ∧
    fact domain_99d08ad3a950_2.subject = .yes ∧ (domain_99d08ad3a950_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99d08ad3a950_2 p c fact other
example : check_99d08ad3a950_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_99d08ad3a950_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99d08ad3a950_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文
第二条　本条例适用于本市行政区域内市民体育健身活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内市民体育健身活动及其管理。」
-/
def domain_35b03af98b37_2 : Domain := ⟨"上海市", "", "市民体育健身活动及其管理", false⟩
def check_35b03af98b37_2 := route domain_35b03af98b37_2
theorem rule_35b03af98b37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_35b03af98b37_2 p c fact other = .included ↔ territory domain_35b03af98b37_2 p c ∧
    fact domain_35b03af98b37_2.subject = .yes ∧ (domain_35b03af98b37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_35b03af98b37_2 p c fact other
example : check_35b03af98b37_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_35b03af98b37_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_35b03af98b37_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第二条　在本市行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本条例。
地域和事项 · 「在本市行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本条例。」
-/
def domain_0520e5e1d2ae_2 : Domain := ⟨"上海市", "", "从事建筑市场活动，实施建筑市场监督管理", false⟩
def check_0520e5e1d2ae_2 := route domain_0520e5e1d2ae_2
theorem rule_0520e5e1d2ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0520e5e1d2ae_2 p c fact other = .included ↔ territory domain_0520e5e1d2ae_2 p c ∧
    fact domain_0520e5e1d2ae_2.subject = .yes ∧ (domain_0520e5e1d2ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0520e5e1d2ae_2 p c fact other
example : check_0520e5e1d2ae_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0520e5e1d2ae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0520e5e1d2ae_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第十六条　工程总承包、勘察、设计、施工的发包应当具备下列条件：
（一）发包单位为依法成立的法人或者其他组织；
（二）有满足发包所需的资料或者文件；
（三）建设资金来源已经落实。
政府投资的建设工程的施工发包应当具有施工图设计文件。但是，建设工程技术特别复杂或者需要使用新技术、新工艺，经市建设行政管理部门审核同意的除外。
分项义务 · 「工程总承包、勘察、设计、施工的发包应当具备下列条件：」
-/
def check_0520e5e1d2ae_16 := review .obligation 3
theorem rule_0520e5e1d2ae_16 (xs : List Item) :
    check_0520e5e1d2ae_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0520e5e1d2ae_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0520e5e1d2ae_16 (List.replicate 3 .yes) = .clear := by decide
example : check_0520e5e1d2ae_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_0520e5e1d2ae_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文
第二条　本条例适用于本市行政区域内建设工程材料的生产、销售、使用及其监督管理和新型建设工程材料的推广应用管理。
前款所称建设工程材料，是指用于建设工程的钢材、水泥、黄沙、石子、商品混凝土、预制混凝土构件、墙体材料和管道、门窗、防水材料等结构性材料和功能性材料。
地域和事项 · 「本条例适用于本市行政区域内建设工程材料的生产、销售、使用及其监督管理和新型建设工程材料的推广应用管理。」
-/
def domain_c911e051243c_2 : Domain := ⟨"上海市", "", "建设工程材料的生产、销售、使用及其监督管理和新型建设工程材料的推广应用管理", false⟩
def check_c911e051243c_2 := route domain_c911e051243c_2
theorem rule_c911e051243c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c911e051243c_2 p c fact other = .included ↔ territory domain_c911e051243c_2 p c ∧
    fact domain_c911e051243c_2.subject = .yes ∧ (domain_c911e051243c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c911e051243c_2 p c fact other
example : check_c911e051243c_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_c911e051243c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c911e051243c_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第二条　本市行政区域内建设工程的新建、扩建、改建和既有建筑物、构筑物的拆除、修缮，以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内建设工程的新建、扩建、改建和既有建筑物、构筑物的拆除、修缮，以及相关监督管理活动，适用本条例。」
-/
def domain_d7062fcb715b_2 : Domain := ⟨"上海市", "", "建设工程的新建、扩建、改建和既有建筑物、构筑物的拆除、修缮，以及相关监督管理活动", false⟩
def check_d7062fcb715b_2 := route domain_d7062fcb715b_2
theorem rule_d7062fcb715b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d7062fcb715b_2 p c fact other = .included ↔ territory domain_d7062fcb715b_2 p c ∧
    fact domain_d7062fcb715b_2.subject = .yes ∧ (domain_d7062fcb715b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d7062fcb715b_2 p c fact other
example : check_d7062fcb715b_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_d7062fcb715b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d7062fcb715b_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文
第二条　本条例适用于本市行政区域内的国家机关、社会团体、企业（包括外商投资企业、私营企业，下同）、事业单位、基层群众性自治组织、个体工商户和公民。
地域和事项 · 「本条例适用于本市行政区域内的国家机关、社会团体、企业（包括外商投资企业、私营企业，下同）、事业单位、基层群众性自治组织、个体工商户和公民。」
-/
def domain_881baf7c18cf_2 : Domain := ⟨"上海市", "", "的国家机关、社会团体、企业（包括外商投资企业、私营企业，下同）、事业单位、基层群众性自治组织、个体工商户和公民", false⟩
def check_881baf7c18cf_2 := route domain_881baf7c18cf_2
theorem rule_881baf7c18cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_881baf7c18cf_2 p c fact other = .included ↔ territory domain_881baf7c18cf_2 p c ∧
    fact domain_881baf7c18cf_2.subject = .yes ∧ (domain_881baf7c18cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_881baf7c18cf_2 p c fact other
example : check_881baf7c18cf_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_881baf7c18cf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_881baf7c18cf_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文
第十五条　志愿者应当履行下列义务：
（一）接受志愿服务组织的指导和安排，履行志愿服务承诺，完成相应的任务；
（二）尊重志愿服务对象的意愿和人格、隐私等权利；
（三）保守在志愿服务活动中获悉的依法受保护的秘密；
（四）不得利用志愿者身份从事与志愿服务活动宗旨、目的不符的行为；
（五）不能继续从事志愿服务活动时，及时告知志愿服务组织。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_bfa4b7a34e12_15 := review .obligation 5
theorem rule_bfa4b7a34e12_15 (xs : List Item) :
    check_bfa4b7a34e12_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bfa4b7a34e12_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bfa4b7a34e12_15 (List.replicate 5 .yes) = .clear := by decide
example : check_bfa4b7a34e12_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_bfa4b7a34e12_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文
第二条　本市行政区域内的院前急救医疗服务、院内急救医疗服务以及社会急救等活动及其管理，适用本条例。
地域和事项 · 「本市行政区域内的院前急救医疗服务、院内急救医疗服务以及社会急救等活动及其管理，适用本条例。」
-/
def domain_28c4a859cadc_2 : Domain := ⟨"上海市", "", "的院前急救医疗服务、院内急救医疗服务以及社会急救等活动及其管理", false⟩
def check_28c4a859cadc_2 := route domain_28c4a859cadc_2
theorem rule_28c4a859cadc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28c4a859cadc_2 p c fact other = .included ↔ territory domain_28c4a859cadc_2 p c ∧
    fact domain_28c4a859cadc_2.subject = .yes ∧ (domain_28c4a859cadc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28c4a859cadc_2 p c fact other
example : check_28c4a859cadc_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_28c4a859cadc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28c4a859cadc_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文
第二十三条　慈善组织开展公开募捐，应当遵守下列规定：
（一）按照本组织章程载明的宗旨和业务范围，确定明确的募捐目的和募集财产使用计划；
（二）履行必要的内部决策程序；
（三）使用本组织账户，不得使用个人和其他组织的账户；
（四）建立公开募捐信息档案，妥善保管、方便查阅；
（五）法律、法规、规章的其他规定。
分项义务 · 「慈善组织开展公开募捐，应当遵守下列规定：」
-/
def check_c72788648042_23 := review .obligation 5
theorem rule_c72788648042_23 (xs : List Item) :
    check_c72788648042_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c72788648042_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c72788648042_23 (List.replicate 5 .yes) = .clear := by decide
example : check_c72788648042_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_c72788648042_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文
第二条　本市行政区域内推进科技创新中心建设的相关工作，适用本条例。
地域和事项 · 「本市行政区域内推进科技创新中心建设的相关工作，适用本条例。」
-/
def domain_4201e9beaee2_2 : Domain := ⟨"上海市", "", "推进科技创新中心建设的相关工作", false⟩
def check_4201e9beaee2_2 := route domain_4201e9beaee2_2
theorem rule_4201e9beaee2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4201e9beaee2_2 p c fact other = .included ↔ territory domain_4201e9beaee2_2 p c ∧
    fact domain_4201e9beaee2_2.subject = .yes ∧ (domain_4201e9beaee2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4201e9beaee2_2 p c fact other
example : check_4201e9beaee2_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_4201e9beaee2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4201e9beaee2_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文
第四十一条　有下列行为之一的，由上级机关或者主管部门责令改正：
（一）违反本条例第十五条、第十六条规定，擅自将文物保护单位、文物保护点降级、撤销的；
（二）违反本条例第三十八条第二款规定，博物馆、纪念馆及其他文物收藏单位未按规定向社会公告服务项目和开放时间的。
列举情形之一 · 「有下列行为之一的，由上级机关或者主管部门责令改正：」
-/
def check_016c7267f7f9_41 := review .alternative 2
theorem rule_016c7267f7f9_41 (xs : List Item) :
    check_016c7267f7f9_41 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_016c7267f7f9_41 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_016c7267f7f9_41 (List.replicate 2 .no) = .clear := by decide
example : check_016c7267f7f9_41 (List.replicate 2 .unknown) = .pending := by decide
example : check_016c7267f7f9_41 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第四十九条　本市旅行社委托其他旅行社代理销售包价旅游产品，或者接受其他旅行社的委托代理销售包价旅游产品，应当遵守下列规范：
（一）签订委托代理合同，就委托代理销售包价旅游产品事项的内容、形式、代理费及其支付、双方的权利和义务、违约责任、投诉受理机制、应急处置程序等作出约定；
（二）按照本市有关规定向其工商注册地的区旅游行政管理部门办理委托代理合同备案；
（三）向旅游者明示委托代理关系，并按照国家和本市有关规定向旅游者做好有关事项的提示、告知；
（四）代理社与旅游者订立包价旅游合同、收取旅游费用的，应当使用委托社的合同和印章，出具委托社的发票，并在包价旅游合同中载明委托社和代理社的基本信息。
分项义务 · 「本市旅行社委托其他旅行社代理销售包价旅游产品，或者接受其他旅行社的委托代理销售包价旅游产品，应当遵守下列规范：」
-/
def check_e522a675232f_49 := review .obligation 4
theorem rule_e522a675232f_49 (xs : List Item) :
    check_e522a675232f_49 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e522a675232f_49 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e522a675232f_49 (List.replicate 4 .yes) = .clear := by decide
example : check_e522a675232f_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_e522a675232f_49 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第五十五条　参加导游资格考试成绩合格，方可取得导游资格证书。取得导游资格证书的人员，经与旅行社、景区（点）订立劳动合同或者在本市旅游行业组织注册，可以申请取得相应的导游证。导游人员为旅游者提供导游服务，应当遵守法律、法规和职业道德。
旅行社或者景区（点）临时聘用导游人员为旅游者提供服务的，应当与导游人员签订书面合同，约定双方的权利义务。
导游人员有下列情形之一的，旅行社和景区（点）不得安排其为旅游者提供服务：
（一）无民事行为能力或者限制民事行为能力的；
（二）患有传染性疾病的；
（三）法律、法规、规章规定的其他情形。
旅游行业组织应当加强对导游人员的诚信教育，建立对导游人员服务的评价机制。
市旅游行政管理部门应当将导游人员的基本信息、奖惩记录等纳入信用档案。
列举情形之一 · 「导游人员有下列情形之一的，旅行社和景区（点）不得安排其为旅游者提供服务：」
-/
def check_e522a675232f_55 := review .alternative 3
theorem rule_e522a675232f_55 (xs : List Item) :
    check_e522a675232f_55 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e522a675232f_55 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e522a675232f_55 (List.replicate 3 .no) = .clear := by decide
example : check_e522a675232f_55 (List.replicate 3 .unknown) = .pending := by decide
example : check_e522a675232f_55 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文
第二条　本市行政区域内的无废城市建设活动，适用本条例。
本条例所称的无废城市，是指以创新、协调、绿色、开放、共享的新发展理念为引领，持续推进固体废物源头减量和资源化利用，最大程度减少固体废物处置量，将固体废物环境影响降至最低，实现绿色低碳发展的城市发展模式。
地域和事项 · 「本市行政区域内的无废城市建设活动，适用本条例。」
-/
def domain_041a6a6c507b_2 : Domain := ⟨"上海市", "", "的无废城市建设活动", false⟩
def check_041a6a6c507b_2 := route domain_041a6a6c507b_2
theorem rule_041a6a6c507b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_041a6a6c507b_2 p c fact other = .included ↔ territory domain_041a6a6c507b_2 p c ∧
    fact domain_041a6a6c507b_2.subject = .yes ∧ (domain_041a6a6c507b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_041a6a6c507b_2 p c fact other
example : check_041a6a6c507b_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_041a6a6c507b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_041a6a6c507b_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文
第二条　本条例适用于本市行政区域内的无障碍设施建设与维护、信息交流、社会服务以及相关社会共治、监督管理等无障碍环境建设活动。
本条例所称无障碍环境建设，是指为有无障碍需求的社会成员自主安全地出入建筑物以及使用其附属设施、通行道路、搭乘公共交通运输工具，获取、使用和交流信息，获得社会服务等提供便利和条件所进行的相关活动。
本条例所称有无障碍需求的社会成员，是指因残疾、年老、年幼、生育、疾病、意外伤害、负重等原因，致使身体功能永久或者短暂地丧失或者缺乏，面临行动、感知或者表达障碍的人员及其同行的陪护人员。
地域和事项 · 「本条例适用于本市行政区域内的无障碍设施建设与维护、信息交流、社会服务以及相关社会共治、监督管理等无障碍环境建设活动。」
-/
def domain_8ffd735b1987_2 : Domain := ⟨"上海市", "", "的无障碍设施建设与维护、信息交流、社会服务以及相关社会共治、监督管理等无障碍环境建设活动", false⟩
def check_8ffd735b1987_2 := route domain_8ffd735b1987_2
theorem rule_8ffd735b1987_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ffd735b1987_2 p c fact other = .included ↔ territory domain_8ffd735b1987_2 p c ∧
    fact domain_8ffd735b1987_2.subject = .yes ∧ (domain_8ffd735b1987_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ffd735b1987_2 p c fact other
example : check_8ffd735b1987_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_8ffd735b1987_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ffd735b1987_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第六条　村民委员会换届选举期间，乡、镇人民政府成立选举工作指导小组，具体指导、帮助村民选举委员会工作，履行下列职责：
（一）制定本乡、镇村民委员会的换届选举工作计划，确定选举日程；
（二）宣传村民委员会选举的有关法律、法规；
（三）组织培训选举工作人员；
（四）受理有关选举工作的举报和来信来访；
（五）承办换届选举工作的其他事项。
分项义务 · 「村民委员会换届选举期间，乡、镇人民政府成立选举工作指导小组，具体指导、帮助村民选举委员会工作，履行下列职责：」
-/
def check_c9dfe2428413_6 := review .obligation 5
theorem rule_c9dfe2428413_6 (xs : List Item) :
    check_c9dfe2428413_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c9dfe2428413_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c9dfe2428413_6 (List.replicate 5 .yes) = .clear := by decide
example : check_c9dfe2428413_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_c9dfe2428413_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第八条　村民选举委员会履行下列职责：
（一）依法拟订选举工作方案，提请村民会议或者村民代表会议讨论通过；
（二）开展选举的宣传、发动工作；
（三）拟定和培训选举工作人员；
（四）公布选举日、投票地点和时间；
（五）组织村民登记，审查村民的选举资格，并公布登记参加选举的村民名单；
（六）组织登记参加选举的村民提名村民委员会成员候选人并公布候选人名单，或者组织登记参加选举的村民直接投票选举村民委员会成员；
（七）主持投票选举，公布选举结果，并报乡、镇人民政府备案；
（八）受理有关选举工作的群众来信来访；
（九）总结选举工作，整理、建立选举工作档案；
（十）主持村民委员会工作移交；
（十一）办理选举工作中的其他事项。
村民选举委员会履行职责的期限，自组成之日起至上一届村民委员会与新一届村民委员会完成工作移交之日止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_c9dfe2428413_8 := review .obligation 11
theorem rule_c9dfe2428413_8 (xs : List Item) :
    check_c9dfe2428413_8 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_c9dfe2428413_8 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_c9dfe2428413_8 (List.replicate 11 .yes) = .clear := by decide
example : check_c9dfe2428413_8 (List.replicate 11 .unknown) = .pending := by decide
example : check_c9dfe2428413_8 (List.replicate 10 .no) = .wrongCount := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第二十六条　村民委员会成员有下列情形之一的，其职务自行终止：
（一）死亡；
（二）丧失行为能力；
（三）被判处刑罚；
（四）经民主评议连续两次不称职。
村民委员会成员职务自行终止的，由村民委员会召集村民会议或者村民代表会议宣布，并报乡、镇人民政府备案。村民委员会不召集村民会议或者村民代表会议宣布的，由村务监督机构召集村民会议或者村民代表会议宣布，并报乡、镇人民政府备案。
列举情形之一 · 「村民委员会成员有下列情形之一的，其职务自行终止：」
-/
def check_c9dfe2428413_26 := review .alternative 4
theorem rule_c9dfe2428413_26 (xs : List Item) :
    check_c9dfe2428413_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c9dfe2428413_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c9dfe2428413_26 (List.replicate 4 .no) = .clear := by decide
example : check_c9dfe2428413_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_c9dfe2428413_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文
第二条　在本市行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_d5645e67f5b6_2 : Domain := ⟨"上海市", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_d5645e67f5b6_2 := route domain_d5645e67f5b6_2
theorem rule_d5645e67f5b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5645e67f5b6_2 p c fact other = .included ↔ territory domain_d5645e67f5b6_2 p c ∧
    fact domain_d5645e67f5b6_2.subject = .yes ∧ (domain_d5645e67f5b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5645e67f5b6_2 p c fact other
example : check_d5645e67f5b6_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_d5645e67f5b6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5645e67f5b6_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文
第九条　市档案主管部门主管全市档案工作，负责本市档案事业的统筹规划和组织协调。
市、区档案主管部门对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导，依法履行下列职责：
（一）制定本行政区域内的档案事业发展规划和档案工作制度规范，并组织实施；
（二）组织、指导本行政区域内档案理论与科学技术研究、档案宣传教育、档案工作人员培训；
（三）组织、指导本行政区域内的档案信息化建设；
（四）开展监督检查活动，查处档案违法行为；
（五）法律、法规规定的其他职责。
分项义务 · 「市、区档案主管部门对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导，依法履行下列职责：」
-/
def check_d5645e67f5b6_9 := review .obligation 5
theorem rule_d5645e67f5b6_9 (xs : List Item) :
    check_d5645e67f5b6_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d5645e67f5b6_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d5645e67f5b6_9 (List.replicate 5 .yes) = .clear := by decide
example : check_d5645e67f5b6_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_d5645e67f5b6_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第十八条　检验检测机构和人员不得从事下列行为：
（一）伪造、变造检验检测数据、结果，或者以其他方式出具虚假检验检测数据、结果；
（二）伪造、变造检验检测机构印章、资质许可标志或者检验检测人员签字；
（三）推销、监制被检对象或者其他与检验检测活动有利益关联的产品、服务；
（四）其他影响检验检测数据、结果的真实、准确、完整的行为。
分项禁止 · 「检验检测机构和人员不得从事下列行为：」
-/
def check_7efc45a17005_18 := review .prohibition 4
theorem rule_7efc45a17005_18 (xs : List Item) :
    check_7efc45a17005_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_7efc45a17005_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_7efc45a17005_18 (List.replicate 4 .no) = .clear := by decide
example : check_7efc45a17005_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_7efc45a17005_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文
第二条　本条例适用于本市行政区域内母婴保健活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内母婴保健活动及其管理。」
-/
def domain_014077948906_2 : Domain := ⟨"上海市", "", "母婴保健活动及其管理", false⟩
def check_014077948906_2 := route domain_014077948906_2
theorem rule_014077948906_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_014077948906_2 p c fact other = .included ↔ territory domain_014077948906_2 p c ∧
    fact domain_014077948906_2.subject = .yes ∧ (domain_014077948906_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_014077948906_2 p c fact other
example : check_014077948906_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_014077948906_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_014077948906_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文
第三条　本条例适用于本市行政区域内对空袭、火灾、水灾、地震灾害和其他灾害，灾害性的化学事故、放射性污染事故、交通事故、建筑物与构筑物倒塌和其他灾害性事故的预防、应急救援及其相关的管理工作。
地域和事项 · 「本条例适用于本市行政区域内对空袭、火灾、水灾、地震灾害和其他灾害，灾害性的化学事故、放射性污染事故、交通事故、建筑物与构筑物倒塌和其他灾害性事故的预防、应急救援及其相关的管理工作。」
-/
def domain_aca421d320bd_3 : Domain := ⟨"上海市", "", "对空袭、火灾、水灾、地震灾害和其他灾害，灾害性的化学事故、放射性污染事故、交通事故、建筑物与构筑物倒塌和其他灾害性事故的预防、应急救援及其相关的管理工作", false⟩
def check_aca421d320bd_3 := route domain_aca421d320bd_3
theorem rule_aca421d320bd_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aca421d320bd_3 p c fact other = .included ↔ territory domain_aca421d320bd_3 p c ∧
    fact domain_aca421d320bd_3.subject = .yes ∧ (domain_aca421d320bd_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_aca421d320bd_3 p c fact other
example : check_aca421d320bd_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_aca421d320bd_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aca421d320bd_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文
第二条　本市行政区域内的气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究、公共气象数据开放应用以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内的气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究、公共气象数据开放应用以及相关管理活动，适用本条例。」
-/
def domain_3d1bc764b829_2 : Domain := ⟨"上海市", "", "的气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究、公共气象数据开放应用以及相关管理活动", false⟩
def check_3d1bc764b829_2 := route domain_3d1bc764b829_2
theorem rule_3d1bc764b829_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d1bc764b829_2 p c fact other = .included ↔ territory domain_3d1bc764b829_2 p c ∧
    fact domain_3d1bc764b829_2.subject = .yes ∧ (domain_3d1bc764b829_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d1bc764b829_2 p c fact other
example : check_3d1bc764b829_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_3d1bc764b829_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d1bc764b829_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文
第九条　设立水路运输服务企业，应当具备下列条件：
（一）有相应的组织机构和专业人员；
（二）有固定的经营场所和必要的营业设施；
（三）有与经营范围相适应的注册资金。
开设水路运输服务个体工商户的条件，按照国家规定办理。
分项义务 · 「设立水路运输服务企业，应当具备下列条件：」
-/
def check_8e8be50d9280_9 := review .obligation 3
theorem rule_8e8be50d9280_9 (xs : List Item) :
    check_8e8be50d9280_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8e8be50d9280_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8e8be50d9280_9 (List.replicate 3 .yes) = .clear := by decide
example : check_8e8be50d9280_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_8e8be50d9280_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文
第二条　本市行政区域内的法律援助以及相关管理工作，适用本规定。
地域和事项 · 「本市行政区域内的法律援助以及相关管理工作，适用本规定。」
-/
def domain_3d46e120560d_2 : Domain := ⟨"上海市", "", "的法律援助以及相关管理工作", false⟩
def check_3d46e120560d_2 := route domain_3d46e120560d_2
theorem rule_3d46e120560d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d46e120560d_2 p c fact other = .included ↔ territory domain_3d46e120560d_2 p c ∧
    fact domain_3d46e120560d_2.subject = .yes ∧ (domain_3d46e120560d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d46e120560d_2 p c fact other
example : check_3d46e120560d_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_3d46e120560d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d46e120560d_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文
第十一条　有下列情形之一的，当事人申请法律援助，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益的；
（二）因公牺牲或者病故的警察、消防人员的遗属，按照本规定第十条事项范围主张相关权益的；
（三）因见义勇为行为主张相关民事权益的；
（四）再审改判无罪请求国家赔偿的；
（五）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益的；
（六）遭受学生欺凌的未成年受害人主张人身损害赔偿的；
（七）未成年被害人在刑事诉讼中主张相关权益的；
（八）法律、法规、规章规定的其他情形。
列举情形之一 · 「有下列情形之一的，当事人申请法律援助，不受经济困难条件的限制：」
-/
def check_3d46e120560d_11 := review .alternative 8
theorem rule_3d46e120560d_11 (xs : List Item) :
    check_3d46e120560d_11 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_3d46e120560d_11 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_3d46e120560d_11 (List.replicate 8 .no) = .clear := by decide
example : check_3d46e120560d_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_3d46e120560d_11 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文
第二条　在本市行政区域内从事测绘活动，适用本条例。
地域和事项 · 「在本市行政区域内从事测绘活动，适用本条例。」
-/
def domain_8babb139263a_2 : Domain := ⟨"上海市", "", "从事测绘活动", false⟩
def check_8babb139263a_2 := route domain_8babb139263a_2
theorem rule_8babb139263a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8babb139263a_2 p c fact other = .included ↔ territory domain_8babb139263a_2 p c ∧
    fact domain_8babb139263a_2.subject = .yes ∧ (domain_8babb139263a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8babb139263a_2 p c fact other
example : check_8babb139263a_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_8babb139263a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8babb139263a_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第三十四条　经营者在提供商品或者服务时，不得有下列行为：
（一）侮辱、诽谤消费者；
（二）搜查消费者的身体或者其携带的物品；
（三）侵犯消费者人身自由；
（四）其他侵害消费者人身权益的行为。
对于消费者具有人身意义的特定财产，提供商品或者服务的经营者应当尽到审慎义务，致使特定财产永久性灭失或者毁损的，应当依法承担责任。
分项禁止 · 「经营者在提供商品或者服务时，不得有下列行为：」
-/
def check_f4f5dee5a30b_34 := review .prohibition 4
theorem rule_f4f5dee5a30b_34 (xs : List Item) :
    check_f4f5dee5a30b_34 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f4f5dee5a30b_34 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f4f5dee5a30b_34 (List.replicate 4 .no) = .clear := by decide
example : check_f4f5dee5a30b_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_f4f5dee5a30b_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第二条　本市行政区域内的消防工作以及相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防工作以及相关应急救援工作，适用本条例。」
-/
def domain_7fa2c991aff9_2 : Domain := ⟨"上海市", "", "的消防工作以及相关应急救援工作", false⟩
def check_7fa2c991aff9_2 := route domain_7fa2c991aff9_2
theorem rule_7fa2c991aff9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fa2c991aff9_2 p c fact other = .included ↔ territory domain_7fa2c991aff9_2 p c ∧
    fact domain_7fa2c991aff9_2.subject = .yes ∧ (domain_7fa2c991aff9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fa2c991aff9_2 p c fact other
example : check_7fa2c991aff9_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_7fa2c991aff9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fa2c991aff9_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第十四条　消防救援机构履行下列职责：
（一）贯彻、执行消防法律法规，依法开展消防监督检查工作，对单位实行清单式分类管理，监督落实消防安全责任；
（二）负责公众聚集场所投入使用、营业前的消防安全检查；
（三）开展消防法律法规宣传，组织消防安全专门培训，管理或者指导消防队伍的建设和训练，根据需要指导单位开展消防演练；
（四）负责消防产品使用环节的监督检查；
（五）组织、指挥、承担火灾扑救工作，负责调查火灾原因，统计火灾损失；
（六）参加政府统一领导的应急救援工作；
（七）推广消防科学技术研究成果；
（八）上级主管部门认为应当由消防救援机构履行的其他职责。
分项义务 · 「消防救援机构履行下列职责：」
-/
def check_7fa2c991aff9_14 := review .obligation 8
theorem rule_7fa2c991aff9_14 (xs : List Item) :
    check_7fa2c991aff9_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7fa2c991aff9_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7fa2c991aff9_14 (List.replicate 8 .yes) = .clear := by decide
example : check_7fa2c991aff9_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_7fa2c991aff9_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第四十三条　单位和个人应当做好消防设施的保护工作，禁止下列行为：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材；
（二）埋压、圈占、遮挡消火栓；
（三）占用防火间距，破坏防火防烟分区；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道。
人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物。
禁止指使、强令他人从事违反消防安全规定的生产和作业。
分项禁止 · 「单位和个人应当做好消防设施的保护工作，禁止下列行为：」
-/
def check_7fa2c991aff9_43 := review .prohibition 4
theorem rule_7fa2c991aff9_43 (xs : List Item) :
    check_7fa2c991aff9_43 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_7fa2c991aff9_43 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_7fa2c991aff9_43 (List.replicate 4 .no) = .clear := by decide
example : check_7fa2c991aff9_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_7fa2c991aff9_43 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文
第三条　本条例适用于本市行政区域内清真食品的生产、储运、销售及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内清真食品的生产、储运、销售及其监督管理活动。」
-/
def domain_75d74e810280_3 : Domain := ⟨"上海市", "", "清真食品的生产、储运、销售及其监督管理活动", false⟩
def check_75d74e810280_3 := route domain_75d74e810280_3
theorem rule_75d74e810280_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_75d74e810280_3 p c fact other = .included ↔ territory domain_75d74e810280_3 p c ∧
    fact domain_75d74e810280_3.subject = .yes ∧ (domain_75d74e810280_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_75d74e810280_3 p c fact other
example : check_75d74e810280_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_75d74e810280_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_75d74e810280_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文
第二条　本市行政区域内烟花爆竹的生产、经营、储存、运输、燃放和销毁处置等活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的生产、经营、储存、运输、燃放和销毁处置等活动，适用本条例。」
-/
def domain_0ff6f9b14ffd_2 : Domain := ⟨"上海市", "", "烟花爆竹的生产、经营、储存、运输、燃放和销毁处置等活动", false⟩
def check_0ff6f9b14ffd_2 := route domain_0ff6f9b14ffd_2
theorem rule_0ff6f9b14ffd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ff6f9b14ffd_2 p c fact other = .included ↔ territory domain_0ff6f9b14ffd_2 p c ∧
    fact domain_0ff6f9b14ffd_2.subject = .yes ∧ (domain_0ff6f9b14ffd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ff6f9b14ffd_2 p c fact other
example : check_0ff6f9b14ffd_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0ff6f9b14ffd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ff6f9b14ffd_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第十八条　燃气经营依法实行许可证制度。燃气企业应当具备下列条件：
（一）符合燃气发展规划和燃气设施专项规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）设置燃气储存充装站、瓶装供应站、瓶组气化站或者车辆加气站的，应当具备相应的储存、灌装等设施和安全保护装置；
（六）法律、法规规定的其他条件。
燃气经营许可证的有效期为五年。
分项义务 · 「燃气企业应当具备下列条件：」
-/
def check_177d5a71248a_18 := review .obligation 6
theorem rule_177d5a71248a_18 (xs : List Item) :
    check_177d5a71248a_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_177d5a71248a_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_177d5a71248a_18 (List.replicate 6 .yes) = .clear := by decide
example : check_177d5a71248a_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_177d5a71248a_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文
第二条　本市行政区域内开展卫生环境改善、健康生活方式引导、健康服务等爱国卫生与健康促进工作及相关保障、监督活动，适用本条例。
地域和事项 · 「本市行政区域内开展卫生环境改善、健康生活方式引导、健康服务等爱国卫生与健康促进工作及相关保障、监督活动，适用本条例。」
-/
def domain_998b11a0c8b4_2 : Domain := ⟨"上海市", "", "开展卫生环境改善、健康生活方式引导、健康服务等爱国卫生与健康促进工作及相关保障、监督活动", false⟩
def check_998b11a0c8b4_2 := route domain_998b11a0c8b4_2
theorem rule_998b11a0c8b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_998b11a0c8b4_2 p c fact other = .included ↔ territory domain_998b11a0c8b4_2 p c ∧
    fact domain_998b11a0c8b4_2.subject = .yes ∧ (domain_998b11a0c8b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_998b11a0c8b4_2 p c fact other
example : check_998b11a0c8b4_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_998b11a0c8b4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_998b11a0c8b4_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文
第九条　经营特种行业和公共场所的，应当遵守下列规定：
（一）配备应急照明装置，出入口通道保持畅通，在醒目位置张贴安全须知；
（二）采取有效措施维护消费者的人身、财产安全；
（三）配合有关部门和单位维护场所的治安秩序；
（四）采取有效措施，防止场所内发生淫秽表演、卖淫、嫖娼、赌博、吸毒等行为；
（五）及时整改治安隐患；
（六）配合公安机关推行技术防范、信息化管理工作；
（七）法律、行政法规的其他规定。
分项义务 · 「经营特种行业和公共场所的，应当遵守下列规定：」
-/
def check_645beb1a974f_9 := review .obligation 7
theorem rule_645beb1a974f_9 (xs : List Item) :
    check_645beb1a974f_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_645beb1a974f_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_645beb1a974f_9 (List.replicate 7 .yes) = .clear := by decide
example : check_645beb1a974f_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_645beb1a974f_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文
第十三条　电子商务平台经营者为特种行业和公共场所提供信息发布、交易撮合等服务的，应当遵守下列规范：
（一）对申请进入平台的特种行业和公共场所经营者提交的身份、地址、联系方式、行政许可等信息，进行核验、登记，建立登记档案，并定期核验更新；
（二）发现特种行业和公共场所经营者违法违规发布信息、提供商品和服务的，应当依法采取必要的处置措施，并向有关主管部门报告；
（三）对不适宜未成年人活动的场所或者不适宜向未成年人提供的服务，督促相关经营者在平台发布相关服务信息的显著位置予以明示；
（四）法律、法规规定的其他要求。
分项义务 · 「电子商务平台经营者为特种行业和公共场所提供信息发布、交易撮合等服务的，应当遵守下列规范：」
-/
def check_645beb1a974f_13 := review .obligation 4
theorem rule_645beb1a974f_13 (xs : List Item) :
    check_645beb1a974f_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_645beb1a974f_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_645beb1a974f_13 (List.replicate 4 .yes) = .clear := by decide
example : check_645beb1a974f_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_645beb1a974f_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第三十八条　乡、镇或者产业园区有下列情形之一的，生态环境部门可以暂停审批该区域内产生重点污染物的建设项目的环境影响评价文件：
（一）重点污染物排放量超过总量控制指标的；
（二）未按时完成淘汰高污染行业、工艺和设备任务的；
（三）未按时完成污染治理任务的；
（四）配套的环境基础设施不完备的；
（五）市人民政府规定的其他情形。
企业集团有前款第一项、第二项、第三项情形之一的，生态环境部门可以暂停审批该企业集团产生重点污染物的建设项目的环境影响评价文件。
列举情形之一 · 「乡、镇或者产业园区有下列情形之一的，生态环境部门可以暂停审批该区域内产生重点污染物的建设项目的环境影响评价文件：」
-/
def check_5065a928fc91_38 := review .alternative 5
theorem rule_5065a928fc91_38 (xs : List Item) :
    check_5065a928fc91_38 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5065a928fc91_38 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5065a928fc91_38 (List.replicate 5 .no) = .clear := by decide
example : check_5065a928fc91_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_5065a928fc91_38 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第四十四条　本市推行环境污染防治协议制度。
有下列情形之一的，生态环境部门可以与相关排污单位签订污染防治协议，明确污染物排放要求以及相应的权利和义务：
（一）根据本市环境治理要求，对排污单位提出严于法律、法规、国家和本市有关标准，以及排污许可证规定的排放要求的；
（二）排污单位根据自身技术改进可能和污染防治水平，主动提出削减排放要求的；
（三）排污单位申请排放国家和本市尚未制定排放标准的污染物的。
排污单位与生态环境部门签订污染防治协议，并实现约定的污染物减排目标的，生态环境部门应当给予奖励和支持。
违反协议约定的，应当按照协议承担责任。
列举情形之一 · 「有下列情形之一的，生态环境部门可以与相关排污单位签订污染防治协议，明确污染物排放要求以及相应的权利和义务：」
-/
def check_5065a928fc91_44 := review .alternative 3
theorem rule_5065a928fc91_44 (xs : List Item) :
    check_5065a928fc91_44 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_5065a928fc91_44 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_5065a928fc91_44 (List.replicate 3 .no) = .clear := by decide
example : check_5065a928fc91_44 (List.replicate 3 .unknown) = .pending := by decide
example : check_5065a928fc91_44 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第六十八条　有下列情形之一的，排污单位应当按照要求公布排放污染物的名称、排放方式、排放总量、排放浓度、超标排放情况以及防治污染设施的建设和运行情况等信息：
（一）实行排污许可管理的；
（二）重点污染物排放量超过总量控制指标的；
（三）污染物超标排放的；
（四）国家和本市规定的其他情形。
排污单位应当在市生态环境部门建立的企业事业单位环境信息公开平台上发布前款规定的环境信息。
列举情形之一 · 「有下列情形之一的，排污单位应当按照要求公布排放污染物的名称、排放方式、排放总量、排放浓度、超标排放情况以及防治污染设施的建设和运行情况等信息：」
-/
def check_5065a928fc91_68 := review .alternative 4
theorem rule_5065a928fc91_68 (xs : List Item) :
    check_5065a928fc91_68 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5065a928fc91_68 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5065a928fc91_68 (List.replicate 4 .no) = .clear := by decide
example : check_5065a928fc91_68 (List.replicate 4 .unknown) = .pending := by decide
example : check_5065a928fc91_68 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第二条　本市行政区域内生活垃圾的源头减量、投放、收集、运输、处置、资源化利用及其监督管理等活动，适用本条例。
本条例所称的生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废弃物以及法律、行政法规规定视为生活垃圾的固体废弃物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、投放、收集、运输、处置、资源化利用及其监督管理等活动，适用本条例。」
-/
def domain_247de5fb2342_2 : Domain := ⟨"上海市", "", "生活垃圾的源头减量、投放、收集、运输、处置、资源化利用及其监督管理等活动", false⟩
def check_247de5fb2342_2 := route domain_247de5fb2342_2
theorem rule_247de5fb2342_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_247de5fb2342_2 p c fact other = .included ↔ territory domain_247de5fb2342_2 p c ∧
    fact domain_247de5fb2342_2.subject = .yes ∧ (domain_247de5fb2342_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_247de5fb2342_2 p c fact other
example : check_247de5fb2342_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_247de5fb2342_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_247de5fb2342_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第五十四条　有下列情形之一的，有关部门应当根据《上海市社会信用条例》相关规定，将单位和个人违反生活垃圾管理规定的信息归集到本市公共信用信息平台，并依法对失信主体采取惩戒措施：
（一）不履行生活垃圾分类义务且拒不改正，造成严重不良影响的；
（二）阻碍执法部门履行职责，造成严重后果的；
（三）法律、法规规定的其他情形。
市市场监管部门应当依照法律、法规规定，将绿化市容部门提交的生活垃圾收集、运输单位和处置单位的评议结果，纳入企业信用信息公示系统。
市房屋管理部门应当将乡镇人民政府、街道办事处、城管执法部门提交的物业服务企业履行分类投放管理责任情况，纳入物业服务企业信用管理体系。
列举情形之一 · 「有下列情形之一的，有关部门应当根据《上海市社会信用条例》相关规定，将单位和个人违反生活垃圾管理规定的信息归集到本市公共信用信息平台，并依法对失信主体采取惩戒措施：」
-/
def check_247de5fb2342_54 := review .alternative 3
theorem rule_247de5fb2342_54 (xs : List Item) :
    check_247de5fb2342_54 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_247de5fb2342_54 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_247de5fb2342_54 (List.replicate 3 .no) = .clear := by decide
example : check_247de5fb2342_54 (List.replicate 3 .unknown) = .pending := by decide
example : check_247de5fb2342_54 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文
第二条　本条例适用于本市行政区域内知识产权保护、管理及相关活动。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本条例适用于本市行政区域内知识产权保护、管理及相关活动。」
-/
def domain_e20ebd3c05f8_2 : Domain := ⟨"上海市", "", "知识产权保护、管理及相关活动", false⟩
def check_e20ebd3c05f8_2 := route domain_e20ebd3c05f8_2
theorem rule_e20ebd3c05f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e20ebd3c05f8_2 p c fact other = .included ↔ territory domain_e20ebd3c05f8_2 p c ∧
    fact domain_e20ebd3c05f8_2.subject = .yes ∧ (domain_e20ebd3c05f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e20ebd3c05f8_2 p c fact other
example : check_e20ebd3c05f8_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_e20ebd3c05f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e20ebd3c05f8_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文
第三条　本市行政区域内社会信用信息的归集、采集、共享和使用，信用激励与约束，信息主体权益保护，信用服务行业规范与发展等活动，适用本条例。
法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内社会信用信息的归集、采集、共享和使用，信用激励与约束，信息主体权益保护，信用服务行业规范与发展等活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_a75a1106ebe2_3 : Domain := ⟨"上海市", "", "社会信用信息的归集、采集、共享和使用，信用激励与约束，信息主体权益保护，信用服务行业规范与发展等活动", true⟩
def check_a75a1106ebe2_3 := route domain_a75a1106ebe2_3
theorem rule_a75a1106ebe2_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a75a1106ebe2_3 p c fact other = .included ↔ territory domain_a75a1106ebe2_3 p c ∧
    fact domain_a75a1106ebe2_3.subject = .yes ∧ (domain_a75a1106ebe2_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a75a1106ebe2_3 p c fact other
example : check_a75a1106ebe2_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_a75a1106ebe2_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a75a1106ebe2_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_a75a1106ebe2_3 "上海市" "" (fun _ => .yes) .yes = .refer := by decide
example : check_a75a1106ebe2_3 "上海市" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文
第四十五条　乡镇人民政府、街道办事处和相关社会救助管理部门应当依照各自职责，对已经获得社会救助的家庭或者个人是否符合社会救助条件，定期进行核查，并根据需要进行抽查。
有下列情形之一的，乡镇人民政府、街道办事处或者相关社会救助管理部门应当对已经获得社会救助的家庭或者个人停止救助：
（一）采取虚报、隐瞒、伪造等手段，骗取救助资金、物资或者服务的；
（二）不再符合相关社会救助条件的；
（三）拒绝配合对其家庭人口、收入、财产、支出等状况进行核查的；
（四）存在与其收入水平不相符的高消费行为且无法说明正当理由的；
（五）个人在救助期间参与赌博、吸毒等违法活动的；
（六）最低生活保障家庭中有劳动能力但未就业的成员，无正当理由，连续三次拒绝接受公共就业服务机构介绍的与其健康状况、劳动能力等相适应的工作的。
列举情形之一 · 「有下列情形之一的，乡镇人民政府、街道办事处或者相关社会救助管理部门应当对已经获得社会救助的家庭或者个人停止救助：」
-/
def check_f63336d1b683_45 := review .alternative 6
theorem rule_f63336d1b683_45 (xs : List Item) :
    check_f63336d1b683_45 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f63336d1b683_45 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f63336d1b683_45 (List.replicate 6 .no) = .clear := by decide
example : check_f63336d1b683_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_f63336d1b683_45 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文
第二条　本市行政区域内的国家机关、社会团体、企业事业单位等组织和公民开展或者参与社会治安综合治理工作，适用本条例。
地域和事项 · 「本市行政区域内的国家机关、社会团体、企业事业单位等组织和公民开展或者参与社会治安综合治理工作，适用本条例。」
-/
def domain_b665fd80fd95_2 : Domain := ⟨"上海市", "", "的国家机关、社会团体、企业事业单位等组织和公民开展或者参与社会治安综合治理工作", false⟩
def check_b665fd80fd95_2 := route domain_b665fd80fd95_2
theorem rule_b665fd80fd95_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b665fd80fd95_2 p c fact other = .included ↔ territory domain_b665fd80fd95_2 p c ∧
    fact domain_b665fd80fd95_2.subject = .yes ∧ (domain_b665fd80fd95_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b665fd80fd95_2 p c fact other
example : check_b665fd80fd95_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_b665fd80fd95_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b665fd80fd95_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文
第七条　市和区综治委履行下列职责：
（一）宣传、贯彻执行社会治安综合治理的方针、政策和有关的法律、法规；
（二）编制本地区社会治安综合治理的规划草案；
（三）制定并组织实施本地区社会治安综合治理的工作计划和方案；
（四）组织、协调、指导、督查本地区的社会治安综合治理工作，落实目标管理责任制；
（五）总结推广社会治安综合治理的经验和做法，根据有关规定表彰先进单位和个人；
（六）办理社会治安综合治理的其他事项。
分项义务 · 「市和区综治委履行下列职责：」
-/
def check_b665fd80fd95_7 := review .obligation 6
theorem rule_b665fd80fd95_7 (xs : List Item) :
    check_b665fd80fd95_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b665fd80fd95_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b665fd80fd95_7 (List.replicate 6 .yes) = .clear := by decide
example : check_b665fd80fd95_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_b665fd80fd95_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文
第八条　乡镇、街道综治委履行下列职责：
（一）贯彻执行上级关于社会治安综合治理的工作部署，制定和实施本地区社会治安综合治理工作计划和方案；
（二）建立健全本地区社会治安综合治理的工作体系，加强本地区群防群治组织的队伍建设，协调、指导各单位、居（村）民委员会的社会治安综合治理工作；
（三）组织开展本地区突出矛盾纠纷和突出社会治安问题的排查，协调有关部门进行调处和治理；
（四）组织落实本地区社区矫正、刑满释放、解除劳教、社区戒毒等人员的帮教、管理和服务工作；
（五）协助开展本地区国家安全、反邪教、反恐怖、社区安全的宣传教育和其他相关工作；
（六）协调有关部门和社会组织加强对本地区青少年的教育和服务，预防青少年违法犯罪；
（七）协助有关部门落实对实有人口和房屋信息采集、管理的各项措施；
（八）办理社会治安综合治理的其他事项。
分项义务 · 「乡镇、街道综治委履行下列职责：」
-/
def check_b665fd80fd95_8 := review .obligation 8
theorem rule_b665fd80fd95_8 (xs : List Item) :
    check_b665fd80fd95_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b665fd80fd95_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b665fd80fd95_8 (List.replicate 8 .yes) = .clear := by decide
example : check_b665fd80fd95_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_b665fd80fd95_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文
第二条　本市行政区域内各级人民政府及其文化行政等部门或者社会力量向社区居民提供的公共文化设施（以下统称社区公共文化设施）和公益性文化服务活动，适用本规定。
地域和事项 · 「本市行政区域内各级人民政府及其文化行政等部门或者社会力量向社区居民提供的公共文化设施（以下统称社区公共文化设施）和公益性文化服务活动，适用本规定。」
-/
def domain_4634fbdddd88_2 : Domain := ⟨"上海市", "", "各级人民政府及其文化行政等部门或者社会力量向社区居民提供的公共文化设施（以下统称社区公共文化设施）和公益性文化服务活动", false⟩
def check_4634fbdddd88_2 := route domain_4634fbdddd88_2
theorem rule_4634fbdddd88_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4634fbdddd88_2 p c fact other = .included ↔ territory domain_4634fbdddd88_2 p c ∧
    fact domain_4634fbdddd88_2.subject = .yes ∧ (domain_4634fbdddd88_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4634fbdddd88_2 p c fact other
example : check_4634fbdddd88_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_4634fbdddd88_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4634fbdddd88_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第二条　本市行政区域内的禁毒宣传教育、毒品管制、戒毒管理服务、禁毒保障等工作，适用本条例。
地域和事项 · 「本市行政区域内的禁毒宣传教育、毒品管制、戒毒管理服务、禁毒保障等工作，适用本条例。」
-/
def domain_65323869b786_2 : Domain := ⟨"上海市", "", "的禁毒宣传教育、毒品管制、戒毒管理服务、禁毒保障等工作", false⟩
def check_65323869b786_2 := route domain_65323869b786_2
theorem rule_65323869b786_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65323869b786_2 p c fact other = .included ↔ territory domain_65323869b786_2 p c ∧
    fact domain_65323869b786_2.subject = .yes ∧ (domain_65323869b786_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65323869b786_2 p c fact other
example : check_65323869b786_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_65323869b786_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65323869b786_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第五条　市和区禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，具体履行下列职责：
（一）制定禁毒工作规划、计划和政策措施；
（二）督促落实禁毒工作责任并组织开展考核，建立责任追究制度；
（三）组织开展禁毒示范创建和禁毒重点整治；
（四）检查禁毒法律、法规、政策的贯彻实施情况；
（五）协调解决禁毒工作中的重大问题；
（六）组织开展禁毒工作调查研究，发布年度禁毒报告；
（七）上级禁毒委员会和本级人民政府授予的其他职责。
禁毒委员会下设办公室，承担禁毒委员会的日常工作。
分项义务 · 「市和区禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，具体履行下列职责：」
-/
def check_65323869b786_5 := review .obligation 7
theorem rule_65323869b786_5 (xs : List Item) :
    check_65323869b786_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_65323869b786_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_65323869b786_5 (List.replicate 7 .yes) = .clear := by decide
example : check_65323869b786_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_65323869b786_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文
第二条　在本市行政区域内从事农作物和林木的种质资源保护和利用、种业创新、品种管理、种子生产经营以及相关保障与监管等活动，适用本条例。
本条例所称种子，是指农作物、林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本市行政区域内从事农作物和林木的种质资源保护和利用、种业创新、品种管理、种子生产经营以及相关保障与监管等活动，适用本条例。」
-/
def domain_9e25e61ea8fc_2 : Domain := ⟨"上海市", "", "从事农作物和林木的种质资源保护和利用、种业创新、品种管理、种子生产经营以及相关保障与监管等活动", false⟩
def check_9e25e61ea8fc_2 := route domain_9e25e61ea8fc_2
theorem rule_9e25e61ea8fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e25e61ea8fc_2 p c fact other = .included ↔ territory domain_9e25e61ea8fc_2 p c ∧
    fact domain_9e25e61ea8fc_2.subject = .yes ∧ (domain_9e25e61ea8fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e25e61ea8fc_2 p c fact other
example : check_9e25e61ea8fc_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_9e25e61ea8fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e25e61ea8fc_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文
第二条　本市行政区域内的科学技术普及工作及相关活动，适用本条例。
本条例所称科学技术普及（以下简称科普），是指以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本市行政区域内的科学技术普及工作及相关活动，适用本条例。」
-/
def domain_0001d21d3106_2 : Domain := ⟨"上海市", "", "的科学技术普及工作及相关活动", false⟩
def check_0001d21d3106_2 := route domain_0001d21d3106_2
theorem rule_0001d21d3106_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0001d21d3106_2 p c fact other = .included ↔ territory domain_0001d21d3106_2 p c ∧
    fact domain_0001d21d3106_2.subject = .yes ∧ (domain_0001d21d3106_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0001d21d3106_2 p c fact other
example : check_0001d21d3106_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0001d21d3106_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0001d21d3106_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文
第二条　本市行政区域内粮食生产、储备、流通、加工、应急、节约以及相关监督管理，适用本条例。
地域和事项 · 「本市行政区域内粮食生产、储备、流通、加工、应急、节约以及相关监督管理，适用本条例。」
-/
def domain_184b7bdb6999_2 : Domain := ⟨"上海市", "", "粮食生产、储备、流通、加工、应急、节约以及相关监督管理", false⟩
def check_184b7bdb6999_2 := route domain_184b7bdb6999_2
theorem rule_184b7bdb6999_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_184b7bdb6999_2 p c fact other = .included ↔ territory domain_184b7bdb6999_2 p c ∧
    fact domain_184b7bdb6999_2.subject = .yes ∧ (domain_184b7bdb6999_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_184b7bdb6999_2 p c fact other
example : check_184b7bdb6999_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_184b7bdb6999_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_184b7bdb6999_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第二条　本市行政区域内开展维护和增进市民心理健康、预防和治疗精神障碍、促进精神障碍患者康复等活动，推进精神卫生服务体系建设，适用本条例。
地域和事项 · 「本市行政区域内开展维护和增进市民心理健康、预防和治疗精神障碍、促进精神障碍患者康复等活动，推进精神卫生服务体系建设，适用本条例。」
-/
def domain_fa1fa3a5574d_2 : Domain := ⟨"上海市", "", "开展维护和增进市民心理健康、预防和治疗精神障碍、促进精神障碍患者康复等活动，推进精神卫生服务体系建设", false⟩
def check_fa1fa3a5574d_2 := route domain_fa1fa3a5574d_2
theorem rule_fa1fa3a5574d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa1fa3a5574d_2 p c fact other = .included ↔ territory domain_fa1fa3a5574d_2 p c ∧
    fact domain_fa1fa3a5574d_2.subject = .yes ∧ (domain_fa1fa3a5574d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa1fa3a5574d_2 p c fact other
example : check_fa1fa3a5574d_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_fa1fa3a5574d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa1fa3a5574d_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第二十三条　心理咨询机构开展心理咨询服务应当符合下列要求：
（一）有固定的提供心理咨询服务的场所；
（二）具备必要的心理测量设施和设备；
（三）有三名以上符合心理咨询师从业要求的咨询人员，其中至少有两名具有心理咨询师二级以上国家职业资格。
分项义务 · 「心理咨询机构开展心理咨询服务应当符合下列要求：」
-/
def check_fa1fa3a5574d_23 := review .obligation 3
theorem rule_fa1fa3a5574d_23 (xs : List Item) :
    check_fa1fa3a5574d_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa1fa3a5574d_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa1fa3a5574d_23 (List.replicate 3 .yes) = .clear := by decide
example : check_fa1fa3a5574d_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa1fa3a5574d_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第二十九条　精神障碍患者的监护人在对精神障碍患者进行看护管理时，应当履行下列职责：
（一）妥善看护未住院治疗的精神障碍患者，避免其因病伤害自身或者危害他人安全；
（二）根据医嘱，督促精神障碍患者接受门诊或者住院治疗，协助办理精神障碍患者的住院或者出院手续；
（三）协助精神障碍患者进行康复治疗或者职业技能培训，帮助其融入社会。
分项义务 · 「精神障碍患者的监护人在对精神障碍患者进行看护管理时，应当履行下列职责：」
-/
def check_fa1fa3a5574d_29 := review .obligation 3
theorem rule_fa1fa3a5574d_29 (xs : List Item) :
    check_fa1fa3a5574d_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa1fa3a5574d_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa1fa3a5574d_29 (List.replicate 3 .yes) = .clear := by decide
example : check_fa1fa3a5574d_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa1fa3a5574d_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文
第二条　本市行政区域内开展红十字工作及相关活动，适用本条例。
地域和事项 · 「本市行政区域内开展红十字工作及相关活动，适用本条例。」
-/
def domain_ed8919f13dc8_2 : Domain := ⟨"上海市", "", "开展红十字工作及相关活动", false⟩
def check_ed8919f13dc8_2 := route domain_ed8919f13dc8_2
theorem rule_ed8919f13dc8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed8919f13dc8_2 p c fact other = .included ↔ territory domain_ed8919f13dc8_2 p c ∧
    fact domain_ed8919f13dc8_2.subject = .yes ∧ (domain_ed8919f13dc8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed8919f13dc8_2 p c fact other
example : check_ed8919f13dc8_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_ed8919f13dc8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed8919f13dc8_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文
第十五条　市、区、乡镇、街道红十字会履行下列职责：
（一）建立红十字应急救援体系和应急救援队伍，在自然灾害、事故灾难、公共卫生事件等突发事件中，开展抢险救灾、现场救护、防疫消杀等应急救援相关工作，参与灾后重建；
（二）建立红十字人道救助机制，广泛动员社会力量，开展社会救助及相关人道服务工作；在自然灾害、事故灾难、公共卫生事件等突发事件中，募集、调拨救灾款物，开展紧急人道救助；
（三）建立红十字应急救护培训体系，加强应急救护阵地建设，普及应急救护和防灾避险知识，开展应急救护技能培训和演练；
（四）参与、推动无偿献血、遗体和人体器官捐献工作，参与开展造血干细胞捐献相关工作；
（五）培育、发展红十字志愿服务组织和志愿者，组织开展志愿者培训和红十字志愿服务，为志愿者参与志愿服务活动提供必要条件；
（六）组织开展国际人道主义精神传播、应急救护基本技能培训、生命教育等红十字青少年活动；
（七）开展形式多样的群众性宣传活动，宣传国际红十字和红新月运动基本知识和有关法律、法规，传播红十字文化，弘扬红十字精神；
（八）根据中国红十字会总会部署，参加国际人道主义救援工作和国内应急救援工作；
（九）完成人民政府委托事项，协助人民政府开展与其职责相关的其他人道主义服务活动。
分项义务 · 「市、区、乡镇、街道红十字会履行下列职责：」
-/
def check_ed8919f13dc8_15 := review .obligation 9
theorem rule_ed8919f13dc8_15 (xs : List Item) :
    check_ed8919f13dc8_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ed8919f13dc8_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ed8919f13dc8_15 (List.replicate 9 .yes) = .clear := by decide
example : check_ed8919f13dc8_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_ed8919f13dc8_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文
第二条　本市行政区域内红色资源的调查认定、传承弘扬、保护管理以及相关保障措施，适用本条例。
本条例所称的红色资源，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列物质资源和精神资源：
（一）重要旧址、遗址、纪念设施或者场所等；
（二）重要档案、文献、手稿、声像资料和实物等；
（三）具有代表性的其他资源。
地域和事项 · 「本市行政区域内红色资源的调查认定、传承弘扬、保护管理以及相关保障措施，适用本条例。」
-/
def domain_37432314a98e_2 : Domain := ⟨"上海市", "", "红色资源的调查认定、传承弘扬、保护管理以及相关保障措施", false⟩
def check_37432314a98e_2 := route domain_37432314a98e_2
theorem rule_37432314a98e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37432314a98e_2 p c fact other = .included ↔ territory domain_37432314a98e_2 p c ∧
    fact domain_37432314a98e_2.subject = .yes ∧ (domain_37432314a98e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37432314a98e_2 p c fact other
example : check_37432314a98e_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_37432314a98e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37432314a98e_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第二十六条　建设单位新建下列管线、设施或者新种树木，应当符合下列规定：
（一）地下管线外缘与行道树树干外缘的水平距离不小于零点九五米；
（二）架设电杆、设置消防设备等，与树干外缘的水平距离不小于一点五米。
在新建绿地或者规划绿地区域内进行地下设施建设的，地下设施上缘应当留有符合植物生长要求的覆土层，并符合国家和本市有关技术规范。
分项义务 · 「建设单位新建下列管线、设施或者新种树木，应当符合下列规定：」
-/
def check_56ed3d6c96c9_26 := review .obligation 2
theorem rule_56ed3d6c96c9_26 (xs : List Item) :
    check_56ed3d6c96c9_26 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_56ed3d6c96c9_26 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_56ed3d6c96c9_26 (List.replicate 2 .yes) = .clear := by decide
example : check_56ed3d6c96c9_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_56ed3d6c96c9_26 (List.replicate 1 .no) = .wrongCount := by decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文
第二条　本市行政区域内从事与绿色建筑相关的规划、建设、运行、改造以及激励保障、监督管理等活动，适用本条例。
本条例所称绿色建筑，是指在全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生的高质量建筑，包括绿色民用建筑（含绿色居住建筑、绿色公共建筑）和绿色工业建筑。
地域和事项 · 「本市行政区域内从事与绿色建筑相关的规划、建设、运行、改造以及激励保障、监督管理等活动，适用本条例。」
-/
def domain_83b95ecc25f1_2 : Domain := ⟨"上海市", "", "从事与绿色建筑相关的规划、建设、运行、改造以及激励保障、监督管理等活动", false⟩
def check_83b95ecc25f1_2 := route domain_83b95ecc25f1_2
theorem rule_83b95ecc25f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83b95ecc25f1_2 p c fact other = .included ↔ territory domain_83b95ecc25f1_2 p c ∧
    fact domain_83b95ecc25f1_2.subject = .yes ∧ (domain_83b95ecc25f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83b95ecc25f1_2 p c fact other
example : check_83b95ecc25f1_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_83b95ecc25f1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83b95ecc25f1_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文
第二十六条　绿色公共建筑的所有权人、使用权人应当建立运行管理制度，加强运行维护。绿色公共建筑的运行维护应当符合下列要求：
（一）建筑围护结构完好，节能、节水和可再生能源等设施设备运行正常；
（二）能耗、水耗计量装置和能耗监测装置运行正常，记录完整；
（三）法律、法规、规章和相关技术标准规定的其他要求。
绿色公共建筑所有权人、使用权人可以委托物业服务人具体承担运行维护工作。
鼓励采用合同能源管理、绿色运行专业托管以及其他创新模式，对绿色公共建筑进行运行维护。
分项义务 · 「绿色公共建筑的运行维护应当符合下列要求：」
-/
def check_83b95ecc25f1_26 := review .obligation 3
theorem rule_83b95ecc25f1_26 (xs : List Item) :
    check_83b95ecc25f1_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_83b95ecc25f1_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_83b95ecc25f1_26 (List.replicate 3 .yes) = .clear := by decide
example : check_83b95ecc25f1_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_83b95ecc25f1_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文
第十七条　设立职业学校，应当具备下列条件：
（一）有组织机构和章程；
（二）有合格的教师；
（三）有符合规定标准的教学场所，有与职业教育相适应的设施、设备；
（四）有必备的办学资金和稳定的经费来源。
分项义务 · 「设立职业学校，应当具备下列条件：」
-/
def check_e2b9ecad8a81_17 := review .obligation 4
theorem rule_e2b9ecad8a81_17 (xs : List Item) :
    check_e2b9ecad8a81_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2b9ecad8a81_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2b9ecad8a81_17 (List.replicate 4 .yes) = .clear := by decide
example : check_e2b9ecad8a81_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2b9ecad8a81_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文
第三十六条　职业培训机构的设立，应当符合下列条件：
（一）有组织机构和管理制度；
（二）有与培训任务相适应的教师和管理人员；
（三）有与进行培训相适应的场所、设施、设备；
（四）有相应的经费。
分项义务 · 「职业培训机构的设立，应当符合下列条件：」
-/
def check_e2b9ecad8a81_36 := review .obligation 4
theorem rule_e2b9ecad8a81_36 (xs : List Item) :
    check_e2b9ecad8a81_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2b9ecad8a81_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2b9ecad8a81_36 (List.replicate 4 .yes) = .clear := by decide
example : check_e2b9ecad8a81_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2b9ecad8a81_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第三十五条　企事业单位的工会在职工代表大会筹备和召开期间，履行下列职责：
（一）组织开展职工代表的选举、撤换、培训等工作；
（二）做好职工代表大会文件的准备工作；
（三）提出职工代表大会主席团成员、民主管理专门小组（委员会）成员候选人建议名单，董事会、监事会中的职工代表候选人建议名单；
（四）代表职工与企事业单位开展集体协商，形成集体合同草案、专项集体合同草案和起草说明、集体协商情况的报告等；
（五）组织职工代表团（组）在会前和会中对提交职工代表大会审议和审议表决的事项进行讨论，汇总整理意见，并与企事业单位协商修改；
（六）负责职工代表大会其他筹备和组织工作。
分项义务 · 「企事业单位的工会在职工代表大会筹备和召开期间，履行下列职责：」
-/
def check_2e3e8cbd58a1_35 := review .obligation 6
theorem rule_2e3e8cbd58a1_35 (xs : List Item) :
    check_2e3e8cbd58a1_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2e3e8cbd58a1_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2e3e8cbd58a1_35 (List.replicate 6 .yes) = .clear := by decide
example : check_2e3e8cbd58a1_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e3e8cbd58a1_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第三十六条　企事业单位的工会在职工代表大会闭会期间，履行下列职责：
（一）动员职工执行职工代表大会决议，督促决议的落实和提案的办理；
（二）建立与职工代表的联系制度，受理职工代表的申诉和提案，维护职工代表的合法权益；
（三）组织职工代表、民主管理专门小组（委员会）开展提案、巡视检查、质量评估等日常民主管理活动；
（四）完成职工代表大会交办的其他工作。
分项义务 · 「企事业单位的工会在职工代表大会闭会期间，履行下列职责：」
-/
def check_2e3e8cbd58a1_36 := review .obligation 4
theorem rule_2e3e8cbd58a1_36 (xs : List Item) :
    check_2e3e8cbd58a1_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2e3e8cbd58a1_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2e3e8cbd58a1_36 (List.replicate 4 .yes) = .clear := by decide
example : check_2e3e8cbd58a1_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_2e3e8cbd58a1_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第三十九条　乡、镇人民政府和街道办事处应当积极推动实施区域性、行业性职工代表大会制度，支持和保障职工代表大会制度的正常运行，确定相关职能部门履行下列职责：
（一）组织、协调区域性、行业性职工代表大会制度的建立；
（二）指导、督促区域性、行业性职工代表大会落实本条例各项规定、行使各项职权；
（三）会同工会和企业联合组织等确定实施区域性、行业性职工代表大会制度的召集人和责任人；
（四）督促落实区域性、行业性职工代表大会决议；
（五）会同工会和企业联合组织依法对违反本条例规定的企业提出处理建议。
分项义务 · 「乡、镇人民政府和街道办事处应当积极推动实施区域性、行业性职工代表大会制度，支持和保障职工代表大会制度的正常运行，确定相关职能部门履行下列职责：」
-/
def check_2e3e8cbd58a1_39 := review .obligation 5
theorem rule_2e3e8cbd58a1_39 (xs : List Item) :
    check_2e3e8cbd58a1_39 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e3e8cbd58a1_39 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e3e8cbd58a1_39 (List.replicate 5 .yes) = .clear := by decide
example : check_2e3e8cbd58a1_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e3e8cbd58a1_39 (List.replicate 4 .no) = .wrongCount := by decide

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文
第二条　本市行政区域内节约用水（以下简称节水）及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内节约用水（以下简称节水）及其监督管理活动，适用本条例。」
-/
def domain_00e95d6e8d64_2 : Domain := ⟨"上海市", "", "节约用水（以下简称节水）及其监督管理活动", false⟩
def check_00e95d6e8d64_2 := route domain_00e95d6e8d64_2
theorem rule_00e95d6e8d64_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00e95d6e8d64_2 p c fact other = .included ↔ territory domain_00e95d6e8d64_2 p c ∧
    fact domain_00e95d6e8d64_2.subject = .yes ∧ (domain_00e95d6e8d64_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00e95d6e8d64_2 p c fact other
example : check_00e95d6e8d64_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_00e95d6e8d64_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00e95d6e8d64_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文
第二条　本条例适用于本市行政区域内节约能源（以下简称“节能”）及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内节约能源（以下简称“节能”）及其相关的管理活动。」
-/
def domain_0ed908e1adff_2 : Domain := ⟨"上海市", "", "节约能源（以下简称“节能”）及其相关的管理活动", false⟩
def check_0ed908e1adff_2 := route domain_0ed908e1adff_2
theorem rule_0ed908e1adff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ed908e1adff_2 p c fact other = .included ↔ territory domain_0ed908e1adff_2 p c ∧
    fact domain_0ed908e1adff_2.subject = .yes ∧ (domain_0ed908e1adff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ed908e1adff_2 p c fact other
example : check_0ed908e1adff_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0ed908e1adff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ed908e1adff_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文
第二条　本市行政区域内药品和医疗器械的研制、生产、经营、使用及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内药品和医疗器械的研制、生产、经营、使用及其监督管理活动，适用本条例。」
-/
def domain_0b9a2e7e1cb4_2 : Domain := ⟨"上海市", "", "药品和医疗器械的研制、生产、经营、使用及其监督管理活动", false⟩
def check_0b9a2e7e1cb4_2 := route domain_0b9a2e7e1cb4_2
theorem rule_0b9a2e7e1cb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b9a2e7e1cb4_2 p c fact other = .included ↔ territory domain_0b9a2e7e1cb4_2 p c ∧
    fact domain_0b9a2e7e1cb4_2.subject = .yes ∧ (domain_0b9a2e7e1cb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b9a2e7e1cb4_2 p c fact other
example : check_0b9a2e7e1cb4_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_0b9a2e7e1cb4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b9a2e7e1cb4_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文
第二十三条　行业协会商会可以通过收取会费、提供经营服务、接受捐赠或者资助等途径筹措经费。
行业协会商会应当按照法律、法规的规定开展收费业务，不得从事下列行为：
（一）只收费不服务或者多头重复收费；
（二）强制或者变相强制经营主体付费购买产品、服务等，或者参加培训、考核、考试等活动；
（三）强制或者变相强制经营主体为行业协会商会提供资助、捐赠；
（四）其他禁止行为。
分项禁止 · 「行业协会商会应当按照法律、法规的规定开展收费业务，不得从事下列行为：」
-/
def check_3795c534d58a_23 := review .prohibition 4
theorem rule_3795c534d58a_23 (xs : List Item) :
    check_3795c534d58a_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_3795c534d58a_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_3795c534d58a_23 (List.replicate 4 .no) = .clear := by decide
example : check_3795c534d58a_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_3795c534d58a_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文
第三十一条　行业协会商会不得实施下列行为：
（一）强制或者变相强制入会，阻碍会员退会；
（二）在会员间实施歧视性待遇；
（三）通过协商协调、制定行业规则或者其他方式排除、限制竞争；
（四）利用行业影响力，限制会员开展正当的经营活动或者参与社会活动；
（五）违规开展评比、达标、认证、表彰等活动；
（六）法律、法规禁止的其他行为。
分项禁止 · 「行业协会商会不得实施下列行为：」
-/
def check_3795c534d58a_31 := review .prohibition 6
theorem rule_3795c534d58a_31 (xs : List Item) :
    check_3795c534d58a_31 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_3795c534d58a_31 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_3795c534d58a_31 (List.replicate 6 .no) = .clear := by decide
example : check_3795c534d58a_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_3795c534d58a_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第二条　本条例适用于本市行政区域内的计量活动及其监督管理。
本条例所称计量活动，是指建立计量标准器具，进行计量器具检定或者核准，制造、修理、销售、使用计量器具，使用计量单位以及采集、形成、出具、标称、公布计量数据等活动。
地域和事项 · 「本条例适用于本市行政区域内的计量活动及其监督管理。」
-/
def domain_65e3201e740e_2 : Domain := ⟨"上海市", "", "的计量活动及其监督管理", false⟩
def check_65e3201e740e_2 := route domain_65e3201e740e_2
theorem rule_65e3201e740e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65e3201e740e_2 p c fact other = .included ↔ territory domain_65e3201e740e_2 p c ∧
    fact domain_65e3201e740e_2.subject = .yes ∧ (domain_65e3201e740e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65e3201e740e_2 p c fact other
example : check_65e3201e740e_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_65e3201e740e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65e3201e740e_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第三条　本条例适用于本市行政区域内轨道交通的规划、建设、运营及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内轨道交通的规划、建设、运营及其相关的管理活动。」
-/
def domain_a0188ff8101d_3 : Domain := ⟨"上海市", "", "轨道交通的规划、建设、运营及其相关的管理活动", false⟩
def check_a0188ff8101d_3 := route domain_a0188ff8101d_3
theorem rule_a0188ff8101d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0188ff8101d_3 p c fact other = .included ↔ territory domain_a0188ff8101d_3 p c ∧
    fact domain_a0188ff8101d_3.subject = .yes ∧ (domain_a0188ff8101d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0188ff8101d_3 p c fact other
example : check_a0188ff8101d_3 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_a0188ff8101d_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0188ff8101d_3 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第三十一条　在轨道交通设施范围内禁止下列行为：
（一）拦截列车；
（二）擅自进入轨道、隧道等禁止进入的区域；
（三）攀爬或者跨越围墙、栅栏、栏杆、闸机；
（四）强行上下车；
（五）吸烟，随地吐痰、便溺，乱吐口香糖渣，乱扔纸屑等杂物；
（六）擅自涂写、刻画或者张贴；
（七）擅自设摊、停放车辆、堆放杂物、卖艺、散发宣传品或者从事销售活动；
（八）乞讨、躺卧、收捡废旧物品；
（九）携带活禽以及猫、狗（导盲犬除外）等宠物；
（十）携带自行车（含折叠式自行车）进站乘车；
（十一）使用滑板、溜冰鞋；
（十二）违反法律、法规规定的其他行为。
分项禁止 · 「在轨道交通设施范围内禁止下列行为：」
-/
def check_a0188ff8101d_31 := review .prohibition 12
theorem rule_a0188ff8101d_31 (xs : List Item) :
    check_a0188ff8101d_31 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_a0188ff8101d_31 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_a0188ff8101d_31 (List.replicate 12 .no) = .clear := by decide
example : check_a0188ff8101d_31 (List.replicate 12 .unknown) = .pending := by decide
example : check_a0188ff8101d_31 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第二条　本市行政区域内道路交通规划与设施、车辆和驾驶人、道路通行、道路停车、综合治理等活动，适用本条例。
地域和事项 · 「本市行政区域内道路交通规划与设施、车辆和驾驶人、道路通行、道路停车、综合治理等活动，适用本条例。」
-/
def domain_6554fedcb342_2 : Domain := ⟨"上海市", "", "道路交通规划与设施、车辆和驾驶人、道路通行、道路停车、综合治理等活动", false⟩
def check_6554fedcb342_2 := route domain_6554fedcb342_2
theorem rule_6554fedcb342_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6554fedcb342_2 p c fact other = .included ↔ territory domain_6554fedcb342_2 p c ∧
    fact domain_6554fedcb342_2.subject = .yes ∧ (domain_6554fedcb342_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6554fedcb342_2 p c fact other
example : check_6554fedcb342_2 "上海市" "" (fun _ => .yes) .no = .included := by decide
example : check_6554fedcb342_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6554fedcb342_2 "上海市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第三十五条　驾驶非机动车上道路行驶，不得有下列行为：
（一）违反规定，不在非机动车道内行驶或者未靠车行道的右侧行驶；
（二）通过设置有交通信号的路口，不按照交通信号的指示通行；
（三）逆向行驶；
（四）驾驶残疾人机动（电动）轮椅车未随身携带本市残疾人证；
（五）驾驶残疾人机动（电动）轮椅车载人或者驾驶其他非机动车违反国家和本市有关规定载人；
（六）非下肢残疾的人驾驶残疾人机动（电动）轮椅车；
（七）道路交通安全法律、法规规定的其他禁止行为。
倡导驾驶电动自行车、残疾人机动（电动）轮椅车上道路行驶时佩戴安全头盔。
分项禁止 · 「驾驶非机动车上道路行驶，不得有下列行为：」
-/
def check_6554fedcb342_35 := review .prohibition 7
theorem rule_6554fedcb342_35 (xs : List Item) :
    check_6554fedcb342_35 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_6554fedcb342_35 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_6554fedcb342_35 (List.replicate 7 .no) = .clear := by decide
example : check_6554fedcb342_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_6554fedcb342_35 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第三十六条　行人应当遵守下列规定：
（一）在人行道内行走，无人行道或者人行道有障碍物无法行走时，可以在距道路或者障碍物边缘一米宽度内行走；
（二）行人通过路口或者横过道路，应当走人行横道或者过街设施；通过有交通信号灯的人行横道，应当按照交通信号灯指示通行；通过没有交通信号灯、人行横道的路口，或者在没有过街设施的路段横过道路，应当在确认安全后通过；
（三）不得跨越、倚坐道路隔离设施；
（四）道路交通安全法律、法规的其他规定。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_6554fedcb342_36 := review .obligation 4
theorem rule_6554fedcb342_36 (xs : List Item) :
    check_6554fedcb342_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6554fedcb342_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6554fedcb342_36 (List.replicate 4 .yes) = .clear := by decide
example : check_6554fedcb342_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_6554fedcb342_36 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
