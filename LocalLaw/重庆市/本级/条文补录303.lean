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

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第十条　电信工程建设单位应当遵守下列规定：
（一）按照勘察、设计、施工和工程监理的基本建设程序进行工程建设；
（二）依法对工程建设的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购进行招标；
（三）按照规定到市电信主管部门的通信工程质量监督机构办理通信工程质量监督手续。
建设单位不得将通信工程发包给不具有相应资质条件的承包者，并不得将通信建设工程肢解发包。
分项义务 · 「电信工程建设单位应当遵守下列规定：」
-/
def check_e02e0e62e5fa_10 := review .obligation 3
theorem rule_e02e0e62e5fa_10 (xs : List Item) :
    check_e02e0e62e5fa_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e02e0e62e5fa_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e02e0e62e5fa_10 (List.replicate 3 .yes) = .clear := by decide
example : check_e02e0e62e5fa_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_e02e0e62e5fa_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第十八条　除法律、行政法规另有规定外，电信业务经营者不得对电信市场人为地进行地域划分和市场分割，不得对进入某一地区或业务市场的经营者设置障碍或附加不合理的条件。
电信业务经营者应当守法经营、公平竞争，在经营活动中不得有下列行为：
（一）通过协议、一致行动或其他方式，限制其他经营者进入市场；
（二）通过协议建立价格联盟或利用市场支配地位垄断价格、限制其他经营者的转售价格或限制其他经营者在法定范围内进行价格调整；
（三）利用市场支配地位限制经销商经营其他经营者提供的商品或服务；
（四）其他限制竞争的行为。
分项禁止 · 「电信业务经营者应当守法经营、公平竞争，在经营活动中不得有下列行为：」
-/
def check_e02e0e62e5fa_18 := review .prohibition 4
theorem rule_e02e0e62e5fa_18 (xs : List Item) :
    check_e02e0e62e5fa_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e02e0e62e5fa_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e02e0e62e5fa_18 (List.replicate 4 .no) = .clear := by decide
