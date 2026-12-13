import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十一条（节选）　邮政企业及其从业人员以及代办邮政业务的单位和个人不得实施下列行为：（一）无故延误邮件投递时间；（二）拒绝办理应当办理的邮政业务或者擅自终止对邮政用户的服务；（三）私拆、隐匿、毁弃、盗窃邮件，冒领、贪污、截留、挪用、延付邮政汇款；（四）擅自改变邮政业务资费标准、增加收费项目；（五）强迫、误导用户使用高资费邮政业务，搭售其他服务或者商品；（六）出售、转让、出租、转借邮政专用标志；（七）使用邮运车辆从事邮件运递以外的经营性活动和运输国家禁止、限制运输的物品，或者以出租、转借等方式允许其他单位或者个人使用邮运车辆。
列举禁令的行为命中
-/
def check_4014c059d9c5_21 : Rule :=
  ⟨"邮政企业及其从业人员以及代办邮政业务的单位和个人不得实施下列行为：", .prohibited, ["无故延误邮件投递时间", "拒绝办理应当办理的邮政业务或者擅自终止对邮政用户的服务", "私拆、隐匿、毁弃、盗窃邮件，冒领、贪污、截留、挪用、延付邮政汇款", "擅自改变邮政业务资费标准、增加收费项目", "强迫、误导用户使用高资费邮政业务，搭售其他服务或者商品", "出售、转让、出租、转借邮政专用标志", "使用邮运车辆从事邮件运递以外的经营性活动和运输国家禁止、限制运输的物品，或者以出租、转借等方式允许其他单位或者个人使用邮运车辆"]⟩
theorem rule_4014c059d9c5_21 (e : Evidence) :
    confirmed check_4014c059d9c5_21 e = true ↔ e.sameCase = true ∧ e.common check_4014c059d9c5_21.head = .yes ∧
      (∃ s ∈ check_4014c059d9c5_21.items, matched check_4014c059d9c5_21 e s = true) ∧
      (requiresAll check_4014c059d9c5_21.mode = true → ∀ s ∈ check_4014c059d9c5_21.items, accounted check_4014c059d9c5_21 e s = true) :=
  confirmed_iff check_4014c059d9c5_21 e
set_option maxRecDepth 4096 in
example : tests check_4014c059d9c5_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十一条（节选）　任何单位和个人不得实施下列行为：（一）损毁邮政、快递服务设施或者影响邮政、快递服务设施的正常使用；（二）隐匿、毁弃、非法开拆邮件、快件；（三）扰乱邮政营业场所、快递企业营业场所正常秩序；（四）拦截、强登、扒乘运送邮件、快件的车辆；（五）未经批准，仿印邮票图案、对已发行的邮票图案进行再加工、经销仿印邮票图案；（六）销售国家禁止流通的邮票、集邮品;（七）经营、制作未经监制的通信使用的信封；（八）冒用邮政企业、快递企业名义或者专用标志；（九）伪造或者倒卖伪造的邮资凭证、邮政用品。
列举禁令的行为命中
-/
def check_4014c059d9c5_41 : Rule :=
  ⟨"任何单位和个人不得实施下列行为：", .prohibited, ["损毁邮政、快递服务设施或者影响邮政、快递服务设施的正常使用", "隐匿、毁弃、非法开拆邮件、快件", "扰乱邮政营业场所、快递企业营业场所正常秩序", "拦截、强登、扒乘运送邮件、快件的车辆", "未经批准，仿印邮票图案、对已发行的邮票图案进行再加工、经销仿印邮票图案", "销售国家禁止流通的邮票、集邮品", "经营、制作未经监制的通信使用的信封", "冒用邮政企业、快递企业名义或者专用标志", "伪造或者倒卖伪造的邮资凭证、邮政用品"]⟩
theorem rule_4014c059d9c5_41 (e : Evidence) :
    confirmed check_4014c059d9c5_41 e = true ↔ e.sameCase = true ∧ e.common check_4014c059d9c5_41.head = .yes ∧
      (∃ s ∈ check_4014c059d9c5_41.items, matched check_4014c059d9c5_41 e s = true) ∧
      (requiresAll check_4014c059d9c5_41.mode = true → ∀ s ∈ check_4014c059d9c5_41.items, accounted check_4014c059d9c5_41 e s = true) :=
  confirmed_iff check_4014c059d9c5_41 e
