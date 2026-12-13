import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十七条（节选）　该企业可以依法申请查阅、复制上述档案资料，
首项明确行为的选择办理
-/
def check_ee848b5b04cf_27 : Rule :=
  ⟨"本条适用范围与共同条件", "该企业", "依法", "申请查阅、复制上述档案资料", .choice⟩
theorem rule_ee848b5b04cf_27 (e : Evidence) :
    review check_ee848b5b04cf_27 e = outcome check_ee848b5b04cf_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee848b5b04cf_27.context = .yes ∧ e.party check_ee848b5b04cf_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee848b5b04cf_27.action = .yes ∧ qualification check_ee848b5b04cf_27 e = .yes :=
  review_iff check_ee848b5b04cf_27 e
example : tests check_ee848b5b04cf_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第二十四条（节选）　农村集体资产经营可以通过农村集体经济组织依法与其他组织或者个人签订合同，
首项明确行为的选择办理
-/
def check_4726bd58a5b3_24 : Rule :=
  ⟨"本条适用范围与共同条件", "农村集体资产经营", "", "通过农村集体经济组织依法与其他组织或者个人签订合同", .choice⟩
theorem rule_4726bd58a5b3_24 (e : Evidence) :
    review check_4726bd58a5b3_24 e = outcome check_4726bd58a5b3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4726bd58a5b3_24.context = .yes ∧ e.party check_4726bd58a5b3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4726bd58a5b3_24.action = .yes ∧ qualification check_4726bd58a5b3_24 e = .yes :=
  review_iff check_4726bd58a5b3_24 e
example : tests check_4726bd58a5b3_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十三条（节选）　动物饲养场、养殖小区、畜禽定点屠宰或者集中屠宰企业，应当自行或者委托具有资质的机构，
首项明确行为的履行义务
-/
def check_6697d04bee62_13 : Rule :=
  ⟨"动物饲养场、养殖小区、畜禽定点屠宰或者集中屠宰企业，", "本分句依上下文确定的适用主体", "", "自行或者委托具有资质的机构", .duty⟩
theorem rule_6697d04bee62_13 (e : Evidence) :
    review check_6697d04bee62_13 e = outcome check_6697d04bee62_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6697d04bee62_13.context = .yes ∧ e.party check_6697d04bee62_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6697d04bee62_13.action = .yes ∧ qualification check_6697d04bee62_13 e = .yes :=
  review_iff check_6697d04bee62_13 e
example : tests check_6697d04bee62_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十七条（节选）　实行统一配送经营方式的化妆品经营企业，可以由企业总部统一建立进货查验制度，
首项明确行为的选择办理
-/
def check_da649505dfcc_27 : Rule :=
  ⟨"实行统一配送经营方式的化妆品经营企业，", "本分句依上下文确定的适用主体", "", "由企业总部统一建立进货查验制度", .choice⟩
theorem rule_da649505dfcc_27 (e : Evidence) :
    review check_da649505dfcc_27 e = outcome check_da649505dfcc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_da649505dfcc_27.context = .yes ∧ e.party check_da649505dfcc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da649505dfcc_27.action = .yes ∧ qualification check_da649505dfcc_27 e = .yes :=
  review_iff check_da649505dfcc_27 e
example : tests check_da649505dfcc_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第二条（节选）　人民代表大会常务委员会任免国家工作人员，应当坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_a81b6e60a31f_2 : Rule :=
  ⟨"人民代表大会常务委员会任免国家工作人员，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导", .duty⟩
theorem rule_a81b6e60a31f_2 (e : Evidence) :
    review check_a81b6e60a31f_2 e = outcome check_a81b6e60a31f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a81b6e60a31f_2.context = .yes ∧ e.party check_a81b6e60a31f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a81b6e60a31f_2.action = .yes ∧ qualification check_a81b6e60a31f_2 e = .yes :=
  review_iff check_a81b6e60a31f_2 e
example : tests check_a81b6e60a31f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第八条（节选）　开办市场应当依法向县级以上市场监督管理部门申请办理经营主体登记，
首项明确行为的履行义务
-/
def check_a240eddbb710_8 : Rule :=
  ⟨"开办市场", "本分句依上下文确定的适用主体", "依法", "向县级以上市场监督管理部门申请办理经营主体登记", .duty⟩
