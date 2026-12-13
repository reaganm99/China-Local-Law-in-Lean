import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十三条（节选）　在维护乡村文明方面，应当遵守下列行为规范：（一）积极参与农村生活污水治理；（二）保持房前屋后、庭院内外和村庄道路卫生、整洁，不随意堆放垃圾、土石、柴草等杂物；（三）主动参与户用卫生厕所建设和改造；（四）饲养家禽家畜，保持圈舍卫生，不影响周边生活环境；（五）不在禁止的时段和区域露天烧烤食物或者露天焚烧秸秆、落叶等产生烟尘污染的物质；（六）积极参与传统村落保护，依法举报破坏行为；（七）其他维护乡村文明的行为。
逐项要求的履行记录
-/
def check_73fb3fb68f61_13 : Rule :=
  ⟨"在维护乡村文明方面，应当遵守下列行为规范：", .duty, ["积极参与农村生活污水治理", "保持房前屋后、庭院内外和村庄道路卫生、整洁，不随意堆放垃圾、土石、柴草等杂物", "主动参与户用卫生厕所建设和改造", "饲养家禽家畜，保持圈舍卫生，不影响周边生活环境", "不在禁止的时段和区域露天烧烤食物或者露天焚烧秸秆、落叶等产生烟尘污染的物质", "积极参与传统村落保护，依法举报破坏行为", "其他维护乡村文明的行为"]⟩
theorem rule_73fb3fb68f61_13 (e : Evidence) :
    confirmed check_73fb3fb68f61_13 e = true ↔ e.sameCase = true ∧ e.common check_73fb3fb68f61_13.head = .yes ∧
      (∃ s ∈ check_73fb3fb68f61_13.items, matched check_73fb3fb68f61_13 e s = true) ∧
      (requiresAll check_73fb3fb68f61_13.mode = true → ∀ s ∈ check_73fb3fb68f61_13.items, accounted check_73fb3fb68f61_13 e s = true) :=
  confirmed_iff check_73fb3fb68f61_13 e
set_option maxRecDepth 4096 in
example : tests check_73fb3fb68f61_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十六条（节选）　在文明旅游方面，应当遵守下列行为规范：（一）尊重当地风俗习惯、文化传统；（二）爱护旅游服务设施和红色文化、文物古迹、自然风貌等旅游资源；（三）自觉遵守各景区、景点管理制度，服从工作人员引导和管理；（四）文明观演、观赛，爱护公共文化场馆设施，遵守关于录音、录像、拍照等规定，服从现场管理；（五）旅游经营者及其从业人员遵守职业道德，不得损害国家利益、社会公共利益或者他人合法权益，做到诚信经营、公平交易、宣传真实、明码标价，不得以假充真、以次充好、缺斤少两、不得进行虚假宣传，严禁欺骗、诱导、强制旅游者消费等不文明商业活动；（六）其他文明旅游的行为。
逐项要求的履行记录
-/
def check_73fb3fb68f61_16 : Rule :=
  ⟨"在文明旅游方面，应当遵守下列行为规范：", .duty, ["尊重当地风俗习惯、文化传统", "爱护旅游服务设施和红色文化、文物古迹、自然风貌等旅游资源", "自觉遵守各景区、景点管理制度，服从工作人员引导和管理", "文明观演、观赛，爱护公共文化场馆设施，遵守关于录音、录像、拍照等规定，服从现场管理", "旅游经营者及其从业人员遵守职业道德，不得损害国家利益、社会公共利益或者他人合法权益，做到诚信经营、公平交易、宣传真实、明码标价，不得以假充真、以次充好、缺斤少两、不得进行虚假宣传，严禁欺骗、诱导、强制旅游者消费等不文明商业活动", "其他文明旅游的行为"]⟩
theorem rule_73fb3fb68f61_16 (e : Evidence) :
    confirmed check_73fb3fb68f61_16 e = true ↔ e.sameCase = true ∧ e.common check_73fb3fb68f61_16.head = .yes ∧
      (∃ s ∈ check_73fb3fb68f61_16.items, matched check_73fb3fb68f61_16 e s = true) ∧
      (requiresAll check_73fb3fb68f61_16.mode = true → ∀ s ∈ check_73fb3fb68f61_16.items, accounted check_73fb3fb68f61_16 e s = true) :=
  confirmed_iff check_73fb3fb68f61_16 e
