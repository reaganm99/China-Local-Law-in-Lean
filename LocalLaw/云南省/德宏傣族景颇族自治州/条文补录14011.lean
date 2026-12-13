import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第四条（节选）　自治州、县（市）人民政府应当加强乡村清洁工作，将其纳入国民经济和社会发展规划及年度工作计划，所需经费列入同级财政预算，主要职责是：（一）制定推进乡村清洁的政策措施；（二）制定乡村清洁基础设施建设规划；（三）统筹建设垃圾无害化处置和污水处理设施；（四）扶持乡村清洁基础设施建设；（五）鼓励支持社会投资主体参与乡村清洁基础设施的建设、运营管理和资源化利用；（六）对乡村清洁工作进行监督管理和检查考核；（七）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_15fd050bfd24_4 : Rule :=
  ⟨"自治州、县（市）人民政府应当加强乡村清洁工作，将其纳入国民经济和社会发展规划及年度工作计划，所需经费列入同级财政预算，主要职责是：", .role, ["制定推进乡村清洁的政策措施", "制定乡村清洁基础设施建设规划", "统筹建设垃圾无害化处置和污水处理设施", "扶持乡村清洁基础设施建设", "鼓励支持社会投资主体参与乡村清洁基础设施的建设、运营管理和资源化利用", "对乡村清洁工作进行监督管理和检查考核", "其他有关乡村清洁的事项"]⟩
theorem rule_15fd050bfd24_4 (e : Evidence) :
    confirmed check_15fd050bfd24_4 e = true ↔ e.sameCase = true ∧ e.common check_15fd050bfd24_4.head = .yes ∧
      (∃ s ∈ check_15fd050bfd24_4.items, matched check_15fd050bfd24_4 e s = true) ∧
      (requiresAll check_15fd050bfd24_4.mode = true → ∀ s ∈ check_15fd050bfd24_4.items, accounted check_15fd050bfd24_4 e s = true) :=
  confirmed_iff check_15fd050bfd24_4 e
set_option maxRecDepth 4096 in
example : tests check_15fd050bfd24_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第五条（节选）　乡（镇）人民政府负责组织实施辖区范围内的乡村清洁工作，主要职责是：（一）制定和组织实施本乡（镇）的乡村清洁工作计划；（二）结合村庄规划实施乡村清洁基础设施建设；（三）对乡村垃圾进行转运、处置；（四）对乡村污水进行处理；（五）对乡村清洁设施进行维护和管理；（六）对乡村清洁进行巡查，督促村（居）民委员会、村（居）民小组等村（居）民自治组织和有关单位履行乡村清洁工作职责；（七）对乡村清洁投入的资金、收取的费用和支出情况进行监督检查；（八）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_15fd050bfd24_5 : Rule :=
  ⟨"乡（镇）人民政府负责组织实施辖区范围内的乡村清洁工作，主要职责是：", .role, ["制定和组织实施本乡（镇）的乡村清洁工作计划", "结合村庄规划实施乡村清洁基础设施建设", "对乡村垃圾进行转运、处置", "对乡村污水进行处理", "对乡村清洁设施进行维护和管理", "对乡村清洁进行巡查，督促村（居）民委员会、村（居）民小组等村（居）民自治组织和有关单位履行乡村清洁工作职责", "对乡村清洁投入的资金、收取的费用和支出情况进行监督检查", "其他有关乡村清洁的事项"]⟩
theorem rule_15fd050bfd24_5 (e : Evidence) :
    confirmed check_15fd050bfd24_5 e = true ↔ e.sameCase = true ∧ e.common check_15fd050bfd24_5.head = .yes ∧
      (∃ s ∈ check_15fd050bfd24_5.items, matched check_15fd050bfd24_5 e s = true) ∧
      (requiresAll check_15fd050bfd24_5.mode = true → ∀ s ∈ check_15fd050bfd24_5.items, accounted check_15fd050bfd24_5 e s = true) :=
  confirmed_iff check_15fd050bfd24_5 e
set_option maxRecDepth 4096 in
example : tests check_15fd050bfd24_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第六条（节选）　村（居）民委员会、村（居）民小组等村（居）民自治组织负责组织实施辖区范围内的乡村清洁工作，主要职责是：（一）建立乡村清洁管理制度；（二）落实乡村清洁责任制；（三）对乡村垃圾进行收集、转运、处置；（四）对垃圾、污水处理设施、公共厕所等进行日常维护和管理；（五）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_15fd050bfd24_6 : Rule :=
  ⟨"村（居）民委员会、村（居）民小组等村（居）民自治组织负责组织实施辖区范围内的乡村清洁工作，主要职责是：", .role, ["建立乡村清洁管理制度", "落实乡村清洁责任制", "对乡村垃圾进行收集、转运、处置", "对垃圾、污水处理设施、公共厕所等进行日常维护和管理", "其他有关乡村清洁的事项"]⟩
