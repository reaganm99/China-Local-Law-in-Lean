import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十三条（节选）　下列区域应当规划建设公共交通场站：（一）火车站、飞机场、长途汽车站等交通枢纽；（二）商业中心、大型居住区、中心城镇（村）、产业园区、旅游景区、学校、医院、文化娱乐场所、体育场馆；（三）客流集中的其他公共区域。
连续编号分项核对·列举事项的分项归属
-/
def check_efc1c5e5ae5d_13 : Rule :=
  ⟨"下列区域应当规划建设公共交通场站：", .candidate, ["火车站、飞机场、长途汽车站等交通枢纽", "商业中心、大型居住区、中心城镇（村）、产业园区、旅游景区、学校、医院、文化娱乐场所、体育场馆", "客流集中的其他公共区域"]⟩
theorem rule_efc1c5e5ae5d_13 (e : Evidence) :
    confirmed check_efc1c5e5ae5d_13 e = true ↔ e.sameCase = true ∧ e.common check_efc1c5e5ae5d_13.head = .yes ∧
      (∃ s ∈ check_efc1c5e5ae5d_13.items, matched check_efc1c5e5ae5d_13 e s = true) ∧
      (requiresAll check_efc1c5e5ae5d_13.mode = true → ∀ s ∈ check_efc1c5e5ae5d_13.items, accounted check_efc1c5e5ae5d_13 e s = true) :=
  confirmed_iff check_efc1c5e5ae5d_13 e
set_option maxRecDepth 4096 in
example : tests check_efc1c5e5ae5d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十九条（节选）　公安机关交通管理部门应当会同交通运输主管部门，根据道路条件、公共车辆客运流量以及通行情况，通过下列方式确保公共交通车辆的优先通行，提高公共交通的运行效率：（一）划定公共交通车辆专用道，并在有条件的路口增设公共交通车辆专用导向车道；（二）对人流密集的商业街道实施限行的，允许公共交通车辆通行；（三）设置优先通行信号；（四）设立标志，允许公共交通车辆在禁左、禁右和单向行驶路段通行；（五）优先通行的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_efc1c5e5ae5d_19 : Rule :=
  ⟨"公安机关交通管理部门应当会同交通运输主管部门，根据道路条件、公共车辆客运流量以及通行情况，通过下列方式确保公共交通车辆的优先通行，提高公共交通的运行效率：", .candidate, ["划定公共交通车辆专用道，并在有条件的路口增设公共交通车辆专用导向车道", "对人流密集的商业街道实施限行的，允许公共交通车辆通行", "设置优先通行信号", "设立标志，允许公共交通车辆在禁左、禁右和单向行驶路段通行", "优先通行的其他方式"]⟩
theorem rule_efc1c5e5ae5d_19 (e : Evidence) :
    confirmed check_efc1c5e5ae5d_19 e = true ↔ e.sameCase = true ∧ e.common check_efc1c5e5ae5d_19.head = .yes ∧
      (∃ s ∈ check_efc1c5e5ae5d_19.items, matched check_efc1c5e5ae5d_19 e s = true) ∧
      (requiresAll check_efc1c5e5ae5d_19.mode = true → ∀ s ∈ check_efc1c5e5ae5d_19.items, accounted check_efc1c5e5ae5d_19 e s = true) :=
  confirmed_iff check_efc1c5e5ae5d_19 e
set_option maxRecDepth 4096 in
example : tests check_efc1c5e5ae5d_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当重点对本行政区域内下列农村老旧房屋进行安全排查：（一）房屋建成时间长且年久失修的；（二）房屋主体结构、承重结构损坏或者损伤的；（三）位于自然灾害易发区、地下采空区等存在安全隐患区域的；（四）改变用途为经营性用房的。
连续编号分项核对·列举事项的分项归属
-/
def check_f22978287496_36 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当重点对本行政区域内下列农村老旧房屋进行安全排查：", .candidate, ["房屋建成时间长且年久失修的", "房屋主体结构、承重结构损坏或者损伤的", "位于自然灾害易发区、地下采空区等存在安全隐患区域的", "改变用途为经营性用房的"]⟩
theorem rule_f22978287496_36 (e : Evidence) :
    confirmed check_f22978287496_36 e = true ↔ e.sameCase = true ∧ e.common check_f22978287496_36.head = .yes ∧
      (∃ s ∈ check_f22978287496_36.items, matched check_f22978287496_36 e s = true) ∧
      (requiresAll check_f22978287496_36.mode = true → ∀ s ∈ check_f22978287496_36.items, accounted check_f22978287496_36 e s = true) :=
  confirmed_iff check_f22978287496_36 e
