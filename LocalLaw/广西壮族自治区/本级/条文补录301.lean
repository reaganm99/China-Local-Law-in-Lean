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

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文
第二条　本自治区行政区域内的生态文明建设及其相关促进活动，适用本条例。
本条例所称生态文明建设，是指尊重自然、顺应自然、保护自然，坚定不移走生产发展、生活富裕、生态良好的文明发展道路，为实现人与自然和谐共生、经济发展与生态保护协调统一而开展的建设。
地域和事项 · 「本自治区行政区域内的生态文明建设及其相关促进活动，适用本条例。」
-/
def domain_d8d4949f1a9a_2 : Domain := ⟨"广西壮族自治区", "", "的生态文明建设及其相关促进活动", false⟩
def check_d8d4949f1a9a_2 := route domain_d8d4949f1a9a_2
theorem rule_d8d4949f1a9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8d4949f1a9a_2 p c fact other = .included ↔ territory domain_d8d4949f1a9a_2 p c ∧
    fact domain_d8d4949f1a9a_2.subject = .yes ∧ (domain_d8d4949f1a9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8d4949f1a9a_2 p c fact other
example : check_d8d4949f1a9a_2 "广西壮族自治区" "" (fun _ => .yes) .no = .included := by decide
example : check_d8d4949f1a9a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8d4949f1a9a_2 "广西壮族自治区" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第二十三条　自治区对小食杂店实行事中事后监督管理制度，小食杂店依法取得营业执照后即可从事食品经营活动。
小食杂店从事食品经营活动应当遵守下列规定：
（一）具有与经营食品品种、数量相适应的经营、贮存等固定场所、设施和设备，经营场所环境卫生整洁；
（二）用于食品经营的工具、容器、设备等保持清洁卫生，符合食品安全要求；
（三）销售散装食品的，应当采取防尘、防潮、防霉、防蝇、防鼠、防虫等措施，并在容器、外包装上标明食品名称、生产日期或者生产批号、保质期以及食品生产经营者名称、地址、联系方式等。
本条所称小食杂店，是指有固定经营场所、经营规模小，从事食品、食用农产品零售的副食品店、小卖部、便利店等经营者，其认定标准由自治区人民政府食品安全监督管理部门制定并向社会公布。
分项义务 · 「小食杂店从事食品经营活动应当遵守下列规定：」
-/
def check_17b6ffb4d880_23 := review .obligation 3
theorem rule_17b6ffb4d880_23 (xs : List Item) :
    check_17b6ffb4d880_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_17b6ffb4d880_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_23 (List.replicate 3 .yes) = .clear := by decide
example : check_17b6ffb4d880_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_17b6ffb4d880_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第二十五条　食品添加剂的销售、购买、使用和贮存，除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）食品添加剂经营企业建立销售记录制度，如实记录食品添加剂的名称、规格、数量、生产日期或者生产批号、保质期、检验合格证号、销售日期以及购货者名称、地址、联系方式等内容，并保存相关凭证；
（二）食品经营企业建立购买记录制度，如实记录食品添加剂的名称、规格、数量、生产日期或者生产批号、保质期、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证；
（三）食品生产经营者建立使用记录制度，如实记录食品添加剂的名称、使用范围、使用量、使用日期等内容；
（四）食品生产经营者应当使用专柜（位）贮存食品添加剂并标明“食品添加剂”字样，盛装的容器应当标明食品添加剂具体名称。
前款第一项至第三项规定的销售、购买和使用食品添加剂记录和相关凭证，保存期限不得少于产品保质期满后六个月，没有明确保质期的，保存期限不得少于产品销售、购买或者使用之日后二年。
分项义务 · 「食品添加剂的销售、购买、使用和贮存，除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_25 := review .obligation 4
theorem rule_17b6ffb4d880_25 (xs : List Item) :
    check_17b6ffb4d880_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_17b6ffb4d880_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_25 (List.replicate 4 .yes) = .clear := by decide
example : check_17b6ffb4d880_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_17b6ffb4d880_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第三十一条　食品经营者销售散装食品除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）设立专区或者专柜；
（二）符合保证食品安全所需的温度、湿度等特殊要求；
（三）对直接入口的散装食品，使用防尘遮盖、设置隔离设施、提供专用容器和取用工具、使用符合食品安全标准和要求的包装材料；
（四）对由食品经营者重新分装的食品，在外包装上标明分装者名称、地址、联系方式、分装日期等内容。
分项义务 · 「食品经营者销售散装食品除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_31 := review .obligation 4
theorem rule_17b6ffb4d880_31 (xs : List Item) :
    check_17b6ffb4d880_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_17b6ffb4d880_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_31 (List.replicate 4 .yes) = .clear := by decide
example : check_17b6ffb4d880_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_17b6ffb4d880_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第三十二条　销售散装酒除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）由依法取得食品生产许可的企业或者依法登记的食品小作坊生产并经检验合格；
（二）盛装容器符合食品安全要求，粘贴标识，标识内容包括酒类名称、生产日期或者生产批号、酒精度以及生产经营者名称、地址、联系方式等。
分项义务 · 「销售散装酒除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_32 := review .obligation 2
theorem rule_17b6ffb4d880_32 (xs : List Item) :
    check_17b6ffb4d880_32 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_17b6ffb4d880_32 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_32 (List.replicate 2 .yes) = .clear := by decide
example : check_17b6ffb4d880_32 (List.replicate 2 .unknown) = .pending := by decide
example : check_17b6ffb4d880_32 (List.replicate 1 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第三十三条　从事保健食品、特殊医学用途配方食品和婴幼儿配方食品等特殊食品销售，除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）查验并核对所经营特殊食品的注册证书或者备案证明文件载明的内容与产品标签标注内容的一致性，不一致的不得销售；
（二）不得销售依法应当注册而未注册的特殊食品，不得销售套用、冒用批准文号或者备案号的特殊食品；
（三）在销售场所设立专柜或者专区，设置提示牌，并按照食品标签、说明书标注的贮藏方法存放；
（四）以会议或者讲座等任何形式宣传推介保健食品的，其宣传内容应当真实、全面，与广告审批部门批准的内容一致，不得作夸大功能、虚假或者误导消费者的宣传；
（五）不得在许可的经营场所以外现场销售保健食品。
分项义务 · 「从事保健食品、特殊医学用途配方食品和婴幼儿配方食品等特殊食品销售，除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_33 := review .obligation 5
theorem rule_17b6ffb4d880_33 (xs : List Item) :
    check_17b6ffb4d880_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_17b6ffb4d880_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_33 (List.replicate 5 .yes) = .clear := by decide
example : check_17b6ffb4d880_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_17b6ffb4d880_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第三十五条　餐饮服务提供者除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）在营业时段安排食品安全管理人员开展检查工作；
（二）向消费者提供符合食品安全标准和要求的餐具、饮具；使用餐具、饮具集中消毒服务单位提供的餐具、饮具的，应当查验餐具、饮具集中消毒服务单位的营业执照、产品消毒合格证明文件，并留存其复印件，保存期限不得少于合同期满后三个月。
鼓励餐饮服务提供者采用电子显示屏、透明玻璃墙等方式，向消费者展示食品加工制作关键过程，公开食品原料、配方及其来源信息。
县级人民政府卫生健康部门应当加强对餐具、饮具集中消毒服务单位的现场检查，对集中消毒餐具、饮具进行定期抽检。
县级以上人民政府应当加强对餐厨废弃物收集、运输、储存、处置的监督管理，推行餐厨废弃物资源化利用和无害化处理。禁止使用未经高温处理的餐馆、食堂的泔水饲喂家畜。
分项义务 · 「餐饮服务提供者除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_35 := review .obligation 2
theorem rule_17b6ffb4d880_35 (xs : List Item) :
    check_17b6ffb4d880_35 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_17b6ffb4d880_35 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_35 (List.replicate 2 .yes) = .clear := by decide
example : check_17b6ffb4d880_35 (List.replicate 2 .unknown) = .pending := by decide
example : check_17b6ffb4d880_35 (List.replicate 1 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第三十六条　提供餐饮配送服务除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）送餐人员保持个人卫生，患有国务院卫生健康部门规定的有碍食品安全疾病的，不得从事送餐活动；
（二）使用安全、无害的配送容器配送食品，保持容器清洁并定期进行清洗消毒；
（三）使用符合食品安全要求的餐具、饮具、容器和包装材料，并对食品进行包装，避免送餐人员直接接触食品，确保送餐过程中食品不受污染；
（四）配送有保鲜、保温、冷藏或者冷冻等特殊要求食品的，采取能保证食品安全的保存、配送措施；
（五）为集中用餐提供配送服务的，在食品容器或者包装显著位置标明配送单位、制作时间、保质期、贮存条件和食用方法等，并按照规定留存配送食品的样品。
分项义务 · 「提供餐饮配送服务除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_36 := review .obligation 5
theorem rule_17b6ffb4d880_36 (xs : List Item) :
    check_17b6ffb4d880_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_17b6ffb4d880_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_36 (List.replicate 5 .yes) = .clear := by decide
example : check_17b6ffb4d880_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_17b6ffb4d880_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第四十五条　自建网站从事网络食品经营，除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）具有网上查询、订单生成、合同签订、网上支付等交易服务功能；
（二）建立交易安全管理制度，实现食品交易全程可追溯；
（三）建立保障食品安全的贮存和运输管理制度；
（四）建立投诉举报处理、消费者权益保护等制度。
分项义务 · 「自建网站从事网络食品经营，除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_45 := review .obligation 4
theorem rule_17b6ffb4d880_45 (xs : List Item) :
    check_17b6ffb4d880_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_17b6ffb4d880_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_45 (List.replicate 4 .yes) = .clear := by decide
example : check_17b6ffb4d880_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_17b6ffb4d880_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第四十六条　网络食品交易第三方平台提供者除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）明确入网食品生产经营者的平台准入条件和食品安全责任；
（二）对入网食品生产经营者进行实名登记，为其营业执照、食品生产经营许可证件等相关信息的公示、更新提供技术支持和便利；
（三）通过与监督管理部门的许可、登记等信息进行比对、现场核查等方式，对入网食品生产经营者的营业执照、食品生产经营许可证件进行核查；
（四）设置专门的网络食品安全管理机构或者指定专职食品安全管理人员，对平台上的食品经营行为和信息进行检查；
（五）发现入网食品生产经营者的食品安全违法行为，及时采取制止措施并向入网食品生产经营者所在地县级人民政府食品安全监督管理部门报告；
（六）发现入网食品生产经营者存在未经许可或者登记从事食品生产经营、生产经营禁止生产经营的食品等严重违法行为，或者网络交易食品导致食品安全事故的，立即停止为其提供网络交易平台服务。
仅为入网食品生产经营者提供信息发布服务的网络第三方平台提供者，应当履行前款第一项至第三项规定的管理责任，并对平台上的食品经营信息进行检查，及时删除或者屏蔽入网食品生产经营者发布的违法信息。
分项义务 · 「网络食品交易第三方平台提供者除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_46 := review .obligation 6
theorem rule_17b6ffb4d880_46 (xs : List Item) :
    check_17b6ffb4d880_46 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_17b6ffb4d880_46 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_46 (List.replicate 6 .yes) = .clear := by decide
example : check_17b6ffb4d880_46 (List.replicate 6 .unknown) = .pending := by decide
example : check_17b6ffb4d880_46 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第五十条　食用农产品集中交易市场开办者除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：
（一）对经营区域进行合理布局、划分，保证经营区域布局符合集中交易市场管理相关技术规范；
（二）查验入场销售者的身份证明以及食用农产品产地证明、购货凭证或者合格证明文件等，并留存其复印件，保存期限不得少于销售者停止销售后六个月；
（三）与有固定摊位的入场销售者签订食用农产品质量安全协议，明确双方食用农产品质量安全权利义务；
（四）建立入场销售者档案，如实记录其名称、社会信用代码或者身份证件号码、联系方式、住所，食用农产品主要品种、进货渠道、产地等信息，档案保存期限不得少于销售者停止销售后六个月；
（五）建立健全食用农产品质量安全管理制度，配备与其经营规模相适应的专（兼）职食品安全管理人员、专业技术人员，开展日常检查工作；
（六）发现食品安全违法行为或者存在食品安全事故潜在风险的，及时制止销售者销售，并向所在地县级人民政府食品安全监督管理部门报告；
（七）建立食用农产品质量安全信息公示制度，在市场醒目位置设置信息公示栏，公示食品安全管理制度、食品安全管理人员和专业技术人员、食用农产品检验结果、不合格食用农产品处理情况和投诉举报电话等信息；
（八）积极协助食品安全监督管理部门处理涉及本市场内食用农产品质量安全问题的投诉和违法行为的查处，不得隐瞒事实，不得以任何理由拒绝或者阻挠执法活动。
分项义务 · 「食用农产品集中交易市场开办者除应当符合法律、行政法规规定的要求以外，还应当遵守下列规定：」
-/
def check_17b6ffb4d880_50 := review .obligation 8
theorem rule_17b6ffb4d880_50 (xs : List Item) :
    check_17b6ffb4d880_50 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_17b6ffb4d880_50 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_17b6ffb4d880_50 (List.replicate 8 .yes) = .clear := by decide
example : check_17b6ffb4d880_50 (List.replicate 8 .unknown) = .pending := by decide
example : check_17b6ffb4d880_50 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第六十条　食品生产经营者、食用农产品销售者和集中交易市场开办者、网络食品交易第三方平台提供者有下列情形之一的，县级以上人民政府食品安全监督管理部门或者其他有关部门可以对其法定代表人或者主要负责人进行责任约谈：
（一）发生食品安全问题，引发社会关注的；
（二）生产经营过程存在食品安全隐患，未及时采取有效措施消除的；
（三）未及时处理投诉举报的食品安全问题，造成不良社会影响的；
（四）食品安全监督管理部门或者其他有关部门认为需要进行责任约谈的其他情形。
被约谈者无正当理由不参加约谈或者未按照要求落实整改的，食品安全监督管理部门或者其他有关部门应当在食品安全信用档案中作不良记录。
本条第一款规定的情形涉及食品安全违法行为的，还应当依法予以处罚。
列举情形之一 · 「食品生产经营者、食用农产品销售者和集中交易市场开办者、网络食品交易第三方平台提供者有下列情形之一的，县级以上人民政府食品安全监督管理部门或者其他有关部门可以对其法定代表人或者主要负责人进行责任约谈：」
-/
def check_17b6ffb4d880_60 := review .alternative 4
theorem rule_17b6ffb4d880_60 (xs : List Item) :
    check_17b6ffb4d880_60 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_17b6ffb4d880_60 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_17b6ffb4d880_60 (List.replicate 4 .no) = .clear := by decide
example : check_17b6ffb4d880_60 (List.replicate 4 .unknown) = .pending := by decide
example : check_17b6ffb4d880_60 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第二条　在本自治区行政区域内保护和管理饮用水水源，防治饮用水水源污染和其他公害，适用本条例。
地域和事项 · 「在本自治区行政区域内保护和管理饮用水水源，防治饮用水水源污染和其他公害，适用本条例。」
-/
def domain_7196138b4e4e_2 : Domain := ⟨"广西壮族自治区", "", "保护和管理饮用水水源，防治饮用水水源污染和其他公害", false⟩
def check_7196138b4e4e_2 := route domain_7196138b4e4e_2
theorem rule_7196138b4e4e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7196138b4e4e_2 p c fact other = .included ↔ territory domain_7196138b4e4e_2 p c ∧
    fact domain_7196138b4e4e_2.subject = .yes ∧ (domain_7196138b4e4e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7196138b4e4e_2 p c fact other
example : check_7196138b4e4e_2 "广西壮族自治区" "" (fun _ => .yes) .no = .included := by decide
example : check_7196138b4e4e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7196138b4e4e_2 "广西壮族自治区" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第二十五条　在地表水饮用水水源一级保护区内，除第二十三条、第二十四条规定的禁止行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目或者设施；
（二）堆放或者填埋工业固体废物、生活垃圾、医疗废物和其他废物；
（三）使用化肥、农药以及其他可能污染水源水体的化学物品；
（四）停泊油船和危险化学品船舶；
（五）养殖畜禽、旅游、游泳、垂钓；
（六）法律法规规定的其他可能污染饮用水水源的行为。
在地表水饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目和设施，由县级以上人民政府责令限期拆除或者关闭。
分项禁止 · 「在地表水饮用水水源一级保护区内，除第二十三条、第二十四条规定的禁止行为外，还禁止下列行为：」
-/
def check_7196138b4e4e_25 := review .prohibition 6
theorem rule_7196138b4e4e_25 (xs : List Item) :
    check_7196138b4e4e_25 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_7196138b4e4e_25 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_7196138b4e4e_25 (List.replicate 6 .no) = .clear := by decide
example : check_7196138b4e4e_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_7196138b4e4e_25 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
