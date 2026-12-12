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

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第二条　本市行政区域内传统村落保护和利用，适用本条例。
本条例所称的传统村落，是指形成较早，拥有较为丰富的物质形态和非物质文化遗产，具备较高的历史、文化、科学、艺术、社会等价值，具有传统风貌或者地域文化特色，列入国家级、省级和市级传统村落名录的村落。
市级传统村落申报、认定的具体办法由市住房和城乡建设主管部门制定，报市人民政府批准后实施。
地域和事项 · 「本市行政区域内传统村落保护和利用，适用本条例。」
-/
def domain_7902e4e621f0_2 : Domain := ⟨"浙江省", "丽水市", "传统村落保护和利用", false⟩
def check_7902e4e621f0_2 := route domain_7902e4e621f0_2
theorem rule_7902e4e621f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7902e4e621f0_2 p c fact other = .included ↔ territory domain_7902e4e621f0_2 p c ∧
    fact domain_7902e4e621f0_2.subject = .yes ∧ (domain_7902e4e621f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7902e4e621f0_2 p c fact other
example : check_7902e4e621f0_2 "浙江省" "丽水市" (fun _ => .yes) .no = .included := by decide
example : check_7902e4e621f0_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7902e4e621f0_2 "浙江省" "丽水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第七条　传统村落所在地村民委员会履行下列职责：
（一）参与传统村落保护发展规划的编制与实施；
（二）将传统村落保护事项纳入村规民约，引导村民按照有关要求保护文物古迹、非物质文化遗产和传统建筑及其构件；
（三）对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡（镇）人民政府、街道办事处报告；
（四）组织村民开展乡村文化活动，弘扬优秀传统民风民俗；
（五）对违反本条例的行为进行劝阻和制止，并及时向乡（镇）人民政府、街道办事处报告；
（六）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地村民委员会履行下列职责：」
-/
def check_7902e4e621f0_7 := review .obligation 6
theorem rule_7902e4e621f0_7 (xs : List Item) :
    check_7902e4e621f0_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7902e4e621f0_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7902e4e621f0_7 (List.replicate 6 .yes) = .clear := by decide
example : check_7902e4e621f0_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_7902e4e621f0_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文
第二条　本市行政区域内的人才科技融合发展相关活动，适用本条例。
本条例所称的人才科技融合发展，是指以“产业定位科技、科技索引人才、人才支撑产业”为基本逻辑闭环，围绕产业链布局创新链、人才链，优化创新创业生态、培育重点产业集群，建设与践行“绿水青山就是金山银山”理念的实践相适应的人才科技配套发展体系，实现产业转型升级、科技创新与人才集聚的有机融合。
地域和事项 · 「本市行政区域内的人才科技融合发展相关活动，适用本条例。」
-/
def domain_c473d4a755b9_2 : Domain := ⟨"浙江省", "丽水市", "的人才科技融合发展相关活动", false⟩
def check_c473d4a755b9_2 := route domain_c473d4a755b9_2
theorem rule_c473d4a755b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c473d4a755b9_2 p c fact other = .included ↔ territory domain_c473d4a755b9_2 p c ∧
    fact domain_c473d4a755b9_2.subject = .yes ∧ (domain_c473d4a755b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c473d4a755b9_2 p c fact other
example : check_c473d4a755b9_2 "浙江省" "丽水市" (fun _ => .yes) .no = .included := by decide
example : check_c473d4a755b9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c473d4a755b9_2 "浙江省" "丽水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文
第十条　南明湖保护规划应当包括下列内容：
（一）定位、目标、功能、范围及期限；
（二）水资源、水域资源、陆域资源的现状评价和环境承载能力分析；
（三）水资源、水域、水生态环境保护和控制管理方案；
（四）水域岸线的保护和开发利用的控制管理方案；
（五）旅游资源综合体、单体和旅游设施；
（六）防汛抗旱、防洪排涝；
（七）中期、长期规划实施及近期保护管理重点。
分项义务 · 「南明湖保护规划应当包括下列内容：」
-/
def check_2e6147f04e90_10 := review .obligation 7
theorem rule_2e6147f04e90_10 (xs : List Item) :
    check_2e6147f04e90_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2e6147f04e90_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2e6147f04e90_10 (List.replicate 7 .yes) = .clear := by decide
example : check_2e6147f04e90_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_2e6147f04e90_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第五条　综合行政执法部门是养犬管理工作的牵头部门，履行下列职责：
（一）负责犬只登记；
（二）捕捉除烈性犬和大型犬外的流浪犬；
（三）负责犬只收容留检管理；
（四）开展依法、科学、文明养犬培训；
（五）查处未按照规定办理登记的养犬行为；
（六）查处街面流动售犬和影响市容环境卫生的养犬行为；
（七）法律、法规规定的其他职责。
分项义务 · 「综合行政执法部门是养犬管理工作的牵头部门，履行下列职责：」
-/
def check_839a5fcdf7d8_5 := review .obligation 7
theorem rule_839a5fcdf7d8_5 (xs : List Item) :
    check_839a5fcdf7d8_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_839a5fcdf7d8_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_839a5fcdf7d8_5 (List.replicate 7 .yes) = .clear := by decide
example : check_839a5fcdf7d8_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_839a5fcdf7d8_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第六条　公安机关履行下列职责：
（一）查处犬只伤人事件；
（二）捕捉流浪犬中的烈性犬和大型犬；
（三）捕杀狂犬和疑似狂犬；
（四）法律、法规规定的其他职责。
分项义务 · 「公安机关履行下列职责：」
-/
def check_839a5fcdf7d8_6 := review .obligation 4
theorem rule_839a5fcdf7d8_6 (xs : List Item) :
    check_839a5fcdf7d8_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_839a5fcdf7d8_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_839a5fcdf7d8_6 (List.replicate 4 .yes) = .clear := by decide
example : check_839a5fcdf7d8_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_839a5fcdf7d8_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第七条　农业农村部门履行下列职责：
（一）犬只的防疫、检疫、疫情监测；
（二）犬只狂犬病的认定；
（三）犬只诊疗活动的监管；
（四）死亡犬只无害化处理的指导；
（五）法律、法规规定的其他职责。
分项义务 · 「农业农村部门履行下列职责：」
-/
def check_839a5fcdf7d8_7 := review .obligation 5
theorem rule_839a5fcdf7d8_7 (xs : List Item) :
    check_839a5fcdf7d8_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_839a5fcdf7d8_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_839a5fcdf7d8_7 (List.replicate 5 .yes) = .clear := by decide
example : check_839a5fcdf7d8_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_839a5fcdf7d8_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第二十一条　养犬人应当依法、科学、文明养犬，遵守公共秩序，维护社会公德，不得干扰他人生活，不得破坏市容环境卫生和公共设施。
养犬人应当遵守下列规定：
（一）采取有效措施防止犬只自行外出；
（二）单位养犬的，在单位内圈养或者拴养，非因免疫、诊疗需要，禁止外出；
（三）采取有效措施，即时制止犬只吠叫干扰他人生产生活；
（四）采取有效约束措施避免犬只伤害他人；
（五）不得在人群聚集场所放任犬只追逐嬉闹干扰他人；
（六）不得在公共通道、楼道、楼顶、绿地、地下室等公共区域饲养犬只；
（七）不得遗弃、虐待犬只。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_839a5fcdf7d8_21 := review .obligation 7
theorem rule_839a5fcdf7d8_21 (xs : List Item) :
    check_839a5fcdf7d8_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_839a5fcdf7d8_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_839a5fcdf7d8_21 (List.replicate 7 .yes) = .clear := by decide
example : check_839a5fcdf7d8_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_839a5fcdf7d8_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第二十二条　养犬人携带犬只外出时，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）由完全民事行为能力人采用长度不超过一点五米的束犬链（绳），或者采取装入犬袋、犬笼等措施有效管控犬只；
（三）在电梯或者楼梯等狭小空间，采取佩戴嘴套、怀抱或者装入犬袋、犬笼等措施有效管控犬只；
（四）主动避让他人；
（五）即时清除犬只粪便、呕吐物。
分项义务 · 「养犬人携带犬只外出时，应当遵守下列规定：」
-/
def check_839a5fcdf7d8_22 := review .obligation 5
theorem rule_839a5fcdf7d8_22 (xs : List Item) :
    check_839a5fcdf7d8_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_839a5fcdf7d8_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_839a5fcdf7d8_22 (List.replicate 5 .yes) = .clear := by decide
example : check_839a5fcdf7d8_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_839a5fcdf7d8_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第三十条　垃圾运输单位应当遵守下列规定：
（一）从事垃圾运输的机动车辆应当规范使用行驶、装卸记录仪，并配备全密闭运输机械装置或者密闭苫盖装置；
（二）随车携带相关行政主管部门核发的证件，统一标志、标识；
（三）按照指定的时间、路线行驶，在指定的地点倾卸。
分项义务 · 「垃圾运输单位应当遵守下列规定：」
-/
def check_a584eab4605a_30 := review .obligation 3
theorem rule_a584eab4605a_30 (xs : List Item) :
    check_a584eab4605a_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a584eab4605a_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a584eab4605a_30 (List.replicate 3 .yes) = .clear := by decide
example : check_a584eab4605a_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_a584eab4605a_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文
第五条　市、县（市、区）人民政府统筹协调本行政区域居家养老服务工作，履行下列职责：
（一）将居家养老服务工作纳入本级国民经济和社会发展规划纲要以及政府年度工作计划；
（二）建立与本行政区域人口老龄化程度、居家养老服务需求状况和经济社会发展水平相适应的财政保障机制；
（三）统筹规划居家养老服务设施建设以及适老化改造；
（四）培育发展养老服务产业，引导支持社会力量参与居家养老服务工作；
（五）法律、法规和规章规定的其他居家养老服务职责。
分项义务 · 「市、县（市、区）人民政府统筹协调本行政区域居家养老服务工作，履行下列职责：」
-/
def check_30d928cca349_5 := review .obligation 5
theorem rule_30d928cca349_5 (xs : List Item) :
    check_30d928cca349_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_30d928cca349_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_30d928cca349_5 (List.replicate 5 .yes) = .clear := by decide
example : check_30d928cca349_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_30d928cca349_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第八条　施工单位应当遵守下列规定：
（一）向负有扬尘污染防治监督管理职责的部门备案；
（二）制定并落实施工扬尘污染防治实施方案，承担施工期间扬尘污染防治的主体责任；
（三）建立施工扬尘污染防治责任制，在施工工地出入口显著位置公示扬尘污染防治措施、负责人和负有扬尘污染防治监督管理职责的部门及举报电话等信息；
（四）施工中运输易产生扬尘的物料需要经过禁止、限制通行区域、路段的，向公安机关交通管理部门申请在禁止、限制通行区域、路段内运输易产生扬尘的物料的车辆的行驶路线和通行时间。
分项义务 · 「施工单位应当遵守下列规定：」
-/
def check_dcc52cd1a220_8 := review .obligation 4
theorem rule_dcc52cd1a220_8 (xs : List Item) :
    check_dcc52cd1a220_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dcc52cd1a220_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_8 (List.replicate 4 .yes) = .clear := by decide
example : check_dcc52cd1a220_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_dcc52cd1a220_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十条　建设工程施工应当遵守下列规定：
（一）在施工工地边界设置符合要求的硬质密闭围挡；
（二）对施工工地出入口、主要道路、加工区等进行硬化处理，并辅以洒水或者喷淋等有效防尘措施；确因生态、耕种等原因不能硬化的，采取其他有效防尘措施；
（三）施工工地出入口内侧设置车辆冲洗设施以及配套的排水、泥浆沉淀设施，将车辆冲洗干净后方可驶出；保持施工工地出入口五十米范围内的道路清洁；
（四）土石方作业时采取洒水、喷淋或者遮盖等有效防尘措施；风力六级以上天气停止土石方作业；
（五）在产生泥浆的施工环节设置有效防止泥浆溢流的泥浆池或者泥浆沟，并采用密封式罐车清运泥浆；
（六）在施工现场搅拌砂浆或者混凝土的场地采取设置封闭式防护棚或者喷淋等有效防尘措施；
（七）国家和省规定的其他措施。
分项义务 · 「建设工程施工应当遵守下列规定：」
-/
def check_dcc52cd1a220_10 := review .obligation 7
theorem rule_dcc52cd1a220_10 (xs : List Item) :
    check_dcc52cd1a220_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_dcc52cd1a220_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_10 (List.replicate 7 .yes) = .clear := by decide
example : check_dcc52cd1a220_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_dcc52cd1a220_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十一条　房屋建筑工程施工除遵守本规定第十条规定外，还应当遵守下列规定：
（一）及时清理脚手板上的垃圾，拆除脚手架、脚手板和密目式安全网时先清理残留灰渣或者采取喷淋等有效防尘措施；
（二）清扫楼层内、高处平台的建筑垃圾时采取喷淋或者洒水等有效防尘措施，不得高空抛掷、扬洒建筑垃圾；
（三）对占地面积五千平方米以上的房屋建筑工地，按照有关要求安装扬尘视频监控设备和颗粒物在线监测设备，并与住房和城乡建设主管部门的监控设备联网。
分项义务 · 「房屋建筑工程施工除遵守本规定第十条规定外，还应当遵守下列规定：」
-/
def check_dcc52cd1a220_11 := review .obligation 3
theorem rule_dcc52cd1a220_11 (xs : List Item) :
    check_dcc52cd1a220_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dcc52cd1a220_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_11 (List.replicate 3 .yes) = .clear := by decide
example : check_dcc52cd1a220_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_dcc52cd1a220_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十二条　市政基础设施工程施工除遵守本规定第十条规定外，还应当遵守下列规定：
（一）在路面切割、铣刨、挖掘、破碎等易产生扬尘的施工环节采取洒水或者喷淋等有效防尘措施；
（二）采取分段开挖、分段回填方式施工的，对已回填的沟槽采取覆盖或者洒水等有效防尘措施；
（三）道路、绿地内地下管线敷设工程施工完成后，及时恢复原貌；
（四）清扫施工现场和养护道路基层时采取洒水或者覆盖等有效防尘措施。
分项义务 · 「市政基础设施工程施工除遵守本规定第十条规定外，还应当遵守下列规定：」
-/
def check_dcc52cd1a220_12 := review .obligation 4
theorem rule_dcc52cd1a220_12 (xs : List Item) :
    check_dcc52cd1a220_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dcc52cd1a220_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_12 (List.replicate 4 .yes) = .clear := by decide
example : check_dcc52cd1a220_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_dcc52cd1a220_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十四条　绿化施工应当遵守下列规定：
（一）土壤在路面堆放时铺垫隔离物；
（二）对四十八小时内不能栽植的行道树树穴、迁移绿化植被后四十八小时内未补植的裸露土地、尚未清运的土壤、废弃物料等采取遮盖或者洒水等有效防尘措施；
（三）道路中心隔离带、分车带、路边绿化带等内的回填土边缘低于路缘石；
（四）法律、法规、规章规定的其他防尘措施。
分项义务 · 「绿化施工应当遵守下列规定：」
-/
def check_dcc52cd1a220_14 := review .obligation 4
theorem rule_dcc52cd1a220_14 (xs : List Item) :
    check_dcc52cd1a220_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dcc52cd1a220_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_14 (List.replicate 4 .yes) = .clear := by decide
example : check_dcc52cd1a220_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_dcc52cd1a220_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十五条　堆放工程渣土等建筑垃圾、水泥、砂土和其他易产生扬尘的物料的堆场应当遵守下列规定：
（一）对堆场进行密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施；
（二）除堆放建筑垃圾、渣土的堆场外，对堆场地面采取硬化处理、铺垫钢板或者透水铺装等有效防尘措施；
（三）划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；
（四）装卸物料时采取密闭、喷淋或者洒水等有效防尘措施；
（五）采用密闭输送设备作业的，在装卸处采取吸尘或者喷淋等有效防尘措施；
（六）法律、法规、规章规定的其他防尘措施。
分项义务 · 「堆放工程渣土等建筑垃圾、水泥、砂土和其他易产生扬尘的物料的堆场应当遵守下列规定：」
-/
def check_dcc52cd1a220_15 := review .obligation 6
theorem rule_dcc52cd1a220_15 (xs : List Item) :
    check_dcc52cd1a220_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dcc52cd1a220_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_15 (List.replicate 6 .yes) = .clear := by decide
example : check_dcc52cd1a220_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_dcc52cd1a220_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十六条　运输建筑垃圾、渣土、砂石、土方、水泥、煤炭、预拌混凝土和预拌砂浆等易产生扬尘的物料的车辆应当遵守下列规定：
（一）采取密闭或者其他有效措施防止物料遗撒造成扬尘污染；
（二）经过除泥、冲洗干净后方可驶出装卸场所；
（三）需要经过禁止、限制通行区域、路段的，按照规定的行驶路线、通行时间行驶；
（四）法律、法规、规章规定的其他防尘措施。
分项义务 · 「运输建筑垃圾、渣土、砂石、土方、水泥、煤炭、预拌混凝土和预拌砂浆等易产生扬尘的物料的车辆应当遵守下列规定：」
-/
def check_dcc52cd1a220_16 := review .obligation 4
theorem rule_dcc52cd1a220_16 (xs : List Item) :
    check_dcc52cd1a220_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dcc52cd1a220_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_16 (List.replicate 4 .yes) = .clear := by decide
example : check_dcc52cd1a220_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_dcc52cd1a220_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第十七条　城市公共场所和城市道路保洁应当遵守下列规定：
（一）在城市主要道路采用机械化清扫和其他科学合理的低尘作业方式；
（二）定期冲洗绿化带、行道树以及其他植物上附着的积尘和道路上的泥土、泥浆；
（三）在高温、干燥等易产生扬尘的气象条件下增加城市主要道路的洒水次数；
（四）采用人工方式清扫作业的，辅以洒水或者喷淋等有效防尘措施；
（五）法律、法规、规章规定的其他防尘措施。
分项义务 · 「城市公共场所和城市道路保洁应当遵守下列规定：」
-/
def check_dcc52cd1a220_17 := review .obligation 5
theorem rule_dcc52cd1a220_17 (xs : List Item) :
    check_dcc52cd1a220_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dcc52cd1a220_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dcc52cd1a220_17 (List.replicate 5 .yes) = .clear := by decide
example : check_dcc52cd1a220_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_dcc52cd1a220_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，继承和发扬中华民族传统美德，弘扬践行浙西南革命精神，遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德，维护公序良俗，树立新风正气，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_7526da03158f_2 : Domain := ⟨"浙江省", "丽水市", "的文明行为促进工作", false⟩
def check_7526da03158f_2 := route domain_7526da03158f_2
theorem rule_7526da03158f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7526da03158f_2 p c fact other = .included ↔ territory domain_7526da03158f_2 p c ∧
    fact domain_7526da03158f_2.subject = .yes ∧ (domain_7526da03158f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7526da03158f_2 p c fact other
example : check_7526da03158f_2 "浙江省" "丽水市" (fun _ => .yes) .no = .included := by decide
example : check_7526da03158f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7526da03158f_2 "浙江省" "丽水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文
第二条　本市行政区域内烟花爆竹的经营、燃放以及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的经营、燃放以及相关监督管理活动，适用本规定。」
-/
def domain_270a9c4cfc08_2 : Domain := ⟨"浙江省", "丽水市", "烟花爆竹的经营、燃放以及相关监督管理活动", false⟩
def check_270a9c4cfc08_2 := route domain_270a9c4cfc08_2
theorem rule_270a9c4cfc08_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_270a9c4cfc08_2 p c fact other = .included ↔ territory domain_270a9c4cfc08_2 p c ∧
    fact domain_270a9c4cfc08_2.subject = .yes ∧ (domain_270a9c4cfc08_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_270a9c4cfc08_2 p c fact other
example : check_270a9c4cfc08_2 "浙江省" "丽水市" (fun _ => .yes) .no = .included := by decide
example : check_270a9c4cfc08_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_270a9c4cfc08_2 "浙江省" "丽水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第二条　本条例适用于本市行政区域内住宅物业管理及其监督管理活动。
本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理的方式，对物业管理区域内的房屋以及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内住宅物业管理及其监督管理活动。」
-/
def domain_515ba591fc22_2 : Domain := ⟨"浙江省", "丽水市", "住宅物业管理及其监督管理活动", false⟩
def check_515ba591fc22_2 := route domain_515ba591fc22_2
theorem rule_515ba591fc22_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_515ba591fc22_2 p c fact other = .included ↔ territory domain_515ba591fc22_2 p c ∧
    fact domain_515ba591fc22_2.subject = .yes ∧ (domain_515ba591fc22_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_515ba591fc22_2 p c fact other
example : check_515ba591fc22_2 "浙江省" "丽水市" (fun _ => .yes) .no = .included := by decide
example : check_515ba591fc22_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_515ba591fc22_2 "浙江省" "丽水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第二十二条　业主委员会履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，向业主大会报告履职和财务收支情况，并在物业管理区域内显著位置公布，接受业主询问或者质询；
（三）拟订物业管理区域内部管理制度以及共有物业、共有资金的管理与使用方案；
（四）拟订物业服务人选聘方案，物业服务内容、标准以及收费方案或者其他公摊费用的收取标准方案；
（五）组织筹集和监督使用物业专项维修资金，以及管理共用设施设备；
（六）代表业主与业主大会选聘或者续聘的物业服务人签订物业服务合同，监督和协助物业服务人履行物业服务合同；
（七）制作和保管会议记录、业主以及业主代表名册、业主委员会选举以及备案材料、共有物业档案、会计凭证、会计账簿、财务报表等有关文件和工作档案，并接受业主查询；
（八）及时了解业主、非业主使用人的意见和建议，督促业主、非业主使用人遵守管理规约、交纳物业管理费以及其他费用，调解因物业使用、维护和管理产生的纠纷；
（九）按照业主大会决定或者业主大会议事规则聘请执行秘书、财务人员；
（十）配合街道办事处、乡（镇）人民政府、居（村）民委员会做好物业管理区域的社区建设工作；
（十一）法律、法规规定或者业主大会赋予的其他职责。
业主委员会应当于会议召开三日前，将业主委员会会议的内容和议程在物业管理区域内显著位置公示，听取业主和非业主使用人的意见和建议。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_515ba591fc22_22 := review .obligation 11
theorem rule_515ba591fc22_22 (xs : List Item) :
    check_515ba591fc22_22 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_515ba591fc22_22 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_515ba591fc22_22 (List.replicate 11 .yes) = .clear := by decide
example : check_515ba591fc22_22 (List.replicate 11 .unknown) = .pending := by decide
example : check_515ba591fc22_22 (List.replicate 10 .no) = .wrongCount := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第四十七条　物业管理区域内禁止下列行为：
（一）违法拆除、变动房屋主体或者承重结构，违法挖掘房屋地下空间，或者超过原设计标准增加房屋使用荷载；
（二）将阳台或者无防水要求的房间改为卫生间、厨房，或者将卫生间改在下层住户的卧室、客厅、餐厅、书房和厨房的上方；
（三）违法搭建、改建建筑物、构筑物；
（四）擅自改变房屋用途或者将配套设施挪作他用；
（五）破坏或者擅自改变房屋外立面；
（六）擅自将雨污水混接或者在供水、排水管上接管；损害管道燃气设施，占用、堵塞、封闭管道设施影响公共安全；
（七）擅自占用绿地，损毁绿化植物和设施；
（八）损坏消防设施、器材，占用、堵塞、封闭公共通道、疏散通道、安全出口、消防车通道和消防登高操作场地；
（九）违反规定在疏散通道、安全出口、楼梯间等区域停放电动自行车，或者私拉电线和插座给电动自行车充电；
（十）违法饲养动物；
（十一）损坏或者擅自占用、改建共有物业；
（十二）违规倾倒建筑垃圾、投放生活垃圾，任意堆放杂物、排放污水和油烟废气、露天焚烧；
（十三）法律、法规禁止的其他行为。
物业管理区域内发生上述行为时，业主、非业主使用人有权投诉、举报，物业服务人、业主委员会应当及时劝阻、制止；劝阻、制止无效的，业主、物业服务人、业主委员会应当及时报告有关行政机关，有关行政机关应当依法及时处理，相关业主和非业主使用人应当积极予以配合。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_515ba591fc22_47 := review .prohibition 13
theorem rule_515ba591fc22_47 (xs : List Item) :
    check_515ba591fc22_47 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_515ba591fc22_47 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_515ba591fc22_47 (List.replicate 13 .no) = .clear := by decide
example : check_515ba591fc22_47 (List.replicate 13 .unknown) = .pending := by decide
example : check_515ba591fc22_47 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第十八条　电梯乘用人应当服从电梯使用单位的管理，安全、文明乘用电梯，不得有下列行为：
（一）乘用明示停止使用的电梯；
（二）超过额定载荷使用电梯；
（三）强行开启、阻挡关闭或者倚靠电梯门，在电梯轿厢内打闹、蹦跳、吸烟、使用明火、遗撒垃圾，在运行的自动扶梯、自动人行道上攀爬、逆行或者在其出入口滞留；
（四）破坏电梯零部件、紧急报警装置、电梯安全标志标识或者其他电梯附属设施；
（五）非紧急状态下使用紧急停止、报警装置；
（六）未采取安全防护、防洒漏措施运送建筑垃圾、装修材料或者大件物品；
（七）非法携带易燃、易爆、腐蚀性强等危险物品乘用电梯；
（八）使用公众聚集场所、住宅的乘客电梯运载电动摩托车、电动自行车或者其蓄电池；
（九）其他危及电梯安全运行的行为。
监护人应当对被监护人安全、文明使用电梯履行监护职责。
发现电梯乘用人有本条第一款所列行为的，其他电梯乘用人有权劝阻，电梯使用单位应当予以劝阻、制止；电梯乘用人不听劝阻、制止的，电梯使用单位应当及时向市场监督管理、公安、消防救援等部门报告，相关部门应当及时依法予以处理。
分项禁止 · 「电梯乘用人应当服从电梯使用单位的管理，安全、文明乘用电梯，不得有下列行为：」
-/
def check_3a127ea42977_18 := review .prohibition 9
theorem rule_3a127ea42977_18 (xs : List Item) :
    check_3a127ea42977_18 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_3a127ea42977_18 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_3a127ea42977_18 (List.replicate 9 .no) = .clear := by decide
example : check_3a127ea42977_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_3a127ea42977_18 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文
第十八条　在饮用水水源二级保护区内，除法律、行政法规和《浙江省饮用水水源保护条例》规定的饮用水水源准保护区内禁止的行为外，还禁止下列行为：
（一）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（二）投饵式养殖；
（三）宜耕后备土地资源开发；
（四）法律、法规规定的其他禁止性行为。
在饮用水水源二级保护区内从事旅游、住宿或者餐饮经营等活动的，应当符合法律、法规的规定。
分项禁止 · 「在饮用水水源二级保护区内，除法律、行政法规和《浙江省饮用水水源保护条例》规定的饮用水水源准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_e73df4ca2105_18 := review .prohibition 4
theorem rule_e73df4ca2105_18 (xs : List Item) :
    check_e73df4ca2105_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e73df4ca2105_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e73df4ca2105_18 (List.replicate 4 .no) = .clear := by decide
example : check_e73df4ca2105_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_e73df4ca2105_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文
第十九条　农村饮用水水源保护范围内禁止下列行为：
（一）设置排污口或者向水体倾倒、排放废弃物、污水以及其他可能污染水体的物质；
（二）投饵式水产养殖；
（三）宜耕后备土地资源开发；
（四）抛弃、掩埋动物尸体；
（五）法律、法规规定的其他禁止性行为以及其他可能污染水源的活动。
违反前款规定的，当地村民委员会应当予以制止，并及时向当地乡（镇）人民政府、街道办事处或者生态环境等主管部门报告；当地乡（镇）人民政府、街道办事处或者生态环境等主管部门应当及时依法处理。
分项禁止 · 「农村饮用水水源保护范围内禁止下列行为：」
-/
def check_e73df4ca2105_19 := review .prohibition 5
theorem rule_e73df4ca2105_19 (xs : List Item) :
    check_e73df4ca2105_19 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e73df4ca2105_19 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e73df4ca2105_19 (List.replicate 5 .no) = .clear := by decide
example : check_e73df4ca2105_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_e73df4ca2105_19 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
