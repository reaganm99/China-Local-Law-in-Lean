import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十六条（节选）　列入立法计划的地方性法规项目，按下列规定组织起草：（一）市人民代表大会主席团提出的地方性法规案，法规草案可以委托常务委员会或者有关专门委员会组织起草；（二）常务委员会主任会议提出的地方性法规案，可以委托有关专门委员会起草，或者委托有关部门、社会团体、专家起草；（三）市人民代表大会有关专门委员会提出的法规案，由有关专门委员会组织起草；（四）市人民政府提出的法规案，由市人民政府组织起草。
连续编号分项核对·列举事项的分项归属
-/
def check_3cb1c0258161_16 : Rule :=
  ⟨"列入立法计划的地方性法规项目，按下列规定组织起草：", .candidate, ["市人民代表大会主席团提出的地方性法规案，法规草案可以委托常务委员会或者有关专门委员会组织起草", "常务委员会主任会议提出的地方性法规案，可以委托有关专门委员会起草，或者委托有关部门、社会团体、专家起草", "市人民代表大会有关专门委员会提出的法规案，由有关专门委员会组织起草", "市人民政府提出的法规案，由市人民政府组织起草"]⟩
theorem rule_3cb1c0258161_16 (e : Evidence) :
    confirmed check_3cb1c0258161_16 e = true ↔ e.sameCase = true ∧ e.common check_3cb1c0258161_16.head = .yes ∧
      (∃ s ∈ check_3cb1c0258161_16.items, matched check_3cb1c0258161_16 e s = true) ∧
      (requiresAll check_3cb1c0258161_16.mode = true → ∀ s ∈ check_3cb1c0258161_16.items, accounted check_3cb1c0258161_16 e s = true) :=
  confirmed_iff check_3cb1c0258161_16 e
set_option maxRecDepth 4096 in
example : tests check_3cb1c0258161_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十一条（节选）　地名标志按照下列分工设置、维护和管理：（一）行政区划标志和城市道路、桥梁、隧道、广场、住宅区、建筑（构筑）物和沿街门、楼牌号等公共设施地名标志，由市、旗县区人民政府地名行政主管部门或者其他有关部门在各自职责范围内负责；（二）苏木乡镇、嘎查村的地名标志，由所在地旗县区人民政府地名行政主管部门负责；（三）其他地名标志由市和旗县区人民政府有关主管部门按照职责分工负责。
连续编号分项核对·列举事项的分项归属
-/
def check_be39493878b4_21 : Rule :=
  ⟨"地名标志按照下列分工设置、维护和管理：", .candidate, ["行政区划标志和城市道路、桥梁、隧道、广场、住宅区、建筑（构筑）物和沿街门、楼牌号等公共设施地名标志，由市、旗县区人民政府地名行政主管部门或者其他有关部门在各自职责范围内负责", "苏木乡镇、嘎查村的地名标志，由所在地旗县区人民政府地名行政主管部门负责", "其他地名标志由市和旗县区人民政府有关主管部门按照职责分工负责"]⟩
theorem rule_be39493878b4_21 (e : Evidence) :
    confirmed check_be39493878b4_21 e = true ↔ e.sameCase = true ∧ e.common check_be39493878b4_21.head = .yes ∧
      (∃ s ∈ check_be39493878b4_21.items, matched check_be39493878b4_21 e s = true) ∧
      (requiresAll check_be39493878b4_21.mode = true → ∀ s ∈ check_be39493878b4_21.items, accounted check_be39493878b4_21 e s = true) :=
  confirmed_iff check_be39493878b4_21 e
