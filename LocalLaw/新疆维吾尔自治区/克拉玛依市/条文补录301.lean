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

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文
第三条　人大街道工委应当履行下列职责：
（一）宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；
（二）为本辖区内人大代表出席人民代表大会会议、参加闭会期间代表活动提供服务保障，协助人大代表提出议案、建议、批评和意见；
（三）听取和反映本辖区内人大代表、人民群众对各方面工作提出的建议、批评和意见，并协调和督促有关单位办理；
（四）负责本辖区内人大代表联络站（点）的规范化建设和管理；
（五）依法开展其他工作。
分项义务 · 「人大街道工委应当履行下列职责：」
-/
def check_896356ca6346_3 := review .obligation 5
theorem rule_896356ca6346_3 (xs : List Item) :
    check_896356ca6346_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_896356ca6346_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_896356ca6346_3 (List.replicate 5 .yes) = .clear := by decide
example : check_896356ca6346_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_896356ca6346_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文
第二条　本市行政区域内农贸市场的规划建设、经营管理和监督服务等活动，适用本条例。法律、法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内农贸市场的规划建设、经营管理和监督服务等活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_a2056ca709d1_2 : Domain := ⟨"新疆维吾尔自治区", "克拉玛依市", "农贸市场的规划建设、经营管理和监督服务等活动", true⟩
def check_a2056ca709d1_2 := route domain_a2056ca709d1_2
theorem rule_a2056ca709d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2056ca709d1_2 p c fact other = .included ↔ territory domain_a2056ca709d1_2 p c ∧
    fact domain_a2056ca709d1_2.subject = .yes ∧ (domain_a2056ca709d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2056ca709d1_2 p c fact other
example : check_a2056ca709d1_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .yes) .no = .included := by decide
example : check_a2056ca709d1_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2056ca709d1_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_a2056ca709d1_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .yes) .yes = .refer := by decide
example : check_a2056ca709d1_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文
第八条　市商务部门会同自然资源、住房和城乡建设、市场监督管理等部门制定农贸市场建设规范，并向社会公布。农贸市场建设规范应当包括下列内容：
（一）食品安全检测、消防安全、垃圾收集、污水油烟处理、水电气通信、安防监控、无障碍设施、应急通道、道路、停车场、公共卫生间等设备设施的建设标准；
（二）场内鲜、活、生、熟、干、湿等功能交易区的布局；
（三）经营鲜活水产、冰鲜水产、腌制食品的区域，设置防止污水、蓄水外溢与积水沉积的设施；
（四）经营直接入口食品的区域，设置营业专间，配备防尘、防蝇、防鼠等设施；
（五）法律、法规规定的其他事项。
分项义务 · 「农贸市场建设规范应当包括下列内容：」
-/
def check_a2056ca709d1_8 := review .obligation 5
theorem rule_a2056ca709d1_8 (xs : List Item) :
    check_a2056ca709d1_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a2056ca709d1_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a2056ca709d1_8 (List.replicate 5 .yes) = .clear := by decide
example : check_a2056ca709d1_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_a2056ca709d1_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文
第十二条　农贸市场管理单位应当建立健全并组织落实经营管理、环境卫生、食品安全、受理投诉举报等制度，在显著位置设置宣传栏和公示栏，公布农贸市场基本信息、食品安全信息、投诉举报电话等有关事项，并履行下列职责：
（一）登记场内经营者证照信息，查验食用农产品进货凭证、合格证明或者承诺达标证明等；
（二）按规定配备市场管理人员、食品安全管理人员、卫生监督人员以及消防安全、食品检测、计量等特殊岗位管理人员；
（三）组织开展食用农产品抽样检验或者快速检测；
（四）设置符合要求的公用计量器具，督促场内经营者使用合格计量器具；
（五）做好农贸市场基础设施的维护维修，保持基础设施完好；
（六）法律、法规、规章规定的其他职责。
分项义务 · 「农贸市场管理单位应当建立健全并组织落实经营管理、环境卫生、食品安全、受理投诉举报等制度，在显著位置设置宣传栏和公示栏，公布农贸市场基本信息、食品安全信息、投诉举报电话等有关事项，并履行下列职责：」
-/
def check_a2056ca709d1_12 := review .obligation 6
theorem rule_a2056ca709d1_12 (xs : List Item) :
    check_a2056ca709d1_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a2056ca709d1_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a2056ca709d1_12 (List.replicate 6 .yes) = .clear := by decide