set_option maxRecDepth 4096 in
example : tests check_4014c059d9c5_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十五条（节选）　禁止在长城上从事下列活动:（一）取土、取砖(石)或者种植作物;（二）刻划、涂污;（三）攀登未辟为参观游览区的长城；（四）架设、安装与长城保护无关的设施、设备;（五）驾驶交通工具或者利用交通工具等跨越长城;（六）展示可能损坏长城的器具;（七）有组织在未辟为参观游览区的长城点段举行活动;（八）法律、法规禁止的其他活动。
列举禁令的行为命中
-/
def check_0653c7d0b8f3_25 : Rule :=
  ⟨"禁止在长城上从事下列活动:", .prohibited, ["取土、取砖(石)或者种植作物", "刻划、涂污", "攀登未辟为参观游览区的长城", "架设、安装与长城保护无关的设施、设备", "驾驶交通工具或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织在未辟为参观游览区的长城点段举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_0653c7d0b8f3_25 (e : Evidence) :
    confirmed check_0653c7d0b8f3_25 e = true ↔ e.sameCase = true ∧ e.common check_0653c7d0b8f3_25.head = .yes ∧
      (∃ s ∈ check_0653c7d0b8f3_25.items, matched check_0653c7d0b8f3_25 e s = true) ∧
      (requiresAll check_0653c7d0b8f3_25.mode = true → ∀ s ∈ check_0653c7d0b8f3_25.items, accounted check_0653c7d0b8f3_25 e s = true) :=
  confirmed_iff check_0653c7d0b8f3_25 e
set_option maxRecDepth 4096 in
example : tests check_0653c7d0b8f3_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十九条（节选）　预算执行情况和预算草案及其报告重点审查下列内容：（一）上一年预算执行情况是否符合人民代表大会预算决议的要求；（二）预算安排是否符合预算法等有关法律、法规的规定，预算收入的测算及相关收支政策和拟采取的措施是否妥当、可行；（三）重点支出的预算编制是否保证了党委、政府确定的年度重点工作的需要，预算安排是否合理；（四）重大投资项目是否符合财政中长期规划的要求，预算编制是否细化、规范，预算安排是否适当，绩效目标是否明确、可行；（五）对下级政府的转移性支出预算是否规范、适当;（六）政府债务是否按照国家规定纳入预算管理，预算说明中是否全面、详细地报告了债务情况；（七）预算稳定调节基金的安排是否适当；（八）其他有关情况。
列举事项的分项归属
-/
def check_8df3b1e7bbc7_19 : Rule :=
  ⟨"预算执行情况和预算草案及其报告重点审查下列内容：", .candidate, ["上一年预算执行情况是否符合人民代表大会预算决议的要求", "预算安排是否符合预算法等有关法律、法规的规定，预算收入的测算及相关收支政策和拟采取的措施是否妥当、可行", "重点支出的预算编制是否保证了党委、政府确定的年度重点工作的需要，预算安排是否合理", "重大投资项目是否符合财政中长期规划的要求，预算编制是否细化、规范，预算安排是否适当，绩效目标是否明确、可行", "对下级政府的转移性支出预算是否规范、适当", "政府债务是否按照国家规定纳入预算管理，预算说明中是否全面、详细地报告了债务情况", "预算稳定调节基金的安排是否适当", "其他有关情况"]⟩
theorem rule_8df3b1e7bbc7_19 (e : Evidence) :
    confirmed check_8df3b1e7bbc7_19 e = true ↔ e.sameCase = true ∧ e.common check_8df3b1e7bbc7_19.head = .yes ∧
      (∃ s ∈ check_8df3b1e7bbc7_19.items, matched check_8df3b1e7bbc7_19 e s = true) ∧
      (requiresAll check_8df3b1e7bbc7_19.mode = true → ∀ s ∈ check_8df3b1e7bbc7_19.items, accounted check_8df3b1e7bbc7_19 e s = true) :=
  confirmed_iff check_8df3b1e7bbc7_19 e
set_option maxRecDepth 4096 in
example : tests check_8df3b1e7bbc7_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十一条（节选）　预算执行监督的主要内容：（一）执行人民代表大会批准预算决议的情况；（二）预算公开的情况；（三）预算收支进度的情况；（四）重点支出的预算执行情况；（五）重大投资项目的实施情况；（六）转移支付资金的安排和使用情况；（七）不同预算科目、预算级次或者项目间的预算资金的调剂情况；（八）预备费、预算周转金、预算稳定调节基金和结余资金的使用情况；（九）政府债务偿还情况；（十）重大财税政策实施情况；（十一）预算执行中的其他重要事项。
列举事项的分项归属
-/
def check_8df3b1e7bbc7_21 : Rule :=
  ⟨"预算执行监督的主要内容：", .candidate, ["执行人民代表大会批准预算决议的情况", "预算公开的情况", "预算收支进度的情况", "重点支出的预算执行情况", "重大投资项目的实施情况", "转移支付资金的安排和使用情况", "不同预算科目、预算级次或者项目间的预算资金的调剂情况", "预备费、预算周转金、预算稳定调节基金和结余资金的使用情况", "政府债务偿还情况", "重大财税政策实施情况", "预算执行中的其他重要事项"]⟩
theorem rule_8df3b1e7bbc7_21 (e : Evidence) :
    confirmed check_8df3b1e7bbc7_21 e = true ↔ e.sameCase = true ∧ e.common check_8df3b1e7bbc7_21.head = .yes ∧
      (∃ s ∈ check_8df3b1e7bbc7_21.items, matched check_8df3b1e7bbc7_21 e s = true) ∧
      (requiresAll check_8df3b1e7bbc7_21.mode = true → ∀ s ∈ check_8df3b1e7bbc7_21.items, accounted check_8df3b1e7bbc7_21 e s = true) :=
  confirmed_iff check_8df3b1e7bbc7_21 e
set_option maxRecDepth 4096 in
example : tests check_8df3b1e7bbc7_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十二条（节选）　预算调整方案审查的主要内容：（一）调整的依据；（二）调整的项目和数额；（三）收支结构调整的合规性和合理性；（四）收支平衡情况；（五）其他有关情况。
列举事项的分项归属
-/
def check_8df3b1e7bbc7_32 : Rule :=
  ⟨"预算调整方案审查的主要内容：", .candidate, ["调整的依据", "调整的项目和数额", "收支结构调整的合规性和合理性", "收支平衡情况", "其他有关情况"]⟩
theorem rule_8df3b1e7bbc7_32 (e : Evidence) :
    confirmed check_8df3b1e7bbc7_32 e = true ↔ e.sameCase = true ∧ e.common check_8df3b1e7bbc7_32.head = .yes ∧
      (∃ s ∈ check_8df3b1e7bbc7_32.items, matched check_8df3b1e7bbc7_32 e s = true) ∧
      (requiresAll check_8df3b1e7bbc7_32.mode = true → ∀ s ∈ check_8df3b1e7bbc7_32.items, accounted check_8df3b1e7bbc7_32 e s = true) :=
  confirmed_iff check_8df3b1e7bbc7_32 e
set_option maxRecDepth 4096 in
example : tests check_8df3b1e7bbc7_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十六条（节选）　决算草案主要审查以下内容：（一）执行预算法等有关法律、法规的情况；（二）预算收入情况；（三）财政支出政策的实施情况；（四）预算调整及执行情况；（五）重点支出和重大投资项目资金的使用及绩效情况；（六）结转资金的使用情况；（七）资金结余情况；（八）转移支付资金的使用情况；（九）预算稳定调节基金的规模和使用情况；（十）预备费的使用情况；（十一）预算周转金规模和使用情况；（十二）经批准举借债务的规模、结构、使用和偿还等情况；（十三）政府设立各项基金的管理和使用情况；（十四）人民代表大会批准的预算决议落实情况；（十五）其他与决算有关的重要情况。
列举事项的分项归属
-/
def check_8df3b1e7bbc7_36 : Rule :=
  ⟨"决算草案主要审查以下内容：", .candidate, ["执行预算法等有关法律、法规的情况", "预算收入情况", "财政支出政策的实施情况", "预算调整及执行情况", "重点支出和重大投资项目资金的使用及绩效情况", "结转资金的使用情况", "资金结余情况", "转移支付资金的使用情况", "预算稳定调节基金的规模和使用情况", "预备费的使用情况", "预算周转金规模和使用情况", "经批准举借债务的规模、结构、使用和偿还等情况", "政府设立各项基金的管理和使用情况", "人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_8df3b1e7bbc7_36 (e : Evidence) :
    confirmed check_8df3b1e7bbc7_36 e = true ↔ e.sameCase = true ∧ e.common check_8df3b1e7bbc7_36.head = .yes ∧
      (∃ s ∈ check_8df3b1e7bbc7_36.items, matched check_8df3b1e7bbc7_36 e s = true) ∧
      (requiresAll check_8df3b1e7bbc7_36.mode = true → ∀ s ∈ check_8df3b1e7bbc7_36.items, accounted check_8df3b1e7bbc7_36 e s = true) :=
  confirmed_iff check_8df3b1e7bbc7_36 e
set_option maxRecDepth 4096 in
example : tests check_8df3b1e7bbc7_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十九条（节选）　食品小摊点经营者从事经营活动，应当具备下列条件：（一）具有符合食品卫生条件的食品制作和售货的亭、棚、车、台，具有防雨、防晒、防尘、防蝇，洗涤以及处理废水、存放垃圾和废弃物的容器；（二）接触食品的器具、工作台面以及货架、橱柜符合食品卫生条件；（三）从业人员持有有效健康证明。
逐项要求的履行记录
-/
def check_a1ca83c44c25_19 : Rule :=
  ⟨"食品小摊点经营者从事经营活动，应当具备下列条件：", .duty, ["具有符合食品卫生条件的食品制作和售货的亭、棚、车、台，具有防雨、防晒、防尘、防蝇，洗涤以及处理废水、存放垃圾和废弃物的容器", "接触食品的器具、工作台面以及货架、橱柜符合食品卫生条件", "从业人员持有有效健康证明"]⟩
theorem rule_a1ca83c44c25_19 (e : Evidence) :
    confirmed check_a1ca83c44c25_19 e = true ↔ e.sameCase = true ∧ e.common check_a1ca83c44c25_19.head = .yes ∧
      (∃ s ∈ check_a1ca83c44c25_19.items, matched check_a1ca83c44c25_19 e s = true) ∧
      (requiresAll check_a1ca83c44c25_19.mode = true → ∀ s ∈ check_a1ca83c44c25_19.items, accounted check_a1ca83c44c25_19 e s = true) :=
  confirmed_iff check_a1ca83c44c25_19 e
set_option maxRecDepth 4096 in
example : tests check_a1ca83c44c25_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