set_option maxRecDepth 4096 in
example : tests check_be39493878b4_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第五十三条（节选）　本条例中下列用语的含义是：（一）燃气供应站点，是指为用户供气的瓶组气化站、瓶装供应站（瓶装燃气换气站）、燃气汽车加气站等；（二）燃气设施，是指专用于燃气储存、输配、供应的各种设施及其附属设备，包括气源厂、门站、气化站、混气站、储配站、调压站、计量站、供应站、加气站、各种燃气管网及其附属设施的总称，以及用户户内燃气计量装置、金属管道和阀门等设施；（三）燃气器具，是指使用、充装燃气的炉具、取暖器、热水器、沸水器、冷暖机、烘烤器、燃气气瓶、调压器等产品。
连续编号分项核对·列举事项的分项归属
-/
def check_7ab5320e6888_53 : Rule :=
  ⟨"本条例中下列用语的含义是：", .candidate, ["燃气供应站点，是指为用户供气的瓶组气化站、瓶装供应站（瓶装燃气换气站）、燃气汽车加气站等", "燃气设施，是指专用于燃气储存、输配、供应的各种设施及其附属设备，包括气源厂、门站、气化站、混气站、储配站、调压站、计量站、供应站、加气站、各种燃气管网及其附属设施的总称，以及用户户内燃气计量装置、金属管道和阀门等设施", "燃气器具，是指使用、充装燃气的炉具、取暖器、热水器、沸水器、冷暖机、烘烤器、燃气气瓶、调压器等产品"]⟩
theorem rule_7ab5320e6888_53 (e : Evidence) :
    confirmed check_7ab5320e6888_53 e = true ↔ e.sameCase = true ∧ e.common check_7ab5320e6888_53.head = .yes ∧
      (∃ s ∈ check_7ab5320e6888_53.items, matched check_7ab5320e6888_53 e s = true) ∧
      (requiresAll check_7ab5320e6888_53.mode = true → ∀ s ∈ check_7ab5320e6888_53.items, accounted check_7ab5320e6888_53 e s = true) :=
  confirmed_iff check_7ab5320e6888_53 e
set_option maxRecDepth 4096 in
example : tests check_7ab5320e6888_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十五条（节选）　老年人享受下列优惠待遇：（一）免费乘坐城区公共交通工具或者领取交通补贴；（二）免费进入文化馆、博物馆、科技馆、纪念馆、美术馆、图书馆、体育场馆等公共文体场所；（三）免费进入依托公共资源建设、实施政府定价或者政府指导价管理的景区、景点，其他旅游景区、景点应当对老年人实行优惠票价；（四）65周岁以上的老年人每年免费体检一次；（五）在医疗机构优先挂号、就诊、住院等；（六）优先办理金融、供电、供水、供气、供热、邮政、电信、有线电视等业务；（七）其他优惠待遇事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a54a85d9a01c_35 : Rule :=
  ⟨"老年人享受下列优惠待遇：", .candidate, ["免费乘坐城区公共交通工具或者领取交通补贴", "免费进入文化馆、博物馆、科技馆、纪念馆、美术馆、图书馆、体育场馆等公共文体场所", "免费进入依托公共资源建设、实施政府定价或者政府指导价管理的景区、景点，其他旅游景区、景点应当对老年人实行优惠票价", "65周岁以上的老年人每年免费体检一次", "在医疗机构优先挂号、就诊、住院等", "优先办理金融、供电、供水、供气、供热、邮政、电信、有线电视等业务", "其他优惠待遇事项"]⟩
theorem rule_a54a85d9a01c_35 (e : Evidence) :
    confirmed check_a54a85d9a01c_35 e = true ↔ e.sameCase = true ∧ e.common check_a54a85d9a01c_35.head = .yes ∧
      (∃ s ∈ check_a54a85d9a01c_35.items, matched check_a54a85d9a01c_35 e s = true) ∧
      (requiresAll check_a54a85d9a01c_35.mode = true → ∀ s ∈ check_a54a85d9a01c_35.items, accounted check_a54a85d9a01c_35 e s = true) :=
  confirmed_iff check_a54a85d9a01c_35 e
set_option maxRecDepth 4096 in
example : tests check_a54a85d9a01c_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
