import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第五条（节选）　自治州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，所需经费纳入同级预算。
适用语境与履行义务
-/
def check_14bbec03dc81_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将文明行为促进工作纳入国民经济和社会发展规划，所需经费纳入同级预算", .duty⟩
theorem rule_14bbec03dc81_5 (e : Evidence) :
    review check_14bbec03dc81_5 e = outcome check_14bbec03dc81_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_14bbec03dc81_5.context = .yes ∧ e.party check_14bbec03dc81_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14bbec03dc81_5.action = .yes ∧ qualification check_14bbec03dc81_5 e = .yes :=
  review_iff check_14bbec03dc81_5 e
example : tests check_14bbec03dc81_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第七条（节选）　国家工作人员、人大代表、政协委员、社会公众人物、先进模范人物等应当在文明行为促进工作中发挥表率作用。
适用语境与履行义务
-/
def check_14bbec03dc81_7 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员、社会公众人物、先进模范人物等", "国家工作人员、人大代表、政协委员、社会公众人物、先进模范人物等", "", "在文明行为促进工作中发挥表率作用", .duty⟩
theorem rule_14bbec03dc81_7 (e : Evidence) :
    review check_14bbec03dc81_7 e = outcome check_14bbec03dc81_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_14bbec03dc81_7.context = .yes ∧ e.party check_14bbec03dc81_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14bbec03dc81_7.action = .yes ∧ qualification check_14bbec03dc81_7 e = .yes :=
  review_iff check_14bbec03dc81_7 e
example : tests check_14bbec03dc81_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十八条（节选）　报刊、广播、电视、网络等公共媒体和各类宣传栏应当将文明行为促进工作纳入公益宣传内容，定期刊播文明行为公益广告，传播文明行为先进事迹，对不文明行为实施舆论监督。
适用语境与履行义务
-/
def check_14bbec03dc81_28 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体和各类宣传栏", "报刊、广播、电视、网络等公共媒体和各类宣传栏", "", "将文明行为促进工作纳入公益宣传内容，定期刊播文明行为公益广告，传播文明行为先进事迹，对不文明行为实施舆论监督", .duty⟩
theorem rule_14bbec03dc81_28 (e : Evidence) :
    review check_14bbec03dc81_28 e = outcome check_14bbec03dc81_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_14bbec03dc81_28.context = .yes ∧ e.party check_14bbec03dc81_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14bbec03dc81_28.action = .yes ∧ qualification check_14bbec03dc81_28 e = .yes :=
  review_iff check_14bbec03dc81_28 e
example : tests check_14bbec03dc81_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当建立文明行为表扬、奖励、扶助制度。
适用语境与履行义务
-/
def check_14bbec03dc81_29 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立文明行为表扬、奖励、扶助制度", .duty⟩
theorem rule_14bbec03dc81_29 (e : Evidence) :
    review check_14bbec03dc81_29 e = outcome check_14bbec03dc81_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_14bbec03dc81_29.context = .yes ∧ e.party check_14bbec03dc81_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14bbec03dc81_29.action = .yes ∧ qualification check_14bbec03dc81_29 e = .yes :=
  review_iff check_14bbec03dc81_29 e
example : tests check_14bbec03dc81_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第三十三条（节选）　自治州、县（市）人民政府应当将文明行为促进工作纳入城市建设总体工作布局。
适用语境与履行义务
-/
def check_14bbec03dc81_33 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将文明行为促进工作纳入城市建设总体工作布局", .duty⟩
theorem rule_14bbec03dc81_33 (e : Evidence) :
    review check_14bbec03dc81_33 e = outcome check_14bbec03dc81_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_14bbec03dc81_33.context = .yes ∧ e.party check_14bbec03dc81_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14bbec03dc81_33.action = .yes ∧ qualification check_14bbec03dc81_33 e = .yes :=
  review_iff check_14bbec03dc81_33 e
example : tests check_14bbec03dc81_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十条（节选）　自治州、县（市）人民代表大会常务委员会应当加强对本级人民政府文物保护工作的监督，适时听取本级人民政府关于文物保护工作的情况报告。
适用语境与履行义务
-/
def check_af0ef165764b_10 : Rule :=
  ⟨"自治州、县（市）人民代表大会常务委员会", "自治州、县（市）人民代表大会常务委员会", "", "加强对本级人民政府文物保护工作的监督，适时听取本级人民政府关于文物保护工作的情况报告", .duty⟩
theorem rule_af0ef165764b_10 (e : Evidence) :
    review check_af0ef165764b_10 e = outcome check_af0ef165764b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_10.context = .yes ∧ e.party check_af0ef165764b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_10.action = .yes ∧ qualification check_af0ef165764b_10 e = .yes :=
  review_iff check_af0ef165764b_10 e