theorem rule_15fd050bfd24_6 (e : Evidence) :
    confirmed check_15fd050bfd24_6 e = true ↔ e.sameCase = true ∧ e.common check_15fd050bfd24_6.head = .yes ∧
      (∃ s ∈ check_15fd050bfd24_6.items, matched check_15fd050bfd24_6 e s = true) ∧
      (requiresAll check_15fd050bfd24_6.mode = true → ∀ s ∈ check_15fd050bfd24_6.items, accounted check_15fd050bfd24_6 e s = true) :=
  confirmed_iff check_15fd050bfd24_6 e
set_option maxRecDepth 4096 in
example : tests check_15fd050bfd24_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十七条（节选）　严格管理区内携犬出户，应当遵守下列规定：（一）为犬只佩戴犬牌，束犬链（绳）长度不超过1.5米，由完全民事行为能力人牵引；（二）主动避让他人尤其是老年人、残疾人、孕妇和儿童；（三）不得放任犬只影响城市道路交通秩序，不得携犬只乘坐公共汽车等公共交通工具，携犬只乘坐出租车时应当征得驾驶员同意；（四）进入电梯等密闭空间，应当避开他人；（五）即时清除犬只排泄物；（六）法律、法规的其他规定。
逐项要求的履行记录
-/
def check_a0f84fdbd3e2_17 : Rule :=
  ⟨"严格管理区内携犬出户，应当遵守下列规定：", .duty, ["为犬只佩戴犬牌，束犬链（绳）长度不超过1.5米，由完全民事行为能力人牵引", "主动避让他人尤其是老年人、残疾人、孕妇和儿童", "不得放任犬只影响城市道路交通秩序，不得携犬只乘坐公共汽车等公共交通工具，携犬只乘坐出租车时应当征得驾驶员同意", "进入电梯等密闭空间，应当避开他人", "即时清除犬只排泄物", "法律、法规的其他规定"]⟩
theorem rule_a0f84fdbd3e2_17 (e : Evidence) :
    confirmed check_a0f84fdbd3e2_17 e = true ↔ e.sameCase = true ∧ e.common check_a0f84fdbd3e2_17.head = .yes ∧
      (∃ s ∈ check_a0f84fdbd3e2_17.items, matched check_a0f84fdbd3e2_17 e s = true) ∧
      (requiresAll check_a0f84fdbd3e2_17.mode = true → ∀ s ∈ check_a0f84fdbd3e2_17.items, accounted check_a0f84fdbd3e2_17 e s = true) :=
  confirmed_iff check_a0f84fdbd3e2_17 e
set_option maxRecDepth 4096 in
example : tests check_a0f84fdbd3e2_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十三条（节选）　在公共环境卫生方面，重点治理下列不文明行为：（一）随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物；（二）在室内公共场所、公共交通工具内等禁止吸烟场所吸烟（含电子烟）；（三）违规排放油烟、污水，倾倒泔水或者其他污秽物；（四）毁坏公共绿地、采挖公共植物，攀摘公共树木花果；（五）在公共区域内的建筑物、构筑物和设施设备、管线及树木上违规张贴、涂写、刻画及挂置物品。
列举事项的分项归属
-/
def check_26adc26992a1_23 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列不文明行为：", .candidate, ["随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物", "在室内公共场所、公共交通工具内等禁止吸烟场所吸烟（含电子烟）", "违规排放油烟、污水，倾倒泔水或者其他污秽物", "毁坏公共绿地、采挖公共植物，攀摘公共树木花果", "在公共区域内的建筑物、构筑物和设施设备、管线及树木上违规张贴、涂写、刻画及挂置物品"]⟩
theorem rule_26adc26992a1_23 (e : Evidence) :
    confirmed check_26adc26992a1_23 e = true ↔ e.sameCase = true ∧ e.common check_26adc26992a1_23.head = .yes ∧
      (∃ s ∈ check_26adc26992a1_23.items, matched check_26adc26992a1_23 e s = true) ∧
      (requiresAll check_26adc26992a1_23.mode = true → ∀ s ∈ check_26adc26992a1_23.items, accounted check_26adc26992a1_23 e s = true) :=
  confirmed_iff check_26adc26992a1_23 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十四条（节选）　在公共场所秩序方面，重点治理下列不文明行为：（一）在公共场所大声喧哗、争吵谩骂、酗酒滋事，妨碍他人正常生活、学习和工作；（二）踩踏、躺卧公共座椅，在公共交通工具内进食、嬉戏打闹、霸占座位或者强迫他人让座，妨碍他人乘坐和驾驶人安全驾驶；（三）从建筑物、构筑物及其他设施内向外抛洒物品；（四）违反规定饲养烈性犬、大型犬，遛犬不牵绳，犬便不清理，随意遗弃犬只，干扰他人正常生活；（五）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；（六）在公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量。
