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

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文
第九条　自贸试验区片区管理机构负责片区改革试验的具体事务，履行下列职责：
（一）组织实施片区发展规划、产业布局和政策措施；
（二）统筹推进片区各项试验试点任务；
（三）制定完善深化改革创新的制度举措，并组织落实；
（四）协调有关部门在片区内的行政管理工作；
（五）统计发布片区公共数据信息；
（六）省和片区所在地设区的市人民政府赋予的片区改革试验的其他职责。
分项义务 · 「自贸试验区片区管理机构负责片区改革试验的具体事务，履行下列职责：」
-/
def check_4568229a5cfb_9 := review .obligation 6
theorem rule_4568229a5cfb_9 (xs : List Item) :
    check_4568229a5cfb_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4568229a5cfb_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4568229a5cfb_9 (List.replicate 6 .yes) = .clear := by decide
example : check_4568229a5cfb_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_4568229a5cfb_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第二条　本省行政区域内通过人力资源市场进行的求职招聘、人力资源服务以及对人力资源市场的促进保障和监督检查，适用本条例。
地域和事项 · 「本省行政区域内通过人力资源市场进行的求职招聘、人力资源服务以及对人力资源市场的促进保障和监督检查，适用本条例。」
-/
def domain_f5bceec54f28_2 : Domain := ⟨"山东省", "", "通过人力资源市场进行的求职招聘、人力资源服务以及对人力资源市场的促进保障和监督检查", false⟩
def check_f5bceec54f28_2 := route domain_f5bceec54f28_2
theorem rule_f5bceec54f28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5bceec54f28_2 p c fact other = .included ↔ territory domain_f5bceec54f28_2 p c ∧
    fact domain_f5bceec54f28_2.subject = .yes ∧ (domain_f5bceec54f28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5bceec54f28_2 p c fact other
example : check_f5bceec54f28_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f5bceec54f28_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5bceec54f28_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文
第二条　本省行政区域内的人才培养、开发、引进、流动、评价、激励、服务、保障等工作，适用本条例。
本条例所称人才，是指具有一定的专业知识或者专门技能，进行创造性劳动并对社会作出贡献的人，是人力资源中能力和素质较高的劳动者。
地域和事项 · 「本省行政区域内的人才培养、开发、引进、流动、评价、激励、服务、保障等工作，适用本条例。」
-/
def domain_1322f8e03c76_2 : Domain := ⟨"山东省", "", "的人才培养、开发、引进、流动、评价、激励、服务、保障等工作", false⟩
def check_1322f8e03c76_2 := route domain_1322f8e03c76_2
theorem rule_1322f8e03c76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1322f8e03c76_2 p c fact other = .included ↔ territory domain_1322f8e03c76_2 p c ∧
    fact domain_1322f8e03c76_2.subject = .yes ∧ (domain_1322f8e03c76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1322f8e03c76_2 p c fact other
example : check_1322f8e03c76_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_1322f8e03c76_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1322f8e03c76_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文
第二条　本省行政区域内企业技术改造的推进、实施及其相关管理与服务，适用本条例。
本条例所称企业技术改造，是指企业采用新技术、新工艺、新设备、新材料、新模式，对现有设施、技术工艺、管理服务等进行改造提升，淘汰落后产能，实现内涵式发展的活动。
地域和事项 · 「本省行政区域内企业技术改造的推进、实施及其相关管理与服务，适用本条例。」
-/
def domain_c5d6378a7c8d_2 : Domain := ⟨"山东省", "", "企业技术改造的推进、实施及其相关管理与服务", false⟩
def check_c5d6378a7c8d_2 := route domain_c5d6378a7c8d_2
theorem rule_c5d6378a7c8d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c5d6378a7c8d_2 p c fact other = .included ↔ territory domain_c5d6378a7c8d_2 p c ∧
    fact domain_c5d6378a7c8d_2.subject = .yes ∧ (domain_c5d6378a7c8d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c5d6378a7c8d_2 p c fact other
example : check_c5d6378a7c8d_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c5d6378a7c8d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c5d6378a7c8d_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文
第二条　本条例适用于本省行政区域内依法设立的各类企业的权益保护工作。
本条例所称的企业权益，包括企业的财产权、经营权、经营管理权、依法获得政府机关许可或者服务的权利、拒绝与抵制违法加重企业负担的权利以及法律、法规规定的其他权益。
地域和事项 · 「本条例适用于本省行政区域内依法设立的各类企业的权益保护工作。」
-/
def domain_369c706ad985_2 : Domain := ⟨"山东省", "", "依法设立的各类企业的权益保护工作", false⟩
def check_369c706ad985_2 := route domain_369c706ad985_2
theorem rule_369c706ad985_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_369c706ad985_2 p c fact other = .included ↔ territory domain_369c706ad985_2 p c ∧
    fact domain_369c706ad985_2.subject = .yes ∧ (domain_369c706ad985_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_369c706ad985_2 p c fact other
example : check_369c706ad985_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_369c706ad985_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_369c706ad985_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第二条　本条例适用于本省行政区域内的企业。
地域和事项 · 「本条例适用于本省行政区域内的企业。」
-/
def domain_fcd91a0acfee_2 : Domain := ⟨"山东省", "", "的企业", false⟩
def check_fcd91a0acfee_2 := route domain_fcd91a0acfee_2
theorem rule_fcd91a0acfee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fcd91a0acfee_2 p c fact other = .included ↔ territory domain_fcd91a0acfee_2 p c ∧
    fact domain_fcd91a0acfee_2.subject = .yes ∧ (domain_fcd91a0acfee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fcd91a0acfee_2 p c fact other
example : check_fcd91a0acfee_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_fcd91a0acfee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fcd91a0acfee_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第二十五条　企业工会组织作为职工代表大会的工作机构，履行下列职责：
（一）组织职工选举职工代表；
（二）提出职工代表大会议题的建议，主持职工代表大会的筹备工作和会议的组织工作；
（三）组织专门小组进行调查研究，向职工代表大会提出建议，检查督促职工代表大会决议的执行情况，发动职工落实职工代表大会决议；
（四）向职工进行民主管理的宣传教育，组织职工学习法律、法规、政策、业务和管理知识，做好职工思想政治工作，提高职工素质；
（五）受理职工的申诉，征集职工的建议，维护职工的合法权益；
（六）组织开展企业民主管理的其他工作。
分项义务 · 「企业工会组织作为职工代表大会的工作机构，履行下列职责：」
-/
def check_fcd91a0acfee_25 := review .obligation 6
theorem rule_fcd91a0acfee_25 (xs : List Item) :
    check_fcd91a0acfee_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fcd91a0acfee_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fcd91a0acfee_25 (List.replicate 6 .yes) = .clear := by decide
example : check_fcd91a0acfee_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_fcd91a0acfee_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文
第二条　本省行政区域内与优化营商环境相关的活动，适用本条例。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本省行政区域内与优化营商环境相关的活动，适用本条例。」
-/
def domain_6c39065599ce_2 : Domain := ⟨"山东省", "", "与优化营商环境相关的活动", false⟩
def check_6c39065599ce_2 := route domain_6c39065599ce_2
theorem rule_6c39065599ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c39065599ce_2 p c fact other = .included ↔ territory domain_6c39065599ce_2 p c ∧
    fact domain_6c39065599ce_2.subject = .yes ∧ (domain_6c39065599ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c39065599ce_2 p c fact other
example : check_6c39065599ce_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6c39065599ce_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c39065599ce_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第二条　在本省行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。
本条例所称供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为。
地域和事项 · 「在本省行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_a01acc47c94e_2 : Domain := ⟨"山东省", "", "从事供热规划、建设、经营、使用及相关管理活动", false⟩
def check_a01acc47c94e_2 := route domain_a01acc47c94e_2
theorem rule_a01acc47c94e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a01acc47c94e_2 p c fact other = .included ↔ territory domain_a01acc47c94e_2 p c ∧
    fact domain_a01acc47c94e_2.subject = .yes ∧ (domain_a01acc47c94e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a01acc47c94e_2 p c fact other
example : check_a01acc47c94e_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a01acc47c94e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a01acc47c94e_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第二条　本省行政区域内的科技成果转化活动，适用本条例。
本条例所称科技成果转化，是指为提高生产力水平对科技成果所进行的后续试验、开发、应用、推广直至形成新技术、新工艺、新材料、新产品，发展新产业等活动。
地域和事项 · 「本省行政区域内的科技成果转化活动，适用本条例。」
-/
def domain_e048484a5eee_2 : Domain := ⟨"山东省", "", "的科技成果转化活动", false⟩
def check_e048484a5eee_2 := route domain_e048484a5eee_2
theorem rule_e048484a5eee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e048484a5eee_2 p c fact other = .included ↔ territory domain_e048484a5eee_2 p c ∧
    fact domain_e048484a5eee_2.subject = .yes ∧ (domain_e048484a5eee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e048484a5eee_2 p c fact other
example : check_e048484a5eee_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e048484a5eee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e048484a5eee_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文
第二条　本省行政区域内全民健身活动的开展和服务，全民健身设施的建设、使用和管理，适用本条例。
本条例所称全民健身设施，包括公共体育设施和其他向公众开放用于开展全民健身活动的设施。
地域和事项 · 「本省行政区域内全民健身活动的开展和服务，全民健身设施的建设、使用和管理，适用本条例。」
-/
def domain_e295a5e49ce0_2 : Domain := ⟨"山东省", "", "全民健身活动的开展和服务，全民健身设施的建设、使用和管理", false⟩
def check_e295a5e49ce0_2 := route domain_e295a5e49ce0_2
theorem rule_e295a5e49ce0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e295a5e49ce0_2 p c fact other = .included ↔ territory domain_e295a5e49ce0_2 p c ∧
    fact domain_e295a5e49ce0_2.subject = .yes ∧ (domain_e295a5e49ce0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e295a5e49ce0_2 p c fact other
example : check_e295a5e49ce0_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e295a5e49ce0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e295a5e49ce0_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文
第六条　县级以上人民政府主管体育工作的部门（以下简称体育主管部门）负责本行政区域内的全民健身工作，履行下列职责：
（一）会同有关部门组织执行全民健身实施计划；
（二）指导、监督公共体育设施的建设、运营和管理；
（三）承办全民健身运动会，组织、指导群众体育赛事等活动；
（四）管理、培训社会体育指导员，组织开展全民健身志愿服务活动；
（五）引导、支持社会力量开展全民健身活动；
（六）法律、法规、规章规定的其他职责。
分项义务 · 「县级以上人民政府主管体育工作的部门（以下简称体育主管部门）负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_e295a5e49ce0_6 := review .obligation 6
theorem rule_e295a5e49ce0_6 (xs : List Item) :
    check_e295a5e49ce0_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e295a5e49ce0_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e295a5e49ce0_6 (List.replicate 6 .yes) = .clear := by decide
example : check_e295a5e49ce0_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_e295a5e49ce0_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文
第二条　本省行政区域内的公共法律服务活动，适用本条例。
本条例所称公共法律服务，是指由政府主导、社会参与的，为满足公民、法人和其他组织基本法律服务需求而提供的公共法律服务设施、服务产品、服务活动以及其他相关法律服务。
地域和事项 · 「本省行政区域内的公共法律服务活动，适用本条例。」
-/
def domain_ff516fa19743_2 : Domain := ⟨"山东省", "", "的公共法律服务活动", false⟩
def check_ff516fa19743_2 := route domain_ff516fa19743_2
theorem rule_ff516fa19743_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff516fa19743_2 p c fact other = .included ↔ territory domain_ff516fa19743_2 p c ∧
    fact domain_ff516fa19743_2.subject = .yes ∧ (domain_ff516fa19743_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff516fa19743_2 p c fact other
example : check_ff516fa19743_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff516fa19743_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff516fa19743_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文
第二条　本省行政区域内公安机关警务辅助人员的招录、使用、工作范围、工作保障和监督管理等，适用本条例。
本条例所称公安机关警务辅助人员（以下简称警务辅助人员），是指按照规定面向社会招录，纳入警务辅助人员用人额度，为公安机关警务活动提供辅助支持的非人民警察身份人员。
地域和事项 · 「本省行政区域内公安机关警务辅助人员的招录、使用、工作范围、工作保障和监督管理等，适用本条例。」
-/
def domain_0ee12b4ac75d_2 : Domain := ⟨"山东省", "", "公安机关警务辅助人员的招录、使用、工作范围、工作保障和监督管理等", false⟩
def check_0ee12b4ac75d_2 := route domain_0ee12b4ac75d_2
theorem rule_0ee12b4ac75d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ee12b4ac75d_2 p c fact other = .included ↔ territory domain_0ee12b4ac75d_2 p c ∧
    fact domain_0ee12b4ac75d_2.subject = .yes ∧ (domain_0ee12b4ac75d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ee12b4ac75d_2 p c fact other
example : check_0ee12b4ac75d_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_0ee12b4ac75d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ee12b4ac75d_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第二条　本省行政区域内国道、省道、县道、乡道的公路路政管理及其相关活动，适用本条例。
本条例所称公路路政管理，是指依法保护和管理公路、公路用地及公路附属设施，并对公路路域环境依法实施保护的行政管理活动。
地域和事项 · 「本省行政区域内国道、省道、县道、乡道的公路路政管理及其相关活动，适用本条例。」
-/
def domain_2dc39b38b2df_2 : Domain := ⟨"山东省", "", "国道、省道、县道、乡道的公路路政管理及其相关活动", false⟩
def check_2dc39b38b2df_2 := route domain_2dc39b38b2df_2
theorem rule_2dc39b38b2df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2dc39b38b2df_2 p c fact other = .included ↔ territory domain_2dc39b38b2df_2 p c ∧
    fact domain_2dc39b38b2df_2.subject = .yes ∧ (domain_2dc39b38b2df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2dc39b38b2df_2 p c fact other
example : check_2dc39b38b2df_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2dc39b38b2df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2dc39b38b2df_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第十条　建设单位申请进行涉路工程建设，应当提交下列材料：
（一）符合有关技术标准、规范要求的设计方案、施工图设计和施工方案；
（二）保障公路、公路附属设施质量和安全的技术评价报告；
（三）处置施工险情和意外事故的应急方案；
（四）法律、法规规定应当提交的其他材料。
分项义务 · 「建设单位申请进行涉路工程建设，应当提交下列材料：」
-/
def check_2dc39b38b2df_10 := review .obligation 4
theorem rule_2dc39b38b2df_10 (xs : List Item) :
    check_2dc39b38b2df_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2dc39b38b2df_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2dc39b38b2df_10 (List.replicate 4 .yes) = .clear := by decide
example : check_2dc39b38b2df_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_2dc39b38b2df_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第二条　本条例适用于本省行政区域内养老服务及其监督管理活动。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、临终关怀等服务。
地域和事项 · 「本条例适用于本省行政区域内养老服务及其监督管理活动。」
-/
def domain_04240c5e77a3_2 : Domain := ⟨"山东省", "", "养老服务及其监督管理活动", false⟩
def check_04240c5e77a3_2 := route domain_04240c5e77a3_2
theorem rule_04240c5e77a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04240c5e77a3_2 p c fact other = .included ↔ territory domain_04240c5e77a3_2 p c ∧
    fact domain_04240c5e77a3_2.subject = .yes ∧ (domain_04240c5e77a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04240c5e77a3_2 p c fact other
example : check_04240c5e77a3_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_04240c5e77a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04240c5e77a3_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文
第二条　本省行政区域内军事设施的保护以及其他相关活动，适用本条例。
地域和事项 · 「本省行政区域内军事设施的保护以及其他相关活动，适用本条例。」
-/
def domain_09fa367ed826_2 : Domain := ⟨"山东省", "", "军事设施的保护以及其他相关活动", false⟩
def check_09fa367ed826_2 := route domain_09fa367ed826_2
theorem rule_09fa367ed826_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09fa367ed826_2 p c fact other = .included ↔ territory domain_09fa367ed826_2 p c ∧
    fact domain_09fa367ed826_2.subject = .yes ∧ (domain_09fa367ed826_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09fa367ed826_2 p c fact other
example : check_09fa367ed826_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_09fa367ed826_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09fa367ed826_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文
第三十一条　在军用机场及其净空保护区域内，禁止从事下列行为：
（一）修建影响机场通信、导航的设施；
（二）修建超出机场净空保护标准的建筑物、构筑物或者其他设施；
（三）设置影响飞行安全和助航设施使用效能的灯光、标识或者物体；
（四）升放动力伞、滑翔伞、无人机、风筝、孔明灯、气球以及其他升空物体或者放飞影响飞行安全的鸟类；
（五）焚烧秸秆、垃圾，或者排放影响飞行安全和助航设施使用效能的烟雾、粉尘、火焰、废气；
（六）种植影响飞行安全和助航设施使用效能的植物；
（七）其他影响飞行安全和助航设施使用效能的行为。
在军用机场净空保护区域内建设高大建筑物、构筑物或者其他设施的，有关部门在项目核准或者办理规划许可前必须书面征求军用机场管理单位的军级以上主管军事机关的意见；建设项目设计高度超过军用机场净空保护标准的，不得办理建设许可手续。
分项禁止 · 「在军用机场及其净空保护区域内，禁止从事下列行为：」
-/
def check_09fa367ed826_31 := review .prohibition 7
theorem rule_09fa367ed826_31 (xs : List Item) :
    check_09fa367ed826_31 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_09fa367ed826_31 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_09fa367ed826_31 (List.replicate 7 .no) = .clear := by decide
example : check_09fa367ed826_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_09fa367ed826_31 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第四十七条　农产品批发市场开办者应当遵守下列规定：
（一）按照农产品类别实行分区销售，提供符合要求的环境、设施、设备等经营条件；
（二）建立入场销售者档案，并指导、督促农产品经营者建立进货查验记录；
（三）对进场销售的农产品质量安全状况进行抽查检测，记录并公布检测结果。
经检测发现不符合农产品质量安全标准的，应当要求经营者立即停止销售，并向所在地人民政府市场监督管理、农业农村等部门报告。
分项义务 · 「农产品批发市场开办者应当遵守下列规定：」
-/
def check_f1aa2e44d4e4_47 := review .obligation 3
theorem rule_f1aa2e44d4e4_47 (xs : List Item) :
    check_f1aa2e44d4e4_47 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f1aa2e44d4e4_47 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f1aa2e44d4e4_47 (List.replicate 3 .yes) = .clear := by decide
example : check_f1aa2e44d4e4_47 (List.replicate 3 .unknown) = .pending := by decide
example : check_f1aa2e44d4e4_47 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第二条　本省行政区域内农村公路的规划、建设、养护、管理等活动，适用本条例。
本条例所称农村公路，是指纳入农村公路规划并按照国家和省技术标准修建的县道、乡道、村道及其附属设施。
地域和事项 · 「本省行政区域内农村公路的规划、建设、养护、管理等活动，适用本条例。」
-/
def domain_c8ff79c0c7bf_2 : Domain := ⟨"山东省", "", "农村公路的规划、建设、养护、管理等活动", false⟩
def check_c8ff79c0c7bf_2 := route domain_c8ff79c0c7bf_2
theorem rule_c8ff79c0c7bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8ff79c0c7bf_2 p c fact other = .included ↔ territory domain_c8ff79c0c7bf_2 p c ∧
    fact domain_c8ff79c0c7bf_2.subject = .yes ∧ (domain_c8ff79c0c7bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8ff79c0c7bf_2 p c fact other
example : check_c8ff79c0c7bf_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c8ff79c0c7bf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8ff79c0c7bf_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文
第三条　在本省行政区域内开发利用农村可再生能源以及进行相关管理活动，适用本条例。
地域和事项 · 「在本省行政区域内开发利用农村可再生能源以及进行相关管理活动，适用本条例。」
-/
def domain_32692cda7987_3 : Domain := ⟨"山东省", "", "开发利用农村可再生能源以及进行相关管理活动", false⟩
def check_32692cda7987_3 := route domain_32692cda7987_3
theorem rule_32692cda7987_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32692cda7987_3 p c fact other = .included ↔ territory domain_32692cda7987_3 p c ∧
    fact domain_32692cda7987_3.subject = .yes ∧ (domain_32692cda7987_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_32692cda7987_3 p c fact other
example : check_32692cda7987_3 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_32692cda7987_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32692cda7987_3 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文
第二条　本条例适用于本省行政区域内乡（镇）、村农村集体资产的管理。
地域和事项 · 「本条例适用于本省行政区域内乡（镇）、村农村集体资产的管理。」
-/
def domain_d4b877a29718_2 : Domain := ⟨"山东省", "", "乡（镇）、村农村集体资产的管理", false⟩
def check_d4b877a29718_2 := route domain_d4b877a29718_2
theorem rule_d4b877a29718_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4b877a29718_2 p c fact other = .included ↔ territory domain_d4b877a29718_2 p c ∧
    fact domain_d4b877a29718_2.subject = .yes ∧ (domain_d4b877a29718_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4b877a29718_2 p c fact other
example : check_d4b877a29718_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_d4b877a29718_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4b877a29718_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文
第三条　本省行政区域内农民专业合作社的设立、登记、生产经营和对农民专业合作社的扶持、指导、服务等相关活动，适用本条例。
地域和事项 · 「本省行政区域内农民专业合作社的设立、登记、生产经营和对农民专业合作社的扶持、指导、服务等相关活动，适用本条例。」
-/
def domain_902dd3cdc014_3 : Domain := ⟨"山东省", "", "农民专业合作社的设立、登记、生产经营和对农民专业合作社的扶持、指导、服务等相关活动", false⟩
def check_902dd3cdc014_3 := route domain_902dd3cdc014_3
theorem rule_902dd3cdc014_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_902dd3cdc014_3 p c fact other = .included ↔ territory domain_902dd3cdc014_3 p c ∧
    fact domain_902dd3cdc014_3.subject = .yes ∧ (domain_902dd3cdc014_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_902dd3cdc014_3 p c fact other
example : check_902dd3cdc014_3 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_902dd3cdc014_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_902dd3cdc014_3 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第十条　劳动人事争议调解组织在调解劳动人事争议中履行下列职责：
（一）调解劳动人事争议；
（二）引导当事人履行和解协议、调解协议；
（三）宣传劳动人事法律、法规、规章和政策；
（四）协助用人单位建立劳动人事争议预防预警机制；
（五）法律、法规、规章规定的其他职责。
劳动人事争议调解组织应当接受劳动人事争议仲裁委员会的业务指导。
分项义务 · 「劳动人事争议调解组织在调解劳动人事争议中履行下列职责：」
-/
def check_ad20becafe1b_10 := review .obligation 5
theorem rule_ad20becafe1b_10 (xs : List Item) :
    check_ad20becafe1b_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ad20becafe1b_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ad20becafe1b_10 (List.replicate 5 .yes) = .clear := by decide
example : check_ad20becafe1b_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_ad20becafe1b_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第十六条　劳动人事争议仲裁委员会履行下列职责：
（一）聘任、解聘仲裁员；
（二）受理劳动人事争议案件；
（三）讨论重大或者疑难的劳动人事争议案件；
（四）制定本仲裁委员会的工作规则；
（五）监督本仲裁委员会的仲裁活动；
（六）法律、法规、规章规定的其他职责。
分项义务 · 「劳动人事争议仲裁委员会履行下列职责：」
-/
def check_ad20becafe1b_16 := review .obligation 6
theorem rule_ad20becafe1b_16 (xs : List Item) :
    check_ad20becafe1b_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ad20becafe1b_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ad20becafe1b_16 (List.replicate 6 .yes) = .clear := by decide
example : check_ad20becafe1b_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_ad20becafe1b_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第三十五条　仲裁庭对追索劳动报酬、工伤医疗费、经济补偿或者赔偿金的案件，根据当事人的申请，依法裁决先予执行的，在移送人民法院执行时，应当提交下列材料：
（一）移送执行函；
（二）先予执行裁决书；
（三）先予执行裁决书的送达回证；
（四）人民法院认为应当提供的其他材料。
分项义务 · 「仲裁庭对追索劳动报酬、工伤医疗费、经济补偿或者赔偿金的案件，根据当事人的申请，依法裁决先予执行的，在移送人民法院执行时，应当提交下列材料：」
-/
def check_ad20becafe1b_35 := review .obligation 4
theorem rule_ad20becafe1b_35 (xs : List Item) :
    check_ad20becafe1b_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ad20becafe1b_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ad20becafe1b_35 (List.replicate 4 .yes) = .clear := by decide
example : check_ad20becafe1b_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_ad20becafe1b_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第四十条　劳动人事争议案件有下列情形之一的，不得适用简易程序：
（一）被申请人下落不明；
（二）集体争议；
（三）集体合同履行争议；
（四）劳动人事争议仲裁委员会认为不宜适用简易程序的案件；
（五）法律、法规、规章规定的其他情形。
仲裁庭适用简易程序仲裁案件过程中发现有前款规定情形的，应当将案件转为普通程序，裁决期限自受理申请之日起计算。
列举情形之一 · 「劳动人事争议案件有下列情形之一的，不得适用简易程序：」
-/
def check_ad20becafe1b_40 := review .alternative 5
theorem rule_ad20becafe1b_40 (xs : List Item) :
    check_ad20becafe1b_40 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_ad20becafe1b_40 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_ad20becafe1b_40 (List.replicate 5 .no) = .clear := by decide
example : check_ad20becafe1b_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_ad20becafe1b_40 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第二十六条　有下列情形之一的，劳动合同可以中止：
（一）用人单位与劳动者以书面形式协商一致的；
（二）劳动者因涉嫌违法犯罪被限制人身自由的；
（三）因不可抗力致使劳动合同暂时不能履行的；
（四）法律、法规规定的其他情形。
劳动合同中止期间，劳动关系保留，劳动合同暂停履行，用人单位可以不支付劳动报酬并停止缴纳社会保险费。劳动合同中止期间不计算为劳动者在用人单位的工作年限。
劳动合同中止履行的情形消失，除已经无法履行的外，应当恢复履行。
列举情形之一 · 「有下列情形之一的，劳动合同可以中止：」
-/
def check_7912c8cb29ce_26 := review .alternative 4
theorem rule_7912c8cb29ce_26 (xs : List Item) :
    check_7912c8cb29ce_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7912c8cb29ce_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7912c8cb29ce_26 (List.replicate 4 .no) = .clear := by decide
example : check_7912c8cb29ce_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_7912c8cb29ce_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文
第十六条　人力资源社会保障行政部门作出行政处理决定，应当遵守下列程序：
（一）立案；
（二）调查；
（三）决定；
（四）制作行政处理决定书；
（五）送达。
分项义务 · 「人力资源社会保障行政部门作出行政处理决定，应当遵守下列程序：」
-/
def check_87fc29f19990_16 := review .obligation 5
theorem rule_87fc29f19990_16 (xs : List Item) :
    check_87fc29f19990_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87fc29f19990_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87fc29f19990_16 (List.replicate 5 .yes) = .clear := by decide
example : check_87fc29f19990_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_87fc29f19990_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第三条　在本省行政区域内从事南水北调工程管理、水量调度、用水管理、水质保护、监督保障等活动，适用本条例。
法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「在本省行政区域内从事南水北调工程管理、水量调度、用水管理、水质保护、监督保障等活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_fc34e37477a7_3 : Domain := ⟨"山东省", "", "从事南水北调工程管理、水量调度、用水管理、水质保护、监督保障等活动", true⟩
def check_fc34e37477a7_3 := route domain_fc34e37477a7_3
theorem rule_fc34e37477a7_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc34e37477a7_3 p c fact other = .included ↔ territory domain_fc34e37477a7_3 p c ∧
    fact domain_fc34e37477a7_3.subject = .yes ∧ (domain_fc34e37477a7_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc34e37477a7_3 p c fact other
example : check_fc34e37477a7_3 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_fc34e37477a7_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc34e37477a7_3 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_fc34e37477a7_3 "山东省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_fc34e37477a7_3 "山东省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文
第二条　本条例适用于本省行政区域内的企业和民办非企业单位的厂务公开活动。
地域和事项 · 「本条例适用于本省行政区域内的企业和民办非企业单位的厂务公开活动。」
-/
def domain_fedf9fe73e64_2 : Domain := ⟨"山东省", "", "的企业和民办非企业单位的厂务公开活动", false⟩
def check_fedf9fe73e64_2 := route domain_fedf9fe73e64_2
theorem rule_fedf9fe73e64_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fedf9fe73e64_2 p c fact other = .included ↔ territory domain_fedf9fe73e64_2 p c ∧
    fact domain_fedf9fe73e64_2.subject = .yes ∧ (domain_fedf9fe73e64_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fedf9fe73e64_2 p c fact other
example : check_fedf9fe73e64_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_fedf9fe73e64_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fedf9fe73e64_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第二条　本省行政区域内历史文化名城、名镇、名村的保护与监督管理，适用本条例。
地域和事项 · 「本省行政区域内历史文化名城、名镇、名村的保护与监督管理，适用本条例。」
-/
def domain_0e7762a63ea7_2 : Domain := ⟨"山东省", "", "历史文化名城、名镇、名村的保护与监督管理", false⟩
def check_0e7762a63ea7_2 := route domain_0e7762a63ea7_2
theorem rule_0e7762a63ea7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e7762a63ea7_2 p c fact other = .included ↔ territory domain_0e7762a63ea7_2 p c ∧
    fact domain_0e7762a63ea7_2.subject = .yes ∧ (domain_0e7762a63ea7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e7762a63ea7_2 p c fact other
example : check_0e7762a63ea7_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_0e7762a63ea7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e7762a63ea7_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第十三条　申报省历史文化名城、名镇，应当具备下列条件：
（一）保存文物较为丰富；
（二）传统风貌建筑或者革命纪念建筑集中成片；
（三）保留着传统格局和历史风貌；
（四）历史上曾经作为区域性政治、经济、文化、交通中心，或者作为军事要地，或者与重要历史事件和历史名人密切相关；
（五）其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响，或者能够集中反映本地区建筑的文化特色、民族特色。
申报省历史文化名城的，在所申报的历史文化名城保护范围内应当有一处以上的历史文化街区。
分项义务 · 「申报省历史文化名城、名镇，应当具备下列条件：」
-/
def check_0e7762a63ea7_13 := review .obligation 5
theorem rule_0e7762a63ea7_13 (xs : List Item) :
    check_0e7762a63ea7_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0e7762a63ea7_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0e7762a63ea7_13 (List.replicate 5 .yes) = .clear := by decide
example : check_0e7762a63ea7_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_0e7762a63ea7_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第十六条　申报省历史文化名城、名镇、名村和历史文化街区，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状；
（三）不可移动文物、历史建筑、历史文化街区和非物质文化遗产清单；
（四）保护范围、目标、要求以及采取的保护措施。
分项义务 · 「申报省历史文化名城、名镇、名村和历史文化街区，应当提交下列材料：」
-/
def check_0e7762a63ea7_16 := review .obligation 4
theorem rule_0e7762a63ea7_16 (xs : List Item) :
    check_0e7762a63ea7_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0e7762a63ea7_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0e7762a63ea7_16 (List.replicate 4 .yes) = .clear := by decide
example : check_0e7762a63ea7_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_0e7762a63ea7_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第二十三条　保护规划应当包括下列内容：
（一）历史文化价值和现状评估；
（二）保护原则、保护内容和保护范围；
（三）保护措施、开发强度和建设控制要求；
（四）传统格局、历史风貌和古树名木保护要求；
（五）历史文化街区、名镇、名村的核心保护范围和建设控制地带；
（六）保护规划分期实施方案；
（七）保护规划实施保障措施。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_0e7762a63ea7_23 := review .obligation 7
theorem rule_0e7762a63ea7_23 (xs : List Item) :
    check_0e7762a63ea7_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0e7762a63ea7_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0e7762a63ea7_23 (List.replicate 7 .yes) = .clear := by decide
example : check_0e7762a63ea7_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_0e7762a63ea7_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第三十七条　城市、县人民政府应当对公布的历史建筑设置保护标志物，建立历史建筑档案。历史建筑档案应当包括下列内容：
（一）建筑艺术特征、历史特征、建设年代及稀有程度；
（二）建筑的有关技术资料；
（三）建筑的使用现状和权属变化情况；
（四）建筑的修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料；
（五）建筑的测绘信息记录和相关资料。
历史建筑所有权人和使用人应当配合历史建筑的建档调查、测绘工作。
分项义务 · 「历史建筑档案应当包括下列内容：」
-/
def check_0e7762a63ea7_37 := review .obligation 5
theorem rule_0e7762a63ea7_37 (xs : List Item) :
    check_0e7762a63ea7_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0e7762a63ea7_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0e7762a63ea7_37 (List.replicate 5 .yes) = .clear := by decide
example : check_0e7762a63ea7_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_0e7762a63ea7_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第二条　本省行政区域内对家庭暴力的预防、制止、处置、制裁等有关活动，适用本条例。
地域和事项 · 「本省行政区域内对家庭暴力的预防、制止、处置、制裁等有关活动，适用本条例。」
-/
def domain_056e36bc6b07_2 : Domain := ⟨"山东省", "", "对家庭暴力的预防、制止、处置、制裁等有关活动", false⟩
def check_056e36bc6b07_2 := route domain_056e36bc6b07_2
theorem rule_056e36bc6b07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_056e36bc6b07_2 p c fact other = .included ↔ territory domain_056e36bc6b07_2 p c ∧
    fact domain_056e36bc6b07_2.subject = .yes ∧ (domain_056e36bc6b07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_056e36bc6b07_2 p c fact other
example : check_056e36bc6b07_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_056e36bc6b07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_056e36bc6b07_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第七条　县级以上人民政府承担妇女儿童工作的机构，负责组织、协调、指导、督促本行政区域反家庭暴力工作，具体履行下列职责：
（一）组织宣传反家庭暴力有关法律、法规、规章，检查、督促其贯彻实施；
（二）组织研究反家庭暴力工作重大问题，提出解决方案和制定政策措施的建议；
（三）协调、指导、督促有关部门做好反家庭暴力工作，推动反家庭暴力多部门合作；
（四）组织开展与反家庭暴力有关的其他工作。
分项义务 · 「县级以上人民政府承担妇女儿童工作的机构，负责组织、协调、指导、督促本行政区域反家庭暴力工作，具体履行下列职责：」
-/
def check_056e36bc6b07_7 := review .obligation 4
theorem rule_056e36bc6b07_7 (xs : List Item) :
    check_056e36bc6b07_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_056e36bc6b07_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_056e36bc6b07_7 (List.replicate 4 .yes) = .clear := by decide
example : check_056e36bc6b07_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_056e36bc6b07_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第三十八条　申请人身安全保护令，应当具备下列条件：
（一）申请人是受害人；
（二）有明确的被申请人；
（三）有具体的请求、事实和理由；
（四）有一定证据表明遭受家庭暴力或者面临家庭暴力现实危险的情形。
申请人身安全保护令应当以书面方式提出；书面申请确有困难的，可以口头申请，由人民法院记入笔录。
分项义务 · 「申请人身安全保护令，应当具备下列条件：」
-/
def check_056e36bc6b07_38 := review .obligation 4
theorem rule_056e36bc6b07_38 (xs : List Item) :
    check_056e36bc6b07_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_056e36bc6b07_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_056e36bc6b07_38 (List.replicate 4 .yes) = .clear := by decide
example : check_056e36bc6b07_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_056e36bc6b07_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文
第二条　本规定适用于本省行政区域内反食品浪费以及相关的监督管理等活动。
本规定所称食品，是指《中华人民共和国食品安全法》规定的食品，包括各种供人食用或者饮用的食物。
本规定所称食品浪费，是指对可安全食用或者饮用的食品未能按照其功能目的合理利用，包括废弃、因不合理利用导致食品数量减少或者质量下降等。
地域和事项 · 「本规定适用于本省行政区域内反食品浪费以及相关的监督管理等活动。」
-/
def domain_8eb69f845e54_2 : Domain := ⟨"山东省", "", "反食品浪费以及相关的监督管理等活动", false⟩
def check_8eb69f845e54_2 := route domain_8eb69f845e54_2
theorem rule_8eb69f845e54_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8eb69f845e54_2 p c fact other = .included ↔ territory domain_8eb69f845e54_2 p c ∧
    fact domain_8eb69f845e54_2.subject = .yes ∧ (domain_8eb69f845e54_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8eb69f845e54_2 p c fact other
example : check_8eb69f845e54_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_8eb69f845e54_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8eb69f845e54_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第二条　本条例适用于本省行政区域内的司法鉴定及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的司法鉴定及其监督管理活动。」
-/
def domain_980f8451f170_2 : Domain := ⟨"山东省", "", "的司法鉴定及其监督管理活动", false⟩
def check_980f8451f170_2 := route domain_980f8451f170_2
theorem rule_980f8451f170_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_980f8451f170_2 p c fact other = .included ↔ territory domain_980f8451f170_2 p c ∧
    fact domain_980f8451f170_2.subject = .yes ∧ (domain_980f8451f170_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_980f8451f170_2 p c fact other
example : check_980f8451f170_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_980f8451f170_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_980f8451f170_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第十七条　司法鉴定机构有下列情形之一的，必须停止从事司法鉴定业务：
（一）停业整改期间的；
（二）受到停止执业处罚期限未满的；
（三）发生本条例第十六条规定情形的。
不能保持某项司法鉴定业务执业条件的，必须停止从事该项业务。
前两款规定情形发生前已经受理尚未办结的业务，应当与委托人协商处理。
列举情形之一 · 「司法鉴定机构有下列情形之一的，必须停止从事司法鉴定业务：」
-/
def check_980f8451f170_17 := review .alternative 3
theorem rule_980f8451f170_17 (xs : List Item) :
    check_980f8451f170_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_980f8451f170_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_980f8451f170_17 (List.replicate 3 .no) = .clear := by decide
example : check_980f8451f170_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_980f8451f170_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第三十一条　司法鉴定机构决定受理鉴定委托，应当与委托人签订司法鉴定协议书。司法鉴定协议书应当载明下列事项：
（一）委托人和司法鉴定机构基本情况；
（二）委托鉴定的事项、用途和要求；
（三）鉴定事项所涉及案件的情况；
（四）委托人提供的鉴定材料目录和数量以及检材损耗的处理；
（五）鉴定的时限、费用及其结算方式；
（六）双方的权利和义务；
（七）司法鉴定风险提示；
（八）争议处理；
（九）需要载明的其他事项。
分项义务 · 「司法鉴定协议书应当载明下列事项：」
-/
def check_980f8451f170_31 := review .obligation 9
theorem rule_980f8451f170_31 (xs : List Item) :
    check_980f8451f170_31 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_980f8451f170_31 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_980f8451f170_31 (List.replicate 9 .yes) = .clear := by decide
example : check_980f8451f170_31 (List.replicate 9 .unknown) = .pending := by decide
example : check_980f8451f170_31 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第四十条　有下列情形之一的，可以委托司法鉴定机构进行重新鉴定：
（一）原司法鉴定机构、司法鉴定人超出登记的业务范围进行鉴定的；
（二）原司法鉴定机构负责人、司法鉴定人应当回避而未回避的；
（三）原司法鉴定严重违反规定程序、技术操作规范或者适用技术标准明显不当的；
（四）当事人对原鉴定意见有异议，并能提出合法依据和合理理由的，但是，鉴定意见有缺陷可以通过补充鉴定、重新质证或者补充质证等方式解决的除外；
（五）法律、法规、规章规定可以委托重新鉴定的其他情形。
重新鉴定应当委托其他司法鉴定机构进行，受托的司法鉴定机构的资质条件，应当不低于原司法鉴定机构的资质条件；当事人协商一致的，也可以委托原司法鉴定机构鉴定，由其他司法鉴定人实施。
委托司法鉴定机构重新鉴定，应当在司法鉴定委托书中注明。
列举情形之一 · 「有下列情形之一的，可以委托司法鉴定机构进行重新鉴定：」
-/
def check_980f8451f170_40 := review .alternative 5
theorem rule_980f8451f170_40 (xs : List Item) :
    check_980f8451f170_40 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_980f8451f170_40 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_980f8451f170_40 (List.replicate 5 .no) = .clear := by decide
example : check_980f8451f170_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_980f8451f170_40 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第二条　本省行政区域内的国家安全技术保卫以及与其相关的活动，适用本条例。
地域和事项 · 「本省行政区域内的国家安全技术保卫以及与其相关的活动，适用本条例。」
-/
def domain_68e7e3060abe_2 : Domain := ⟨"山东省", "", "的国家安全技术保卫以及与其相关的活动", false⟩
def check_68e7e3060abe_2 := route domain_68e7e3060abe_2
theorem rule_68e7e3060abe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68e7e3060abe_2 p c fact other = .included ↔ territory domain_68e7e3060abe_2 p c ∧
    fact domain_68e7e3060abe_2.subject = .yes ∧ (domain_68e7e3060abe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68e7e3060abe_2 p c fact other
example : check_68e7e3060abe_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_68e7e3060abe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68e7e3060abe_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第四条　省、设区的市国家安全机关负责本行政区域内的国家安全技术保卫工作，履行下列职责：
（一）对涉及国家安全事项的建设项目进行审批和管理；
（二）对互联网中涉及国家安全的事项进行审核和管理；
（三）对电子通信工具、器材等设备、设施进行国家安全技术查验；
（四）对卫星电视广播地面接收设施进行国家安全技术检查和性能审核；
（五）对国家安全技术检查中发现的泄密漏洞和窃密装置依法进行处置；
（六）组织实施国家安全法律、法规宣传教育和培训，向有关单位提供技术保卫指导；
（七）法律、法规、规章规定的其他职责。
发展和改革、经济和信息化、公安、保密、国土资源、住房和城乡建设、商务、环境保护、外事、广播电影电视、工商行政管理、旅游、通信管理等部门，应当在各自职责范围内，协助做好国家安全技术保卫工作。
分项义务 · 「省、设区的市国家安全机关负责本行政区域内的国家安全技术保卫工作，履行下列职责：」
-/
def check_68e7e3060abe_4 := review .obligation 7
theorem rule_68e7e3060abe_4 (xs : List Item) :
    check_68e7e3060abe_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_68e7e3060abe_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_68e7e3060abe_4 (List.replicate 7 .yes) = .clear := by decide
example : check_68e7e3060abe_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_68e7e3060abe_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第二条　在本省行政区域内，为了公共利益的需要，征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）进行补偿，适用本条例。
地域和事项 · 「在本省行政区域内，为了公共利益的需要，征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）进行补偿，适用本条例。」
-/
def domain_344b89e5164a_2 : Domain := ⟨"山东省", "", "，为了公共利益的需要，征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）进行补偿", false⟩
def check_344b89e5164a_2 := route domain_344b89e5164a_2
theorem rule_344b89e5164a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_344b89e5164a_2 p c fact other = .included ↔ territory domain_344b89e5164a_2 p c ∧
    fact domain_344b89e5164a_2.subject = .yes ∧ (domain_344b89e5164a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_344b89e5164a_2 p c fact other
example : check_344b89e5164a_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_344b89e5164a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_344b89e5164a_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第二十二条　用于产权调换的房屋，应当符合下列规定：
（一）符合国家和省规定的房屋建筑设计技术规范和标准；
（二）符合国家和省规定的房屋质量安全标准；
（三）产权清晰。
分项义务 · 「用于产权调换的房屋，应当符合下列规定：」
-/
def check_344b89e5164a_22 := review .obligation 3
theorem rule_344b89e5164a_22 (xs : List Item) :
    check_344b89e5164a_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_344b89e5164a_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_344b89e5164a_22 (List.replicate 3 .yes) = .clear := by decide
example : check_344b89e5164a_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_344b89e5164a_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文
第二十一条　本条例适用于本省行政区域内的国家机关、人民武装部门、社会团体、企业事业单位、居(村)民委员会和公民。
地域和事项 · 「本条例适用于本省行政区域内的国家机关、人民武装部门、社会团体、企业事业单位、居(村)民委员会和公民。」
-/
def domain_259f87002f4f_21 : Domain := ⟨"山东省", "", "的国家机关、人民武装部门、社会团体、企业事业单位、居(村)民委员会和公民", false⟩
def check_259f87002f4f_21 := route domain_259f87002f4f_21
theorem rule_259f87002f4f_21 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_259f87002f4f_21 p c fact other = .included ↔ territory domain_259f87002f4f_21 p c ∧
    fact domain_259f87002f4f_21.subject = .yes ∧ (domain_259f87002f4f_21.hasReferral = false ∨ other = .no) :=
  included_iff domain_259f87002f4f_21 p c fact other
example : check_259f87002f4f_21 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_259f87002f4f_21 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_259f87002f4f_21 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文
第二条　在本省行政区域内从事土地整治及其相关活动，适用本条例。
本条例所称土地整治，是指为增加有效耕地面积，提升耕地质量，改善农村生产生活条件和生态环境，对田、水、路、林、村进行综合整理，对生产建设活动和自然灾害损毁的土地进行复垦，对未利用的宜农土地和低效利用土地进行开发的活动。
地域和事项 · 「在本省行政区域内从事土地整治及其相关活动，适用本条例。」
-/
def domain_e93f5c3223c4_2 : Domain := ⟨"山东省", "", "从事土地整治及其相关活动", false⟩
def check_e93f5c3223c4_2 := route domain_e93f5c3223c4_2
theorem rule_e93f5c3223c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e93f5c3223c4_2 p c fact other = .included ↔ territory domain_e93f5c3223c4_2 p c ∧
    fact domain_e93f5c3223c4_2.subject = .yes ∧ (domain_e93f5c3223c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e93f5c3223c4_2 p c fact other
example : check_e93f5c3223c4_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e93f5c3223c4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e93f5c3223c4_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文
第二十条　土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，并将监测数据报送生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送生态环境主管部门。
前款规定的义务应当在排污许可证中记载。
生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时进行调查。设区的市级以上人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边土壤、地下水进行监测。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_3bab600ae07f_20 := review .obligation 4
theorem rule_3bab600ae07f_20 (xs : List Item) :
    check_3bab600ae07f_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3bab600ae07f_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3bab600ae07f_20 (List.replicate 4 .yes) = .clear := by decide
example : check_3bab600ae07f_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_3bab600ae07f_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文
第五十条　建设用地有下列情形之一的，土地使用权人应当按照规定组织土壤污染状况调查并形成调查报告：
（一）用途拟变更为居住、公共管理与公共服务用地的；
（二）土壤污染状况普查、详查、监测和现场检查中表明有土壤污染风险的。
前款规定的土壤污染状况调查报告应当报设区的市人民政府生态环境主管部门，由设区的市人民政府生态环境主管部门会同自然资源部门组织评审。
列举情形之一 · 「建设用地有下列情形之一的，土地使用权人应当按照规定组织土壤污染状况调查并形成调查报告：」
-/
def check_3bab600ae07f_50 := review .alternative 2
theorem rule_3bab600ae07f_50 (xs : List Item) :
    check_3bab600ae07f_50 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_3bab600ae07f_50 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_3bab600ae07f_50 (List.replicate 2 .no) = .clear := by decide
example : check_3bab600ae07f_50 (List.replicate 2 .unknown) = .pending := by decide
example : check_3bab600ae07f_50 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文
第二条　本省行政区域内地方史志的组织编纂、管理和服务工作，适用本条例。
本条例所称地方史志是指各级各类志书、年鉴及相关地情文献。
地域和事项 · 「本省行政区域内地方史志的组织编纂、管理和服务工作，适用本条例。」
-/
def domain_c0ce3d3cc229_2 : Domain := ⟨"山东省", "", "地方史志的组织编纂、管理和服务工作", false⟩
def check_c0ce3d3cc229_2 := route domain_c0ce3d3cc229_2
theorem rule_c0ce3d3cc229_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0ce3d3cc229_2 p c fact other = .included ↔ territory domain_c0ce3d3cc229_2 p c ∧
    fact domain_c0ce3d3cc229_2.subject = .yes ∧ (domain_c0ce3d3cc229_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0ce3d3cc229_2 p c fact other
example : check_c0ce3d3cc229_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c0ce3d3cc229_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0ce3d3cc229_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文
第二条　本省行政区域内促进大数据发展的相关活动，适用本条例。
本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对数据进行收集、存储和关联分析，发现新知识、创造新价值、提升新能力的新一代信息技术和服务业态。
地域和事项 · 「本省行政区域内促进大数据发展的相关活动，适用本条例。」
-/
def domain_039a7bf182e0_2 : Domain := ⟨"山东省", "", "促进大数据发展的相关活动", false⟩
def check_039a7bf182e0_2 := route domain_039a7bf182e0_2
theorem rule_039a7bf182e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_039a7bf182e0_2 p c fact other = .included ↔ territory domain_039a7bf182e0_2 p c ∧
    fact domain_039a7bf182e0_2.subject = .yes ∧ (domain_039a7bf182e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_039a7bf182e0_2 p c fact other
example : check_039a7bf182e0_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_039a7bf182e0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_039a7bf182e0_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理活动。」
-/
def domain_3a96df763123_2 : Domain := ⟨"山东省", "", "大气污染防治及其监督管理活动", false⟩
def check_3a96df763123_2 := route domain_3a96df763123_2
theorem rule_3a96df763123_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a96df763123_2 p c fact other = .included ↔ territory domain_3a96df763123_2 p c ∧
    fact domain_3a96df763123_2.subject = .yes ∧ (domain_3a96df763123_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a96df763123_2 p c fact other
example : check_3a96df763123_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_3a96df763123_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a96df763123_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文
第二条　本省行政区域内妇女权益保障及其相关工作，适用本条例。
地域和事项 · 「本省行政区域内妇女权益保障及其相关工作，适用本条例。」
-/
def domain_4a21d4f72ac0_2 : Domain := ⟨"山东省", "", "妇女权益保障及其相关工作", false⟩
def check_4a21d4f72ac0_2 := route domain_4a21d4f72ac0_2
theorem rule_4a21d4f72ac0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a21d4f72ac0_2 p c fact other = .included ↔ territory domain_4a21d4f72ac0_2 p c ∧
    fact domain_4a21d4f72ac0_2.subject = .yes ∧ (domain_4a21d4f72ac0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a21d4f72ac0_2 p c fact other
example : check_4a21d4f72ac0_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4a21d4f72ac0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a21d4f72ac0_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第二条　在本省行政区域内实施学前教育以及相关监督管理等活动，适用本条例。
本条例所称学前教育，是指幼儿园等学前教育机构对三周岁以上学龄前儿童实施的保育与教育。
地域和事项 · 「在本省行政区域内实施学前教育以及相关监督管理等活动，适用本条例。」
-/
def domain_1aa457435d95_2 : Domain := ⟨"山东省", "", "实施学前教育以及相关监督管理等活动", false⟩
def check_1aa457435d95_2 := route domain_1aa457435d95_2
theorem rule_1aa457435d95_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1aa457435d95_2 p c fact other = .included ↔ territory domain_1aa457435d95_2 p c ∧
    fact domain_1aa457435d95_2.subject = .yes ∧ (domain_1aa457435d95_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1aa457435d95_2 p c fact other
example : check_1aa457435d95_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_1aa457435d95_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1aa457435d95_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第六十六条　发生儿童安全等事故，儿童父母或者其他监护人以及其他有关人员应当配合事故处置和调查处理，并不得有下列行为：
（一）侮辱、威胁、恐吓、故意伤害儿童、教师与其他工作人员、事故调查处理人员，或者限制其人身自由；
（二）围堵幼儿园，扰乱正常保育教育秩序；
（三）侵占、损毁幼儿园设施、设备；
（四）携带危险物品和管制刀具、器械进入幼儿园；
（五）制造、散布谣言；
（六）其他违法行为。
发生前款行为，幼儿园应当立即向所在地公安机关报案；涉嫌违法犯罪的，公安机关应当依法及时采取措施予以处置，维护幼儿园秩序。
分项禁止 · 「发生儿童安全等事故，儿童父母或者其他监护人以及其他有关人员应当配合事故处置和调查处理，并不得有下列行为：」
-/
def check_1aa457435d95_66 := review .prohibition 6
theorem rule_1aa457435d95_66 (xs : List Item) :
    check_1aa457435d95_66 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_1aa457435d95_66 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_1aa457435d95_66 (List.replicate 6 .no) = .clear := by decide
example : check_1aa457435d95_66 (List.replicate 6 .unknown) = .pending := by decide
example : check_1aa457435d95_66 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文
第二条　本省行政区域内学校的安全保障与风险防控、安全教育与管理、应急处置与事故处理等，适用本条例。
本条例所称学校，包括幼儿园、普通中小学校、中等职业学校、技工学校、高等学校和特殊教育学校。
地域和事项 · 「本省行政区域内学校的安全保障与风险防控、安全教育与管理、应急处置与事故处理等，适用本条例。」
-/
def domain_a9a199b748f7_2 : Domain := ⟨"山东省", "", "学校的安全保障与风险防控、安全教育与管理、应急处置与事故处理等", false⟩
def check_a9a199b748f7_2 := route domain_a9a199b748f7_2
theorem rule_a9a199b748f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9a199b748f7_2 p c fact other = .included ↔ territory domain_a9a199b748f7_2 p c ∧
    fact domain_a9a199b748f7_2.subject = .yes ∧ (domain_a9a199b748f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9a199b748f7_2 p c fact other
example : check_a9a199b748f7_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a9a199b748f7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9a199b748f7_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文
第二条　本省行政区域内学生的体育活动、卫生与营养及其保障，适用本条例。
本条例所称学生，是指在依法举办的普通中小学校、中等职业学校、技工学校和高等学校全日制就读的受教育者。
地域和事项 · 「本省行政区域内学生的体育活动、卫生与营养及其保障，适用本条例。」
-/
def domain_a63d5fe1ef8c_2 : Domain := ⟨"山东省", "", "学生的体育活动、卫生与营养及其保障", false⟩
def check_a63d5fe1ef8c_2 := route domain_a63d5fe1ef8c_2
theorem rule_a63d5fe1ef8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a63d5fe1ef8c_2 p c fact other = .included ↔ territory domain_a63d5fe1ef8c_2 p c ∧
    fact domain_a63d5fe1ef8c_2.subject = .yes ∧ (domain_a63d5fe1ef8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a63d5fe1ef8c_2 p c fact other
example : check_a63d5fe1ef8c_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a63d5fe1ef8c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a63d5fe1ef8c_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第十七条　生产经营单位的主要负责人是本单位安全生产第一责任人，对安全生产工作全面负责，具体履行下列职责：
（一）建立健全本单位全员安全生产责任制，并组织落实和考核奖惩；
（二）组织制定并实施本单位安全生产规章制度和操作规程；
（三）确定分管安全生产的负责人或者安全总监、主要技术负责人、其他相关负责人的安全管理职责；
（四）明确本单位技术管理机构的安全生产技术保障职能并配备安全技术人员；
（五）定期研究安全生产工作；
（六）组织制定并实施本单位安全生产教育和培训计划；
（七）保证本单位安全生产投入的有效实施；
（八）组织建立并落实安全风险分级管控和隐患排查治理双重预防工作机制，督促、检查本单位的安全生产工作，及时消除生产安全事故隐患；
（九）依法开展安全生产标准化建设、安全文化建设；
（十）组织制定并实施本单位的生产安全事故应急救援预案；
（十一）及时、如实报告生产安全事故；
（十二）法律法规规定的其他职责。
分项义务 · 「生产经营单位的主要负责人是本单位安全生产第一责任人，对安全生产工作全面负责，具体履行下列职责：」
-/
def check_f2944509df6c_17 := review .obligation 12
theorem rule_f2944509df6c_17 (xs : List Item) :
    check_f2944509df6c_17 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_f2944509df6c_17 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_f2944509df6c_17 (List.replicate 12 .yes) = .clear := by decide
example : check_f2944509df6c_17 (List.replicate 12 .unknown) = .pending := by decide
example : check_f2944509df6c_17 (List.replicate 11 .no) = .wrongCount := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第二十条　生产经营单位的安全生产管理机构和安全生产管理人员履行下列职责：
（一）组织或者参与拟订本单位安全生产规章制度和操作规程；
（二）对本单位涉及安全生产的经营决策提出改进建议，并督促其他机构、人员履行安全生产职责；
（三）组织拟定本单位安全生产管理年度工作计划和目标，进行考核并提出奖惩意见；
（四）组织或者参与本单位安全生产宣传教育和培训，如实记录安全生产教育培训情况；
（五）监督安全生产资金投入和技术措施的落实；
（六）监督劳动防护用品的采购、发放、使用和管理；
（七）组织开展危险源辨识和评估，督促落实重大危险源的安全管理；
（八）组织落实安全风险分级管控措施，检查本单位的安全生产状况，及时排查事故隐患，制止和纠正违章指挥、强令冒险作业、违反操作规程的行为，督促落实安全生产整改措施；
（九）对承包、承租单位安全生产资质、条件进行审核，督促检查承包、承租单位履行安全生产职责；
（十）组织或者参与本单位生产安全事故应急预案的制定、演练；
（十一）法律法规规定的其他职责。
分项义务 · 「生产经营单位的安全生产管理机构和安全生产管理人员履行下列职责：」
-/
def check_f2944509df6c_20 := review .obligation 11
theorem rule_f2944509df6c_20 (xs : List Item) :
    check_f2944509df6c_20 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_f2944509df6c_20 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_f2944509df6c_20 (List.replicate 11 .yes) = .clear := by decide
example : check_f2944509df6c_20 (List.replicate 11 .unknown) = .pending := by decide
example : check_f2944509df6c_20 (List.replicate 10 .no) = .wrongCount := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第三十条　生产经营单位应当依法保障从业人员的生命安全，不得有下列行为：
（一）违章指挥、强令或者放任从业人员冒险作业；
（二）超过核定的生产能力、生产强度或者生产定员组织生产；
（三）违反操作规程、生产工艺、技术标准或者安全管理规定组织作业。
从业人员有权拒绝违章指挥和强令冒险作业；生产经营单位不得因从业人员拒绝违章指挥、强令冒险作业而降低其工资、福利等待遇或者解除与其订立的劳动合同。
从业人员在作业过程中，应当严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，服从管理，正确佩戴和使用劳动防护用品。
分项禁止 · 「生产经营单位应当依法保障从业人员的生命安全，不得有下列行为：」
-/
def check_f2944509df6c_30 := review .prohibition 3
theorem rule_f2944509df6c_30 (xs : List Item) :
    check_f2944509df6c_30 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_f2944509df6c_30 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_f2944509df6c_30 (List.replicate 3 .no) = .clear := by decide
example : check_f2944509df6c_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_f2944509df6c_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第三十六条　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，严格遵守相关标准和规范开展执业活动，出具安全评价、认证、检测、检验结论应当客观公正，并不得有下列行为：
（一）违法更改或者简化安全评价、认证、检测、检验程序和内容；
（二）出租、出借资质、资格，或者将资质提供给他人挂靠使用；
（三）转让、转包承接的服务项目；
（四）出具失实或者虚假报告。
按照规定需要到现场进行勘验和检测检验的，应当如实记录现场工作情况，并在安全评价、认证、检测、检验结论中附具相关证明材料。
分项禁止 · 「承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，严格遵守相关标准和规范开展执业活动，出具安全评价、认证、检测、检验结论应当客观公正，并不得有下列行为：」
-/
def check_f2944509df6c_36 := review .prohibition 4
theorem rule_f2944509df6c_36 (xs : List Item) :
    check_f2944509df6c_36 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f2944509df6c_36 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f2944509df6c_36 (List.replicate 4 .no) = .clear := by decide
example : check_f2944509df6c_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_f2944509df6c_36 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文
第二条　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_7c497a7af6eb_2 : Domain := ⟨"山东省", "", "的宗教事务及其管理活动", false⟩
def check_7c497a7af6eb_2 := route domain_7c497a7af6eb_2
theorem rule_7c497a7af6eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c497a7af6eb_2 p c fact other = .included ↔ territory domain_7c497a7af6eb_2 p c ∧
    fact domain_7c497a7af6eb_2.subject = .yes ∧ (domain_7c497a7af6eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c497a7af6eb_2 p c fact other
example : check_7c497a7af6eb_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_7c497a7af6eb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c497a7af6eb_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_23bea56af515_8 := review .obligation 8
theorem rule_23bea56af515_8 (xs : List Item) :
    check_23bea56af515_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_23bea56af515_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_23bea56af515_8 (List.replicate 8 .yes) = .clear := by decide
example : check_23bea56af515_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_23bea56af515_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文
第六十二条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：」
-/
def check_23bea56af515_62 := review .alternative 2
theorem rule_23bea56af515_62 (xs : List Item) :
    check_23bea56af515_62 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_23bea56af515_62 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_23bea56af515_62 (List.replicate 2 .no) = .clear := by decide
example : check_23bea56af515_62 (List.replicate 2 .unknown) = .pending := by decide
example : check_23bea56af515_62 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文
第六十四条　代表有下列情形之一的，其代表资格终止：
（一）地方各级人民代表大会代表迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_23bea56af515_64 := review .alternative 7
theorem rule_23bea56af515_64 (xs : List Item) :
    check_23bea56af515_64 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_23bea56af515_64 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_23bea56af515_64 (List.replicate 7 .no) = .clear := by decide
example : check_23bea56af515_64 (List.replicate 7 .unknown) = .pending := by decide
example : check_23bea56af515_64 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第二条　本办法适用于本省行政区域内的农村土地承包经营及其管理活动。
地域和事项 · 「本办法适用于本省行政区域内的农村土地承包经营及其管理活动。」
-/
def domain_8d42223c7d3d_2 : Domain := ⟨"山东省", "", "的农村土地承包经营及其管理活动", false⟩
def check_8d42223c7d3d_2 := route domain_8d42223c7d3d_2
theorem rule_8d42223c7d3d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d42223c7d3d_2 p c fact other = .included ↔ territory domain_8d42223c7d3d_2 p c ∧
    fact domain_8d42223c7d3d_2.subject = .yes ∧ (domain_8d42223c7d3d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d42223c7d3d_2 p c fact other
example : check_8d42223c7d3d_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_8d42223c7d3d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d42223c7d3d_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文
第十一条　县级以上人民政府语言文字工作部门负责本行政区域内的语言文字工作，并履行下列职责：
（一）负责实施语言文字法律、法规；
（二）统筹指导语言文字工作，拟定语言文字工作规划和管理规定并组织实施；
（三）监督检查国家通用文字标准和《汉语拼音方案》的应用情况；
（四）检查指导普通话推广、普及与培训工作，组织开展多种形式的推广、普及普通话宣传活动。
分项义务 · 「县级以上人民政府语言文字工作部门负责本行政区域内的语言文字工作，并履行下列职责：」
-/
def check_2bb3173de388_11 := review .obligation 4
theorem rule_2bb3173de388_11 (xs : List Item) :
    check_2bb3173de388_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2bb3173de388_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2bb3173de388_11 (List.replicate 4 .yes) = .clear := by decide
example : check_2bb3173de388_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_2bb3173de388_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十条　居民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益；
（二）支持和引导居民践行社会主义核心价值观，铸牢中华民族共同体意识，倡导良好社会风俗和文明健康、绿色环保的生活方式；
（三）办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民；
（四）调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁；
（五）协助维护社会治安，组织居民参与群防群治，协助处理信访事项、排查化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（六）统筹和引导社会组织、社会工作者、志愿者、网格员等社会力量参与社区治理，提供社区服务；
（七）指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷；
（八）协助人民政府或者街道办事处做好与居民利益有关的其他工作；
（九）向人民政府或者街道办事处反映居民的意见、要求和提出建议。
多民族居住地区的居民委员会，应当支持和引导居民增进团结、互相尊重、互相帮助。
省和设区的市基层群众自治指导监督部门应当依法编制居民委员会工作事项清单，并实行动态管理。
分项义务 · 「居民委员会履行下列职责：」
-/
def check_4af06e34dada_10 := review .obligation 9
theorem rule_4af06e34dada_10 (xs : List Item) :
    check_4af06e34dada_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_4af06e34dada_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_4af06e34dada_10 (List.replicate 9 .yes) = .clear := by decide
example : check_4af06e34dada_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_4af06e34dada_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文
第二条　在本省行政区域内进行招标投标活动和实施对招标投标活动的监督，适用本办法。
地域和事项 · 「在本省行政区域内进行招标投标活动和实施对招标投标活动的监督，适用本办法。」
-/
def domain_6abcebca8cd5_2 : Domain := ⟨"山东省", "", "进行招标投标活动和实施对招标投标活动的监督", false⟩
def check_6abcebca8cd5_2 := route domain_6abcebca8cd5_2
theorem rule_6abcebca8cd5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6abcebca8cd5_2 p c fact other = .included ↔ territory domain_6abcebca8cd5_2 p c ∧
    fact domain_6abcebca8cd5_2.subject = .yes ∧ (domain_6abcebca8cd5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6abcebca8cd5_2 p c fact other
example : check_6abcebca8cd5_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6abcebca8cd5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6abcebca8cd5_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文
第二条　本办法适用于本省行政区域内在各级各类学校及其他教育机构中专门从事教育教学工作的教师。
地域和事项 · 「本办法适用于本省行政区域内在各级各类学校及其他教育机构中专门从事教育教学工作的教师。」
-/
def domain_cf515eb8c550_2 : Domain := ⟨"山东省", "", "在各级各类学校及其他教育机构中专门从事教育教学工作的教师", false⟩
def check_cf515eb8c550_2 := route domain_cf515eb8c550_2
theorem rule_cf515eb8c550_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf515eb8c550_2 p c fact other = .included ↔ territory domain_cf515eb8c550_2 p c ∧
    fact domain_cf515eb8c550_2.subject = .yes ∧ (domain_cf515eb8c550_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf515eb8c550_2 p c fact other
example : check_cf515eb8c550_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_cf515eb8c550_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf515eb8c550_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十一条　村民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，推进乡村全面振兴，支持和推动村民履行法律规定的义务，维护村民的合法权益，支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识；
（二）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；
（三）尊重并支持农村集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障农村集体经济组织和村民、承包经营户、联户或者合伙的财产权和其他合法权益；
（四）办理本村的公共事务和公益事业；
（五）发展文化教育，普及科技知识，推进移风易俗，培育文明乡风；
（六）促进男女平等和家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民等，增强团结互助；
（七）引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设；
（八）协助组织村民参与群防群治，协助处理信访事项、排查化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（九）支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务；
（十）向人民政府反映村民的意见、要求和提出建议；
（十一）法律、法规规定的其他职责。
未设立农村集体经济组织的，村民委员会、村民小组可以依法代行农村集体经济组织的职能。
多民族村民居住的村，村民委员会应当支持和引导各民族村民增进团结、互相尊重、互相帮助。
省和设区的市基层群众自治指导监督部门应当依法编制村民委员会工作事项清单，并实行动态管理。
分项义务 · 「村民委员会履行下列职责：」
-/
def check_6b19ac689f38_11 := review .obligation 11
theorem rule_6b19ac689f38_11 (xs : List Item) :
    check_6b19ac689f38_11 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_6b19ac689f38_11 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_6b19ac689f38_11 (List.replicate 11 .yes) = .clear := by decide
example : check_6b19ac689f38_11 (List.replicate 11 .unknown) = .pending := by decide
example : check_6b19ac689f38_11 (List.replicate 10 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十五条　村民选举委员会履行下列职责：
（一）制定选举工作方案；
（二）审查登记并公布参加选举的村民名单，发放参选证；
（三）确定选举方式和投票方法；
（四）公布选举日、地点；
（五）办理委托投票，公布委托人和受委托人名单；
（六）主持候选人提名和预选工作，审查候选人资格，公布候选人名单，组织候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题；
（七）主持选举大会，组织投票，公布选举结果，并报乡镇人民政府、街道办事处备案；
（八）建立选举工作档案；
（九）受理、调查、处理村民有关选举的申诉；
（十）主持村民委员会工作移交；
（十一）办理选举工作中的其他事项。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_6b19ac689f38_15 := review .obligation 11
theorem rule_6b19ac689f38_15 (xs : List Item) :
    check_6b19ac689f38_15 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_6b19ac689f38_15 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_6b19ac689f38_15 (List.replicate 11 .yes) = .clear := by decide
example : check_6b19ac689f38_15 (List.replicate 11 .unknown) = .pending := by decide
example : check_6b19ac689f38_15 (List.replicate 10 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十六条　村民选举委员会有下列行为之一的，经乡镇人民政府、街道办事处认定，由乡镇人民政府、街道办事处召集村民会议、村民代表会议或者各村民小组会议重新推选产生村民选举委员会：
（一）违反法律、法规或者换届选举工作安排，组织村民委员会换届选举的；
（二）放弃或者怠于履行法定职责，在规定的时间内未完成换届选举的；
（三）违反法律、法规规定的其他行为。
重新推选产生村民选举委员会时，原村民选举委员会成员不得再次当选。
村民选举委员会在选举日放弃组织选举的，可以由乡镇人民政府、街道办事处代其依法组织选举。
列举情形之一 · 「村民选举委员会有下列行为之一的，经乡镇人民政府、街道办事处认定，由乡镇人民政府、街道办事处召集村民会议、村民代表会议或者各村民小组会议重新推选产生村民选举委员会：」
-/
def check_6b19ac689f38_16 := review .alternative 3
theorem rule_6b19ac689f38_16 (xs : List Item) :
    check_6b19ac689f38_16 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6b19ac689f38_16 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6b19ac689f38_16 (List.replicate 3 .no) = .clear := by decide
example : check_6b19ac689f38_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_6b19ac689f38_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第三十条　村民委员会成员有下列情形之一的，应当向村民委员会提出书面辞职申请，其职务自村民会议或者村民代表会议审议通过之日起终止：
（一）滥用职权、玩忽职守、徇私舞弊，给村民的生产、生活造成较大损失的；
（二）无正当理由连续三个月不参加村民委员会工作的；
（三）违反法律、法规，不宜继续担任村民委员会成员的其他情形。
村民委员会成员有前款所列情形之一的，村民也可以依照法律、法规规定的程序提出罢免要求。
列举情形之一 · 「村民委员会成员有下列情形之一的，应当向村民委员会提出书面辞职申请，其职务自村民会议或者村民代表会议审议通过之日起终止：」
-/
def check_6b19ac689f38_30 := review .alternative 3
theorem rule_6b19ac689f38_30 (xs : List Item) :
    check_6b19ac689f38_30 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6b19ac689f38_30 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6b19ac689f38_30 (List.replicate 3 .no) = .clear := by decide
example : check_6b19ac689f38_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_6b19ac689f38_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文
第二条　本省行政区域内的残疾人保障工作以及与之相关的活动，适用本办法。
地域和事项 · 「本省行政区域内的残疾人保障工作以及与之相关的活动，适用本办法。」
-/
def domain_e6aa27b1e2a6_2 : Domain := ⟨"山东省", "", "的残疾人保障工作以及与之相关的活动", false⟩
def check_e6aa27b1e2a6_2 := route domain_e6aa27b1e2a6_2
theorem rule_e6aa27b1e2a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6aa27b1e2a6_2 p c fact other = .included ↔ territory domain_e6aa27b1e2a6_2 p c ∧
    fact domain_e6aa27b1e2a6_2.subject = .yes ∧ (domain_e6aa27b1e2a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6aa27b1e2a6_2 p c fact other
example : check_e6aa27b1e2a6_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e6aa27b1e2a6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6aa27b1e2a6_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文
第十二条　从事养殖生产的单位和个人应当遵守下列规定：
（一）养殖规模、密度不得超过区域养殖容量的要求；
（二）不得使用含有毒有害物质的饵料、饲料、肥料；
（三）不得使用国家规定的禁用药物；
（四）不得在航道、港池、锚地内从事养殖。
在全民所有的水域、滩涂从事养殖生产的，应当符合养殖证规定的用途。
分项义务 · 「从事养殖生产的单位和个人应当遵守下列规定：」
-/
def check_18009cbf8e22_12 := review .obligation 4
theorem rule_18009cbf8e22_12 (xs : List Item) :
    check_18009cbf8e22_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_18009cbf8e22_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_18009cbf8e22_12 (List.replicate 4 .yes) = .clear := by decide
example : check_18009cbf8e22_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_18009cbf8e22_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第五十二条　牵引机动车应当遵守下列规定：
（一）牵引车与被牵引车均由取得机动车驾驶证一年以上的驾驶人驾驶；
（二）夜间使用软连接牵引时，牵引装置上应当设置反光标识物；
（三）道路同方向设有二条以上机动车道的，在最右侧车道内行驶；
（四）全挂拖斗车、运载危险化学品的车辆不得牵引车辆；
（五）不得牵引轮式专用机械车以及其他轮式机械。
分项义务 · 「牵引机动车应当遵守下列规定：」
-/
def check_f8d99323e4e3_52 := review .obligation 5
theorem rule_f8d99323e4e3_52 (xs : List Item) :
    check_f8d99323e4e3_52 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8d99323e4e3_52 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8d99323e4e3_52 (List.replicate 5 .yes) = .clear := by decide
example : check_f8d99323e4e3_52 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8d99323e4e3_52 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第五十三条　在道路上驾驶试验车应当遵守下列规定：
（一）由取得机动车驾驶证三年以上的驾驶人驾驶；
（二）按照公安机关交通管理部门指定的时间、路线试车；
（三）不得搭乘与试车无关的人员；
（四）不得进行制动测试。
有条件自动驾驶、高度自动驾驶等汽车的道路测试和行驶，按照国家和省有关规定执行。
鼓励有条件的地方通过政策创新、管理创新等方式，开展智能网联汽车道路测试、示范应用、道路养护等活动。
鼓励有条件的地方建立低空飞行与道路交通的联合管理机制。
分项义务 · 「在道路上驾驶试验车应当遵守下列规定：」
-/
def check_f8d99323e4e3_53 := review .obligation 4
theorem rule_f8d99323e4e3_53 (xs : List Item) :
    check_f8d99323e4e3_53 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f8d99323e4e3_53 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f8d99323e4e3_53 (List.replicate 4 .yes) = .clear := by decide
example : check_f8d99323e4e3_53 (List.replicate 4 .unknown) = .pending := by decide
example : check_f8d99323e4e3_53 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第五十八条　行人应当遵守下列规定：
（一）不得进入高速公路、城市快速路或者其他封闭的机动车道；
（二）不得穿越、跨越、倚坐道路隔离设施；
（三）不得在道路上扒车、追车、强行拦车、互相追逐；
（四）不得在车行道从事兜售、发送物品或者索要财物等妨碍交通安全的行为；
（五）不得在道路上使用滑板、旱冰鞋等滑行工具和滑板车、平衡车、独轮车等器械。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_f8d99323e4e3_58 := review .obligation 5
theorem rule_f8d99323e4e3_58 (xs : List Item) :
    check_f8d99323e4e3_58 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8d99323e4e3_58 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8d99323e4e3_58 (List.replicate 5 .yes) = .clear := by decide
example : check_f8d99323e4e3_58 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8d99323e4e3_58 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文
第十二条　具有下列情形之一，影响集会、游行、示威顺利进行或严重影响交通和社会秩序的，主管机关在决定许可时或者决定许可后，可以变更原申请举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：
（一）在交通高峰路段、高峰时间内举行集会、游行、示威的；
（二）申请举行集会、游行、示威的地点与参加的人数不相适应的；
（三）申请举行集会、游行、示威在同一时间内，同一地点、路线已有他人申请并已获许可的；
（四）申请举行的集会、游行、示威在同一地点、途经路线的同一时间内，有重要外事活动、大型体育比赛或者有其他重大活动的；
（五）申请举行集会、游行、示威的时间、地点和途经路线，正在进行道路施工或市政建设的；
（六）申请举行集会、游行、示威的地点和途经路线正发生传染病疫情的；
（七）影响集会、游行、示威顺利进行或严重影响交通秩序和社会秩序的其他情况。
列举情形之一 · 「具有下列情形之一，影响集会、游行、示威顺利进行或严重影响交通和社会秩序的，主管机关在决定许可时或者决定许可后，可以变更原申请举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：」
-/
def check_97c81e100efc_12 := review .alternative 7
theorem rule_97c81e100efc_12 (xs : List Item) :
    check_97c81e100efc_12 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_97c81e100efc_12 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_97c81e100efc_12 (List.replicate 7 .no) = .clear := by decide
example : check_97c81e100efc_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_97c81e100efc_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文
第十五条　集会、游行、示威的参加人必须遵守下列事项：
（一）按照许可的目的、方式、起止时间、地点和路线进行；
（二）服从人民警察的指挥，维护公共安全、公共秩序和公共卫生；
（三）严禁沿途刻画、涂写或张贴标语，不得损毁公共设施；
（四）禁止发表、呼喊与集会、游行、示威目的不相符的演说、口号；
（五）不得举持与集会、游行、示威目的不相符的旗帜、横幅。
分项义务 · 「集会、游行、示威的参加人必须遵守下列事项：」
-/
def check_97c81e100efc_15 := review .obligation 5
theorem rule_97c81e100efc_15 (xs : List Item) :
    check_97c81e100efc_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_97c81e100efc_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_97c81e100efc_15 (List.replicate 5 .yes) = .clear := by decide
example : check_97c81e100efc_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_97c81e100efc_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第二条　在本省行政区域内开展审计监督和相关活动，适用本条例。
地域和事项 · 「在本省行政区域内开展审计监督和相关活动，适用本条例。」
-/
def domain_a35c85e95ada_2 : Domain := ⟨"山东省", "", "开展审计监督和相关活动", false⟩
def check_a35c85e95ada_2 := route domain_a35c85e95ada_2
theorem rule_a35c85e95ada_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a35c85e95ada_2 p c fact other = .included ↔ territory domain_a35c85e95ada_2 p c ∧
    fact domain_a35c85e95ada_2.subject = .yes ∧ (domain_a35c85e95ada_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a35c85e95ada_2 p c fact other
example : check_a35c85e95ada_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a35c85e95ada_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a35c85e95ada_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第十条　审计机关对预算执行情况和决算以及其他财政收支的审计监督，应当包括下列内容：
（一）财政部门具体组织本级预算执行的情况；
（二）预算收入征收部门征收预算收入的情况；
（三）发展改革或者其他部门参与预算资金分配、管理的情况；
（四）国库办理预算收入的收纳、划分、留解、退付和资金拨付的情况；
（五）本级各部门（含直属单位）预算执行和决算的情况；
（六）下级人民政府预算执行和决算的情况；
（七）其他财政收支情况。
经本级人民政府批准，审计机关依法对其他取得财政资金的单位和项目接受、运用财政资金的真实、合法和效益情况进行审计监督。
审计机关对财政收入征收征管情况进行审计监督时，可以延伸审计缴纳、代收财政收入的单位缴纳、代收情况。
分项义务 · 「审计机关对预算执行情况和决算以及其他财政收支的审计监督，应当包括下列内容：」
-/
def check_a35c85e95ada_10 := review .obligation 7
theorem rule_a35c85e95ada_10 (xs : List Item) :
    check_a35c85e95ada_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a35c85e95ada_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a35c85e95ada_10 (List.replicate 7 .yes) = .clear := by decide
example : check_a35c85e95ada_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_a35c85e95ada_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第十一条　审计机关对使用财政资金的事业组织财务收支的审计监督，应当包括下列内容：
（一）预算经费的收支、结余和专项资金的筹集、管理和使用情况；
（二）非税收入、生产经营收入等情况；
（三）财政资金使用绩效情况；
（四）国有资产的取得、使用、管理和处置情况；
（五）内部管理与控制制度的制定、执行情况；
（六）法律、法规规定的其他事项。
分项义务 · 「审计机关对使用财政资金的事业组织财务收支的审计监督，应当包括下列内容：」
-/
def check_a35c85e95ada_11 := review .obligation 6
theorem rule_a35c85e95ada_11 (xs : List Item) :
    check_a35c85e95ada_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a35c85e95ada_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a35c85e95ada_11 (List.replicate 6 .yes) = .clear := by decide
example : check_a35c85e95ada_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_a35c85e95ada_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第十二条　审计机关对国有和国有资本占控股地位或者主导地位的企业、金融机构财务收支的审计监督，应当包括下列内容：
（一）资产、负债、所有者权益情况；
（二）损益情况，利润及其分配、使用情况；
（三）制定和执行重大经济决策情况；
（四）内部管理与控制制度的制定、执行情况；
（五）经营管理绩效情况；
（六）法律、法规规定的其他事项。
经省人民政府批准，审计机关可以对地方商业银行、农村信用社和证券、保险、信托、期货等从事金融业务的其他机构或者组织的财务收支依法进行审计监督。
分项义务 · 「审计机关对国有和国有资本占控股地位或者主导地位的企业、金融机构财务收支的审计监督，应当包括下列内容：」
-/
def check_a35c85e95ada_12 := review .obligation 6
theorem rule_a35c85e95ada_12 (xs : List Item) :
    check_a35c85e95ada_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a35c85e95ada_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a35c85e95ada_12 (List.replicate 6 .yes) = .clear := by decide
example : check_a35c85e95ada_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_a35c85e95ada_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第十三条　审计机关对政府投资或者以政府投资为主的建设项目的审计监督，应当包括下列内容：
（一）履行基本建设程序情况；
（二）投资控制和资金管理使用情况；
（三）项目建设管理情况；
（四）有关政策措施执行和规划实施情况；
（五）土地利用和征收补偿情况；
（六）工程造价情况；
（七）竣工决算和资产移交、权属证书办理情况；
（八）投资绩效情况；
（九）法律、法规规定的其他事项。
审计机关对建设项目进行审计时，可以对直接有关的勘察、设计、施工、监理、供货、招标代理、项目管理和咨询等单位取得建设项目资金的真实性、合法性进行调查。
分项义务 · 「审计机关对政府投资或者以政府投资为主的建设项目的审计监督，应当包括下列内容：」
-/
def check_a35c85e95ada_13 := review .obligation 9
theorem rule_a35c85e95ada_13 (xs : List Item) :
    check_a35c85e95ada_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a35c85e95ada_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a35c85e95ada_13 (List.replicate 9 .yes) = .clear := by decide
example : check_a35c85e95ada_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_a35c85e95ada_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第十四条　审计机关对有关基金、资金财务收支的审计监督，应当包括下列内容：
（一）主管部门、征收机构、经办机构、财政专户管理机构执行国家有关法律、法规、规章和政策情况；
（二）基金和资金的征收、分配、使用、拨付、结余等情况；
（三）基金和资金的管理和使用绩效情况；
（四）法律、法规规定的其他事项。
分项义务 · 「审计机关对有关基金、资金财务收支的审计监督，应当包括下列内容：」
-/
def check_a35c85e95ada_14 := review .obligation 4
theorem rule_a35c85e95ada_14 (xs : List Item) :
    check_a35c85e95ada_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a35c85e95ada_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a35c85e95ada_14 (List.replicate 4 .yes) = .clear := by decide
example : check_a35c85e95ada_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_a35c85e95ada_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第十五条　审计机关对属于审计监督对象的单位主要负责人经济责任的审计监督，应当包括下列内容：
（一）重大经济决策的合法、合理和效益情况；
（二）财政收支、财务收支的真实、合法、效益情况；
（三）国有资产的安全完整和保值增值情况；
（四）遵守有关法律、法规以及贯彻执行国家有关政策和措施情况；
（五）遵守有关廉洁从政（从业）规定情况；
（六）国家和省规定的其他事项。
单位主要负责人在履行经济职责过程中存在问题的，审计评价中应当对其应承担的直接责任、主管责任、领导责任作出界定。
分项义务 · 「审计机关对属于审计监督对象的单位主要负责人经济责任的审计监督，应当包括下列内容：」
-/
def check_a35c85e95ada_15 := review .obligation 6
theorem rule_a35c85e95ada_15 (xs : List Item) :
    check_a35c85e95ada_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a35c85e95ada_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a35c85e95ada_15 (List.replicate 6 .yes) = .clear := by decide
example : check_a35c85e95ada_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_a35c85e95ada_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文
第二条　本省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本条例。
本条例所称家庭教育，是指父母或者其他监护人为了促进未成年人全面健康成长，对其实施的道德品质、身体素质、心理健康、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
地域和事项 · 「本省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本条例。」
-/
def domain_472da91e071c_2 : Domain := ⟨"山东省", "", "家庭教育的实施、支持、指导、服务等活动", false⟩
def check_472da91e071c_2 := route domain_472da91e071c_2
theorem rule_472da91e071c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_472da91e071c_2 p c fact other = .included ↔ territory domain_472da91e071c_2 p c ∧
    fact domain_472da91e071c_2.subject = .yes ∧ (domain_472da91e071c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_472da91e071c_2 p c fact other
example : check_472da91e071c_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_472da91e071c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_472da91e071c_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第二条　本省行政区域内就业以及与促进就业有关的活动，适用本条例。
地域和事项 · 「本省行政区域内就业以及与促进就业有关的活动，适用本条例。」
-/
def domain_b44000a27e24_2 : Domain := ⟨"山东省", "", "就业以及与促进就业有关的活动", false⟩
def check_b44000a27e24_2 := route domain_b44000a27e24_2
theorem rule_b44000a27e24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b44000a27e24_2 p c fact other = .included ↔ territory domain_b44000a27e24_2 p c ∧
    fact domain_b44000a27e24_2.subject = .yes ∧ (domain_b44000a27e24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b44000a27e24_2 p c fact other
example : check_b44000a27e24_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b44000a27e24_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b44000a27e24_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第三十五条　设立职业中介机构应当具备下列条件：
（一）有明确的章程和管理制度；
（二）有不少于十万元的开办资金；
（三）有不少于四十平方米建筑面积的经营服务场所；
（四）有三名以上具备相应职业资格的专职工作人员；
（五）法律、法规规定的其他条件。
设立职业中介机构应当在工商行政管理部门办理登记后，向县级以上人民政府人力资源社会保障部门申请行政许可。
通过互联网等方式从事职业中介活动的职业中介机构，应当依照前款规定办理许可和登记。具体办法由省人民政府制定。
未经依法许可和登记的机构，不得从事职业中介活动。
国家对外商投资职业中介机构和向劳动者提供境外就业服务的职业中介机构另有规定的，依照其规定。
分项义务 · 「设立职业中介机构应当具备下列条件：」
-/
def check_b44000a27e24_35 := review .obligation 5
theorem rule_b44000a27e24_35 (xs : List Item) :
    check_b44000a27e24_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b44000a27e24_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b44000a27e24_35 (List.replicate 5 .yes) = .clear := by decide
example : check_b44000a27e24_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_b44000a27e24_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文
第二条　本省行政区域内实施工会劳动法律监督，适用本条例。
本条例所称工会劳动法律监督，是指工会依法对用人单位遵守劳动法律、法规，保障职工合法权益情况进行的有组织的群众监督。
地域和事项 · 「本省行政区域内实施工会劳动法律监督，适用本条例。」
-/
def domain_6d6846166020_2 : Domain := ⟨"山东省", "", "实施工会劳动法律监督", false⟩
def check_6d6846166020_2 := route domain_6d6846166020_2
theorem rule_6d6846166020_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d6846166020_2 p c fact other = .included ↔ territory domain_6d6846166020_2 p c ∧
    fact domain_6d6846166020_2.subject = .yes ∧ (domain_6d6846166020_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d6846166020_2 p c fact other
example : check_6d6846166020_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6d6846166020_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d6846166020_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文
第十二条　工会劳动法律监督员应当具备下列条件：
（一）具有较高的政治觉悟；
（二）熟悉劳动法律、法规，具备履职能力；
（三）公道正派，责任心强；
（四）奉公守法，清正廉洁。
地方总工会负责免费培训工会劳动法律监督员，对考核合格的，颁发《工会劳动法律监督员证书》。工会劳动法律监督员因任职期满或者变更、解除、终止劳动合同等原因，不再担任工会劳动法律监督员的，收回其《工会劳动法律监督员证书》。
工会劳动法律监督员名单应当报上一级工会劳动法律监督委员会备案。
分项义务 · 「工会劳动法律监督员应当具备下列条件：」
-/
def check_6d6846166020_12 := review .obligation 4
theorem rule_6d6846166020_12 (xs : List Item) :
    check_6d6846166020_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6d6846166020_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6d6846166020_12 (List.replicate 4 .yes) = .clear := by decide
example : check_6d6846166020_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_6d6846166020_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第二条　在本省行政区域内从事建设工程勘察设计活动以及对建设工程勘察设计活动实施监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事建设工程勘察设计活动以及对建设工程勘察设计活动实施监督管理，适用本条例。」
-/
def domain_a1f0a083c243_2 : Domain := ⟨"山东省", "", "从事建设工程勘察设计活动以及对建设工程勘察设计活动实施监督管理", false⟩
def check_a1f0a083c243_2 := route domain_a1f0a083c243_2
theorem rule_a1f0a083c243_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1f0a083c243_2 p c fact other = .included ↔ territory domain_a1f0a083c243_2 p c ∧
    fact domain_a1f0a083c243_2.subject = .yes ∧ (domain_a1f0a083c243_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1f0a083c243_2 p c fact other
example : check_a1f0a083c243_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a1f0a083c243_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1f0a083c243_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第三十四条　建设工程勘察、设计文件应当符合下列要求：
（一）符合勘察、设计标准、规范、规程；
（二）符合勘察、设计合同约定；
（三）注册执业人员和其他专业技术人员签字；
（四）企业法定代表人、技术负责人或者其委托人签字；
（五）加盖资质证书专用章、注册人员执业专用章；
（六）法律、法规规定的其他要求。
分项义务 · 「建设工程勘察、设计文件应当符合下列要求：」
-/
def check_a1f0a083c243_34 := review .obligation 6
theorem rule_a1f0a083c243_34 (xs : List Item) :
    check_a1f0a083c243_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a1f0a083c243_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a1f0a083c243_34 (List.replicate 6 .yes) = .clear := by decide
example : check_a1f0a083c243_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_a1f0a083c243_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第三十六条　政府投资的建设工程项目，其初步设计文件编制完成后，建设单位应当按照有关规定，向住房城乡建设主管部门申请初步设计审查。未经审查或者经审查未通过的，建设单位不得交付施工。
申请初步设计审查，应当提交下列材料：
（一）建设工程勘察文件；
（二）建设工程初步设计文件；
（三）项目立项批准文件；
（四）法律、法规规定需要提交的其他材料。
交通运输、水利等专业建设工程项目的初步设计审查，按照国家有关规定执行。
分项义务 · 「申请初步设计审查，应当提交下列材料：」
-/
def check_a1f0a083c243_36 := review .obligation 4
theorem rule_a1f0a083c243_36 (xs : List Item) :
    check_a1f0a083c243_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a1f0a083c243_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a1f0a083c243_36 (List.replicate 4 .yes) = .clear := by decide
example : check_a1f0a083c243_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_a1f0a083c243_36 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
