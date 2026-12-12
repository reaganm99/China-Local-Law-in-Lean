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

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第十七条　   携带犬只外出的，应当遵守下列规定：
（一）由完全民事行为能力人牵引；
（二）为犬只佩戴犬牌；
（三）用长度不超过一点五米的犬链（绳）牵引；
（四）避让行人；
（五）在楼道、电梯以及人员密集场所，采取怀抱犬只、收紧犬链（绳）、佩戴嘴套或者装入犬笼犬袋等防护措施；
（六）即时清除犬只粪便；
（七）法律、法规的其他规定。
重点管理区的单位饲养禁养犬，应当圈（拴）养，不得外出遛犬，不得放任犬只离开本单位；因登记、免疫、诊疗等原因确需离开的，应当佩戴嘴套或者装入犬笼犬袋。
分项义务 · 「携带犬只外出的，应当遵守下列规定：」
-/
def check_eca105f5abf1_17 := review .obligation 7
theorem rule_eca105f5abf1_17 (xs : List Item) :
    check_eca105f5abf1_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eca105f5abf1_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eca105f5abf1_17 (List.replicate 7 .yes) = .clear := by decide
example : check_eca105f5abf1_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_eca105f5abf1_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文
第二条　本条例适用于本市行政区域内的城市管理行政执法活动。
地域和事项 · 「本条例适用于本市行政区域内的城市管理行政执法活动。」
-/
def domain_dd412df72c76_2 : Domain := ⟨"安徽省", "六安市", "的城市管理行政执法活动", false⟩
def check_dd412df72c76_2 := route domain_dd412df72c76_2
theorem rule_dd412df72c76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd412df72c76_2 p c fact other = .included ↔ territory domain_dd412df72c76_2 p c ∧
    fact domain_dd412df72c76_2.subject = .yes ∧ (domain_dd412df72c76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd412df72c76_2 p c fact other
example : check_dd412df72c76_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_dd412df72c76_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd412df72c76_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规，以社会主义核心价值观为引领，符合社会主义道德要求，维护公序良俗，体现社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_31e7b31fb763_2 : Domain := ⟨"安徽省", "六安市", "的文明行为促进工作", false⟩
def check_31e7b31fb763_2 := route domain_31e7b31fb763_2
theorem rule_31e7b31fb763_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31e7b31fb763_2 p c fact other = .included ↔ territory domain_31e7b31fb763_2 p c ∧
    fact domain_31e7b31fb763_2.subject = .yes ∧ (domain_31e7b31fb763_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31e7b31fb763_2 p c fact other
example : check_31e7b31fb763_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_31e7b31fb763_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31e7b31fb763_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文
第二条　本条例适用于本市行政区域内海绵城市的规划、建设、维护和管理等活动。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划、建设、维护和管理等活动。」
-/
def domain_f5a665315370_2 : Domain := ⟨"安徽省", "六安市", "海绵城市的规划、建设、维护和管理等活动", false⟩
def check_f5a665315370_2 := route domain_f5a665315370_2
theorem rule_f5a665315370_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5a665315370_2 p c fact other = .included ↔ territory domain_f5a665315370_2 p c ∧
    fact domain_f5a665315370_2.subject = .yes ∧ (domain_f5a665315370_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5a665315370_2 p c fact other
example : check_f5a665315370_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_f5a665315370_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5a665315370_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文
第二十二条　运行维护单位应当履行下列义务：
（一）建立健全海绵城市设施维护管理制度和操作规程，配备相应的维护人员，做好人员培训；
（二）对海绵城市设施进行登记，对隐蔽工程和存在安全风险的海绵城市设施进行标识；
（三）开展日常监测、巡查、养护和维修；
（四）制定应对暴雨、暴雪、台风等特殊天气的应急处置预案；
（五）法律法规规定的其他义务。
分项义务 · 「运行维护单位应当履行下列义务：」
-/
def check_f5a665315370_22 := review .obligation 5
theorem rule_f5a665315370_22 (xs : List Item) :
    check_f5a665315370_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f5a665315370_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f5a665315370_22 (List.replicate 5 .yes) = .clear := by decide
example : check_f5a665315370_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_f5a665315370_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文
第二十三条　任何单位和个人不得有下列危害海绵城市设施的行为：
（一）向海绵城市设施倾倒垃圾、泔水、渣土、施工泥浆等易堵塞物；
（二）向海绵城市设施倾倒排放易燃易爆或者腐蚀性气体液体、烹饪油烟及其他有毒有害污染物质；
（三）损毁、穿凿或者擅自挖掘、拆除、改动、占用海绵城市设施；
（四）其他危害海绵城市设施的行为。
确因工程建设等需要，挖掘、拆除、改动、占用海绵城市设施的，建设单位应当征得所有权人或者运行维护单位同意，依法报经相关行政主管部门批准，并承担恢复、改建和采取临时措施的费用。
分项禁止 · 「任何单位和个人不得有下列危害海绵城市设施的行为：」
-/
def check_f5a665315370_23 := review .prohibition 4
theorem rule_f5a665315370_23 (xs : List Item) :
    check_f5a665315370_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f5a665315370_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f5a665315370_23 (List.replicate 4 .no) = .clear := by decide
example : check_f5a665315370_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_f5a665315370_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文
第二条　本条例适用于本市行政区域内燃放烟花爆竹及其相关安全管理活动。
地域和事项 · 「本条例适用于本市行政区域内燃放烟花爆竹及其相关安全管理活动。」
-/
def domain_3dffe9e86d10_2 : Domain := ⟨"安徽省", "六安市", "燃放烟花爆竹及其相关安全管理活动", false⟩
def check_3dffe9e86d10_2 := route domain_3dffe9e86d10_2
theorem rule_3dffe9e86d10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3dffe9e86d10_2 p c fact other = .included ↔ territory domain_3dffe9e86d10_2 p c ∧
    fact domain_3dffe9e86d10_2.subject = .yes ∧ (domain_3dffe9e86d10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3dffe9e86d10_2 p c fact other
example : check_3dffe9e86d10_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_3dffe9e86d10_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3dffe9e86d10_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文
第十条　在允许燃放的区域、地点、时间燃放烟花爆竹，应当遵守下列规定：
（一）不得将点燃的烟花爆竹向人员、车辆、建筑物、构筑物、窨井、饮用水水源地投射或者抛掷；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）未经许可不得燃放专业燃放类烟花爆竹；
（四）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
分项义务 · 「在允许燃放的区域、地点、时间燃放烟花爆竹，应当遵守下列规定：」
-/
def check_3dffe9e86d10_10 := review .obligation 4
theorem rule_3dffe9e86d10_10 (xs : List Item) :
    check_3dffe9e86d10_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3dffe9e86d10_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3dffe9e86d10_10 (List.replicate 4 .yes) = .clear := by decide
example : check_3dffe9e86d10_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_3dffe9e86d10_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第二条　本条例适用于本市行政区域内的物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的物业管理活动及其监督管理。」
-/
def domain_f884e4c798b8_2 : Domain := ⟨"安徽省", "六安市", "的物业管理活动及其监督管理", false⟩
def check_f884e4c798b8_2 := route domain_f884e4c798b8_2
theorem rule_f884e4c798b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f884e4c798b8_2 p c fact other = .included ↔ territory domain_f884e4c798b8_2 p c ∧
    fact domain_f884e4c798b8_2.subject = .yes ∧ (domain_f884e4c798b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f884e4c798b8_2 p c fact other
example : check_f884e4c798b8_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_f884e4c798b8_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f884e4c798b8_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第五条　市人民政府物业管理行政主管部门负责全市物业管理活动的监督管理工作，履行下列职责：
（一）拟定、制定和宣传物业管理相关政策措施；
（二）指导县区依法开展物业管理相关工作；
（三）实施物业管理诚信档案制度；
（四）指导、监督建筑物及其附属设施的维修资金（以下简称专项维修资金）管理工作；
（五）指导、监督物业管理招投标活动，指导和规范物业管理市场行为、重大物业管理纠纷与投诉的处理；
（六）建立健全物业管理相关培训体系；
（七）法律、法规规定的其他职责。
分项义务 · 「市人民政府物业管理行政主管部门负责全市物业管理活动的监督管理工作，履行下列职责：」
-/
def check_f884e4c798b8_5 := review .obligation 7
theorem rule_f884e4c798b8_5 (xs : List Item) :
    check_f884e4c798b8_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f884e4c798b8_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f884e4c798b8_5 (List.replicate 7 .yes) = .clear := by decide
example : check_f884e4c798b8_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_f884e4c798b8_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第六条　县级人民政府物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）指导街道办事处、乡镇人民政府依法开展物业管理相关工作；
（二）监督管理物业管理招投标活动；
（三）负责临时管理规约、物业服务合同、承接查验、业主委员会等有关材料备案；
（四）负责专项维修资金的归集、管理和使用审核；
（五）采集、记录物业服务企业信用信息；
（六）法律、法规规定的其他职责。
分项义务 · 「县级人民政府物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_f884e4c798b8_6 := review .obligation 6
theorem rule_f884e4c798b8_6 (xs : List Item) :
    check_f884e4c798b8_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f884e4c798b8_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f884e4c798b8_6 (List.replicate 6 .yes) = .clear := by decide
example : check_f884e4c798b8_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_f884e4c798b8_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第八条　街道办事处、乡镇人民政府应当履行下列职责：
（一）指导和协助业主大会的成立、业主委员会的选举；
（二）指导监督业主大会、业主委员会开展工作；
（三）协调物业管理与社区管理、社区服务之间关系，调处业主、业主委员会、物业使用人、物业服务企业在物业管理活动中的纠纷；
（四）考核辖区内物业服务企业服务质量；
（五）指导前期物业服务企业的选聘，协调和监督物业服务企业的交接；
（六）召集物业管理联席会议，协调解决物业管理重大事项；
（七）协调和监督老旧小区物业管理；
（八）按照要求报送物业管理有关信息；
（九）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡镇人民政府应当履行下列职责：」
-/
def check_f884e4c798b8_8 := review .obligation 9
theorem rule_f884e4c798b8_8 (xs : List Item) :
    check_f884e4c798b8_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f884e4c798b8_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f884e4c798b8_8 (List.replicate 9 .yes) = .clear := by decide
example : check_f884e4c798b8_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_f884e4c798b8_8 (List.replicate 8 .no) = .wrongCount := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文
第二条　本条例适用于本市行政区域内生活垃圾分类投放、收集、运输、处理及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾分类投放、收集、运输、处理及其监督管理等活动。」
-/
def domain_fd6373e643ed_2 : Domain := ⟨"安徽省", "六安市", "生活垃圾分类投放、收集、运输、处理及其监督管理等活动", false⟩
def check_fd6373e643ed_2 := route domain_fd6373e643ed_2
theorem rule_fd6373e643ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd6373e643ed_2 p c fact other = .included ↔ territory domain_fd6373e643ed_2 p c ∧
    fact domain_fd6373e643ed_2.subject = .yes ∧ (domain_fd6373e643ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd6373e643ed_2 p c fact other
example : check_fd6373e643ed_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_fd6373e643ed_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd6373e643ed_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文
第十七条　生活垃圾分类收集、运输单位应当遵守下列规定：
（一）按照规定配备作业人员和生活垃圾分类收集、运输设备，设置分类收运标志，并安装行驶及装卸记录仪；
（二）按照环境卫生作业标准和作业规范，在规定时间内及时分类收运生活垃圾；
（三）收集、运输车辆应当实行密闭化运输，不得沿途丢弃、遗撒生活垃圾或者滴漏污水；
（四）及时复位收集设施，清理作业场地，保持收集设施、运输车辆和周边环境干净整洁；
（五）生活垃圾经过转运站转运的，应当密闭存放、及时转运，做到日产日清；
（六）建立生活垃圾分类收集、运输管理台账，记录生活垃圾来源、种类、数量、流向等；
（七）不得擅自停业、歇业；
（八）法律、法规的其他规定。
可回收物、有害垃圾实行定期或者预约收集、运输；厨余垃圾、其他垃圾实行每日定时定点收集、运输，因特殊情况确需及时收集、运输的，应当及时收集、运输。
分项义务 · 「生活垃圾分类收集、运输单位应当遵守下列规定：」
-/
def check_fd6373e643ed_17 := review .obligation 8
theorem rule_fd6373e643ed_17 (xs : List Item) :
    check_fd6373e643ed_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fd6373e643ed_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fd6373e643ed_17 (List.replicate 8 .yes) = .clear := by decide
example : check_fd6373e643ed_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_fd6373e643ed_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文
第十八条　生活垃圾分类处理单位应当遵守下列规定：
（一）按照国家有关规定和技术标准，分类处理生活垃圾；
（二）按照规定配置生活垃圾处理设施设备，保持设施设备正常运行；
（三）按照规定处置生活垃圾处理过程中产生的污水、废气、残渣、粉尘等，防止二次污染；
（四）建立生活垃圾处理台账，记录生活垃圾的时间、来源、数量及资源化利用产品的种类、数量、流向等情况，并按照规定报送；
（五）不得擅自停业、歇业；
（六）法律、法规的其他规定。
分项义务 · 「生活垃圾分类处理单位应当遵守下列规定：」
-/
def check_fd6373e643ed_18 := review .obligation 6
theorem rule_fd6373e643ed_18 (xs : List Item) :
    check_fd6373e643ed_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fd6373e643ed_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fd6373e643ed_18 (List.replicate 6 .yes) = .clear := by decide
example : check_fd6373e643ed_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_fd6373e643ed_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第二条　本条例适用于本市行政区域内电梯使用以及与电梯使用安全相关的安装、改造、修理、维护保养、检验、检测、安全评估、应急处置、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内电梯使用以及与电梯使用安全相关的安装、改造、修理、维护保养、检验、检测、安全评估、应急处置、监督管理等活动。」
-/
def domain_20a50979c7ae_2 : Domain := ⟨"安徽省", "六安市", "电梯使用以及与电梯使用安全相关的安装、改造、修理、维护保养、检验、检测、安全评估、应急处置、监督管理等活动", false⟩
def check_20a50979c7ae_2 := route domain_20a50979c7ae_2
theorem rule_20a50979c7ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20a50979c7ae_2 p c fact other = .included ↔ territory domain_20a50979c7ae_2 p c ∧
    fact domain_20a50979c7ae_2.subject = .yes ∧ (domain_20a50979c7ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20a50979c7ae_2 p c fact other
example : check_20a50979c7ae_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_20a50979c7ae_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20a50979c7ae_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第五条　新安装的电梯，建设单位应当履行下列义务：
（一）电梯机房、井道、底坑等土建工程应当符合国家标准和建设工程设计要求；
（二）电梯选型配置应当与建筑结构、使用需求相适应，满足急救、消防、无障碍通行等要求；
（三）机房应当安装空气调节器等通风、降温设施；
（四）按照规定配置电梯应急电源或者断电平层装置；
（五）实现电梯轿厢内公共移动通信网络信号覆盖，安装电梯故障监测系统；
（六）公众聚集场所和住宅小区电梯，应当安装符合规定的视频监控设施；
（七）法律法规和有关安全技术规范规定的其他义务。
分项义务 · 「新安装的电梯，建设单位应当履行下列义务：」
-/
def check_20a50979c7ae_5 := review .obligation 7
theorem rule_20a50979c7ae_5 (xs : List Item) :
    check_20a50979c7ae_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_20a50979c7ae_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_20a50979c7ae_5 (List.replicate 7 .yes) = .clear := by decide
example : check_20a50979c7ae_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_20a50979c7ae_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第九条　电梯乘用人应当按照安全注意事项，正确使用电梯，不得有下列行为：
（一）采用非正常手段开关电梯层门、轿厢门；
（二）乘用明示停止使用或者明示处于非正常状态下的电梯；
（三）毁坏或者拆除电梯标志、标识、电梯零部件及其附属设施；
（四）运载超过核定载重量的货物或者乘用超载电梯；
（五）携带易燃、易爆等危险物品；
（六）在电梯内蹦跳、打闹、吸烟、便溺、乱扔垃圾，或者在运行的自动扶梯、自动人行道攀爬、逆行以及在其出入口滞留；
（七）使用载人电梯运载电动车及其电池；
（八）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全乘用电梯的监护义务。
分项禁止 · 「电梯乘用人应当按照安全注意事项，正确使用电梯，不得有下列行为：」
-/
def check_20a50979c7ae_9 := review .prohibition 8
theorem rule_20a50979c7ae_9 (xs : List Item) :
    check_20a50979c7ae_9 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_20a50979c7ae_9 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_20a50979c7ae_9 (List.replicate 8 .no) = .clear := by decide
example : check_20a50979c7ae_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_20a50979c7ae_9 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十四条　电梯有下列情形之一，需要继续使用的，使用单位应当委托有电梯检验检测资质的机构或者原制造单位进行安全评估：
（一）故障频率高，影响正常使用或者存在严重事故隐患的；
（二）曾受水灾、火灾、雷击、地震等灾害影响的；
（三）使用年限超过十五年的；
（四）其他需要进行安全评估的。
电梯经安全评估后，评估结论认为可以继续使用的，方可继续使用；评估结论认为需要改造或者修理的，在完成改造或者修理后，方可继续使用。按照规定需要变更使用登记的，应当办理变更登记。
列举情形之一 · 「电梯有下列情形之一，需要继续使用的，使用单位应当委托有电梯检验检测资质的机构或者原制造单位进行安全评估：」
-/
def check_20a50979c7ae_14 := review .alternative 4
theorem rule_20a50979c7ae_14 (xs : List Item) :
    check_20a50979c7ae_14 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_20a50979c7ae_14 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_20a50979c7ae_14 (List.replicate 4 .no) = .clear := by decide
example : check_20a50979c7ae_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_20a50979c7ae_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文
第二条　本条例适用于本市行政区域内矛盾纠纷预防化解工作及有关活动。
地域和事项 · 「本条例适用于本市行政区域内矛盾纠纷预防化解工作及有关活动。」
-/
def domain_9f4c4a6d8c16_2 : Domain := ⟨"安徽省", "六安市", "矛盾纠纷预防化解工作及有关活动", false⟩
def check_9f4c4a6d8c16_2 := route domain_9f4c4a6d8c16_2
theorem rule_9f4c4a6d8c16_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f4c4a6d8c16_2 p c fact other = .included ↔ territory domain_9f4c4a6d8c16_2 p c ∧
    fact domain_9f4c4a6d8c16_2.subject = .yes ∧ (domain_9f4c4a6d8c16_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f4c4a6d8c16_2 p c fact other
example : check_9f4c4a6d8c16_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_9f4c4a6d8c16_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f4c4a6d8c16_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文
第二条　本条例适用于本市行政区域内革命遗址遗迹的认定、保护、管理和利用等活动。
本条例所称革命遗址遗迹，是指五四运动以来，与中国共产党团结带领各族人民进行革命活动有关的列入保护名录的遗址、遗迹和纪念设施。主要包括：
（一）重要机构、重要会议的旧址、遗址；
（二）重要人物故居、旧居、活动地或者安葬地；
（三）重要事件和重要战斗的遗址、遗迹；
（四）具有重要影响的烈士事迹发生地或者烈士纪念设施；
（五）其他与革命活动有关的遗址、遗迹和纪念设施。
属于文物保护单位或者烈士纪念设施的革命遗址遗迹，相关法律法规已有规定的，应当遵守其规定。
地域和事项 · 「本条例适用于本市行政区域内革命遗址遗迹的认定、保护、管理和利用等活动。」
-/
def domain_11cf1ac2f1c6_2 : Domain := ⟨"安徽省", "六安市", "革命遗址遗迹的认定、保护、管理和利用等活动", false⟩
def check_11cf1ac2f1c6_2 := route domain_11cf1ac2f1c6_2
theorem rule_11cf1ac2f1c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11cf1ac2f1c6_2 p c fact other = .included ↔ territory domain_11cf1ac2f1c6_2 p c ∧
    fact domain_11cf1ac2f1c6_2.subject = .yes ∧ (domain_11cf1ac2f1c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11cf1ac2f1c6_2 p c fact other
example : check_11cf1ac2f1c6_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_11cf1ac2f1c6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11cf1ac2f1c6_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第二条　本条例适用于本市行政区域内城乡饮用水水源环境的保护。
本条例所称饮用水水源是指用于城乡集中式供水的河流、湖泊、水库、渠道、水井等地表水水源和地下水水源。
农村分散式饮用水水源环境的保护和管理，依照有关法律、法规执行。
地域和事项 · 「本条例适用于本市行政区域内城乡饮用水水源环境的保护。」
-/
def domain_6db625576631_2 : Domain := ⟨"安徽省", "六安市", "城乡饮用水水源环境的保护", false⟩
def check_6db625576631_2 := route domain_6db625576631_2
theorem rule_6db625576631_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6db625576631_2 p c fact other = .included ↔ territory domain_6db625576631_2 p c ∧
    fact domain_6db625576631_2.subject = .yes ∧ (domain_6db625576631_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6db625576631_2 p c fact other
example : check_6db625576631_2 "安徽省" "六安市" (fun _ => .yes) .no = .included := by decide
example : check_6db625576631_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6db625576631_2 "安徽省" "六安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第十一条　在饮用水水源二级保护区内，除遵守本条例第十条的规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放化工原料、危险化学品、矿物油类以及有毒有害矿产品；
（四）从事网箱养殖、规模化畜禽养殖、施用农药；
（五）从事经营性取土和采矿（砂）等活动；
（六）非因必经航道通航需要，航行、停泊汽柴油等燃料动力船舶；
（七）在水体放养畜禽、捕捞、投放饵料垂钓；
（八）丢弃或者掩埋动物尸体；
（九）洗刷车辆和其他物品。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
在饮用水水源二级保护区内从事旅游等活动的，应当采取措施，防止污染饮用水水体。
分项禁止 · 「在饮用水水源二级保护区内，除遵守本条例第十条的规定外，还禁止下列行为：」
-/
def check_6db625576631_11 := review .prohibition 9
theorem rule_6db625576631_11 (xs : List Item) :
    check_6db625576631_11 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_6db625576631_11 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_6db625576631_11 (List.replicate 9 .no) = .clear := by decide
example : check_6db625576631_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_6db625576631_11 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第十二条　在饮用水水源一级保护区内，除遵守本条例第十条、第十一条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事畜禽养殖、施用化肥的种植以及旅游、游泳、垂钓、水上训练、露营、野炊等可能污染饮用水水源的行为；
（三）停泊与保护水源无关的船舶；
（四）堆放工业废渣、生活垃圾和其他废弃物。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
一级保护区内的居民由县级人民政府逐步组织搬迁。
分项禁止 · 「在饮用水水源一级保护区内，除遵守本条例第十条、第十一条的规定外，还禁止下列行为：」
-/
def check_6db625576631_12 := review .prohibition 4
theorem rule_6db625576631_12 (xs : List Item) :
    check_6db625576631_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_6db625576631_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_6db625576631_12 (List.replicate 4 .no) = .clear := by decide
example : check_6db625576631_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_6db625576631_12 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