theorem rule_a240eddbb710_8 (e : Evidence) :
    review check_a240eddbb710_8 e = outcome check_a240eddbb710_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a240eddbb710_8.context = .yes ∧ e.party check_a240eddbb710_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a240eddbb710_8.action = .yes ∧ qualification check_a240eddbb710_8 e = .yes :=
  review_iff check_a240eddbb710_8 e
example : tests check_a240eddbb710_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第二十五条（节选）　公安机关应当加强对市场的治安管理，
首项明确行为的履行义务
-/
def check_a240eddbb710_25 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强对市场的治安管理", .duty⟩
theorem rule_a240eddbb710_25 (e : Evidence) :
    review check_a240eddbb710_25 e = outcome check_a240eddbb710_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a240eddbb710_25.context = .yes ∧ e.party check_a240eddbb710_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a240eddbb710_25.action = .yes ∧ qualification check_a240eddbb710_25 e = .yes :=
  review_iff check_a240eddbb710_25 e
example : tests check_a240eddbb710_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零五条（节选）　省人民代表大会可以对省人民代表大会常务委员会制定和批准的地方性法规进行审查，
首项明确行为的选择办理
-/
def check_a9ef6a47ad76_105 : Rule :=
  ⟨"省人民代表大会", "本分句依上下文确定的适用主体", "", "对省人民代表大会常务委员会制定和批准的地方性法规进行审查", .choice⟩
theorem rule_a9ef6a47ad76_105 (e : Evidence) :
    review check_a9ef6a47ad76_105 e = outcome check_a9ef6a47ad76_105.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9ef6a47ad76_105.context = .yes ∧ e.party check_a9ef6a47ad76_105.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9ef6a47ad76_105.action = .yes ∧ qualification check_a9ef6a47ad76_105 e = .yes :=
  review_iff check_a9ef6a47ad76_105 e
example : tests check_a9ef6a47ad76_105 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十二条（节选）　学生在校园发生人身伤害事故的，学校应当采取合理的急救措施，
首项明确行为的履行义务
-/
def check_1f6be3fb7d81_62 : Rule :=
  ⟨"学生在校园发生人身伤害事故的", "学校", "", "采取合理的急救措施", .duty⟩
theorem rule_1f6be3fb7d81_62 (e : Evidence) :
    review check_1f6be3fb7d81_62 e = outcome check_1f6be3fb7d81_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_62.context = .yes ∧ e.party check_1f6be3fb7d81_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_62.action = .yes ∧ qualification check_1f6be3fb7d81_62 e = .yes :=
  review_iff check_1f6be3fb7d81_62 e
example : tests check_1f6be3fb7d81_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第二十九条（节选）　村民代表可以向村民代表会议书面提出辞职，
首项明确行为的选择办理
-/
def check_232e4e643036_29 : Rule :=
  ⟨"本条适用范围与共同条件", "村民代表", "", "向村民代表会议书面提出辞职", .choice⟩
theorem rule_232e4e643036_29 (e : Evidence) :
    review check_232e4e643036_29 e = outcome check_232e4e643036_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_232e4e643036_29.context = .yes ∧ e.party check_232e4e643036_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_232e4e643036_29.action = .yes ∧ qualification check_232e4e643036_29 e = .yes :=
  review_iff check_232e4e643036_29 e
example : tests check_232e4e643036_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十四条（节选）　任何人都应当遵守消防法律法规，
首项明确行为的履行义务
-/
def check_376e2d9f083a_14 : Rule :=
  ⟨"任何人都", "本分句依上下文确定的适用主体", "", "遵守消防法律法规", .duty⟩
theorem rule_376e2d9f083a_14 (e : Evidence) :
    review check_376e2d9f083a_14 e = outcome check_376e2d9f083a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_14.context = .yes ∧ e.party check_376e2d9f083a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_14.action = .yes ∧ qualification check_376e2d9f083a_14 e = .yes :=
  review_iff check_376e2d9f083a_14 e
