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

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文
第二条　本条例适用于本市行政区域内促进乡村旅游产业发展的规划开发、扶持培育、发展保障、监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内促进乡村旅游产业发展的规划开发、扶持培育、发展保障、监督管理等活动。」
-/
def domain_35e5170346a1_2 : Domain := ⟨"吉林省", "白城市", "促进乡村旅游产业发展的规划开发、扶持培育、发展保障、监督管理等活动", false⟩
def check_35e5170346a1_2 := route domain_35e5170346a1_2
theorem rule_35e5170346a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_35e5170346a1_2 p c fact other = .included ↔ territory domain_35e5170346a1_2 p c ∧
    fact domain_35e5170346a1_2.subject = .yes ∧ (domain_35e5170346a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_35e5170346a1_2 p c fact other
example : check_35e5170346a1_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_35e5170346a1_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_35e5170346a1_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第二条　本条例适用于本市行政区域内的农村人居环境治理及其有关管理活动。
本条例所称农村人居环境治理是指以村容村貌提升、厕所改造、垃圾和农业废弃物治理以及生活污水治理为主要内容，对农村人居环境进行规划、建设、整治、管护和监督等活动。
地域和事项 · 「本条例适用于本市行政区域内的农村人居环境治理及其有关管理活动。」
-/
def domain_b649b4c03e2e_2 : Domain := ⟨"吉林省", "白城市", "的农村人居环境治理及其有关管理活动", false⟩
def check_b649b4c03e2e_2 := route domain_b649b4c03e2e_2
theorem rule_b649b4c03e2e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b649b4c03e2e_2 p c fact other = .included ↔ territory domain_b649b4c03e2e_2 p c ∧
    fact domain_b649b4c03e2e_2.subject = .yes ∧ (domain_b649b4c03e2e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b649b4c03e2e_2 p c fact other
example : check_b649b4c03e2e_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_b649b4c03e2e_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b649b4c03e2e_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文
第三十四条　农村垃圾的日常管理应当遵守下列规定：
（一）定期清运，对已经分类的生活垃圾分装运输；
（二）运输垃圾的车辆应当采取苫盖、密闭等措施，防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（三）及时清理作业场地，保持垃圾中转站、垃圾转运房（点）和周边环境干净整洁；
（四）其他法律、法规的有关规定。
分项义务 · 「农村垃圾的日常管理应当遵守下列规定：」
-/
def check_b649b4c03e2e_34 := review .obligation 4
theorem rule_b649b4c03e2e_34 (xs : List Item) :
    check_b649b4c03e2e_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b649b4c03e2e_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b649b4c03e2e_34 (List.replicate 4 .yes) = .clear := by decide
example : check_b649b4c03e2e_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_b649b4c03e2e_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文
第二条　本市行政区域内城市建成区的农贸市场规划、建设、经营、监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城市建成区的农贸市场规划、建设、经营、监督管理等活动，适用本条例。」
-/
def domain_52ca4ea54e95_2 : Domain := ⟨"吉林省", "白城市", "城市建成区的农贸市场规划、建设、经营、监督管理等活动", false⟩
def check_52ca4ea54e95_2 := route domain_52ca4ea54e95_2
theorem rule_52ca4ea54e95_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52ca4ea54e95_2 p c fact other = .included ↔ territory domain_52ca4ea54e95_2 p c ∧
    fact domain_52ca4ea54e95_2.subject = .yes ∧ (domain_52ca4ea54e95_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52ca4ea54e95_2 p c fact other
example : check_52ca4ea54e95_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_52ca4ea54e95_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52ca4ea54e95_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文
第二条　本条例适用于本市行政区域内反餐饮浪费的宣传教育、监督管理及相关活动。
地域和事项 · 「本条例适用于本市行政区域内反餐饮浪费的宣传教育、监督管理及相关活动。」
-/
def domain_771c1fab33d0_2 : Domain := ⟨"吉林省", "白城市", "反餐饮浪费的宣传教育、监督管理及相关活动", false⟩
def check_771c1fab33d0_2 := route domain_771c1fab33d0_2
theorem rule_771c1fab33d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_771c1fab33d0_2 p c fact other = .included ↔ territory domain_771c1fab33d0_2 p c ∧
    fact domain_771c1fab33d0_2.subject = .yes ∧ (domain_771c1fab33d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_771c1fab33d0_2 p c fact other
example : check_771c1fab33d0_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_771c1fab33d0_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_771c1fab33d0_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文
第十条　餐饮服务经营者应当遵守下列规定：
（一）加强食材采购、储存、加工的精细化管理，按需采购，合理加工；
（二）将节约餐饮、反对浪费纳入从业人员培训内容；
（三）将防止食品浪费理念纳入菜单设计，合理确定数量、分量，提供小份餐、小量组合等不同规格选择，引导消费者根据用餐人数理性点餐；
（四）主动对消费者进行防止餐饮浪费提示提醒，在醒目位置张贴或者摆放反餐饮浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐；
（五）不得诱导、误导消费者超量点餐；
（六）引导消费者参与“光盘行动”，提示消费者餐后打包带走剩余饭菜，并提供打包服务；
（七）提供团体用餐服务的，应当科学设计菜单，合理安排宴席流程和餐台数量；
（八）提供自助餐服务的，主动告知消费规则和反餐饮浪费要求，提醒消费者按需、少量、分次取餐；
（九）通过餐饮外卖平台提供服务的，在平台页面上向消费者提供餐品分量、规格、建议食用人数等信息内容；
（十）法律、法规其他有关规定。
分项义务 · 「餐饮服务经营者应当遵守下列规定：」
-/
def check_771c1fab33d0_10 := review .obligation 10
theorem rule_771c1fab33d0_10 (xs : List Item) :
    check_771c1fab33d0_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_771c1fab33d0_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_771c1fab33d0_10 (List.replicate 10 .yes) = .clear := by decide
example : check_771c1fab33d0_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_771c1fab33d0_10 (List.replicate 9 .no) = .wrongCount := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十八条　携带犬只出户，应当遵守下列规定：
（一）为犬只佩戴智能犬只识别牌；
（二）用长度1.5米以下且不具有伸缩性的犬绳牵领犬只；
（三）主动避让他人；
（四）即时制止犬只吠叫和攻击行为；
（五）即时清理犬只粪便和呕吐物；
（六）不得由无民事行为能力人或者限制民事行为能力人单独携带犬只；
（七）进入楼道、电梯等拥挤场所应当为犬只佩戴嘴套等防护器具，或者近身约束犬只。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_811d9e33df94_18 := review .obligation 7
theorem rule_811d9e33df94_18 (xs : List Item) :
    check_811d9e33df94_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_811d9e33df94_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_811d9e33df94_18 (List.replicate 7 .yes) = .clear := by decide
example : check_811d9e33df94_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_811d9e33df94_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第十九条　养犬人应当依法文明养犬，不得实施下列行为：
（一）放任犬吠影响他人正常生活；
（二）放任、驱使犬只恐吓、伤害他人；
（三）放任犬只影响交通秩序和安全；
（四）侵占楼道、绿地等居民住宅小区公共区域饲养犬只；
（五）遗弃犬只；
（六）虐待犬只；
（七）法律、法规规定不得实施的其他行为。
分项禁止 · 「养犬人应当依法文明养犬，不得实施下列行为：」
-/
def check_811d9e33df94_19 := review .prohibition 7
theorem rule_811d9e33df94_19 (xs : List Item) :
    check_811d9e33df94_19 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_811d9e33df94_19 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_811d9e33df94_19 (List.replicate 7 .no) = .clear := by decide
example : check_811d9e33df94_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_811d9e33df94_19 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文
第二十八条　从事犬只诊疗和经营活动的，应当遵守下列规定：
（一）除免疫、诊疗、配种和交易外，不得将犬只带出经营场所；
（二）对经营的犬只进行狂犬病免疫接种；
（三）对干扰他人正常工作和生活的犬吠，采取有效措施即时制止；
（四）建立病死犬只处理台账和记录，并至少保存两年；
（五）法律、法规的其他规定。
分项义务 · 「从事犬只诊疗和经营活动的，应当遵守下列规定：」
-/
def check_811d9e33df94_28 := review .obligation 5
theorem rule_811d9e33df94_28 (xs : List Item) :
    check_811d9e33df94_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_811d9e33df94_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_811d9e33df94_28 (List.replicate 5 .yes) = .clear := by decide
example : check_811d9e33df94_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_811d9e33df94_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文
第十六条　旅游区内的游客和其他人员，应当自觉遵守游览、安全等有关规定，不得实施下列行为：
（一）攀折树木、在树木上钉栓刻划，破坏绿地草坪，擅自采摘花果、采挖花草和树根（桩）等；
（二）在景物或者设施上刻划、涂污、粘贴；
（三）随地吐痰、便溺，乱丢瓜果皮核、烟蒂、纸屑、口香糖、包装袋等废弃物；
（四）擅自摆摊设点、举办展销等商业活动；
（五）其他破坏旅游区资源环境和公共设施的行为。
分项禁止 · 「旅游区内的游客和其他人员，应当自觉遵守游览、安全等有关规定，不得实施下列行为：」
-/
def check_84e558ed9ea2_16 := review .prohibition 5
theorem rule_84e558ed9ea2_16 (xs : List Item) :
    check_84e558ed9ea2_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_84e558ed9ea2_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_84e558ed9ea2_16 (List.replicate 5 .no) = .clear := by decide
example : check_84e558ed9ea2_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_84e558ed9ea2_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文
第二条　本条例适用于本市行政区域内的居家养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内的居家养老服务及其监督管理工作。」
-/
def domain_9cdedb8abc3d_2 : Domain := ⟨"吉林省", "白城市", "的居家养老服务及其监督管理工作", false⟩
def check_9cdedb8abc3d_2 := route domain_9cdedb8abc3d_2
theorem rule_9cdedb8abc3d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9cdedb8abc3d_2 p c fact other = .included ↔ territory domain_9cdedb8abc3d_2 p c ∧
    fact domain_9cdedb8abc3d_2.subject = .yes ∧ (domain_9cdedb8abc3d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9cdedb8abc3d_2 p c fact other
example : check_9cdedb8abc3d_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_9cdedb8abc3d_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9cdedb8abc3d_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文
第六条　市、县（市、区）人民政府应当履行下列职责：
（一）建立与养老服务需求和经济社会发展水平相适应的经费保障机制；
（二）按照有关规定统筹规划和配置居家养老服务设施；
（三）明确相关部门职责，建立居家养老服务工作协调、监督、考核制度；
（四）培育居家养老服务产业，支持、引导社会力量参与居家养老服务工作；
（五）推进居家养老服务数字化、智能化建设；
（六）做好其他居家养老服务相关工作。
分项义务 · 「市、县（市、区）人民政府应当履行下列职责：」
-/
def check_9cdedb8abc3d_6 := review .obligation 6
theorem rule_9cdedb8abc3d_6 (xs : List Item) :
    check_9cdedb8abc3d_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9cdedb8abc3d_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9cdedb8abc3d_6 (List.replicate 6 .yes) = .clear := by decide
example : check_9cdedb8abc3d_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_9cdedb8abc3d_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文
第七条　民政部门是居家养老服务工作的主管部门，负责居家养老服务指导、协调和监督管理工作，履行下列职责：
（一）指导和督促相关部门、社会力量做好居家养老服务工作；
（二）制定和完善居家养老服务行业的相关制度；
（三）建立居家养老服务机构评估制度；
（四）建立居家养老服务信息管理服务平台，提升居家养老服务和管理水平；
（五）其他依法应当履行的职责。
卫生健康、医疗保障部门负责本行政区域内居家老年人健康卫生与医疗保障工作，推动医养结合。
财政、自然资源、住房和城乡建设、市场监督管理、发展改革、人力资源和社会保障、文化和旅游、教育、公安、司法行政、农业农村、应急管理、消防救援等部门和机构，按照各自职责共同做好居家养老服务相关工作。
各群团组织应当发挥各自优势，参与做好居家养老服务相关工作。
分项义务 · 「民政部门是居家养老服务工作的主管部门，负责居家养老服务指导、协调和监督管理工作，履行下列职责：」
-/
def check_9cdedb8abc3d_7 := review .obligation 5
theorem rule_9cdedb8abc3d_7 (xs : List Item) :
    check_9cdedb8abc3d_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9cdedb8abc3d_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9cdedb8abc3d_7 (List.replicate 5 .yes) = .clear := by decide
example : check_9cdedb8abc3d_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_9cdedb8abc3d_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文
第二条　本条例适用于本市行政区域内城市建成区以及由市、县（市、区）人民政府确定的实行城市化管理区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及由市、县（市、区）人民政府确定的实行城市化管理区域。」
-/
def domain_0a0afbdea6a5_2 : Domain := ⟨"吉林省", "白城市", "城市建成区以及由市、县（市、区）人民政府确定的实行城市化管理区域", false⟩
def check_0a0afbdea6a5_2 := route domain_0a0afbdea6a5_2
theorem rule_0a0afbdea6a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a0afbdea6a5_2 p c fact other = .included ↔ territory domain_0a0afbdea6a5_2 p c ∧
    fact domain_0a0afbdea6a5_2.subject = .yes ∧ (domain_0a0afbdea6a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a0afbdea6a5_2 p c fact other
example : check_0a0afbdea6a5_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_0a0afbdea6a5_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a0afbdea6a5_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第二条　本条例适用于本市行政区域内的市、县（市）、建制镇、独立工矿区和开发区规划区内的市政设施保护。
地域和事项 · 「本条例适用于本市行政区域内的市、县（市）、建制镇、独立工矿区和开发区规划区内的市政设施保护。」
-/
def domain_6e6f0c4a01d3_2 : Domain := ⟨"吉林省", "白城市", "的市、县（市）、建制镇、独立工矿区和开发区规划区内的市政设施保护", false⟩
def check_6e6f0c4a01d3_2 := route domain_6e6f0c4a01d3_2
theorem rule_6e6f0c4a01d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e6f0c4a01d3_2 p c fact other = .included ↔ territory domain_6e6f0c4a01d3_2 p c ∧
    fact domain_6e6f0c4a01d3_2.subject = .yes ∧ (domain_6e6f0c4a01d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e6f0c4a01d3_2 p c fact other
example : check_6e6f0c4a01d3_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_6e6f0c4a01d3_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e6f0c4a01d3_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文
第十条　在城市道路及其设施管理范围内，禁止下列行为：
（一）擅自改变道路结构；
（二）擅自开设进出通道或者坡道；
（三）擅自建设建筑物、构筑物或者设置管线、标志等设施；
（四）擅自占道从事生产、经营活动；
（五）机动车在非指定道路上试刹车；
（六）运载的货物拖刮、污染路面或者用重物击打路面；
（七）在路面上搅拌水泥、砂浆、混凝土以及其它拌和物；
（八）倾倒、焚烧、洒漏、堆放、晾晒物品，排放污水、采砂取土、设置路障；
（九）在机动车道、非机动车道、人行道上冲洗或者修理、保养车辆；
（十）履带车、铁轮车或者超限车辆擅自行驶；
（十一）擅自设置、破坏停车泊位；
（十二）重型车在人行道、巷道和甬道上行驶、停放；
（十三）非机动车以及其它物品侵占道路两侧的机动车停车泊位；
（十四）机动车碾压路边石；
（十五）其他损害、侵占城市道路及其设施的行为。
分项禁止 · 「在城市道路及其设施管理范围内，禁止下列行为：」
-/
def check_6e6f0c4a01d3_10 := review .prohibition 15
theorem rule_6e6f0c4a01d3_10 (xs : List Item) :
    check_6e6f0c4a01d3_10 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_6e6f0c4a01d3_10 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_6e6f0c4a01d3_10 (List.replicate 15 .no) = .clear := by decide
example : check_6e6f0c4a01d3_10 (List.replicate 15 .unknown) = .pending := by decide
example : check_6e6f0c4a01d3_10 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_54c40e0d3ebe_2 : Domain := ⟨"吉林省", "白城市", "的文明行为促进工作", false⟩
def check_54c40e0d3ebe_2 := route domain_54c40e0d3ebe_2
theorem rule_54c40e0d3ebe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54c40e0d3ebe_2 p c fact other = .included ↔ territory domain_54c40e0d3ebe_2 p c ∧
    fact domain_54c40e0d3ebe_2.subject = .yes ∧ (domain_54c40e0d3ebe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54c40e0d3ebe_2 p c fact other
example : check_54c40e0d3ebe_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_54c40e0d3ebe_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54c40e0d3ebe_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文
第二条　本条例适用于本市行政区域内的草原规划与建设、保护与利用、监督与管理等活动。
地域和事项 · 「本条例适用于本市行政区域内的草原规划与建设、保护与利用、监督与管理等活动。」
-/
def domain_d2b66277f2e8_2 : Domain := ⟨"吉林省", "白城市", "的草原规划与建设、保护与利用、监督与管理等活动", false⟩
def check_d2b66277f2e8_2 := route domain_d2b66277f2e8_2
theorem rule_d2b66277f2e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2b66277f2e8_2 p c fact other = .included ↔ territory domain_d2b66277f2e8_2 p c ∧
    fact domain_d2b66277f2e8_2.subject = .yes ∧ (domain_d2b66277f2e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2b66277f2e8_2 p c fact other
example : check_d2b66277f2e8_2 "吉林省" "白城市" (fun _ => .yes) .no = .included := by decide
example : check_d2b66277f2e8_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2b66277f2e8_2 "吉林省" "白城市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
