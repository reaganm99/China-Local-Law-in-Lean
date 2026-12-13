import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处履行下列职责：（一）组织实施居家养老服务有关工作,确定专职或者兼职养老服务工作人员,指导村（居）民委员会开展居家养老服务;（二）建设、维护、管理辖区内的公共居家养老服务设施；（三）落实政府购买服务、经费补贴等扶持政策,协助做好社会养老服务需求评估、服务质量评估等工作;（四）根据主管部门的统筹规划，配合指导、督促本区域内的各类养老服务机构、医疗卫生服务机构、社会工作服务机构、志愿服务组织和服务性企业等依法开展居家养老服务工作;（五）建立特定居家老年人定期巡访制度，自行或者委托养老服务组织采取上门探视、电话询问等线上线下方式，定期对重残、失能、失智、独居、计划生育特殊家庭等特定居家老年人的生活状况进行巡访，防范意外风险；（六）法律、法规规定的其他居家养老服务职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_30d928cca349_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处履行下列职责：", .role, ["组织实施居家养老服务有关工作,确定专职或者兼职养老服务工作人员,指导村（居）民委员会开展居家养老服务", "建设、维护、管理辖区内的公共居家养老服务设施", "落实政府购买服务、经费补贴等扶持政策,协助做好社会养老服务需求评估、服务质量评估等工作", "根据主管部门的统筹规划，配合指导、督促本区域内的各类养老服务机构、医疗卫生服务机构、社会工作服务机构、志愿服务组织和服务性企业等依法开展居家养老服务工作", "建立特定居家老年人定期巡访制度，自行或者委托养老服务组织采取上门探视、电话询问等线上线下方式，定期对重残、失能、失智、独居、计划生育特殊家庭等特定居家老年人的生活状况进行巡访，防范意外风险", "法律、法规规定的其他居家养老服务职责"]⟩
theorem rule_30d928cca349_7 (e : Evidence) :
    confirmed check_30d928cca349_7 e = true ↔ e.sameCase = true ∧ e.common check_30d928cca349_7.head = .yes ∧
      (∃ s ∈ check_30d928cca349_7.items, matched check_30d928cca349_7 e s = true) ∧
      (requiresAll check_30d928cca349_7.mode = true → ∀ s ∈ check_30d928cca349_7.items, accounted check_30d928cca349_7 e s = true) :=
  confirmed_iff check_30d928cca349_7 e
set_option maxRecDepth 4096 in
example : tests check_30d928cca349_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十五条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，指导、督促基层医疗卫生服务机构为居家老年人提供下列服务：（一）建立个人健康档案，开展疾病预防、慢性病管理、健康咨询等公共卫生服务，开展自救和自我保健等健康指导；（二）开展家庭医生签约服务，为患慢性病的老年人提供跟踪随访服务，为行动不便或者确有困难的老年人提供上门诊疗、护理和互联网远程医疗服务；（三）为高龄、特殊困难老年人开通绿色通道，提供优先就诊和转诊服务；（四）提高康复、护理床位的比例，有条件的可以增设安宁疗护病床。
连续编号分项核对·列举事项的分项归属
-/
def check_30d928cca349_25 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗卫生服务网络，指导、督促基层医疗卫生服务机构为居家老年人提供下列服务：", .candidate, ["建立个人健康档案，开展疾病预防、慢性病管理、健康咨询等公共卫生服务，开展自救和自我保健等健康指导", "开展家庭医生签约服务，为患慢性病的老年人提供跟踪随访服务，为行动不便或者确有困难的老年人提供上门诊疗、护理和互联网远程医疗服务", "为高龄、特殊困难老年人开通绿色通道，提供优先就诊和转诊服务", "提高康复、护理床位的比例，有条件的可以增设安宁疗护病床"]⟩
theorem rule_30d928cca349_25 (e : Evidence) :
    confirmed check_30d928cca349_25 e = true ↔ e.sameCase = true ∧ e.common check_30d928cca349_25.head = .yes ∧
      (∃ s ∈ check_30d928cca349_25.items, matched check_30d928cca349_25 e s = true) ∧
      (requiresAll check_30d928cca349_25.mode = true → ∀ s ∈ check_30d928cca349_25.items, accounted check_30d928cca349_25 e s = true) :=
  confirmed_iff check_30d928cca349_25 e
