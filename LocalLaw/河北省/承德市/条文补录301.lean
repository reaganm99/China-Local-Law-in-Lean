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

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文
第二条　本市行政区域内的乡村旅游资源保护与开发、基础和服务设施建设、产业发展、监督管理等活动，适用本条例。
本条例所称乡村旅游，是指利用乡村自然资源和人文资源、乡村产业，依托村镇、山水、林草、田园风光、非遗工坊等特色载体开展的游览、度假、休闲、康养、研学、体验等活动。
地域和事项 · 「本市行政区域内的乡村旅游资源保护与开发、基础和服务设施建设、产业发展、监督管理等活动，适用本条例。」
-/
def domain_3a90b009dca9_2 : Domain := ⟨"河北省", "承德市", "的乡村旅游资源保护与开发、基础和服务设施建设、产业发展、监督管理等活动", false⟩
def check_3a90b009dca9_2 := route domain_3a90b009dca9_2
theorem rule_3a90b009dca9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a90b009dca9_2 p c fact other = .included ↔ territory domain_3a90b009dca9_2 p c ∧
    fact domain_3a90b009dca9_2.subject = .yes ∧ (domain_3a90b009dca9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a90b009dca9_2 p c fact other
example : check_3a90b009dca9_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_3a90b009dca9_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a90b009dca9_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文
第二条　本条例适用于本市行政区域内的土壤污染防治及其相关活动。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「本条例适用于本市行政区域内的土壤污染防治及其相关活动。」
-/
def domain_4d5eaad957ba_2 : Domain := ⟨"河北省", "承德市", "的土壤污染防治及其相关活动", false⟩
def check_4d5eaad957ba_2 := route domain_4d5eaad957ba_2
theorem rule_4d5eaad957ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d5eaad957ba_2 p c fact other = .included ↔ territory domain_4d5eaad957ba_2 p c ∧
    fact domain_4d5eaad957ba_2.subject = .yes ∧ (domain_4d5eaad957ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d5eaad957ba_2 p c fact other
example : check_4d5eaad957ba_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_4d5eaad957ba_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d5eaad957ba_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文
第十二条　土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向所在地生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，及时开展隐患排查，发现土壤污染隐患并采取措施消除或者降低污染隐患，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，按照相关技术规范要求开展土壤、地下水环境监测，并将监测数据报所在地生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送生态环境主管部门。
前款规定的义务应当在排污许可证中载明，并纳入排污许可证年度执行报告。
生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时开展调查。市人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边土壤、地下水进行监测。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_4d5eaad957ba_12 := review .obligation 4
theorem rule_4d5eaad957ba_12 (xs : List Item) :
    check_4d5eaad957ba_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4d5eaad957ba_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4d5eaad957ba_12 (List.replicate 4 .yes) = .clear := by decide
example : check_4d5eaad957ba_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_4d5eaad957ba_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文
第二十四条　建设用地土壤污染状况初步调查报告评审应当符合下列程序：
（一）用地单位或土地使用权人委托调查单位开展调查后，应当向地块所在地县级生态环境主管部门提交申请材料；
（二）县级生态环境主管部门应当会同同级自然资源和规划主管部门及时完成形式审查；
（三）市生态环境主管部门会同市自然资源和规划主管部门组织专家评审；
（四）评审结论应当及时告知申请人。未通过评审的，应当书面说明理由及整改要求。
分项义务 · 「建设用地土壤污染状况初步调查报告评审应当符合下列程序：」
-/
def check_4d5eaad957ba_24 := review .obligation 4
theorem rule_4d5eaad957ba_24 (xs : List Item) :
    check_4d5eaad957ba_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4d5eaad957ba_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4d5eaad957ba_24 (List.replicate 4 .yes) = .clear := by decide
example : check_4d5eaad957ba_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_4d5eaad957ba_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文
第二条　本市行政区域内的基层矛盾纠纷排查化解工作，适用本条例。
本条例所称的基层矛盾纠纷排查化解，是指在市、县级人民政府及主管机关的领导支持下，发挥乡镇人民政府、街道办事处、村民委员会、居民委员会等主体作用，依法采取和解、调解、行政裁决、行政复议、仲裁、诉讼等多种途径，解决矛盾纠纷的活动。
地域和事项 · 「本市行政区域内的基层矛盾纠纷排查化解工作，适用本条例。」
-/
def domain_c6a337a87b6d_2 : Domain := ⟨"河北省", "承德市", "的基层矛盾纠纷排查化解工作", false⟩
def check_c6a337a87b6d_2 := route domain_c6a337a87b6d_2
theorem rule_c6a337a87b6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6a337a87b6d_2 p c fact other = .included ↔ territory domain_c6a337a87b6d_2 p c ∧
    fact domain_c6a337a87b6d_2.subject = .yes ∧ (domain_c6a337a87b6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6a337a87b6d_2 p c fact other
example : check_c6a337a87b6d_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_c6a337a87b6d_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6a337a87b6d_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文
第三十条　网格员应当履行下列职责：
（一）宣传党的方针政策、法律法规以及村规民约、居民公约，弘扬社会主义核心价值观，倡导社会文明风尚；
（二）通过走访巡查等方式，了解收集社情民意，反映群众诉求；
（三）排查、上报网格内各类矛盾纠纷信息，并协助有关部门和组织做好矛盾纠纷预防排查和化解工作；
（四）排查走访网格内弱势群体和特殊人群，并协同相关部门和组织开展心理疏导、救助和帮扶；
（五）其他应当承担的管理服务事项。
分项义务 · 「网格员应当履行下列职责：」
-/
def check_c6a337a87b6d_30 := review .obligation 5
theorem rule_c6a337a87b6d_30 (xs : List Item) :
    check_c6a337a87b6d_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c6a337a87b6d_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c6a337a87b6d_30 (List.replicate 5 .yes) = .clear := by decide
example : check_c6a337a87b6d_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_c6a337a87b6d_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_6aecc2db863b_2 : Domain := ⟨"河北省", "承德市", "的大气污染防治及其监督管理活动", false⟩
def check_6aecc2db863b_2 := route domain_6aecc2db863b_2
theorem rule_6aecc2db863b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6aecc2db863b_2 p c fact other = .included ↔ territory domain_6aecc2db863b_2 p c ∧
    fact domain_6aecc2db863b_2.subject = .yes ∧ (domain_6aecc2db863b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6aecc2db863b_2 p c fact other
example : check_6aecc2db863b_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_6aecc2db863b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6aecc2db863b_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文
第二条　本条例适用于本市行政区域内的居家养老服务工作及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的居家养老服务工作及其相关活动。」
-/
def domain_20d0fb88607a_2 : Domain := ⟨"河北省", "承德市", "的居家养老服务工作及其相关活动", false⟩
def check_20d0fb88607a_2 := route domain_20d0fb88607a_2
theorem rule_20d0fb88607a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20d0fb88607a_2 p c fact other = .included ↔ territory domain_20d0fb88607a_2 p c ∧
    fact domain_20d0fb88607a_2.subject = .yes ∧ (domain_20d0fb88607a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20d0fb88607a_2 p c fact other
example : check_20d0fb88607a_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_20d0fb88607a_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20d0fb88607a_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文
第二条　本市行政区域内工业遗产的普查、认定、保护、利用及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内工业遗产的普查、认定、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_0e2179c0ff4c_2 : Domain := ⟨"河北省", "承德市", "工业遗产的普查、认定、保护、利用及其监督管理活动", false⟩
def check_0e2179c0ff4c_2 := route domain_0e2179c0ff4c_2
theorem rule_0e2179c0ff4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e2179c0ff4c_2 p c fact other = .included ↔ territory domain_0e2179c0ff4c_2 p c ∧
    fact domain_0e2179c0ff4c_2.subject = .yes ∧ (domain_0e2179c0ff4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e2179c0ff4c_2 p c fact other
example : check_0e2179c0ff4c_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_0e2179c0ff4c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e2179c0ff4c_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第十七条　经营快递业务的企业及其从业人员不得实施下列行为：
（一）收寄禁止寄递物品，或者未按规定收寄限制寄递的物品；
（二）相互串通操纵市场价格，收取未予标明的费用，损害其他经营快递业务的企业或者快递用户的合法权益；
（三）冒用其他企业名称、企业商标标识和商品标识，扰乱市场经营秩序；
（四）隐瞒、虚构寄递流程信息；虚构快递物品的名称、数量、重量信息；虚构快递服务费金额信息；
（五）出售、泄露或者非法提供快递服务过程中知悉的用户信息；
（六）法律、法规以及国家规定禁止的其他行为。
分项禁止 · 「经营快递业务的企业及其从业人员不得实施下列行为：」
-/
def check_ac6330a8d3fd_17 := review .prohibition 6
theorem rule_ac6330a8d3fd_17 (xs : List Item) :
    check_ac6330a8d3fd_17 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_ac6330a8d3fd_17 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_ac6330a8d3fd_17 (List.replicate 6 .no) = .clear := by decide
example : check_ac6330a8d3fd_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_ac6330a8d3fd_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_f63ef00251ed_2 : Domain := ⟨"河北省", "承德市", "的文明行为促进工作", false⟩
def check_f63ef00251ed_2 := route domain_f63ef00251ed_2
theorem rule_f63ef00251ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f63ef00251ed_2 p c fact other = .included ↔ territory domain_f63ef00251ed_2 p c ∧
    fact domain_f63ef00251ed_2.subject = .yes ∧ (domain_f63ef00251ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f63ef00251ed_2 p c fact other
example : check_f63ef00251ed_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_f63ef00251ed_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f63ef00251ed_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第二条　本市行政区域内的旅游活动以及旅游经营服务、旅游资源保护利用、旅游市场监督管理，适用本条例。
地域和事项 · 「本市行政区域内的旅游活动以及旅游经营服务、旅游资源保护利用、旅游市场监督管理，适用本条例。」
-/
def domain_6c421be4ed2c_2 : Domain := ⟨"河北省", "承德市", "的旅游活动以及旅游经营服务、旅游资源保护利用、旅游市场监督管理", false⟩
def check_6c421be4ed2c_2 := route domain_6c421be4ed2c_2
theorem rule_6c421be4ed2c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c421be4ed2c_2 p c fact other = .included ↔ territory domain_6c421be4ed2c_2 p c ∧
    fact domain_6c421be4ed2c_2.subject = .yes ∧ (domain_6c421be4ed2c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c421be4ed2c_2 p c fact other
example : check_6c421be4ed2c_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_6c421be4ed2c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c421be4ed2c_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第五条　市、县（市、区）人民政府旅游主管部门应当依法履行下列职责：
（一）贯彻执行党、国家和省市旅游工作方针政策和法律法规，统筹协调旅游市场综合监督管理工作，制定全市旅游产业发展规划并组织实施，指导、促进旅游市场安全有序发展，负责全市旅游资源普查、规划、开发和保护工作；
（二）指导全市旅游市场发展，对旅游市场经营进行行业监管，制定旅游市场开发营销战略并组织实施，指导、推进全域旅游；
（三）指导和监管全市旅游重点基础设施建设，组织承德市旅游整体形象推广，促进旅游产业对外合作和国际推广；
（四）指导、推进全市旅游和文化科技创新发展，推进旅游行业信息化、标准化建设，组织拟定全市旅游市场经营场所、设施、服务、产品等标准并监督实施；
（五）负责组织查处旅游市场违法行为，维护市场秩序；
（六）负责全市旅游和文化行业诚信体系建设工作，推进旅游行业信用体系建设；
（七）负责指导旅游服务质量提升和经济运行监测、假日旅游市场综合协调和监督管理工作；
（八）指导、监管全市旅游行业领域安全生产工作，依法发布旅游安全信息，制定旅游安全标准并组织实施；
（九）法律、法规规定的其他职责。
市、县（市、区）人民政府其他有关主管部门应当按照各自职责，共同做好旅游业发展和旅游监督管理的相关工作。
分项义务 · 「市、县（市、区）人民政府旅游主管部门应当依法履行下列职责：」
-/
def check_6c421be4ed2c_5 := review .obligation 9
theorem rule_6c421be4ed2c_5 (xs : List Item) :
    check_6c421be4ed2c_5 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6c421be4ed2c_5 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6c421be4ed2c_5 (List.replicate 9 .yes) = .clear := by decide
example : check_6c421be4ed2c_5 (List.replicate 9 .unknown) = .pending := by decide
example : check_6c421be4ed2c_5 (List.replicate 8 .no) = .wrongCount := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第十六条　导游为旅游者提供服务必须接受旅行社委派，不得私自承揽导游业务，并在进行导游活动中应当履行下列职责：
（一）佩戴导游证，开启导游执业应用软件；
（二）在团队旅游中携带电子旅游行程单；
（三）按规定随团活动，自由活动时间或有其他正当理由除外；
（四）向旅游者告知旅游文明行为规范以及安全注意事项；
（五）不得向旅游者兜售物品或者购买旅游者的物品，不得以明示或者暗示的方式向旅游者索要小费；
（六）法律、法规规定的其他职责。
分项义务 · 「导游为旅游者提供服务必须接受旅行社委派，不得私自承揽导游业务，并在进行导游活动中应当履行下列职责：」
-/
def check_6c421be4ed2c_16 := review .obligation 6
theorem rule_6c421be4ed2c_16 (xs : List Item) :
    check_6c421be4ed2c_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6c421be4ed2c_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6c421be4ed2c_16 (List.replicate 6 .yes) = .clear := by decide
example : check_6c421be4ed2c_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_6c421be4ed2c_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第二十八条　停车场经营者应当遵守下列规定：
（一）设置车辆停放信息公示牌、停车场标志牌等设施，在显著位置公示停车事项包括免费停车时间等内容；
（二）做好停车场环境卫生管理和设施养护工作，确保环境整洁、无扬尘污染，路面、人行道、路缘石完好无损，各项设施齐备齐全以及正常使用；
（三）配备具备相应知识、技能的管理人员，配置统一着装、服务标识，对进出车辆的外观进行查验和登记，指挥车辆有序进出和统一朝向停放，协助疏导停车场出入口的交通，维护停车场内停车秩序；
（四）在停车场内施划停车泊位线，设置出入口标志、行驶导向标志、弯道安全照视镜、坡（通）道防滑线；
（五）按照公示的收费标准收费，提供电子支付服务，向停车人出具合法票据；
（六）履行对停放车辆的保管义务，依法承担相应责任；
（七）法律法规规定的其他义务。
分项义务 · 「停车场经营者应当遵守下列规定：」
-/
def check_7715a93d7ca0_28 := review .obligation 7
theorem rule_7715a93d7ca0_28 (xs : List Item) :
    check_7715a93d7ca0_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7715a93d7ca0_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7715a93d7ca0_28 (List.replicate 7 .yes) = .clear := by decide
example : check_7715a93d7ca0_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_7715a93d7ca0_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第二十九条　机动车驾驶人停车应当遵守下列规定：
（一）遵守停车场管理制度，服从管理人员的指挥，有序停放车辆；
（二）按照明码标价公示牌标示的价格交纳停车费；
（三）在划定的停车泊位或者准许停放的地点停放车辆，爱护和正确使用停车设施、设备；
（四）不得停放装有易燃、易爆、有毒、有害等危险物品的车辆；
（五）法律法规规定的其他义务。
分项义务 · 「机动车驾驶人停车应当遵守下列规定：」
-/
def check_7715a93d7ca0_29 := review .obligation 5
theorem rule_7715a93d7ca0_29 (xs : List Item) :
    check_7715a93d7ca0_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7715a93d7ca0_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7715a93d7ca0_29 (List.replicate 5 .yes) = .clear := by decide
example : check_7715a93d7ca0_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_7715a93d7ca0_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第三十二条　有下列情形之一的，应当按照有关收费标准免收机动车停放服务费：
（一）进入政府投资建设的机场、码头、车站、公交枢纽站等公益性停车场所的车辆；
（二）进入国家机关、事业单位、社会团体等办公场所配建、内设停车场办理事务的车辆；
（三）军车、警车、消防车、救护车、工程救险车、邮政快递车、环卫车、市政设施维护维修车、殡葬车等；
（四）残疾人随身必备的专用车辆；
（五）根据法律、法规规定，其他应当免收车辆停放服务费的车辆。
鼓励具备免费停放机动车条件的大型商场、超市提供免费停车服务。
列举情形之一 · 「有下列情形之一的，应当按照有关收费标准免收机动车停放服务费：」
-/
def check_7715a93d7ca0_32 := review .alternative 5
theorem rule_7715a93d7ca0_32 (xs : List Item) :
    check_7715a93d7ca0_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7715a93d7ca0_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7715a93d7ca0_32 (List.replicate 5 .no) = .clear := by decide
example : check_7715a93d7ca0_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_7715a93d7ca0_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文
第二条　在本市行政区域内实施林长制、河湖长制，适用本条例。
地域和事项 · 「在本市行政区域内实施林长制、河湖长制，适用本条例。」
-/
def domain_b1d9a93b99b6_2 : Domain := ⟨"河北省", "承德市", "实施林长制、河湖长制", false⟩
def check_b1d9a93b99b6_2 := route domain_b1d9a93b99b6_2
theorem rule_b1d9a93b99b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1d9a93b99b6_2 p c fact other = .included ↔ territory domain_b1d9a93b99b6_2 p c ∧
    fact domain_b1d9a93b99b6_2.subject = .yes ∧ (domain_b1d9a93b99b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1d9a93b99b6_2 p c fact other
example : check_b1d9a93b99b6_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_b1d9a93b99b6_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1d9a93b99b6_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文
第十七条　市、县级人民政府应当设立林长制、河湖长制工作机构。设立的工作机构应当履行下列职责：
（一）负责实施林长制、河湖长制工作的组织协调、监督指导、检查考核等具体工作；
（二）负责组织制定实施林长制、河湖长制工作计划、完善工作机制；
（三）落实总林长、总河湖长交办事项及投诉举报事项的分办、交办、督办工作；
（四）组织建立林长制、河湖长制信息管理系统；
（五）负责协助林长、河湖长协调处理跨行政区域林草、河湖管理保护工作；
（六）其他有关事项。
乡镇人民政府、街道办事处应当明确承担林长制、河湖长制工作的机构和人员。
分项义务 · 「设立的工作机构应当履行下列职责：」
-/
def check_b1d9a93b99b6_17 := review .obligation 6
theorem rule_b1d9a93b99b6_17 (xs : List Item) :
    check_b1d9a93b99b6_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b1d9a93b99b6_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b1d9a93b99b6_17 (List.replicate 6 .yes) = .clear := by decide
example : check_b1d9a93b99b6_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_b1d9a93b99b6_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文
第十一条　城市市区环境卫生应当符合下列标准：
（一）城市主次干道和街巷路面平整干净，照明完善；
（二）生活垃圾分类和收集容器配置齐全、布局合理，收集运输体系完善，做到生活垃圾日产日清、分类处置；
（三）公共厕所设置规范、布局合理、清洁卫生设施设备完好；
（四）河湖水面、城市绿地定时养护清理，保持洁净美观；
（五）商场、超市、集贸市场等场所卫生管理制度健全规范，环卫设施齐全，配备与经营规模相适应的卫生管理和保洁人员；
（六）建筑工地符合国家卫生和环保标准，在建、待建工地管理到位、围挡规范，防尘设施设备符合要求；
（七）单位、居民小区的公共区域保持干净整洁；
（八）国家、省规定的其他城市卫生环境要求。
分项义务 · 「城市市区环境卫生应当符合下列标准：」
-/
def check_aab4eb1745e5_11 := review .obligation 8
theorem rule_aab4eb1745e5_11 (xs : List Item) :
    check_aab4eb1745e5_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_aab4eb1745e5_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_aab4eb1745e5_11 (List.replicate 8 .yes) = .clear := by decide
example : check_aab4eb1745e5_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_aab4eb1745e5_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文
第十二条　农村环境卫生应当符合下列标准：
（一）道路平整，环境整洁，无明显坑洼积水，无垃圾死角；
（二）墙壁、门面、电线杆、树木无乱贴乱画；
（三）庭院内外卫生清洁，物品堆放整齐，无侵占街道现象；
（四）河道、水塘、水沟等水体洁净；
（五）使用无害化卫生厕所；
（六）畜禽实行圈养，无散养畜禽，规模化畜禽养殖场（小区）应当远离村庄和人群聚集地；
（七）建立和落实村庄卫生保洁制度；
（八）国家、省规定的其他农村环境卫生要求。
分项义务 · 「农村环境卫生应当符合下列标准：」
-/
def check_aab4eb1745e5_12 := review .obligation 8
theorem rule_aab4eb1745e5_12 (xs : List Item) :
    check_aab4eb1745e5_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_aab4eb1745e5_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_aab4eb1745e5_12 (List.replicate 8 .yes) = .clear := by decide
example : check_aab4eb1745e5_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_aab4eb1745e5_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文
第二条　本市行政区域内促进社会信用体系建设，以及信用信息的管理和应用，社会信用主体权益保护等相关活动，适用本条例。
地域和事项 · 「本市行政区域内促进社会信用体系建设，以及信用信息的管理和应用，社会信用主体权益保护等相关活动，适用本条例。」
-/
def domain_c9bfc578c8ab_2 : Domain := ⟨"河北省", "承德市", "促进社会信用体系建设，以及信用信息的管理和应用，社会信用主体权益保护等相关活动", false⟩
def check_c9bfc578c8ab_2 := route domain_c9bfc578c8ab_2
theorem rule_c9bfc578c8ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9bfc578c8ab_2 p c fact other = .included ↔ territory domain_c9bfc578c8ab_2 p c ∧
    fact domain_c9bfc578c8ab_2.subject = .yes ∧ (domain_c9bfc578c8ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9bfc578c8ab_2 p c fact other
example : check_c9bfc578c8ab_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_c9bfc578c8ab_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9bfc578c8ab_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文
第三十二条　社会信用主管部门、信用信息提供单位及其工作人员，不得实施下列行为：
（一）违法归集信用信息；
（二）违法获取和出售信用信息；
（三）篡改、虚构、泄露信用信息；
（四）侵害社会信用主体合法权益的其他行为。
分项禁止 · 「社会信用主管部门、信用信息提供单位及其工作人员，不得实施下列行为：」
-/
def check_c9bfc578c8ab_32 := review .prohibition 4
theorem rule_c9bfc578c8ab_32 (xs : List Item) :
    check_c9bfc578c8ab_32 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c9bfc578c8ab_32 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c9bfc578c8ab_32 (List.replicate 4 .no) = .clear := by decide
example : check_c9bfc578c8ab_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_c9bfc578c8ab_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文
第二条　本条例适用于本市行政区域内的节约用水及其监督管理活动。
本条例所称节约用水（以下简称节水），是指通过统筹生产、生活、生态用水，加强用水管理、转变用水方式，采取技术上可行、经济上合理的措施，降低水资源消耗、减少水资源损失、防止水资源浪费，合理、有效利用水资源的活动。
地域和事项 · 「本条例适用于本市行政区域内的节约用水及其监督管理活动。」
-/
def domain_3a026e843f07_2 : Domain := ⟨"河北省", "承德市", "的节约用水及其监督管理活动", false⟩
def check_3a026e843f07_2 := route domain_3a026e843f07_2
theorem rule_3a026e843f07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a026e843f07_2 p c fact other = .included ↔ territory domain_3a026e843f07_2 p c ∧
    fact domain_3a026e843f07_2.subject = .yes ∧ (domain_3a026e843f07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a026e843f07_2 p c fact other
example : check_3a026e843f07_2 "河北省" "承德市" (fun _ => .yes) .no = .included := by decide
example : check_3a026e843f07_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a026e843f07_2 "河北省" "承德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文
第九条　市、县级人民政府应当建立非物质文化遗产保护与利用联席会议制度，统筹协调非物质文化遗产保护与利用工作。部门联席会议履行下列职责：
（一）研究制定保护与利用措施；
（二）协调解决保护与利用中的突出问题；
（三）指导、督促、检查相关部门非物质文化遗产保护和管理工作；
（四）其他需要协调解决的重要事项。
部门联席会议的日常工作由旅游和文化主管部门负责。
分项义务 · 「部门联席会议履行下列职责：」
-/
def check_e1996166b936_9 := review .obligation 4
theorem rule_e1996166b936_9 (xs : List Item) :
    check_e1996166b936_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e1996166b936_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e1996166b936_9 (List.replicate 4 .yes) = .clear := by decide
example : check_e1996166b936_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_e1996166b936_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文
第十九条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合旅游和文化主管部门及其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
非物质文化遗产代表性项目的代表性传承人无正当理由不履行前款规定义务的，旅游和文化主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人；丧失传承能力的，旅游和文化主管部门可以重新认定该项目的代表性传承人。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_e1996166b936_19 := review .obligation 4
theorem rule_e1996166b936_19 (xs : List Item) :
    check_e1996166b936_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e1996166b936_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e1996166b936_19 (List.replicate 4 .yes) = .clear := by decide
example : check_e1996166b936_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_e1996166b936_19 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
