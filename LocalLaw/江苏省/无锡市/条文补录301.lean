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

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第九条　共有不动产应当由共有人共同申请登记。
按份共有人转让其享有的不动产份额，受让人是共有人以外的人的，还应当提交其已将转让条件通知其他共有人和其他共有人放弃优先购买权的材料。
有下列情形之一的，可以由部分共有人申请：
（一）处分按份共有的不动产，可以由占份额三分之二以上的按份共有人共同申请，但不动产登记簿记载共有人另有约定的除外；
（二）共有不动产因共有人姓名、名称发生变化申请变更登记的，可以由姓名、名称发生变化的权利人申请；
（三）共有不动产坐落、界址、面积等状况发生变化的，可以由共有人中的一人或者多人申请。
列举情形之一 · 「有下列情形之一的，可以由部分共有人申请：」
-/
def check_adf5ac18c003_9 := review .alternative 3
theorem rule_adf5ac18c003_9 (xs : List Item) :
    check_adf5ac18c003_9 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_adf5ac18c003_9 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_adf5ac18c003_9 (List.replicate 3 .no) = .clear := by decide
example : check_adf5ac18c003_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_adf5ac18c003_9 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第四十三条　有下列情形之一的，当事人应当持不动产登记证明、抵押权变更等必要材料，申请抵押权变更登记：
（一）抵押人、抵押权人的姓名或者名称变更的；
（二）被担保的主债权数额变更的；
（三）债务履行期限变更的；
（四）抵押权顺位变更的；
（五）法律、行政法规规定的其他情形。
上述抵押权的变更对其他抵押权人产生不利影响的，还应当提交其他抵押权人书面同意的材料。
列举情形之一 · 「有下列情形之一的，当事人应当持不动产登记证明、抵押权变更等必要材料，申请抵押权变更登记：」
-/
def check_adf5ac18c003_43 := review .alternative 5
theorem rule_adf5ac18c003_43 (xs : List Item) :
    check_adf5ac18c003_43 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_adf5ac18c003_43 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_adf5ac18c003_43 (List.replicate 5 .no) = .clear := by decide
example : check_adf5ac18c003_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_adf5ac18c003_43 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第四十四条　有下列情形之一的，当事人应当持不动产登记证明、最高额抵押权发生变更的材料等必要材料，申请最高额抵押权变更登记：
（一）抵押人、抵押权人的姓名或者名称变更的；
（二）债权范围变更的；
（三）最高债权额变更的；
（四）债权确定的期间变更的；
（五）抵押权顺位变更的；
（六）法律、行政法规规定的其他情形。
上述抵押权的变更对其他抵押权人产生不利影响的，还应当提交其他抵押权人书面同意的材料。
列举情形之一 · 「有下列情形之一的，当事人应当持不动产登记证明、最高额抵押权发生变更的材料等必要材料，申请最高额抵押权变更登记：」
-/
def check_adf5ac18c003_44 := review .alternative 6
theorem rule_adf5ac18c003_44 (xs : List Item) :
    check_adf5ac18c003_44 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_adf5ac18c003_44 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_adf5ac18c003_44 (List.replicate 6 .no) = .clear := by decide
