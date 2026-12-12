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

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文
第二条　本市行政区域内促进一流旅游城市建设相关工作，适用本条例。
地域和事项 · 「本市行政区域内促进一流旅游城市建设相关工作，适用本条例。」
-/
def domain_285f6b16bec4_2 : Domain := ⟨"贵州省", "安顺市", "促进一流旅游城市建设相关工作", false⟩
def check_285f6b16bec4_2 := route domain_285f6b16bec4_2
theorem rule_285f6b16bec4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_285f6b16bec4_2 p c fact other = .included ↔ territory domain_285f6b16bec4_2 p c ∧
    fact domain_285f6b16bec4_2.subject = .yes ∧ (domain_285f6b16bec4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_285f6b16bec4_2 p c fact other
example : check_285f6b16bec4_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_285f6b16bec4_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_285f6b16bec4_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第二条　本市行政区域内亚鲁王非物质文化遗产的保护、管理、传承和利用，适用本条例。
地域和事项 · 「本市行政区域内亚鲁王非物质文化遗产的保护、管理、传承和利用，适用本条例。」
-/
def domain_4ffdf117a502_2 : Domain := ⟨"贵州省", "安顺市", "亚鲁王非物质文化遗产的保护、管理、传承和利用", false⟩
def check_4ffdf117a502_2 := route domain_4ffdf117a502_2
theorem rule_4ffdf117a502_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ffdf117a502_2 p c fact other = .included ↔ territory domain_4ffdf117a502_2 p c ∧
    fact domain_4ffdf117a502_2.subject = .yes ∧ (domain_4ffdf117a502_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ffdf117a502_2 p c fact other
example : check_4ffdf117a502_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_4ffdf117a502_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ffdf117a502_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第十一条　亚鲁王非物质文化遗产代表性项目的代表性传承人，应当履行下列义务：
（一）开展传承活动，培养传承人才；
（二）妥善保存相关的实物、资料；
（三）配合非物质文化遗产主管部门和其他有关部门进行亚鲁王非物质文化遗产普查、调查；
（四）参与亚鲁王非物质文化遗产的公益性宣传；
（五）其他与亚鲁王非物质文化遗产保护、管理、传承和利用相关的义务。
分项义务 · 「亚鲁王非物质文化遗产代表性项目的代表性传承人，应当履行下列义务：」
-/
def check_4ffdf117a502_11 := review .obligation 5
theorem rule_4ffdf117a502_11 (xs : List Item) :
    check_4ffdf117a502_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4ffdf117a502_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4ffdf117a502_11 (List.replicate 5 .yes) = .clear := by decide
example : check_4ffdf117a502_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_4ffdf117a502_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第二条　本市行政区域内农村公路的规划、建设、管理、养护、运营及其相关活动，适用本条例。
本条例所称农村公路包括县道、乡道、村道、组道。
组道是指除村道以上等级公路外，按照公路技术标准建设或者已经建成并符合国家农村公路统计标准，连接村民组之间以及村民组与外部联络的公路。
村内街巷、村民组内连户路、机耕道、单位和个人自行建设并以自用为主的道路，不属于本条例所称的农村公路。
地域和事项 · 「本市行政区域内农村公路的规划、建设、管理、养护、运营及其相关活动，适用本条例。」
-/
def domain_561d2a8daa56_2 : Domain := ⟨"贵州省", "安顺市", "农村公路的规划、建设、管理、养护、运营及其相关活动", false⟩
def check_561d2a8daa56_2 := route domain_561d2a8daa56_2
theorem rule_561d2a8daa56_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_561d2a8daa56_2 p c fact other = .included ↔ territory domain_561d2a8daa56_2 p c ∧
    fact domain_561d2a8daa56_2.subject = .yes ∧ (domain_561d2a8daa56_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_561d2a8daa56_2 p c fact other
example : check_561d2a8daa56_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_561d2a8daa56_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_561d2a8daa56_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第二条　本市行政区域内乡级以上人民政府所在地（以下简称城镇）规划区内绿化的规划建设、保护管理和监督，适用本条例。
地域和事项 · 「本市行政区域内乡级以上人民政府所在地（以下简称城镇）规划区内绿化的规划建设、保护管理和监督，适用本条例。」
-/
def domain_f5f96acfdd47_2 : Domain := ⟨"贵州省", "安顺市", "乡级以上人民政府所在地（以下简称城镇）规划区内绿化的规划建设、保护管理和监督", false⟩
def check_f5f96acfdd47_2 := route domain_f5f96acfdd47_2
theorem rule_f5f96acfdd47_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5f96acfdd47_2 p c fact other = .included ↔ territory domain_f5f96acfdd47_2 p c ∧
    fact domain_f5f96acfdd47_2.subject = .yes ∧ (domain_f5f96acfdd47_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5f96acfdd47_2 p c fact other
example : check_f5f96acfdd47_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_f5f96acfdd47_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5f96acfdd47_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规的规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_edc6d03ca419_2 : Domain := ⟨"贵州省", "安顺市", "的文明行为促进及其相关工作", false⟩
def check_edc6d03ca419_2 := route domain_edc6d03ca419_2
theorem rule_edc6d03ca419_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_edc6d03ca419_2 p c fact other = .included ↔ territory domain_edc6d03ca419_2 p c ∧
    fact domain_edc6d03ca419_2.subject = .yes ∧ (domain_edc6d03ca419_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_edc6d03ca419_2 p c fact other
example : check_edc6d03ca419_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_edc6d03ca419_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_edc6d03ca419_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第二条　本市行政区域内的旅游活动、为旅游活动提供相关服务的经营活动、旅游市场秩序的管理活动，适用本条例。
前款所称为旅游活动提供相关服务，是指为旅游活动提供餐饮、住宿、交通、游览、购物、娱乐等产品和服务的经营活动。
地域和事项 · 「本市行政区域内的旅游活动、为旅游活动提供相关服务的经营活动、旅游市场秩序的管理活动，适用本条例。」
-/
def domain_8aa33b648334_2 : Domain := ⟨"贵州省", "安顺市", "的旅游活动、为旅游活动提供相关服务的经营活动、旅游市场秩序的管理活动", false⟩
def check_8aa33b648334_2 := route domain_8aa33b648334_2
theorem rule_8aa33b648334_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8aa33b648334_2 p c fact other = .included ↔ territory domain_8aa33b648334_2 p c ∧
    fact domain_8aa33b648334_2.subject = .yes ∧ (domain_8aa33b648334_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8aa33b648334_2 p c fact other
example : check_8aa33b648334_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_8aa33b648334_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8aa33b648334_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第十三条　旅行社应当遵守下列规定：
（一）发布的旅游信息真实、准确，不得进行虚假或者引人误解的宣传，不得泄露、非法使用旅游者个人信息；
（二）选择具备合法经营资格的旅游景区、住宿、餐饮、商场、客运经营者作为服务供应商；
（三）组织和安排旅游活动，应当与旅游者订立合同，在旅游行程开始前，向旅游者提供旅游行程单，一次性向旅游者告知其旅游服务产品的全部项目和明细费用，不得擅自改变旅游行程、旅游路线、旅游景点等合同约定的内容；
（四）未经旅游者书面同意，不得将已经订立的旅游合同委托其他旅行社履行，将部分业务委托旅游目的地旅行社履行的，应当在旅游合同中载明受委托旅行社信息，接受委托的旅行社不得转委托，并按照旅游合同以及旅游行程单的约定提供旅游服务；
（五）不得以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益；
（六）组织和接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目，但经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的除外；
（七）不得安排旅游者参观或者参与违反法律、法规和社会公德的项目或者活动；
（八）完整保存和公开旅游者的评价，不得隐匿、删除、篡改旅游者的评价，不得误导、诱骗、强迫、组织或者与第三方合作冒充旅游者作出评价；
（九）法律、法规明确的其他规定。
分项义务 · 「旅行社应当遵守下列规定：」
-/
def check_8aa33b648334_13 := review .obligation 9
theorem rule_8aa33b648334_13 (xs : List Item) :
    check_8aa33b648334_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8aa33b648334_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8aa33b648334_13 (List.replicate 9 .yes) = .clear := by decide
example : check_8aa33b648334_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_8aa33b648334_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文
第十八条　导游在执业活动中，应当遵守下列行为规范：
（一）接受旅行社或者旅游景区委派，为旅游者提供服务，不得私自承揽导游业务；
（二）佩戴导游证为旅游者提供服务，随团活动，不得擅自变更行程或者中止导游服务；
（三）如实告知旅游者安全注意事项和文明旅游行为规范；
（四）不得收受旅游经营者的回扣等不正当利益；
（五）不得以任何方式诱导、欺骗、强迫旅游者购物或者参加另行付费旅游项目，不得向旅游者兜售商品和索要小费；
（六）法律、法规规定的其他行为规范。
分项义务 · 「导游在执业活动中，应当遵守下列行为规范：」
-/
def check_8aa33b648334_18 := review .obligation 6
theorem rule_8aa33b648334_18 (xs : List Item) :
    check_8aa33b648334_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8aa33b648334_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8aa33b648334_18 (List.replicate 6 .yes) = .clear := by decide
example : check_8aa33b648334_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_8aa33b648334_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第八条　编制村寨规划应当符合下列要求：
（一）合理安排农村村民建房、乡村企业、公共设施和公益事业等的建设布局，促进农村各项事业协调发展，并适当留有发展空间；
（二）保护和改善生态环境，防治污染和其他公害，注重村寨绿化和村容村貌、环境卫生建设；
（三）对村寨范围内生产、生活、生态空间进行合理布局，实现村寨与山、水、林、田、湖、草的有机融合；
（四）不得突破生态保护、永久基本农田保护红线和村寨建设用地控制边界。
有条件的村寨，在编制规划或者建设时，应当实行人畜分离，改善人居环境。
分项义务 · 「编制村寨规划应当符合下列要求：」
-/
def check_e20c5a812fd7_8 := review .obligation 4
theorem rule_e20c5a812fd7_8 (xs : List Item) :
    check_e20c5a812fd7_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e20c5a812fd7_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e20c5a812fd7_8 (List.replicate 4 .yes) = .clear := by decide
example : check_e20c5a812fd7_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_e20c5a812fd7_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第六条　虹山湖公园管理机构履行下列职责：
（一）宣传和贯彻有关法律、法规；
（二）协助规划行政主管部门编制和实施虹山湖公园总体规划，协助有关行政主管部门实施详细规划；
（三）建立健全保护和管理各项制度，明确和落实各项管理责任；
（四）管理、维护和完善虹山湖公园配套设施；
（五）维护虹山湖公园公共秩序，制定和实施安全预警、防火、救援等各项应急预案；
（六）设置游客须知、导览图、指示牌、警示标识等相关标识标牌，公布服务监督电话；
（七）区人民政府赋予的其他职责。
分项义务 · 「虹山湖公园管理机构履行下列职责：」
-/
def check_5948e66cd92b_6 := review .obligation 7
theorem rule_5948e66cd92b_6 (xs : List Item) :
    check_5948e66cd92b_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5948e66cd92b_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5948e66cd92b_6 (List.replicate 7 .yes) = .clear := by decide
example : check_5948e66cd92b_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_5948e66cd92b_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第十八条　在虹山湖片区内游览和居住的人员，应当自觉爱护绿化和景观等公共设施，遵守公共秩序。
虹山湖片区内禁止下列行为：
（一）砍伐、损毁或者擅自迁移古树名木、风景林木；
（二）擅自采摘花果，攀折、钉拴林木，挖掘树根、竹笋，践踏花圃；
（三）擅自在景物或者设施上刻划、涂写、悬挂、张贴、攀爬；
（四）使用扩音设备，产生过大音量；
（五）在禁止区域内携带宠物进入、游泳或者垂钓；
（六）损坏游览、服务等公共设施；
（七）在环湖步道上驾驶机动车、电动车和自行车；
（八）私埋乱葬、修坟立碑；
（九）燃放孔明灯、烟花爆竹，焚烧香蜡纸烛、垃圾、枯枝落叶等；
（十）在禁火区域内宿营、烧烤、野炊、生火；
（十一）开设洗车场、洗浴中心等洗洁场所；
（十二）猎捕野生动物，使用渔网、炸鱼、电鱼、毒鱼、挂鱼等破坏渔业资源的方法捕捞水生动物；
（十三）设置倾倒建筑垃圾、生活垃圾等填埋场地；
（十四）采石、挖沙、开山、采矿、取土；
（十五）违反法律、法规规定的其他有关行为。
分项禁止 · 「虹山湖片区内禁止下列行为：」
-/
def check_5948e66cd92b_18 := review .prohibition 15
theorem rule_5948e66cd92b_18 (xs : List Item) :
    check_5948e66cd92b_18 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_5948e66cd92b_18 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_5948e66cd92b_18 (List.replicate 15 .no) = .clear := by decide
example : check_5948e66cd92b_18 (List.replicate 15 .unknown) = .pending := by decide
example : check_5948e66cd92b_18 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文
第二条　本市行政区域内促进黄果树旅游景区建设相关工作，适用本条例。
地域和事项 · 「本市行政区域内促进黄果树旅游景区建设相关工作，适用本条例。」
-/
def domain_e8b59fe22a8a_2 : Domain := ⟨"贵州省", "安顺市", "促进黄果树旅游景区建设相关工作", false⟩
def check_e8b59fe22a8a_2 := route domain_e8b59fe22a8a_2
theorem rule_e8b59fe22a8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e8b59fe22a8a_2 p c fact other = .included ↔ territory domain_e8b59fe22a8a_2 p c ∧
    fact domain_e8b59fe22a8a_2.subject = .yes ∧ (domain_e8b59fe22a8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e8b59fe22a8a_2 p c fact other
example : check_e8b59fe22a8a_2 "贵州省" "安顺市" (fun _ => .yes) .no = .included := by decide
example : check_e8b59fe22a8a_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e8b59fe22a8a_2 "贵州省" "安顺市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