example : tests check_376e2d9f083a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第十条（节选）　省人民政府、珠江三角洲地区县级以上人民政府应当对其所属部门和下一级人民政府报送的年度工作计划进行审核，
首项明确行为的履行义务
-/
def check_7ac62ae1d96d_10 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府、珠江三角洲地区县级以上人民政府", "", "对其所属部门和下一级人民政府报送的年度工作计划进行审核", .duty⟩
theorem rule_7ac62ae1d96d_10 (e : Evidence) :
    review check_7ac62ae1d96d_10 e = outcome check_7ac62ae1d96d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ac62ae1d96d_10.context = .yes ∧ e.party check_7ac62ae1d96d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ac62ae1d96d_10.action = .yes ∧ qualification check_7ac62ae1d96d_10 e = .yes :=
  review_iff check_7ac62ae1d96d_10 e
example : tests check_7ac62ae1d96d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十三条（节选）　建设工程应当分阶段进行工程质量验收，
首项明确行为的履行义务
-/
def check_fd2496bc8ea2_23 : Rule :=
  ⟨"建设工程", "本分句依上下文确定的适用主体", "", "分阶段进行工程质量验收", .duty⟩
theorem rule_fd2496bc8ea2_23 (e : Evidence) :
    review check_fd2496bc8ea2_23 e = outcome check_fd2496bc8ea2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd2496bc8ea2_23.context = .yes ∧ e.party check_fd2496bc8ea2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd2496bc8ea2_23.action = .yes ∧ qualification check_fd2496bc8ea2_23 e = .yes :=
  review_iff check_fd2496bc8ea2_23 e
example : tests check_fd2496bc8ea2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十二条（节选）　新兵作退回处理的，县级以上人民政府征兵办公室应当按照规定组织公安、卫生健康等有关部门进行调查核实，
首项明确行为的履行义务
-/
def check_6d95c28e5955_22 : Rule :=
  ⟨"新兵作退回处理的，县级以上人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "按照规定组织公安、卫生健康等有关部门进行调查核实", .duty⟩
theorem rule_6d95c28e5955_22 (e : Evidence) :
    review check_6d95c28e5955_22 e = outcome check_6d95c28e5955_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d95c28e5955_22.context = .yes ∧ e.party check_6d95c28e5955_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d95c28e5955_22.action = .yes ∧ qualification check_6d95c28e5955_22 e = .yes :=
  review_iff check_6d95c28e5955_22 e
example : tests check_6d95c28e5955_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十条（节选）　快递经营企业应当遵守有关安全生产的法律、法规，
首项明确行为的履行义务
-/
def check_cddbaa8c4725_30 : Rule :=
  ⟨"本条适用范围与共同条件", "快递经营企业", "", "遵守有关安全生产的法律、法规", .duty⟩
theorem rule_cddbaa8c4725_30 (e : Evidence) :
    review check_cddbaa8c4725_30 e = outcome check_cddbaa8c4725_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_cddbaa8c4725_30.context = .yes ∧ e.party check_cddbaa8c4725_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cddbaa8c4725_30.action = .yes ∧ qualification check_cddbaa8c4725_30 e = .yes :=
  review_iff check_cddbaa8c4725_30 e
example : tests check_cddbaa8c4725_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第四条（节选）　各级人民政府应当建立健全森林防火责任追究制度，
首项明确行为的履行义务
-/
def check_c93d9065b1c4_4 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "建立健全森林防火责任追究制度", .duty⟩
theorem rule_c93d9065b1c4_4 (e : Evidence) :
    review check_c93d9065b1c4_4 e = outcome check_c93d9065b1c4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c93d9065b1c4_4.context = .yes ∧ e.party check_c93d9065b1c4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c93d9065b1c4_4.action = .yes ∧ qualification check_c93d9065b1c4_4 e = .yes :=
  review_iff check_c93d9065b1c4_4 e
