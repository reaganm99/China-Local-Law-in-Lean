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

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第十六条　公安交管部门设置、施划道路内停车泊位，应当符合下列要求：
（一）保障道路交通有序畅通；
（二）保障行人和车辆通行安全；
（三）集约高效利用道路资源；
（四）按照标准施划道路停车泊位标志、标线；
（五）法律、法规其他规定。
分项义务 · 「公安交管部门设置、施划道路内停车泊位，应当符合下列要求：」
-/
def check_566527715ce2_16 := review .obligation 5
theorem rule_566527715ce2_16 (xs : List Item) :
    check_566527715ce2_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_566527715ce2_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_566527715ce2_16 (List.replicate 5 .yes) = .clear := by decide
example : check_566527715ce2_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_566527715ce2_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第三十二条　公共停车场、向社会提供停车服务的专用停车场的经营管理者，应当遵守下列规定：
（一）设置公示牌，明示泊位数量、收费标准、计费方式、监督及联系电话等信息；
（二）保持停车泊位标志标线规范清晰、地面平整、环境清洁卫生；
（三）保障车辆出入畅通，配置使用智能化停车管理系统，实时显示停车泊位信息，健全相关设施设备并及时维护；
（四）按照公布的标准收取费用，并提供合法有效凭据；
（五）在消防救援机构、城市管理及执法机构指导下，建立健全安防制度和措施，保障停放车辆安全；
（六）发生火警、盗窃、抢劫及场内交通事故等情况时，采取相应紧急措施并及时向有关部门报告；
（七）定期清点场内停放车辆，发现可疑车辆及时向公安机关报告；
（八）法律、法规的其他规定。
分项义务 · 「公共停车场、向社会提供停车服务的专用停车场的经营管理者，应当遵守下列规定：」
-/
def check_566527715ce2_32 := review .obligation 8
theorem rule_566527715ce2_32 (xs : List Item) :
    check_566527715ce2_32 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_566527715ce2_32 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_566527715ce2_32 (List.replicate 8 .yes) = .clear := by decide
example : check_566527715ce2_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_566527715ce2_32 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第三十四条　任何单位和个人不得实施下列行为：
（一）擅自设置、撤除公共停车场或者停车泊位；
（二）擅自设置地桩、地锁、锥筒、围栏立柱等障碍物占用公共停车泊位；
（三）没有经营资格违规收取停车费用；
（四）法律、法规规定的其他禁止行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_566527715ce2_34 := review .prohibition 4
theorem rule_566527715ce2_34 (xs : List Item) :
    check_566527715ce2_34 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_566527715ce2_34 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_566527715ce2_34 (List.replicate 4 .no) = .clear := by decide