set_option maxRecDepth 4096 in
example : tests check_30d928cca349_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当制定并落实下列居家养老服务激励政策：（一）建立健全养老服务领域职称评聘和技能评价工作机制，保障居家养老服务人员享有相关人才待遇；（二）居家养老服务机构、医养康养结合机构内设医疗机构的医护人员在职称评定、技术准入和推荐评优等方面，执行与医疗机构同类人员相同的政策；（三）为从事一线养老护理工作的从业人员设立必要的岗位补贴；（四）按照规定设置居家养老服务公益性岗位；（五）支持公立医疗卫生机构与养老服务机构开展签约服务、为居家老年人建立家庭病床和开展上门服务等，提供服务所获收入在扣除成本并按规定提取各项基金后，主要用于人员奖励，不纳入所在单位绩效工资总额；（六）支持高等学校、职业学校开设养老服务相关专业；高等学校、职业学校毕业生进入居家养老服务、医养结合机构工作的，按照有关规定给予入职奖励和补贴；（七）鼓励和支持对老年人的家庭成员开展免费培训，普及照料失能、失智等老年人的护理知识和技能。
连续编号分项核对·逐项要求的履行记录
-/
def check_30d928cca349_31 : Rule :=
  ⟨"市、县（市、区）人民政府应当制定并落实下列居家养老服务激励政策：", .duty, ["建立健全养老服务领域职称评聘和技能评价工作机制，保障居家养老服务人员享有相关人才待遇", "居家养老服务机构、医养康养结合机构内设医疗机构的医护人员在职称评定、技术准入和推荐评优等方面，执行与医疗机构同类人员相同的政策", "为从事一线养老护理工作的从业人员设立必要的岗位补贴", "按照规定设置居家养老服务公益性岗位", "支持公立医疗卫生机构与养老服务机构开展签约服务、为居家老年人建立家庭病床和开展上门服务等，提供服务所获收入在扣除成本并按规定提取各项基金后，主要用于人员奖励，不纳入所在单位绩效工资总额", "支持高等学校、职业学校开设养老服务相关专业；高等学校、职业学校毕业生进入居家养老服务、医养结合机构工作的，按照有关规定给予入职奖励和补贴", "鼓励和支持对老年人的家庭成员开展免费培训，普及照料失能、失智等老年人的护理知识和技能"]⟩
theorem rule_30d928cca349_31 (e : Evidence) :
    confirmed check_30d928cca349_31 e = true ↔ e.sameCase = true ∧ e.common check_30d928cca349_31.head = .yes ∧
      (∃ s ∈ check_30d928cca349_31.items, matched check_30d928cca349_31 e s = true) ∧
      (requiresAll check_30d928cca349_31.mode = true → ∀ s ∈ check_30d928cca349_31.items, accounted check_30d928cca349_31 e s = true) :=
  confirmed_iff check_30d928cca349_31 e
set_option maxRecDepth 4096 in
example : tests check_30d928cca349_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十四条（节选）　重点治理以下影响公共卫生的不文明行为：（一）未按规定分类投放、收集、运输、处理垃圾；（二）在公共交通工具内，在幼儿园、中小学校等未成年人集中活动场所，在医疗和卫生保健机构及其他法律、法规、规章规定的禁止吸烟区域吸烟；（三）在公共场所随地吐痰、便溺、乱扔垃圾；（四）在当地人民政府禁止的区域外露天烧烤影响环境卫生。
连续编号分项核对·列举事项的分项归属
-/
def check_7526da03158f_14 : Rule :=
  ⟨"重点治理以下影响公共卫生的不文明行为：", .candidate, ["未按规定分类投放、收集、运输、处理垃圾", "在公共交通工具内，在幼儿园、中小学校等未成年人集中活动场所，在医疗和卫生保健机构及其他法律、法规、规章规定的禁止吸烟区域吸烟", "在公共场所随地吐痰、便溺、乱扔垃圾", "在当地人民政府禁止的区域外露天烧烤影响环境卫生"]⟩
theorem rule_7526da03158f_14 (e : Evidence) :
    confirmed check_7526da03158f_14 e = true ↔ e.sameCase = true ∧ e.common check_7526da03158f_14.head = .yes ∧
      (∃ s ∈ check_7526da03158f_14.items, matched check_7526da03158f_14 e s = true) ∧
      (requiresAll check_7526da03158f_14.mode = true → ∀ s ∈ check_7526da03158f_14.items, accounted check_7526da03158f_14 e s = true) :=
  confirmed_iff check_7526da03158f_14 e