example : tests check_af0ef165764b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十二条（节选）　自治州、县（市）人民政府文物行政部门应当根据不同文物的保护需要，制定文物保护单位和未核定为文物保护单位的不可移动文物的具体保护措施，并公告施行。
适用语境与履行义务
-/
def check_af0ef165764b_12 : Rule :=
  ⟨"自治州、县（市）人民政府文物行政部门", "自治州、县（市）人民政府文物行政部门", "", "根据不同文物的保护需要，制定文物保护单位和未核定为文物保护单位的不可移动文物的具体保护措施，并公告施行", .duty⟩
theorem rule_af0ef165764b_12 (e : Evidence) :
    review check_af0ef165764b_12 e = outcome check_af0ef165764b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_12.context = .yes ∧ e.party check_af0ef165764b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_12.action = .yes ∧ qualification check_af0ef165764b_12 e = .yes :=
  review_iff check_af0ef165764b_12 e
example : tests check_af0ef165764b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十六条（节选）　进行基本建设工程，工程范围在已核定公布为文物保护单位的古遗址、古墓葬、古建筑、石刻、纪念建筑等历史文化遗迹的区域，地下（水下）文物埋藏区域和地下（水下）可能埋藏文物的区域的，建设单位取得项目选址意见书后，应当报自治州文物行政部门报请省级文物行政部门组织从事考古挖掘的单位进行考古调查、勘探。
适用语境与履行义务
-/
def check_af0ef165764b_16 : Rule :=
  ⟨"进行基本建设工程，工程范围在已核定公布为文物保护单位的古遗址、古墓葬、古建筑、石刻、纪念建筑等历史文化遗迹的区域，地下（水下）文物埋藏区域和地下（水下）可能埋藏文物的区域的，建设单位取得项目选址意见书后", "进行基本建设工程，工程范围在已核定公布为文物保护单位的古遗址、古墓葬、古建筑、石刻、纪念建筑等历史文化遗迹的区域，地下（水下）文物埋藏区域和地下（水下）可能埋藏文物的区域的，建设单位取得项目选址意见书后", "", "报自治州文物行政部门报请省级文物行政部门组织从事考古挖掘的单位进行考古调查、勘探", .duty⟩
theorem rule_af0ef165764b_16 (e : Evidence) :
    review check_af0ef165764b_16 e = outcome check_af0ef165764b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_16.context = .yes ∧ e.party check_af0ef165764b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_16.action = .yes ∧ qualification check_af0ef165764b_16 e = .yes :=
  review_iff check_af0ef165764b_16 e
example : tests check_af0ef165764b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十五条（节选）　自治州、县（市）人民政府应当对开展社会教育和公众服务较好的博物馆、纪念馆和陈列馆（室）给予支持。
适用语境与履行义务
-/
def check_af0ef165764b_25 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对开展社会教育和公众服务较好的博物馆、纪念馆和陈列馆（室）给予支持", .duty⟩
theorem rule_af0ef165764b_25 (e : Evidence) :
    review check_af0ef165764b_25 e = outcome check_af0ef165764b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_25.context = .yes ∧ e.party check_af0ef165764b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_25.action = .yes ∧ qualification check_af0ef165764b_25 e = .yes :=
  review_iff check_af0ef165764b_25 e
example : tests check_af0ef165764b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当加强旅游景区内的不可移动文物的保护管理。
适用语境与履行义务
-/
def check_af0ef165764b_27 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强旅游景区内的不可移动文物的保护管理", .duty⟩
theorem rule_af0ef165764b_27 (e : Evidence) :
    review check_af0ef165764b_27 e = outcome check_af0ef165764b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0ef165764b_27.context = .yes ∧ e.party check_af0ef165764b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0ef165764b_27.action = .yes ∧ qualification check_af0ef165764b_27 e = .yes :=
  review_iff check_af0ef165764b_27 e
example : tests check_af0ef165764b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十五条（节选）　自治州、县（市）人民政府可以根据本地实际，延长防火期和高火险期，向社会公布，并报上一级人民政府和森林草原防灭火指挥机构备案。
适用语境与选择办理
-/
def check_16a9b8ecc40f_15 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "根据本地实际，延长防火期和高火险期，向社会公布，并报上一级人民政府和森林草原防灭火指挥机构备案", .choice⟩
theorem rule_16a9b8ecc40f_15 (e : Evidence) :
    review check_16a9b8ecc40f_15 e = outcome check_16a9b8ecc40f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_15.context = .yes ∧ e.party check_16a9b8ecc40f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_15.action = .yes ∧ qualification check_16a9b8ecc40f_15 e = .yes :=
  review_iff check_16a9b8ecc40f_15 e
example : tests check_16a9b8ecc40f_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十一条（节选）　任何单位和个人都应当配合检查工作。
适用语境与履行义务
-/
def check_16a9b8ecc40f_21 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "配合检查工作", .duty⟩
theorem rule_16a9b8ecc40f_21 (e : Evidence) :
    review check_16a9b8ecc40f_21 e = outcome check_16a9b8ecc40f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_21.context = .yes ∧ e.party check_16a9b8ecc40f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_21.action = .yes ∧ qualification check_16a9b8ecc40f_21 e = .yes :=
  review_iff check_16a9b8ecc40f_21 e
