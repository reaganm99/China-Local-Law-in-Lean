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

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文
第二条　本市行政区域内与优化营商环境相关的活动，适用本条例。
地域和事项 · 「本市行政区域内与优化营商环境相关的活动，适用本条例。」
-/
def domain_23826127f011_2 : Domain := ⟨"山东省", "东营市", "与优化营商环境相关的活动", false⟩
def check_23826127f011_2 := route domain_23826127f011_2
theorem rule_23826127f011_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23826127f011_2 p c fact other = .included ↔ territory domain_23826127f011_2 p c ∧
    fact domain_23826127f011_2.subject = .yes ∧ (domain_23826127f011_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23826127f011_2 p c fact other
example : check_23826127f011_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_23826127f011_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23826127f011_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第二条　本市行政区域内全民健身场地设施的规划、建设、使用与管理，以及全民健身活动的开展、服务保障和监督管理，适用本条例。
本条例所称全民健身场地设施，是指用于全民健身活动的建筑物、构筑物、场地和设备，包括公共体育场地设施和其他向公众开放用于开展全民健身活动的设施。
本条例所称公共体育场地设施，是指由各级人民政府或者社会力量举办的，向公众开放用于开展体育活动的公益性的建筑物、构筑物、场地和设备。
地域和事项 · 「本市行政区域内全民健身场地设施的规划、建设、使用与管理，以及全民健身活动的开展、服务保障和监督管理，适用本条例。」
-/
def domain_0bd4a23a317b_2 : Domain := ⟨"山东省", "东营市", "全民健身场地设施的规划、建设、使用与管理，以及全民健身活动的开展、服务保障和监督管理", false⟩
def check_0bd4a23a317b_2 := route domain_0bd4a23a317b_2
theorem rule_0bd4a23a317b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bd4a23a317b_2 p c fact other = .included ↔ territory domain_0bd4a23a317b_2 p c ∧
    fact domain_0bd4a23a317b_2.subject = .yes ∧ (domain_0bd4a23a317b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bd4a23a317b_2 p c fact other
example : check_0bd4a23a317b_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_0bd4a23a317b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bd4a23a317b_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第五条　市、县（区）人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：
（一）会同有关部门组织执行全民健身实施计划；
（二）指导、监督公共体育场地设施的建设、运营和管理；
（三）承办全民健身运动会，组织、指导群众体育赛事等活动；
（四）管理、培训社会体育指导员，组织开展全民健身志愿服务活动；
（五）引导、支持社会力量开展全民健身活动；
（六）法律、法规、规章规定的其他职责。
分项义务 · 「市、县（区）人民政府体育主管部门负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_0bd4a23a317b_5 := review .obligation 6
theorem rule_0bd4a23a317b_5 (xs : List Item) :
    check_0bd4a23a317b_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0bd4a23a317b_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0bd4a23a317b_5 (List.replicate 6 .yes) = .clear := by decide
example : check_0bd4a23a317b_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_0bd4a23a317b_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第十八条　全民健身场地设施管理维护责任单位应当履行下列职责：
（一）建立健全设施使用、维修、安全和卫生管理等制度，明确管理维护责任人；
（二）使用符合国家标准的设施和设备；
（三）按照国家标准配备安全防护人员和监控设备；
（四）标明设施和设备使用方法、注意事项、安全提示和安全使用期限；
（五）按照设施使用标准定期进行检查、保养、维护；
（六）在损坏设施的显要位置设置警示标志，并及时组织维修或者拆除；
（七）按照用途管理全民健身场地设施，防止挪作他用；
（八）在设施所在场所显要位置公示开放时间、收费标准和管理单位联系方式；
（九）法律、法规、规章规定的其他职责。
分项义务 · 「全民健身场地设施管理维护责任单位应当履行下列职责：」
-/
def check_0bd4a23a317b_18 := review .obligation 9
theorem rule_0bd4a23a317b_18 (xs : List Item) :
    check_0bd4a23a317b_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0bd4a23a317b_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0bd4a23a317b_18 (List.replicate 9 .yes) = .clear := by decide
example : check_0bd4a23a317b_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_0bd4a23a317b_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第十九条　有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对控制性详细规划进行修改：
(一)因城市、县城、镇总体规划修改导致规划无法实施的；
(二)因实施重大基础设施和公共服务设施、防灾减灾等工程项目需要进行修改的；
(三)城市建设用地的限制条件发生改变的；
(四)经评估确需修改规划的；
(五)法律、法规规定的其他情形。
修改控制性详细规划的，组织编制机关应当对修改的必要性进行论证，征求规划地段内利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案。修改后的控制性详细规划，应当依照本条例第十一条规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对控制性详细规划进行修改：」
-/
def check_4a91a1a6dd0d_19 := review .alternative 5
theorem rule_4a91a1a6dd0d_19 (xs : List Item) :
    check_4a91a1a6dd0d_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4a91a1a6dd0d_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4a91a1a6dd0d_19 (List.replicate 5 .no) = .clear := by decide
example : check_4a91a1a6dd0d_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_4a91a1a6dd0d_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第二条　本市行政区域内城市规划区的城市供水、用水及相关活动，适用本条例。
本条例所称城市供水，是指城市供水专业经营单位以公共供水管道及其附属设施集中向单位和居民的生活、生产和其他各项建设提供用水。
地域和事项 · 「本市行政区域内城市规划区的城市供水、用水及相关活动，适用本条例。」
-/
def domain_b2664fadfd5f_2 : Domain := ⟨"山东省", "东营市", "城市规划区的城市供水、用水及相关活动", false⟩
def check_b2664fadfd5f_2 := route domain_b2664fadfd5f_2
theorem rule_b2664fadfd5f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2664fadfd5f_2 p c fact other = .included ↔ territory domain_b2664fadfd5f_2 p c ∧
    fact domain_b2664fadfd5f_2.subject = .yes ∧ (domain_b2664fadfd5f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2664fadfd5f_2 p c fact other
example : check_b2664fadfd5f_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_b2664fadfd5f_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2664fadfd5f_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第二十五条　城市供水专业经营单位应当遵守下列规定：
（一）依法取得企业法人资格和取水许可证、卫生许可证；
（二）有符合标准要求的供水水源和制水、输配水设施；
（三）供水水质、水压符合国家规定的标准，保障安全正常供水；
（四）有符合规定的水质检验室，并能够开展与供水规模相适应的原水和供水水质自检；
（五）有经体检和专业培训合格、持证上岗的从事生产和水质检测的专业人员；
（六）有健全的管理制度；
（七）法律、法规的其他规定。
分项义务 · 「城市供水专业经营单位应当遵守下列规定：」
-/
def check_b2664fadfd5f_25 := review .obligation 7
theorem rule_b2664fadfd5f_25 (xs : List Item) :
    check_b2664fadfd5f_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b2664fadfd5f_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b2664fadfd5f_25 (List.replicate 7 .yes) = .clear := by decide
example : check_b2664fadfd5f_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_b2664fadfd5f_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第三十六条　任何单位和个人不得实施下列行为：
（一）未经城市供水专业经营单位同意，在城市公共供水管网系统上直接取水；
（二）擅自开启消火栓和消防控制阀门取水；
（三）绕过贸易结算水表取水；
（四）拆除、伪造、开启贸易结算水表防盗装置取水；
（五）故意损坏或者干扰致使贸易结算水表停滞、失灵、逆行；
（六）其他影响正常计量的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_b2664fadfd5f_36 := review .prohibition 6
theorem rule_b2664fadfd5f_36 (xs : List Item) :
    check_b2664fadfd5f_36 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b2664fadfd5f_36 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b2664fadfd5f_36 (List.replicate 6 .no) = .clear := by decide
example : check_b2664fadfd5f_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2664fadfd5f_36 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_68710c08cc61_2 : Domain := ⟨"山东省", "东营市", "大气污染防治及其监督管理活动", false⟩
def check_68710c08cc61_2 := route domain_68710c08cc61_2
theorem rule_68710c08cc61_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68710c08cc61_2 p c fact other = .included ↔ territory domain_68710c08cc61_2 p c ∧
    fact domain_68710c08cc61_2.subject = .yes ∧ (domain_68710c08cc61_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68710c08cc61_2 p c fact other
example : check_68710c08cc61_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_68710c08cc61_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68710c08cc61_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_e77ecc27275b_2 : Domain := ⟨"山东省", "东营市", "的文明行为促进工作", false⟩
def check_e77ecc27275b_2 := route domain_e77ecc27275b_2
theorem rule_e77ecc27275b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e77ecc27275b_2 p c fact other = .included ↔ territory domain_e77ecc27275b_2 p c ∧
    fact domain_e77ecc27275b_2.subject = .yes ∧ (domain_e77ecc27275b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e77ecc27275b_2 p c fact other
example : check_e77ecc27275b_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_e77ecc27275b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e77ecc27275b_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文
第十六条　有下列情形之一，对海上交通安全有较大影响的，海事管理机构应当根据具体情况采取停航、限速或者划定交通管制区等相应交通管制措施并向社会公告：
（一）天气、海况恶劣；
（二）发生影响航行的海上险情或者海上交通事故；
（三）进行军事训练、演习或者其他相关活动；
（四）开展大型水上水下活动；
（五）特定海域通航密度接近饱和；
（六）其他对海上交通安全有较大影响的情形。
前款第一项采取交通管制措施的标准由海事管理机构制定并发布。
列举情形之一 · 「有下列情形之一，对海上交通安全有较大影响的，海事管理机构应当根据具体情况采取停航、限速或者划定交通管制区等相应交通管制措施并向社会公告：」
-/
def check_2e3bed6c48d0_16 := review .alternative 6
theorem rule_2e3bed6c48d0_16 (xs : List Item) :
    check_2e3bed6c48d0_16 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_2e3bed6c48d0_16 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_2e3bed6c48d0_16 (List.replicate 6 .no) = .clear := by decide
example : check_2e3bed6c48d0_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e3bed6c48d0_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文
第二条　本市行政区域内海岸带的规划、保护、利用与管理，适用本条例。
地域和事项 · 「本市行政区域内海岸带的规划、保护、利用与管理，适用本条例。」
-/
def domain_1613ce2759a8_2 : Domain := ⟨"山东省", "东营市", "海岸带的规划、保护、利用与管理", false⟩
def check_1613ce2759a8_2 := route domain_1613ce2759a8_2
theorem rule_1613ce2759a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1613ce2759a8_2 p c fact other = .included ↔ territory domain_1613ce2759a8_2 p c ∧
    fact domain_1613ce2759a8_2.subject = .yes ∧ (domain_1613ce2759a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1613ce2759a8_2 p c fact other
example : check_1613ce2759a8_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_1613ce2759a8_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1613ce2759a8_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文
第二条　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用以及相关监督管理活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用以及相关监督管理活动，适用本条例。」
-/
def domain_6c99f1471f73_2 : Domain := ⟨"山东省", "东营市", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用以及相关监督管理活动", false⟩
def check_6c99f1471f73_2 := route domain_6c99f1471f73_2
theorem rule_6c99f1471f73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c99f1471f73_2 p c fact other = .included ↔ territory domain_6c99f1471f73_2 p c ∧
    fact domain_6c99f1471f73_2.subject = .yes ∧ (domain_6c99f1471f73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c99f1471f73_2 p c fact other
example : check_6c99f1471f73_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_6c99f1471f73_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c99f1471f73_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文
第二十四条　生活垃圾分类处理单位应当遵守下列规定：
（一）按照国家相关标准规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等；
（二）配备符合要求的生活垃圾分类处理工作人员以及设施、设备，确保设施、设备正常运行；
（三）建立处理台账，记录每日接收、处理生活垃圾的种类、数量以及资源化利用产品销售流向等信息，并定期向县（区）生活垃圾分类管理主管部门报告；
（四）按照国家有关规定安装使用在线监测设备，并与所在地生态环境部门的监管系统联网，实时监测污染物的排放情况，将污染物排放数据实时向社会公开；
（五）生活垃圾处理单位发现收集、运输单位交付的生活垃圾不符合要求的，应当及时向县（区）生活垃圾分类管理主管部门报告；
（六）法律、法规关于生活垃圾分类处理的其他规定。
分项义务 · 「生活垃圾分类处理单位应当遵守下列规定：」
-/
def check_6c99f1471f73_24 := review .obligation 6
theorem rule_6c99f1471f73_24 (xs : List Item) :
    check_6c99f1471f73_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6c99f1471f73_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6c99f1471f73_24 (List.replicate 6 .yes) = .clear := by decide
example : check_6c99f1471f73_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_6c99f1471f73_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文
第二条　本市行政区域内社会治理网格化服务管理以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内社会治理网格化服务管理以及相关活动，适用本条例。」
-/
def domain_cec95c5852a0_2 : Domain := ⟨"山东省", "东营市", "社会治理网格化服务管理以及相关活动", false⟩
def check_cec95c5852a0_2 := route domain_cec95c5852a0_2
theorem rule_cec95c5852a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cec95c5852a0_2 p c fact other = .included ↔ territory domain_cec95c5852a0_2 p c ∧
    fact domain_cec95c5852a0_2.subject = .yes ∧ (domain_cec95c5852a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cec95c5852a0_2 p c fact other
example : check_cec95c5852a0_2 "山东省" "东营市" (fun _ => .yes) .no = .included := by decide
example : check_cec95c5852a0_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cec95c5852a0_2 "山东省" "东营市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
