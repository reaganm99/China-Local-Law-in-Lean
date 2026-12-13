import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力和社会创造力，推动高质量发展，根据国务院《优化营商环境条例》《辽宁省优化营商环境条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1374f146715e_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力和社会创造力", ["推动高质量发展"], (some "根据国务院《优化营商环境条例》《辽宁省优化营商环境条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1374f146715e_1 (e : Evidence) :
    review check_1374f146715e_1 e = .allSupported ↔ aligned check_1374f146715e_1 e :=
  allSupported_iff check_1374f146715e_1 e
example : tests check_1374f146715e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第一条（节选）　为了加强对住房公积金的管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高城镇居民的居住水平，根据国务院《住房公积金管理条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ea5e7686920_1 : Rule :=
  ⟨"加强对住房公积金的管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高城镇居民的居住水平"], (some "根据国务院《住房公积金管理条例》的规定"), (some "结合本市实际")⟩
theorem rule_6ea5e7686920_1 (e : Evidence) :
    review check_6ea5e7686920_1 e = .allSupported ↔ aligned check_6ea5e7686920_1 e :=
  allSupported_iff check_6ea5e7686920_1 e
example : tests check_6ea5e7686920_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第一条（节选）　为了促进公共体育设施的建设，加强对公共体育设施的管理和保护，充分发挥公共体育设施的功能，满足公众健身活动的需要，根据《中华人民共和国体育法》、《公共文化体育设施条例》、《全民健身条例》和《辽宁省全民健身条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2642e249346_1 : Rule :=
  ⟨"促进公共体育设施的建设", "加强对公共体育设施的管理和保护", ["充分发挥公共体育设施的功能", "满足公众健身活动的需要"], (some "根据《中华人民共和国体育法》、《公共文化体育设施条例》、《全民健身条例》和《辽宁省全民健身条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2642e249346_1 (e : Evidence) :
    review check_e2642e249346_1 e = .allSupported ↔ aligned check_e2642e249346_1 e :=
  allSupported_iff check_e2642e249346_1 e
example : tests check_e2642e249346_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第一条（节选）　为了加强公路路政管理，保障公路完好畅通，促进经济和社会发展，根据《中华人民共和国公路法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1dd93ce1ee1b_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路完好畅通", ["促进经济和社会发展"], (some "根据《中华人民共和国公路法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1dd93ce1ee1b_1 (e : Evidence) :
    review check_1dd93ce1ee1b_1 e = .allSupported ↔ aligned check_1dd93ce1ee1b_1 e :=
  allSupported_iff check_1dd93ce1ee1b_1 e
example : tests check_1dd93ce1ee1b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第一条（节选）　为了加强再生资源回收利用管理，节约资源，保护环境，实现经济和社会可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66861cdfde92_1 : Rule :=
  ⟨"加强再生资源回收利用管理", "节约资源", ["保护环境", "实现经济和社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_66861cdfde92_1 (e : Evidence) :
    review check_66861cdfde92_1 e = .allSupported ↔ aligned check_66861cdfde92_1 e :=
  allSupported_iff check_66861cdfde92_1 e
example : tests check_66861cdfde92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第一条（节选）　为了加强农田水利设施的建设和管理，提高农业综合生产能力，促进农业可持续发展，根据《中华人民共和国水法》、国务院《农田水利条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bf5821a4a0a_1 : Rule :=
  ⟨"加强农田水利设施的建设和管理", "提高农业综合生产能力", ["促进农业可持续发展"], (some "根据《中华人民共和国水法》、国务院《农田水利条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3bf5821a4a0a_1 (e : Evidence) :
    review check_3bf5821a4a0a_1 e = .allSupported ↔ aligned check_3bf5821a4a0a_1 e :=
  allSupported_iff check_3bf5821a4a0a_1 e
example : tests check_3bf5821a4a0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbc36c1f145c_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定"), (some "结合本市实际")⟩
theorem rule_cbc36c1f145c_1 (e : Evidence) :
    review check_cbc36c1f145c_1 e = .allSupported ↔ aligned check_cbc36c1f145c_1 e :=
  allSupported_iff check_cbc36c1f145c_1 e
example : tests check_cbc36c1f145c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第一条（节选）　为了发展地铁事业，保障地铁建设顺利进行和地铁安全运营，维护乘客的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cf88e5d32b3_1 : Rule :=
  ⟨"发展地铁事业", "保障地铁建设顺利进行和地铁安全运营", ["维护乘客的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7cf88e5d32b3_1 (e : Evidence) :
    review check_7cf88e5d32b3_1 e = .allSupported ↔ aligned check_7cf88e5d32b3_1 e :=
  allSupported_iff check_7cf88e5d32b3_1 e
example : tests check_7cf88e5d32b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第一条（节选）　为了加强城市供水、用水、节水管理，保障供水用水安全和质量，满足生活、生产以及其他用水需求，促进经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2d8f4d6441a_1 : Rule :=
  ⟨"加强城市供水、用水、节水管理", "保障供水用水安全和质量", ["满足生活、生产以及其他用水需求", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f2d8f4d6441a_1 (e : Evidence) :
    review check_f2d8f4d6441a_1 e = .allSupported ↔ aligned check_f2d8f4d6441a_1 e :=
  allSupported_iff check_f2d8f4d6441a_1 e
example : tests check_f2d8f4d6441a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第一条（节选）　为了加强城市公共汽车客运管理，规范城市公共交通秩序，保障运营安全，维护乘客、经营者和从业人员的合法权益，促进城市公共汽车客运行业健康和可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2495461dbe2_1 : Rule :=
  ⟨"加强城市公共汽车客运管理", "规范城市公共交通秩序", ["保障运营安全", "维护乘客、经营者和从业人员的合法权益", "促进城市公共汽车客运行业健康和可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d2495461dbe2_1 (e : Evidence) :
    review check_d2495461dbe2_1 e = .allSupported ↔ aligned check_d2495461dbe2_1 e :=
  allSupported_iff check_d2495461dbe2_1 e
example : tests check_d2495461dbe2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第一条（节选）　为了加强城市地下空间开发利用管理，合理开发城市地下空间资源，根据《中华人民共和国民法典》《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国土地管理法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb6f50f8b131_1 : Rule :=
  ⟨"加强城市地下空间开发利用管理", "合理开发城市地下空间资源", [], (some "根据《中华人民共和国民法典》《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国土地管理法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bb6f50f8b131_1 (e : Evidence) :
    review check_bb6f50f8b131_1 e = .allSupported ↔ aligned check_bb6f50f8b131_1 e :=
  allSupported_iff check_bb6f50f8b131_1 e
example : tests check_bb6f50f8b131_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第一条（节选）　为了加强城市建设档案管理，保护和利用城市建设档案，发挥城市建设档案在城市规划、建设和管理中的作用，根据《中华人民共和国档案法》、国务院《建设工程质量管理条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0567c9cbefc0_1 : Rule :=
  ⟨"加强城市建设档案管理", "保护和利用城市建设档案", ["发挥城市建设档案在城市规划、建设和管理中的作用"], (some "根据《中华人民共和国档案法》、国务院《建设工程质量管理条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_0567c9cbefc0_1 (e : Evidence) :
    review check_0567c9cbefc0_1 e = .allSupported ↔ aligned check_0567c9cbefc0_1 e :=
  allSupported_iff check_0567c9cbefc0_1 e
example : tests check_0567c9cbefc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第一条（节选）　为了加强城市房屋租赁管理，维护房地产市场秩序，保障城市房屋租赁当事人（以下简称当事人）的合法权益，根据《中华人民共和国城市房地产管理法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60221131462e_1 : Rule :=
  ⟨"加强城市房屋租赁管理", "维护房地产市场秩序", ["保障城市房屋租赁当事人（以下简称当事人）的合法权益"], (some "根据《中华人民共和国城市房地产管理法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_60221131462e_1 (e : Evidence) :
    review check_60221131462e_1 e = .allSupported ↔ aligned check_60221131462e_1 e :=
  allSupported_iff check_60221131462e_1 e
example : tests check_60221131462e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第一条（节选）　为了加强城市排水管理，发挥城市排水设施的功能，防止洪涝灾害，保护环境，促进经济和社会发展，提高人民生活质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e391dbe112de_1 : Rule :=
  ⟨"加强城市排水管理", "发挥城市排水设施的功能", ["防止洪涝灾害", "保护环境", "促进经济和社会发展", "提高人民生活质量"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e391dbe112de_1 (e : Evidence) :
    review check_e391dbe112de_1 e = .allSupported ↔ aligned check_e391dbe112de_1 e :=
  allSupported_iff check_e391dbe112de_1 e
example : tests check_e391dbe112de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第一条（节选）　为了健全城市社区管理和服务机制，推进基层治理体系和治理能力现代化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国城市居民委员会组织法》等法律的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4a0d6f40023_1 : Rule :=
  ⟨"健全城市社区管理和服务机制", "推进基层治理体系和治理能力现代化", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国城市居民委员会组织法》等法律的规定"), (some "结合本市实际")⟩
theorem rule_d4a0d6f40023_1 (e : Evidence) :
    review check_d4a0d6f40023_1 e = .allSupported ↔ aligned check_d4a0d6f40023_1 e :=
  allSupported_iff check_d4a0d6f40023_1 e
example : tests check_d4a0d6f40023_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善生态环境，建设宜居城市，根据国务院《城市绿化条例》《辽宁省城镇绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1efe5e31b9a_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善生态环境", ["建设宜居城市"], (some "根据国务院《城市绿化条例》《辽宁省城镇绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a1efe5e31b9a_1 (e : Evidence) :
    review check_a1efe5e31b9a_1 e = .allSupported ↔ aligned check_a1efe5e31b9a_1 e :=
  allSupported_iff check_a1efe5e31b9a_1 e
example : tests check_a1efe5e31b9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第一条（节选）　为了加强城市道路管理，保障城市道路完好，充分发挥城市道路功能，促进城市经济和社会发展，根据国务院《城市道路管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_986a460e49dd_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["充分发挥城市道路功能", "促进城市经济和社会发展"], (some "根据国务院《城市道路管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_986a460e49dd_1 (e : Evidence) :
    review check_986a460e49dd_1 e = .allSupported ↔ aligned check_986a460e49dd_1 e :=
  allSupported_iff check_986a460e49dd_1 e
example : tests check_986a460e49dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第一条（节选）　为了建立统一的空间规划体系,优化城乡空间布局，提高行政审批效率，促进生态环境与经济发展协调统一，推进城乡治理体系和治理能力现代化，根据有关法律的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0126f2501054_1 : Rule :=
  ⟨"建立统一的空间规划体系,优化城乡空间布局", "提高行政审批效率", ["促进生态环境与经济发展协调统一", "推进城乡治理体系和治理能力现代化"], (some "根据有关法律的规定"), (some "结合本市实际")⟩
theorem rule_0126f2501054_1 (e : Evidence) :
    review check_0126f2501054_1 e = .allSupported ↔ aligned check_0126f2501054_1 e :=
  allSupported_iff check_0126f2501054_1 e
example : tests check_0126f2501054_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第一条（节选）　为了防治大气污染，保护和改善环境，保障公众健康，推动生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《辽宁省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98dd6e7f29af_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["保障公众健康", "推动生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《辽宁省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_98dd6e7f29af_1 (e : Evidence) :
    review check_98dd6e7f29af_1 e = .allSupported ↔ aligned check_98dd6e7f29af_1 e :=
  allSupported_iff check_98dd6e7f29af_1 e
example : tests check_98dd6e7f29af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第一条（节选）　为了促进学前教育事业健康发展，满足学龄前儿童对学前教育的需求，根据《中华人民共和国教育法》《中华人民共和国民办教育促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cc8d1f1f843_1 : Rule :=
  ⟨"促进学前教育事业健康发展", "满足学龄前儿童对学前教育的需求", [], (some "根据《中华人民共和国教育法》《中华人民共和国民办教育促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7cc8d1f1f843_1 (e : Evidence) :
    review check_7cc8d1f1f843_1 e = .allSupported ↔ aligned check_7cc8d1f1f843_1 e :=
  allSupported_iff check_7cc8d1f1f843_1 e
example : tests check_7cc8d1f1f843_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》、国务院《生产安全事故报告和调查处理条例》和《辽宁省安全生产条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d54bd2d8dd6_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》、国务院《生产安全事故报告和调查处理条例》和《辽宁省安全生产条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0d54bd2d8dd6_1 (e : Evidence) :
    review check_0d54bd2d8dd6_1 e = .allSupported ↔ aligned check_0d54bd2d8dd6_1 e :=
  allSupported_iff check_0d54bd2d8dd6_1 e
example : tests check_0d54bd2d8dd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第一条（节选）　为了促进居家养老服务事业健康发展，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc39fc899056_1 : Rule :=
  ⟨"促进居家养老服务事业健康发展", "提高老年人生活质量", [], (some "根据《中华人民共和国老年人权益保障法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cc39fc899056_1 (e : Evidence) :
    review check_cc39fc899056_1 e = .allSupported ↔ aligned check_cc39fc899056_1 e :=
  allSupported_iff check_cc39fc899056_1 e
example : tests check_cc39fc899056_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第一条（节选）　为了加强工业热力管理，保障工业热力安全运行，维护工业热力经营、使用双方的合法权益，促进经济可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e37fe7aefd50_1 : Rule :=
  ⟨"加强工业热力管理", "保障工业热力安全运行", ["维护工业热力经营、使用双方的合法权益", "促进经济可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e37fe7aefd50_1 (e : Evidence) :
    review check_e37fe7aefd50_1 e = .allSupported ↔ aligned check_e37fe7aefd50_1 e :=
  allSupported_iff check_e37fe7aefd50_1 e
example : tests check_e37fe7aefd50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第一条（节选）　为保障和规范工会对劳动法律、法规执行情况进行监督，维护劳动者的合法权益，建立和谐的劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》及相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe5935cf430c_1 : Rule :=
  ⟨"保障和规范工会对劳动法律、法规执行情况进行监督", "维护劳动者的合法权益", ["建立和谐的劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》及相关法律、法规"), (some "结合本市实际")⟩
theorem rule_fe5935cf430c_1 (e : Evidence) :
    review check_fe5935cf430c_1 e = .allSupported ↔ aligned check_fe5935cf430c_1 e :=
  allSupported_iff check_fe5935cf430c_1 e
example : tests check_fe5935cf430c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第一条（节选）　为了加强对市政基础设施工程质量的监督管理，保证工程质量，保护人民生命和财产安全，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62c7126ac2c4_1 : Rule :=
  ⟨"加强对市政基础设施工程质量的监督管理", "保证工程质量", ["保护人民生命和财产安全"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_62c7126ac2c4_1 (e : Evidence) :
    review check_62c7126ac2c4_1 e = .allSupported ↔ aligned check_62c7126ac2c4_1 e :=
  allSupported_iff check_62c7126ac2c4_1 e
example : tests check_62c7126ac2c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第一条（节选）　为了规范建筑市场管理，维护建筑市场秩序，保障建筑市场主体的合法权益，促进建筑行业健康发展，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《辽宁省建筑市场管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c80b917b285_1 : Rule :=
  ⟨"规范建筑市场管理", "维护建筑市场秩序", ["保障建筑市场主体的合法权益", "促进建筑行业健康发展"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《辽宁省建筑市场管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8c80b917b285_1 (e : Evidence) :
    review check_8c80b917b285_1 e = .allSupported ↔ aligned check_8c80b917b285_1 e :=
  allSupported_iff check_8c80b917b285_1 e
example : tests check_8c80b917b285_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，培育和践行社会主义核心价值观，根据《中华人民共和国慈善法》、国务院《志愿服务条例》和《辽宁省志愿服务条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4a13763b3db_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国慈善法》、国务院《志愿服务条例》和《辽宁省志愿服务条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f4a13763b3db_1 (e : Evidence) :
    review check_f4a13763b3db_1 e = .allSupported ↔ aligned check_f4a13763b3db_1 e :=
  allSupported_iff check_f4a13763b3db_1 e
example : tests check_f4a13763b3db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第一条（节选）　为加强教育工作的行政监督，完善教育督导制度，促进教育事业的发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93e1e9685eff_1 : Rule :=
  ⟨"加强教育工作的行政监督", "完善教育督导制度", ["促进教育事业的发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_93e1e9685eff_1 (e : Evidence) :
    review check_93e1e9685eff_1 e = .allSupported ↔ aligned check_93e1e9685eff_1 e :=
  allSupported_iff check_93e1e9685eff_1 e
example : tests check_93e1e9685eff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第一条（节选）　为了推动数字技术与实体经济深度融合，促进数字经济发展，加快形成新质生产力，培育经济增长新动能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_290cf068bc0e_1 : Rule :=
  ⟨"推动数字技术与实体经济深度融合", "促进数字经济发展", ["加快形成新质生产力", "培育经济增长新动能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_290cf068bc0e_1 (e : Evidence) :
    review check_290cf068bc0e_1 e = .allSupported ↔ aligned check_290cf068bc0e_1 e :=
  allSupported_iff check_290cf068bc0e_1 e
example : tests check_290cf068bc0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第一条（节选）　为了加强林地建设与保护，合理利用林地资源，推进生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国森林法》《中华人民共和国土地管理法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea5a2d1917e1_1 : Rule :=
  ⟨"加强林地建设与保护", "合理利用林地资源", ["推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国森林法》《中华人民共和国土地管理法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ea5a2d1917e1_1 (e : Evidence) :
    review check_ea5a2d1917e1_1 e = .allSupported ↔ aligned check_ea5a2d1917e1_1 e :=
  allSupported_iff check_ea5a2d1917e1_1 e
example : tests check_ea5a2d1917e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第一条（节选）　为了防治水污染，改善水环境质量，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会协调可持续发展，根据《中华人民共和国生态环境法典》《辽宁省水污染防治条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f52b376657da_1 : Rule :=
  ⟨"防治水污染", "改善水环境质量", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会协调可持续发展"], (some "根据《中华人民共和国生态环境法典》《辽宁省水污染防治条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_f52b376657da_1 (e : Evidence) :
    review check_f52b376657da_1 e = .allSupported ↔ aligned check_f52b376657da_1 e :=
  allSupported_iff check_f52b376657da_1 e
example : tests check_f52b376657da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市防洪排涝与防灾减灾能力，推进生态文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a94f6905ce35_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市防洪排涝与防灾减灾能力", ["推进生态文明建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a94f6905ce35_1 (e : Evidence) :
    review check_a94f6905ce35_1 e = .allSupported ↔ aligned check_a94f6905ce35_1 e :=
  allSupported_iff check_a94f6905ce35_1 e
example : tests check_a94f6905ce35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，促进燃气事业发展，根据国务院《城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c4013472330_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业发展"], (some "根据国务院《城镇燃气管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0c4013472330_1 (e : Evidence) :
    review check_0c4013472330_1 e = .allSupported ↔ aligned check_0c4013472330_1 e :=
  allSupported_iff check_0c4013472330_1 e
example : tests check_0c4013472330_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的生活和工作环境，根据《中华人民共和国物权法》、国务院《物业管理条例》和《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81d0ef21968e_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国物权法》、国务院《物业管理条例》和《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_81d0ef21968e_1 (e : Evidence) :
    review check_81d0ef21968e_1 e = .allSupported ↔ aligned check_81d0ef21968e_1 e :=
  allSupported_iff check_81d0ef21968e_1 e
example : tests check_81d0ef21968e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯安全事故，保障人身和财产安全，促进经济社会发展，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14b30ad9922a_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯安全事故", ["保障人身和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_14b30ad9922a_1 (e : Evidence) :
    review check_14b30ad9922a_1 e = .allSupported ↔ aligned check_14b30ad9922a_1 e :=
  allSupported_iff check_14b30ad9922a_1 e
example : tests check_14b30ad9922a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第一条（节选）　为了加强知识产权保护，促进知识产权创造与运用，激发创新活力，发展新质生产力，推进知识产权强市建设，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《辽宁省知识产权保护条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e39de1ad2ede_1 : Rule :=
  ⟨"加强知识产权保护", "促进知识产权创造与运用", ["激发创新活力", "发展新质生产力", "推进知识产权强市建设"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《辽宁省知识产权保护条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e39de1ad2ede_1 (e : Evidence) :
    review check_e39de1ad2ede_1 e = .allSupported ↔ aligned check_e39de1ad2ede_1 e :=
  allSupported_iff check_e39de1ad2ede_1 e
example : tests check_e39de1ad2ede_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公众科学文化素质，促进社会主义物质文明和精神文明建设，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8911e70accc4_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公众科学文化素质", ["促进社会主义物质文明和精神文明建设"], (some "根据《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8911e70accc4_1 (e : Evidence) :
    review check_8911e70accc4_1 e = .allSupported ↔ aligned check_8911e70accc4_1 e :=
  allSupported_iff check_8911e70accc4_1 e
example : tests check_8911e70accc4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》《辽宁省科技创新条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c66ead70a2b7_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》《辽宁省科技创新条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c66ead70a2b7_1 (e : Evidence) :
    review check_c66ead70a2b7_1 e = .allSupported ↔ aligned check_c66ead70a2b7_1 e :=
  allSupported_iff check_c66ead70a2b7_1 e
example : tests check_c66ead70a2b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第一条（节选）　为了保护耕地质量，提升耕地综合生产能力，保障粮食以及其他农产品安全，根据《中华人民共和国生态环境法典》《中华人民共和国农业法》《中华人民共和国土地管理法》《中华人民共和国农村土地承包法》和国务院《基本农田保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc8bf1ee6755_1 : Rule :=
  ⟨"保护耕地质量", "提升耕地综合生产能力", ["保障粮食以及其他农产品安全"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国农业法》《中华人民共和国土地管理法》《中华人民共和国农村土地承包法》和国务院《基本农田保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cc8bf1ee6755_1 (e : Evidence) :
    review check_cc8bf1ee6755_1 e = .allSupported ↔ aligned check_cc8bf1ee6755_1 e :=
  allSupported_iff check_cc8bf1ee6755_1 e
example : tests check_cc8bf1ee6755_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第一条（节选）　为了加强职业卫生监督管理工作，预防职业病危害，保护劳动者健康，根据《中华人民共和国职业病防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2510e7210ace_1 : Rule :=
  ⟨"加强职业卫生监督管理工作", "预防职业病危害", ["保护劳动者健康"], (some "根据《中华人民共和国职业病防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2510e7210ace_1 (e : Evidence) :
    review check_2510e7210ace_1 e = .allSupported ↔ aligned check_2510e7210ace_1 e :=
  allSupported_iff check_2510e7210ace_1 e
example : tests check_2510e7210ace_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第一条（节选）　为了规范集体协商行为和完善集体合同制度，构建和谐劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《中华人民共和国工会法》等法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb56fef7b0da_1 : Rule :=
  ⟨"规范集体协商行为和完善集体合同制度", "构建和谐劳动关系", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《中华人民共和国工会法》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_eb56fef7b0da_1 (e : Evidence) :
    review check_eb56fef7b0da_1 e = .allSupported ↔ aligned check_eb56fef7b0da_1 e :=
  allSupported_iff check_eb56fef7b0da_1 e
example : tests check_eb56fef7b0da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