set_option maxRecDepth 4096 in
example : tests check_7526da03158f_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十五条（节选）　重点治理以下影响生态环境的不文明行为：（一）非法猎捕、交易、运输、食用野生动物；（二）损坏公共绿地和绿化、环卫设施；（三）违法排放或者倾倒污水、油烟、动物尸体等各类污染物；（四）向江河、溪流、湖泊、人工水道、水库、山塘、桥涵下空间等倾倒垃圾；（五）在禁渔区、禁渔期或者使用禁用的工具、方法捕捞水产品，在市、县（市、区）人民政府公告确定的禁止垂钓区域内钓鱼。
连续编号分项核对·列举事项的分项归属
-/
def check_7526da03158f_15 : Rule :=
  ⟨"重点治理以下影响生态环境的不文明行为：", .candidate, ["非法猎捕、交易、运输、食用野生动物", "损坏公共绿地和绿化、环卫设施", "违法排放或者倾倒污水、油烟、动物尸体等各类污染物", "向江河、溪流、湖泊、人工水道、水库、山塘、桥涵下空间等倾倒垃圾", "在禁渔区、禁渔期或者使用禁用的工具、方法捕捞水产品，在市、县（市、区）人民政府公告确定的禁止垂钓区域内钓鱼"]⟩
theorem rule_7526da03158f_15 (e : Evidence) :
    confirmed check_7526da03158f_15 e = true ↔ e.sameCase = true ∧ e.common check_7526da03158f_15.head = .yes ∧
      (∃ s ∈ check_7526da03158f_15.items, matched check_7526da03158f_15 e s = true) ∧
      (requiresAll check_7526da03158f_15.mode = true → ∀ s ∈ check_7526da03158f_15.items, accounted check_7526da03158f_15 e s = true) :=
  confirmed_iff check_7526da03158f_15 e
set_option maxRecDepth 4096 in
example : tests check_7526da03158f_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十八条（节选）　本条例中下列用语的含义：（一）共有物业，是指物业管理区域内除专有部分物业、市政共用设施设备以外的属于全体业主共有的共用部位和共用设施设备；（二）业主组织，包括业主大会、业主代表大会、业主委员会和业主监督委员会；（三）前期物业管理，是指业主委员会与业主大会选聘的物业服务企业签订的物业服务合同生效前的物业管理；（四）在物业管理区域内显著位置公告或者公示，是指在物业管理区域内公告栏、主要出入口、楼道口、电梯厢等场地和向业主发送短信、微信等方式进行公告或者公示。
连续编号分项核对·列举事项的分项归属
-/
def check_515ba591fc22_58 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["共有物业，是指物业管理区域内除专有部分物业、市政共用设施设备以外的属于全体业主共有的共用部位和共用设施设备", "业主组织，包括业主大会、业主代表大会、业主委员会和业主监督委员会", "前期物业管理，是指业主委员会与业主大会选聘的物业服务企业签订的物业服务合同生效前的物业管理", "在物业管理区域内显著位置公告或者公示，是指在物业管理区域内公告栏、主要出入口、楼道口、电梯厢等场地和向业主发送短信、微信等方式进行公告或者公示"]⟩
theorem rule_515ba591fc22_58 (e : Evidence) :
    confirmed check_515ba591fc22_58 e = true ↔ e.sameCase = true ∧ e.common check_515ba591fc22_58.head = .yes ∧
      (∃ s ∈ check_515ba591fc22_58.items, matched check_515ba591fc22_58 e s = true) ∧
      (requiresAll check_515ba591fc22_58.mode = true → ∀ s ∈ check_515ba591fc22_58.items, accounted check_515ba591fc22_58 e s = true) :=
  confirmed_iff check_515ba591fc22_58 e