set_option maxRecDepth 4096 in
example : tests check_73fb3fb68f61_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第七条（节选）　电动自行车销售者应当遵守下列规定：（一）执行进货检查验收制度，建立进货台账和销售台账；（二）将电动自行车与其他类型车辆分区销售，并在显著位置标明车辆类型；（三）在销售场所显著位置公示产品合格证明等信息；（四）向消费者提供购车发票和产品合格证；（五）法律、法规的其他规定。
逐项要求的履行记录
-/
def check_023a6a3a325c_7 : Rule :=
  ⟨"电动自行车销售者应当遵守下列规定：", .duty, ["执行进货检查验收制度，建立进货台账和销售台账", "将电动自行车与其他类型车辆分区销售，并在显著位置标明车辆类型", "在销售场所显著位置公示产品合格证明等信息", "向消费者提供购车发票和产品合格证", "法律、法规的其他规定"]⟩
theorem rule_023a6a3a325c_7 (e : Evidence) :
    confirmed check_023a6a3a325c_7 e = true ↔ e.sameCase = true ∧ e.common check_023a6a3a325c_7.head = .yes ∧
      (∃ s ∈ check_023a6a3a325c_7.items, matched check_023a6a3a325c_7 e s = true) ∧
      (requiresAll check_023a6a3a325c_7.mode = true → ∀ s ∈ check_023a6a3a325c_7.items, accounted check_023a6a3a325c_7 e s = true) :=
  confirmed_iff check_023a6a3a325c_7 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第九条（节选）　禁止对电动自行车实施下列加装、改装、拼装行为：（一）加装车篷、车厢等影响行驶安全的装置；（二）拆除或者改变电动自行车限速装置；（三）改变电动机、蓄电池组等影响车辆安全性能的部件；（四）拼装电动自行车或者将无动力装置的自行车加装动力装置；（五）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_023a6a3a325c_9 : Rule :=
  ⟨"禁止对电动自行车实施下列加装、改装、拼装行为：", .prohibited, ["加装车篷、车厢等影响行驶安全的装置", "拆除或者改变电动自行车限速装置", "改变电动机、蓄电池组等影响车辆安全性能的部件", "拼装电动自行车或者将无动力装置的自行车加装动力装置", "法律、法规禁止的其他行为"]⟩
theorem rule_023a6a3a325c_9 (e : Evidence) :
    confirmed check_023a6a3a325c_9 e = true ↔ e.sameCase = true ∧ e.common check_023a6a3a325c_9.head = .yes ∧
      (∃ s ∈ check_023a6a3a325c_9.items, matched check_023a6a3a325c_9 e s = true) ∧
      (requiresAll check_023a6a3a325c_9.mode = true → ∀ s ∈ check_023a6a3a325c_9.items, accounted check_023a6a3a325c_9 e s = true) :=
  confirmed_iff check_023a6a3a325c_9 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十七条（节选）　驾驶电动自行车上道路行驶，不得实施下列行为：（一）扶身并行、互相追逐或者曲折竞驶、手持方式拨打接听电话、浏览电子设备等妨碍安全驾驶的行为；（二）超过国家规定的最高行驶时速；（三）醉酒驾驶；（四）驾驶非法加装、改装、拼装的电动自行车上道路行驶；（五）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_023a6a3a325c_17 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，不得实施下列行为：", .prohibited, ["扶身并行、互相追逐或者曲折竞驶、手持方式拨打接听电话、浏览电子设备等妨碍安全驾驶的行为", "超过国家规定的最高行驶时速", "醉酒驾驶", "驾驶非法加装、改装、拼装的电动自行车上道路行驶", "法律、法规禁止的其他行为"]⟩
theorem rule_023a6a3a325c_17 (e : Evidence) :
    confirmed check_023a6a3a325c_17 e = true ↔ e.sameCase = true ∧ e.common check_023a6a3a325c_17.head = .yes ∧
      (∃ s ∈ check_023a6a3a325c_17.items, matched check_023a6a3a325c_17 e s = true) ∧
      (requiresAll check_023a6a3a325c_17.mode = true → ∀ s ∈ check_023a6a3a325c_17.items, accounted check_023a6a3a325c_17 e s = true) :=
  confirmed_iff check_023a6a3a325c_17 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
