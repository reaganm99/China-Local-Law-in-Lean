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

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文
第八条　省人民政府设立自贸试验区议事协调机构，研究制定推进自贸试验区建设战略，把握创新试验方向，推动相关部门落实各项试验任务，协调解决发展过程中遇到的重大问题。
省自贸试验区议事协调机构下设办事机构，承担省自贸试验区议事协调机构的日常工作，履行下列职责：
（一）负责贯彻执行和指导实施国家有关自贸试验区建设的方针、政策；
（二）制定推进工作措施，协调推进自贸试验区综合改革、投资、贸易、金融、人才等各项改革试点任务的落实；
（三）总结评估自贸试验区形成的改革创新经验，提出可复制可推广创新成果建议；
（四）协调研究和解决自贸试验区改革创新中的难点和问题；
（五）调度、监督、检查、考核片区试验工作进展情况。
分项义务 · 「省自贸试验区议事协调机构下设办事机构，承担省自贸试验区议事协调机构的日常工作，履行下列职责：」
-/
def check_717d784f77f3_8 := review .obligation 5
theorem rule_717d784f77f3_8 (xs : List Item) :
    check_717d784f77f3_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_717d784f77f3_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_717d784f77f3_8 (List.replicate 5 .yes) = .clear := by decide
example : check_717d784f77f3_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_717d784f77f3_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文
第二条　本条例适用于本省行政区域内的专利工作及相关活动。
地域和事项 · 「本条例适用于本省行政区域内的专利工作及相关活动。」
-/
def domain_c68baed0e66b_2 : Domain := ⟨"辽宁省", "", "的专利工作及相关活动", false⟩
def check_c68baed0e66b_2 := route domain_c68baed0e66b_2
theorem rule_c68baed0e66b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c68baed0e66b_2 p c fact other = .included ↔ territory domain_c68baed0e66b_2 p c ∧
    fact domain_c68baed0e66b_2.subject = .yes ∧ (domain_c68baed0e66b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c68baed0e66b_2 p c fact other
example : check_c68baed0e66b_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_c68baed0e66b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c68baed0e66b_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文
第三十一条　有下列情形之一的，应当按照有关规定进行专利权资产评估：
（一）以专利权作价出资，成立公司的；
（二）以专利权质押，市场没有参照价格，质权人要求评估的；
（三）行政单位拍卖、转让、置换专利权的；
（四）国有事业单位改制、合并、分立、清算、投资、转让、置换、拍卖涉及专利权的；
（五）国有企业改制、上市、合并、分立、清算、投资、转让、置换、拍卖、偿还债务涉及专利权的；
（六）国有企业与非国有企业间收购、置换或者接受出资涉及专利权的；
（七）国有企业许可外国公司、企业、其他经济组织或者个人使用专利权，市场没有参照价格的；
（八）其他依法需要进行专利权资产评估的。
财政、国有资产监管等有关行政部门应当会同专利管理部门指导、监督专利权资产评估。
列举情形之一 · 「有下列情形之一的，应当按照有关规定进行专利权资产评估：」
-/
def check_c68baed0e66b_31 := review .alternative 8
theorem rule_c68baed0e66b_31 (xs : List Item) :
    check_c68baed0e66b_31 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_c68baed0e66b_31 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_c68baed0e66b_31 (List.replicate 8 .no) = .clear := by decide
example : check_c68baed0e66b_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_c68baed0e66b_31 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文
第三条　在本省行政区域内从事东水济辽工程（以下简称工程）保护、运行管理、水量调配、监督保障等相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事东水济辽工程（以下简称工程）保护、运行管理、水量调配、监督保障等相关活动，适用本条例。」
-/
def domain_16a55e2d1ea0_3 : Domain := ⟨"辽宁省", "", "从事东水济辽工程（以下简称工程）保护、运行管理、水量调配、监督保障等相关活动", false⟩
def check_16a55e2d1ea0_3 := route domain_16a55e2d1ea0_3
theorem rule_16a55e2d1ea0_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16a55e2d1ea0_3 p c fact other = .included ↔ territory domain_16a55e2d1ea0_3 p c ∧
    fact domain_16a55e2d1ea0_3.subject = .yes ∧ (domain_16a55e2d1ea0_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_16a55e2d1ea0_3 p c fact other
example : check_16a55e2d1ea0_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_16a55e2d1ea0_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16a55e2d1ea0_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文
第二条　本省行政区域内从事中医药相关活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内从事中医药相关活动及其监督管理，适用本条例。」
-/
def domain_83c1cf6cfbdb_2 : Domain := ⟨"辽宁省", "", "从事中医药相关活动及其监督管理", false⟩
def check_83c1cf6cfbdb_2 := route domain_83c1cf6cfbdb_2
theorem rule_83c1cf6cfbdb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83c1cf6cfbdb_2 p c fact other = .included ↔ territory domain_83c1cf6cfbdb_2 p c ∧
    fact domain_83c1cf6cfbdb_2.subject = .yes ∧ (domain_83c1cf6cfbdb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83c1cf6cfbdb_2 p c fact other
example : check_83c1cf6cfbdb_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_83c1cf6cfbdb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83c1cf6cfbdb_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文
第二条　本条例适用于本省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动。
地域和事项 · 「本条例适用于本省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动。」
-/
def domain_eb0bbe4c8b6d_2 : Domain := ⟨"辽宁省", "", "全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", false⟩
def check_eb0bbe4c8b6d_2 := route domain_eb0bbe4c8b6d_2
theorem rule_eb0bbe4c8b6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb0bbe4c8b6d_2 p c fact other = .included ↔ territory domain_eb0bbe4c8b6d_2 p c ∧
    fact domain_eb0bbe4c8b6d_2.subject = .yes ∧ (domain_eb0bbe4c8b6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb0bbe4c8b6d_2 p c fact other
example : check_eb0bbe4c8b6d_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb0bbe4c8b6d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb0bbe4c8b6d_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第二条　在本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务，适用本条例。
地域和事项 · 「在本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务，适用本条例。」
-/
def domain_7dddee3249dd_2 : Domain := ⟨"辽宁省", "", "通过人力资源市场求职、招聘和开展人力资源服务", false⟩
def check_7dddee3249dd_2 := route domain_7dddee3249dd_2
theorem rule_7dddee3249dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7dddee3249dd_2 p c fact other = .included ↔ territory domain_7dddee3249dd_2 p c ∧
    fact domain_7dddee3249dd_2.subject = .yes ∧ (domain_7dddee3249dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7dddee3249dd_2 p c fact other
example : check_7dddee3249dd_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_7dddee3249dd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7dddee3249dd_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第八十七条　有下列情形之一的，省人民代表大会常务委员会应当组织对地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院明确要求进行清理的；
（二）全国人民代表大会及其常务委员会、国务院制定、修改或者废止法律、行政法规后，地方性法规与其不一致的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他需要进行清理的情形。
对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
列举情形之一 · 「有下列情形之一的，省人民代表大会常务委员会应当组织对地方性法规进行清理：」
-/
def check_98337048664b_87 := review .alternative 5
theorem rule_98337048664b_87 (xs : List Item) :
    check_98337048664b_87 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_98337048664b_87 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_98337048664b_87 (List.replicate 5 .no) = .clear := by decide
example : check_98337048664b_87 (List.replicate 5 .unknown) = .pending := by decide
example : check_98337048664b_87 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文
第三条　本条例适用于本省行政区域内价格监督检查活动。
地域和事项 · 「本条例适用于本省行政区域内价格监督检查活动。」
-/
def domain_74eb9f6ab263_3 : Domain := ⟨"辽宁省", "", "价格监督检查活动", false⟩
def check_74eb9f6ab263_3 := route domain_74eb9f6ab263_3
theorem rule_74eb9f6ab263_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74eb9f6ab263_3 p c fact other = .included ↔ territory domain_74eb9f6ab263_3 p c ∧
    fact domain_74eb9f6ab263_3.subject = .yes ∧ (domain_74eb9f6ab263_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_74eb9f6ab263_3 p c fact other
example : check_74eb9f6ab263_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_74eb9f6ab263_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74eb9f6ab263_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文
第二条　本省行政区域内企业民主管理活动，适用本条例。
地域和事项 · 「本省行政区域内企业民主管理活动，适用本条例。」
-/
def domain_4b53a8c74d37_2 : Domain := ⟨"辽宁省", "", "企业民主管理活动", false⟩
def check_4b53a8c74d37_2 := route domain_4b53a8c74d37_2
theorem rule_4b53a8c74d37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b53a8c74d37_2 p c fact other = .included ↔ territory domain_4b53a8c74d37_2 p c ∧
    fact domain_4b53a8c74d37_2.subject = .yes ∧ (domain_4b53a8c74d37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b53a8c74d37_2 p c fact other
example : check_4b53a8c74d37_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b53a8c74d37_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b53a8c74d37_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文
第四十四条　各级机关和有关部门及其工作人员不得有下列行为：
（一）干预工程建设、采购或者对合作者的自由选择；
（二）滥用权力袒护有关市场主体进行不正当竞争；
（三）借用企业资金，占用依法应当划拨给企业的拨款以及依法应当退还企业的税金、收费、政府性基金和补助资金等；
（四）强制或者变相强制企业参加各类社会团体，缴纳会费、活动经费及其他费用；
（五）未遵守国家和省有关规定，强制对企业进行评比、达标、升级、评优以及鉴定、考试等活动；
（六）要求企业接受有偿宣传，征订报刊、图书、音像资料；
（七）强制企业购买指定商品，接受指定服务，向企业索要产品或者强行低价购买产品；
（八）要求企业接受法律、法规规定之外的培训；
（九）限制或者变相限制符合准入条件的企业参与招投标采购活动；
（十）要求企业无偿或者廉价提供劳务以及无偿占用企业财物；
（十一）将行政管理职能转化为有偿服务；
（十二）侵害企业知识产权，或者未经企业允许，公开涉及企业商业秘密的信息；
（十三）强制或者变相强制企业为其他经济组织的金融借款提供信用担保，或者以企业名义借款给其他经济组织使用；
（十四）强制或者变相强制企业在接受有关专项性、阶段性监督检查时暂停法律、法规许可的正常生产经营活动；
（十五）向企业摊派、索要赞助以及强制企业捐赠捐献、参加商业保险；
（十六）其他侵害企业合法权益的行为。
分项禁止 · 「各级机关和有关部门及其工作人员不得有下列行为：」
-/
def check_40647c718fb4_44 := review .prohibition 16
theorem rule_40647c718fb4_44 (xs : List Item) :
    check_40647c718fb4_44 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_40647c718fb4_44 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_40647c718fb4_44 (List.replicate 16 .no) = .clear := by decide
example : check_40647c718fb4_44 (List.replicate 16 .unknown) = .pending := by decide
example : check_40647c718fb4_44 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第三条　省、设区的市（以下简称市）、县（含县级市、区，下同）人民政府财政部门（以下简称财政部门）负责管理本行政区域内的会计工作。
县以上财政部门在管理会计工作中依法履行下列职责：
（一）组织实施会计法律、法规和国家统一的会计制度，制定会计工作管理制度，监督指导单位执行会计制度；
（二）组织会计从业资格考试，证书颁发、注册登记、信息变更及其查验和吊销等事项；
（三）组织会计专业技术资格考试，按规定组织会计专业技术资格评审工作；
（四）监督管理会计人员继续教育工作；
（五）监督管理会计中介机构；
（六）监督指导会计行业组织；
（七）监督检查会计信息质量，查处会计违法行为；
（八）法律、法规和国家统一的会计制度规定的其他职责。
分项义务 · 「县以上财政部门在管理会计工作中依法履行下列职责：」
-/
def check_b2252afcbf85_3 := review .obligation 8
theorem rule_b2252afcbf85_3 (xs : List Item) :
    check_b2252afcbf85_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b2252afcbf85_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b2252afcbf85_3 (List.replicate 8 .yes) = .clear := by decide
example : check_b2252afcbf85_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_b2252afcbf85_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第九条　会计机构和会计人员应当履行下列职责：
（一）执行会计法律、法规和国家统一的会计制度；
（二）拟订会计工作制度；
（三）如实核算、反映、监督财务收支和经营状况，提供真实、准确、完整的会计资料，并按照规定妥善保管；
（四）按照规定及时办理税金、国有资产收益、其他财政收入的缴纳事项；
（五）参与拟订有关财务收支、资金使用、财产保管等内容的重要经济合同，定期检查、分析预算和财务计划的执行情况；
（六）参与拟订筹资、投资、产品开发以及设备更新、技术改造等经济决策方案；
（七）法律、法规规定的其他职责。
分项义务 · 「会计机构和会计人员应当履行下列职责：」
-/
def check_b2252afcbf85_9 := review .obligation 7
theorem rule_b2252afcbf85_9 (xs : List Item) :
    check_b2252afcbf85_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b2252afcbf85_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b2252afcbf85_9 (List.replicate 7 .yes) = .clear := by decide
example : check_b2252afcbf85_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_b2252afcbf85_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第二十条　委托人应当履行下列职责：
（一）对本单位发生的经济业务事项，填制或者取得符合国家统一的会计制度规定的原始凭证；
（二）配备专人负责日常货币收支和保管；
（三）及时向代理记账机构提供真实、完整的原始凭证和其他相关资料；
（四）对于代理记账机构退回的要求按照国家统一的会计制度规定进行更正、补充的原始凭证，及时予以更正、补充。
分项义务 · 「委托人应当履行下列职责：」
-/
def check_b2252afcbf85_20 := review .obligation 4
theorem rule_b2252afcbf85_20 (xs : List Item) :
    check_b2252afcbf85_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b2252afcbf85_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b2252afcbf85_20 (List.replicate 4 .yes) = .clear := by decide
example : check_b2252afcbf85_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2252afcbf85_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第二十一条　代理记账机构及其从业人员应当履行下列职责：
（一）执行有关法律、法规和国家统一的会计制度，按照委托合同办理代理记账业务；
（二）不得为委托人填制原始凭证；
（三）不得接受委托人提供的虚假会计资料和不当会计处理要求；
（四）对委托人的商业秘密给予保密。
分项义务 · 「代理记账机构及其从业人员应当履行下列职责：」
-/
def check_b2252afcbf85_21 := review .obligation 4
theorem rule_b2252afcbf85_21 (xs : List Item) :
    check_b2252afcbf85_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b2252afcbf85_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b2252afcbf85_21 (List.replicate 4 .yes) = .clear := by decide
example : check_b2252afcbf85_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2252afcbf85_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文
第二条　本省行政区域内涉及竞争政策、竞争行为以及相关监督管理工作，适用本条例。
地域和事项 · 「本省行政区域内涉及竞争政策、竞争行为以及相关监督管理工作，适用本条例。」
-/
def domain_88c94f584724_2 : Domain := ⟨"辽宁省", "", "涉及竞争政策、竞争行为以及相关监督管理工作", false⟩
def check_88c94f584724_2 := route domain_88c94f584724_2
theorem rule_88c94f584724_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88c94f584724_2 p c fact other = .included ↔ territory domain_88c94f584724_2 p c ∧
    fact domain_88c94f584724_2.subject = .yes ∧ (domain_88c94f584724_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88c94f584724_2 p c fact other
example : check_88c94f584724_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_88c94f584724_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88c94f584724_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文
第二条　本条例适用于本省行政区域内全民健身活动的开展和管理。
地域和事项 · 「本条例适用于本省行政区域内全民健身活动的开展和管理。」
-/
def domain_8524f5f043c9_2 : Domain := ⟨"辽宁省", "", "全民健身活动的开展和管理", false⟩
def check_8524f5f043c9_2 := route domain_8524f5f043c9_2
theorem rule_8524f5f043c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8524f5f043c9_2 p c fact other = .included ↔ territory domain_8524f5f043c9_2 p c ∧
    fact domain_8524f5f043c9_2.subject = .yes ∧ (domain_8524f5f043c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8524f5f043c9_2 p c fact other
example : check_8524f5f043c9_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_8524f5f043c9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8524f5f043c9_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第二条　在本省行政区域内从事公共安全技术防范活动及其监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事公共安全技术防范活动及其监督管理，适用本条例。」
-/
def domain_e126017d3aba_2 : Domain := ⟨"辽宁省", "", "从事公共安全技术防范活动及其监督管理", false⟩
def check_e126017d3aba_2 := route domain_e126017d3aba_2
theorem rule_e126017d3aba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e126017d3aba_2 p c fact other = .included ↔ territory domain_e126017d3aba_2 p c ∧
    fact domain_e126017d3aba_2.subject = .yes ∧ (domain_e126017d3aba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e126017d3aba_2 p c fact other
example : check_e126017d3aba_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_e126017d3aba_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e126017d3aba_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第十一条　应当安装技防系统的单位应当履行下列义务：
（一）制定技防系统使用、保养、维护和更新制度；
（二）指定专人负责技防系统的运行、维护、管理工作，并对其进行相应业务培训，保障正常运行；
（三）建立技防系统使用中所采集的信息资料（以下简称采获信息）的查询、调取、登记和保密制度；
（四）建立相应的值班制度和应急处置预案。
分项义务 · 「应当安装技防系统的单位应当履行下列义务：」
-/
def check_e126017d3aba_11 := review .obligation 4
theorem rule_e126017d3aba_11 (xs : List Item) :
    check_e126017d3aba_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e126017d3aba_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e126017d3aba_11 (List.replicate 4 .yes) = .clear := by decide
example : check_e126017d3aba_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_e126017d3aba_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第二十条　从事技防系统设计、安装、维护和报警运营服务的单位应当履行下列义务：
（一）对从业人员进行业务和保密教育培训；
（二）依法施工，并将相关建设资料存档备查；
（三）对在业务中涉及的客户信息保守秘密；
（四）设计、安装、维护符合相关标准并保证质量，履行服务承诺。
分项义务 · 「从事技防系统设计、安装、维护和报警运营服务的单位应当履行下列义务：」
-/
def check_e126017d3aba_20 := review .obligation 4
theorem rule_e126017d3aba_20 (xs : List Item) :
    check_e126017d3aba_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e126017d3aba_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e126017d3aba_20 (List.replicate 4 .yes) = .clear := by decide
example : check_e126017d3aba_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_e126017d3aba_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文
第三条　本省行政区域内从事辅警的招聘、使用、保障、管理和监督等活动的，适用本条例。
地域和事项 · 「本省行政区域内从事辅警的招聘、使用、保障、管理和监督等活动的，适用本条例。」
-/
def domain_5a79a9060513_3 : Domain := ⟨"辽宁省", "", "从事辅警的招聘、使用、保障、管理和监督等活动的", false⟩
def check_5a79a9060513_3 := route domain_5a79a9060513_3
theorem rule_5a79a9060513_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a79a9060513_3 p c fact other = .included ↔ territory domain_5a79a9060513_3 p c ∧
    fact domain_5a79a9060513_3.subject = .yes ∧ (domain_5a79a9060513_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a79a9060513_3 p c fact other
example : check_5a79a9060513_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_5a79a9060513_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a79a9060513_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第二十四条　施工作业单位因工程建设需要占用、挖掘公路，或者跨越、穿越公路架设、增设管线设施的，应当遵守下列规定：
（一）在公路管理机构批准的路段和时间内施工作业；影响交通安全的，还应当征得公安机关交通主管部门的同意；
（二）在距离施工作业地点来车方向安全距离处设置明显的安全警示标志，采取防护措施；
（三）施工作业完毕，应当迅速清除公路上的障碍物，消除安全隐患，经公路管理机构和公安机关交通管理部门验收合格后，及时恢复通行。
分项义务 · 「施工作业单位因工程建设需要占用、挖掘公路，或者跨越、穿越公路架设、增设管线设施的，应当遵守下列规定：」
-/
def check_fd7c93069473_24 := review .obligation 3
theorem rule_fd7c93069473_24 (xs : List Item) :
    check_fd7c93069473_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fd7c93069473_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fd7c93069473_24 (List.replicate 3 .yes) = .clear := by decide
example : check_fd7c93069473_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_fd7c93069473_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文
第二条　本规定适用于本省行政区域内的养犬活动及其管理工作。
地域和事项 · 「本规定适用于本省行政区域内的养犬活动及其管理工作。」
-/
def domain_484b83c44705_2 : Domain := ⟨"辽宁省", "", "的养犬活动及其管理工作", false⟩
def check_484b83c44705_2 := route domain_484b83c44705_2
theorem rule_484b83c44705_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_484b83c44705_2 p c fact other = .included ↔ territory domain_484b83c44705_2 p c ∧
    fact domain_484b83c44705_2.subject = .yes ∧ (domain_484b83c44705_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_484b83c44705_2 p c fact other
example : check_484b83c44705_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_484b83c44705_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_484b83c44705_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文
第二条　本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。」
-/
def domain_a83ad8cdf931_2 : Domain := ⟨"辽宁省", "", "的养老服务以及相关扶持保障、监督管理等活动", false⟩
def check_a83ad8cdf931_2 := route domain_a83ad8cdf931_2
theorem rule_a83ad8cdf931_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a83ad8cdf931_2 p c fact other = .included ↔ territory domain_a83ad8cdf931_2 p c ∧
    fact domain_a83ad8cdf931_2.subject = .yes ∧ (domain_a83ad8cdf931_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a83ad8cdf931_2 p c fact other
example : check_a83ad8cdf931_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_a83ad8cdf931_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a83ad8cdf931_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文
第二十三条　农业机械生产者或者销售者不得实施下列行为：
（一）生产、销售国家明令淘汰的农业机械；
（二）生产、销售利用残次零配件和报废机具部件拼装的农业机械；
（三）生产、销售没有或者不符合标准、技术规范的农业机械；
（四）法律、法规禁止的其他行为。
分项禁止 · 「农业机械生产者或者销售者不得实施下列行为：」
-/
def check_fe950581c609_23 := review .prohibition 4
theorem rule_fe950581c609_23 (xs : List Item) :
    check_fe950581c609_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_fe950581c609_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_fe950581c609_23 (List.replicate 4 .no) = .clear := by decide
example : check_fe950581c609_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_fe950581c609_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文
第二十四条　农业机械维修者不得实施下列行为：
（一）使用不符合标准或者技术规范的维修配件维修农业机械；
（二）利用维修配件或者报废机具的部件拼装农业机械整机；
（三）承揽已报废农业机械的维修业务；
（四）法律、法规禁止的其他行为。
分项禁止 · 「农业机械维修者不得实施下列行为：」
-/
def check_fe950581c609_24 := review .prohibition 4
theorem rule_fe950581c609_24 (xs : List Item) :
    check_fe950581c609_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_fe950581c609_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_fe950581c609_24 (List.replicate 4 .no) = .clear := by decide
example : check_fe950581c609_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_fe950581c609_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文
第二条　本省行政区域内从事农作物种质资源保护利用、品种选育、种子生产经营和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内从事农作物种质资源保护利用、品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_84f422e01734_2 : Domain := ⟨"辽宁省", "", "从事农作物种质资源保护利用、品种选育、种子生产经营和管理等活动", false⟩
def check_84f422e01734_2 := route domain_84f422e01734_2
theorem rule_84f422e01734_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84f422e01734_2 p c fact other = .included ↔ territory domain_84f422e01734_2 p c ∧
    fact domain_84f422e01734_2.subject = .yes ∧ (domain_84f422e01734_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84f422e01734_2 p c fact other
example : check_84f422e01734_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_84f422e01734_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84f422e01734_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文
第十九条　劳动监察实行回避制度。承办案件的劳动监察人员有下列情形之一的，应当自行回避：
（一）系本案当事人近亲属的；
（二）本人或者其近亲属与本案有利害关系的；
（三）因其他原因可能影响案件公正处理的。
当事人认为劳动监察人员应当回避的，承办人员的回避，由劳动监察机构负责人决定；劳动监察机构负责人的回避，由劳动保障行政部门负责人决定。
列举情形之一 · 「承办案件的劳动监察人员有下列情形之一的，应当自行回避：」
-/
def check_507fe8d4dca0_19 := review .alternative 3
theorem rule_507fe8d4dca0_19 (xs : List Item) :
    check_507fe8d4dca0_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_507fe8d4dca0_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_507fe8d4dca0_19 (List.replicate 3 .no) = .clear := by decide
example : check_507fe8d4dca0_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_507fe8d4dca0_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文
第八条　医疗卫生机构依法分类收集、运送、贮存医疗废物，除执行国家有关规定和国家相关技术标准外，还应当符合下列要求：
（一）与医疗废物集中处置单位共同确认医疗废物分类包装及贮存方式；
（二）与医疗废物集中处置单位在交接时共同填写转移联单；
（三）保证备用收集容器容量多于医疗废物实际产生量；
（四）医疗废物贮存设施应当能够满足医疗废物产生量和收集周期的贮存要求，并留有运送操作空间；
（五）禁止在医疗废物周转箱外散堆医疗废物。
分项义务 · 「医疗卫生机构依法分类收集、运送、贮存医疗废物，除执行国家有关规定和国家相关技术标准外，还应当符合下列要求：」
-/
def check_fe19e983ddc7_8 := review .obligation 5
theorem rule_fe19e983ddc7_8 (xs : List Item) :
    check_fe19e983ddc7_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fe19e983ddc7_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fe19e983ddc7_8 (List.replicate 5 .yes) = .clear := by decide
example : check_fe19e983ddc7_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_fe19e983ddc7_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文
第七条　选举委员会履行下列职责：
（一）制定选举工作方案，培训选举工作人员，组织选民学习选举工作的法律规定和有关文件，做好选举的宣传教育工作；
（二）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（三）确定选举日期，在选民登记前公布；
（四）进行选民登记，审查选民资格，公布选民名单；受理对于选民名单不同意见的申诉，并作出决定；
（五）了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（六）印发选票，制定投票办法，主持投票选举；
（七）确定选举结果是否有效，公布当选代表名单；
（八）法律、法规规定的其他职责。
选举委员会应当及时公布选举信息。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_d2e74a1f21c2_7 := review .obligation 8
theorem rule_d2e74a1f21c2_7 (xs : List Item) :
    check_d2e74a1f21c2_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d2e74a1f21c2_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d2e74a1f21c2_7 (List.replicate 8 .yes) = .clear := by decide
example : check_d2e74a1f21c2_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_d2e74a1f21c2_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文
第四条　街道人大工委履行下列职责：
（一）宣传和贯彻宪法、法律、法规和县级以上人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内的人大代表，组织和协助代表开展联系人民群众的活动，反映代表和人民群众的建议、批评和意见；
（三）加强代表联络站（代表之家）等履职平台建设，充分发挥代表履职平台的功能和作用；
（四）为街道辖区内的人大代表执行代表职务提供服务保障，协助代表提出议案及建议、批评和意见；
（五）督促街道办事处和县级其他国家机关派驻街道工作机构办理人大代表提出的建议、批评和意见；
（六）依法承担的其他职责。
分项义务 · 「街道人大工委履行下列职责：」
-/
def check_d6cbd0c27456_4 := review .obligation 6
theorem rule_d6cbd0c27456_4 (xs : List Item) :
    check_d6cbd0c27456_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d6cbd0c27456_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d6cbd0c27456_4 (List.replicate 6 .yes) = .clear := by decide
example : check_d6cbd0c27456_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_d6cbd0c27456_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文
第二条　本省行政区域内家庭暴力的预防、处置、受害人救助等活动，适用本条例。
本条例所称家庭暴力，是指家庭成员之间实施的身体、精神等侵害行为，主要包括：
（一）殴打、捆绑、冻饿、残害等人身伤害行为；
（二）拘禁、限制对外交往等限制人身自由行为；
（三）跟踪、骚扰，经常性谩骂、恐吓，以人身安全相威胁，侮辱、诽谤、散布隐私，以及漠视、孤立等精神侵害行为；
（四）强迫发生性行为等性侵害行为；
（五）实施非正常经济控制、剥夺财物等侵害行为；
（六）法律、法规规定的其他家庭暴力行为。
地域和事项 · 「本省行政区域内家庭暴力的预防、处置、受害人救助等活动，适用本条例。」
-/
def domain_d7cc887e46a1_2 : Domain := ⟨"辽宁省", "", "家庭暴力的预防、处置、受害人救助等活动", false⟩
def check_d7cc887e46a1_2 := route domain_d7cc887e46a1_2
theorem rule_d7cc887e46a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d7cc887e46a1_2 p c fact other = .included ↔ territory domain_d7cc887e46a1_2 p c ∧
    fact domain_d7cc887e46a1_2.subject = .yes ∧ (domain_d7cc887e46a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d7cc887e46a1_2 p c fact other
example : check_d7cc887e46a1_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_d7cc887e46a1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d7cc887e46a1_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文
第五条　省、市、县人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，履行下列职责：
（一）组织开展反家庭暴力法律、法规宣传和实施工作；
（二）推动反家庭暴力责任部门合作联动，研究解决反家庭暴力工作中的重大问题；
（三）指导和督促有关部门依法履职，落实反家庭暴力责任；
（四）开展反家庭暴力的其他相关工作。
公安、民政、司法行政、教育行政、卫生健康等部门以及人民法院、人民检察院应当按照各自职责，共同做好反家庭暴力相关工作。
工会、共产主义青年团、妇女联合会、残疾人联合会等有关群团组织应当依照法律、法规和章程，在各自工作范围内做好反家庭暴力相关工作。
居民委员会、村民委员会、企业事业单位应当依法做好反家庭暴力相关工作。
分项义务 · 「省、市、县人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，履行下列职责：」
-/
def check_d7cc887e46a1_5 := review .obligation 4
theorem rule_d7cc887e46a1_5 (xs : List Item) :
    check_d7cc887e46a1_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d7cc887e46a1_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d7cc887e46a1_5 (List.replicate 4 .yes) = .clear := by decide
example : check_d7cc887e46a1_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_d7cc887e46a1_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文
第十八条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书。
有下列情形之一的，公安机关应当出具告诫书：
（一）受害人要求出具告诫书；
（二）因实施家庭暴力曾受到公安机关批评教育，再次实施家庭暴力；
（三）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力；
（四）在公众场所实施家庭暴力；
（五）持械实施家庭暴力；
（六）法律、法规规定的应当出具告诫书的其他情形。
加害人对实施家庭暴力无异议的，或者虽有异议，但家庭暴力事实清楚的，公安机关可以当场决定给予批评教育或者出具告诫书，并使用执法记录仪等设备录音录像备查。对需要继续查证的，应当在受理报案后七十二小时内作出决定。
列举情形之一 · 「有下列情形之一的，公安机关应当出具告诫书：」
-/
def check_d7cc887e46a1_18 := review .alternative 6
theorem rule_d7cc887e46a1_18 (xs : List Item) :
    check_d7cc887e46a1_18 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_d7cc887e46a1_18 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_d7cc887e46a1_18 (List.replicate 6 .no) = .clear := by decide
example : check_d7cc887e46a1_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_d7cc887e46a1_18 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文
第二条　本条例适用于本省行政区域内反走私综合治理工作。
地域和事项 · 「本条例适用于本省行政区域内反走私综合治理工作。」
-/
def domain_cbac84cf4eac_2 : Domain := ⟨"辽宁省", "", "反走私综合治理工作", false⟩
def check_cbac84cf4eac_2 := route domain_cbac84cf4eac_2
theorem rule_cbac84cf4eac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbac84cf4eac_2 p c fact other = .included ↔ territory domain_cbac84cf4eac_2 p c ∧
    fact domain_cbac84cf4eac_2.subject = .yes ∧ (domain_cbac84cf4eac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbac84cf4eac_2 p c fact other
example : check_cbac84cf4eac_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_cbac84cf4eac_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbac84cf4eac_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第二条　本省行政区域内从事司法鉴定及其监督管理等相关活动，适用本条例。
地域和事项 · 「本省行政区域内从事司法鉴定及其监督管理等相关活动，适用本条例。」
-/
def domain_bd4bf52e716e_2 : Domain := ⟨"辽宁省", "", "从事司法鉴定及其监督管理等相关活动", false⟩
def check_bd4bf52e716e_2 := route domain_bd4bf52e716e_2
theorem rule_bd4bf52e716e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd4bf52e716e_2 p c fact other = .included ↔ territory domain_bd4bf52e716e_2 p c ∧
    fact domain_bd4bf52e716e_2.subject = .yes ∧ (domain_bd4bf52e716e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd4bf52e716e_2 p c fact other
example : check_bd4bf52e716e_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_bd4bf52e716e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd4bf52e716e_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第十三条　有下列情形之一的，不得从事司法鉴定业务：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）被司法行政部门撤销鉴定人登记的；
（四）所在的鉴定机构受到停止执业处罚且处罚期未满的；
（五）法律、法规规定的其他情形。
受到停止执业处罚期满未逾三年的鉴定人，不得担任鉴定机构法定代表人或者负责人。
列举情形之一 · 「有下列情形之一的，不得从事司法鉴定业务：」
-/
def check_bd4bf52e716e_13 := review .alternative 5
theorem rule_bd4bf52e716e_13 (xs : List Item) :
    check_bd4bf52e716e_13 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bd4bf52e716e_13 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bd4bf52e716e_13 (List.replicate 5 .no) = .clear := by decide
example : check_bd4bf52e716e_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_bd4bf52e716e_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第十七条　鉴定机构开展司法鉴定业务应当履行下列职责：
（一）管理和监督鉴定人依法执业；
（二）依法接受司法鉴定委托，按照依法登记的业务范围指派本机构相应的鉴定人实施司法鉴定并按时完成；
（三）保证鉴定材料安全和鉴定操作符合标准或者技术规范；
（四）组织鉴定人参加教育培训，支持鉴定人参加相关学术活动，为鉴定人提供必要的保障，维护鉴定人的合法权益；
（五）建立委托受理、组织鉴定、鉴定资料保管、设备维护、复核监督、归档、收费、投诉处理、责任追究等管理制度；
（六）接受司法行政部门的监督管理，配合有关部门调查、处理涉及本机构的举报、投诉；
（七）法律、法规规定的其他职责。
分项义务 · 「鉴定机构开展司法鉴定业务应当履行下列职责：」
-/
def check_bd4bf52e716e_17 := review .obligation 7
theorem rule_bd4bf52e716e_17 (xs : List Item) :
    check_bd4bf52e716e_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bd4bf52e716e_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bd4bf52e716e_17 (List.replicate 7 .yes) = .clear := by decide
example : check_bd4bf52e716e_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_bd4bf52e716e_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第十九条　鉴定人执业应当履行下列义务：
（一）遵守职业道德和执业纪律；
（二）接受所在鉴定机构指派，按时独立完成鉴定工作，出具司法鉴定意见并对鉴定意见负责；
（三）妥善保管送鉴的鉴材、样本和资料；
（四）依法回避；
（五）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（六）依法出庭，回答与鉴定有关的询问；
（七）按照规定承办司法鉴定援助案件；
（八）接受司法行政部门和所在鉴定机构的监督和管理；
（九）法律、法规规定的其他义务。
分项义务 · 「鉴定人执业应当履行下列义务：」
-/
def check_bd4bf52e716e_19 := review .obligation 9
theorem rule_bd4bf52e716e_19 (xs : List Item) :
    check_bd4bf52e716e_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_bd4bf52e716e_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_bd4bf52e716e_19 (List.replicate 9 .yes) = .clear := by decide
example : check_bd4bf52e716e_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_bd4bf52e716e_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第二十六条　有下列情形之一的，鉴定机构不得受理鉴定委托：
（一）委托鉴定事项超出本机构司法鉴定业务范围的；
（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法的；
（三）鉴定用途不合法或者违背公序良俗的；
（四）鉴定要求不符合国家规定的司法鉴定执业规则，或者相关技术标准、技术规范的；
（五）鉴定要求超出本机构技术条件或者鉴定能力的；
（六）法律、法规规定的其他情形。
鉴定机构决定不予受理委托的，应当向委托人书面说明理由并退还鉴定材料。
列举情形之一 · 「有下列情形之一的，鉴定机构不得受理鉴定委托：」
-/
def check_bd4bf52e716e_26 := review .alternative 6
theorem rule_bd4bf52e716e_26 (xs : List Item) :
    check_bd4bf52e716e_26 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_bd4bf52e716e_26 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_bd4bf52e716e_26 (List.replicate 6 .no) = .clear := by decide
example : check_bd4bf52e716e_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_bd4bf52e716e_26 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第二十七条　鉴定人在执业活动中应当执行有关诉讼法律规定的回避要求。有下列情形之一的，也应当回避：
（一）曾参加过同一鉴定事项鉴定的；
（二）曾作为专家对同一鉴定事项提供过咨询意见的；
（三）曾参与过同一鉴定事项法庭质证的；
（四）法律、法规规定的其他情形。
鉴定人自行提出回避的，由鉴定机构决定。诉讼当事人认为应当回避的，应当向委托人提出。委托人要求鉴定人回避的，应当向鉴定机构提出，由鉴定机构决定。委托人对鉴定机构有关回避的决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「有下列情形之一的，也应当回避：」
-/
def check_bd4bf52e716e_27 := review .alternative 4
theorem rule_bd4bf52e716e_27 (xs : List Item) :
    check_bd4bf52e716e_27 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bd4bf52e716e_27 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bd4bf52e716e_27 (List.replicate 4 .no) = .clear := by decide
example : check_bd4bf52e716e_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_bd4bf52e716e_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第二十八条　有下列情形之一的，鉴定机构可以终止鉴定：
（一）发现有本条例第二十六条第二项至第六项规定情形之一的；
（二）鉴定材料发生耗损不足以形成鉴定意见，委托人不能补充提供的；
（三）因委托人拒不履行约定的义务，或者鉴定活动受到严重干扰，致使鉴定无法继续进行的；
（四）委托人主动撤销鉴定委托，或者委托人、诉讼当事人拒绝支付鉴定费用的；
（五）因不可抗力致使鉴定无法继续进行的情形；
（六）法律、法规规定的其他情形。
终止鉴定的，鉴定机构应当书面通知委托人，说明理由并退还鉴定材料。
列举情形之一 · 「有下列情形之一的，鉴定机构可以终止鉴定：」
-/
def check_bd4bf52e716e_28 := review .alternative 6
theorem rule_bd4bf52e716e_28 (xs : List Item) :
    check_bd4bf52e716e_28 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_bd4bf52e716e_28 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_bd4bf52e716e_28 (List.replicate 6 .no) = .clear := by decide
example : check_bd4bf52e716e_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_bd4bf52e716e_28 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文
第十七条　矿山地质环境实行年度报告制度。采矿权人应当在每年3月底前向所在地县人民政府自然资源主管部门如实报告上一年度矿山地质环境状况。矿山地质环境年度报告应当包括下列内容：
（一）开采方式；
（二）井上、井下工程图；
（三）尾矿、固体废弃物、废水的年产出量和年排放量、年综合利用量及其处理情况、累计积存量；
（四）占用、破坏土地面积及其累计治理恢复土地面积；
（五）矿山地质灾害存在隐患及其预防、发生和治理情况；
（六）地下水水位情况；
（七）需要报告的其他内容。
分项义务 · 「矿山地质环境年度报告应当包括下列内容：」
-/
def check_cf5fb2bd5728_17 := review .obligation 7
theorem rule_cf5fb2bd5728_17 (xs : List Item) :
    check_cf5fb2bd5728_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cf5fb2bd5728_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cf5fb2bd5728_17 (List.replicate 7 .yes) = .clear := by decide
example : check_cf5fb2bd5728_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_cf5fb2bd5728_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第二条　在本省行政区域内从事城市供热（以下简称供热）规划、建设、经营、管理和用热活动，适用本条例。
地域和事项 · 「在本省行政区域内从事城市供热（以下简称供热）规划、建设、经营、管理和用热活动，适用本条例。」
-/
def domain_0020b69fd860_2 : Domain := ⟨"辽宁省", "", "从事城市供热（以下简称供热）规划、建设、经营、管理和用热活动", false⟩
def check_0020b69fd860_2 := route domain_0020b69fd860_2
theorem rule_0020b69fd860_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0020b69fd860_2 p c fact other = .included ↔ territory domain_0020b69fd860_2 p c ∧
    fact domain_0020b69fd860_2.subject = .yes ∧ (domain_0020b69fd860_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0020b69fd860_2 p c fact other
example : check_0020b69fd860_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_0020b69fd860_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0020b69fd860_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第十五条　供热经营实行许可制度。供热单位依法取得供热经营许可证后，方可从事供热经营活动。
取得供热经营许可证应当符合下列条件：
（一）具备法人资格；
（二）具有安全、稳定的热源；
（三）具有与供热规模相适应且符合国家节能环保要求的供热设施；
（四）具有与供热规模相适应的资金；
（五）具有固定的、符合安全条件的经营场所；
（六）具有与供热规模相适应的专业技术人员、安全管理人员以及维护检修队伍；
（七）具有完善的管理制度、服务规范和可行的经营方案；
（八）供热能耗指标和污染物排放指标达到国家和省规定的标准；
（九）没有擅自停热、歇业或者弃管记录；
（十）法定代表人或者股东不得为五年内有弃管记录的供热单位的法定代表人或者股东；
（十一）具备法律、法规规定的其他条件。
供热单位应当按照供热经营许可证规定的范围供热，不得擅自转让供热经营许可证。供热经营许可证依法由市供热行政主管部门核发，具体办法由省供热行政主管部门制定。
分项义务 · 「取得供热经营许可证应当符合下列条件：」
-/
def check_0020b69fd860_15 := review .obligation 11
theorem rule_0020b69fd860_15 (xs : List Item) :
    check_0020b69fd860_15 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0020b69fd860_15 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0020b69fd860_15 (List.replicate 11 .yes) = .clear := by decide
example : check_0020b69fd860_15 (List.replicate 11 .unknown) = .pending := by decide
example : check_0020b69fd860_15 (List.replicate 10 .no) = .wrongCount := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第二十六条　用户不得有下列行为：
（一）擅自改动室内供热设施，影响供热质量；
（二）擅自安装放水阀、循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（四）排放和取用供热设施内的热水或者蒸汽；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行改造、维护、管理。
用户出现上述行为造成温度未达标的，应当自行承担责任。
分项禁止 · 「用户不得有下列行为：」
-/
def check_0020b69fd860_26 := review .prohibition 6
theorem rule_0020b69fd860_26 (xs : List Item) :
    check_0020b69fd860_26 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_0020b69fd860_26 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_0020b69fd860_26 (List.replicate 6 .no) = .clear := by decide
example : check_0020b69fd860_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_0020b69fd860_26 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第三十七条　供热行政主管部门应当履行下列职责：
（一）监督供热单位依法履行法定义务和约定义务；
（二）对供热单位经营计划的实施情况、产品和服务的质量以及安全生产情况进行监督；
（三）制定对供热单位的应急接管预案，在危及公共利益和安全等紧急情况下，依法组织实施应急接管；
（四）建立供热质量综合评价制度，对供热单位进行检查和考核；
（五）法律、法规规定的其他职责。
分项义务 · 「供热行政主管部门应当履行下列职责：」
-/
def check_0020b69fd860_37 := review .obligation 5
theorem rule_0020b69fd860_37 (xs : List Item) :
    check_0020b69fd860_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0020b69fd860_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0020b69fd860_37 (List.replicate 5 .yes) = .clear := by decide
example : check_0020b69fd860_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_0020b69fd860_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第四十一条　供热单位有下列情形之一，经市或者县人民政府批准，供热行政主管部门应当立即实施应急接管：
（一）供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
（二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
（三）擅自停业或者歇业的；
（四）无故中断供热持续四十八小时或者缩短供热运行期的；
（五）用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
（六）供热单位弃管或者申请被接管的；
（七）其他严重影响供热公共利益和安全的。
实施应急接管的，供热行政主管部门应当听取被接管单位的陈述与申辩，确定接管单位，制定接管方案，组织接管单位对被接管单位的供热设施和供热区域实施应急接管，并在应急接管的供热区域内公告。接管期间，因保障正常供热所产生的费用，由被接管方承担。被接管单位应当配合供热行政主管部门和接管单位实施应急接管工作。所在地街道办事处、物业服务企业等单位应当予以配合。
列举情形之一 · 「供热单位有下列情形之一，经市或者县人民政府批准，供热行政主管部门应当立即实施应急接管：」
-/
def check_0020b69fd860_41 := review .alternative 7
theorem rule_0020b69fd860_41 (xs : List Item) :
    check_0020b69fd860_41 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_0020b69fd860_41 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_0020b69fd860_41 (List.replicate 7 .no) = .clear := by decide
example : check_0020b69fd860_41 (List.replicate 7 .unknown) = .pending := by decide
example : check_0020b69fd860_41 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文
第二十八条　瓶装燃气经营者应当遵守下列规定：
（一）建立健全燃气用户服务信息系统，实行燃气用户档案管理和实名制销售，对燃气用户信息进行登记，并向燃气用户发放供气使用凭证，对用气场所和供气系统进行安全检查，定期向燃气管理部门报送燃气用户管理等信息；
（二）不得用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格、不符合安全技术规范、无电子识读标志等信息标志或者信息标志模糊不清的气瓶充装燃气；
（三）不得销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（四）不得用移动式压力容器直接向气瓶倒装燃气或者用气瓶相互倒装燃气；
（五）不得向未签订供用气合同的燃气用户提供瓶装燃气；
（六）不得违规向燃气用户提供气液双相气瓶和液相瓶；
（七）不得向不具备安全使用条件的场所提供瓶装燃气；
（八）存放气瓶的场所与公共建筑和居民住宅建筑的距离应当符合国家和省规定的安全要求；
（九）在充装后的燃气气瓶上标明充装单位和服务电话；
（十）公示服务标准和收费标准；
（十一）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_94644be9d427_28 := review .obligation 11
theorem rule_94644be9d427_28 (xs : List Item) :
    check_94644be9d427_28 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_94644be9d427_28 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_94644be9d427_28 (List.replicate 11 .yes) = .clear := by decide
example : check_94644be9d427_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_94644be9d427_28 (List.replicate 10 .no) = .wrongCount := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文
第三十六条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用国家明令淘汰、使用年限已经届满或者不符合气源要求的燃气燃烧器具、连接管等；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）进行危害燃气设施安全的装饰装修活动；
（六）在不具备安全条件的场所使用、储存燃气；
（七）改变燃气用途或者转供燃气；
（八）擅自倾倒燃气气瓶残液；
（九）改换燃气气瓶检验标志和漆色；
（十）违规使用气液双相气瓶和液相瓶；
（十一）在地下或者半地下建筑物内、高层民用建筑内，公共用餐区域和大中型商店建筑内的厨房放置气瓶或者使用瓶装燃气；
（十二）加热、撞击、倒卧、曝晒气瓶；
（十三）盗用燃气；
（十四）法律、法规禁止的其他行为。
分项禁止 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_94644be9d427_36 := review .prohibition 14
theorem rule_94644be9d427_36 (xs : List Item) :
    check_94644be9d427_36 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_94644be9d427_36 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_94644be9d427_36 (List.replicate 14 .no) = .clear := by decide
example : check_94644be9d427_36 (List.replicate 14 .unknown) = .pending := by decide
example : check_94644be9d427_36 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文
第十五条　采集公共数据的，应当遵守下列规定：
（一）为依法履行公共管理职责或者提供公共服务所必需，且在其履行的公共管理职责或者提供的公共服务范围内；
（二）采集数据的种类和范围与其依法履行的公共管理职责或者提供的公共服务相适应；
（三）采集程序符合法律、法规相关规定。
可以通过共享方式从大数据资源平台获得数据的，公共管理和服务机构不得通过其他方式重复采集；无法通过大数据资源平台获得的非公共数据，可以由大数据主管部门组织统一汇集，共享使用。
分项义务 · 「采集公共数据的，应当遵守下列规定：」
-/
def check_7cf02a14d973_15 := review .obligation 3
theorem rule_7cf02a14d973_15 (xs : List Item) :
    check_7cf02a14d973_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7cf02a14d973_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7cf02a14d973_15 (List.replicate 3 .yes) = .clear := by decide
example : check_7cf02a14d973_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_7cf02a14d973_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理活动。」
-/
def domain_c35d5f74b45e_2 : Domain := ⟨"辽宁省", "", "大气污染防治及其监督管理活动", false⟩
def check_c35d5f74b45e_2 := route domain_c35d5f74b45e_2
theorem rule_c35d5f74b45e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c35d5f74b45e_2 p c fact other = .included ↔ territory domain_c35d5f74b45e_2 p c ∧
    fact domain_c35d5f74b45e_2.subject = .yes ∧ (domain_c35d5f74b45e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c35d5f74b45e_2 p c fact other
example : check_c35d5f74b45e_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_c35d5f74b45e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c35d5f74b45e_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文
第二条　在本省行政区域内从事学前教育以及管理等相关活动，适用本条例。
本条例所称学前教育，是指对三周岁以上学龄前儿童进行的保育和教育。
地域和事项 · 「在本省行政区域内从事学前教育以及管理等相关活动，适用本条例。」
-/
def domain_c9f258317277_2 : Domain := ⟨"辽宁省", "", "从事学前教育以及管理等相关活动", false⟩
def check_c9f258317277_2 := route domain_c9f258317277_2
theorem rule_c9f258317277_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9f258317277_2 p c fact other = .included ↔ territory domain_c9f258317277_2 p c ∧
    fact domain_c9f258317277_2.subject = .yes ∧ (domain_c9f258317277_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9f258317277_2 p c fact other
example : check_c9f258317277_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_c9f258317277_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9f258317277_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文
第三条　本省行政区域内的普通中小学校、中等职业学校、特殊教育学校（以下统称学校）的安全管理，适用本条例。
地域和事项 · 「本省行政区域内的普通中小学校、中等职业学校、特殊教育学校（以下统称学校）的安全管理，适用本条例。」
-/
def domain_343cf70ce6f5_3 : Domain := ⟨"辽宁省", "", "的普通中小学校、中等职业学校、特殊教育学校（以下统称学校）的安全管理", false⟩
def check_343cf70ce6f5_3 := route domain_343cf70ce6f5_3
theorem rule_343cf70ce6f5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_343cf70ce6f5_3 p c fact other = .included ↔ territory domain_343cf70ce6f5_3 p c ∧
    fact domain_343cf70ce6f5_3.subject = .yes ∧ (domain_343cf70ce6f5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_343cf70ce6f5_3 p c fact other
example : check_343cf70ce6f5_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_343cf70ce6f5_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_343cf70ce6f5_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第二条　在本省行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其相关监督管理活动，适用本条例。法律、法规另有规定的，从其规定。
地域及另有规定 · 「在本省行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其相关监督管理活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_bc112a34703f_2 : Domain := ⟨"辽宁省", "", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其相关监督管理活动", true⟩
def check_bc112a34703f_2 := route domain_bc112a34703f_2
theorem rule_bc112a34703f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc112a34703f_2 p c fact other = .included ↔ territory domain_bc112a34703f_2 p c ∧
    fact domain_bc112a34703f_2.subject = .yes ∧ (domain_bc112a34703f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc112a34703f_2 p c fact other
example : check_bc112a34703f_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_bc112a34703f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc112a34703f_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_bc112a34703f_2 "辽宁省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_bc112a34703f_2 "辽宁省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第十八条　生产经营单位的安全生产管理机构以及安全生产管理人员履行下列职责：
（一）组织或者参与拟订本单位安全生产规章制度、操作规程和生产安全事故应急救援预案；
（二）组织或者参与本单位安全生产教育和培训，如实记录安全生产教育和培训情况；
（三）组织开展危险源辨识和评估，督促落实本单位重大危险源的安全管理措施；
（四）组织或者参与本单位应急救援演练；
（五）检查本单位的安全生产状况，及时排查生产安全事故隐患，提出改进安全生产管理的建议，如实记录检查情况；
（六）制止和纠正违章指挥、强令冒险作业、违反操作规程的行为；
（七）督促落实本单位安全生产整改措施；
（八）依法组织参与本单位生产安全事故调查；
（九）组织安全生产考核，提出奖惩意见；
（十）法律、法规规定的其他安全生产职责。
分项义务 · 「生产经营单位的安全生产管理机构以及安全生产管理人员履行下列职责：」
-/
def check_bc112a34703f_18 := review .obligation 10
theorem rule_bc112a34703f_18 (xs : List Item) :
    check_bc112a34703f_18 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_bc112a34703f_18 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_bc112a34703f_18 (List.replicate 10 .yes) = .clear := by decide
example : check_bc112a34703f_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_bc112a34703f_18 (List.replicate 9 .no) = .wrongCount := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第三十五条　歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商（市）场、旅游区（点）、网吧、养老院、车站、码头等人员密集场所，应当符合下列规定：
（一）建筑的主体和承重结构未改变；
（二）设置标志明显的安全出口和符合疏散要求的疏散通道，并保持畅通；
（三）按照规定配备应急广播和指挥系统、应急照明设施、消防器材，安装安全监控系统，并确保完好、有效；
（四）制定应急救援预案，组织应急救援演练；
（五）经营场所实际容纳的人员不得超过规定的容纳人数；
（六）有关责任人能够熟练使用应急广播和指挥系统，掌握应急救援预案的全部内容；
（七）从业人员应当能够熟练使用消防器材等应急装备，知晓安全出口和疏散通道的位置及本岗位的应急救援职责；
（八）法律、法规的其他有关规定。
分项义务 · 「歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商（市）场、旅游区（点）、网吧、养老院、车站、码头等人员密集场所，应当符合下列规定：」
-/
def check_bc112a34703f_35 := review .obligation 8
theorem rule_bc112a34703f_35 (xs : List Item) :
    check_bc112a34703f_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bc112a34703f_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bc112a34703f_35 (List.replicate 8 .yes) = .clear := by decide
example : check_bc112a34703f_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_bc112a34703f_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第三十九条　县以上应急管理部门在对本行政区域内的安全生产工作实施综合监督管理过程中，履行下列职责：
（一）研究拟订安全生产政策和规划并组织实施；
（二）负责安全生产目标管理考核的具体工作；
（三）组织专项整治、安全生产大检查和专项督查；
（四）负责安全生产应急管理的综合监管，指导协调、监督检查有关行业和领域的安全生产应急组织、应急平台、应急救援基地和队伍建设等工作；
（五）组织开展安全生产法律法规和安全知识的宣传教育；
（六）根据同级人民政府的授权，组织生产安全事故调查处理和结案工作；
（七）法律、法规和本级人民政府规定的其他职责。
分项义务 · 「县以上应急管理部门在对本行政区域内的安全生产工作实施综合监督管理过程中，履行下列职责：」
-/
def check_bc112a34703f_39 := review .obligation 7
theorem rule_bc112a34703f_39 (xs : List Item) :
    check_bc112a34703f_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bc112a34703f_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bc112a34703f_39 (List.replicate 7 .yes) = .clear := by decide
example : check_bc112a34703f_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_bc112a34703f_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第四十条　其他负有安全生产监督管理职责的部门在各自的职责范围内，依法对有关行业、领域的安全生产工作履行下列职责：
（一）研究制定本行业、领域安全生产政策措施；
（二）按照法律、法规的规定，对涉及安全生产的有关事项实施审批；
（三）负责本行业、领域的安全生产监督管理工作，对违法行为依法实施行政处罚；
（四）组织开展本行业、领域安全专项检查；
（五）指导监督制定分管行业应急预案，并组织应急演练；
（六）组织或者参与生产安全事故应急救援和事故调查处理；
（七）法律、法规和本级人民政府规定的其他职责。
分项义务 · 「其他负有安全生产监督管理职责的部门在各自的职责范围内，依法对有关行业、领域的安全生产工作履行下列职责：」
-/
def check_bc112a34703f_40 := review .obligation 7
theorem rule_bc112a34703f_40 (xs : List Item) :
    check_bc112a34703f_40 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bc112a34703f_40 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bc112a34703f_40 (List.replicate 7 .yes) = .clear := by decide
example : check_bc112a34703f_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_bc112a34703f_40 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文
第二条　本省行政区域内的宗教事务及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内的宗教事务及其管理活动，适用本条例。」
-/
def domain_882c7199b59d_2 : Domain := ⟨"辽宁省", "", "的宗教事务及其管理活动", false⟩
def check_882c7199b59d_2 := route domain_882c7199b59d_2
theorem rule_882c7199b59d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_882c7199b59d_2 p c fact other = .included ↔ territory domain_882c7199b59d_2 p c ∧
    fact domain_882c7199b59d_2.subject = .yes ∧ (domain_882c7199b59d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_882c7199b59d_2 p c fact other
example : check_882c7199b59d_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_882c7199b59d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_882c7199b59d_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文
第十七条　宗教活动场所有下列情形之一的，应当到原登记管理机关申请注销登记：
（一）被依法吊销《宗教活动场所登记证》或者《宗教活动场所法人登记证书》的；
（二）无法维持正常运行的；
（三）无正当理由二年以上不开展宗教活动的；
（四）自行解散或者由于其他原因终止的。
宗教活动场所未按照规定申请注销登记，经原登记管理机关告知后仍未提出注销登记申请的，原登记管理机关应当协调所在地宗教团体成立清算组织完成清算后，依法予以注销登记。
宗教活动场所注销登记后，任何组织或者个人不得以原宗教活动场所名义开展活动。
列举情形之一 · 「宗教活动场所有下列情形之一的，应当到原登记管理机关申请注销登记：」
-/
def check_882c7199b59d_17 := review .alternative 4
theorem rule_882c7199b59d_17 (xs : List Item) :
    check_882c7199b59d_17 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_882c7199b59d_17 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_882c7199b59d_17 (List.replicate 4 .no) = .clear := by decide
example : check_882c7199b59d_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_882c7199b59d_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文
第二条　本规定适用于本省行政区域内的各项体育事业。
地域和事项 · 「本规定适用于本省行政区域内的各项体育事业。」
-/
def domain_2b8f86fdb8d7_2 : Domain := ⟨"辽宁省", "", "的各项体育事业", false⟩
def check_2b8f86fdb8d7_2 := route domain_2b8f86fdb8d7_2
theorem rule_2b8f86fdb8d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b8f86fdb8d7_2 p c fact other = .included ↔ territory domain_2b8f86fdb8d7_2 p c ∧
    fact domain_2b8f86fdb8d7_2.subject = .yes ∧ (domain_2b8f86fdb8d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b8f86fdb8d7_2 p c fact other
example : check_2b8f86fdb8d7_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_2b8f86fdb8d7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b8f86fdb8d7_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文
第十条　家庭承包的土地承包经营权以转让、互换方式流转，当事人要求登记的，应当向县农业农村或者林业草原等行政主管部门提出申请，经其签署审核意见后，由县人民政府予以登记。未经登记，不得对抗善意第三人。
申请登记，应当提交下列材料：
（一）登记申请书；
（二）土地承包合同和转让或者互换合同；
（三）土地承包经营权证或者林权证。
分项义务 · 「申请登记，应当提交下列材料：」
-/
def check_06a8b8388e5b_10 := review .obligation 3
theorem rule_06a8b8388e5b_10 (xs : List Item) :
    check_06a8b8388e5b_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_06a8b8388e5b_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_06a8b8388e5b_10 (List.replicate 3 .yes) = .clear := by decide
example : check_06a8b8388e5b_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_06a8b8388e5b_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第十七条　省域城镇体系规划、城市总体规划、镇总体规划和乡规划的组织编制机关，应当组织有关部门和专家根据社会经济发展的具体状况依法对规划实施情况进行评估，并向本级人民代表大会常务委员会、乡或者镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
规划评估报告应当包括下列内容：
（一）规划公示情况和公众意见；
（二）公共服务设施、社会公益设施等基础设施和住房保障的规划实施情况；
（三）自然资源、生态环境、历史文化遗产保护规划的实施情况；
（四）绿化、交通、环境卫生、公共安全的规划实施情况；
（五）重大建设项目选址的规划实施情况；
（六）城乡规划组织编制机关的意见。
分项义务 · 「规划评估报告应当包括下列内容：」
-/
def check_13dc0411ae5a_17 := review .obligation 6
theorem rule_13dc0411ae5a_17 (xs : List Item) :
    check_13dc0411ae5a_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_13dc0411ae5a_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_13dc0411ae5a_17 (List.replicate 6 .yes) = .clear := by decide
example : check_13dc0411ae5a_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_13dc0411ae5a_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第十八条　有下列情形之一的，组织编制机关可依法组织修改省域城镇体系规划、跨行政区域的城镇体系规划、城市总体规划、镇总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改的；
（三）因国务院、省人民政府批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
省域城镇体系规划、城市总体规划的修改方案在报批前，应当经过本级人民代表大会常务委员会审议。跨行政区域的城镇体系规划的修改方案在报批前，应当经过有关地区的共同上级人民代表大会常务委员会审议。
列举情形之一 · 「有下列情形之一的，组织编制机关可依法组织修改省域城镇体系规划、跨行政区域的城镇体系规划、城市总体规划、镇总体规划：」
-/
def check_13dc0411ae5a_18 := review .alternative 5
theorem rule_13dc0411ae5a_18 (xs : List Item) :
    check_13dc0411ae5a_18 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_13dc0411ae5a_18 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_13dc0411ae5a_18 (List.replicate 5 .no) = .clear := by decide
example : check_13dc0411ae5a_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_13dc0411ae5a_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文
第五条　村民委员会应履行下列职责：
（一）组织村民发展生产，扩大经营，支持和组织村民发展多种形式的合作经济和其他经济，承担本村生产、经营的服务和协调工作，促进本村经济发展；
（二）尊重集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法的财产权和其他合法的权益；
（三）编制并实施本村建设规划，整顿村容村貌，改善居住环境，办理本村的公共事务和公益事业，支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设；
（四）依法管理本村属于村民集体所有的土地和其他财产，教育村民爱护公共财物和设施，合理开发利用自然资源，保护和改善生态环境；管理本村财务和印章；
（五）宣传宪法、法律、法规和国家的政策，教育和推动村民依法纳税、服兵役、实行计划生育，督促村民遵守村民自治章程、村规民约，维护村民合法的权益；
（六）调解民间纠纷，促进村民团结和家庭和睦，促进村和村之间的团结、互助、协助人民政府维护村民的生产、生活和社会治安秩序；
（七）发展文化教育，普及科技知识，教育村民尊老爱幼、尊重妇女、拥军优属，扶贫帮困，移风易俗，树立社会主义新风尚；
（八）组织村民参加抢险、救灾活动；
（九）支持共青团、妇女、民兵等组织开展工作；
（十）召集村民会议、村民代表会议；执行村民会议、村民代表会议的决议、决定；
（十一）接受乡人民政府指导，协助乡人民政府开展工作，向人民政府反映村民的意见、要求和提出建议；
（十二）法律、法规赋予的其他职责。
分项义务 · 「村民委员会应履行下列职责：」
-/
def check_c28e43681fd5_5 := review .obligation 12
theorem rule_c28e43681fd5_5 (xs : List Item) :
    check_c28e43681fd5_5 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_c28e43681fd5_5 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_c28e43681fd5_5 (List.replicate 12 .yes) = .clear := by decide
example : check_c28e43681fd5_5 (List.replicate 12 .unknown) = .pending := by decide
example : check_c28e43681fd5_5 (List.replicate 11 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二条　本条例适用于本省行政区域内客运出租汽车经营及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内客运出租汽车经营及其监督管理活动。」
-/
def domain_88b55be550a7_2 : Domain := ⟨"辽宁省", "", "客运出租汽车经营及其监督管理活动", false⟩
def check_88b55be550a7_2 := route domain_88b55be550a7_2
theorem rule_88b55be550a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88b55be550a7_2 p c fact other = .included ↔ territory domain_88b55be550a7_2 p c ∧
    fact domain_88b55be550a7_2.subject = .yes ∧ (domain_88b55be550a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88b55be550a7_2 p c fact other
example : check_88b55be550a7_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_88b55be550a7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88b55be550a7_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第十四条　从事出租汽车运营服务的驾驶员，应当具备下列条件：
（一）年龄不超过六十周岁，身体健康；
（二）取得相应的机动车驾驶证三年以上；
（三）无交通肇事犯罪、危险驾驶犯罪记录，无吸毒、饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（四）无暴力犯罪记录；
（五）市、县人民政府规定的其他条件。
符合以上条件的，应当按照有关规定向所在地市道路运输管理机构申请取得相应从业资格证后，方可从事出租汽车运营服务。
分项义务 · 「从事出租汽车运营服务的驾驶员，应当具备下列条件：」
-/
def check_88b55be550a7_14 := review .obligation 5
theorem rule_88b55be550a7_14 (xs : List Item) :
    check_88b55be550a7_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_88b55be550a7_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_88b55be550a7_14 (List.replicate 5 .yes) = .clear := by decide
example : check_88b55be550a7_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_88b55be550a7_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二十二条　从事巡游车运营服务的经营者，应当遵守下列规定：
（一）建立健全运营管理、安全生产管理、车辆技术管理、服务质量管理、培训教育、投诉处理等制度；
（二）执行规定的运价和收费标准，明码标价，公开收费项目、标准、依据，使用税务部门监制的车费票据；
（三）按照规定签订承包、经营权租赁、委托管理等合同；
（四）按照规定参加机动车安全技术检验和排放检验，保证车辆技术状况和设施完好；
（五）按照规定到法定计量检定机构检定计程计价设备；
（六）加强驾驶员的日常管理，与驾驶员签订服务质量保证协议，明确服务标准；
（七）合理安排驾驶员交接班时间，避开早、晚客流高峰，保障运力供给；
（八）不得将出租汽车交给未取得从业资格证的人员营运；
（九）按照规定投保承运人责任险和国家规定的其他强制性保险；
（十）履行法律、法规规定的其他义务。
分项义务 · 「从事巡游车运营服务的经营者，应当遵守下列规定：」
-/
def check_88b55be550a7_22 := review .obligation 10
theorem rule_88b55be550a7_22 (xs : List Item) :
    check_88b55be550a7_22 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_88b55be550a7_22 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_88b55be550a7_22 (List.replicate 10 .yes) = .clear := by decide
example : check_88b55be550a7_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_88b55be550a7_22 (List.replicate 9 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二十三条　巡游车驾驶员在营运中，应当遵守下列规定：
（一）随车携带道路运输证、从业资格证，按照规定放置服务监督卡；
（二）衣着整洁、文明礼貌、服务规范、安全行车；
（三）遵守交通法律、法规，不得在禁止停车路段停车待租、上下乘客；
（四）按照乘客指定的目的地选择合理路线，不得绕道行驶；
（五）保持车身内外整洁，设施设备完好，不得在车内吸烟；
（六）载客途中不得接听、传播与营运无关的信息；
（七）不得固定线路营运、异地营运；
（八）按照规定使用顶灯、待租、计程计价设备等营运设施、标志，计程计价设备出现故障、失准、显示不全时，不得营运载客；
（九）按照规定标准收费，并主动出具车费票据；
（十）位于车站、机场、码头等公共场所，应当在指定区域停车候客，按序排队、顺序走车，不得离开驾驶座位招揽乘客；
（十一）发现乘客遗失财物，应当及时归还失主。无法找到失主的，应当及时上交有关部门处理，不得私自留存。
分项义务 · 「巡游车驾驶员在营运中，应当遵守下列规定：」
-/
def check_88b55be550a7_23 := review .obligation 11
theorem rule_88b55be550a7_23 (xs : List Item) :
    check_88b55be550a7_23 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_88b55be550a7_23 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_88b55be550a7_23 (List.replicate 11 .yes) = .clear := by decide
example : check_88b55be550a7_23 (List.replicate 11 .unknown) = .pending := by decide
example : check_88b55be550a7_23 (List.replicate 10 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二十七条　巡游车驾驶员从事电召服务的，应当遵守下列规定：
（一）在不影响行车安全的状态下操作电召服务终端设备，乘客上车后，应当将电召服务终端设备调到静音状态；
（二）在车站、机场、码头等公共场所排队候客时，不得开启电召服务终端设备揽客；
（三）按照规定开启电召服务标志或者暂停营运标志，并按照约定时间到达约定地点；
（四）接受电召服务预约后，及时主动与乘客联系确认上车时间、地点等信息；乘客上车后，驾驶员应当向电召服务平台发送乘客上车确认信息；
（五）电召服务收费应当符合巡游车运价管理规定，不得违反规定加价、议价。
分项义务 · 「巡游车驾驶员从事电召服务的，应当遵守下列规定：」
-/
def check_88b55be550a7_27 := review .obligation 5
theorem rule_88b55be550a7_27 (xs : List Item) :
    check_88b55be550a7_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_88b55be550a7_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_88b55be550a7_27 (List.replicate 5 .yes) = .clear := by decide
example : check_88b55be550a7_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_88b55be550a7_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二十八条　乘客使用巡游车电召服务的，应当遵守下列规定：
（一）提出约车信息时应当主动提供用车时间、联系方式、出发地和目的地；
（二）按照约定时间和地点等候车辆，按时上车；
（三）因故取消巡游车电召服务的，应当及时告知服务平台。
分项义务 · 「乘客使用巡游车电召服务的，应当遵守下列规定：」
-/
def check_88b55be550a7_28 := review .obligation 3
theorem rule_88b55be550a7_28 (xs : List Item) :
    check_88b55be550a7_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_88b55be550a7_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_88b55be550a7_28 (List.replicate 3 .yes) = .clear := by decide
example : check_88b55be550a7_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_88b55be550a7_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第三十条　从事网约车运营服务的经营者，应当遵守下列规定：
（一）承担承运人责任，保障乘客、驾驶员合法权益；
（二）网约车服务平台运行可靠，提供二十四小时不间断服务；
（三）建立健全运营管理、安全生产管理、车辆技术管理、服务质量管理、培训教育、服务评价、投诉处理等制度；
（四）保证提供服务的车辆和驾驶员符合运营相关标准、条件，依法取得相关运营服务证件；
（五）对车辆运行和服务过程动态监控，保证线上登记与线下实际提供服务车辆、驾驶员一致；
（六）合理确定网约车运价，公示计程计价方式、收费项目和服务标准，使用税务部门监制的收费票据；
（七）按照规定投保承运人责任险和国家规定的其他强制性保险；
（八）依法采集、保存、使用网络数据，加强数据保护和安全管理；
（九）按照规定提供服务车辆、驾驶员的信息，配合道路运输管理机构依法调取查阅相关数据信息；
（十）履行法律、法规规定的其他义务。
分项义务 · 「从事网约车运营服务的经营者，应当遵守下列规定：」
-/
def check_88b55be550a7_30 := review .obligation 10
theorem rule_88b55be550a7_30 (xs : List Item) :
    check_88b55be550a7_30 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_88b55be550a7_30 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_88b55be550a7_30 (List.replicate 10 .yes) = .clear := by decide
example : check_88b55be550a7_30 (List.replicate 10 .unknown) = .pending := by decide
example : check_88b55be550a7_30 (List.replicate 9 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第三十一条　网约车驾驶员在营运中，应当遵守下列规定：
（一）随车携带道路运输证、从业资格证；
（二）衣着整洁、文明礼貌、服务规范、安全行车；
（三）遵守交通法律、法规，不得在禁止停车路段停车待租、上下乘客，不得巡游揽客；
（四）约车成功后主动与乘客联系，确认上车时间、地点等信息；
（五）根据网约车服务平台规划线路或者乘客意愿选择合理路线，不得绕道行驶；
（六）不得固定线路营运、异地营运；
（七）保持车身内外整洁，设施设备完好，不得在车内吸烟；
（八）不得对举报、投诉其服务质量或者对其服务作出不满意评价的乘客实施报复行为。
分项义务 · 「网约车驾驶员在营运中，应当遵守下列规定：」
-/
def check_88b55be550a7_31 := review .obligation 8
theorem rule_88b55be550a7_31 (xs : List Item) :
    check_88b55be550a7_31 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_88b55be550a7_31 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_88b55be550a7_31 (List.replicate 8 .yes) = .clear := by decide
example : check_88b55be550a7_31 (List.replicate 8 .unknown) = .pending := by decide
example : check_88b55be550a7_31 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第三十七条　从事汽车租赁服务的车辆，应当符合下列规定：
（一）行驶牌证齐全有效且为汽车租赁服务经营者所有；
（二）按照国家规定办理相应的保险；
（三）安装车辆定位装置；
（四）技术性能良好，符合安全行驶条件；
（五）车内配备有效的车用灭火器、故障车警示标志牌和必要的维修工具等。
从事汽车租赁服务的车辆，不得设置顶灯、待租、计程计价设备、线路牌等出租汽车、班车或者包车营运设施、标志。
分项义务 · 「从事汽车租赁服务的车辆，应当符合下列规定：」
-/
def check_88b55be550a7_37 := review .obligation 5
theorem rule_88b55be550a7_37 (xs : List Item) :
    check_88b55be550a7_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_88b55be550a7_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_88b55be550a7_37 (List.replicate 5 .yes) = .clear := by decide
example : check_88b55be550a7_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_88b55be550a7_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第三十八条　汽车租赁服务承租人，应当遵守下列规定：
（一）随车携带承租车辆的相关证件；
（二）爱护车辆及其附属设施，按照操作规范驾驶车辆；
（三）不得将承租车辆抵押、变卖；
（四）不得将承租车辆转交给未取得有效机动车驾驶证的人驾驶；
（五）不得擅自转租或者利用承租的车辆从事其他道路运输经营活动；
（六）法律、法规规定的其他情形。
分项义务 · 「汽车租赁服务承租人，应当遵守下列规定：」
-/
def check_88b55be550a7_38 := review .obligation 6
theorem rule_88b55be550a7_38 (xs : List Item) :
    check_88b55be550a7_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_88b55be550a7_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_88b55be550a7_38 (List.replicate 6 .yes) = .clear := by decide
example : check_88b55be550a7_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_88b55be550a7_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文
第二条　在本省行政区域内从事与促进就业相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事与促进就业相关的活动，适用本条例。」
-/
def domain_baf4a6cf44c1_2 : Domain := ⟨"辽宁省", "", "从事与促进就业相关的活动", false⟩
def check_baf4a6cf44c1_2 := route domain_baf4a6cf44c1_2
theorem rule_baf4a6cf44c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_baf4a6cf44c1_2 p c fact other = .included ↔ territory domain_baf4a6cf44c1_2 p c ∧
    fact domain_baf4a6cf44c1_2.subject = .yes ∧ (domain_baf4a6cf44c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_baf4a6cf44c1_2 p c fact other
example : check_baf4a6cf44c1_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_baf4a6cf44c1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_baf4a6cf44c1_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文
第二条　在本省行政区域内从事市场中介服务，以及对市场中介组织及其从业人员的监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事市场中介服务，以及对市场中介组织及其从业人员的监督管理，适用本条例。」
-/
def domain_08781e342b86_2 : Domain := ⟨"辽宁省", "", "从事市场中介服务，以及对市场中介组织及其从业人员的监督管理", false⟩
def check_08781e342b86_2 := route domain_08781e342b86_2
theorem rule_08781e342b86_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_08781e342b86_2 p c fact other = .included ↔ territory domain_08781e342b86_2 p c ∧
    fact domain_08781e342b86_2.subject = .yes ∧ (domain_08781e342b86_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_08781e342b86_2 p c fact other
example : check_08781e342b86_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_08781e342b86_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_08781e342b86_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文
第二十条　工程竣工必须符合下列要求：
（一）完成工程设计和合同中规定的各项内容；
（二）工程质量符合国家和省有关建设工程质量标准，达到设计文件和合同要求；
（三）具有完整的工程技术档案和竣工图。
分项义务 · 「工程竣工必须符合下列要求：」
-/
def check_9b8b0c46fd08_20 := review .obligation 3
theorem rule_9b8b0c46fd08_20 (xs : List Item) :
    check_9b8b0c46fd08_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9b8b0c46fd08_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9b8b0c46fd08_20 (List.replicate 3 .yes) = .clear := by decide
example : check_9b8b0c46fd08_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_9b8b0c46fd08_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文
第二十四条　工程使用的建筑材料、构配件及设备质量，必须符合下列要求：
（一）达到有关技术标准和购销合同规定的质量要求；
（二）有检验机构或者检验人员签字的产品检验合格证明；
（三）实行生产许可证制度的产品，有许可证标志、编号、批准日期、有效期限；
（四）国家和省有关产品质量的其他要求。
分项义务 · 「工程使用的建筑材料、构配件及设备质量，必须符合下列要求：」
-/
def check_9b8b0c46fd08_24 := review .obligation 4
theorem rule_9b8b0c46fd08_24 (xs : List Item) :
    check_9b8b0c46fd08_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9b8b0c46fd08_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9b8b0c46fd08_24 (List.replicate 4 .yes) = .clear := by decide
example : check_9b8b0c46fd08_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_9b8b0c46fd08_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文
第十条　志愿者应当履行下列义务：
（一）提供本人真实、准确、完整的身份、服务技能、服务时间、联系方式等基本信息；
（二）接受必要的志愿服务培训；
（三）履行志愿服务承诺或者志愿服务协议约定的义务；
（四）不得泄露在志愿服务活动中获悉的个人隐私等依法受保护的信息；
（五）不得利用志愿者身份从事以营利为目的的活动或者违背社会公德的活动；
（六）参加志愿服务组织的，遵守志愿服务组织的章程和管理制度；
（七）在志愿服务活动中接受所在的志愿服务组织的安排和管理；
（八）因故退出志愿服务活动或者不能完成志愿服务活动时，应当及时告知志愿服务组织或者志愿服务对象；
（九）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_64cbf5323ab4_10 := review .obligation 9
theorem rule_64cbf5323ab4_10 (xs : List Item) :
    check_64cbf5323ab4_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_64cbf5323ab4_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_64cbf5323ab4_10 (List.replicate 9 .yes) = .clear := by decide
example : check_64cbf5323ab4_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_64cbf5323ab4_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文
第十一条　文化市场经营者应当遵守下列规定：
（一）在经营场所公示法律、法规规定的有关证照；
（二）依法接受有关部门管理、培训；
（三）依照批准的项目开展经营活动；
（四）不得以色情或者变相色情的方式提供服务；
（五）禁止赌博；
（六）不得噪声扰民、污染环境和妨碍交通；
（七）灯光、音响、消防、卫生及其他经营设施应当符合有关规定，不许设置封闭、重叠包厢；
（八）依法诚信经营，缴纳税费；
（九）遵守法律、法规的其他有关规定。
分项义务 · 「文化市场经营者应当遵守下列规定：」
-/
def check_808fd3eea8c1_11 := review .obligation 9
theorem rule_808fd3eea8c1_11 (xs : List Item) :
    check_808fd3eea8c1_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_808fd3eea8c1_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_808fd3eea8c1_11 (List.replicate 9 .yes) = .clear := by decide
example : check_808fd3eea8c1_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_808fd3eea8c1_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文
第十八条　文化市场管理人员应当遵守下列规定：
（一）忠于职守，不徇私情，严格按照法律、法规的规定执行公务；
（二）不得利用职权和工作的便利向经营者索取或者变相索取财物；
（三）不得干涉经营者的合法经营活动；
（四）不得开办文化市场经营场所或者参与文化市场经营活动。
分项义务 · 「文化市场管理人员应当遵守下列规定：」
-/
def check_808fd3eea8c1_18 := review .obligation 4
theorem rule_808fd3eea8c1_18 (xs : List Item) :
    check_808fd3eea8c1_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_808fd3eea8c1_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_808fd3eea8c1_18 (List.replicate 4 .yes) = .clear := by decide
example : check_808fd3eea8c1_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_808fd3eea8c1_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文
第二条　本省行政区域内文明行为促进及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内文明行为促进及其相关活动，适用本条例。」
-/
def domain_20b8f0a91543_2 : Domain := ⟨"辽宁省", "", "文明行为促进及其相关活动", false⟩
def check_20b8f0a91543_2 := route domain_20b8f0a91543_2
theorem rule_20b8f0a91543_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20b8f0a91543_2 p c fact other = .included ↔ territory domain_20b8f0a91543_2 p c ∧
    fact domain_20b8f0a91543_2.subject = .yes ∧ (domain_20b8f0a91543_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20b8f0a91543_2 p c fact other
example : check_20b8f0a91543_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_20b8f0a91543_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20b8f0a91543_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文
第二十五条　旅游者应当履行下列义务：
(一)遵守法律、法规、社会公德和旅游文明行为公约；
(二)尊重旅游地的民族风俗习惯和宗教信仰；
(三)爱护文物古迹和旅游设施，不得在景区或者设施上乱刻、涂污等；
(四)遵守公共秩序、保护景区的环境卫生，不得乱扔垃圾、大声喧哗、随地吐痰和便溺；
(五)听从旅行社、导游、领队的安全提示，服从安全要求，配合导游的正常工作；
(六)法律、法规规定和合同约定的其他义务。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_590508e1bd80_25 := review .obligation 6
theorem rule_590508e1bd80_25 (xs : List Item) :
    check_590508e1bd80_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_590508e1bd80_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_590508e1bd80_25 (List.replicate 6 .yes) = .clear := by decide
example : check_590508e1bd80_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_590508e1bd80_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文
第三十三条　旅游景区应当遵守下列规定：
（一）在景区醒目位置，公示门票价格、另行服务收费项目的价格、特殊群体优惠范围及标准、投诉电话等相关内容；
（二）景区内有多处景观或者游览项目的，应当分别设置单项门票和价格低于单项门票价格总和的联票、套票，并向旅游者公示，由旅游者自主选择购买，不得强行出售联票、套票，或者以有偿搭配其他产品、服务的方式售票；
（三）设置投诉站，及时处理旅游者投诉，接受旅游者监督；
（四）按照法律、法规及有关规定，对未成年人、在校学生、老年人、残疾人、现役军人等特定对象减免门票收费。
分项义务 · 「旅游景区应当遵守下列规定：」
-/
def check_590508e1bd80_33 := review .obligation 4
theorem rule_590508e1bd80_33 (xs : List Item) :
    check_590508e1bd80_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_590508e1bd80_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_590508e1bd80_33 (List.replicate 4 .yes) = .clear := by decide
example : check_590508e1bd80_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_590508e1bd80_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文
第三条　本省行政区域内机动车污染的防治，适用本条例。
地域和事项 · 「本省行政区域内机动车污染的防治，适用本条例。」
-/
def domain_0d77b392756f_3 : Domain := ⟨"辽宁省", "", "机动车污染的防治", false⟩
def check_0d77b392756f_3 := route domain_0d77b392756f_3
theorem rule_0d77b392756f_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d77b392756f_3 p c fact other = .included ↔ territory domain_0d77b392756f_3 p c ∧
    fact domain_0d77b392756f_3.subject = .yes ∧ (domain_0d77b392756f_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d77b392756f_3 p c fact other
example : check_0d77b392756f_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_0d77b392756f_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d77b392756f_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文
第十七条　机动车排放检验机构应当遵守下列规定：
（一）按照规定的检验方法、技术规范和排放标准进行检验，出具真实、准确的检验报告；
（二）检验设备应当按照国家有关规定，经法定计量检定机构周期检定合格；
（三）向生态环境主管部门实时传送检验数据；
（四）执行省发展改革部门核定的机动车污染物排放检验收费标准；
（五）建立机动车污染物排放检验档案；
（六）法律、法规规定的其他事项。
机动车排放检验机构应当公开检验资质、制度、程序、方法，以及污染物排放限值、收费标准、监督投诉电话等，接受社会监督。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_0d77b392756f_17 := review .obligation 6
theorem rule_0d77b392756f_17 (xs : List Item) :
    check_0d77b392756f_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0d77b392756f_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0d77b392756f_17 (List.replicate 6 .yes) = .clear := by decide
example : check_0d77b392756f_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_0d77b392756f_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第十条　村民选举委员会履行下列职责：
（一）宣传、执行并组织村民学习有关选举的法律、法规；
（二）制定选举实施方案，提请村民会议或者村民代表会议讨论通过；
（三）负责选民登记，审查选民资格，公布选民名单；
（四）组织选民直接推选候选人，公布候选人名单；
（五）提名和培训监票人、计票人；
（六）确定选举日期、投票方法和选举地点；
（七）组织投票选举，公布选举结果；
（八）解答选民询问，受理选民申诉；
（九）总结上报选举情况，整理建立选举工作档案；
（十）办理选举工作的其他事项。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_444f7ceef8f3_10 := review .obligation 10
theorem rule_444f7ceef8f3_10 (xs : List Item) :
    check_444f7ceef8f3_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_444f7ceef8f3_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_444f7ceef8f3_10 (List.replicate 10 .yes) = .clear := by decide
example : check_444f7ceef8f3_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_444f7ceef8f3_10 (List.replicate 9 .no) = .wrongCount := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第四十条　对有下列行为之一的，村民有权向乡人民代表大会和乡人民政府，或者县人民代表大会常务委员会和县人民政府及其有关主管部门举报，由乡级或者县级人民政府负责调查并依法处理：
（一）以暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等不正当手段，妨害选民行使选举权和被选举权，破坏村民委员会选举的；
（二）对检举村民委员会选举中违法行为的村民或者对提出罢免村民委员会成员要求的村民进行压制、打击、报复的；
（三）破坏村民委员会选举的其他违法行为。
以暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等不正当手段当选村民委员会成员的，由乡人民政府或者县级人民政府宣布其当选无效。违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
列举情形之一 · 「对有下列行为之一的，村民有权向乡人民代表大会和乡人民政府，或者县人民代表大会常务委员会和县人民政府及其有关主管部门举报，由乡级或者县级人民政府负责调查并依法处理：」
-/
def check_444f7ceef8f3_40 := review .alternative 3
theorem rule_444f7ceef8f3_40 (xs : List Item) :
    check_444f7ceef8f3_40 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_444f7ceef8f3_40 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_444f7ceef8f3_40 (List.replicate 3 .no) = .clear := by decide
example : check_444f7ceef8f3_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_444f7ceef8f3_40 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第二条　本省行政区域内从事林业有害生物预防、检疫、除治及监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内从事林业有害生物预防、检疫、除治及监督管理活动，适用本条例。」
-/
def domain_a57b32c2d1d4_2 : Domain := ⟨"辽宁省", "", "从事林业有害生物预防、检疫、除治及监督管理活动", false⟩
def check_a57b32c2d1d4_2 := route domain_a57b32c2d1d4_2
theorem rule_a57b32c2d1d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a57b32c2d1d4_2 p c fact other = .included ↔ territory domain_a57b32c2d1d4_2 p c ∧
    fact domain_a57b32c2d1d4_2.subject = .yes ∧ (domain_a57b32c2d1d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a57b32c2d1d4_2 p c fact other
example : check_a57b32c2d1d4_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_a57b32c2d1d4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a57b32c2d1d4_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_d721387f8041_2 : Domain := ⟨"辽宁省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_d721387f8041_2 := route domain_d721387f8041_2
theorem rule_d721387f8041_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d721387f8041_2 p c fact other = .included ↔ territory domain_d721387f8041_2 p c ∧
    fact domain_d721387f8041_2.subject = .yes ∧ (domain_d721387f8041_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d721387f8041_2 p c fact other
example : check_d721387f8041_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_d721387f8041_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d721387f8041_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文
第八条　省、市、县档案主管部门主管本行政区域内的档案工作，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定本行政区域档案事业发展规划和档案工作制度规范，并组织实施；
（三）监督、指导本行政区域档案工作，对有关法律、法规、规章和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）推动档案理论与科学技术研究，健全档案科研成果转化应用机制；
（五）组织开展档案宣传教育、档案工作人员培训；
（六）组织、指导、推动档案信息化建设。
乡镇人民政府、街道办事处应当贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全档案工作制度规范；指定人员管理本机关档案，并按照规定向有关档案馆移交档案；监督、指导所属单位以及基层群众性自治组织等的档案工作。
分项义务 · 「省、市、县档案主管部门主管本行政区域内的档案工作，依法履行下列职责：」
-/
def check_d721387f8041_8 := review .obligation 6
theorem rule_d721387f8041_8 (xs : List Item) :
    check_d721387f8041_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d721387f8041_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d721387f8041_8 (List.replicate 6 .yes) = .clear := by decide
example : check_d721387f8041_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_d721387f8041_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文
第九条　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全本单位档案工作制度规范；
（二）统一管理本单位的档案，明确归档范围和保管期限，制定档案分类方案，指导本单位相关材料的形成、积累、整理和归档，并按照规定向有关档案馆移交档案；
（三）监督、指导所属单位的档案工作。
分项义务 · 「机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，依法履行下列职责：」
-/
def check_d721387f8041_9 := review .obligation 3
theorem rule_d721387f8041_9 (xs : List Item) :
    check_d721387f8041_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d721387f8041_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d721387f8041_9 (List.replicate 3 .yes) = .clear := by decide
example : check_d721387f8041_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_d721387f8041_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文
第十条　本条例所称档案馆包括国家档案馆、部门档案馆和企业事业单位档案馆。其中，国家档案馆包括综合档案馆和专门档案馆。
国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）通过接收以及接受捐献、购买、代存等方式收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能。
按照国家有关规定设置的其他各类档案馆，参照前款规定依法履行相应职责。
分项义务 · 「国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_d721387f8041_10 := review .obligation 4
theorem rule_d721387f8041_10 (xs : List Item) :
    check_d721387f8041_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d721387f8041_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d721387f8041_10 (List.replicate 4 .yes) = .clear := by decide
example : check_d721387f8041_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_d721387f8041_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第二条　本省行政区域内水利工程的建设、运行、管理和保护，适用本条例。
本条例所称水利工程，是指水库（水电站）、堤防、输水管道（隧洞）、灌溉排水渠道、水闸、泵站、渡槽、塘坝等工程及其附属设施。
城乡供水、水文、水土保持和航道等工程的建设、管理以及农田建设管理，依照有关法律法规执行。
地域和事项 · 「本省行政区域内水利工程的建设、运行、管理和保护，适用本条例。」
-/
def domain_9e757a629462_2 : Domain := ⟨"辽宁省", "", "水利工程的建设、运行、管理和保护", false⟩
def check_9e757a629462_2 := route domain_9e757a629462_2
theorem rule_9e757a629462_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e757a629462_2 p c fact other = .included ↔ territory domain_9e757a629462_2 p c ∧
    fact domain_9e757a629462_2.subject = .yes ∧ (domain_9e757a629462_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e757a629462_2 p c fact other
example : check_9e757a629462_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_9e757a629462_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e757a629462_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文
第二十一条　纳入水土保持方案的水土保持设施建设，应当遵守下列规定：
（一）与主体工程同时编制水土保持设施初步设计和施工图设计；
（二）纳入主体工程实施计划，与主体工程同时建设；
（三）生产建设项目竣工验收时，水土保持设施由水行政主管部门负责验收。分期建设的生产建设项目，其水土保持设施应当分期同步验收。未进行水土保持设施验收或者验收不合格的，生产建设项目不得投产使用。
分项义务 · 「纳入水土保持方案的水土保持设施建设，应当遵守下列规定：」
-/
def check_f7223c0aa50d_21 := review .obligation 3
theorem rule_f7223c0aa50d_21 (xs : List Item) :
    check_f7223c0aa50d_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f7223c0aa50d_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f7223c0aa50d_21 (List.replicate 3 .yes) = .clear := by decide
example : check_f7223c0aa50d_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_f7223c0aa50d_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文
第二条　在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料的汇交、保管与使用，水文设施与水文监测环境的保护等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料的汇交、保管与使用，水文设施与水文监测环境的保护等活动，适用本条例。」
-/
def domain_5448d1d67fce_2 : Domain := ⟨"辽宁省", "", "从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料的汇交、保管与使用，水文设施与水文监测环境的保护等活动", false⟩
def check_5448d1d67fce_2 := route domain_5448d1d67fce_2
theorem rule_5448d1d67fce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5448d1d67fce_2 p c fact other = .included ↔ territory domain_5448d1d67fce_2 p c ∧
    fact domain_5448d1d67fce_2.subject = .yes ∧ (domain_5448d1d67fce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5448d1d67fce_2 p c fact other
example : check_5448d1d67fce_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_5448d1d67fce_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5448d1d67fce_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第十七条　企业事业单位和其他生产经营者应当保持水污染防治设施的正常运行，不得擅自拆除或者闲置水污染防治设施，并不得有下列行为：
（一）将部分或者全部污水不经过水污染防治设施处理而直接排入环境；
（二）将未处理达标的污水从水污染防治设施的中间工序引出直接排入环境；
（三）无正当理由将部分或者全部水污染防治设施停止运行；
（四）违反操作规程使用水污染防治设施，或者不按照规程进行检查和维修，致使水污染防治设施不能正常运行；
（五）其他不正常运行水污染防治设施排放水污染物的行为。
水污染防治设施因异常情况影响处理效果或者停止运行可能导致出水水质超标的，企业事业单位和其他生产经营者应当立即采取应急处理措施，并向当地生态环境主管部门报告。生态环境主管部门接到报告后，应当及时核查处理。
分项禁止 · 「企业事业单位和其他生产经营者应当保持水污染防治设施的正常运行，不得擅自拆除或者闲置水污染防治设施，并不得有下列行为：」
-/
def check_759fe2726129_17 := review .prohibition 5
theorem rule_759fe2726129_17 (xs : List Item) :
    check_759fe2726129_17 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_759fe2726129_17 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_759fe2726129_17 (List.replicate 5 .no) = .clear := by decide
example : check_759fe2726129_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_759fe2726129_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第三十六条　在饮用水水源一级保护区内禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置排污口；
（三）从事畜禽养殖、网箱养殖、旅游、游泳、垂钓活动；
（四）新增农业种植和经济林；
（五）法律、法规规定的其他可能污染一级保护区内饮用水水体的活动。
已建成的与供水设施和保护水源无关的建设项目，由省、市、县人民政府责令拆除或者关闭；已有的工业和生活排污口，由省、市、县人民政府责令拆除、关闭或者迁出；已有的农业种植和经济林，省、市、县人民政府及其有关部门应当严格控制化肥、农药等非点源污染，并引导其逐步退出。
分项禁止 · 「在饮用水水源一级保护区内禁止下列行为：」
-/
def check_759fe2726129_36 := review .prohibition 5
theorem rule_759fe2726129_36 (xs : List Item) :
    check_759fe2726129_36 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_759fe2726129_36 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_759fe2726129_36 (List.replicate 5 .no) = .clear := by decide
example : check_759fe2726129_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_759fe2726129_36 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