example : tests check_c93d9065b1c4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二十条（节选）　森林防火区内的电力电信线路和石油天然气输送管道以及公路的森林防火责任单位，应当采取防火措施，
首项明确行为的履行义务
-/
def check_c93d9065b1c4_20 : Rule :=
  ⟨"森林防火区内的电力电信线路和石油天然气输送管道以及公路的森林防火责任单位，", "本分句依上下文确定的适用主体", "", "采取防火措施", .duty⟩
theorem rule_c93d9065b1c4_20 (e : Evidence) :
    review check_c93d9065b1c4_20 e = outcome check_c93d9065b1c4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c93d9065b1c4_20.context = .yes ∧ e.party check_c93d9065b1c4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c93d9065b1c4_20.action = .yes ∧ qualification check_c93d9065b1c4_20 e = .yes :=
  review_iff check_c93d9065b1c4_20 e
example : tests check_c93d9065b1c4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十一条（节选）　县级以上人民政府农业农村行政主管部门、市场监督管理部门应当建立不良信息记录公布机制，
首项明确行为的履行义务
-/
def check_60ca16bfb4cf_41 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村行政主管部门、市场监督管理部门", "", "建立不良信息记录公布机制", .duty⟩
theorem rule_60ca16bfb4cf_41 (e : Evidence) :
    review check_60ca16bfb4cf_41 e = outcome check_60ca16bfb4cf_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ca16bfb4cf_41.context = .yes ∧ e.party check_60ca16bfb4cf_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ca16bfb4cf_41.action = .yes ∧ qualification check_60ca16bfb4cf_41 e = .yes :=
  review_iff check_60ca16bfb4cf_41 e
example : tests check_60ca16bfb4cf_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十三条（节选）　因防洪吹填加固堤防、清淤、疏浚、整治河道和航道等采砂的，不需要办理河道采砂许可证，但应当按照有关河道管理的法律法规的规定办理相关手续，
首项明确行为的履行义务
-/
def check_bdb86caab565_23 : Rule :=
  ⟨"因防洪吹填加固堤防、清淤、疏浚、整治河道和航道等采砂的，不需要办理河道采砂许可证，但", "本分句依上下文确定的适用主体", "", "按照有关河道管理的法律法规的规定办理相关手续", .duty⟩
theorem rule_bdb86caab565_23 (e : Evidence) :
    review check_bdb86caab565_23 e = outcome check_bdb86caab565_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb86caab565_23.context = .yes ∧ e.party check_bdb86caab565_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb86caab565_23.action = .yes ∧ qualification check_bdb86caab565_23 e = .yes :=
  review_iff check_bdb86caab565_23 e
example : tests check_bdb86caab565_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十四条（节选）　测绘行政主管部门及测绘成果保管单位可以利用汇交的测绘成果进行基础测绘图件、数据更新，
首项明确行为的选择办理
-/
def check_ba3a17fc959b_34 : Rule :=
  ⟨"本条适用范围与共同条件", "测绘行政主管部门及测绘成果保管单位", "", "利用汇交的测绘成果进行基础测绘图件、数据更新", .choice⟩
theorem rule_ba3a17fc959b_34 (e : Evidence) :
    review check_ba3a17fc959b_34 e = outcome check_ba3a17fc959b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba3a17fc959b_34.context = .yes ∧ e.party check_ba3a17fc959b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba3a17fc959b_34.action = .yes ∧ qualification check_ba3a17fc959b_34 e = .yes :=
  review_iff check_ba3a17fc959b_34 e
example : tests check_ba3a17fc959b_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第十二条（节选）　核发养殖证应当符合养殖水域、滩涂利用规划和区域养殖容量要求，
首项明确行为的履行义务
-/
def check_47305c5ca850_12 : Rule :=
  ⟨"核发养殖证", "本分句依上下文确定的适用主体", "", "符合养殖水域、滩涂利用规划和区域养殖容量要求", .duty⟩
theorem rule_47305c5ca850_12 (e : Evidence) :
    review check_47305c5ca850_12 e = outcome check_47305c5ca850_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_12.context = .yes ∧ e.party check_47305c5ca850_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_12.action = .yes ∧ qualification check_47305c5ca850_12 e = .yes :=
  review_iff check_47305c5ca850_12 e