example : tests check_16a9b8ecc40f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十六条（节选）　在高森林草原火险气象等级时段，县（市）气象主管机构应当根据实际情况组织开展人工增雨（雪）作业，降低森林草原火险等级。
适用语境与履行义务
-/
def check_16a9b8ecc40f_26 : Rule :=
  ⟨"在高森林草原火险气象等级时段", "县（市）气象主管机构", "", "根据实际情况组织开展人工增雨（雪）作业，降低森林草原火险等级", .duty⟩
theorem rule_16a9b8ecc40f_26 (e : Evidence) :
    review check_16a9b8ecc40f_26 e = outcome check_16a9b8ecc40f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_26.context = .yes ∧ e.party check_16a9b8ecc40f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_26.action = .yes ∧ qualification check_16a9b8ecc40f_26 e = .yes :=
  review_iff check_16a9b8ecc40f_26 e
example : tests check_16a9b8ecc40f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十九条（节选）　在森林草原防火区域内依法开办工矿企业、设立旅游区或者新建开发区等建设项目的，其森林草原防灭火设施应当与该建设项目同步规划、同步设计、同步施工、同步验收。
适用语境与履行义务
-/
def check_16a9b8ecc40f_39 : Rule :=
  ⟨"在森林草原防火区域内依法开办工矿企业、设立旅游区或者新建开发区等建设项目的", "其森林草原防灭火设施", "", "与该建设项目同步规划、同步设计、同步施工、同步验收", .duty⟩
theorem rule_16a9b8ecc40f_39 (e : Evidence) :
    review check_16a9b8ecc40f_39 e = outcome check_16a9b8ecc40f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_39.context = .yes ∧ e.party check_16a9b8ecc40f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_39.action = .yes ∧ qualification check_16a9b8ecc40f_39 e = .yes :=
  review_iff check_16a9b8ecc40f_39 e
example : tests check_16a9b8ecc40f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十二条（节选）　在建设控制地带内进行工程建设，在不破坏红色资源的情况下，其建设的规模、体量、风格、色调应当与红色资源的历史风貌和周边环境相协调。
适用语境与履行义务
-/
def check_2f393b72f51d_22 : Rule :=
  ⟨"在建设控制地带内进行工程建设，在不破坏红色资源的情况下", "其建设的规模、体量、风格、色调", "", "与红色资源的历史风貌和周边环境相协调", .duty⟩
theorem rule_2f393b72f51d_22 (e : Evidence) :
    review check_2f393b72f51d_22 e = outcome check_2f393b72f51d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f393b72f51d_22.context = .yes ∧ e.party check_2f393b72f51d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f393b72f51d_22.action = .yes ∧ qualification check_2f393b72f51d_22 e = .yes :=
  review_iff check_2f393b72f51d_22 e
example : tests check_2f393b72f51d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十七条（节选）　根据红色资源保护传承工作需要，县（市）人民政府有关部门应当与红色资源保护责任人签订书面保护管理协议。
适用语境与履行义务
-/
def check_2f393b72f51d_27 : Rule :=
  ⟨"根据红色资源保护传承工作需要", "县（市）人民政府有关部门", "", "与红色资源保护责任人签订书面保护管理协议", .duty⟩
theorem rule_2f393b72f51d_27 (e : Evidence) :
    review check_2f393b72f51d_27 e = outcome check_2f393b72f51d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f393b72f51d_27.context = .yes ∧ e.party check_2f393b72f51d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f393b72f51d_27.action = .yes ∧ qualification check_2f393b72f51d_27 e = .yes :=
  review_iff check_2f393b72f51d_27 e
example : tests check_2f393b72f51d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十条（节选）　征集红色物质资源应当遵循公平、自愿的原则。
适用语境与履行义务
-/
def check_2f393b72f51d_30 : Rule :=
  ⟨"征集红色物质资源", "征集红色物质资源", "", "遵循公平、自愿的原则", .duty⟩
theorem rule_2f393b72f51d_30 (e : Evidence) :
    review check_2f393b72f51d_30 e = outcome check_2f393b72f51d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f393b72f51d_30.context = .yes ∧ e.party check_2f393b72f51d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f393b72f51d_30.action = .yes ∧ qualification check_2f393b72f51d_30 e = .yes :=
  review_iff check_2f393b72f51d_30 e
example : tests check_2f393b72f51d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十六条（节选）　自治州、县（市）人民政府应当加强与其他地区的交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动红色资源保护传承协同发展。
适用语境与履行义务
-/
def check_2f393b72f51d_46 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强与其他地区的交流合作，共同开展红色资源研究、文艺创作、馆际交流、红色旅游等活动，推动红色资源保护传承协同发展", .duty⟩
theorem rule_2f393b72f51d_46 (e : Evidence) :
    review check_2f393b72f51d_46 e = outcome check_2f393b72f51d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f393b72f51d_46.context = .yes ∧ e.party check_2f393b72f51d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f393b72f51d_46.action = .yes ∧ qualification check_2f393b72f51d_46 e = .yes :=
  review_iff check_2f393b72f51d_46 e
example : tests check_2f393b72f51d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