example : check_566527715ce2_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_566527715ce2_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文
第二条　本条例适用于本市行政区域内的城乡容貌和环境卫生治理活动。
地域和事项 · 「本条例适用于本市行政区域内的城乡容貌和环境卫生治理活动。」
-/
def domain_0ed34c737008_2 : Domain := ⟨"宁夏回族自治区", "吴忠市", "的城乡容貌和环境卫生治理活动", false⟩
def check_0ed34c737008_2 := route domain_0ed34c737008_2
theorem rule_0ed34c737008_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ed34c737008_2 p c fact other = .included ↔ territory domain_0ed34c737008_2 p c ∧
    fact domain_0ed34c737008_2.subject = .yes ∧ (domain_0ed34c737008_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ed34c737008_2 p c fact other
example : check_0ed34c737008_2 "宁夏回族自治区" "吴忠市" (fun _ => .yes) .no = .included := by decide
example : check_0ed34c737008_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ed34c737008_2 "宁夏回族自治区" "吴忠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文
第二条　本市行政区域内的文明行为和文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为和文明行为促进工作，适用本条例。」
-/
def domain_04fb399c6b68_2 : Domain := ⟨"宁夏回族自治区", "吴忠市", "的文明行为和文明行为促进工作", false⟩
def check_04fb399c6b68_2 := route domain_04fb399c6b68_2
theorem rule_04fb399c6b68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04fb399c6b68_2 p c fact other = .included ↔ territory domain_04fb399c6b68_2 p c ∧
    fact domain_04fb399c6b68_2.subject = .yes ∧ (domain_04fb399c6b68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04fb399c6b68_2 p c fact other
example : check_04fb399c6b68_2 "宁夏回族自治区" "吴忠市" (fun _ => .yes) .no = .included := by decide
example : check_04fb399c6b68_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04fb399c6b68_2 "宁夏回族自治区" "吴忠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文
第二条　本市行政区域内极端天气应对工作，适用本条例。
本条例所称极端天气，是指由气象主管机构所属的气象台站发布，达到橙色以上预警信号的暴雨、暴雪、大风、沙尘暴、雷暴大风、霜冻，或者达到红色预警信号的寒潮、高温、雷电、冰雹、大雾等特殊天气。
地域和事项 · 「本市行政区域内极端天气应对工作，适用本条例。」
-/
def domain_bc29fc91a236_2 : Domain := ⟨"宁夏回族自治区", "吴忠市", "极端天气应对工作", false⟩
def check_bc29fc91a236_2 := route domain_bc29fc91a236_2
theorem rule_bc29fc91a236_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc29fc91a236_2 p c fact other = .included ↔ territory domain_bc29fc91a236_2 p c ∧
    fact domain_bc29fc91a236_2.subject = .yes ∧ (domain_bc29fc91a236_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc29fc91a236_2 p c fact other
example : check_bc29fc91a236_2 "宁夏回族自治区" "吴忠市" (fun _ => .yes) .no = .included := by decide
example : check_bc29fc91a236_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc29fc91a236_2 "宁夏回族自治区" "吴忠市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文
第十二条　海绵城市设施应当与主体工程同步设计、同步施工、同步验收、同步交付使用，相关参建单位应当遵守下列规定：
（一）建设单位在项目建设管理中执行海绵城市建设相关要求、技术标准和规范，不得降低海绵城市的建设标准和工程质量；
（二）设计单位在项目方案编制、初步设计和施工图设计中按照海绵城市建设内容和指标进行设计，施工图审查机构对建设项目的海绵城市专项设计与主体工程设计同步审查；
（三）施工单位按照工程设计图纸、施工技术标准和相关规范进行施工，使用符合海绵城市建设要求的相关建筑材料、建筑构配件和设备；
（四）监理单位依照法律、法规以及海绵城市有关技术标准和规范、设计文件、建设工程承包合同、工程监理合同等实施监理。
分项义务 · 「海绵城市设施应当与主体工程同步设计、同步施工、同步验收、同步交付使用，相关参建单位应当遵守下列规定：」
-/
def check_437c84a13893_12 := review .obligation 4
theorem rule_437c84a13893_12 (xs : List Item) :
    check_437c84a13893_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_437c84a13893_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_437c84a13893_12 (List.replicate 4 .yes) = .clear := by decide
example : check_437c84a13893_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_437c84a13893_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文
第十七条　海绵城市设施的运行维护责任人应当履行下列职责：
（一）建立健全海绵城市设施维护管理制度和操作规程，配备专人管理；
（二）对运行维护人员开展教育和培训，完善应急措施；
（三）对海绵城市设施进行登记，开展日常巡查和维护，保障海绵城市设施正常运行，并对隐蔽工程和存在安全风险的海绵城市设施进行标识；
（四）遇有暴雨、暴雪、大风等极端天气，对海绵城市设施和警示标识进行巡查和维护，落实安全生产措施；
（五）法律、法规规定的其他职责。
分项义务 · 「海绵城市设施的运行维护责任人应当履行下列职责：」
-/
def check_437c84a13893_17 := review .obligation 5
theorem rule_437c84a13893_17 (xs : List Item) :
    check_437c84a13893_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_437c84a13893_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_437c84a13893_17 (List.replicate 5 .yes) = .clear := by decide
example : check_437c84a13893_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_437c84a13893_17 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