set_option maxRecDepth 4096 in
example : tests check_f22978287496_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在与宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规不相抵触的情况下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定法规：（一）法律、行政法规、省人民代表大会及其常务委员制定的地方性法规规定由市人民代表大会及其常务委员会制定法规的事项；（二）本市行政区域内涉及全局且需要制定法规的特别重大事项；（三）为实施法律、行政法规和省人民代表大会及其常务委员制定的地方性法规，根据本行政区域的实际情况作出具体规定的事项；（四）国家尚未制定法律、行政法规；省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际需要先行制定法规的事项；（五）需要由市人民代表大会及其常务委员会制定法规的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a4984693d1e8_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在与宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规不相抵触的情况下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定法规：", .candidate, ["法律、行政法规、省人民代表大会及其常务委员制定的地方性法规规定由市人民代表大会及其常务委员会制定法规的事项", "本市行政区域内涉及全局且需要制定法规的特别重大事项", "为实施法律、行政法规和省人民代表大会及其常务委员制定的地方性法规，根据本行政区域的实际情况作出具体规定的事项", "国家尚未制定法律、行政法规；省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际需要先行制定法规的事项", "需要由市人民代表大会及其常务委员会制定法规的其他事项"]⟩
theorem rule_a4984693d1e8_11 (e : Evidence) :
    confirmed check_a4984693d1e8_11 e = true ↔ e.sameCase = true ∧ e.common check_a4984693d1e8_11.head = .yes ∧
      (∃ s ∈ check_a4984693d1e8_11.items, matched check_a4984693d1e8_11 e s = true) ∧
      (requiresAll check_a4984693d1e8_11.mode = true → ∀ s ∈ check_a4984693d1e8_11.items, accounted check_a4984693d1e8_11 e s = true) :=
  confirmed_iff check_a4984693d1e8_11 e
set_option maxRecDepth 4096 in
example : tests check_a4984693d1e8_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十二条（节选）　城市附属绿地的建设，适用下列规定：（一）行政审批部门在核发建设用地规划许可证时，对工程建设配套绿化用地的要求不得低于规定的标准；（二）建设单位向行政审批部门报送工程设计方案时，应当同时报送附属绿地工程设计方案；（三）建设单位应当按照附属绿地工程设计方案进行施工，并在主体工程竣工后第一个绿化季节内完成；（四）附属绿地工程竣工后，建设单位应当在显著位置设立告示牌对附属绿地平面图进行公示，告示牌面积不得小于一平方米。
连续编号分项核对·列举事项的分项归属
-/
def check_2d6f0502d85c_12 : Rule :=
  ⟨"城市附属绿地的建设，适用下列规定：", .candidate, ["行政审批部门在核发建设用地规划许可证时，对工程建设配套绿化用地的要求不得低于规定的标准", "建设单位向行政审批部门报送工程设计方案时，应当同时报送附属绿地工程设计方案", "建设单位应当按照附属绿地工程设计方案进行施工，并在主体工程竣工后第一个绿化季节内完成", "附属绿地工程竣工后，建设单位应当在显著位置设立告示牌对附属绿地平面图进行公示，告示牌面积不得小于一平方米"]⟩
theorem rule_2d6f0502d85c_12 (e : Evidence) :
    confirmed check_2d6f0502d85c_12 e = true ↔ e.sameCase = true ∧ e.common check_2d6f0502d85c_12.head = .yes ∧
      (∃ s ∈ check_2d6f0502d85c_12.items, matched check_2d6f0502d85c_12 e s = true) ∧
      (requiresAll check_2d6f0502d85c_12.mode = true → ∀ s ∈ check_2d6f0502d85c_12.items, accounted check_2d6f0502d85c_12 e s = true) :=
  confirmed_iff check_2d6f0502d85c_12 e