example : check_adf5ac18c003_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_adf5ac18c003_44 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文
第二条　本市行政区域内义务教育均衡发展的实施与管理，适用本条例。
本条例所称义务教育均衡发展，是指本市实施九年义务教育，实现入学机会、办学条件、师资配置基本均衡，学校管理和教育质量水平整体提升，保障所有适龄儿童、少年接受公平优质的义务教育。
地域和事项 · 「本市行政区域内义务教育均衡发展的实施与管理，适用本条例。」
-/
def domain_823bd5d3c5d8_2 : Domain := ⟨"江苏省", "无锡市", "义务教育均衡发展的实施与管理", false⟩
def check_823bd5d3c5d8_2 := route domain_823bd5d3c5d8_2
theorem rule_823bd5d3c5d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_823bd5d3c5d8_2 p c fact other = .included ↔ territory domain_823bd5d3c5d8_2 p c ∧
    fact domain_823bd5d3c5d8_2.subject = .yes ∧ (domain_823bd5d3c5d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_823bd5d3c5d8_2 p c fact other
example : check_823bd5d3c5d8_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_823bd5d3c5d8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_823bd5d3c5d8_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第十六条　协商代表应当履行下列职责：
（一）参加工资集体协商，真实反映本方意愿；
（二）及时向本方人员公布工资协商情况；
（三）代表本方参加工资协商争议的处理；
（四）监督工资协议的履行；
（五）法律、法规和规章规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_6678eb062d16_16 := review .obligation 5
theorem rule_6678eb062d16_16 (xs : List Item) :
    check_6678eb062d16_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6678eb062d16_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6678eb062d16_16 (List.replicate 5 .yes) = .clear := by decide
example : check_6678eb062d16_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_6678eb062d16_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_fdb5285a6d90_2 : Domain := ⟨"江苏省", "无锡市", "优化营商环境工作", false⟩
def check_fdb5285a6d90_2 := route domain_fdb5285a6d90_2
theorem rule_fdb5285a6d90_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fdb5285a6d90_2 p c fact other = .included ↔ territory domain_fdb5285a6d90_2 p c ∧
    fact domain_fdb5285a6d90_2.subject = .yes ∧ (domain_fdb5285a6d90_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fdb5285a6d90_2 p c fact other
example : check_fdb5285a6d90_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_fdb5285a6d90_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fdb5285a6d90_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文
第二条　本市行政区域内促进低空经济发展的相关活动，适用本条例。
本条例所称低空经济，是指依托低空航空活动带动相关产业创新和场景应用形成的综合性经济形态。
地域和事项 · 「本市行政区域内促进低空经济发展的相关活动，适用本条例。」
-/
def domain_87fabaf35add_2 : Domain := ⟨"江苏省", "无锡市", "促进低空经济发展的相关活动", false⟩
def check_87fabaf35add_2 := route domain_87fabaf35add_2
theorem rule_87fabaf35add_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87fabaf35add_2 p c fact other = .included ↔ territory domain_87fabaf35add_2 p c ∧
    fact domain_87fabaf35add_2.subject = .yes ∧ (domain_87fabaf35add_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87fabaf35add_2 p c fact other
example : check_87fabaf35add_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_87fabaf35add_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87fabaf35add_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文
第二条　本市行政区域内体育经营活动及其监督管理，适用本条例。
本条例所称体育经营活动，是指以体育活动为内容，以健身休闲、竞赛表演、场馆服务、体育经纪、体育培训等为主要形式的经营活动。
地域和事项 · 「本市行政区域内体育经营活动及其监督管理，适用本条例。」
-/
def domain_5ca36d02107e_2 : Domain := ⟨"江苏省", "无锡市", "体育经营活动及其监督管理", false⟩
def check_5ca36d02107e_2 := route domain_5ca36d02107e_2
theorem rule_5ca36d02107e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ca36d02107e_2 p c fact other = .included ↔ territory domain_5ca36d02107e_2 p c ∧
    fact domain_5ca36d02107e_2.subject = .yes ∧ (domain_5ca36d02107e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ca36d02107e_2 p c fact other
example : check_5ca36d02107e_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_5ca36d02107e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ca36d02107e_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文
第五条　经营者及其从业人员应当遵守下列规定：
（一）依法办理市场主体登记，取得营业执照；
（二）在经营场所显著位置公示服务项目、收费标准，不得对消费者进行虚假宣传或者强制消费；
（三）体育经营活动场所接纳消费者的数量应当符合国家关于人员容量的控制规定；
（四）体育经营活动产生的振动、噪声及排放的其他污染物，不得超过规定的环境标准；
（五）不得利用体育活动及其场所从事赌博、色情、暴力以及其他危害社会和身心健康的活动；
（六）从事体育技能培训、辅导、裁判、救生等工作的从业人员，应当按照国家规定取得相应资格；
（七）法律、法规、规章规定的其他条件。
分项义务 · 「经营者及其从业人员应当遵守下列规定：」
-/
def check_5ca36d02107e_5 := review .obligation 7
theorem rule_5ca36d02107e_5 (xs : List Item) :
    check_5ca36d02107e_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5ca36d02107e_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5ca36d02107e_5 (List.replicate 7 .yes) = .clear := by decide
example : check_5ca36d02107e_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_5ca36d02107e_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文
第十三条　参与体育经营活动的消费者应当遵守下列规定：
（一）服从现场工作人员的管理和指导，遵守体育经营活动场所的操作规程和规章制度；
（二）了解所参与体育活动的规则和特点，客观评估自身身体素质、技能水平和健康状况，充分认识体育活动的风险；
（三）规范使用体育设施、器材；
（四）不得扰乱公共秩序或者影响他人正常活动。
分项义务 · 「参与体育经营活动的消费者应当遵守下列规定：」
-/
def check_5ca36d02107e_13 := review .obligation 4
theorem rule_5ca36d02107e_13 (xs : List Item) :
    check_5ca36d02107e_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5ca36d02107e_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5ca36d02107e_13 (List.replicate 4 .yes) = .clear := by decide
example : check_5ca36d02107e_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_5ca36d02107e_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第二条　在本市行政区域内从事供水活动和使用供水及相关监督管理，适用本条例。
地域和事项 · 「在本市行政区域内从事供水活动和使用供水及相关监督管理，适用本条例。」
-/
def domain_6c0c2b241c1d_2 : Domain := ⟨"江苏省", "无锡市", "从事供水活动和使用供水及相关监督管理", false⟩
def check_6c0c2b241c1d_2 := route domain_6c0c2b241c1d_2
theorem rule_6c0c2b241c1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c0c2b241c1d_2 p c fact other = .included ↔ territory domain_6c0c2b241c1d_2 p c ∧
    fact domain_6c0c2b241c1d_2.subject = .yes ∧ (domain_6c0c2b241c1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c0c2b241c1d_2 p c fact other
example : check_6c0c2b241c1d_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_6c0c2b241c1d_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c0c2b241c1d_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文
第二条　本市行政区域内促进中小企业转变发展方式，调整优化结构，提升发展水平的活动，适用本条例。
本条例所称中小企业，是指在本市依法设立，符合国家中小企业划型标准的各类中型、小型和微型企业。
地域和事项 · 「本市行政区域内促进中小企业转变发展方式，调整优化结构，提升发展水平的活动，适用本条例。」
-/
def domain_f3e718aa6b43_2 : Domain := ⟨"江苏省", "无锡市", "促进中小企业转变发展方式，调整优化结构，提升发展水平的活动", false⟩
def check_f3e718aa6b43_2 := route domain_f3e718aa6b43_2
theorem rule_f3e718aa6b43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3e718aa6b43_2 p c fact other = .included ↔ territory domain_f3e718aa6b43_2 p c ∧
    fact domain_f3e718aa6b43_2.subject = .yes ∧ (domain_f3e718aa6b43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3e718aa6b43_2 p c fact other
example : check_f3e718aa6b43_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_f3e718aa6b43_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3e718aa6b43_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第二条　本市行政区域内公共交通的规划、建设、运营以及相关管理活动，适用本条例。
本条例所称公共交通，是指利用公共交通运载工具以及有关设施进行运营，为公众提供基本出行服务的社会公益性事业。
地域和事项 · 「本市行政区域内公共交通的规划、建设、运营以及相关管理活动，适用本条例。」
-/
def domain_2d1b19d5a5cd_2 : Domain := ⟨"江苏省", "无锡市", "公共交通的规划、建设、运营以及相关管理活动", false⟩
def check_2d1b19d5a5cd_2 := route domain_2d1b19d5a5cd_2
theorem rule_2d1b19d5a5cd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d1b19d5a5cd_2 p c fact other = .included ↔ territory domain_2d1b19d5a5cd_2 p c ∧
    fact domain_2d1b19d5a5cd_2.subject = .yes ∧ (domain_2d1b19d5a5cd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d1b19d5a5cd_2 p c fact other
example : check_2d1b19d5a5cd_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_2d1b19d5a5cd_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d1b19d5a5cd_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第十九条　公共汽车经营企业应当遵守下列规定：
（一）建立、健全管理制度，执行相关行业标准、规范；
（二）按照规定的线路、时间、站点、班次组织运营；
（三）执行规定的收费标准并公布；
（四）对从业人员进行职业素质培训；
（五）建立智能化信息管理系统，并按照需要与行业信息管理系统互联互通；
（六）及时向相关部门提供所需的信息和数据；
（七）依法应当遵守的其他规定。
分项义务 · 「公共汽车经营企业应当遵守下列规定：」
-/
def check_2d1b19d5a5cd_19 := review .obligation 7
theorem rule_2d1b19d5a5cd_19 (xs : List Item) :
    check_2d1b19d5a5cd_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2d1b19d5a5cd_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2d1b19d5a5cd_19 (List.replicate 7 .yes) = .clear := by decide
example : check_2d1b19d5a5cd_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_2d1b19d5a5cd_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第二条　本市行政区域内公路规划、建设、养护、经营、使用和管理，适用本条例。
地域和事项 · 「本市行政区域内公路规划、建设、养护、经营、使用和管理，适用本条例。」
-/
def domain_583625fa1c80_2 : Domain := ⟨"江苏省", "无锡市", "公路规划、建设、养护、经营、使用和管理", false⟩
def check_583625fa1c80_2 := route domain_583625fa1c80_2
theorem rule_583625fa1c80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_583625fa1c80_2 p c fact other = .included ↔ territory domain_583625fa1c80_2 p c ∧
    fact domain_583625fa1c80_2.subject = .yes ∧ (domain_583625fa1c80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_583625fa1c80_2 p c fact other
example : check_583625fa1c80_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_583625fa1c80_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_583625fa1c80_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第十八条　出租汽车经营者应当遵守下列规定：
（一）依法与从业人员签订劳动合同、统一格式的车辆承包运营合同；
（二）建立和落实运输安全责任制，定期进行安全检查；
（三）对从业人员进行业务培训、职业道德和安全教育；
（四）对乘客、用户提出的服务质量问题进行调查处理；
（五）按照规定向运输管理机构报送运营报表及其他运营资料；
（六）法律、法规、规章规定的其他要求。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_75b813b18933_18 := review .obligation 6
theorem rule_75b813b18933_18 (xs : List Item) :
    check_75b813b18933_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_75b813b18933_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_75b813b18933_18 (List.replicate 6 .yes) = .clear := by decide
example : check_75b813b18933_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_75b813b18933_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第十九条　出租汽车驾驶员在运营时应当遵守下列规定：
（一）携带运营证件和有效期内的计价器检定证书，按照规定放置服务卡；
（二）空车或者停车候客时显示空车标志；
（三）夜间行车时，空车标志和顶灯同时亮灯显示；
（四）下班途中、接受预约前往提供服务途中或者有其他不能运营的情况，使用暂停运营标志；
（五）按照合理线路或者乘客、用户要求的线路行驶；
（六）未经乘客、用户同意，不得招揽他人同乘或者拼装运输；
（七）按照规定使用计价器、电子货币收费系统，并主动出具有效收费凭证；
（八）及时归还乘客、用户的遗忘物品，无法归还的，上交所在单位或者公安部门；
（九）遵守停车候客站点管理规定。
分项义务 · 「出租汽车驾驶员在运营时应当遵守下列规定：」
-/
def check_75b813b18933_19 := review .obligation 9
theorem rule_75b813b18933_19 (xs : List Item) :
    check_75b813b18933_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_75b813b18933_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_75b813b18933_19 (List.replicate 9 .yes) = .clear := by decide
example : check_75b813b18933_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_75b813b18933_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文
第二条　本市行政区域内发展规划以及细化落实发展规划的专项规划、区域规划的立项、编制、实施和监督管理等活动，适用本条例。
本条例所称发展规划，是指国民经济和社会发展规划纲要。
地域和事项 · 「本市行政区域内发展规划以及细化落实发展规划的专项规划、区域规划的立项、编制、实施和监督管理等活动，适用本条例。」
-/
def domain_f20523b276f8_2 : Domain := ⟨"江苏省", "无锡市", "发展规划以及细化落实发展规划的专项规划、区域规划的立项、编制、实施和监督管理等活动", false⟩
def check_f20523b276f8_2 := route domain_f20523b276f8_2
theorem rule_f20523b276f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f20523b276f8_2 p c fact other = .included ↔ territory domain_f20523b276f8_2 p c ∧
    fact domain_f20523b276f8_2.subject = .yes ∧ (domain_f20523b276f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f20523b276f8_2 p c fact other
example : check_f20523b276f8_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_f20523b276f8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f20523b276f8_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文
第二条　本市行政区域内开展和美乡村工作及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内开展和美乡村工作及其相关活动，适用本条例。」
-/
def domain_11cef00b7965_2 : Domain := ⟨"江苏省", "无锡市", "开展和美乡村工作及其相关活动", false⟩
def check_11cef00b7965_2 := route domain_11cef00b7965_2
theorem rule_11cef00b7965_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11cef00b7965_2 p c fact other = .included ↔ territory domain_11cef00b7965_2 p c ∧
    fact domain_11cef00b7965_2.subject = .yes ∧ (domain_11cef00b7965_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11cef00b7965_2 p c fact other
example : check_11cef00b7965_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_11cef00b7965_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11cef00b7965_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第七条　地名由专名和通名两部分组成。地名的命名应当遵循下列规定：
（一）含义明确、健康，不违背公序良俗；
（二）符合地理实体的实际地域、规模、性质等特征；
（三）使用国家通用语言文字，避免使用生僻字；
（四）一般不以人名作地名，不以国家领导人的名字作地名；
（五）不以外国人名、地名作地名；
（六）不以企业名称或者商标名称作地名；
（七）国内著名的自然地理实体名称，全国范围内的县级以上行政区划名称，不应重名，并避免同音；
（八）同一个省级行政区域内的乡、镇名称，同一个县级行政区域内的村民委员会、居民委员会所在地名称，同一个建成区内的街路巷名称，同一个建成区内的具有重要地理方位意义的住宅区、楼宇名称，不应重名，并避免同音；
（九）不以国内著名的自然地理实体、历史文化遗产遗址、超出本行政区域范围的地理实体名称作行政区划专名；
（十）具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施名称，一般应当与所在地地名统一。
法律、行政法规对地名命名规则另有规定的，从其规定。
分项义务 · 「地名的命名应当遵循下列规定：」
-/
def check_38bfce2b8504_7 := review .obligation 10
theorem rule_38bfce2b8504_7 (xs : List Item) :
    check_38bfce2b8504_7 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_38bfce2b8504_7 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_38bfce2b8504_7 (List.replicate 10 .yes) = .clear := by decide
example : check_38bfce2b8504_7 (List.replicate 10 .unknown) = .pending := by decide
example : check_38bfce2b8504_7 (List.replicate 9 .no) = .wrongCount := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第十三条　门牌号的编排应当符合下列规范：
（一）使用阿拉伯数字编号；
（二）同一标准地名范围内的建筑物，按照坐落顺序统一编排，不得跳号、同号；
（三）道路两侧的建筑物按照规定的间距标准编排，相邻建筑物间距超过规定标准的预留备用门牌号；
（四）居民区内门号、楼栋号、楼单元号、户室号按照统一顺序依次编排。
分项义务 · 「门牌号的编排应当符合下列规范：」
-/
def check_38bfce2b8504_13 := review .obligation 4
theorem rule_38bfce2b8504_13 (xs : List Item) :
    check_38bfce2b8504_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_38bfce2b8504_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_38bfce2b8504_13 (List.replicate 4 .yes) = .clear := by decide
example : check_38bfce2b8504_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_38bfce2b8504_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第十三条　设置景观照明设施应当符合下列要求：
（一）符合光污染控制要求，与周围环境相协调；
（二）符合市容、交通和消防安全要求；
（三）符合建筑物、构筑物原有风格和结构安全要求。
景观照明设施用电应当与单位内部商业、办公以及其他照明用电负荷分开，并安装电表单独计量和控制。
分项义务 · 「设置景观照明设施应当符合下列要求：」
-/
def check_40e31bcb6950_13 := review .obligation 3
theorem rule_40e31bcb6950_13 (xs : List Item) :
    check_40e31bcb6950_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_40e31bcb6950_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_40e31bcb6950_13 (List.replicate 3 .yes) = .clear := by decide
example : check_40e31bcb6950_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_40e31bcb6950_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第三条　本条例适用于本市行政区域内的城市道路规划、建设、养护、维修和路政管理。
地域和事项 · 「本条例适用于本市行政区域内的城市道路规划、建设、养护、维修和路政管理。」
-/
def domain_c208b48f7dc5_3 : Domain := ⟨"江苏省", "无锡市", "的城市道路规划、建设、养护、维修和路政管理", false⟩
def check_c208b48f7dc5_3 := route domain_c208b48f7dc5_3
theorem rule_c208b48f7dc5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c208b48f7dc5_3 p c fact other = .included ↔ territory domain_c208b48f7dc5_3 p c ∧
    fact domain_c208b48f7dc5_3.subject = .yes ∧ (domain_c208b48f7dc5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_c208b48f7dc5_3 p c fact other
example : check_c208b48f7dc5_3 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_c208b48f7dc5_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c208b48f7dc5_3 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第三十一条　在法定节日假期及全市性重大公共活动期间，不得挖掘城市道路。
有下列情形之一的，城市道路不得挖掘：
（一）属于城市快速路和主干路的；
（二）新建、扩建、改建道路交付使用不满五年的；
（三）大修道路竣工后不满三年的。
因特殊情况需要挖掘的，应当经市、县级市人民政府批准。
列举情形之一 · 「有下列情形之一的，城市道路不得挖掘：」
-/
def check_c208b48f7dc5_31 := review .alternative 3
theorem rule_c208b48f7dc5_31 (xs : List Item) :
    check_c208b48f7dc5_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c208b48f7dc5_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c208b48f7dc5_31 (List.replicate 3 .no) = .clear := by decide
example : check_c208b48f7dc5_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_c208b48f7dc5_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第三十四条　挖掘城市道路的单位和个人，应当遵守下列规定：
（一）在施工地段设置围栏等安全防围设施和必要的导向、警示标志，夜间设置照明警示标志；
（二）在道路的醒目处设置标牌标明施工单位、批准挖掘时间和范围、城市道路挖掘许可证编号等内容；
（三）挖掘工程实施分段施工，主要道路口和横穿道路的挖掘工程尽可能夜间施工，白天采取措施恢复交通；
（四）不得擅自移动、拆除城市道路附属设施和交通安全设施；
（五）施工结束后及时清理施工现场，接受市政行政主管部门检查验收。
分项义务 · 「挖掘城市道路的单位和个人，应当遵守下列规定：」
-/
def check_c208b48f7dc5_34 := review .obligation 5
theorem rule_c208b48f7dc5_34 (xs : List Item) :
    check_c208b48f7dc5_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c208b48f7dc5_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c208b48f7dc5_34 (List.replicate 5 .yes) = .clear := by decide
example : check_c208b48f7dc5_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_c208b48f7dc5_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文
第九条　外送快餐生产加工场所面积与每餐次加工份数的比例应当符合下列要求：
（一）面积在五百平方米以上一千平方米以下的，每平方米不超过四份；
（二）面积大于一千平方米在一千五百平方米以下的，每平方米不超过六份；
（三）面积大于一千五百平方米在两千平方米以下的，每平方米不超过七份；
（四）面积大于两千平方米的，每平方米的加工份数可适当增加。
分项义务 · 「外送快餐生产加工场所面积与每餐次加工份数的比例应当符合下列要求：」
-/
def check_4d530027a2df_9 := review .obligation 4
theorem rule_4d530027a2df_9 (xs : List Item) :
    check_4d530027a2df_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4d530027a2df_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4d530027a2df_9 (List.replicate 4 .yes) = .clear := by decide
example : check_4d530027a2df_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_4d530027a2df_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文
第十一条　外送快餐生产经营者采购原料、半成品和食用农产品时应当符合下列要求：
（一）采购的原料、半成品和食用农产品应当符合相关食品安全标准和规定；
（二）不得采购法律法规规定禁止生产经营的食品；
（三）按有关规定索取发票等购货凭证，向食品生产单位、批发市场等批量采购食品的，还应索取检验检疫合格证明等。
分项义务 · 「外送快餐生产经营者采购原料、半成品和食用农产品时应当符合下列要求：」
-/
def check_4d530027a2df_11 := review .obligation 3
theorem rule_4d530027a2df_11 (xs : List Item) :
    check_4d530027a2df_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4d530027a2df_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4d530027a2df_11 (List.replicate 3 .yes) = .clear := by decide
example : check_4d530027a2df_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_4d530027a2df_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文
第十二条　外送快餐生产加工过程应当符合下列要求：
（一）生熟分开，防止交叉污染；
（二）当餐加工，当餐供应，烧熟煮透，中心温度不低于摄氏七十度；
（三）烹饪后至食用前需要存放二小时以上的，在高于摄氏六十度或者低于摄氏十度的条件下存放；
（四）做好每餐次食品的留样工作，每个品种留样量不少于一百克，并冷藏四十八小时。
分项义务 · 「外送快餐生产加工过程应当符合下列要求：」
-/
def check_4d530027a2df_12 := review .obligation 4
theorem rule_4d530027a2df_12 (xs : List Item) :
    check_4d530027a2df_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4d530027a2df_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4d530027a2df_12 (List.replicate 4 .yes) = .clear := by decide
example : check_4d530027a2df_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_4d530027a2df_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文
第二十条　机关、企事业单位、重大活动承办方等用餐单位订购外送快餐时应当遵守下列规定：
（一）向取得集体用餐配送食品经营许可的生产经营者订购；
（二）与外送快餐生产经营者签订供餐合同；
（三）建立主管领导负责制，配备食品安全管理员，建立食品安全管理制度；
（四）制定食物中毒和食源性疾患等突发公共卫生事件应急处理预案，建立相关应急处理机制；
（五）订购以桶装方式供应的外送快餐，其分装场所、设备设施必须符合卫生标准和要求；
（六）不得安排有有碍食品安全病症的人员从事外送快餐的分装、发放，常年从事分装、发放的人员必须每年进行健康检查，并取得健康证明；
（七）餐用废弃物应当妥善处置，不得影响公共环境卫生；
（八）发生食物中毒或者疑似食物中毒事故后，按照规定及时向所在地食品药品监督管理部门报告，并配合有关部门进行调查处理。
学校订购外送快餐还应当符合国家有关学校食堂与学生集体用餐卫生管理的规定。
分项义务 · 「机关、企事业单位、重大活动承办方等用餐单位订购外送快餐时应当遵守下列规定：」
-/
def check_4d530027a2df_20 := review .obligation 8
theorem rule_4d530027a2df_20 (xs : List Item) :
    check_4d530027a2df_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4d530027a2df_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4d530027a2df_20 (List.replicate 8 .yes) = .clear := by decide
example : check_4d530027a2df_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_4d530027a2df_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文
第五条　市住房城乡建设部门负责滨水公共空间的综合管理工作，履行下列职责：
（一）组织编制滨水公共空间建设导则和建设计划；
（二）组织制定滨水公共空间管理规范和政策；
（三）督促落实滨水公共空间相关建设、管理活动；
（四）市人民政府确定的其他职责。
自然资源规划、水利、市政园林、城市管理、文广旅游、交通运输、生态环境、体育、工业和信息化等有关部门，按照各自职责共同做好滨水公共空间规划、建设、开放、保护和管理的相关工作。
分项义务 · 「市住房城乡建设部门负责滨水公共空间的综合管理工作，履行下列职责：」
-/
def check_411d801f030f_5 := review .obligation 4
theorem rule_411d801f030f_5 (xs : List Item) :
    check_411d801f030f_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_411d801f030f_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_411d801f030f_5 (List.replicate 4 .yes) = .clear := by decide
example : check_411d801f030f_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_411d801f030f_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文
第二条　本市行政区域内见义勇为人员的奖励和保护，适用本条例。
本条例所称见义勇为人员，是指在法定职责、法定义务或者约定义务之外，为保护国家利益、集体利益、社会公共利益或者他人人身、财产安全，挺身而出，同违法犯罪行为作斗争或者抢险、救灾、救人等见义勇为中表现突出的行为人。
地域和事项 · 「本市行政区域内见义勇为人员的奖励和保护，适用本条例。」
-/
def domain_58f8394d5e5b_2 : Domain := ⟨"江苏省", "无锡市", "见义勇为人员的奖励和保护", false⟩
def check_58f8394d5e5b_2 := route domain_58f8394d5e5b_2
theorem rule_58f8394d5e5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58f8394d5e5b_2 p c fact other = .included ↔ territory domain_58f8394d5e5b_2 p c ∧
    fact domain_58f8394d5e5b_2.subject = .yes ∧ (domain_58f8394d5e5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58f8394d5e5b_2 p c fact other
example : check_58f8394d5e5b_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_58f8394d5e5b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58f8394d5e5b_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第十四条　生产经营单位依法设置的专职安全生产分管负责人，除协助主要负责人履行安全生产管理职责外，还应当履行下列职责：
（一）对安全生产工作实施日常监督管理，督促落实安全生产管理制度和技术标准、操作规程；
（二）检查安全生产管理机构履行职责的情况；
（三）落实安全生产教育和培训计划；
（四）组织实施安全生产风险评估、事故隐患排查及整改；
（五）协调解决安全生产工作中的问题，并向主要负责人报告；
（六）法律、法规规定的其他安全生产职责。
生产经营单位其他分管负责人在分管业务范围内履行安全生产工作职责；生产经营单位部门负责人在部门业务范围内履行安全生产工作职责。
鼓励符合规定的生产经营单位施行安全总监制度。
分项义务 · 「生产经营单位依法设置的专职安全生产分管负责人，除协助主要负责人履行安全生产管理职责外，还应当履行下列职责：」
-/
def check_3f1138a69e6d_14 := review .obligation 6
theorem rule_3f1138a69e6d_14 (xs : List Item) :
    check_3f1138a69e6d_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3f1138a69e6d_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3f1138a69e6d_14 (List.replicate 6 .yes) = .clear := by decide
example : check_3f1138a69e6d_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_3f1138a69e6d_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第十七条　生产经营单位安全生产管理机构和安全生产管理人员除履行《中华人民共和国安全生产法》《江苏省安全生产条例》等法律、法规规定的职责外，还应当履行下列职责：
（一）检查本单位年度安全生产工作计划和重大安全生产技术项目实施、安全生产各项投入等情况；
（二）督促落实消除生产安全事故隐患的措施；
（三）督促检查承包、承租单位履行安全生产职责。
分项义务 · 「生产经营单位安全生产管理机构和安全生产管理人员除履行《中华人民共和国安全生产法》《江苏省安全生产条例》等法律、法规规定的职责外，还应当履行下列职责：」
-/
def check_3f1138a69e6d_17 := review .obligation 3
theorem rule_3f1138a69e6d_17 (xs : List Item) :
    check_3f1138a69e6d_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3f1138a69e6d_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3f1138a69e6d_17 (List.replicate 3 .yes) = .clear := by decide
example : check_3f1138a69e6d_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_3f1138a69e6d_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第二十一条　生产经营单位对重大危险源应当采取下列措施：
（一）按照有关规定办理重大危险源备案；
（二）建立运行管理档案，对运行情况进行全程监控；
（三）定期对设施、设备进行检测、检验；
（四）定期进行安全评估；
（五）定期检查重大危险源的安全状态；
（六）制定应急预案，定期组织应急救援演练。
生产经营单位可以委托具有相应资质的安全生产中介服务机构，对重大危险源进行检测和安全评估。
分项义务 · 「生产经营单位对重大危险源应当采取下列措施：」
-/
def check_3f1138a69e6d_21 := review .obligation 6
theorem rule_3f1138a69e6d_21 (xs : List Item) :
    check_3f1138a69e6d_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3f1138a69e6d_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3f1138a69e6d_21 (List.replicate 6 .yes) = .clear := by decide
example : check_3f1138a69e6d_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_3f1138a69e6d_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第二十七条　生产经营单位将场所出租给其他单位，并和租赁单位在同一区域内进行生产经营活动的，签订的安全生产管理协议应当包括下列内容：
（一）双方安全生产职责、各自管理的区域范围；
（二）出租场所的基本情况和安全生产要求；
（三）安全生产管理制度建设、生产安全事故应急救援和善后赔偿；
（四）生产安全事故的报告、配合事故调查处理；
（五）其他在安全生产方面应当约定的权利和义务。
生产经营单位不得出租有安全隐患的场所，或者将场所出租、提供给不具备安全生产条件或者相应资质的单位或者个人从事生产经营活动。
分项义务 · 「生产经营单位将场所出租给其他单位，并和租赁单位在同一区域内进行生产经营活动的，签订的安全生产管理协议应当包括下列内容：」
-/
def check_3f1138a69e6d_27 := review .obligation 5
theorem rule_3f1138a69e6d_27 (xs : List Item) :
    check_3f1138a69e6d_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3f1138a69e6d_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3f1138a69e6d_27 (List.replicate 5 .yes) = .clear := by decide
example : check_3f1138a69e6d_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_3f1138a69e6d_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第三十九条　镇人民政府、街道办事处、开发区（园区）管理机构应当履行下列职责：
（一）完善安全生产监督管理责任体系；
（二）加强安全生产监督管理机构以及专职安全员队伍能力建设；
（三）督促专门的安全生产监督管理机构按照相应的职责履行安全生产管理职能，指导村民委员会、居民委员会做好安全生产工作；
（四）监督、检查本辖区内生产经营单位的安全生产状况，依法开展安全生产行政执法；
（五）发生生产安全事故时，按照规定向负有安全生产监督管理职责的部门和上一级人民政府报告，协助做好事故调查处理工作；
（六）法律、法规规定的其他职责。
镇人民政府、街道办事处、开发区（园区）管理机构在监督检查中发现安全生产违法行为或者生产安全事故隐患的，应当按照职权予以处理或者按照有关规定报告、移送。
分项义务 · 「镇人民政府、街道办事处、开发区（园区）管理机构应当履行下列职责：」
-/
def check_3f1138a69e6d_39 := review .obligation 6
theorem rule_3f1138a69e6d_39 (xs : List Item) :
    check_3f1138a69e6d_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3f1138a69e6d_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3f1138a69e6d_39 (List.replicate 6 .yes) = .clear := by decide
example : check_3f1138a69e6d_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_3f1138a69e6d_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文
第六条　举行集会、游行、示威，必须有负责人。负责人必须持本人居民身份证或者其他合法身份证件，在举行集会、游行、示威的五日前向主管机关递交申请书。以信件、电话、电报或者其他方式提出申请的，主管机关不予受理。
申请书中应当载明下列事项：
（一）集会、游行、示威的目的、方式；
（二）集会、游行、示威使用的标语、口号；
（三）集会、游行、示威的人数；
（四）集会、游行、示威开始和结束的时间、集合地点、解散地点及途经路线；
（五）集会、游行、示威使用的车辆、音响设备及其他器材设备的名称、种类和数量；
（六）集会、游行、示威的负责人的姓名、职业、住址。
以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威的，必须经本单位负责人批准。申请书必须加盖该单位的公章。
符合上述申请条件的，负责人应当同时填写申请登记表。
分项义务 · 「申请书中应当载明下列事项：」
-/
def check_f5dd9a29fb18_6 := review .obligation 6
theorem rule_f5dd9a29fb18_6 (xs : List Item) :
    check_f5dd9a29fb18_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f5dd9a29fb18_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f5dd9a29fb18_6 (List.replicate 6 .yes) = .clear := by decide
example : check_f5dd9a29fb18_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_f5dd9a29fb18_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文
第九条　具有下列情形之一，主管机关认为将影响集会、游行、示威顺利进行或者严重影响交通和社会秩序的，在决定许可时或者决定许可后，可以依照国家法律、法规的规定变更原申请举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：
（一）在交通流量大的路段和时间内举行集会、游行、示威的；
（二）在同一时间、同一地点、路线已有他人申请举行集会、游行、示威并已获许可的；
（三）申请举行集会、游行、示威的地点与参加的人数不相适应的；
（四）申请举行集会、游行、示威的地点、途经路线在同一时间内有重要外事活动、大型体育比赛或者有其他重大活动的；
（五）申请举行集会、游行、示威的地点和途经路线正在进行道路施工或者市政建设的；
（六）影响集会、游行、示威顺利进行或者严重影响交通秩序和社会秩序的其他情况。
列举情形之一 · 「具有下列情形之一，主管机关认为将影响集会、游行、示威顺利进行或者严重影响交通和社会秩序的，在决定许可时或者决定许可后，可以依照国家法律、法规的规定变更原申请举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：」
-/
def check_f5dd9a29fb18_9 := review .alternative 6
theorem rule_f5dd9a29fb18_9 (xs : List Item) :
    check_f5dd9a29fb18_9 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f5dd9a29fb18_9 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f5dd9a29fb18_9 (List.replicate 6 .no) = .clear := by decide
example : check_f5dd9a29fb18_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_f5dd9a29fb18_9 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文
第二条　本市行政区域内的居家养老服务及其监督管理活动，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以村（社区）为依托，以社会保障制度为支撑，为居家老年人提供的由基本公共服务、专业化服务和公益互助服务共同组成的生活照料、医疗卫生和护理、精神慰藉等服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理活动，适用本条例。」
-/
def domain_61d4f2868fa2_2 : Domain := ⟨"江苏省", "无锡市", "的居家养老服务及其监督管理活动", false⟩
def check_61d4f2868fa2_2 := route domain_61d4f2868fa2_2
theorem rule_61d4f2868fa2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61d4f2868fa2_2 p c fact other = .included ↔ territory domain_61d4f2868fa2_2 p c ∧
    fact domain_61d4f2868fa2_2.subject = .yes ∧ (domain_61d4f2868fa2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61d4f2868fa2_2 p c fact other
example : check_61d4f2868fa2_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_61d4f2868fa2_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61d4f2868fa2_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文
第二条　本市行政区域内的工会劳动法律监督工作，适用本条例。
地域和事项 · 「本市行政区域内的工会劳动法律监督工作，适用本条例。」
-/
def domain_1537a836cdbf_2 : Domain := ⟨"江苏省", "无锡市", "的工会劳动法律监督工作", false⟩
def check_1537a836cdbf_2 := route domain_1537a836cdbf_2
theorem rule_1537a836cdbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1537a836cdbf_2 p c fact other = .included ↔ territory domain_1537a836cdbf_2 p c ∧
    fact domain_1537a836cdbf_2.subject = .yes ∧ (domain_1537a836cdbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1537a836cdbf_2 p c fact other
example : check_1537a836cdbf_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_1537a836cdbf_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1537a836cdbf_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文
第八条　工会劳动法律监督员应当符合下列条件：
（一）具有一定的法律知识、政策水平和工作能力；
（二）奉公守法、公道正派，热心维护职工合法权益；
（三）经过市、不设区的市、区总工会培训、考核合格。
工会劳动法律监督员由无锡市总工会颁发《无锡市工会劳动法律监督证》。
分项义务 · 「工会劳动法律监督员应当符合下列条件：」
-/
def check_1537a836cdbf_8 := review .obligation 3
theorem rule_1537a836cdbf_8 (xs : List Item) :
    check_1537a836cdbf_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1537a836cdbf_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1537a836cdbf_8 (List.replicate 3 .yes) = .clear := by decide
example : check_1537a836cdbf_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_1537a836cdbf_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文
第二条　本市行政区域内建筑垃圾产生、收集、贮存、运输、利用、处置以及相关的规划建设、保障监督等活动，适用本条例。
地域和事项 · 「本市行政区域内建筑垃圾产生、收集、贮存、运输、利用、处置以及相关的规划建设、保障监督等活动，适用本条例。」
-/
def domain_48608b8dc31b_2 : Domain := ⟨"江苏省", "无锡市", "建筑垃圾产生、收集、贮存、运输、利用、处置以及相关的规划建设、保障监督等活动", false⟩
def check_48608b8dc31b_2 := route domain_48608b8dc31b_2
theorem rule_48608b8dc31b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48608b8dc31b_2 p c fact other = .included ↔ territory domain_48608b8dc31b_2 p c ∧
    fact domain_48608b8dc31b_2.subject = .yes ∧ (domain_48608b8dc31b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48608b8dc31b_2 p c fact other
example : check_48608b8dc31b_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_48608b8dc31b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48608b8dc31b_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文
第二十三条　建筑垃圾道路运输单位承运建筑垃圾应当遵守下列规定：
（一）使用经核准的车辆运输建筑垃圾，并随车携带标识；
（二）车辆全程保持密闭，不得沿途滴漏、遗撒；
（三）保持车辆卫星定位、行驶及装卸记录等装置开机并正常运行；
（四）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾道路运输单位承运建筑垃圾应当遵守下列规定：」
-/
def check_48608b8dc31b_23 := review .obligation 4
theorem rule_48608b8dc31b_23 (xs : List Item) :
    check_48608b8dc31b_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_48608b8dc31b_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_48608b8dc31b_23 (List.replicate 4 .yes) = .clear := by decide
example : check_48608b8dc31b_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_48608b8dc31b_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文
第二十八条　建筑垃圾资源化利用企业和填埋场所的运营管理单位除遵守本条例第二十七条第一款第一项至第五项规定外，还应当遵守下列规定：
（一）如实记录建筑垃圾来源、种类、数量等信息；
（二）设置环境监测设施，按照规定将相关数据实时传输至建筑垃圾监管服务信息平台；
（三）在建筑垃圾卸料、上料及处理过程中易产生扬尘的环节，采取抑尘、降尘及除尘措施；
（四）不得接收生活垃圾、污泥、疏浚底泥、工业固体废物、农业固体废物和危险废物；
（五）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾资源化利用企业和填埋场所的运营管理单位除遵守本条例第二十七条第一款第一项至第五项规定外，还应当遵守下列规定：」
-/
def check_48608b8dc31b_28 := review .obligation 5
theorem rule_48608b8dc31b_28 (xs : List Item) :
    check_48608b8dc31b_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_48608b8dc31b_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_48608b8dc31b_28 (List.replicate 5 .yes) = .clear := by decide
example : check_48608b8dc31b_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_48608b8dc31b_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文
第三十二条　公共排水设施由排水行政主管部门通过招标、委托等方式确定符合条件的单位负责运行维护管理。
公共排水设施运行维护单位应当具备下列条件：
（一）有法人资格；
（二）有与从事排水设施运行维护活动相适应的资金和设备；
（三）有完善的运行管理和安全管理制度；
（四）技术负责人和关键岗位人员经专业培训并考核合格；
（五）有相应的良好业绩和运行维护经验；
（六）法律、法规规定的其他条件。
公共排水设施运行维护单位应当按照国家、行业和省有关技术标准、市运行维护技术规范，加强公共排水设施运行维护管理，确保公共排水设施完好和正常运行，对公共排水设施的出水水质负责，做到达标排放。
分项义务 · 「公共排水设施运行维护单位应当具备下列条件：」
-/
def check_949201351e5f_32 := review .obligation 6
theorem rule_949201351e5f_32 (xs : List Item) :
    check_949201351e5f_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_949201351e5f_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_949201351e5f_32 (List.replicate 6 .yes) = .clear := by decide
example : check_949201351e5f_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_949201351e5f_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文
第二条　本市行政区域内的教育督导工作以及相关活动，适用本条例。
本条例所称教育督导，是指市、县级市、区人民政府依法对教育及其相关工作进行监督、检查、评估和指导的活动。
地域和事项 · 「本市行政区域内的教育督导工作以及相关活动，适用本条例。」
-/
def domain_a851c0dc8868_2 : Domain := ⟨"江苏省", "无锡市", "的教育督导工作以及相关活动", false⟩
def check_a851c0dc8868_2 := route domain_a851c0dc8868_2
theorem rule_a851c0dc8868_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a851c0dc8868_2 p c fact other = .included ↔ territory domain_a851c0dc8868_2 p c ∧
    fact domain_a851c0dc8868_2.subject = .yes ∧ (domain_a851c0dc8868_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a851c0dc8868_2 p c fact other
example : check_a851c0dc8868_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_a851c0dc8868_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a851c0dc8868_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文
第二条　本市行政区域内数据资源管理、流通交易、产业发展、安全与保障等活动，适用本条例。
地域和事项 · 「本市行政区域内数据资源管理、流通交易、产业发展、安全与保障等活动，适用本条例。」
-/
def domain_e2b87a45285a_2 : Domain := ⟨"江苏省", "无锡市", "数据资源管理、流通交易、产业发展、安全与保障等活动", false⟩
def check_e2b87a45285a_2 := route domain_e2b87a45285a_2
theorem rule_e2b87a45285a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2b87a45285a_2 p c fact other = .included ↔ territory domain_e2b87a45285a_2 p c ∧
    fact domain_e2b87a45285a_2.subject = .yes ∧ (domain_e2b87a45285a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2b87a45285a_2 p c fact other
example : check_e2b87a45285a_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_e2b87a45285a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2b87a45285a_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_f8e4ccbfedfb_2 : Domain := ⟨"江苏省", "无锡市", "文明行为促进工作", false⟩
def check_f8e4ccbfedfb_2 := route domain_f8e4ccbfedfb_2
theorem rule_f8e4ccbfedfb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8e4ccbfedfb_2 p c fact other = .included ↔ territory domain_f8e4ccbfedfb_2 p c ∧
    fact domain_f8e4ccbfedfb_2.subject = .yes ∧ (domain_f8e4ccbfedfb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8e4ccbfedfb_2 p c fact other
example : check_f8e4ccbfedfb_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_f8e4ccbfedfb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8e4ccbfedfb_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文
第五条　市、县级市、区精神文明建设指导委员会制定文明行为促进工作规划和计划，统筹推进本行政区域内文明行为促进工作。
市、县级市、区精神文明建设工作机构履行下列工作职责：
（一）指导、协调相关部门开展文明行为促进工作；
（二）督促、检查文明行为促进工作落实情况；
（三）定期评估和通报本条例的实施情况；
（四）办理对文明行为促进工作的建议、投诉；
（五）其他文明行为促进工作职责。
有关部门、人民团体和具有管理公共事务职能的组织应当按照各自职责，共同做好文明行为促进工作。
分项义务 · 「市、县级市、区精神文明建设工作机构履行下列工作职责：」
-/
def check_f8e4ccbfedfb_5 := review .obligation 5
theorem rule_f8e4ccbfedfb_5 (xs : List Item) :
    check_f8e4ccbfedfb_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8e4ccbfedfb_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8e4ccbfedfb_5 (List.replicate 5 .yes) = .clear := by decide
example : check_f8e4ccbfedfb_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8e4ccbfedfb_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文
第二条　本市行政区域内促进旅游业发展的相关活动，适用本条例。
本条例所称旅游业，是指开发、利用旅游资源和设施，为旅游者提供游览、住宿、餐饮、交通、购物、娱乐、信息等服务的综合性产业，包括观光旅游、休闲旅游、度假旅游等。
地域和事项 · 「本市行政区域内促进旅游业发展的相关活动，适用本条例。」
-/
def domain_f83dc4fde213_2 : Domain := ⟨"江苏省", "无锡市", "促进旅游业发展的相关活动", false⟩
def check_f83dc4fde213_2 := route domain_f83dc4fde213_2
theorem rule_f83dc4fde213_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f83dc4fde213_2 p c fact other = .included ↔ territory domain_f83dc4fde213_2 p c ∧
    fact domain_f83dc4fde213_2.subject = .yes ∧ (domain_f83dc4fde213_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f83dc4fde213_2 p c fact other
example : check_f83dc4fde213_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_f83dc4fde213_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f83dc4fde213_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文
第二条　本市行政区域内旅游者的旅游活动，旅游市场经营、旅游安全以及相关的服务管理，适用本条例。
地域和事项 · 「本市行政区域内旅游者的旅游活动，旅游市场经营、旅游安全以及相关的服务管理，适用本条例。」
-/
def domain_59f5b49100cd_2 : Domain := ⟨"江苏省", "无锡市", "旅游者的旅游活动，旅游市场经营、旅游安全以及相关的服务管理", false⟩
def check_59f5b49100cd_2 := route domain_59f5b49100cd_2
theorem rule_59f5b49100cd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59f5b49100cd_2 p c fact other = .included ↔ territory domain_59f5b49100cd_2 p c ∧
    fact domain_59f5b49100cd_2.subject = .yes ∧ (domain_59f5b49100cd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59f5b49100cd_2 p c fact other
example : check_59f5b49100cd_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_59f5b49100cd_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59f5b49100cd_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文
第六条　市、县级市、区旅游主管部门履行下列职责：
（一）组织落实旅游市场规划和政策措施；
（二）负责旅游市场的服务、管理和监督；
（三）负责旅游市场信用体系建设；
（四）组织旅游市场服务培训、质量评估；
（五）承担旅游经济运行监测；
（六）法律、法规赋予的其他职责。
发展改革、公安、财政、自然资源规划、生态环境、市政园林、城市管理、交通运输、农业农村、卫生健康、应急管理、民族宗教、外事、行政审批、市场监管、体育、大数据管理、商务、气象等部门应当按照各自职责，共同做好旅游市场相关工作。
分项义务 · 「市、县级市、区旅游主管部门履行下列职责：」
-/
def check_59f5b49100cd_6 := review .obligation 6
theorem rule_59f5b49100cd_6 (xs : List Item) :
    check_59f5b49100cd_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_59f5b49100cd_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_59f5b49100cd_6 (List.replicate 6 .yes) = .clear := by decide
example : check_59f5b49100cd_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_59f5b49100cd_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文
第三条　本市行政区域内档案的收集、整理、保管、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内档案的收集、整理、保管、利用和管理，适用本条例。」
-/
def domain_494774c1e335_3 : Domain := ⟨"江苏省", "无锡市", "档案的收集、整理、保管、利用和管理", false⟩
def check_494774c1e335_3 := route domain_494774c1e335_3
theorem rule_494774c1e335_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_494774c1e335_3 p c fact other = .included ↔ territory domain_494774c1e335_3 p c ∧
    fact domain_494774c1e335_3.subject = .yes ∧ (domain_494774c1e335_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_494774c1e335_3 p c fact other
example : check_494774c1e335_3 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_494774c1e335_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_494774c1e335_3 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文
第三十四条　有下列行为之一的，由档案行政管理部门或者有关主管部门责令限期整改：
（一）违反本条例第十三条第一款规定，档案中介服务机构未按照规定备案的；
（二）违反本条例第二十二条规定，未妥善保管涉及个人权益档案的；
（三）违反本条例第二十四条第一款规定，改制为非公有制经济组织，未按照规定移交档案的。
有前款第二项、第三项行为逾期不改的，对单位直接负责的主管人员和其他直接责任人员依法给予行政处分。
列举情形之一 · 「有下列行为之一的，由档案行政管理部门或者有关主管部门责令限期整改：」
-/
def check_494774c1e335_34 := review .alternative 3
theorem rule_494774c1e335_34 (xs : List Item) :
    check_494774c1e335_34 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_494774c1e335_34 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_494774c1e335_34 (List.replicate 3 .no) = .clear := by decide
example : check_494774c1e335_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_494774c1e335_34 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文
第二条　本条例适用于本市行政区域内江、河、湖、荡、氿、水库、渠道等地表水体和地下水体的水生态环境保护。
地域和事项 · 「本条例适用于本市行政区域内江、河、湖、荡、氿、水库、渠道等地表水体和地下水体的水生态环境保护。」
-/
def domain_163d6b0a7b41_2 : Domain := ⟨"江苏省", "无锡市", "江、河、湖、荡、氿、水库、渠道等地表水体和地下水体的水生态环境保护", false⟩
def check_163d6b0a7b41_2 := route domain_163d6b0a7b41_2
theorem rule_163d6b0a7b41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_163d6b0a7b41_2 p c fact other = .included ↔ territory domain_163d6b0a7b41_2 p c ∧
    fact domain_163d6b0a7b41_2.subject = .yes ∧ (domain_163d6b0a7b41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_163d6b0a7b41_2 p c fact other
example : check_163d6b0a7b41_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_163d6b0a7b41_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_163d6b0a7b41_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文
第四十一条　饮用水水源保护区内的单位应当遵守下列规定：
（一）建立、健全饮用水水源保护岗位责任和操作规章制度，制定并组织演练水污染事故应急预案，接受生态环境、水利、供水等部门的监督和检查；
（二）保证水污染治理设施的正常运转，确保污染治理设施的预处理能力不低于相应生产系统应处理量；
（三）不得将未经处理或者处理后的污水排入保护区水体；
（四）因突发事故造成或者可能造成饮用水水源污染时，应当立即停止排放污染物，采取应急措施消除污染，按照有关规定报告所在地县级市、区人民政府或者生态环境部门，并通知有关取水单位。
分项义务 · 「饮用水水源保护区内的单位应当遵守下列规定：」
-/
def check_163d6b0a7b41_41 := review .obligation 4
theorem rule_163d6b0a7b41_41 (xs : List Item) :
    check_163d6b0a7b41_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_163d6b0a7b41_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_163d6b0a7b41_41 (List.replicate 4 .yes) = .clear := by decide
example : check_163d6b0a7b41_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_163d6b0a7b41_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文
第二条　本市行政区域内水资源节约利用及其相关监督管理活动，适用本条例。
本条例所称水资源，包括地表水和地下水。
本条例所称水资源节约，是指通过加强用水管理、转变用水方式，采取技术上可行、经济上合理的措施，降低水资源消耗、减少水资源损失、防止水资源浪费，合理、有效利用水资源的活动。
地域和事项 · 「本市行政区域内水资源节约利用及其相关监督管理活动，适用本条例。」
-/
def domain_27c77244cd8b_2 : Domain := ⟨"江苏省", "无锡市", "水资源节约利用及其相关监督管理活动", false⟩
def check_27c77244cd8b_2 := route domain_27c77244cd8b_2
theorem rule_27c77244cd8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27c77244cd8b_2 p c fact other = .included ↔ territory domain_27c77244cd8b_2 p c ∧
    fact domain_27c77244cd8b_2.subject = .yes ∧ (domain_27c77244cd8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27c77244cd8b_2 p c fact other
example : check_27c77244cd8b_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_27c77244cd8b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27c77244cd8b_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文
第三十三条　向他人提供使用财政资金完成的测绘成果的，应当符合国家和省相关规定。
使用财政资金完成的测绘成果有下列情形之一的，应当无偿提供：
（一）用于国家机关决策、行政管理和社会公益性事业的；
（二）用于政府及其有关部门和军队因防灾、减灾、国防建设等公共利益的；
（三）法律、法规规定无偿提供的其他情形。
除前款规定外，测绘成果依法实行有偿使用制度。
列举情形之一 · 「使用财政资金完成的测绘成果有下列情形之一的，应当无偿提供：」
-/
def check_e4502911af3b_33 := review .alternative 3
theorem rule_e4502911af3b_33 (xs : List Item) :
    check_e4502911af3b_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e4502911af3b_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e4502911af3b_33 (List.replicate 3 .no) = .clear := by decide
example : check_e4502911af3b_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_e4502911af3b_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文
第二条　本市行政区域内的海绵城市规划建设、运行维护、保障支持及其监督管理活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
本条例所称海绵城市设施，包括渗滞类设施、集蓄利用类设施、调蓄类设施、截污净化类设施、转输类设施等。
地域和事项 · 「本市行政区域内的海绵城市规划建设、运行维护、保障支持及其监督管理活动，适用本条例。」
-/
def domain_7af869af640b_2 : Domain := ⟨"江苏省", "无锡市", "的海绵城市规划建设、运行维护、保障支持及其监督管理活动", false⟩
def check_7af869af640b_2 := route domain_7af869af640b_2
theorem rule_7af869af640b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7af869af640b_2 p c fact other = .included ↔ territory domain_7af869af640b_2 p c ∧
    fact domain_7af869af640b_2.subject = .yes ∧ (domain_7af869af640b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7af869af640b_2 p c fact other
example : check_7af869af640b_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_7af869af640b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7af869af640b_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第二条　本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。」
-/
def domain_93335003cc38_2 : Domain := ⟨"江苏省", "无锡市", "的火灾预防、扑救和相关应急救援工作", false⟩
def check_93335003cc38_2 := route domain_93335003cc38_2
theorem rule_93335003cc38_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93335003cc38_2 p c fact other = .included ↔ territory domain_93335003cc38_2 p c ∧
    fact domain_93335003cc38_2.subject = .yes ∧ (domain_93335003cc38_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93335003cc38_2 p c fact other
example : check_93335003cc38_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_93335003cc38_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93335003cc38_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第十一条　市、县级市、区消防救援机构应当履行下列工作职责：
（一）落实本级消防安全工作部署，提出消防安全管理工作措施建议，定期开展消防安全形势分析评估，组织开展消防安全联合检查、专项整治和专项督查；
（二）组织开展消防工作预警提示、督办、约谈、督查、考核等工作；
（三）组织开展火灾预防、消防设施和器材日常检查、消防监督执法、火灾事故调查处理等相关工作，对单位实行清单式分类管理，监督落实消防安全责任；
（四）依法实施公众聚集场所投入使用、营业前的消防安全检查；
（五）承担城乡综合性消防救援工作，统一组织和指挥火灾扑救，依法承担灾害事故和其他应急救援工作；
（六）负责消防宣传教育，发布消防安全提示，组织指导社会消防力量建设、消防安全专门培训和消防演练；
（七）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
（八）按照规定负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练，对单位专职消防队和志愿消防队进行业务指导；
（九）推广消防科学技术研究成果；
（十）办理本级人民政府交办的消防工作事项；
（十一）法律、法规、规章规定的其他工作职责。
消防救援机构建立消防安全专家库，其成员按照规定参与消防安全相关工作。
分项义务 · 「市、县级市、区消防救援机构应当履行下列工作职责：」
-/
def check_93335003cc38_11 := review .obligation 11
theorem rule_93335003cc38_11 (xs : List Item) :
    check_93335003cc38_11 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_93335003cc38_11 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_93335003cc38_11 (List.replicate 11 .yes) = .clear := by decide
example : check_93335003cc38_11 (List.replicate 11 .unknown) = .pending := by decide
example : check_93335003cc38_11 (List.replicate 10 .no) = .wrongCount := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第十八条　消防安全重点单位除履行法律、法规和本条例第十七条规定的职责外，还应当履行下列职责：
（一）确定消防安全管理人，并将消防安全责任人和消防安全管理人名单报消防救援机构；
（二）每年对本单位进行消防安全检查评估，并将评估情况报消防救援机构；
（三）按照规定加强微型消防站、志愿消防队的建设和管理，已组建单位专职消防队的除外；
（四）加强应急处置能力建设，根据需要建立由本单位供电供水、电梯运维、消防安全管理等人员组成的专业技术处置力量，为灭火和应急救援提供技术支撑。
分项义务 · 「消防安全重点单位除履行法律、法规和本条例第十七条规定的职责外，还应当履行下列职责：」
-/
def check_93335003cc38_18 := review .obligation 4
theorem rule_93335003cc38_18 (xs : List Item) :
    check_93335003cc38_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_93335003cc38_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_93335003cc38_18 (List.replicate 4 .yes) = .clear := by decide
example : check_93335003cc38_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_93335003cc38_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第十九条　火灾高危单位除履行本条例第十七条、第十八条规定的职责外，还应当履行下列职责：
（一）按照标准配备应急逃生设施设备和疏散引导器材，落实人防、物防、技防措施；
（二）建立消防安全评估制度，委托具有资质的机构每年开展消防安全评估，评估结果向社会公开；
（三）每季度组织一次全员灭火疏散演练；
（四）按照国家有关规定投保火灾公众责任险；
（五）法律、法规、规章规定的其他消防工作职责。
分项义务 · 「火灾高危单位除履行本条例第十七条、第十八条规定的职责外，还应当履行下列职责：」
-/
def check_93335003cc38_19 := review .obligation 5
theorem rule_93335003cc38_19 (xs : List Item) :
    check_93335003cc38_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_93335003cc38_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_93335003cc38_19 (List.replicate 5 .yes) = .clear := by decide
example : check_93335003cc38_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_93335003cc38_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第二条　本市行政区域内的湿地保护以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内的湿地保护以及相关活动，适用本条例。」
-/
def domain_11af47361a40_2 : Domain := ⟨"江苏省", "无锡市", "的湿地保护以及相关活动", false⟩
def check_11af47361a40_2 := route domain_11af47361a40_2
theorem rule_11af47361a40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11af47361a40_2 p c fact other = .included ↔ territory domain_11af47361a40_2 p c ∧
    fact domain_11af47361a40_2.subject = .yes ∧ (domain_11af47361a40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11af47361a40_2 p c fact other
example : check_11af47361a40_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_11af47361a40_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11af47361a40_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第三十七条　用于居住的租赁房屋，使用燃气应当符合下列规定：
（一）用气场所及安装、使用的燃气燃烧器具、燃气配件符合法律、法规规定和相关安全技术标准；
（二）租赁双方对燃气设施以及出租人提供的燃气燃烧器具、燃气配件等安全情况进行确认，并明确使用、维护责任；
（三）出租人将安全用气规则告知承租人，发现承租人违反安全用气规则的，及时督促承租人整改；
（四）承租人遵守安全用气规则，发现燃气安全隐患的及时消除。
分项义务 · 「用于居住的租赁房屋，使用燃气应当符合下列规定：」
-/
def check_4034f05c8b82_37 := review .obligation 4
theorem rule_4034f05c8b82_37 (xs : List Item) :
    check_4034f05c8b82_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4034f05c8b82_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4034f05c8b82_37 (List.replicate 4 .yes) = .clear := by decide
example : check_4034f05c8b82_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_4034f05c8b82_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第二条　本市行政区域内的物业管理及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的物业管理及其监督管理活动，适用本条例。」
-/
def domain_0ff0fc08b1af_2 : Domain := ⟨"江苏省", "无锡市", "的物业管理及其监督管理活动", false⟩
def check_0ff0fc08b1af_2 := route domain_0ff0fc08b1af_2
theorem rule_0ff0fc08b1af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ff0fc08b1af_2 p c fact other = .included ↔ territory domain_0ff0fc08b1af_2 p c ∧
    fact domain_0ff0fc08b1af_2.subject = .yes ∧ (domain_0ff0fc08b1af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ff0fc08b1af_2 p c fact other
example : check_0ff0fc08b1af_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_0ff0fc08b1af_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ff0fc08b1af_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文
第二条　本市行政区域内的献血活动及其相关服务管理，适用本条例。
地域和事项 · 「本市行政区域内的献血活动及其相关服务管理，适用本条例。」
-/
def domain_9dd445fd9ce9_2 : Domain := ⟨"江苏省", "无锡市", "的献血活动及其相关服务管理", false⟩
def check_9dd445fd9ce9_2 := route domain_9dd445fd9ce9_2
theorem rule_9dd445fd9ce9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dd445fd9ce9_2 p c fact other = .included ↔ territory domain_9dd445fd9ce9_2 p c ∧
    fact domain_9dd445fd9ce9_2.subject = .yes ∧ (domain_9dd445fd9ce9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dd445fd9ce9_2 p c fact other
example : check_9dd445fd9ce9_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_9dd445fd9ce9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dd445fd9ce9_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文
第十八条　血站是依法设立的采集、提供医疗临床用血、不以营利为目的的公益性组织，履行下列职责：
（一）血液的采集、检测、制备、储存、调剂和质量控制；
（二）医疗临床用血供应以及医疗临床用血业务指导；
（三）疑难血型配型服务；
（四）医疗临床用血费用报销手续的办理；
（五）法律、法规规定的其他职责。
禁止非法从事采集、提供医疗临床用血活动。
分项义务 · 「血站是依法设立的采集、提供医疗临床用血、不以营利为目的的公益性组织，履行下列职责：」
-/
def check_9dd445fd9ce9_18 := review .obligation 5
theorem rule_9dd445fd9ce9_18 (xs : List Item) :
    check_9dd445fd9ce9_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9dd445fd9ce9_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9dd445fd9ce9_18 (List.replicate 5 .yes) = .clear := by decide
example : check_9dd445fd9ce9_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_9dd445fd9ce9_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文
第二条　本市行政区域内开展生态补偿活动，适用本条例。
本条例所称生态补偿，是指通过财政转移支付等方式，对因承担生态保护责任而使经济发展受到一定限制的区域内有关组织和个人给予补偿的活动。
地域和事项 · 「本市行政区域内开展生态补偿活动，适用本条例。」
-/
def domain_1699a8a9a1bc_2 : Domain := ⟨"江苏省", "无锡市", "开展生态补偿活动", false⟩
def check_1699a8a9a1bc_2 := route domain_1699a8a9a1bc_2
theorem rule_1699a8a9a1bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1699a8a9a1bc_2 p c fact other = .included ↔ territory domain_1699a8a9a1bc_2 p c ∧
    fact domain_1699a8a9a1bc_2.subject = .yes ∧ (domain_1699a8a9a1bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1699a8a9a1bc_2 p c fact other
example : check_1699a8a9a1bc_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_1699a8a9a1bc_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1699a8a9a1bc_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第二条　本市行政区域内生活垃圾的分类投放、收集、运输、处理，减量和循环利用以及相关的规划与建设、促进与监督等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
建筑垃圾、园林绿化垃圾等按照相关法律、法规进行管理。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、收集、运输、处理，减量和循环利用以及相关的规划与建设、促进与监督等活动，适用本条例。」
-/
def domain_9e42d22ba14c_2 : Domain := ⟨"江苏省", "无锡市", "生活垃圾的分类投放、收集、运输、处理，减量和循环利用以及相关的规划与建设、促进与监督等活动", false⟩
def check_9e42d22ba14c_2 := route domain_9e42d22ba14c_2
theorem rule_9e42d22ba14c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e42d22ba14c_2 p c fact other = .included ↔ territory domain_9e42d22ba14c_2 p c ∧
    fact domain_9e42d22ba14c_2.subject = .yes ∧ (domain_9e42d22ba14c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e42d22ba14c_2 p c fact other
example : check_9e42d22ba14c_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_9e42d22ba14c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e42d22ba14c_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第二十一条　生活垃圾分类投放管理责任人应当履行下列责任：
（一）建立生活垃圾分类日常管理制度，公示生活垃圾的投放地点、投放方式、投放时间等；
（二）在责任范围内开展生活垃圾分类宣传；
（三）按照有关规定设置生活垃圾分类收集点和收集容器；
（四）指导、监督责任区内的单位和个人进行生活垃圾分类投放；
（五）将分类投放的生活垃圾交由符合规定条件的生活垃圾收集、运输单位收集、运输；
（六）对不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的单位和个人，予以劝导，并督促改正；拒不改正的，及时向所在地镇人民政府（街道办事处）或者环境卫生行政管理部门报告。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列责任：」
-/
def check_9e42d22ba14c_21 := review .obligation 6
theorem rule_9e42d22ba14c_21 (xs : List Item) :
    check_9e42d22ba14c_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9e42d22ba14c_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9e42d22ba14c_21 (List.replicate 6 .yes) = .clear := by decide
example : check_9e42d22ba14c_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_9e42d22ba14c_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第二十九条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备相应的收集、运输设备和作业人员；
（二）使用密闭的运输工具，标示明显的分类收集、运输标识，安装车载卫星定位系统，并保持功能完好、外观整洁；
（三）收集、运输生活垃圾后，将生活垃圾收集容器复位，清扫作业场地；
（四）按照规定的时间、路线和要求分类收集、运输生活垃圾，不得沿途丢弃、遗撒生活垃圾或者滴漏污水；
（五）将生活垃圾及时运送至指定的转运或者处理场所；
（六）建立台账，记录生活垃圾来源、种类、数量、去向等，并每月向环境卫生行政管理部门报备；
（七）有关生活垃圾分类收集、运输的其他规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_9e42d22ba14c_29 := review .obligation 7
theorem rule_9e42d22ba14c_29 (xs : List Item) :
    check_9e42d22ba14c_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9e42d22ba14c_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9e42d22ba14c_29 (List.replicate 7 .yes) = .clear := by decide
example : check_9e42d22ba14c_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_9e42d22ba14c_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第二条　本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、应急处置及其监督管理，适用本条例。
本条例所称电梯，包括载人（货）电梯、自动扶梯、自动人行道等，具体范围按照国家规定的特种设备目录确定。
地域和事项 · 「本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、应急处置及其监督管理，适用本条例。」
-/
def domain_899c1a097606_2 : Domain := ⟨"江苏省", "无锡市", "电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、应急处置及其监督管理", false⟩
def check_899c1a097606_2 := route domain_899c1a097606_2
theorem rule_899c1a097606_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_899c1a097606_2 p c fact other = .included ↔ territory domain_899c1a097606_2 p c ∧
    fact domain_899c1a097606_2.subject = .yes ∧ (domain_899c1a097606_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_899c1a097606_2 p c fact other
example : check_899c1a097606_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_899c1a097606_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_899c1a097606_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第二十六条　有下列情形之一，可能影响电梯使用安全的，电梯使用单位可以委托具有检验、检测资质的机构进行电梯安全评估：
（一）电梯使用超过十五年的；
（二）因电梯故障导致人员伤亡的；
（三）因受水灾、火灾、地震等灾害影响停用的；
（四）影响电梯安全使用的其他情形。
电梯安全评估结论应当作为是否继续使用电梯或者对电梯进行改造、修理、更新的参考。
列举情形之一 · 「有下列情形之一，可能影响电梯使用安全的，电梯使用单位可以委托具有检验、检测资质的机构进行电梯安全评估：」
-/
def check_899c1a097606_26 := review .alternative 4
theorem rule_899c1a097606_26 (xs : List Item) :
    check_899c1a097606_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_899c1a097606_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_899c1a097606_26 (List.replicate 4 .no) = .clear := by decide
example : check_899c1a097606_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_899c1a097606_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文
第二条　本市行政区域内知识产权促进、服务、保护以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本市行政区域内知识产权促进、服务、保护以及相关活动，适用本条例。」
-/
def domain_dbbea5e914b4_2 : Domain := ⟨"江苏省", "无锡市", "知识产权促进、服务、保护以及相关活动", false⟩
def check_dbbea5e914b4_2 := route domain_dbbea5e914b4_2
theorem rule_dbbea5e914b4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dbbea5e914b4_2 p c fact other = .included ↔ territory domain_dbbea5e914b4_2 p c ∧
    fact domain_dbbea5e914b4_2.subject = .yes ∧ (domain_dbbea5e914b4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dbbea5e914b4_2 p c fact other
example : check_dbbea5e914b4_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_dbbea5e914b4_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dbbea5e914b4_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文
第八条　举办社会医疗机构，应当具备下列条件：
（一）有符合规定的名称、组织机构和场所；
（二）有与其开展的业务相适应的经费、设施、设备和医疗卫生人员；
（三）有相应的规章制度；
（四）能够独立承担民事责任；
（五）法律、行政法规规定的其他条件。
卫生健康部门应当在办事服务窗口和政务网站公开举办社会医疗机构的相关标准、条件及流程。
分项义务 · 「举办社会医疗机构，应当具备下列条件：」
-/
def check_ae5cdf40cfd9_8 := review .obligation 5
theorem rule_ae5cdf40cfd9_8 (xs : List Item) :
    check_ae5cdf40cfd9_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ae5cdf40cfd9_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ae5cdf40cfd9_8 (List.replicate 5 .yes) = .clear := by decide
example : check_ae5cdf40cfd9_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_ae5cdf40cfd9_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文
第二十二条　社会医疗机构有下列情形之一的，审批或者备案机关可以给予一至六个月的暂缓校验期：
（一）执业期间不符合医疗机构基本标准的；
（二）处于限期改正期间的；
（三）发生二级以上医疗事故，或者其他重大意外事故，尚未妥善处理的；
（四）管理混乱，有章不循，存在事故隐患未得到改进的；
（五）停业整顿期限未满的；
（六）校验审查所涉及的有关文件、病案和材料存在隐瞒、弄虚作假情况的；
（七）国家和省规定的其他情形。
社会医疗机构在暂缓校验期内，不得发布医疗服务信息和广告；未设床位的不得执业；除急救外，设床位的不得开展门诊业务、收治新病人。
列举情形之一 · 「社会医疗机构有下列情形之一的，审批或者备案机关可以给予一至六个月的暂缓校验期：」
-/
def check_ae5cdf40cfd9_22 := review .alternative 7
theorem rule_ae5cdf40cfd9_22 (xs : List Item) :
    check_ae5cdf40cfd9_22 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_ae5cdf40cfd9_22 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_ae5cdf40cfd9_22 (List.replicate 7 .no) = .clear := by decide
example : check_ae5cdf40cfd9_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_ae5cdf40cfd9_22 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文
第二条　本条例适用于本市行政区域内公共安全保障、社会治安防控、矛盾纠纷化解、基层社会治理，以及相关保障促进等活动。
地域和事项 · 「本条例适用于本市行政区域内公共安全保障、社会治安防控、矛盾纠纷化解、基层社会治理，以及相关保障促进等活动。」
-/
def domain_db966d46a0bc_2 : Domain := ⟨"江苏省", "无锡市", "公共安全保障、社会治安防控、矛盾纠纷化解、基层社会治理，以及相关保障促进等活动", false⟩
def check_db966d46a0bc_2 := route domain_db966d46a0bc_2
theorem rule_db966d46a0bc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db966d46a0bc_2 p c fact other = .included ↔ territory domain_db966d46a0bc_2 p c ∧
    fact domain_db966d46a0bc_2.subject = .yes ∧ (domain_db966d46a0bc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db966d46a0bc_2 p c fact other
example : check_db966d46a0bc_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_db966d46a0bc_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db966d46a0bc_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文
第八条　燃放烟花爆竹，应当遵守下列要求：
（一）不得向烟花爆竹零售点、行人、车辆、建筑物、构筑物、建筑工地、树木、河道、公共绿地、窨井等投掷烟花爆竹；
（二）不得在建筑物、构筑物内燃放或者从建筑物、构筑物向外燃放、抛掷烟花爆竹；
（三）不得在车辆、船舶等交通工具上燃放烟花爆竹；
（四）不得妨碍行人、车辆安全通行；
（五）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
分项义务 · 「燃放烟花爆竹，应当遵守下列要求：」
-/
def check_9ef4363a3ad0_8 := review .obligation 5
theorem rule_9ef4363a3ad0_8 (xs : List Item) :
    check_9ef4363a3ad0_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ef4363a3ad0_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ef4363a3ad0_8 (List.replicate 5 .yes) = .clear := by decide
example : check_9ef4363a3ad0_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ef4363a3ad0_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文
第二条　本市行政区域内心理健康促进与精神障碍的预防、诊治、康复，严重精神障碍患者的服务与管理等相关活动，适用本条例。
地域和事项 · 「本市行政区域内心理健康促进与精神障碍的预防、诊治、康复，严重精神障碍患者的服务与管理等相关活动，适用本条例。」
-/
def domain_e19c0cc1029a_2 : Domain := ⟨"江苏省", "无锡市", "心理健康促进与精神障碍的预防、诊治、康复，严重精神障碍患者的服务与管理等相关活动", false⟩
def check_e19c0cc1029a_2 := route domain_e19c0cc1029a_2
theorem rule_e19c0cc1029a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e19c0cc1029a_2 p c fact other = .included ↔ territory domain_e19c0cc1029a_2 p c ∧
    fact domain_e19c0cc1029a_2.subject = .yes ∧ (domain_e19c0cc1029a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e19c0cc1029a_2 p c fact other
example : check_e19c0cc1029a_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_e19c0cc1029a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e19c0cc1029a_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文
第十九条　心理咨询机构及其心理咨询人员提供心理咨询服务应当遵守下列规定：
（一）实行心理咨询人员实名服务；
（二）向接受咨询者告知心理咨询服务的性质以及相关权利义务；
（三）发现接受咨询者有伤害自身或者危害他人安全倾向的，应当采取必要的安全措施，并及时通知其近亲属；
（四）发现接受咨询者可能患有精神障碍的，建议其到符合规定的精神卫生医疗机构就诊；
（五）不得从事心理治疗或者精神障碍的诊断、治疗；
（六）法律、法规规定的其他要求。
心理咨询机构及其心理咨询人员应当依法保护接受咨询者的隐私和个人信息；确实需要进行案例讨论或者采用案例进行教学、科研的，应当隐去可能据以辨认接受咨询者身份的有关信息。
分项义务 · 「心理咨询机构及其心理咨询人员提供心理咨询服务应当遵守下列规定：」
-/
def check_e19c0cc1029a_19 := review .obligation 6
theorem rule_e19c0cc1029a_19 (xs : List Item) :
    check_e19c0cc1029a_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e19c0cc1029a_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e19c0cc1029a_19 (List.replicate 6 .yes) = .clear := by decide
example : check_e19c0cc1029a_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_e19c0cc1029a_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文
第五条　景区管理机构依法履行下列职责：
（一）会同市有关部门制定蠡湖景区保护管理和开发利用实施计划与景区设计；
（二）保护管理蠡湖景区资源和公共基础设施；
（三）建立健全蠡湖景区管理制度，维护正常游览秩序；
（四）审核有关建设项目和举办活动的申请；
（五）完善蠡湖景区休闲、旅游配套设施和游览条件；
（六）受理投诉举报，依法实施行政处罚；
（七）市人民政府委托的其他事项。
分项义务 · 「景区管理机构依法履行下列职责：」
-/
def check_1c39d13e45bf_5 := review .obligation 7
theorem rule_1c39d13e45bf_5 (xs : List Item) :
    check_1c39d13e45bf_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1c39d13e45bf_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1c39d13e45bf_5 (List.replicate 7 .yes) = .clear := by decide
example : check_1c39d13e45bf_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c39d13e45bf_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文
第二十一条　蠡湖景区内禁止下列行为：
（一）乱扔废弃物或者向路面、绿地、水体倾倒污水；
（二）采摘花果、折损或者刻划树木、倚树搭棚、践踏花坛或者封闭的绿地；
（三）刻划或者涂污景物、标识标牌、公告栏、画廊，损坏喷水设施、栏杆；
（四）兜售物品、杂耍卖艺、携犬进入犬只禁入区域、从事迷信活动、擅自宿营；
（五）在外墙、屋顶、平台设置或者悬挂破坏景观、有碍观瞻的物品；
（六）燃放孔明灯、在指定区域外烧烤、在禁火区吸烟、擅自营火；
（七）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（八）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（九）法律、法规禁止的其他行为。
禁止违反风景名胜区规划，在景区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物；已经建设的，应当按照风景名胜区规划，逐步迁出。
分项禁止 · 「蠡湖景区内禁止下列行为：」
-/
def check_1c39d13e45bf_21 := review .prohibition 9
theorem rule_1c39d13e45bf_21 (xs : List Item) :
    check_1c39d13e45bf_21 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_1c39d13e45bf_21 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_1c39d13e45bf_21 (List.replicate 9 .no) = .clear := by decide
example : check_1c39d13e45bf_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_1c39d13e45bf_21 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文
第二条　本市行政区域内运用车联网支撑自动驾驶、智能交通、智慧城市等发展促进活动，适用本条例。
地域和事项 · 「本市行政区域内运用车联网支撑自动驾驶、智能交通、智慧城市等发展促进活动，适用本条例。」
-/
def domain_1449a441bb63_2 : Domain := ⟨"江苏省", "无锡市", "运用车联网支撑自动驾驶、智能交通、智慧城市等发展促进活动", false⟩
def check_1449a441bb63_2 := route domain_1449a441bb63_2
theorem rule_1449a441bb63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1449a441bb63_2 p c fact other = .included ↔ territory domain_1449a441bb63_2 p c ∧
    fact domain_1449a441bb63_2.subject = .yes ∧ (domain_1449a441bb63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1449a441bb63_2 p c fact other
example : check_1449a441bb63_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_1449a441bb63_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1449a441bb63_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文
第二条　本市行政区域内锡剧的保护、传承等相关工作，适用本条例。
地域和事项 · 「本市行政区域内锡剧的保护、传承等相关工作，适用本条例。」
-/
def domain_dfae19bd5462_2 : Domain := ⟨"江苏省", "无锡市", "锡剧的保护、传承等相关工作", false⟩
def check_dfae19bd5462_2 := route domain_dfae19bd5462_2
theorem rule_dfae19bd5462_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfae19bd5462_2 p c fact other = .included ↔ territory domain_dfae19bd5462_2 p c ∧
    fact domain_dfae19bd5462_2.subject = .yes ∧ (domain_dfae19bd5462_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfae19bd5462_2 p c fact other
example : check_dfae19bd5462_2 "江苏省" "无锡市" (fun _ => .yes) .no = .included := by decide
example : check_dfae19bd5462_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfae19bd5462_2 "江苏省" "无锡市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