列举事项的分项归属
-/
def check_26adc26992a1_24 : Rule :=
  ⟨"在公共场所秩序方面，重点治理下列不文明行为：", .candidate, ["在公共场所大声喧哗、争吵谩骂、酗酒滋事，妨碍他人正常生活、学习和工作", "踩踏、躺卧公共座椅，在公共交通工具内进食、嬉戏打闹、霸占座位或者强迫他人让座，妨碍他人乘坐和驾驶人安全驾驶", "从建筑物、构筑物及其他设施内向外抛洒物品", "违反规定饲养烈性犬、大型犬，遛犬不牵绳，犬便不清理，随意遗弃犬只，干扰他人正常生活", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传", "在公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量"]⟩
theorem rule_26adc26992a1_24 (e : Evidence) :
    confirmed check_26adc26992a1_24 e = true ↔ e.sameCase = true ∧ e.common check_26adc26992a1_24.head = .yes ∧
      (∃ s ∈ check_26adc26992a1_24.items, matched check_26adc26992a1_24 e s = true) ∧
      (requiresAll check_26adc26992a1_24.mode = true → ∀ s ∈ check_26adc26992a1_24.items, accounted check_26adc26992a1_24 e s = true) :=
  confirmed_iff check_26adc26992a1_24 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十七条（节选）　在旅游观光方面，重点治理下列不文明行为：（一）旅游经营者和从业人员虚假宣传、强迫消费、欺诈游客；（二）不尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌；（三）不遵守景区秩序、景区引导和管理，干扰他人正常旅游活动；（四）破坏景区景观、植被、地形地貌，攀爬、刻画、涂污或者以其他方式损坏旅游地文物及其他设施设备；（五）破坏、污损英雄烈士纪念设施，从事有损纪念英雄烈士环境和氛围的活动。
列举事项的分项归属
-/
def check_26adc26992a1_27 : Rule :=
  ⟨"在旅游观光方面，重点治理下列不文明行为：", .candidate, ["旅游经营者和从业人员虚假宣传、强迫消费、欺诈游客", "不尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌", "不遵守景区秩序、景区引导和管理，干扰他人正常旅游活动", "破坏景区景观、植被、地形地貌，攀爬、刻画、涂污或者以其他方式损坏旅游地文物及其他设施设备", "破坏、污损英雄烈士纪念设施，从事有损纪念英雄烈士环境和氛围的活动"]⟩
theorem rule_26adc26992a1_27 (e : Evidence) :
    confirmed check_26adc26992a1_27 e = true ↔ e.sameCase = true ∧ e.common check_26adc26992a1_27.head = .yes ∧
      (∃ s ∈ check_26adc26992a1_27.items, matched check_26adc26992a1_27 e s = true) ∧
      (requiresAll check_26adc26992a1_27.mode = true → ∀ s ∈ check_26adc26992a1_27.items, accounted check_26adc26992a1_27 e s = true) :=
  confirmed_iff check_26adc26992a1_27 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十八条（节选）　在经营服务方面，重点治理下列不文明行为：（一）商场、超市等经营者不诚信经营、不明码标价，以次充好、缺斤少两；（二）互联网交通工具租赁经营企业未有效履行向社会投放共享交通工具管理职责，影响道路交通秩序和市容市貌；（三）设定不公平、不合理的交易条件，串通涨价或者不执行政府定价、政府指导价，强制交易；（四）向未成年人销售烟、酒，提供文身服务；（五）文化娱乐场所提供低俗产品和服务。
列举事项的分项归属
-/
def check_26adc26992a1_28 : Rule :=
  ⟨"在经营服务方面，重点治理下列不文明行为：", .candidate, ["商场、超市等经营者不诚信经营、不明码标价，以次充好、缺斤少两", "互联网交通工具租赁经营企业未有效履行向社会投放共享交通工具管理职责，影响道路交通秩序和市容市貌", "设定不公平、不合理的交易条件，串通涨价或者不执行政府定价、政府指导价，强制交易", "向未成年人销售烟、酒，提供文身服务", "文化娱乐场所提供低俗产品和服务"]⟩
theorem rule_26adc26992a1_28 (e : Evidence) :
    confirmed check_26adc26992a1_28 e = true ↔ e.sameCase = true ∧ e.common check_26adc26992a1_28.head = .yes ∧
      (∃ s ∈ check_26adc26992a1_28.items, matched check_26adc26992a1_28 e s = true) ∧
      (requiresAll check_26adc26992a1_28.mode = true → ∀ s ∈ check_26adc26992a1_28.items, accounted check_26adc26992a1_28 e s = true) :=
  confirmed_iff check_26adc26992a1_28 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