set_option maxRecDepth 4096 in
example : tests check_2d6f0502d85c_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第九条（节选）　公民应当践行社会公德、职业道德、家庭美德，提升个人品德，倡导文明生活，自觉遵守下列行为规范：（一）绿色出行，保护环境；（二）文明节庆、文明祭扫、文明操办婚丧喜庆事宜；（三）爱护花草树木，不踩踏草地、攀折花木；（四）文明旅游，爱护文物古迹，尊重当地风俗习惯、文化传统；（五）遵守公共礼仪，在公共场所衣着得体，轻声接打电话，不大声喧哗，不说粗话脏话，不以侮辱性语言、动作挑衅他人；（六）尊崇革命先烈、英模人物，尊重现役、退役军人；（七）崇尚教育，尊重教师；（八）文明就医，尊重医务人员；（九）其他文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_e810d1c5a589_9 : Rule :=
  ⟨"公民应当践行社会公德、职业道德、家庭美德，提升个人品德，倡导文明生活，自觉遵守下列行为规范：", .candidate, ["绿色出行，保护环境", "文明节庆、文明祭扫、文明操办婚丧喜庆事宜", "爱护花草树木，不踩踏草地、攀折花木", "文明旅游，爱护文物古迹，尊重当地风俗习惯、文化传统", "遵守公共礼仪，在公共场所衣着得体，轻声接打电话，不大声喧哗，不说粗话脏话，不以侮辱性语言、动作挑衅他人", "尊崇革命先烈、英模人物，尊重现役、退役军人", "崇尚教育，尊重教师", "文明就医，尊重医务人员", "其他文明行为"]⟩
theorem rule_e810d1c5a589_9 (e : Evidence) :
    confirmed check_e810d1c5a589_9 e = true ↔ e.sameCase = true ∧ e.common check_e810d1c5a589_9.head = .yes ∧
      (∃ s ∈ check_e810d1c5a589_9.items, matched check_e810d1c5a589_9 e s = true) ∧
      (requiresAll check_e810d1c5a589_9.mode = true → ∀ s ∈ check_e810d1c5a589_9.items, accounted check_e810d1c5a589_9 e s = true) :=
  confirmed_iff check_e810d1c5a589_9 e
set_option maxRecDepth 4096 in
example : tests check_e810d1c5a589_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第四十二条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物，由再生资源回收经营者采取资源化回收、利用等方式处理；（二）有害垃圾，由取得危险废物经营许可证的企业采取无害化方式处理；（三）厨余垃圾，由专业处理企业采取生化、堆肥等方式处理；（四）其他垃圾，由生活垃圾处理企业采取焚烧发电、供热等资源化利用的方式处理。
连续编号分项核对·列举事项的分项归属
-/
def check_f9da8cd4ec11_42 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理：", .candidate, ["可回收物，由再生资源回收经营者采取资源化回收、利用等方式处理", "有害垃圾，由取得危险废物经营许可证的企业采取无害化方式处理", "厨余垃圾，由专业处理企业采取生化、堆肥等方式处理", "其他垃圾，由生活垃圾处理企业采取焚烧发电、供热等资源化利用的方式处理"]⟩
theorem rule_f9da8cd4ec11_42 (e : Evidence) :
    confirmed check_f9da8cd4ec11_42 e = true ↔ e.sameCase = true ∧ e.common check_f9da8cd4ec11_42.head = .yes ∧
      (∃ s ∈ check_f9da8cd4ec11_42.items, matched check_f9da8cd4ec11_42 e s = true) ∧
      (requiresAll check_f9da8cd4ec11_42.mode = true → ∀ s ∈ check_f9da8cd4ec11_42.items, accounted check_f9da8cd4ec11_42 e s = true) :=
  confirmed_iff check_f9da8cd4ec11_42 e
set_option maxRecDepth 4096 in
example : tests check_f9da8cd4ec11_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
