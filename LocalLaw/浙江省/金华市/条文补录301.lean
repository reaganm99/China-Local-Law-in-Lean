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

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文
第二条　本市行政区域内金华两头乌猪保护传承、产业发展及其监督管理活动，适用本条例。
本条例所称的金华两头乌猪（以下简称金华两头乌），是指列入《国家级畜禽遗传资源保护名录》的“金华猪”，原产于金衢盆地，头颈部和臀尾部为黑色，其余部分为白色，在黑白相交处有黑皮白毛“晕”带，具有性成熟早、繁殖力高、耐粗饲料、皮薄骨细、肉质细嫩等特性的珍稀地方猪种，是制作金华火腿的优质原料。
地域和事项 · 「本市行政区域内金华两头乌猪保护传承、产业发展及其监督管理活动，适用本条例。」
-/
def domain_97f0a9cbc776_2 : Domain := ⟨"浙江省", "金华市", "金华两头乌猪保护传承、产业发展及其监督管理活动", false⟩
def check_97f0a9cbc776_2 := route domain_97f0a9cbc776_2
theorem rule_97f0a9cbc776_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97f0a9cbc776_2 p c fact other = .included ↔ territory domain_97f0a9cbc776_2 p c ∧
    fact domain_97f0a9cbc776_2.subject = .yes ∧ (domain_97f0a9cbc776_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97f0a9cbc776_2 p c fact other
example : check_97f0a9cbc776_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_97f0a9cbc776_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97f0a9cbc776_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文
第五条　金华双龙风景名胜区管理机构负责金华双龙风景名胜区的建设、保护、利用和管理工作，履行下列职责：
（一）宣传贯彻有关法律、法规和政策；
（二）参与编制并组织实施风景名胜区规划；
（三）保护风景名胜资源及其生态环境，组织引导实施绿色生态建设，合理开发利用风景名胜资源；
（四）建设、维护和管理风景名胜区内的基础设施和公共服务设施，改善游览服务条件；
（五）制定风景名胜区的游览、观光等公共守则，负责风景名胜区内游览秩序、环境卫生、商业和服务业的管理；
（六）负责风景名胜区品牌推广、形象策划和对外宣传；
（七）编制和实施相关的应急预案；
（八）负责风景名胜区名胜资源和档案资料的收集、保存、查询和利用；
（九）支持风景名胜区内的集体经济组织和村（居）民因地制宜发展生态农业、旅游休闲、健康养生等相关产业，促进增收致富；
（十）法律、法规规定和市人民政府依法授予的其他职责。
分项义务 · 「金华双龙风景名胜区管理机构负责金华双龙风景名胜区的建设、保护、利用和管理工作，履行下列职责：」
-/
def check_acbe2022b5f8_5 := review .obligation 10
theorem rule_acbe2022b5f8_5 (xs : List Item) :
    check_acbe2022b5f8_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_acbe2022b5f8_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_acbe2022b5f8_5 (List.replicate 10 .yes) = .clear := by decide
example : check_acbe2022b5f8_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_acbe2022b5f8_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文
第二条　本市行政区域内“后陈经验”传承发展及其相关工作，适用本条例。
本条例所称“后陈经验”，是指二十一世纪初发端于金华市武义县后陈村，在设立村民委员会的基础上，通过建立村务监督委员会、制定村务监督制度、完善村务管理制度，规范村级权力运行，保障村策村民定、村务村民理、村事村民管，践行全过程人民民主的基层治理模式。
地域和事项 · 「本市行政区域内“后陈经验”传承发展及其相关工作，适用本条例。」
-/
def domain_57f679e08763_2 : Domain := ⟨"浙江省", "金华市", "“后陈经验”传承发展及其相关工作", false⟩
def check_57f679e08763_2 := route domain_57f679e08763_2
theorem rule_57f679e08763_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57f679e08763_2 p c fact other = .included ↔ territory domain_57f679e08763_2 p c ∧
    fact domain_57f679e08763_2.subject = .yes ∧ (domain_57f679e08763_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57f679e08763_2 p c fact other
example : check_57f679e08763_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_57f679e08763_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57f679e08763_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文
第二条　本市行政区域内企业科技创新促进工作，适用本条例。
本条例所称企业科技创新，是指企业通过技术研发、成果转化和应用实践，创造新技术、新产品、新服务、新模式，以提升全要素生产率和市场竞争力的系统性活动。
地域和事项 · 「本市行政区域内企业科技创新促进工作，适用本条例。」
-/
def domain_c1dca7bc2f89_2 : Domain := ⟨"浙江省", "金华市", "企业科技创新促进工作", false⟩
def check_c1dca7bc2f89_2 := route domain_c1dca7bc2f89_2
theorem rule_c1dca7bc2f89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1dca7bc2f89_2 p c fact other = .included ↔ territory domain_c1dca7bc2f89_2 p c ∧
    fact domain_c1dca7bc2f89_2.subject = .yes ∧ (domain_c1dca7bc2f89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1dca7bc2f89_2 p c fact other
example : check_c1dca7bc2f89_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_c1dca7bc2f89_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1dca7bc2f89_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第二条　本市行政区域内传统村落的申报、认定、规划、保护和利用，适用本条例。
本条例所称传统村落，是指形成较早，拥有物质形态和非物质形态文化遗产，具有较高的历史、文化等价值，能较完整体现传统风貌和地域文化特色，列入国家级、省级和市级传统村落名录的村落。
地域和事项 · 「本市行政区域内传统村落的申报、认定、规划、保护和利用，适用本条例。」
-/
def domain_caf39de3900f_2 : Domain := ⟨"浙江省", "金华市", "传统村落的申报、认定、规划、保护和利用", false⟩
def check_caf39de3900f_2 := route domain_caf39de3900f_2
theorem rule_caf39de3900f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_caf39de3900f_2 p c fact other = .included ↔ territory domain_caf39de3900f_2 p c ∧
    fact domain_caf39de3900f_2.subject = .yes ∧ (domain_caf39de3900f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_caf39de3900f_2 p c fact other
example : check_caf39de3900f_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_caf39de3900f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_caf39de3900f_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文
第九条　申报市级传统村落应当提交下列材料：
（一）历史沿革、基本情况、地方特色和重要人物、事件等的说明；
（二）不可移动文物、历史建筑、传统建筑的清单、说明；
（三）选址格局和历史风貌的现状、文献资料；
（四）非物质文化遗产项目和传统文化资源情况说明；
（五）已采取的保护措施以及拟保护的范围、目标和要求；
（六）村民会议或者村民代表会议同意申报的意见；
（七）其他需要提交的材料。
分项义务 · 「申报市级传统村落应当提交下列材料：」
-/
def check_caf39de3900f_9 := review .obligation 7
theorem rule_caf39de3900f_9 (xs : List Item) :
    check_caf39de3900f_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_caf39de3900f_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_caf39de3900f_9 (List.replicate 7 .yes) = .clear := by decide
example : check_caf39de3900f_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_caf39de3900f_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文
第十六条　养犬人应当依法养犬、文明养犬，遵守公共秩序，维护社会公德。饲养犬只不得妨害他人生活，不得破坏环境卫生和公共设施。鼓励养犬人对饲养的犬只实施绝育手术。养犬应当遵守下列规范：
（一）在重点管理区携带犬只外出时，应当为犬只佩戴犬牌；
（二）除残疾人携带服务犬外，携带犬只外出时，应当由完全民事行为能力人使用束犬链牵领或者采取装入犬袋、犬笼等防止伤害他人的措施；携带烈性犬的，应当将犬只装入犬笼；
（三）在楼道、电梯及人员密集场所，应当采取怀抱犬只、收紧犬绳贴身携带犬只或者为犬只佩戴嘴套等措施；
（四）不得携带犬只乘坐除小型出租汽车以外的公共交通工具，携带犬只乘坐小型出租汽车时，应当征得驾驶人员的同意，残疾人携带服务犬以及符合国家、省的有关规定的除外；
（五）不得遗弃、虐待犬只或者组织、参与斗犬等虐待犬只的活动；
（六）法律、法规的其他有关规定。
分项义务 · 「养犬应当遵守下列规范：」
-/
def check_4b009fa80391_16 := review .obligation 6
theorem rule_4b009fa80391_16 (xs : List Item) :
    check_4b009fa80391_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4b009fa80391_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4b009fa80391_16 (List.replicate 6 .yes) = .clear := by decide
example : check_4b009fa80391_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_4b009fa80391_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文
第十三条　村（居）民委员会负责本村（社区）生活垃圾分类投放管理工作，履行下列职责：
（一）按照要求设置生活垃圾分类收集容器；
（二）明确生活垃圾分类收集的时间和地点；
（三）督促生活垃圾分类投放，对不符合分类投放要求的行为进行指导、劝告；
（四）督促垃圾分拣员或者垃圾收集、运输经营者，对本村（社区）不会烂垃圾进行二次分类投放。
分项义务 · 「村（居）民委员会负责本村（社区）生活垃圾分类投放管理工作，履行下列职责：」
-/
def check_d597e9f794cd_13 := review .obligation 4
theorem rule_d597e9f794cd_13 (xs : List Item) :
    check_d597e9f794cd_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d597e9f794cd_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d597e9f794cd_13 (List.replicate 4 .yes) = .clear := by decide
example : check_d597e9f794cd_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_d597e9f794cd_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文
第十七条　垃圾收集、运输作业应当遵守下列规定：
（一）禁止将已分类投放的生活垃圾混合收集；禁止将已分类收集的生活垃圾混合运输；
（二）使用密闭、具备分类收贮生活垃圾功能的作业车辆，或者按照分类后不同的生活垃圾类别分别配置相应的作业车辆；
（三）在作业车辆上标示明显的分类标识，并保持作业车辆功能完好、外观整洁；
（四）及时清扫作业场地，保持垃圾收集容器、集中存放点、转运站及周边环境干净整洁；
（五）使用密闭的收集容器、运输工具收集、运输生活垃圾，运输过程中不得沿途丢弃、遗撒生活垃圾以及滴漏污水；
（六）将分类垃圾分别运送至垃圾集中存放点、转运站或者相应的回收网点、处置场所。
分项义务 · 「垃圾收集、运输作业应当遵守下列规定：」
-/
def check_d597e9f794cd_17 := review .obligation 6
theorem rule_d597e9f794cd_17 (xs : List Item) :
    check_d597e9f794cd_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d597e9f794cd_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d597e9f794cd_17 (List.replicate 6 .yes) = .clear := by decide
example : check_d597e9f794cd_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_d597e9f794cd_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文
第六十八条　国家机关、社会团体、企业事业组织以及公民发现本市地方性法规的内容有下列情形之一的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议：
（一）同宪法、法律、行政法规和本省的地方性法规相抵触的；
（二）与本市其他地方性法规不协调的；
（三）不适应新的形势要求的。
常务委员会各工作委员会应当根据各自职责范围分别对有关地方性法规定期进行清理。发现本市地方性法规的内容有前款所列情形之一的，应当及时提出处理意见。
地方性法规清理情况以及处理意见应当向主任会议报告。经主任会议同意的地方性法规清理意见，作为立法规划和年度立法计划编制和调整的依据。
列举情形之一 · 「国家机关、社会团体、企业事业组织以及公民发现本市地方性法规的内容有下列情形之一的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议：」
-/
def check_9b09218cc756_68 := review .alternative 3
theorem rule_9b09218cc756_68 (xs : List Item) :
    check_9b09218cc756_68 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9b09218cc756_68 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9b09218cc756_68 (List.replicate 3 .no) = .clear := by decide
example : check_9b09218cc756_68 (List.replicate 3 .unknown) = .pending := by decide
example : check_9b09218cc756_68 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文
第二条　本市行政区域内婺剧的保护、传承、发展及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内婺剧的保护、传承、发展及其监督管理活动，适用本条例。」
-/
def domain_cf9ac6fcf076_2 : Domain := ⟨"浙江省", "金华市", "婺剧的保护、传承、发展及其监督管理活动", false⟩
def check_cf9ac6fcf076_2 := route domain_cf9ac6fcf076_2
theorem rule_cf9ac6fcf076_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf9ac6fcf076_2 p c fact other = .included ↔ territory domain_cf9ac6fcf076_2 p c ∧
    fact domain_cf9ac6fcf076_2.subject = .yes ∧ (domain_cf9ac6fcf076_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf9ac6fcf076_2 p c fact other
example : check_cf9ac6fcf076_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_cf9ac6fcf076_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf9ac6fcf076_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文
第二条　本市行政区域内的居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭成员承担赡养、扶养义务为基础，以村（社区）服务为依托，由政府基本公共服务、企业单位和社会组织专业化服务以及志愿者公益服务共同组成，为居家老年人提供的养老服务。
居家养老服务包括：
（一）助餐、助洁、助浴、助行、短期托养、日间照料、代购代缴等生活照料服务；
（二）体检、护理、康复、保健指导、慢性病防治、安宁疗护等健康护理服务；
（三）关爱探访、生活陪伴、情绪疏导、心理咨询等精神慰藉服务；
（四）文化娱乐、体育健身等文体娱乐服务；
（五）普法宣传、法律咨询、识骗防骗、安全指导、应急救援等权益保障服务；
（六）老年人需要的其他居家养老服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理，适用本条例。」
-/
def domain_1c4d12b4644d_2 : Domain := ⟨"浙江省", "金华市", "的居家养老服务及其监督管理", false⟩
def check_1c4d12b4644d_2 := route domain_1c4d12b4644d_2
theorem rule_1c4d12b4644d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c4d12b4644d_2 p c fact other = .included ↔ territory domain_1c4d12b4644d_2 p c ∧
    fact domain_1c4d12b4644d_2.subject = .yes ∧ (domain_1c4d12b4644d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c4d12b4644d_2 p c fact other
example : check_1c4d12b4644d_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_1c4d12b4644d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c4d12b4644d_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文
第六条　乡（镇）人民政府、街道办事处履行下列职责：
（一）统筹整合资源，建设管理居家养老服务设施；
（二）落实政府购买服务、经费补助等扶持政策；
（三）指导、监督村（社区）居家养老服务工作；
（四）协助做好老年人能力评估、服务质量评估等工作；
（五）其他依法应当履行的职责。
分项义务 · 「乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_1c4d12b4644d_6 := review .obligation 5
theorem rule_1c4d12b4644d_6 (xs : List Item) :
    check_1c4d12b4644d_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1c4d12b4644d_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1c4d12b4644d_6 (List.replicate 5 .yes) = .clear := by decide
example : check_1c4d12b4644d_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_1c4d12b4644d_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_801df106f9dd_2 : Domain := ⟨"浙江省", "金华市", "的文明行为促进工作", false⟩
def check_801df106f9dd_2 := route domain_801df106f9dd_2
theorem rule_801df106f9dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_801df106f9dd_2 p c fact other = .included ↔ territory domain_801df106f9dd_2 p c ∧
    fact domain_801df106f9dd_2.subject = .yes ∧ (domain_801df106f9dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_801df106f9dd_2 p c fact other
example : check_801df106f9dd_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_801df106f9dd_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_801df106f9dd_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文
第九条　公民在公共场所应当遵守下列文明行为规范：
（一）着装得体，举止文明，用语礼貌；
（二）等候服务、上下楼梯、使用电梯时依次有序；
（三）爱护花草树木，不得在公共绿化空间踩踏草坪、攀折花木、采摘果实；
（四）爱护公共设施，不得在树木、地面、电杆、建筑物、构筑物或者其他公共设施上涂写、刻画或者擅自张贴、挂置物品；
（五）广场舞、露天演唱等活动应当合理选择场地、时间，控制音量；
（六）不在学校周边、城市道路、广场等公共场所散发商业性传单、卡片等广告宣传品；
（七）不在禁止区域和时间内燃放烟花爆竹和违规施放高音电子礼炮；
（八）不在城区道路、广场和居民区的公共区域等场所焚烧、抛撒丧葬祭奠物品以及播放哀乐。
分项义务 · 「公民在公共场所应当遵守下列文明行为规范：」
-/
def check_801df106f9dd_9 := review .obligation 8
theorem rule_801df106f9dd_9 (xs : List Item) :
    check_801df106f9dd_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_801df106f9dd_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_801df106f9dd_9 (List.replicate 8 .yes) = .clear := by decide
example : check_801df106f9dd_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_801df106f9dd_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文
第二条　本条例适用于本市行政区域内的河流、湖泊、水库、水塘、渠道、湿地等地表水体和地下水体的水环境保护。
地域和事项 · 「本条例适用于本市行政区域内的河流、湖泊、水库、水塘、渠道、湿地等地表水体和地下水体的水环境保护。」
-/
def domain_9e23f9250b2d_2 : Domain := ⟨"浙江省", "金华市", "的河流、湖泊、水库、水塘、渠道、湿地等地表水体和地下水体的水环境保护", false⟩
def check_9e23f9250b2d_2 := route domain_9e23f9250b2d_2
theorem rule_9e23f9250b2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e23f9250b2d_2 p c fact other = .included ↔ territory domain_9e23f9250b2d_2 p c ∧
    fact domain_9e23f9250b2d_2.subject = .yes ∧ (domain_9e23f9250b2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e23f9250b2d_2 p c fact other
example : check_9e23f9250b2d_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_9e23f9250b2d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e23f9250b2d_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文
第二条　本市行政区域内海绵城市的规划、建设、管理等活动，适用本条例。
本条例所称海绵城市，是指践行人与自然和谐共生理念，通过规划建设管控，保护和利用自然生态空间，发挥建筑、道路、绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，具备自然积存、自然渗透、自然净化功能的城市。
地域和事项 · 「本市行政区域内海绵城市的规划、建设、管理等活动，适用本条例。」
-/
def domain_bc4afa78558e_2 : Domain := ⟨"浙江省", "金华市", "海绵城市的规划、建设、管理等活动", false⟩
def check_bc4afa78558e_2 := route domain_bc4afa78558e_2
theorem rule_bc4afa78558e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc4afa78558e_2 p c fact other = .included ↔ territory domain_bc4afa78558e_2 p c ∧
    fact domain_bc4afa78558e_2.subject = .yes ∧ (domain_bc4afa78558e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc4afa78558e_2 p c fact other
example : check_bc4afa78558e_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_bc4afa78558e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc4afa78558e_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文
第二十五条　本市按照规范引导、自愿参与、市场驱动、公开透明的原则，对地理标志产品金华火腿、依法使用“金华市金华火腿”地理标志证明商标和“金华”注册商标的火腿实行等级标识制度。具体实施办法由金华火腿行业协会组织依法制定并向社会公布，市场监督管理部门应当加强指导和监督。
火腿生产经营者应当规范使用等级标识，不得实施下列行为：
（一）转让、借用、盗用等级标识；
（二）伪造、变造或者销售伪造、变造的等级标识；
（三）其他违反规定的行为。
分项禁止 · 「火腿生产经营者应当规范使用等级标识，不得实施下列行为：」
-/
def check_35b2ebe6b803_25 := review .prohibition 3
theorem rule_35b2ebe6b803_25 (xs : List Item) :
    check_35b2ebe6b803_25 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_35b2ebe6b803_25 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_35b2ebe6b803_25 (List.replicate 3 .no) = .clear := by decide
example : check_35b2ebe6b803_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_35b2ebe6b803_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第二条　本市行政区域内的物业管理、使用及其监督管理，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同的约定，对物业服务区域内的建筑物及其附属设施设备进行维修、养护、管理，维护环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业管理、使用及其监督管理，适用本条例。」
-/
def domain_9d30557dfcb1_2 : Domain := ⟨"浙江省", "金华市", "的物业管理、使用及其监督管理", false⟩
def check_9d30557dfcb1_2 := route domain_9d30557dfcb1_2
theorem rule_9d30557dfcb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d30557dfcb1_2 p c fact other = .included ↔ territory domain_9d30557dfcb1_2 p c ∧
    fact domain_9d30557dfcb1_2.subject = .yes ∧ (domain_9d30557dfcb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d30557dfcb1_2 p c fact other
example : check_9d30557dfcb1_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_9d30557dfcb1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d30557dfcb1_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第十七条　业主委员会应当履行下列职责：
（一）召集业主大会会议，报告业主委员会履职、财务收支、物业管理实施等情况；
（二）依法维护业主权益，代表业主与业主大会选聘的物业服务人签订物业服务合同，监督和协助物业服务人履行物业服务合同；
（三）根据业主大会决定，组织、监督物业管理用房、物业共用部位和共用设施设备的经营、使用；
（四）督促业主、非业主物业使用人遵守管理规约，督促业主交纳拖欠的物业费、建筑物及其附属设施的维修资金；
（五）协助调解业主、非业主物业使用人、物业服务人因物业使用、维护和管理产生的纠纷；
（六）制作和保管会议记录、业主名册、业主委员会选举以及备案材料、共用物业档案、财务相关资料和工作档案；
（七）建立定期接待制度，听取业主和非业主物业使用人对物业管理和业主委员会日常工作的意见和建议，接受业主和非业主物业使用人的咨询、投诉和监督；
（八）配合街道办事处或者乡（镇）人民政府、居（村）民委员会做好物业服务区域的社会治理工作；
（九）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_9d30557dfcb1_17 := review .obligation 9
theorem rule_9d30557dfcb1_17 (xs : List Item) :
    check_9d30557dfcb1_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9d30557dfcb1_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9d30557dfcb1_17 (List.replicate 9 .yes) = .clear := by decide
example : check_9d30557dfcb1_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_9d30557dfcb1_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第十八条　业主委员会委员、候补委员不得有下列行为：
（一）拒不执行业主大会、业主委员会决定，阻挠、妨碍业主大会、业主委员会行使职权或者物业服务人履行合同；
（二）索取、收受物业服务人或者与其履职有利害关系的单位和个人的财物或者利益；
（三）参与物业服务人的经营活动或者向物业服务人销售商品、承揽业务；
（四）挪用、侵占业主共用物业及其收益或者擅自以业主共用物业及其收益设定担保；
（五）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料，或者拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（六）未经业主大会授权与物业服务人签订、变更物业服务合同，或者擅自使用业主大会、业主委员会印章；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）其他侵害业主合法权益的行为。
业主委员会委员、候补委员有前款规定行为之一的，由业主委员会提请业主大会决定终止其职务。
分项禁止 · 「业主委员会委员、候补委员不得有下列行为：」
-/
def check_9d30557dfcb1_18 := review .prohibition 8
theorem rule_9d30557dfcb1_18 (xs : List Item) :
    check_9d30557dfcb1_18 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_9d30557dfcb1_18 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_9d30557dfcb1_18 (List.replicate 8 .no) = .clear := by decide
example : check_9d30557dfcb1_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_9d30557dfcb1_18 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第二十二条　有下列情形之一的，所在地的街道办事处、乡（镇）人民政府应当及时组建物业管理委员会，县级物业主管部门应当予以指导：
（一）新交付物业项目具备召开首次业主大会会议条件，但未能按照条例规定成立业主大会或者未能选举产生业主委员会的；
（二）已经划分物业服务区域但是尚未实施物业管理的建成居住区需要实施物业管理的；
（三）业主委员会任期届满经换届选举未能产生新的业主委员会的。
列举情形之一 · 「有下列情形之一的，所在地的街道办事处、乡（镇）人民政府应当及时组建物业管理委员会，县级物业主管部门应当予以指导：」
-/
def check_9d30557dfcb1_22 := review .alternative 3
theorem rule_9d30557dfcb1_22 (xs : List Item) :
    check_9d30557dfcb1_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9d30557dfcb1_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9d30557dfcb1_22 (List.replicate 3 .no) = .clear := by decide
example : check_9d30557dfcb1_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_9d30557dfcb1_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文
第三十七条　物业使用中禁止下列行为：
（一）违法改变房屋承重结构；
（二）违法搭建建筑物、构筑物；
（三）擅自改建、占用物业共用部位；
（四）损坏或者擅自占用、移装共用设施设备；
（五）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（六）违法挖掘房屋地下空间、擅自改变沿街房屋外立面；
（七）侵占、毁损、擅自拆除或者移动燃气设施；
（八）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消防栓，占用、堵塞、封闭疏散通道、安全出口、消防车通道以及消防登高场地；
（九）擅自改变物业规划用途，将车位、车棚、储物间改为车库、居住场所或者生产经营场所；
（十）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，或者存放、铺设超负荷物品；
（十一）超过规定标准排放有毒、有害物质；
（十二）违规倾倒建筑垃圾、投放生活垃圾；
（十三）法律、法规禁止的其他行为。
有前款行为之一的，物业服务人、业主委员会应当及时劝阻、制止，并报告相关行政主管部门。
分项禁止 · 「物业使用中禁止下列行为：」
-/
def check_9d30557dfcb1_37 := review .prohibition 13
theorem rule_9d30557dfcb1_37 (xs : List Item) :
    check_9d30557dfcb1_37 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_9d30557dfcb1_37 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_9d30557dfcb1_37 (List.replicate 13 .no) = .clear := by decide
example : check_9d30557dfcb1_37 (List.replicate 13 .unknown) = .pending := by decide
example : check_9d30557dfcb1_37 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第二条　本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和安全监督管理等活动，适用本条例。
本条例所称电梯，包括载人（货）电梯、自动扶梯、自动人行道等。具体范围按照国家规定的特种设备目录执行。
仅供单一家庭使用的电梯可以参照本条例规定自行管理。改作公共使用的，适用本条例。
地域和事项 · 「本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和安全监督管理等活动，适用本条例。」
-/
def domain_d935fa7b2b65_2 : Domain := ⟨"浙江省", "金华市", "电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和安全监督管理等活动", false⟩
def check_d935fa7b2b65_2 := route domain_d935fa7b2b65_2
theorem rule_d935fa7b2b65_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d935fa7b2b65_2 p c fact other = .included ↔ territory domain_d935fa7b2b65_2 p c ∧
    fact domain_d935fa7b2b65_2.subject = .yes ∧ (domain_d935fa7b2b65_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d935fa7b2b65_2 p c fact other
example : check_d935fa7b2b65_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_d935fa7b2b65_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d935fa7b2b65_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文
第十五条　电梯有下列情形之一，可能影响电梯使用安全的，电梯管理责任人可以委托安全评估机构进行安全评估：
（一）使用年限超过十五年的；
（二）因电梯故障导致人员伤亡的；
（三）遭受水灾、火灾、地震等灾害影响的；
（四）故障频率高的；
（五）法律、法规规定其他需要进行安全评估的。
受委托的电梯安全评估机构应当作出客观、公正的评估结论，并对评估结论的真实性、完整性负责。
列举情形之一 · 「电梯有下列情形之一，可能影响电梯使用安全的，电梯管理责任人可以委托安全评估机构进行安全评估：」
-/
def check_d935fa7b2b65_15 := review .alternative 5
theorem rule_d935fa7b2b65_15 (xs : List Item) :
    check_d935fa7b2b65_15 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_d935fa7b2b65_15 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_d935fa7b2b65_15 (List.replicate 5 .no) = .clear := by decide
example : check_d935fa7b2b65_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_d935fa7b2b65_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文
第二条　本市行政区域内烟花爆竹的销售、燃放及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的销售、燃放及相关监督管理活动，适用本规定。」
-/
def domain_b039450a4050_2 : Domain := ⟨"浙江省", "金华市", "烟花爆竹的销售、燃放及相关监督管理活动", false⟩
def check_b039450a4050_2 := route domain_b039450a4050_2
theorem rule_b039450a4050_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b039450a4050_2 p c fact other = .included ↔ territory domain_b039450a4050_2 p c ∧
    fact domain_b039450a4050_2.subject = .yes ∧ (domain_b039450a4050_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b039450a4050_2 p c fact other
example : check_b039450a4050_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_b039450a4050_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b039450a4050_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文
第二条　本市行政区域内租赁厂房的消防安全管理及其监督活动，适用本规定。
本规定所称租赁厂房，是指租赁用于工业生产、仓储的建筑。
地域和事项 · 「本市行政区域内租赁厂房的消防安全管理及其监督活动，适用本规定。」
-/
def domain_742a06ddc224_2 : Domain := ⟨"浙江省", "金华市", "租赁厂房的消防安全管理及其监督活动", false⟩
def check_742a06ddc224_2 := route domain_742a06ddc224_2
theorem rule_742a06ddc224_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_742a06ddc224_2 p c fact other = .included ↔ territory domain_742a06ddc224_2 p c ∧
    fact domain_742a06ddc224_2.subject = .yes ∧ (domain_742a06ddc224_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_742a06ddc224_2 p c fact other
example : check_742a06ddc224_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_742a06ddc224_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_742a06ddc224_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文
第二条　本市行政区域内轨道交通的运营、安全及其监督管理活动，适用本条例。
本条例所称轨道交通，是指地铁、轻轨、市域快轨等采用专用轨道导向运行的城市公共客运系统。
本条例所称轨道交通设施，是指轨道交通的路基、轨道、隧道、高架（含桥梁）、车站（含出入口、通道）、车辆、机电设备、供电系统、通信信号系统和其他附属设施。
地域和事项 · 「本市行政区域内轨道交通的运营、安全及其监督管理活动，适用本条例。」
-/
def domain_f0df844969d1_2 : Domain := ⟨"浙江省", "金华市", "轨道交通的运营、安全及其监督管理活动", false⟩
def check_f0df844969d1_2 := route domain_f0df844969d1_2
theorem rule_f0df844969d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0df844969d1_2 p c fact other = .included ↔ territory domain_f0df844969d1_2 p c ∧
    fact domain_f0df844969d1_2.subject = .yes ∧ (domain_f0df844969d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0df844969d1_2 p c fact other
example : check_f0df844969d1_2 "浙江省" "金华市" (fun _ => .yes) .no = .included := by decide
example : check_f0df844969d1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0df844969d1_2 "浙江省" "金华市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
