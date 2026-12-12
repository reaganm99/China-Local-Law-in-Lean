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

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第三条　市人民代表大会及其常务委员会立法活动应当遵循下列原则：
（一）坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，把党的领导贯彻到立法工作的全过程和各方面；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，引领、推动高质量发展；
（三）符合宪法的规定、原则和精神，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威；
（四）坚持和发展全过程人民民主，体现人民意志，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，增强立法的针对性、适用性和可操作性；
（六）倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，为本市经济社会高质量发展提供法治保障。
分项义务 · 「市人民代表大会及其常务委员会立法活动应当遵循下列原则：」
-/
def check_8d26e9c8970b_3 := review .obligation 7
theorem rule_8d26e9c8970b_3 (xs : List Item) :
    check_8d26e9c8970b_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8d26e9c8970b_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8d26e9c8970b_3 (List.replicate 7 .yes) = .clear := by decide
example : check_8d26e9c8970b_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_8d26e9c8970b_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第二条　本条例适用于本市行政区域内的住宅小区物业服务及其监督管理活动。
本条例所称物业服务人，包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内的住宅小区物业服务及其监督管理活动。」
-/
def domain_f1658a0f6288_2 : Domain := ⟨"湖北省", "黄冈市", "的住宅小区物业服务及其监督管理活动", false⟩
def check_f1658a0f6288_2 := route domain_f1658a0f6288_2
theorem rule_f1658a0f6288_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1658a0f6288_2 p c fact other = .included ↔ territory domain_f1658a0f6288_2 p c ∧
    fact domain_f1658a0f6288_2.subject = .yes ∧ (domain_f1658a0f6288_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1658a0f6288_2 p c fact other
example : check_f1658a0f6288_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_f1658a0f6288_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1658a0f6288_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第五条　住房和城乡建设主管部门负责本行政区域内住宅小区物业服务的监督管理工作，履行下列职责：
（一）制定本行政区域物业服务和管理相关政策并组织实施；
（二）指导街道办事处、乡镇人民政府开展物业服务和管理相关工作；
（三）建立、维护物业服务和管理电子信息平台；
（四）对物业服务质量进行监督管理；
（五）对物业服务人及其从业人员、业主委员会和物业管理委员会进行业务指导、培训和监督管理；
（六）制定业主公约、管理规约、业主大会议事规则、业主委员会工作规则、物业服务合同等示范文本和相关标准；
（七）对物业的使用与维护进行监督管理；
（八）对住宅专项维修资金的交存、使用进行监督管理；
（九）处理物业服务中的投诉和举报；
（十）法律、法规规定的其他职责。
城市管理执法部门依法对住宅小区内违法建设、社会生活噪声扰民、违法饲养家禽家畜以及其他损害市容和环境卫生的行为进行查处。
公安机关依法对住宅小区内扰乱公共秩序、妨害社会管理等违反治安管理的行为进行查处。
发展改革、民政、自然资源和规划、生态环境、应急管理、市场监督管理等主管部门，按照各自职责依法做好物业服务监督管理工作；职责不明确的，由县（市、区）人民政府指定相关部门负责。
分项义务 · 「住房和城乡建设主管部门负责本行政区域内住宅小区物业服务的监督管理工作，履行下列职责：」
-/
def check_f1658a0f6288_5 := review .obligation 10
theorem rule_f1658a0f6288_5 (xs : List Item) :
    check_f1658a0f6288_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f1658a0f6288_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f1658a0f6288_5 (List.replicate 10 .yes) = .clear := by decide
example : check_f1658a0f6288_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_f1658a0f6288_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第六条　街道办事处、乡镇人民政府应当落实属地管理责任，协调、监督辖区内住宅小区物业服务和管理活动，履行下列职责：
（一）组织、指导业主成立业主大会、选举业主委员会；
（二）监督业主大会、业主委员会依法履行职责，组织开展业主委员会评价工作；
（三）建立物业服务和管理联席会议制度，及时协调解决物业服务和管理相关问题；
（四）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡镇人民政府应当落实属地管理责任，协调、监督辖区内住宅小区物业服务和管理活动，履行下列职责：」
-/
def check_f1658a0f6288_6 := review .obligation 4
theorem rule_f1658a0f6288_6 (xs : List Item) :
    check_f1658a0f6288_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f1658a0f6288_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f1658a0f6288_6 (List.replicate 4 .yes) = .clear := by decide
example : check_f1658a0f6288_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_f1658a0f6288_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第十九条　住宅小区有下列情形之一的，可以由街道办事处、乡镇人民政府组建物业管理委员会：
（一）不具备条件成立业主大会；
（二）具备条件成立业主大会，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
物业管理委员会作为临时机构，应当组织业主共同决定物业管理事项，推动符合条件的住宅小区成立业主大会、选举产生业主委员会。
列举情形之一 · 「住宅小区有下列情形之一的，可以由街道办事处、乡镇人民政府组建物业管理委员会：」
-/
def check_f1658a0f6288_19 := review .alternative 3
theorem rule_f1658a0f6288_19 (xs : List Item) :
    check_f1658a0f6288_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f1658a0f6288_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f1658a0f6288_19 (List.replicate 3 .no) = .clear := by decide
example : check_f1658a0f6288_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_f1658a0f6288_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第三十二条　住宅小区内禁止下列行为：
（一）违法修建建筑物、构筑物和装饰物；
（二）破坏或者擅自改变房屋外观；
（三）损坏或者擅自变动房屋承重结构、主体结构；
（四）擅自改变房屋用途；
（五）擅自占用公共门厅、楼梯间、安全出口等公共区域；
（六）擅自占用公共绿地，或者擅自移植、砍伐小区内的树木等；
（七）损坏、挪用、停用消防设施和器材，占用、堵塞、封闭疏散通道、消防通道、消防车操作场地；
（八）不按照规定停放车辆或者占用公共区域长期停放车辆；
（九）从建筑物中抛掷物品；
（十）制造超过规定标准的噪声、振动、光源等；
（十一）擅自架设电线、电缆为车辆充电或者建设车辆充电设施；
（十二）用电梯轿厢运载电动自行车或者携带电动自行车进入室内充电；
（十三）法律法规、管理规约或者业主公约禁止的其他行为。
有前款所列行为的，物业服务人应当及时劝阻、制止；劝阻、制止无效的，及时向有关部门报告。
分项禁止 · 「住宅小区内禁止下列行为：」
-/
def check_f1658a0f6288_32 := review .prohibition 13
theorem rule_f1658a0f6288_32 (xs : List Item) :
    check_f1658a0f6288_32 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_f1658a0f6288_32 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_f1658a0f6288_32 (List.replicate 13 .no) = .clear := by decide
example : check_f1658a0f6288_32 (List.replicate 13 .unknown) = .pending := by decide
example : check_f1658a0f6288_32 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第十八条　养犬人应当遵守下列规定：
（一）不得占用楼顶、楼道、绿地、地下停车场等共有部分饲养犬只；
（二）不得干扰他人正常生活，犬吠影响他人时，应当采取有效措施予以制止；
（三）不得遗弃、虐待犬只；
（四）不得放任或者驱使犬只恐吓、伤害他人；
（五）不得随意弃置死亡犬只；
（六）不得违反法律、法规的其他规定。
犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，先行垫付医疗费用，依法承担相应法律责任。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_e9d04fe8975e_18 := review .obligation 6
theorem rule_e9d04fe8975e_18 (xs : List Item) :
    check_e9d04fe8975e_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e9d04fe8975e_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e9d04fe8975e_18 (List.replicate 6 .yes) = .clear := by decide
example : check_e9d04fe8975e_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_e9d04fe8975e_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第十九条　重点管理区内个人饲养犬只的，携犬只外出应当遵守下列规定：
（一）为犬只佩戴标识牌或者植入电子标识，束犬链（绳），由完全民事行为能力人牵引；
（二）不得携犬只进入单位办公场所、政务便民服务场所、医疗机构诊疗场所、教育机构办学场所、文化体育场所、餐饮场所和候车（船）室、商场、超市等公共场所；
（三）不得乘坐公共交通工具，乘坐出租汽车时经驾驶人、同乘人员同意的除外；
（四）进入电梯等密闭空间或者在人员密集场所，为犬只戴嘴套，或者将犬只装入犬袋（笼）；
（五）即时清除犬只粪便；
（六）避开市民出行高峰时段，并主动避让他人；
（七）法律、法规的其他规定。
重点管理区内单位饲养犬只的，应当实行圈养，不得携犬外出。犬只因免疫接种、登记、诊疗等原因需要离开饲养场所的，应当将其装入犬笼（袋）。
本条第一款第二项规定以外的其他公共场所，其经营者、管理者对携犬只进入作出限制的，应当在出入口设置明显标识。
城市管理执法部门可以根据实际状况，划定城市公园、广场、绿地遛犬区域，并设置明显标识。
分项义务 · 「重点管理区内个人饲养犬只的，携犬只外出应当遵守下列规定：」
-/
def check_e9d04fe8975e_19 := review .obligation 7
theorem rule_e9d04fe8975e_19 (xs : List Item) :
    check_e9d04fe8975e_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e9d04fe8975e_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e9d04fe8975e_19 (List.replicate 7 .yes) = .clear := by decide
example : check_e9d04fe8975e_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_e9d04fe8975e_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文
第二条　本市行政区域内的养老服务及其监督管理等工作，适用本条例。
地域和事项 · 「本市行政区域内的养老服务及其监督管理等工作，适用本条例。」
-/
def domain_2fd93f15a258_2 : Domain := ⟨"湖北省", "黄冈市", "的养老服务及其监督管理等工作", false⟩
def check_2fd93f15a258_2 := route domain_2fd93f15a258_2
theorem rule_2fd93f15a258_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2fd93f15a258_2 p c fact other = .included ↔ territory domain_2fd93f15a258_2 p c ∧
    fact domain_2fd93f15a258_2.subject = .yes ∧ (domain_2fd93f15a258_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2fd93f15a258_2 p c fact other
example : check_2fd93f15a258_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_2fd93f15a258_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2fd93f15a258_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文
第二条　本条例适用于本市行政区域内古树名木的保护管理。
地域和事项 · 「本条例适用于本市行政区域内古树名木的保护管理。」
-/
def domain_0a9fe1ffa936_2 : Domain := ⟨"湖北省", "黄冈市", "古树名木的保护管理", false⟩
def check_0a9fe1ffa936_2 := route domain_0a9fe1ffa936_2
theorem rule_0a9fe1ffa936_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a9fe1ffa936_2 p c fact other = .included ↔ territory domain_0a9fe1ffa936_2 p c ∧
    fact domain_0a9fe1ffa936_2.subject = .yes ∧ (domain_0a9fe1ffa936_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a9fe1ffa936_2 p c fact other
example : check_0a9fe1ffa936_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_0a9fe1ffa936_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a9fe1ffa936_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第二十条　城市公共交通企业重点岗位从业人员，应当符合下列条件：
（一）具有履行岗位职责的能力；
（二）无可能危及运营安全的疾病；
（三）无暴力犯罪和吸毒行为记录；
（四）国务院城市公共交通主管部门规定的其他条件。
除符合前款规定条件外，驾驶员还应当取得相应准驾车型机动车驾驶证。
城市公共交通企业应当依照有关法律、法规的规定，落实对相关人员进行安全背景审查、配备安保人员和相应设施设备等安全防范责任。
分项义务 · 「城市公共交通企业重点岗位从业人员，应当符合下列条件：」
-/
def check_828faf43a59b_20 := review .obligation 4
theorem rule_828faf43a59b_20 (xs : List Item) :
    check_828faf43a59b_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_828faf43a59b_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_828faf43a59b_20 (List.replicate 4 .yes) = .clear := by decide
example : check_828faf43a59b_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_828faf43a59b_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第二十一条　经营机动车清洗场，应当符合下列规定：
（一）有满足清洗车辆所必需的房屋或者场地；
（二）有污水污泥收集处理设施；
（三）不得堵塞排水管道，不得损坏城市道路、排水管道等市政设施；
（四）法律、法规和相关技术规范规定的其他要求。
分项义务 · 「经营机动车清洗场，应当符合下列规定：」
-/
def check_4a8c5ce4c918_21 := review .obligation 4
theorem rule_4a8c5ce4c918_21 (xs : List Item) :
    check_4a8c5ce4c918_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4a8c5ce4c918_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4a8c5ce4c918_21 (List.replicate 4 .yes) = .clear := by decide
example : check_4a8c5ce4c918_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_4a8c5ce4c918_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第三十一条　市容和环境卫生责任区的责任人应当履行下列责任：
（一）保持市容整洁，无占道经营、店外经营、乱贴乱画、乱扔乱倒、乱挂乱晒、乱摆乱放、违规设置牌匾等行为；
（二）保持环境卫生清洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源，水域无明显聚集漂浮物和污染物；
（三）按照规定设置市容和环境卫生设施，保持整洁、完好；
（四）遇有降雪结冰，及时清除冰雪；
（五）法律法规规定的其他市容环境卫生责任。
市容环境卫生责任人有权对责任区内破坏市容环境卫生和损坏环境卫生设施的行为进行劝阻、制止，并通知城市管理执法部门查处。
分项义务 · 「市容和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_4a8c5ce4c918_31 := review .obligation 5
theorem rule_4a8c5ce4c918_31 (xs : List Item) :
    check_4a8c5ce4c918_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4a8c5ce4c918_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4a8c5ce4c918_31 (List.replicate 5 .yes) = .clear := by decide
example : check_4a8c5ce4c918_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_4a8c5ce4c918_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律法规规定，践行社会主义核心价值观要求，维护公序良俗，传承优秀传统文化，弘扬时代新风，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_32969c8180e7_2 : Domain := ⟨"湖北省", "黄冈市", "的文明行为促进及其相关工作", false⟩
def check_32969c8180e7_2 := route domain_32969c8180e7_2
theorem rule_32969c8180e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32969c8180e7_2 p c fact other = .included ↔ territory domain_32969c8180e7_2 p c ∧
    fact domain_32969c8180e7_2.subject = .yes ∧ (domain_32969c8180e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32969c8180e7_2 p c fact other
example : check_32969c8180e7_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_32969c8180e7_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32969c8180e7_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文
第二条　本条例适用于本市行政区域内的畜禽养殖污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的畜禽养殖污染防治及其监督管理活动。」
-/
def domain_6d3924ce6023_2 : Domain := ⟨"湖北省", "黄冈市", "的畜禽养殖污染防治及其监督管理活动", false⟩
def check_6d3924ce6023_2 := route domain_6d3924ce6023_2
theorem rule_6d3924ce6023_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d3924ce6023_2 p c fact other = .included ↔ territory domain_6d3924ce6023_2 p c ∧
    fact domain_6d3924ce6023_2.subject = .yes ∧ (domain_6d3924ce6023_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d3924ce6023_2 p c fact other
example : check_6d3924ce6023_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_6d3924ce6023_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d3924ce6023_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文
第二十二条　建立白莲河库区水环境保护联席会议制度。联席会议由市人民政府负责人召集，成员单位由市人民政府相关部门和涉库的县人民政府组成，日常工作由白莲河库区管理机构承担。联席会议履行下列职责：
（一）督促、协调白莲河生态保护和绿色发展示范区建设总体规划的实施；
（二）协调水库水位水量保持工作；
（三）协调库区污染综合整治工作；
（四）督促库区重大水环境污染事故查处工作；
（五）督促不符合库区水环境保护和污染防治要求的项目及设施的搬迁、关闭、拆除工作；
（六）协调解决白莲河库区水环境保护中的补偿事宜；
（七）需要协调解决的其他事项。
分项义务 · 「联席会议履行下列职责：」
-/
def check_4d5783b3d225_22 := review .obligation 7
theorem rule_4d5783b3d225_22 (xs : List Item) :
    check_4d5783b3d225_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4d5783b3d225_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4d5783b3d225_22 (List.replicate 7 .yes) = .clear := by decide
example : check_4d5783b3d225_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_4d5783b3d225_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文
第二条　本市行政区域内预防、发现、制止和查处违法建设，适用本条例。
地域和事项 · 「本市行政区域内预防、发现、制止和查处违法建设，适用本条例。」
-/
def domain_3d4d48a10e05_2 : Domain := ⟨"湖北省", "黄冈市", "预防、发现、制止和查处违法建设", false⟩
def check_3d4d48a10e05_2 := route domain_3d4d48a10e05_2
theorem rule_3d4d48a10e05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d4d48a10e05_2 p c fact other = .included ↔ territory domain_3d4d48a10e05_2 p c ∧
    fact domain_3d4d48a10e05_2.subject = .yes ∧ (domain_3d4d48a10e05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d4d48a10e05_2 p c fact other
example : check_3d4d48a10e05_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_3d4d48a10e05_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d4d48a10e05_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文
第二条　本市行政区域内的革命遗址遗迹保护活动，适用本条例。
地域和事项 · 「本市行政区域内的革命遗址遗迹保护活动，适用本条例。」
-/
def domain_4b8fcd4debff_2 : Domain := ⟨"湖北省", "黄冈市", "的革命遗址遗迹保护活动", false⟩
def check_4b8fcd4debff_2 := route domain_4b8fcd4debff_2
theorem rule_4b8fcd4debff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b8fcd4debff_2 p c fact other = .included ↔ territory domain_4b8fcd4debff_2 p c ∧
    fact domain_4b8fcd4debff_2.subject = .yes ∧ (domain_4b8fcd4debff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b8fcd4debff_2 p c fact other
example : check_4b8fcd4debff_2 "湖北省" "黄冈市" (fun _ => .yes) .no = .included := by decide
example : check_4b8fcd4debff_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b8fcd4debff_2 "湖北省" "黄冈市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文
第二十一条　革命遗址遗迹管护责任人应当履行下列责任：
（一）学习宣传文物保护法律法规；
（二）开展日常巡查；
（三）落实防火、防盗、防破坏等安全措施，发现安全险情时，应当立即采取抢救措施并向有关部门报告；
（四）保持革命遗址遗迹原状，不得损毁或者擅自改建、拆除其所依存的建筑物、构筑物及其他设施；
（五）发现破坏革命遗址遗迹行为的，及时报告；
（六）进行日常保养与维护，承担日常修缮或者配合相关部门开展维修工作。管护责任人不具备修缮能力的，由县级以上人民政府依法给予资助。
分项义务 · 「革命遗址遗迹管护责任人应当履行下列责任：」
-/
def check_4b8fcd4debff_21 := review .obligation 6
theorem rule_4b8fcd4debff_21 (xs : List Item) :
    check_4b8fcd4debff_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4b8fcd4debff_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4b8fcd4debff_21 (List.replicate 6 .yes) = .clear := by decide
example : check_4b8fcd4debff_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_4b8fcd4debff_21 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