example : check_e02e0e62e5fa_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_e02e0e62e5fa_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文
第二条　本市行政区域内电动自行车充换电设施生产、规划、建设、运营、使用等活动的安全管理，适用本规定。
本规定所称电动自行车充换电设施，是指为电动自行车或者其蓄电池组集中提供电能的相关设施，包括交流充电桩、充电柜、换电柜等。
电动摩托车、电动轻便摩托车充换电设施的安全管理，依照本规定执行。
地域和事项 · 「本市行政区域内电动自行车充换电设施生产、规划、建设、运营、使用等活动的安全管理，适用本规定。」
-/
def domain_f728c9b64678_2 : Domain := ⟨"重庆市", "", "电动自行车充换电设施生产、规划、建设、运营、使用等活动的安全管理", false⟩
def check_f728c9b64678_2 := route domain_f728c9b64678_2
theorem rule_f728c9b64678_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f728c9b64678_2 p c fact other = .included ↔ territory domain_f728c9b64678_2 p c ∧
    fact domain_f728c9b64678_2.subject = .yes ∧ (domain_f728c9b64678_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f728c9b64678_2 p c fact other
example : check_f728c9b64678_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_f728c9b64678_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f728c9b64678_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文
第二条　本市行政区域内的矛盾纠纷多元化解工作和有关活动，适用本条例。
本条例所称矛盾纠纷多元化解，是指通过建立健全和解、调解、行政裁决、行政复议、仲裁、诉讼等矛盾纠纷化解途径有机衔接、协调联动的工作机制，及时有效预防和化解矛盾纠纷。
地域和事项 · 「本市行政区域内的矛盾纠纷多元化解工作和有关活动，适用本条例。」
-/
def domain_1200e13e8daf_2 : Domain := ⟨"重庆市", "", "的矛盾纠纷多元化解工作和有关活动", false⟩
def check_1200e13e8daf_2 := route domain_1200e13e8daf_2
theorem rule_1200e13e8daf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1200e13e8daf_2 p c fact other = .included ↔ territory domain_1200e13e8daf_2 p c ∧
    fact domain_1200e13e8daf_2.subject = .yes ∧ (domain_1200e13e8daf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1200e13e8daf_2 p c fact other
example : check_1200e13e8daf_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_1200e13e8daf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1200e13e8daf_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文
第二条　本市行政区域内知识产权保护和促进以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就下列客体享有的专有权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本市行政区域内知识产权保护和促进以及相关活动，适用本条例。」
-/
def domain_cadb0a146849_2 : Domain := ⟨"重庆市", "", "知识产权保护和促进以及相关活动", false⟩
def check_cadb0a146849_2 := route domain_cadb0a146849_2
theorem rule_cadb0a146849_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cadb0a146849_2 p c fact other = .included ↔ territory domain_cadb0a146849_2 p c ∧
    fact domain_cadb0a146849_2.subject = .yes ∧ (domain_cadb0a146849_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cadb0a146849_2 p c fact other
example : check_cadb0a146849_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_cadb0a146849_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cadb0a146849_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文
第三十六条　电子商务平台经营者应当遵守下列规定：
（一）建立知识产权保护规则，明确治理措施、争议解决方式以及平台内经营者的知识产权保护义务等内容；
（二）在显著位置公示知识产权侵权通知提交的主要渠道，不得采用限定渠道、限制次数等方式限制或者变相限制权利人提交通知；
（三）及时公示知识产权侵权通知、不存在侵权行为的声明及处理结果。
分项义务 · 「电子商务平台经营者应当遵守下列规定：」
-/
def check_cadb0a146849_36 := review .obligation 3
theorem rule_cadb0a146849_36 (xs : List Item) :
    check_cadb0a146849_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cadb0a146849_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cadb0a146849_36 (List.replicate 3 .yes) = .clear := by decide
example : check_cadb0a146849_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_cadb0a146849_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文
第三十七条　展览会、展示会、博览会、交易会等展会活动的主办方、承办方应当遵守下列规定：
（一）督促参展方对参展项目及其展品、展板、相关宣传资料等进行知识产权风险排查，并要求参展方作出参展项目不侵犯他人知识产权的承诺；
（二）公开知识产权投诉受理、处置的程序和规则；
（三）公开涉嫌侵犯知识产权参展产品的处理措施和申诉规则；
（四）依法保存展会的知识产权纠纷信息与档案资料，配合行政机关和司法机关开展知识产权案件的调查处理。
分项义务 · 「展览会、展示会、博览会、交易会等展会活动的主办方、承办方应当遵守下列规定：」
-/
def check_cadb0a146849_37 := review .obligation 4
theorem rule_cadb0a146849_37 (xs : List Item) :
    check_cadb0a146849_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cadb0a146849_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cadb0a146849_37 (List.replicate 4 .yes) = .clear := by decide
example : check_cadb0a146849_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_cadb0a146849_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第二条　在本市行政区域内勘查、开采和保护矿产资源，适用本条例。
地域和事项 · 「在本市行政区域内勘查、开采和保护矿产资源，适用本条例。」
-/
def domain_6a8481b08d26_2 : Domain := ⟨"重庆市", "", "勘查、开采和保护矿产资源", false⟩
def check_6a8481b08d26_2 := route domain_6a8481b08d26_2
theorem rule_6a8481b08d26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a8481b08d26_2 p c fact other = .included ↔ territory domain_6a8481b08d26_2 p c ∧
    fact domain_6a8481b08d26_2.subject = .yes ∧ (domain_6a8481b08d26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a8481b08d26_2 p c fact other
example : check_6a8481b08d26_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_6a8481b08d26_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a8481b08d26_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第三十四条　转让采矿权，应当具备下列条件：
（一）投入采矿生产满一年；
（二）采矿权属无争议；
（三）按照国家规定缴纳矿业权出让收益、矿业权占用费和资源税，并履行其他法定义务。
国有矿山企业在申请转让采矿权前，应当征得矿山企业主管部门的同意。
分项义务 · 「转让采矿权，应当具备下列条件：」
-/
def check_6a8481b08d26_34 := review .obligation 3
theorem rule_6a8481b08d26_34 (xs : List Item) :
    check_6a8481b08d26_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6a8481b08d26_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6a8481b08d26_34 (List.replicate 3 .yes) = .clear := by decide
example : check_6a8481b08d26_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_6a8481b08d26_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文
第二条　本市行政区域内信用环境建设、信用信息工作、信用主体权益保障和信用服务规范等，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内信用环境建设、信用信息工作、信用主体权益保障和信用服务规范等，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_380fb232551f_2 : Domain := ⟨"重庆市", "", "信用环境建设、信用信息工作、信用主体权益保障和信用服务规范等", true⟩
def check_380fb232551f_2 := route domain_380fb232551f_2
theorem rule_380fb232551f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_380fb232551f_2 p c fact other = .included ↔ territory domain_380fb232551f_2 p c ∧
    fact domain_380fb232551f_2.subject = .yes ∧ (domain_380fb232551f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_380fb232551f_2 p c fact other
example : check_380fb232551f_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_380fb232551f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_380fb232551f_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_380fb232551f_2 "重庆市" "" (fun _ => .yes) .yes = .refer := by decide
example : check_380fb232551f_2 "重庆市" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第三十八条　吸毒成瘾人员有下列情形之一的，由公安机关作出强制隔离戒毒的决定：
（一）拒绝接受社区戒毒的；
（二）在社区戒毒期间吸食、注射毒品的；
（三）严重违反社区戒毒协议的；
（四）经社区戒毒、强制隔离戒毒后再次吸食、注射毒品的。
吸毒成瘾严重，通过社区戒毒难以戒除毒瘾的人员，公安机关可以直接作出强制隔离戒毒的决定。
列举情形之一 · 「吸毒成瘾人员有下列情形之一的，由公安机关作出强制隔离戒毒的决定：」
-/
def check_ed1e06f43f4a_38 := review .alternative 4
theorem rule_ed1e06f43f4a_38 (xs : List Item) :
    check_ed1e06f43f4a_38 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ed1e06f43f4a_38 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ed1e06f43f4a_38 (List.replicate 4 .no) = .clear := by decide
example : check_ed1e06f43f4a_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_ed1e06f43f4a_38 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文
第二条　在本市行政区域内从事种质资源保护与利用、育种创新、品种管理、种子生产经营使用以及相关保障与监管等活动，适用本条例。
本条例所称种子，是指农作物和林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本市行政区域内从事种质资源保护与利用、育种创新、品种管理、种子生产经营使用以及相关保障与监管等活动，适用本条例。」
-/
def domain_a6e075c21a58_2 : Domain := ⟨"重庆市", "", "从事种质资源保护与利用、育种创新、品种管理、种子生产经营使用以及相关保障与监管等活动", false⟩
def check_a6e075c21a58_2 := route domain_a6e075c21a58_2
theorem rule_a6e075c21a58_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a6e075c21a58_2 p c fact other = .included ↔ territory domain_a6e075c21a58_2 p c ∧
    fact domain_a6e075c21a58_2.subject = .yes ∧ (domain_a6e075c21a58_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a6e075c21a58_2 p c fact other
example : check_a6e075c21a58_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_a6e075c21a58_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a6e075c21a58_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文
第二条　本市行政区域内的科学和技术知识普及（以下简称科普），适用本条例。
地域和事项 · 「本市行政区域内的科学和技术知识普及（以下简称科普），适用本条例。」
-/
def domain_2d5068a3b091_2 : Domain := ⟨"重庆市", "", "的科学和技术知识普及（以下简称科普）", false⟩
def check_2d5068a3b091_2 := route domain_2d5068a3b091_2
theorem rule_2d5068a3b091_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d5068a3b091_2 p c fact other = .included ↔ territory domain_2d5068a3b091_2 p c ∧
    fact domain_2d5068a3b091_2.subject = .yes ∧ (domain_2d5068a3b091_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d5068a3b091_2 p c fact other
example : check_2d5068a3b091_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_2d5068a3b091_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d5068a3b091_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文
第二条　本市行政区域内的科学研究、技术创新等活动及其促进工作，适用本条例。
地域和事项 · 「本市行政区域内的科学研究、技术创新等活动及其促进工作，适用本条例。」
-/
def domain_5d8cb914bc4c_2 : Domain := ⟨"重庆市", "", "的科学研究、技术创新等活动及其促进工作", false⟩
def check_5d8cb914bc4c_2 := route domain_5d8cb914bc4c_2
theorem rule_5d8cb914bc4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d8cb914bc4c_2 p c fact other = .included ↔ territory domain_5d8cb914bc4c_2 p c ∧
    fact domain_5d8cb914bc4c_2.subject = .yes ∧ (domain_5d8cb914bc4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d8cb914bc4c_2 p c fact other
example : check_5d8cb914bc4c_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_5d8cb914bc4c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d8cb914bc4c_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文
第二条　本市行政区域内公民心理健康维护与增进、精神障碍预防与诊断治疗、精神障碍患者康复与看护、严重精神障碍患者服务与管理等活动，适用本条例。
地域和事项 · 「本市行政区域内公民心理健康维护与增进、精神障碍预防与诊断治疗、精神障碍患者康复与看护、严重精神障碍患者服务与管理等活动，适用本条例。」
-/
def domain_a2c7177e9fd0_2 : Domain := ⟨"重庆市", "", "公民心理健康维护与增进、精神障碍预防与诊断治疗、精神障碍患者康复与看护、严重精神障碍患者服务与管理等活动", false⟩
def check_a2c7177e9fd0_2 := route domain_a2c7177e9fd0_2
theorem rule_a2c7177e9fd0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2c7177e9fd0_2 p c fact other = .included ↔ territory domain_a2c7177e9fd0_2 p c ∧
    fact domain_a2c7177e9fd0_2.subject = .yes ∧ (domain_a2c7177e9fd0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2c7177e9fd0_2 p c fact other
example : check_a2c7177e9fd0_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_a2c7177e9fd0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2c7177e9fd0_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文
第八条　市、区县（自治县）卫生健康部门应当在本行政区域内指定具备条件的精神卫生医疗机构为精神卫生防治技术管理机构。
精神卫生防治技术管理机构应当履行下列职责：
（一）心理健康促进和精神障碍预防、治疗、康复、健康教育、信息收集等的技术指导和培训；
（二）严重精神障碍患者管理治疗工作的业务管理；
（三）严重精神障碍发病报告的信息管理；
（四）精神卫生知识宣传教育；
（五）国家和本市规定的其他职责。
分项义务 · 「精神卫生防治技术管理机构应当履行下列职责：」
-/
def check_a2c7177e9fd0_8 := review .obligation 5
theorem rule_a2c7177e9fd0_8 (xs : List Item) :
    check_a2c7177e9fd0_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a2c7177e9fd0_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a2c7177e9fd0_8 (List.replicate 5 .yes) = .clear := by decide
example : check_a2c7177e9fd0_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_a2c7177e9fd0_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文
第三十八条　精神障碍患者的监护人应当履行下列职责：
（一）参加必要的精神卫生知识和技能培训，增强患者护理和自我保护以及意外事件预防、应对、处置能力；
（二）妥善看护患者，防止其伤害自身或者危害他人安全，发现异常及时报告；
（三）按照规定为患者办理住院、检查、治疗、出院等手续，结清相关费用；
（四）按照医嘱督促患者按时服药、接受随访或者其他治疗；
（五）及时配合医疗机构做好会诊、转诊等诊疗工作；
（六）协助患者接受康复训练；
（七）营造有利于患者身心健康的环境；
（八）法律、法规规定的其他职责。
分项义务 · 「精神障碍患者的监护人应当履行下列职责：」
-/
def check_a2c7177e9fd0_38 := review .obligation 8
theorem rule_a2c7177e9fd0_38 (xs : List Item) :
    check_a2c7177e9fd0_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a2c7177e9fd0_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a2c7177e9fd0_38 (List.replicate 8 .yes) = .clear := by decide
example : check_a2c7177e9fd0_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_a2c7177e9fd0_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文
第二条　本市行政区域内红色资源的调查认定、保护利用、传承弘扬等活动，适用本规定。
本规定所称红色资源，是指在中国共产党领导下，新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代形成的，具有历史价值、教育意义、纪念意义的资源，包括：
（一）重要旧址、遗址、纪念设施或者场所等不可移动资源；
（二）重要档案、文献、手稿、实物、口述历史记录、回忆记录、声像资料等可移动资源；
（三）其他需要保护的红色资源。
地域和事项 · 「本市行政区域内红色资源的调查认定、保护利用、传承弘扬等活动，适用本规定。」
-/
def domain_460a103c8bc2_2 : Domain := ⟨"重庆市", "", "红色资源的调查认定、保护利用、传承弘扬等活动", false⟩
def check_460a103c8bc2_2 := route domain_460a103c8bc2_2
theorem rule_460a103c8bc2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_460a103c8bc2_2 p c fact other = .included ↔ territory domain_460a103c8bc2_2 p c ∧
    fact domain_460a103c8bc2_2.subject = .yes ∧ (domain_460a103c8bc2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_460a103c8bc2_2 p c fact other
example : check_460a103c8bc2_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_460a103c8bc2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_460a103c8bc2_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文
第二十一条　统计机构、统计人员和有关部门及其工作人员不得有下列行为：
（一）伪造、篡改统计资料；
（二）以任何方式要求统计调查对象提供不真实的统计资料。
统计机构、统计人员及其他机构、人员对各级人民政府、政府统计机构和有关部门以及各单位的负责人要求伪造、篡改统计资料的行为，应当拒绝和抵制，并向本级或者上级人民政府统计机构、监察机关检举。
分项禁止 · 「统计机构、统计人员和有关部门及其工作人员不得有下列行为：」
-/
def check_842985b7e795_21 := review .prohibition 2
theorem rule_842985b7e795_21 (xs : List Item) :
    check_842985b7e795_21 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_842985b7e795_21 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_842985b7e795_21 (List.replicate 2 .no) = .clear := by decide
example : check_842985b7e795_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_842985b7e795_21 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文
第二条　本市行政区域内老年人权益保障和社会服务等相关工作，适用本条例。
地域和事项 · 「本市行政区域内老年人权益保障和社会服务等相关工作，适用本条例。」
-/
def domain_829fc067c267_2 : Domain := ⟨"重庆市", "", "老年人权益保障和社会服务等相关工作", false⟩
def check_829fc067c267_2 := route domain_829fc067c267_2
theorem rule_829fc067c267_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_829fc067c267_2 p c fact other = .included ↔ territory domain_829fc067c267_2 p c ∧
    fact domain_829fc067c267_2.subject = .yes ∧ (domain_829fc067c267_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_829fc067c267_2 p c fact other
example : check_829fc067c267_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_829fc067c267_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_829fc067c267_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文
第八条　市、区县（自治县）人民政府老龄工作委员会负责组织、协调、指导、督促有关部门做好老年人权益保障工作，履行下列职责：
（一）宣传、贯彻保障老年人合法权益的法律、法规，并对实施情况进行检查；
（二）组织编制老龄事业发展规划和年度计划，并协调推动规划和计划的实施；
（三）健全老年人权益保障工作机制，组织协调有关部门做好老年人合法权益的保障工作；
（四）开展人口老龄化问题的调查研究，并提出对策建议；
（五）组织开展敬老、养老、助老宣传教育和敬老日活动。
民政部门负责本行政区域内养老机构的指导、监督和管理。
发展改革、财政、教育、城乡建设、交通、公安、司法、人力社保、国土房管、城乡规划、城市管理、文化、卫生计生和体育等部门依据各自职责，做好老年人权益保障工作。
分项义务 · 「市、区县（自治县）人民政府老龄工作委员会负责组织、协调、指导、督促有关部门做好老年人权益保障工作，履行下列职责：」
-/
def check_829fc067c267_8 := review .obligation 5
theorem rule_829fc067c267_8 (xs : List Item) :
    check_829fc067c267_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_829fc067c267_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_829fc067c267_8 (List.replicate 5 .yes) = .clear := by decide
example : check_829fc067c267_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_829fc067c267_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文
第二条　本市行政区域内艾滋病防治及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内艾滋病防治及其监督管理工作，适用本条例。」
-/
def domain_bf2be12d91e4_2 : Domain := ⟨"重庆市", "", "艾滋病防治及其监督管理工作", false⟩
def check_bf2be12d91e4_2 := route domain_bf2be12d91e4_2
theorem rule_bf2be12d91e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf2be12d91e4_2 p c fact other = .included ↔ territory domain_bf2be12d91e4_2 p c ∧
    fact domain_bf2be12d91e4_2.subject = .yes ∧ (domain_bf2be12d91e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf2be12d91e4_2 p c fact other
example : check_bf2be12d91e4_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_bf2be12d91e4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf2be12d91e4_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文
第十四条　感染者和病人应当履行下列义务：
（一）接受和配合流行病学调查、指导，如实提供艾滋病病情、艾滋病接触史等与流行病学调查相关的必要信息；
（二）将感染或者发病的事实及时告知其配偶、与本人有性关系者、申请结婚登记对方当事人；
（三）就医时，将感染或者发病的事实如实告知接诊医护人员；
（四）接受和配合医疗卫生机构的治疗、医学随访和指导，离开居住地一个月以上或者变更联系方式时，主动告知负责随访和治疗的医疗卫生机构人员；
（五）采取必要的防护措施，防止感染他人。
感染者和病人未按照前款第二项规定履行告知义务的，医疗卫生机构有权根据流行病学调查情况进行告知，并给予医学指导。
感染者和病人不得以任何方式故意传播艾滋病，不得编造散布虚假艾滋病疫情信息或者以患艾滋病为由寻衅滋事、恐吓威胁他人。
分项义务 · 「感染者和病人应当履行下列义务：」
-/
def check_bf2be12d91e4_14 := review .obligation 5
theorem rule_bf2be12d91e4_14 (xs : List Item) :
    check_bf2be12d91e4_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bf2be12d91e4_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bf2be12d91e4_14 (List.replicate 5 .yes) = .clear := by decide
example : check_bf2be12d91e4_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_bf2be12d91e4_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文
第十五条　感染者和病人属于无民事行为能力人或者限制民事行为能力人的，其监护人应当履行下列义务：
（一）为被监护人提供艾滋病防治教育，督促其按时接受治疗；
（二）配合医疗卫生机构对被监护人进行医学随访和指导；
（三）代为告知感染事实，并采取必要防范措施，防止被监护人感染他人。
分项义务 · 「感染者和病人属于无民事行为能力人或者限制民事行为能力人的，其监护人应当履行下列义务：」
-/
def check_bf2be12d91e4_15 := review .obligation 3
theorem rule_bf2be12d91e4_15 (xs : List Item) :
    check_bf2be12d91e4_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bf2be12d91e4_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bf2be12d91e4_15 (List.replicate 3 .yes) = .clear := by decide
example : check_bf2be12d91e4_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_bf2be12d91e4_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文
第二条　本市行政区域内节约能源（以下简称节能）及其相关的管理、服务活动，适用本条例。
地域和事项 · 「本市行政区域内节约能源（以下简称节能）及其相关的管理、服务活动，适用本条例。」
-/
def domain_e23e4cd68bef_2 : Domain := ⟨"重庆市", "", "节约能源（以下简称节能）及其相关的管理、服务活动", false⟩
def check_e23e4cd68bef_2 := route domain_e23e4cd68bef_2
theorem rule_e23e4cd68bef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e23e4cd68bef_2 p c fact other = .included ↔ territory domain_e23e4cd68bef_2 p c ∧
    fact domain_e23e4cd68bef_2.subject = .yes ∧ (domain_e23e4cd68bef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e23e4cd68bef_2 p c fact other
example : check_e23e4cd68bef_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e23e4cd68bef_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e23e4cd68bef_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文
第二十条　用能单位按照合理用能原则，加强节能管理，提高能源利用效率，实现合理用能。
用能单位应当遵守下列规定：
（一）制定并实施节能计划和节能技术措施；
（二）建立节能目标责任制，对节能工作取得成绩的集体、个人给予奖励；
（三）定期开展节能教育和岗位节能培训；
（四）加强能源计量管理，按照规定配备和使用经依法检定合格的能源计量器具；
（五）建立能源消费统计和能源利用状况分析制度，对各类能源消费实行分类计量和统计，确保能源消费统计数据真实、完整；
（六）执行节能相关的强制性国家标准；
（七）接受节能主管部门或者有关部门的节能监督检查；
（八）法律法规规定的其他事项。
分项义务 · 「用能单位应当遵守下列规定：」
-/
def check_e23e4cd68bef_20 := review .obligation 8
theorem rule_e23e4cd68bef_20 (xs : List Item) :
    check_e23e4cd68bef_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e23e4cd68bef_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e23e4cd68bef_20 (List.replicate 8 .yes) = .clear := by decide
example : check_e23e4cd68bef_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_e23e4cd68bef_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文
第二十六条　收费单位不得有下列行为：
（一）擅自设立收费项目、提高收费标准、扩大收费范围、延长收费时限、增加收费频次；
（二）依据无权设定行政事业性收费的单位的收费文件收费；
（三）收取国务院、国务院有权部门或者市人民政府明令取消的收费；
（四）拒绝执行国务院、国务院有权部门或者市人民政府批准的收费减免政策；
（五）以保证金、抵押金、储蓄金和强制商业保险、赞助以及其他形式变相收费；
（六）无合法依据强制要求行政管理相对人接受指定服务、购买指定商品，或将属于应由行政管理相对人自主选择的咨询、信息、检测等服务变为强制性服务，并收费；
（七）无合法依据强制要求行政管理相对人参加培训、学术研讨、技术考核、检查评比、学会、协会，并收费；
（八）不履行职责、不提供服务而收费；
（九）收费时不使用国务院财政部门或市财政部门统一印制的行政事业性收费票据，或者不按规定填写票据；
（十）经营性收费使用行政事业性收费票据或其他非经营性收费票据；
（十一）违反收缴分离规定直接收费；
（十二）收费资金不按规定缴入国库或者财政专户；
（十三）擅自委托其他单位收费或接受其他收费单位委托收费；
（十四）其他违反法律、法规的乱收费行为。
分项禁止 · 「收费单位不得有下列行为：」
-/
def check_c7cd60342733_26 := review .prohibition 14
theorem rule_c7cd60342733_26 (xs : List Item) :
    check_c7cd60342733_26 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_c7cd60342733_26 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_c7cd60342733_26 (List.replicate 14 .no) = .clear := by decide
example : check_c7cd60342733_26 (List.replicate 14 .unknown) = .pending := by decide
example : check_c7cd60342733_26 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文
第二条　本市行政区域内见义勇为人员的认定、奖励和保护，适用本条例。
地域和事项 · 「本市行政区域内见义勇为人员的认定、奖励和保护，适用本条例。」
-/
def domain_96d0ed89e8f3_2 : Domain := ⟨"重庆市", "", "见义勇为人员的认定、奖励和保护", false⟩
def check_96d0ed89e8f3_2 := route domain_96d0ed89e8f3_2
theorem rule_96d0ed89e8f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96d0ed89e8f3_2 p c fact other = .included ↔ territory domain_96d0ed89e8f3_2 p c ∧
    fact domain_96d0ed89e8f3_2.subject = .yes ∧ (domain_96d0ed89e8f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96d0ed89e8f3_2 p c fact other
example : check_96d0ed89e8f3_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_96d0ed89e8f3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96d0ed89e8f3_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第八条　有下列情形之一，行政机关经研究论证认为确有必要的，可以在职权范围内依法制定规范性文件：
（一）法律、法规、规章和人民代表大会及其常务委员会的决议、决定等授权制定的；
（二）法律、法规、规章以及上位规范性文件对某一方面的行政事项虽有规定，但规定不具体，需要进一步细化的；
（三）为适应经济社会发展和全面深化改革的要求，需要通过制定规范性文件对某一方面的行政事项予以规范的。
法律、法规授权的具有管理公共事务职能的组织经研究论证认为确有必要的，可以在授权范围内依法制定规范性文件。
列举情形之一 · 「有下列情形之一，行政机关经研究论证认为确有必要的，可以在职权范围内依法制定规范性文件：」
-/
def check_4b078fa4f571_8 := review .alternative 3
theorem rule_4b078fa4f571_8 (xs : List Item) :
    check_4b078fa4f571_8 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4b078fa4f571_8 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4b078fa4f571_8 (List.replicate 3 .no) = .clear := by decide
example : check_4b078fa4f571_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_4b078fa4f571_8 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第十九条　规范性文件有下列情形之一，制定机关应当组织召开论证会：
（一）有关规定的合法性、适当性需要进一步论证的；
（二）涉及本行政区域经济社会发展重大事项或者重大公共利益，以及人民群众切身利益的；
（三）可能导致本行政区域较大财政投入或者较多社会成本增加，需要进行成本效益分析的；
（四）对规范性文件的规定争议较大的；
（五）有必要进行论证的其他情形。
规范性文件有关问题依法应当进行听证或者需要进行听证的，制定机关应当组织召开听证会，充分听取其他有关国家机关、社会组织、企业事业单位和公民的意见建议。
列举情形之一 · 「规范性文件有下列情形之一，制定机关应当组织召开论证会：」
-/
def check_4b078fa4f571_19 := review .alternative 5
theorem rule_4b078fa4f571_19 (xs : List Item) :
    check_4b078fa4f571_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4b078fa4f571_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4b078fa4f571_19 (List.replicate 5 .no) = .clear := by decide
example : check_4b078fa4f571_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_4b078fa4f571_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第二十六条　有下列情形之一，经制定机关有关负责人批准，可以适当简化本条例第十六条至第二十条的有关程序规定：
（一）因应对、处置正在发生的突发事件和其他紧急情况，或者执行紧急命令，需要立即制定或者修改规范性文件的；
（二）修改规范性文件中少量的非重要条款，或者废止不合法、明显不适当的规范性文件的；
（三）需要立即制定、修改或者废止规范性文件的其他情形。
制定机关适用前款规定制定、修改或者废止规范性文件的，应当说明理由。
列举情形之一 · 「有下列情形之一，经制定机关有关负责人批准，可以适当简化本条例第十六条至第二十条的有关程序规定：」
-/
def check_4b078fa4f571_26 := review .alternative 3
theorem rule_4b078fa4f571_26 (xs : List Item) :
    check_4b078fa4f571_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4b078fa4f571_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4b078fa4f571_26 (List.replicate 3 .no) = .clear := by decide
example : check_4b078fa4f571_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_4b078fa4f571_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第三十三条　有下列情形之一，制定机关应当对规范性文件的实施情况等进行评估：
（一）经清理，对规范性文件有关制度的实施效果需要进一步研究的；
（二）规范性文件实施超过十年，或者暂行、试行的规范性文件有效期限即将届满且需要延期适用的；
（三）国家机关、社会组织、企业事业单位和公民对规范性文件的实施效果等提出较多意见的；
（四）应当进行实施情况评估的其他情形。
规范性文件实施情况评估结果应当作为规范性文件修改、废止或者决定继续适用的重要参考。
列举情形之一 · 「有下列情形之一，制定机关应当对规范性文件的实施情况等进行评估：」
-/
def check_4b078fa4f571_33 := review .alternative 4
theorem rule_4b078fa4f571_33 (xs : List Item) :
    check_4b078fa4f571_33 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4b078fa4f571_33 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4b078fa4f571_33 (List.replicate 4 .no) = .clear := by decide
example : check_4b078fa4f571_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_4b078fa4f571_33 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文
第四条　本市行政区域内计算机信息系统安全保护工作，适用本条例。
地域和事项 · 「本市行政区域内计算机信息系统安全保护工作，适用本条例。」
-/
def domain_8424cf1e4166_4 : Domain := ⟨"重庆市", "", "计算机信息系统安全保护工作", false⟩
def check_8424cf1e4166_4 := route domain_8424cf1e4166_4
theorem rule_8424cf1e4166_4 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8424cf1e4166_4 p c fact other = .included ↔ territory domain_8424cf1e4166_4 p c ∧
    fact domain_8424cf1e4166_4.subject = .yes ∧ (domain_8424cf1e4166_4.hasReferral = false ∨ other = .no) :=
  included_iff domain_8424cf1e4166_4 p c fact other
example : check_8424cf1e4166_4 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_8424cf1e4166_4 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8424cf1e4166_4 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第二条　本市行政区域内轨道交通的规划、建设、运营、综合开发以及其他相关活动，适用本条例。
地域和事项 · 「本市行政区域内轨道交通的规划、建设、运营、综合开发以及其他相关活动，适用本条例。」
-/
def domain_ffbbccced29c_2 : Domain := ⟨"重庆市", "", "轨道交通的规划、建设、运营、综合开发以及其他相关活动", false⟩
def check_ffbbccced29c_2 := route domain_ffbbccced29c_2
theorem rule_ffbbccced29c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffbbccced29c_2 p c fact other = .included ↔ territory domain_ffbbccced29c_2 p c ∧
    fact domain_ffbbccced29c_2.subject = .yes ∧ (domain_ffbbccced29c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffbbccced29c_2 p c fact other
example : check_ffbbccced29c_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_ffbbccced29c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffbbccced29c_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第十三条　上道路行驶的汽车应当符合下列规定：
（一）载货汽车与大、中型载客汽车和出租汽车车身应当喷涂车辆所有人名称或者所在地区，载货汽车与大、中型载客汽车还应当分别喷涂核定载质量、核定载客人数、放大的本车牌号等；
（二）配备有效的灭火器具、急救包、故障车警告标志等；
（三）重型、中型载货汽车应当按规定安装侧、后防护装置；
（四）车身两侧的车窗和前后窗不得放置、粘贴、喷涂妨碍安全驾驶的物品、文字、图案，不得使用镜面反光遮阳膜；
（五）道路施工养护、环卫清扫、设施维修及绿化等道路作业车辆，应当符合国家有关技术标准规定；
（六）用于公路营运的载客汽车、重型载货汽车、半挂牵引车以及危险品运输车辆应当安装、使用符合国家标准的行驶记录仪；
（七）危险品运输车辆车身前后及两侧应当喷涂或者悬挂醒目的危险品警告标志。
分项义务 · 「上道路行驶的汽车应当符合下列规定：」
-/
def check_01e10a361e8c_13 := review .obligation 7
theorem rule_01e10a361e8c_13 (xs : List Item) :
    check_01e10a361e8c_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_01e10a361e8c_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_01e10a361e8c_13 (List.replicate 7 .yes) = .clear := by decide
example : check_01e10a361e8c_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_01e10a361e8c_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第四十一条　道路上同方向左右两侧车道的机动车向同一车道变更车道时，右侧车道的机动车让左侧车道的机动车先行。
机动车通过没有交通信号灯控制也没有交通警察指挥的交叉路口，应当遵守下列规定：
（一）有让行交通标志、标线控制的，让优先通行的一方先行；
（二）没有让行交通标志、标线控制的，在进入路口前停车观察，让右方道路的来车先行,但转弯的机动车让直行的车辆先行。
分项义务 · 「机动车通过没有交通信号灯控制也没有交通警察指挥的交叉路口，应当遵守下列规定：」
-/
def check_01e10a361e8c_41 := review .obligation 2
theorem rule_01e10a361e8c_41 (xs : List Item) :
    check_01e10a361e8c_41 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_01e10a361e8c_41 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_01e10a361e8c_41 (List.replicate 2 .yes) = .clear := by decide
example : check_01e10a361e8c_41 (List.replicate 2 .unknown) = .pending := by decide
example : check_01e10a361e8c_41 (List.replicate 1 .no) = .wrongCount := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第四十四条　牵引车辆应当遵守下列规定：
（一）使用软连接牵引的，应当设置示警标识；
（二）牵引载运危险品的车辆应当由专业人员操作；
（三）挂车、拖拉机、载运危险品的车辆不得牵引车辆；
（四）不得牵引轮式专用机械车及其他轮式机械。
分项义务 · 「牵引车辆应当遵守下列规定：」
-/
def check_01e10a361e8c_44 := review .obligation 4
theorem rule_01e10a361e8c_44 (xs : List Item) :
    check_01e10a361e8c_44 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_01e10a361e8c_44 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_01e10a361e8c_44 (List.replicate 4 .yes) = .clear := by decide
example : check_01e10a361e8c_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_01e10a361e8c_44 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第五十条　机动车试车应当遵守下列规定：
（一）按照规定放置公安机关交通管理部门核发的临时号牌；
（二）由取得机动车驾驶证三年以上的驾驶人驾驶；
（三）按照公安机关交通管理部门规定的时间、路线进行；
（四）不得搭乘与试车无关的人员；
（五）不得在道路上进行制动测试。
分项义务 · 「机动车试车应当遵守下列规定：」
-/
def check_01e10a361e8c_50 := review .obligation 5
theorem rule_01e10a361e8c_50 (xs : List Item) :
    check_01e10a361e8c_50 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_01e10a361e8c_50 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_01e10a361e8c_50 (List.replicate 5 .yes) = .clear := by decide
example : check_01e10a361e8c_50 (List.replicate 5 .unknown) = .pending := by decide
example : check_01e10a361e8c_50 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第二条　在本市行政区域内从事道路运输经营、道路运输相关业务和实施道路运输管理，适用本条例。
本条例所称道路运输经营包括道路班车客运、包车客运、旅游客运、出租汽车客运等客运经营和道路货物运输经营（以下简称货运经营）。
本条例所称道路运输相关业务包括道路运输站（场）经营、机动车维修经营、机动车驾驶员培训、汽车租赁经营。
地域和事项 · 「在本市行政区域内从事道路运输经营、道路运输相关业务和实施道路运输管理，适用本条例。」
-/
def domain_054a00526d21_2 : Domain := ⟨"重庆市", "", "从事道路运输经营、道路运输相关业务和实施道路运输管理", false⟩
def check_054a00526d21_2 := route domain_054a00526d21_2
theorem rule_054a00526d21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_054a00526d21_2 p c fact other = .included ↔ territory domain_054a00526d21_2 p c ∧
    fact domain_054a00526d21_2.subject = .yes ∧ (domain_054a00526d21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_054a00526d21_2 p c fact other
example : check_054a00526d21_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_054a00526d21_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_054a00526d21_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第十六条　投入营运的巡游出租汽车应当符合下列条件：
（一）技术管理、环保等标准符合规定；
（二）标志顶灯、计程计价设备、空车标志、车载智能终端符合规定；
（三）车身颜色符合规定，并在规定位置喷印有行业投诉电话、行业编号，明示租价标志；
（四）不得违反规定在车身内外设置、张贴广告和宣传品。
巡游出租汽车经营者应当按照所取得的巡游出租汽车车辆经营权数量投入符合条件的车辆，并向经营所在地的交通主管部门申请车辆道路运输证。交通主管部门应当向符合条件并登记为巡游出租汽车客运经营的车辆核发车辆道路运输证。
分项义务 · 「投入营运的巡游出租汽车应当符合下列条件：」
-/
def check_054a00526d21_16 := review .obligation 4
theorem rule_054a00526d21_16 (xs : List Item) :
    check_054a00526d21_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_054a00526d21_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_054a00526d21_16 (List.replicate 4 .yes) = .clear := by decide
example : check_054a00526d21_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_054a00526d21_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第二十三条　出租汽车经营者应当遵守下列规定：
（一）执行国家和本市出租汽车客运经营服务规定；
（二）保持车容车貌整洁，保障车辆符合运营服务规定，车内设施设备完整、有效；
（三）不得组织人员和车辆从事定线运输；
（四）不得利用在车内安装的摄像装置等侵犯乘客隐私权；
（五）网络预约出租汽车平台公司不得允许网络预约出租汽车巡游揽客；
（六）网络预约出租汽车平台公司应当公示驾驶员从业服务注册信息；
（七）在机场、车站、码头等地点，网络预约出租汽车平台公司不得向未进入电子围栏区域的车辆派送订单。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_054a00526d21_23 := review .obligation 7
theorem rule_054a00526d21_23 (xs : List Item) :
    check_054a00526d21_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_054a00526d21_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_054a00526d21_23 (List.replicate 7 .yes) = .clear := by decide
example : check_054a00526d21_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_054a00526d21_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第四十六条　汽车租赁经营者应当遵守下列规定：
（一）按照规定办理租赁经营者备案登记手续；
（二）在经营场所和服务平台以显著方式明示服务项目、租赁流程、租赁车辆类型、收费标准、押金收取与退还、客服与监督电话等事项；
（三）建立租赁经营管理档案，并按照规定报送相关数据信息；
（四）按照国家和本市规定落实安全生产制度；
（五）与承租人签订汽车租赁合同；
（六）查验承租人和驾驶人相关证件，确保驾驶人符合安全驾驶条件；
（七）不得向承租人提供驾驶劳务；
（八）在承租人租用车辆期间，获知承租人利用租赁车辆擅自从事道路运输经营的，不得继续向承租人提供租赁车辆；
（九）不得在道路上巡游揽客；
（十）不得从事法律、法规、规章禁止的其他行为。
分项义务 · 「汽车租赁经营者应当遵守下列规定：」
-/
def check_054a00526d21_46 := review .obligation 10
theorem rule_054a00526d21_46 (xs : List Item) :
    check_054a00526d21_46 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_054a00526d21_46 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_054a00526d21_46 (List.replicate 10 .yes) = .clear := by decide
example : check_054a00526d21_46 (List.replicate 10 .unknown) = .pending := by decide
example : check_054a00526d21_46 (List.replicate 9 .no) = .wrongCount := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十八条　有下列情形之一的，且驾驶人员负同等及以上责任，交通事故依法处理后，按照以下规定处理：
（一）发生死亡一人以上交通事故的，吊销驾驶员从业资格证；
（二）发生一次死亡三人以上交通事故的，吊销事故车辆道路运输证，收回事故车辆客运经营权，道路运输经营者一年内不得新增客运线路和车辆运力；
（三）发生一次死亡十人以上交通事故的，可以吊销道路运输经营许可证。
发生死亡一人以上道路运输交通事故的，完成事故责任认定前，道路运输经营者应当停止事故车辆运行。
列举情形之一 · 「有下列情形之一的，且驾驶人员负同等及以上责任，交通事故依法处理后，按照以下规定处理：」
-/
def check_054a00526d21_88 := review .alternative 3
theorem rule_054a00526d21_88 (xs : List Item) :
    check_054a00526d21_88 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_054a00526d21_88 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_054a00526d21_88 (List.replicate 3 .no) = .clear := by decide
example : check_054a00526d21_88 (List.replicate 3 .unknown) = .pending := by decide
example : check_054a00526d21_88 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第二条　本市行政区域内邮政设施的规划和建设，邮政服务、快递业务以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内邮政设施的规划和建设，邮政服务、快递业务以及相关监督管理活动，适用本条例。」
-/
def domain_579a902cfc87_2 : Domain := ⟨"重庆市", "", "邮政设施的规划和建设，邮政服务、快递业务以及相关监督管理活动", false⟩
def check_579a902cfc87_2 := route domain_579a902cfc87_2
theorem rule_579a902cfc87_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_579a902cfc87_2 p c fact other = .included ↔ territory domain_579a902cfc87_2 p c ∧
    fact domain_579a902cfc87_2.subject = .yes ∧ (domain_579a902cfc87_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_579a902cfc87_2 p c fact other
example : check_579a902cfc87_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_579a902cfc87_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_579a902cfc87_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第二条　在本市行政区域内从事野生动物保护、管理及相关活动，适用本规定。
地域和事项 · 「在本市行政区域内从事野生动物保护、管理及相关活动，适用本规定。」
-/
def domain_697194218e5e_2 : Domain := ⟨"重庆市", "", "从事野生动物保护、管理及相关活动", false⟩
def check_697194218e5e_2 := route domain_697194218e5e_2
theorem rule_697194218e5e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_697194218e5e_2 p c fact other = .included ↔ territory domain_697194218e5e_2 p c ∧
    fact domain_697194218e5e_2.subject = .yes ∧ (domain_697194218e5e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_697194218e5e_2 p c fact other
example : check_697194218e5e_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_697194218e5e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_697194218e5e_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第九条　市、区县（自治县）野生动物保护主管部门应当加强信息技术应用，定期组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案和数据库。
对野生动物及其栖息地状况的调查、监测和评估应当包括下列内容：
（一）野生动物野外分布区域、种群数量及结构；
（二）野生动物栖息地的面积、生态状况；
（三）野生动物及其栖息地的主要威胁因素；
（四）野生动物人工繁育情况等其他需要调查、监测和评估的内容。
分项义务 · 「对野生动物及其栖息地状况的调查、监测和评估应当包括下列内容：」
-/
def check_697194218e5e_9 := review .obligation 4
theorem rule_697194218e5e_9 (xs : List Item) :
    check_697194218e5e_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_697194218e5e_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_697194218e5e_9 (List.replicate 4 .yes) = .clear := by decide
example : check_697194218e5e_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_697194218e5e_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第二十条　市、区县（自治县）野生动物保护主管部门应当按照国家有关规定组织开展野生动物收容救护工作，依法确定野生动物收容救护机构或者受托机构并公布其相关信息。
野生动物收容救护机构或者受托机构开展野生动物收容救护工作，应当遵守下列规定：
（一）建立收容救护档案，记录种类、数量、措施和状况等信息；
（二）提供适合生息繁衍的必要空间和卫生健康条件；
（三）不得虐待收容救护的野生动物；
（四）不得以收容救护为名从事买卖野生动物及其制品等法律法规规定的禁止行为；
（五）按照国家和本市有关规定处置收容救护的野生动物；
（六）定期向野生动物保护主管部门报告收容救护情况。
任何组织或者个人发现野生动物可能存在受伤、病饿、受困、迷途、搁浅等情况的，应当及时报告当地野生动物保护主管部门；必要时，可以采取合理救护措施，就近移送野生动物收容救护机构或者受托机构，不得擅自饲养野生动物。
分项义务 · 「野生动物收容救护机构或者受托机构开展野生动物收容救护工作，应当遵守下列规定：」
-/
def check_697194218e5e_20 := review .obligation 6
theorem rule_697194218e5e_20 (xs : List Item) :
    check_697194218e5e_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_697194218e5e_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_697194218e5e_20 (List.replicate 6 .yes) = .clear := by decide
example : check_697194218e5e_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_697194218e5e_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第二条　本市行政区域内铁路安全及相关管理活动，适用本条例。
本条例所称铁路，包括国家铁路和地方铁路。
地域和事项 · 「本市行政区域内铁路安全及相关管理活动，适用本条例。」
-/
def domain_a86ce9b2de09_2 : Domain := ⟨"重庆市", "", "铁路安全及相关管理活动", false⟩
def check_a86ce9b2de09_2 := route domain_a86ce9b2de09_2
theorem rule_a86ce9b2de09_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a86ce9b2de09_2 p c fact other = .included ↔ territory domain_a86ce9b2de09_2 p c ∧
    fact domain_a86ce9b2de09_2.subject = .yes ∧ (domain_a86ce9b2de09_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a86ce9b2de09_2 p c fact other
example : check_a86ce9b2de09_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_a86ce9b2de09_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a86ce9b2de09_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第三十六条　禁止实施下列危害铁路运营安全和站车秩序的行为：
（一）攀爬铁路线路设施设备，击打铁路行车设施设备；
（二）干扰检票闸机或者车门开、关，强行进出检票闸门、上下列车；
（三）擅自跨越铁路线路或者进入其他禁止通行区域；
（四）擅自进入列车司机室、机械室、乘务室等工作区域或者设备管理、行车调度等工作场所；
（五）殴打、谩骂、侮辱铁路工作人员；
（六）违反疫情防控规定；
（七）围堵列车、阻碍发车等影响列车正常运行；
（八）在禁止吸烟的列车、列车禁烟区域内使用产生烟雾的香烟替代品；
（九）法律、法规规定的其他危害铁路运营安全的行为。
分项禁止 · 「禁止实施下列危害铁路运营安全和站车秩序的行为：」
-/
def check_a86ce9b2de09_36 := review .prohibition 9
theorem rule_a86ce9b2de09_36 (xs : List Item) :
    check_a86ce9b2de09_36 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_a86ce9b2de09_36 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_a86ce9b2de09_36 (List.replicate 9 .no) = .clear := by decide
example : check_a86ce9b2de09_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_a86ce9b2de09_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文
第二条　在本市行政区域内进行防汛抗旱活动及其相关管理工作，适用本条例。
地域和事项 · 「在本市行政区域内进行防汛抗旱活动及其相关管理工作，适用本条例。」
-/
def domain_fc6ab9ce9327_2 : Domain := ⟨"重庆市", "", "进行防汛抗旱活动及其相关管理工作", false⟩
def check_fc6ab9ce9327_2 := route domain_fc6ab9ce9327_2
theorem rule_fc6ab9ce9327_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc6ab9ce9327_2 p c fact other = .included ↔ territory domain_fc6ab9ce9327_2 p c ∧
    fact domain_fc6ab9ce9327_2.subject = .yes ∧ (domain_fc6ab9ce9327_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc6ab9ce9327_2 p c fact other
example : check_fc6ab9ce9327_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_fc6ab9ce9327_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc6ab9ce9327_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文
第二条　在本市行政区域内从事防震减灾活动，适用本条例。
地域和事项 · 「在本市行政区域内从事防震减灾活动，适用本条例。」
-/
def domain_552d0ab6a9d8_2 : Domain := ⟨"重庆市", "", "从事防震减灾活动", false⟩
def check_552d0ab6a9d8_2 := route domain_552d0ab6a9d8_2
theorem rule_552d0ab6a9d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_552d0ab6a9d8_2 p c fact other = .included ↔ territory domain_552d0ab6a9d8_2 p c ∧
    fact domain_552d0ab6a9d8_2.subject = .yes ∧ (domain_552d0ab6a9d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_552d0ab6a9d8_2 p c fact other
example : check_552d0ab6a9d8_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_552d0ab6a9d8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_552d0ab6a9d8_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第二条　本市行政区域内的企业、民办非企业单位和实行企业化管理的事业单位（以下称用人单位）与本单位职工进行集体协商，订立和履行集体合同，适用本条例。
本条例所称集体协商，是指用人单位和职工方在法律地位平等的基础上，就劳动关系有关事项进行平等商谈的行为。
本条例所称集体合同，是指用人单位和职工方通过集体协商，就劳动关系有关事项订立的书面协议，包括综合性集体合同，专项集体合同，区域性、行业性集体合同。
地域和事项 · 「本市行政区域内的企业、民办非企业单位和实行企业化管理的事业单位（以下称用人单位）与本单位职工进行集体协商，订立和履行集体合同，适用本条例。」
-/
def domain_eb6d09f35f2d_2 : Domain := ⟨"重庆市", "", "的企业、民办非企业单位和实行企业化管理的事业单位（以下称用人单位）与本单位职工进行集体协商，订立和履行集体合同", false⟩
def check_eb6d09f35f2d_2 := route domain_eb6d09f35f2d_2
theorem rule_eb6d09f35f2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb6d09f35f2d_2 p c fact other = .included ↔ territory domain_eb6d09f35f2d_2 p c ∧
    fact domain_eb6d09f35f2d_2.subject = .yes ∧ (domain_eb6d09f35f2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb6d09f35f2d_2 p c fact other
example : check_eb6d09f35f2d_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_eb6d09f35f2d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb6d09f35f2d_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第十二条　市、区县（自治县）总工会应当建立集体协商指导员制度。集体协商指导员从熟悉劳动工资、经济、法律、财务等工作的人员中聘任，履行下列职责：
（一）宣传劳动法律、法规和政策，指导和帮助基层工会、职工方、用人单位协商代表开展集体协商；
（二）受地方总工会、产业工会委派或者受职工方的邀请，作为外聘协商代表参与集体协商；
（三）对集体合同订立、公布、报送、履行等情况进行监督。
分项义务 · 「集体协商指导员从熟悉劳动工资、经济、法律、财务等工作的人员中聘任，履行下列职责：」
-/
def check_eb6d09f35f2d_12 := review .obligation 3
theorem rule_eb6d09f35f2d_12 (xs : List Item) :
    check_eb6d09f35f2d_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_eb6d09f35f2d_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_eb6d09f35f2d_12 (List.replicate 3 .yes) = .clear := by decide
example : check_eb6d09f35f2d_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_eb6d09f35f2d_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第三十一条　有下列情形之一的，用人单位和职工方双方或者一方可以变更或者解除集体合同：
（一）双方协商一致；
（二）集体合同约定的变更或者解除条件出现的；
（三）因不可抗力或者订立集体合同时所依据的客观情况发生重大变化，致使集体合同部分或者全部内容无法履行的；
（四）法律、法规、规章规定的其他情形。
提出变更或者解除集体合同的一方，应当以书面形式说明理由，并提供相关依据。
列举情形之一 · 「有下列情形之一的，用人单位和职工方双方或者一方可以变更或者解除集体合同：」
-/
def check_eb6d09f35f2d_31 := review .alternative 4
theorem rule_eb6d09f35f2d_31 (xs : List Item) :
    check_eb6d09f35f2d_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_eb6d09f35f2d_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_eb6d09f35f2d_31 (List.replicate 4 .no) = .clear := by decide
example : check_eb6d09f35f2d_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_eb6d09f35f2d_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文
第二条　本市行政区域内促进青年创业工作，以及相关管理、服务等活动，适用本条例。
本条例所称青年创业，是指由年龄在十八周岁以上、四十五周岁以下的人员作为主体开展的创业活动，包括创办企业、从事个体经营、开展创新创业实践等。
地域和事项 · 「本市行政区域内促进青年创业工作，以及相关管理、服务等活动，适用本条例。」
-/
def domain_ea51b41c1ea1_2 : Domain := ⟨"重庆市", "", "促进青年创业工作，以及相关管理、服务等活动", false⟩
def check_ea51b41c1ea1_2 := route domain_ea51b41c1ea1_2
theorem rule_ea51b41c1ea1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea51b41c1ea1_2 p c fact other = .included ↔ territory domain_ea51b41c1ea1_2 p c ∧
    fact domain_ea51b41c1ea1_2.subject = .yes ∧ (domain_ea51b41c1ea1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea51b41c1ea1_2 p c fact other
example : check_ea51b41c1ea1_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_ea51b41c1ea1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea51b41c1ea1_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文
第二十五条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
非物质文化遗产代表性项目的代表性传承人无正当理由不履行前款规定义务的，文化主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人；丧失传承能力的，文化主管部门可以重新认定该项目的代表性传承人。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_004e049e1fa0_25 := review .obligation 4
theorem rule_004e049e1fa0_25 (xs : List Item) :
    check_004e049e1fa0_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_004e049e1fa0_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_004e049e1fa0_25 (List.replicate 4 .yes) = .clear := by decide
example : check_004e049e1fa0_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_004e049e1fa0_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文
第二十六条　非物质文化遗产代表性项目保护单位应当履行下列职责：
（一）制定并实施项目保护规划，向文化主管部门定期报告项目保护实施情况，并接受监督；
（二）收集该项目的实物、资料，并登记、整理、建档；
（三）推荐代表性传承人；
（四）保护该项目相关的文化场所；
（五）开展该项目的展示展演活动；
（六）为该项目传承及相关活动提供必要条件；
（七）支持代表性传承人开展传承活动；
（八）其他应当履行的职责。
非物质文化遗产代表性项目的保护单位无正当理由不履行前款规定义务的，文化主管部门可以取消其保护单位资格，重新认定该项目的保护单位。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列职责：」
-/
def check_004e049e1fa0_26 := review .obligation 8
theorem rule_004e049e1fa0_26 (xs : List Item) :
    check_004e049e1fa0_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_004e049e1fa0_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_004e049e1fa0_26 (List.replicate 8 .yes) = .clear := by decide
example : check_004e049e1fa0_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_004e049e1fa0_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文
第二条　本市行政区域内未成年人犯罪的预防，适用本条例。
地域和事项 · 「本市行政区域内未成年人犯罪的预防，适用本条例。」
-/
def domain_da9d7d22325c_2 : Domain := ⟨"重庆市", "", "未成年人犯罪的预防", false⟩
def check_da9d7d22325c_2 := route domain_da9d7d22325c_2
theorem rule_da9d7d22325c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da9d7d22325c_2 p c fact other = .included ↔ territory domain_da9d7d22325c_2 p c ∧
    fact domain_da9d7d22325c_2.subject = .yes ∧ (domain_da9d7d22325c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da9d7d22325c_2 p c fact other
example : check_da9d7d22325c_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_da9d7d22325c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da9d7d22325c_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文
第五条　市、区县（自治县）人民政府在预防未成年人犯罪方面履行下列职责：
（一）将预防未成年人犯罪工作纳入国民经济和社会发展规划，相关经费纳入本级财政预算；
（二）推进实施预防未成年人犯罪相关法律、法规、规划、计划，制定完善相关政策，组织开展检查、监测评估等；
（三）建立健全预防未成年人犯罪工作支持体系；
（四）组织开展预防未成年人犯罪宣传教育；
（五）其他预防未成年人犯罪工作职责。
分项义务 · 「市、区县（自治县）人民政府在预防未成年人犯罪方面履行下列职责：」
-/
def check_da9d7d22325c_5 := review .obligation 5
theorem rule_da9d7d22325c_5 (xs : List Item) :
    check_da9d7d22325c_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_da9d7d22325c_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_da9d7d22325c_5 (List.replicate 5 .yes) = .clear := by decide
example : check_da9d7d22325c_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_da9d7d22325c_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文
第二条　本条例适用于本市行政区域内风景名胜区的设立、规划、保护、利用和管理。
地域和事项 · 「本条例适用于本市行政区域内风景名胜区的设立、规划、保护、利用和管理。」
-/
def domain_582f013a7e63_2 : Domain := ⟨"重庆市", "", "风景名胜区的设立、规划、保护、利用和管理", false⟩
def check_582f013a7e63_2 := route domain_582f013a7e63_2
theorem rule_582f013a7e63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_582f013a7e63_2 p c fact other = .included ↔ territory domain_582f013a7e63_2 p c ∧
    fact domain_582f013a7e63_2.subject = .yes ∧ (domain_582f013a7e63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_582f013a7e63_2 p c fact other
example : check_582f013a7e63_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_582f013a7e63_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_582f013a7e63_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文
第五条　市林业主管部门负责全市风景名胜区的监督管理工作，履行下列职责：
（一）组织调查、评价全市风景名胜资源；
（二）组织拟订全市风景名胜区发展规划；
（三）负责风景名胜区设立的审查、报批；
（四）负责有关风景名胜区总体规划和详细规划的编制、审查、审批；
（五）监督风景名胜区规划的实施；
（六）对市人民政府设置的风景名胜区管理机构进行指导和监督；
（七）制定有关风景名胜区管理的办法、规范和标准；
（八）法律、法规规定的其他职责。
分项义务 · 「市林业主管部门负责全市风景名胜区的监督管理工作，履行下列职责：」
-/
def check_582f013a7e63_5 := review .obligation 8
theorem rule_582f013a7e63_5 (xs : List Item) :
    check_582f013a7e63_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_582f013a7e63_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_582f013a7e63_5 (List.replicate 8 .yes) = .clear := by decide
example : check_582f013a7e63_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_582f013a7e63_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文
第六条　区县（自治县）人民政府确定的风景名胜区行政主管部门负责本行政区域内风景名胜区的监督管理工作，履行下列职责：
（一）组织调查、评价本行政区域内的风景名胜资源；
（二）根据全市风景名胜区发展规划，组织拟订本行政区域内风景名胜区的发展规划；
（三）负责风景名胜区设立的相关工作；
（四）负责市级风景名胜区总体规划和详细规划的编制、报批等相关工作；
（五）对本级人民政府设置的风景名胜区管理机构进行指导和监督；
（六）法律、法规规定的其他职责。
分项义务 · 「区县（自治县）人民政府确定的风景名胜区行政主管部门负责本行政区域内风景名胜区的监督管理工作，履行下列职责：」
-/
def check_582f013a7e63_6 := review .obligation 6
theorem rule_582f013a7e63_6 (xs : List Item) :
    check_582f013a7e63_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_582f013a7e63_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_582f013a7e63_6 (List.replicate 6 .yes) = .clear := by decide
example : check_582f013a7e63_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_582f013a7e63_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文
第七条　国家级和跨区县（自治县）的市级风景名胜区的管理机构由市人民政府设置；其他市级风景名胜区的管理机构由所在地的区县（自治县）人民政府设置。
风景名胜区管理机构负责风景名胜区的保护、统一管理工作，履行下列职责：
（一）制定并实施风景名胜资源保护的各项管理制度；
（二）组织实施风景名胜区总体规划和详细规划；
（三）负责风景名胜区内基础设施和公共设施的建设、维护和管理工作；
（四）负责风景名胜区内生态环境保护，落实有关污染防治措施；
（五）负责风景名胜区有关安全管理工作；
（六）依法查处或协助有关部门查处风景名胜区内的违法行为；
（七）国务院《风景名胜区条例》和本条例赋予的其他职责。
分项义务 · 「风景名胜区管理机构负责风景名胜区的保护、统一管理工作，履行下列职责：」
-/
def check_582f013a7e63_7 := review .obligation 7
theorem rule_582f013a7e63_7 (xs : List Item) :
    check_582f013a7e63_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_582f013a7e63_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_582f013a7e63_7 (List.replicate 7 .yes) = .clear := by decide
example : check_582f013a7e63_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_582f013a7e63_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第二条　本市行政区域内食品生产加工小作坊（以下简称食品小作坊）和食品摊贩的生产经营及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内食品生产加工小作坊（以下简称食品小作坊）和食品摊贩的生产经营及其监督管理活动，适用本条例。」
-/
def domain_979be1d2888f_2 : Domain := ⟨"重庆市", "", "食品生产加工小作坊（以下简称食品小作坊）和食品摊贩的生产经营及其监督管理活动", false⟩
def check_979be1d2888f_2 := route domain_979be1d2888f_2
theorem rule_979be1d2888f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_979be1d2888f_2 p c fact other = .included ↔ territory domain_979be1d2888f_2 p c ∧
    fact domain_979be1d2888f_2.subject = .yes ∧ (domain_979be1d2888f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_979be1d2888f_2 p c fact other
example : check_979be1d2888f_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_979be1d2888f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_979be1d2888f_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第十二条　食品小作坊从事食品生产经营活动，应当符合下列要求：
（一）食品原料、食品添加剂以及食品相关产品来源合法，符合有关食品安全标准；
（二）用水符合国家规定的生活饮用水卫生标准；
（三）使用的洗涤剂、消毒剂对人体安全、无害；
（四）食品添加剂使用符合有关食品安全标准；
（五）包装材料和容器清洁、无毒、无害，符合标准要求和法律法规规定，一次性使用的包装材料和容器不得循环使用；
（六）生产加工、贮存、运输和装卸食品的容器、工具和设备应当安全、无害，保持清洁，防止食品污染，并符合保证食品安全所需的温度、湿度等特殊要求，不得将食品与有毒、有害物品一同贮存、运输；
（七）从业人员上岗操作时穿戴清洁的工作衣帽，保持个人卫生，接触直接入口食品生产经营的人员持有健康证明；
（八）国家和本市规定的其他要求。
没有相应食品安全标准的，可以按照食品质量规范进行生产加工。
分项义务 · 「食品小作坊从事食品生产经营活动，应当符合下列要求：」
-/
def check_979be1d2888f_12 := review .obligation 8
theorem rule_979be1d2888f_12 (xs : List Item) :
    check_979be1d2888f_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_979be1d2888f_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_979be1d2888f_12 (List.replicate 8 .yes) = .clear := by decide
example : check_979be1d2888f_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_979be1d2888f_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第十四条　食品小作坊不得有下列行为：
（一）在生产经营的食品中添加药品，但是添加按照传统既是食品又是中药材的物质除外；
（二）生产经营转基因食品，未按照规定显著标示；
（三）在生产经营的食品标签、标识、说明书上标注虚假内容或者涉及疾病预防、治疗功能的内容；
（四）分装食品；
（五）食品安全法律法规禁止的其他行为。
分项禁止 · 「食品小作坊不得有下列行为：」
-/
def check_979be1d2888f_14 := review .prohibition 5
theorem rule_979be1d2888f_14 (xs : List Item) :
    check_979be1d2888f_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_979be1d2888f_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_979be1d2888f_14 (List.replicate 5 .no) = .clear := by decide
example : check_979be1d2888f_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_979be1d2888f_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第二十八条　食品摊贩从事食品经营活动，应当符合下列要求：
（一）配有防蝇、防尘、防虫、防腐等设施设备以及垃圾收集容器；
（二）包装材料和容器清洁、无毒、无害，符合标准要求和法律法规规定，一次性使用的包装材料和容器不得循环使用；
（三）从业人员保持个人卫生，接触直接入口食品经营的人员持有健康证明；
（四）使用的餐饮具和盛放直接入口食品的容器，使用前应洗净、消毒，加工生、熟食品的用具、容器分开使用，并有明显区别；
（五）遵守城市市容和环境卫生管理的相关规定；
（六）食品安全法律法规规定的其他要求。
分项义务 · 「食品摊贩从事食品经营活动，应当符合下列要求：」
-/
def check_979be1d2888f_28 := review .obligation 6
theorem rule_979be1d2888f_28 (xs : List Item) :
    check_979be1d2888f_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_979be1d2888f_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_979be1d2888f_28 (List.replicate 6 .yes) = .clear := by decide
example : check_979be1d2888f_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_979be1d2888f_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文
第二条　本条例适用于本市行政区域内高等级公路用地范围内的管线工程的建设。本条例所称高等级公路是指高速公路以及有封闭设施的一级公路和二级公路。
本条例所称管线工程是指电力、通讯、供气、供热、给水、排水、输油管线和沟渠等建设工程。
地域和事项 · 「本条例适用于本市行政区域内高等级公路用地范围内的管线工程的建设。」
-/
def domain_6a3a61f06dc8_2 : Domain := ⟨"重庆市", "", "高等级公路用地范围内的管线工程的建设", false⟩
def check_6a3a61f06dc8_2 := route domain_6a3a61f06dc8_2
theorem rule_6a3a61f06dc8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a3a61f06dc8_2 p c fact other = .included ↔ territory domain_6a3a61f06dc8_2 p c ∧
    fact domain_6a3a61f06dc8_2.subject = .yes ∧ (domain_6a3a61f06dc8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a3a61f06dc8_2 p c fact other
example : check_6a3a61f06dc8_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_6a3a61f06dc8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a3a61f06dc8_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