example : check_a2056ca709d1_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_a2056ca709d1_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《克拉玛依市城区路面防滑规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
原文
第一条　本规定适用于本市行政区域内政府投资建设的城区路面的防滑工作及其相关活动。
本规定所称的城区路面，是指本市建成区内市政道路、桥梁、公园广场、居住小区、交通场站的人行路面，以及教育机构、医疗机构、社会福利机构、文化体育、科研院所、金融机构、商业、党政机关等场所的室外人行路面。
企业投资建设城区路面，参照本规定确定的路面防滑标准执行。
地域和事项 · 「本规定适用于本市行政区域内政府投资建设的城区路面的防滑工作及其相关活动。」
-/
def domain_e9449ab6540f_1 : Domain := ⟨"新疆维吾尔自治区", "克拉玛依市", "政府投资建设的城区路面的防滑工作及其相关活动", false⟩
def check_e9449ab6540f_1 := route domain_e9449ab6540f_1
theorem rule_e9449ab6540f_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e9449ab6540f_1 p c fact other = .included ↔ territory domain_e9449ab6540f_1 p c ∧
    fact domain_e9449ab6540f_1.subject = .yes ∧ (domain_e9449ab6540f_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_e9449ab6540f_1 p c fact other
example : check_e9449ab6540f_1 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .yes) .no = .included := by decide
example : check_e9449ab6540f_1 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e9449ab6540f_1 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文
第八条　公园广场管理机构履行下列职责：
（一）建立公园广场管理制度；
（二）制定突发事件应急预案和防灾避险预案；
（三）做好设施设备、建（构）筑物、绿化景观的维护管理和卫生保洁；
（四）加强安全防护和秩序维护，制止不文明和违法行为；
（五）法律法规规定的其他职责。
分项义务 · 「公园广场管理机构履行下列职责：」
-/
def check_1ef173631a3d_8 := review .obligation 5
theorem rule_1ef173631a3d_8 (xs : List Item) :
    check_1ef173631a3d_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1ef173631a3d_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1ef173631a3d_8 (List.replicate 5 .yes) = .clear := by decide
example : check_1ef173631a3d_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_1ef173631a3d_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文
第十九条　绿地养护管理责任单位应当按照城市绿地养护管理标准进行养护，并履行下列职责：
（一）定期检查树木花草生长情况，及时修剪、补种或者更换受损死亡的树木花草；
（二）维护绿化灌溉系统和其他绿化设施；
（三）对损坏绿化及其设施的行为及时劝阻并报告区城市绿化主管部门；
（四）做好检疫性病虫害或者其他病虫害的预防与控制；
（五）法律、法规规定的其他绿化职责。
养护管理责任单位未按照绿化养护管理标准进行养护或者未履行养护职责，造成树木花草死亡的，应当补植。
分项义务 · 「绿地养护管理责任单位应当按照城市绿地养护管理标准进行养护，并履行下列职责：」
-/
def check_bf6d1108ee5d_19 := review .obligation 5
theorem rule_bf6d1108ee5d_19 (xs : List Item) :
    check_bf6d1108ee5d_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bf6d1108ee5d_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bf6d1108ee5d_19 (List.replicate 5 .yes) = .clear := by decide