example : tests check_47305c5ca850_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第四十四条（节选）　食品生产经营者应当配备相应设施设备，
首项明确行为的履行义务
-/
def check_27e71cb82a11_44 : Rule :=
  ⟨"本条适用范围与共同条件", "食品生产经营者", "", "配备相应设施设备", .duty⟩
theorem rule_27e71cb82a11_44 (e : Evidence) :
    review check_27e71cb82a11_44 e = outcome check_27e71cb82a11_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_27e71cb82a11_44.context = .yes ∧ e.party check_27e71cb82a11_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27e71cb82a11_44.action = .yes ∧ qualification check_27e71cb82a11_44 e = .yes :=
  review_iff check_27e71cb82a11_44 e
example : tests check_27e71cb82a11_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十六条（节选）　特种设备安全监督管理部门不得要求已依法在其他地区取得许可从事特种设备活动的单位和个人重复取得许可，
首项明确行为的禁止行为
-/
def check_ecbb29321be5_46 : Rule :=
  ⟨"本条适用范围与共同条件", "特种设备安全监督管理部门", "", "要求已依法在其他地区取得许可从事特种设备活动的单位和个人重复取得许可", .ban⟩
theorem rule_ecbb29321be5_46 (e : Evidence) :
    review check_ecbb29321be5_46 e = outcome check_ecbb29321be5_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecbb29321be5_46.context = .yes ∧ e.party check_ecbb29321be5_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecbb29321be5_46.action = .yes ∧ qualification check_ecbb29321be5_46 e = .yes :=
  review_iff check_ecbb29321be5_46 e
example : tests check_ecbb29321be5_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十四条（节选）　本条例第三十三条第二项、第三项、第四项规定人员申请医疗救助的，应当向乡镇人民政府、街道办事处提出，
首项明确行为的履行义务
-/
def check_8df9b92c80c1_34 : Rule :=
  ⟨"本条例第三十三条第二项、第三项、第四项规定人员申请医疗救助的，", "本分句依上下文确定的适用主体", "", "向乡镇人民政府、街道办事处提出", .duty⟩
theorem rule_8df9b92c80c1_34 (e : Evidence) :
    review check_8df9b92c80c1_34 e = outcome check_8df9b92c80c1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df9b92c80c1_34.context = .yes ∧ e.party check_8df9b92c80c1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df9b92c80c1_34.action = .yes ∧ qualification check_8df9b92c80c1_34 e = .yes :=
  review_iff check_8df9b92c80c1_34 e
example : tests check_8df9b92c80c1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十六条（节选）　县级以上人民政府人力资源社会保障部门应当落实职业技能培训补贴政策，
首项明确行为的履行义务
-/
def check_d237fbc480b7_16 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府人力资源社会保障部门", "", "落实职业技能培训补贴政策", .duty⟩
theorem rule_d237fbc480b7_16 (e : Evidence) :
    review check_d237fbc480b7_16 e = outcome check_d237fbc480b7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d237fbc480b7_16.context = .yes ∧ e.party check_d237fbc480b7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d237fbc480b7_16.action = .yes ∧ qualification check_d237fbc480b7_16 e = .yes :=
  review_iff check_d237fbc480b7_16 e
example : tests check_d237fbc480b7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十九条（节选）　县级以上人民政府财政部门、价格主管部门、市场监督管理部门依法对行政事业性收费实施监督检查时，收费单位应当予以配合，
首项明确行为的履行义务
-/
def check_89d8cbfbea7f_19 : Rule :=
  ⟨"县级以上人民政府财政部门、价格主管部门、市场监督管理部门依法对行政事业性收费实施监督检查时", "收费单位", "", "予以配合", .duty⟩
theorem rule_89d8cbfbea7f_19 (e : Evidence) :
    review check_89d8cbfbea7f_19 e = outcome check_89d8cbfbea7f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8cbfbea7f_19.context = .yes ∧ e.party check_89d8cbfbea7f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8cbfbea7f_19.action = .yes ∧ qualification check_89d8cbfbea7f_19 e = .yes :=
  review_iff check_89d8cbfbea7f_19 e