set_option maxRecDepth 4096 in
example : tests check_515ba591fc22_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第二十三条（节选）　市场监督管理部门应当对下列电梯实施重点安全监督检查，依法及时处理违法行为或者事故隐患：（一）公众聚集场所的电梯；（二）故障率高或者近二年发生过安全事故的电梯；（三）使用年限超过十五年的电梯；（四）其他需要实施重点安全监督检查的电梯。
连续编号分项核对·列举事项的分项归属
-/
def check_3a127ea42977_23 : Rule :=
  ⟨"市场监督管理部门应当对下列电梯实施重点安全监督检查，依法及时处理违法行为或者事故隐患：", .candidate, ["公众聚集场所的电梯", "故障率高或者近二年发生过安全事故的电梯", "使用年限超过十五年的电梯", "其他需要实施重点安全监督检查的电梯"]⟩
theorem rule_3a127ea42977_23 (e : Evidence) :
    confirmed check_3a127ea42977_23 e = true ↔ e.sameCase = true ∧ e.common check_3a127ea42977_23.head = .yes ∧
      (∃ s ∈ check_3a127ea42977_23.items, matched check_3a127ea42977_23 e s = true) ∧
      (requiresAll check_3a127ea42977_23.mode = true → ∀ s ∈ check_3a127ea42977_23.items, accounted check_3a127ea42977_23 e s = true) :=
  confirmed_iff check_3a127ea42977_23 e
set_option maxRecDepth 4096 in
example : tests check_3a127ea42977_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门应当按照下列职责，做好本行政区域内的饮用水水源保护工作：（一）生态环境主管部门负责饮用水水源保护区划定方案的制定以及相关生态环境管理的具体工作，对饮用水水源污染防治实施统一监督管理；（二）水行政主管部门负责饮用水水源地规划及相关水源工程建设的具体工作，对饮用水水资源实施统一监督管理；（三）农业农村主管部门负责饮用水水源保护区内的化肥和农药使用的统一监督管理，加强对农业生产的监督管理，防止其污染饮用水水源；（四）林业行政主管部门负责饮用水水源涵养林等的保护和管理，加强对林业生产的监督管理，防止其污染饮用水水源；（五）渔业渔政主管部门负责渔业生产的监督管理，防止其污染饮用水水源；（六）住房城乡建设主管部门负责饮用水水源保护区内的农村生活污水处理设施运行维护的监督管理；（七）卫生健康主管部门负责农村饮用水水源水质卫生监测工作；（八）发展改革、经济和信息化、财政、教育、公安、交通运输、自然资源、应急管理、文化和旅游、综合行政执法等有关部门依照有关法律、法规和本条例规定以及本级人民政府确定的职责分工，依法履行职责。
连续编号分项核对·列举事项的分项归属
-/
def check_e73df4ca2105_5 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门应当按照下列职责，做好本行政区域内的饮用水水源保护工作：", .candidate, ["生态环境主管部门负责饮用水水源保护区划定方案的制定以及相关生态环境管理的具体工作，对饮用水水源污染防治实施统一监督管理", "水行政主管部门负责饮用水水源地规划及相关水源工程建设的具体工作，对饮用水水资源实施统一监督管理", "农业农村主管部门负责饮用水水源保护区内的化肥和农药使用的统一监督管理，加强对农业生产的监督管理，防止其污染饮用水水源", "林业行政主管部门负责饮用水水源涵养林等的保护和管理，加强对林业生产的监督管理，防止其污染饮用水水源", "渔业渔政主管部门负责渔业生产的监督管理，防止其污染饮用水水源", "住房城乡建设主管部门负责饮用水水源保护区内的农村生活污水处理设施运行维护的监督管理", "卫生健康主管部门负责农村饮用水水源水质卫生监测工作", "发展改革、经济和信息化、财政、教育、公安、交通运输、自然资源、应急管理、文化和旅游、综合行政执法等有关部门依照有关法律、法规和本条例规定以及本级人民政府确定的职责分工，依法履行职责"]⟩
theorem rule_e73df4ca2105_5 (e : Evidence) :
    confirmed check_e73df4ca2105_5 e = true ↔ e.sameCase = true ∧ e.common check_e73df4ca2105_5.head = .yes ∧
      (∃ s ∈ check_e73df4ca2105_5.items, matched check_e73df4ca2105_5 e s = true) ∧
      (requiresAll check_e73df4ca2105_5.mode = true → ∀ s ∈ check_e73df4ca2105_5.items, accounted check_e73df4ca2105_5 e s = true) :=
  confirmed_iff check_e73df4ca2105_5 e
set_option maxRecDepth 4096 in
example : tests check_e73df4ca2105_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