example : check_bf6d1108ee5d_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_bf6d1108ee5d_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文
第二条　本条例适用于本市行政区域内城市道路交通秩序管理及其相关活动。
本条例所称城市道路是指城市建成区内供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施，包括广场、公共停车场和开放式居住小区等用于公众通行的路段。
地域和事项 · 「本条例适用于本市行政区域内城市道路交通秩序管理及其相关活动。」
-/
def domain_d722b24661b9_2 : Domain := ⟨"新疆维吾尔自治区", "克拉玛依市", "城市道路交通秩序管理及其相关活动", false⟩
def check_d722b24661b9_2 := route domain_d722b24661b9_2
theorem rule_d722b24661b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d722b24661b9_2 p c fact other = .included ↔ territory domain_d722b24661b9_2 p c ∧
    fact domain_d722b24661b9_2.subject = .yes ∧ (domain_d722b24661b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d722b24661b9_2 p c fact other
example : check_d722b24661b9_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .yes) .no = .included := by decide
example : check_d722b24661b9_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d722b24661b9_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及其相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，践行社会主义核心价值观，符合社会主义道德和公序良俗的要求，推动新时代社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及其相关活动。」
-/
def domain_f4bd6b296c9f_2 : Domain := ⟨"新疆维吾尔自治区", "克拉玛依市", "的文明行为促进工作及其相关活动", false⟩
def check_f4bd6b296c9f_2 := route domain_f4bd6b296c9f_2
theorem rule_f4bd6b296c9f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4bd6b296c9f_2 p c fact other = .included ↔ territory domain_f4bd6b296c9f_2 p c ∧
    fact domain_f4bd6b296c9f_2.subject = .yes ∧ (domain_f4bd6b296c9f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4bd6b296c9f_2 p c fact other
example : check_f4bd6b296c9f_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .yes) .no = .included := by decide
example : check_f4bd6b296c9f_2 "新疆维吾尔自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4bd6b296c9f_2 "新疆维吾尔自治区" "克拉玛依市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文
第十五条　公民外出旅游，应当遵守下列文明行为规范：
（一）尊重当地历史文化传统、风俗习惯，不侮辱、诋毁历史文化名人和英雄烈士；
（二）维护景区景点游览秩序，服从引导和管理，不从事危及人身财产安全的活动；
（三）爱护景区景点公共设施、花草树木，游玩、宿营时不污染、破坏环境，自觉将垃圾投入指定地点；
（四）爱护文物古迹及其他重要历史文化遗产，不违规拍照、摄像、刻画、触摸、攀爬；
（五）在设有英雄烈士纪念设施的景区内，不实施有损庄严肃穆氛围的行为；
（六）其他外出旅游的文明行为规范。
旅行社、导游应当恪守职业道德，文明提供旅程和导游服务，向旅游者告知和解释旅游文明行为规范，不安排诱导性、强制性消费。
分项义务 · 「公民外出旅游，应当遵守下列文明行为规范：」
-/
def check_f4bd6b296c9f_15 := review .obligation 6
theorem rule_f4bd6b296c9f_15 (xs : List Item) :
    check_f4bd6b296c9f_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f4bd6b296c9f_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f4bd6b296c9f_15 (List.replicate 6 .yes) = .clear := by decide
example : check_f4bd6b296c9f_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4bd6b296c9f_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文
第十七条　经营者从事商品经营活动，应当遵守下列文明行为规范：
（一）明码标价，诚信经营，不欺诈、误导或者强迫消费者消费；
（二）不销售假冒伪劣商品；
（三）未经同意，不收集、使用、泄露消费者个人信息；
（四）不向未成年人出售烟、酒；
（五）其他商品经营活动的文明行为规范。
分项义务 · 「经营者从事商品经营活动，应当遵守下列文明行为规范：」
-/
def check_f4bd6b296c9f_17 := review .obligation 5
theorem rule_f4bd6b296c9f_17 (xs : List Item) :
    check_f4bd6b296c9f_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f4bd6b296c9f_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f4bd6b296c9f_17 (List.replicate 5 .yes) = .clear := by decide
example : check_f4bd6b296c9f_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_f4bd6b296c9f_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文
第二十四条　在石油工业遗产保护范围内，不得实施下列行为：
（一）在石油工业遗产或者保护设施上涂写、刻划、攀登、张贴等；
（二）擅自移动、拆除或者损坏石油工业遗产的保护标识、界桩及其保护设施；
（三）违规倾倒、堆放垃圾或者排放污染物；
（四）违规存放易燃、易爆、放射性或者腐蚀性等危害石油工业遗产安全的物品；
（五）违规采矿、采砂、采石、取土、打井或者挖建沟渠等改变地形地貌；
（六）其他有损于石油工业遗产保护的行为。
分项禁止 · 「在石油工业遗产保护范围内，不得实施下列行为：」
-/
def check_14f25fe57614_24 := review .prohibition 6
theorem rule_14f25fe57614_24 (xs : List Item) :
    check_14f25fe57614_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_14f25fe57614_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_14f25fe57614_24 (List.replicate 6 .no) = .clear := by decide
example : check_14f25fe57614_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_14f25fe57614_24 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