example : tests check_89d8cbfbea7f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三条（节选）　野生动物保护管理应当坚持普遍保护、限制利用、严格监管，
首项明确行为的履行义务
-/
def check_325032f06bc0_3 : Rule :=
  ⟨"本条适用范围与共同条件", "野生动物保护管理", "", "坚持普遍保护、限制利用、严格监管", .duty⟩
theorem rule_325032f06bc0_3 (e : Evidence) :
    review check_325032f06bc0_3 e = outcome check_325032f06bc0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_325032f06bc0_3.context = .yes ∧ e.party check_325032f06bc0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325032f06bc0_3.action = .yes ∧ qualification check_325032f06bc0_3 e = .yes :=
  review_iff check_325032f06bc0_3 e
example : tests check_325032f06bc0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十六条（节选）　铁路运输企业与自然资源、应急管理、生态环境、水利、气象等行政主管部门应当建立灾害信息互通机制，
首项明确行为的履行义务
-/
def check_e0da50bc38ba_16 : Rule :=
  ⟨"本条适用范围与共同条件", "铁路运输企业与自然资源、应急管理、生态环境、水利、气象等行政主管部门", "", "建立灾害信息互通机制", .duty⟩
theorem rule_e0da50bc38ba_16 (e : Evidence) :
    review check_e0da50bc38ba_16 e = outcome check_e0da50bc38ba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0da50bc38ba_16.context = .yes ∧ e.party check_e0da50bc38ba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0da50bc38ba_16.action = .yes ∧ qualification check_e0da50bc38ba_16 e = .yes :=
  review_iff check_e0da50bc38ba_16 e
example : tests check_e0da50bc38ba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第二十七条（节选）　公安机关应当会同教育行政、司法行政、卫生健康、财政等部门建立学校、社区和家庭禁毒教育衔接机制，
首项明确行为的履行义务
-/
def check_f20e1015ece9_27 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "会同教育行政、司法行政、卫生健康、财政等部门建立学校、社区和家庭禁毒教育衔接机制", .duty⟩
theorem rule_f20e1015ece9_27 (e : Evidence) :
    review check_f20e1015ece9_27 e = outcome check_f20e1015ece9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20e1015ece9_27.context = .yes ∧ e.party check_f20e1015ece9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20e1015ece9_27.action = .yes ∧ qualification check_f20e1015ece9_27 e = .yes :=
  review_iff check_f20e1015ece9_27 e
example : tests check_f20e1015ece9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十四条（节选）　食品摊贩从事生产经营活动应当符合《中华人民共和国食品安全法》规定的与其生产经营规模、条件相适应的食品安全要求，
首项明确行为的履行义务
-/
def check_3a2b557dc59b_24 : Rule :=
  ⟨"本条适用范围与共同条件", "食品摊贩从事生产经营活动", "", "符合《中华人民共和国食品安全法》规定的与其生产经营规模、条件相适应的食品安全要求", .duty⟩
theorem rule_3a2b557dc59b_24 (e : Evidence) :
    review check_3a2b557dc59b_24 e = outcome check_3a2b557dc59b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a2b557dc59b_24.context = .yes ∧ e.party check_3a2b557dc59b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a2b557dc59b_24.action = .yes ∧ qualification check_3a2b557dc59b_24 e = .yes :=
  review_iff check_3a2b557dc59b_24 e
example : tests check_3a2b557dc59b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当协助食品药品监督管理部门加强对食品小作坊、食品摊贩监督管理工作，
首项明确行为的履行义务
-/
def check_3a2b557dc59b_35 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "协助食品药品监督管理部门加强对食品小作坊、食品摊贩监督管理工作", .duty⟩
theorem rule_3a2b557dc59b_35 (e : Evidence) :
    review check_3a2b557dc59b_35 e = outcome check_3a2b557dc59b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a2b557dc59b_35.context = .yes ∧ e.party check_3a2b557dc59b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a2b557dc59b_35.action = .yes ∧ qualification check_3a2b557dc59b_35 e = .yes :=
  review_iff check_3a2b557dc59b_35 e
example : tests check_3a2b557dc59b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
