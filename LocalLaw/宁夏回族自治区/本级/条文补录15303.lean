import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十二条（节选）　医疗污水应当按照有关法律、法规的规定处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5481e0afd7a1_22 : Rule :=
  ⟨"医疗污水", "本分句依上下文确定的适用主体", "", "按照有关法律、法规的规定处置", .duty⟩
theorem rule_5481e0afd7a1_22 (e : Evidence) :
    review check_5481e0afd7a1_22 e = outcome check_5481e0afd7a1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_22.context = .yes ∧ e.party check_5481e0afd7a1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_22.action = .yes ∧ qualification check_5481e0afd7a1_22 e = .yes :=
  review_iff check_5481e0afd7a1_22 e
example : tests check_5481e0afd7a1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十八条（节选）　畜禽养殖场、养殖小区应当根据养殖规模和水污染防治需要，建设相应的水污染防治配套设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5481e0afd7a1_28 : Rule :=
  ⟨"畜禽养殖场、养殖小区", "本分句依上下文确定的适用主体", "", "根据养殖规模和水污染防治需要，建设相应的水污染防治配套设施", .duty⟩
theorem rule_5481e0afd7a1_28 (e : Evidence) :
    review check_5481e0afd7a1_28 e = outcome check_5481e0afd7a1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_28.context = .yes ∧ e.party check_5481e0afd7a1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_28.action = .yes ∧ qualification check_5481e0afd7a1_28 e = .yes :=
  review_iff check_5481e0afd7a1_28 e
example : tests check_5481e0afd7a1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十九条（节选）　畜禽养殖废水、农产品加工废水用于农田灌溉的，应当符合相应的水质标准，防止土壤、地下水和农产品污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5481e0afd7a1_29 : Rule :=
  ⟨"畜禽养殖废水、农产品加工废水用于农田灌溉的，", "本分句依上下文确定的适用主体", "", "符合相应的水质标准，防止土壤、地下水和农产品污染", .duty⟩
theorem rule_5481e0afd7a1_29 (e : Evidence) :
    review check_5481e0afd7a1_29 e = outcome check_5481e0afd7a1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_29.context = .yes ∧ e.party check_5481e0afd7a1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_29.action = .yes ∧ qualification check_5481e0afd7a1_29 e = .yes :=
  review_iff check_5481e0afd7a1_29 e
example : tests check_5481e0afd7a1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十二条（节选）　县级以上人民政府农业农村主管部门应当采取措施，指导农业生产者科学、合理施用化肥和农药，控制化肥和农药的过量使用，加强对生产、运输、销售、存贮农药和处置过期失效农药的管理，防止造成水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5481e0afd7a1_32 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "采取措施，指导农业生产者科学、合理施用化肥和农药，控制化肥和农药的过量使用，加强对生产、运输、销售、存贮农药和处置过期失效农药的管理，防止造成水污染", .duty⟩
theorem rule_5481e0afd7a1_32 (e : Evidence) :
    review check_5481e0afd7a1_32 e = outcome check_5481e0afd7a1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_32.context = .yes ∧ e.party check_5481e0afd7a1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_32.action = .yes ∧ qualification check_5481e0afd7a1_32 e = .yes :=
  review_iff check_5481e0afd7a1_32 e
example : tests check_5481e0afd7a1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十条（节选）　青少年应当学习和掌握必要的法律常识，自觉遵纪守法，提高预防违法犯罪、维护自身合法权益的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e83f645c482c_10 : Rule :=
  ⟨"青少年", "本分句依上下文确定的适用主体", "", "学习和掌握必要的法律常识，自觉遵纪守法，提高预防违法犯罪、维护自身合法权益的能力", .duty⟩
theorem rule_e83f645c482c_10 (e : Evidence) :
    review check_e83f645c482c_10 e = outcome check_e83f645c482c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83f645c482c_10.context = .yes ∧ e.party check_e83f645c482c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83f645c482c_10.action = .yes ∧ qualification check_e83f645c482c_10 e = .yes :=
  review_iff check_e83f645c482c_10 e
example : tests check_e83f645c482c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十条（节选）　青少年应当学习和掌握必要的法律常识，自觉遵纪守法，提高预防违法犯罪、维护自身合法权益的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66198c7e8493_10 : Rule :=
  ⟨"青少年", "本分句依上下文确定的适用主体", "", "学习和掌握必要的法律常识，自觉遵纪守法，提高预防违法犯罪、维护自身合法权益的能力", .duty⟩
theorem rule_66198c7e8493_10 (e : Evidence) :
    review check_66198c7e8493_10 e = outcome check_66198c7e8493_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_66198c7e8493_10.context = .yes ∧ e.party check_66198c7e8493_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66198c7e8493_10.action = .yes ∧ qualification check_66198c7e8493_10 e = .yes :=
  review_iff check_66198c7e8493_10 e
example : tests check_66198c7e8493_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十七条（节选）　卫星导航定位基准站的建设和运行维护单位应当建立数据安全保障制度，并遵守保密法律、行政法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ddb56b6a1aa_17 : Rule :=
  ⟨"卫星导航定位基准站的建设和运行维护单位", "卫星导航定位基准站的建设和运行维护单位", "", "建立数据安全保障制度，并遵守保密法律、行政法规的规定", .duty⟩
theorem rule_2ddb56b6a1aa_17 (e : Evidence) :
    review check_2ddb56b6a1aa_17 e = outcome check_2ddb56b6a1aa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_17.context = .yes ∧ e.party check_2ddb56b6a1aa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_17.action = .yes ∧ qualification check_2ddb56b6a1aa_17 e = .yes :=
  review_iff check_2ddb56b6a1aa_17 e
example : tests check_2ddb56b6a1aa_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十二条（节选）　测绘单位应当对其完成的测绘成果质量负责，向测绘成果质量监督机构无偿提供检验样品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ddb56b6a1aa_22 : Rule :=
  ⟨"测绘单位", "测绘单位", "", "对其完成的测绘成果质量负责，向测绘成果质量监督机构无偿提供检验样品", .duty⟩
theorem rule_2ddb56b6a1aa_22 (e : Evidence) :
    review check_2ddb56b6a1aa_22 e = outcome check_2ddb56b6a1aa_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_22.context = .yes ∧ e.party check_2ddb56b6a1aa_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_22.action = .yes ∧ qualification check_2ddb56b6a1aa_22 e = .yes :=
  review_iff check_2ddb56b6a1aa_22 e
example : tests check_2ddb56b6a1aa_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十四条（节选）　测绘成果属于国家秘密的，应当遵守保密法律、法规的有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ddb56b6a1aa_24 : Rule :=
  ⟨"测绘成果属于国家秘密的，", "本分句依上下文确定的适用主体", "", "遵守保密法律、法规的有关规定", .duty⟩
theorem rule_2ddb56b6a1aa_24 (e : Evidence) :
    review check_2ddb56b6a1aa_24 e = outcome check_2ddb56b6a1aa_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_24.context = .yes ∧ e.party check_2ddb56b6a1aa_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_24.action = .yes ∧ qualification check_2ddb56b6a1aa_24 e = .yes :=
  review_iff check_2ddb56b6a1aa_24 e
example : tests check_2ddb56b6a1aa_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十七条（节选）　清真食品生产、经营企业和个体工商户，使用动物源性及其衍生物原料应当符合国家食品安全标准和回族等少数民族清真饮食习惯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90ce0cc03161_17 : Rule :=
  ⟨"清真食品生产、经营企业和个体工商户，使用动物源性及其衍生物原料", "本分句依上下文确定的适用主体", "", "符合国家食品安全标准和回族等少数民族清真饮食习惯", .duty⟩
theorem rule_90ce0cc03161_17 (e : Evidence) :
    review check_90ce0cc03161_17 e = outcome check_90ce0cc03161_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ce0cc03161_17.context = .yes ∧ e.party check_90ce0cc03161_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ce0cc03161_17.action = .yes ∧ qualification check_90ce0cc03161_17 e = .yes :=
  review_iff check_90ce0cc03161_17 e
example : tests check_90ce0cc03161_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当依照国家和自治区有关规定，支持湿地保护科学技术、生物多样性、候鸟迁徙等方面的国际和国内合作与交流。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d54ad78be947_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "依照国家和自治区有关规定，支持湿地保护科学技术、生物多样性、候鸟迁徙等方面的国际和国内合作与交流", .duty⟩
theorem rule_d54ad78be947_8 (e : Evidence) :
    review check_d54ad78be947_8 e = outcome check_d54ad78be947_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_8.context = .yes ∧ e.party check_d54ad78be947_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_8.action = .yes ∧ qualification check_d54ad78be947_8 e = .yes :=
  review_iff check_d54ad78be947_8 e
example : tests check_d54ad78be947_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十三条（节选）　编制湿地保护规划应当与流域综合规划、防洪规划、水资源规划等相衔接，根据湿地资源分布情况、类型及特点、水资源、野生生物资源情况，科学合理规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d54ad78be947_13 : Rule :=
  ⟨"编制湿地保护规划", "编制湿地保护规划", "", "与流域综合规划、防洪规划、水资源规划等相衔接，根据湿地资源分布情况、类型及特点、水资源、野生生物资源情况，科学合理规划", .duty⟩
theorem rule_d54ad78be947_13 (e : Evidence) :
    review check_d54ad78be947_13 e = outcome check_d54ad78be947_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_13.context = .yes ∧ e.party check_d54ad78be947_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_13.action = .yes ∧ qualification check_d54ad78be947_13 e = .yes :=
  review_iff check_d54ad78be947_13 e
example : tests check_d54ad78be947_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五条（节选）　县级以上人民政府发展改革、公安、自然资源、交通运输、商务、应急管理、市场监管等部门和消防救援机构，应当在各自职责范围内负责有关燃气管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_5 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、自然资源、交通运输、商务、应急管理、市场监管等部门和消防救援机构，", "本分句依上下文确定的适用主体", "", "在各自职责范围内负责有关燃气管理工作", .duty⟩
theorem rule_31dd8a21a374_5 (e : Evidence) :
    review check_31dd8a21a374_5 e = outcome check_31dd8a21a374_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_5.context = .yes ∧ e.party check_31dd8a21a374_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_5.action = .yes ∧ qualification check_31dd8a21a374_5 e = .yes :=
  review_iff check_31dd8a21a374_5 e
example : tests check_31dd8a21a374_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十二条（节选）　发现安全事故隐患的，应当书面告知燃气用户及时整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_22 : Rule :=
  ⟨"发现安全事故隐患的，", "本分句依上下文确定的适用主体", "", "书面告知燃气用户及时整改", .duty⟩
theorem rule_31dd8a21a374_22 (e : Evidence) :
    review check_31dd8a21a374_22 e = outcome check_31dd8a21a374_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_22.context = .yes ∧ e.party check_31dd8a21a374_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_22.action = .yes ∧ qualification check_31dd8a21a374_22 e = .yes :=
  review_iff check_31dd8a21a374_22 e
example : tests check_31dd8a21a374_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十条（节选）　生产和销售的燃气燃烧器具、可燃气体报警装置、减压装置、切断装置、连接管等燃气相关产品，应当符合安全标准或者强制性产品认证要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_30 : Rule :=
  ⟨"生产和销售的燃气燃烧器具、可燃气体报警装置、减压装置、切断装置、连接管等燃气相关产品，", "本分句依上下文确定的适用主体", "", "符合安全标准或者强制性产品认证要求", .duty⟩
theorem rule_31dd8a21a374_30 (e : Evidence) :
    review check_31dd8a21a374_30 e = outcome check_31dd8a21a374_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_30.context = .yes ∧ e.party check_31dd8a21a374_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_30.action = .yes ∧ qualification check_31dd8a21a374_30 e = .yes :=
  review_iff check_31dd8a21a374_30 e
example : tests check_31dd8a21a374_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十四条（节选）　县级以上人民政府燃气管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_34 : Rule :=
  ⟨"县级以上人民政府燃气管理部门", "县级以上人民政府燃气管理部门", "", "会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .duty⟩
theorem rule_31dd8a21a374_34 (e : Evidence) :
    review check_31dd8a21a374_34 e = outcome check_31dd8a21a374_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_34.context = .yes ∧ e.party check_31dd8a21a374_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_34.action = .yes ∧ qualification check_31dd8a21a374_34 e = .yes :=
  review_iff check_31dd8a21a374_34 e
example : tests check_31dd8a21a374_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十八条（节选）　物业服务人应当为燃气经营企业开展燃气设施安全巡查提供便利，协助燃气经营企业做好物业管理区域内燃气设施的保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_38 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "为燃气经营企业开展燃气设施安全巡查提供便利，协助燃气经营企业做好物业管理区域内燃气设施的保护工作", .duty⟩
theorem rule_31dd8a21a374_38 (e : Evidence) :
    review check_31dd8a21a374_38 e = outcome check_31dd8a21a374_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_38.context = .yes ∧ e.party check_31dd8a21a374_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_38.action = .yes ∧ qualification check_31dd8a21a374_38 e = .yes :=
  review_iff check_31dd8a21a374_38 e
example : tests check_31dd8a21a374_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十条（节选）　燃气经营企业、餐饮等行业的生产经营单位，应当建立安全风险分级管控和隐患排查治理双重预防机制，健全风险防范化解机制，提高安全生产水平，确保安全生产。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_40 : Rule :=
  ⟨"燃气经营企业、餐饮等行业的生产经营单位，", "本分句依上下文确定的适用主体", "", "建立安全风险分级管控和隐患排查治理双重预防机制，健全风险防范化解机制，提高安全生产水平，确保安全生产", .duty⟩
theorem rule_31dd8a21a374_40 (e : Evidence) :
    review check_31dd8a21a374_40 e = outcome check_31dd8a21a374_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_40.context = .yes ∧ e.party check_31dd8a21a374_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_40.action = .yes ∧ qualification check_31dd8a21a374_40 e = .yes :=
  review_iff check_31dd8a21a374_40 e
example : tests check_31dd8a21a374_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十一条（节选）　燃气管理部门和其他负有燃气安全生产监管职责的部门，应当依法开展燃气安全监督检查和事故隐患排查整治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_41 : Rule :=
  ⟨"燃气管理部门和其他负有燃气安全生产监管职责的部门，", "本分句依上下文确定的适用主体", "依法", "开展燃气安全监督检查和事故隐患排查整治", .duty⟩
theorem rule_31dd8a21a374_41 (e : Evidence) :
    review check_31dd8a21a374_41 e = outcome check_31dd8a21a374_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_41.context = .yes ∧ e.party check_31dd8a21a374_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_41.action = .yes ∧ qualification check_31dd8a21a374_41 e = .yes :=
  review_iff check_31dd8a21a374_41 e
example : tests check_31dd8a21a374_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十四条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动燃气安全事故应急预案，组织抢险、抢修，并依法向事故发生地燃气管理、应急管理、公安机关、消防救援机构等有关部门和单位报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31dd8a21a374_44 : Rule :=
  ⟨"燃气安全事故发生后", "燃气经营企业", "立即", "启动燃气安全事故应急预案，组织抢险、抢修，并依法向事故发生地燃气管理、应急管理、公安机关、消防救援机构等有关部门和单位报告", .duty⟩
theorem rule_31dd8a21a374_44 (e : Evidence) :
    review check_31dd8a21a374_44 e = outcome check_31dd8a21a374_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_44.context = .yes ∧ e.party check_31dd8a21a374_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_44.action = .yes ∧ qualification check_31dd8a21a374_44 e = .yes :=
  review_iff check_31dd8a21a374_44 e
example : tests check_31dd8a21a374_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持政府主导、部门协作、社会动员、预防为主、群防群控、科学治理的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7927c0488fde_3 : Rule :=
  ⟨"爱国卫生工作", "爱国卫生工作", "", "以人民健康为中心，坚持政府主导、部门协作、社会动员、预防为主、群防群控、科学治理的原则", .duty⟩
theorem rule_7927c0488fde_3 (e : Evidence) :
    review check_7927c0488fde_3 e = outcome check_7927c0488fde_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_3.context = .yes ∧ e.party check_7927c0488fde_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_3.action = .yes ∧ qualification check_7927c0488fde_3 e = .yes :=
  review_iff check_7927c0488fde_3 e
example : tests check_7927c0488fde_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第六条（节选）　县级以上人民政府教育、公安、自然资源、住房城乡建设、交通运输、农业农村、商务、文化和旅游、市场监督管理等有关部门，应当按照职责分工做好爱国卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7927c0488fde_6 : Rule :=
  ⟨"县级以上人民政府教育、公安、自然资源、住房城乡建设、交通运输、农业农村、商务、文化和旅游、市场监督管理等有关部门，", "本分句依上下文确定的适用主体", "", "按照职责分工做好爱国卫生工作", .duty⟩
theorem rule_7927c0488fde_6 (e : Evidence) :
    review check_7927c0488fde_6 e = outcome check_7927c0488fde_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_6.context = .yes ∧ e.party check_7927c0488fde_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_6.action = .yes ∧ qualification check_7927c0488fde_6 e = .yes :=
  review_iff check_7927c0488fde_6 e
example : tests check_7927c0488fde_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十二条（节选）　县级以上人民政府卫生健康主管部门应当组织专业机构对病媒生物预防控制效果进行评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7927c0488fde_22 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "县级以上人民政府卫生健康主管部门", "", "组织专业机构对病媒生物预防控制效果进行评估", .duty⟩
theorem rule_7927c0488fde_22 (e : Evidence) :
    review check_7927c0488fde_22 e = outcome check_7927c0488fde_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_22.context = .yes ∧ e.party check_7927c0488fde_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_22.action = .yes ∧ qualification check_7927c0488fde_22 e = .yes :=
  review_iff check_7927c0488fde_22 e
example : tests check_7927c0488fde_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十三条（节选）　机关、团体、企事业单位和其他组织应当落实病媒生物预防控制制度，采取有效措施消除病媒生物及其孳生条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7927c0488fde_23 : Rule :=
  ⟨"机关、团体、企事业单位和其他组织", "机关、团体、企事业单位和其他组织", "", "落实病媒生物预防控制制度，采取有效措施消除病媒生物及其孳生条件", .duty⟩
theorem rule_7927c0488fde_23 (e : Evidence) :
    review check_7927c0488fde_23 e = outcome check_7927c0488fde_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_23.context = .yes ∧ e.party check_7927c0488fde_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_23.action = .yes ∧ qualification check_7927c0488fde_23 e = .yes :=
  review_iff check_7927c0488fde_23 e
example : tests check_7927c0488fde_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十条（节选）　制止无效的，物业服务企业、业主委员会应当及时报告有关行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_165598f092ac_30 : Rule :=
  ⟨"制止无效的", "物业服务企业、业主委员会", "及时", "报告有关行政主管部门", .duty⟩
theorem rule_165598f092ac_30 (e : Evidence) :
    review check_165598f092ac_30 e = outcome check_165598f092ac_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_30.context = .yes ∧ e.party check_165598f092ac_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_30.action = .yes ∧ qualification check_165598f092ac_30 e = .yes :=
  review_iff check_165598f092ac_30 e
example : tests check_165598f092ac_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十九条（节选）　县级以上人民政府应当统筹各类生态保护与修复资金，实施生物多样性维护、天然林保护、防沙治沙、水土流失、盐渍化综合治理等保护与修复工程，改善和提升生态保护红线生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3316b2921b1_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "统筹各类生态保护与修复资金，实施生物多样性维护、天然林保护、防沙治沙、水土流失、盐渍化综合治理等保护与修复工程，改善和提升生态保护红线生态功能", .duty⟩
theorem rule_b3316b2921b1_19 (e : Evidence) :
    review check_b3316b2921b1_19 e = outcome check_b3316b2921b1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3316b2921b1_19.context = .yes ∧ e.party check_b3316b2921b1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3316b2921b1_19.action = .yes ∧ qualification check_b3316b2921b1_19 e = .yes :=
  review_iff check_b3316b2921b1_19 e
example : tests check_b3316b2921b1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十八条（节选）　自治区应当依法严格保护野生动物、植物及水生生物，保护生物的多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9caedf8acae3_28 : Rule :=
  ⟨"自治区", "本分句依上下文确定的适用主体", "依法", "严格保护野生动物、植物及水生生物，保护生物的多样性", .duty⟩
theorem rule_9caedf8acae3_28 (e : Evidence) :
    review check_9caedf8acae3_28 e = outcome check_9caedf8acae3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_28.context = .yes ∧ e.party check_9caedf8acae3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_28.action = .yes ∧ qualification check_9caedf8acae3_28 e = .yes :=
  review_iff check_9caedf8acae3_28 e
example : tests check_9caedf8acae3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十六条（节选）　县级以上人民政府应当划定畜禽禁养区域和限养区域，加强畜禽养殖污染防治工作，推广生态环保养殖、畜禽养殖废弃物综合利用和无害化处理等技术，防止畜禽养殖废弃物、污水对环境造成污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9caedf8acae3_36 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "划定畜禽禁养区域和限养区域，加强畜禽养殖污染防治工作，推广生态环保养殖、畜禽养殖废弃物综合利用和无害化处理等技术，防止畜禽养殖废弃物、污水对环境造成污染", .duty⟩
theorem rule_9caedf8acae3_36 (e : Evidence) :
    review check_9caedf8acae3_36 e = outcome check_9caedf8acae3_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_36.context = .yes ∧ e.party check_9caedf8acae3_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_36.action = .yes ∧ qualification check_9caedf8acae3_36 e = .yes :=
  review_iff check_9caedf8acae3_36 e
example : tests check_9caedf8acae3_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十二条（节选）　其他集中式供水单位可以委托具有资质的水质检验机构进行水质检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_12 : Rule :=
  ⟨"其他集中式供水单位", "其他集中式供水单位", "", "委托具有资质的水质检验机构进行水质检测", .choice⟩
theorem rule_ab2880f1a728_12 (e : Evidence) :
    review check_ab2880f1a728_12 e = outcome check_ab2880f1a728_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_12.context = .yes ∧ e.party check_ab2880f1a728_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_12.action = .yes ∧ qualification check_ab2880f1a728_12 e = .yes :=
  review_iff check_ab2880f1a728_12 e
example : tests check_ab2880f1a728_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十七条（节选）　供水单位、涉水产品生产企业应当组织本单位直接从事供水、管水及水质处理器（材料）生产的人员，每年进行一次健康检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_17 : Rule :=
  ⟨"供水单位、涉水产品生产企业", "供水单位、涉水产品生产企业", "", "组织本单位直接从事供水、管水及水质处理器（材料）生产的人员，每年进行一次健康检查", .duty⟩
theorem rule_ab2880f1a728_17 (e : Evidence) :
    review check_ab2880f1a728_17 e = outcome check_ab2880f1a728_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_17.context = .yes ∧ e.party check_ab2880f1a728_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_17.action = .yes ∧ qualification check_ab2880f1a728_17 e = .yes :=
  review_iff check_ab2880f1a728_17 e
example : tests check_ab2880f1a728_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十条（节选）　涉水产品生产企业应当按照卫生安全标准、规范生产涉水产品，开展产品自检或者委托检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_20 : Rule :=
  ⟨"涉水产品生产企业", "涉水产品生产企业", "", "按照卫生安全标准、规范生产涉水产品，开展产品自检或者委托检测", .duty⟩
theorem rule_ab2880f1a728_20 (e : Evidence) :
    review check_ab2880f1a728_20 e = outcome check_ab2880f1a728_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_20.context = .yes ∧ e.party check_ab2880f1a728_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_20.action = .yes ∧ qualification check_ab2880f1a728_20 e = .yes :=
  review_iff check_ab2880f1a728_20 e
example : tests check_ab2880f1a728_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十三条（节选）　涉水产品存在卫生安全隐患，可能对生活饮用水水质造成影响的，生产企业应当及时向社会公布有关信息，通知销售者停止销售，告知使用者停止使用，主动召回或者更换存在卫生安全隐患的产品，并及时向卫生健康主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_23 : Rule :=
  ⟨"涉水产品存在卫生安全隐患，可能对生活饮用水水质造成影响的", "生产企业", "及时", "向社会公布有关信息，通知销售者停止销售，告知使用者停止使用，主动召回或者更换存在卫生安全隐患的产品，并及时向卫生健康主管部门报告", .duty⟩
theorem rule_ab2880f1a728_23 (e : Evidence) :
    review check_ab2880f1a728_23 e = outcome check_ab2880f1a728_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_23.context = .yes ∧ e.party check_ab2880f1a728_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_23.action = .yes ∧ qualification check_ab2880f1a728_23 e = .yes :=
  review_iff check_ab2880f1a728_23 e
example : tests check_ab2880f1a728_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十六条（节选）　发生生活饮用水污染事件，供水单位、管道直饮水和现制现售饮用水经营者应当立即采取应急措施，防止事态扩大，并及时向所在地卫生健康主管部门和其他有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_26 : Rule :=
  ⟨"发生生活饮用水污染事件", "供水单位、管道直饮水和现制现售饮用水经营者", "立即", "采取应急措施，防止事态扩大，并及时向所在地卫生健康主管部门和其他有关部门报告", .duty⟩
theorem rule_ab2880f1a728_26 (e : Evidence) :
    review check_ab2880f1a728_26 e = outcome check_ab2880f1a728_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_26.context = .yes ∧ e.party check_ab2880f1a728_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_26.action = .yes ∧ qualification check_ab2880f1a728_26 e = .yes :=
  review_iff check_ab2880f1a728_26 e
example : tests check_ab2880f1a728_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十八条（节选）　卫生健康主管部门应当会同有关部门，对生活饮用水污染对人体健康造成的影响，进行应急检测和调查评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_28 : Rule :=
  ⟨"卫生健康主管部门", "卫生健康主管部门", "", "会同有关部门，对生活饮用水污染对人体健康造成的影响，进行应急检测和调查评估", .duty⟩
theorem rule_ab2880f1a728_28 (e : Evidence) :
    review check_ab2880f1a728_28 e = outcome check_ab2880f1a728_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_28.context = .yes ∧ e.party check_ab2880f1a728_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_28.action = .yes ∧ qualification check_ab2880f1a728_28 e = .yes :=
  review_iff check_ab2880f1a728_28 e
example : tests check_ab2880f1a728_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十三条（节选）　卫生健康、生态环境、城市供水、水行政等主管部门，应当加强执法协调，依法查处涉及生活饮用水卫生安全的违法行为，通报与生活饮用水卫生监督监测相关的执法信息和数据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2880f1a728_33 : Rule :=
  ⟨"卫生健康、生态环境、城市供水、水行政等主管部门，", "本分句依上下文确定的适用主体", "", "加强执法协调，依法查处涉及生活饮用水卫生安全的违法行为，通报与生活饮用水卫生监督监测相关的执法信息和数据", .duty⟩
theorem rule_ab2880f1a728_33 (e : Evidence) :
    review check_ab2880f1a728_33 e = outcome check_ab2880f1a728_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_33.context = .yes ∧ e.party check_ab2880f1a728_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_33.action = .yes ∧ qualification check_ab2880f1a728_33 e = .yes :=
  review_iff check_ab2880f1a728_33 e
example : tests check_ab2880f1a728_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十条（节选）　眼角膜获取后，眼库工作人员应当对捐献者遗容进行符合伦理原则的医学修复，并参与缅怀和慰问工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5bb3bfddc0f_10 : Rule :=
  ⟨"眼角膜获取后", "眼库工作人员", "", "对捐献者遗容进行符合伦理原则的医学修复，并参与缅怀和慰问工作", .duty⟩
theorem rule_e5bb3bfddc0f_10 (e : Evidence) :
    review check_e5bb3bfddc0f_10 e = outcome check_e5bb3bfddc0f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_10.context = .yes ∧ e.party check_e5bb3bfddc0f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_10.action = .yes ∧ qualification check_e5bb3bfddc0f_10 e = .yes :=
  review_iff check_e5bb3bfddc0f_10 e
example : tests check_e5bb3bfddc0f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十二条（节选）　经自治区人民政府卫生健康主管部门备案开展同种异体眼角膜移植手术的医疗机构应当将本机构等待者的相关信息全部录入眼角膜分配系统，建立等待名单并按照规定及时更新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5bb3bfddc0f_12 : Rule :=
  ⟨"经自治区人民政府卫生健康主管部门备案开展同种异体眼角膜移植手术的医疗机构", "经自治区人民政府卫生健康主管部门备案开展同种异体眼角膜移植手术的医疗机构", "", "将本机构等待者的相关信息全部录入眼角膜分配系统，建立等待名单并按照规定及时更新", .duty⟩
theorem rule_e5bb3bfddc0f_12 (e : Evidence) :
    review check_e5bb3bfddc0f_12 e = outcome check_e5bb3bfddc0f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_12.context = .yes ∧ e.party check_e5bb3bfddc0f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_12.action = .yes ∧ qualification check_e5bb3bfddc0f_12 e = .yes :=
  review_iff check_e5bb3bfddc0f_12 e
example : tests check_e5bb3bfddc0f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十五条（节选）　自治区红十字会可以依法设立人体器官（组织）捐献救助基金，对已经捐献眼角膜的困难家庭予以救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5bb3bfddc0f_15 : Rule :=
  ⟨"自治区红十字会", "本分句依上下文确定的适用主体", "依法", "设立人体器官（组织）捐献救助基金，对已经捐献眼角膜的困难家庭予以救助", .choice⟩
theorem rule_e5bb3bfddc0f_15 (e : Evidence) :
    review check_e5bb3bfddc0f_15 e = outcome check_e5bb3bfddc0f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_15.context = .yes ∧ e.party check_e5bb3bfddc0f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_15.action = .yes ∧ qualification check_e5bb3bfddc0f_15 e = .yes :=
  review_iff check_e5bb3bfddc0f_15 e
example : tests check_e5bb3bfddc0f_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十条（节选）　采矿权人在开采主要矿种的同时，对具有工业价值的共生和伴生矿产应当综合开采、综合利用，防止浪费；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3bf56cf6a9a_20 : Rule :=
  ⟨"采矿权人在开采主要矿种的同时，对具有工业价值的共生和伴生矿产", "本分句依上下文确定的适用主体", "", "综合开采、综合利用，防止浪费", .duty⟩
theorem rule_c3bf56cf6a9a_20 (e : Evidence) :
    review check_c3bf56cf6a9a_20 e = outcome check_c3bf56cf6a9a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3bf56cf6a9a_20.context = .yes ∧ e.party check_c3bf56cf6a9a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3bf56cf6a9a_20.action = .yes ∧ qualification check_c3bf56cf6a9a_20 e = .yes :=
  review_iff check_c3bf56cf6a9a_20 e
example : tests check_c3bf56cf6a9a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十八条（节选）　在勘查、开采矿产资源过程中，发现重要地质遗迹、古生物化石和文物的，必须采取保护措施，并及时报告县级以上人民政府自然资源主管部门和有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3bf56cf6a9a_28 : Rule :=
  ⟨"在勘查、开采矿产资源过程中，发现重要地质遗迹、古生物化石和文物的，", "本分句依上下文确定的适用主体", "", "采取保护措施，并及时报告县级以上人民政府自然资源主管部门和有关部门", .duty⟩
theorem rule_c3bf56cf6a9a_28 (e : Evidence) :
    review check_c3bf56cf6a9a_28 e = outcome check_c3bf56cf6a9a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3bf56cf6a9a_28.context = .yes ∧ e.party check_c3bf56cf6a9a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3bf56cf6a9a_28.action = .yes ∧ qualification check_c3bf56cf6a9a_28 e = .yes :=
  review_iff check_c3bf56cf6a9a_28 e
example : tests check_c3bf56cf6a9a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十八条（节选）　县级以上人民政府应当将社会科学普及场馆、设施建设纳入城乡建设规划和基本建设计划，充分利用科技、教育、文化等设施开展社会科学普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f8f937f020a_18 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将社会科学普及场馆、设施建设纳入城乡建设规划和基本建设计划，充分利用科技、教育、文化等设施开展社会科学普及活动", .duty⟩
theorem rule_5f8f937f020a_18 (e : Evidence) :
    review check_5f8f937f020a_18 e = outcome check_5f8f937f020a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f8f937f020a_18.context = .yes ∧ e.party check_5f8f937f020a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f8f937f020a_18.action = .yes ∧ qualification check_5f8f937f020a_18 e = .yes :=
  review_iff check_5f8f937f020a_18 e
example : tests check_5f8f937f020a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十五条（节选）　海关、民航、铁路、交通运输等主管部门应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031f7a523a6c_15 : Rule :=
  ⟨"海关、民航、铁路、交通运输等主管部门", "海关、民航、铁路、交通运输等主管部门", "", "予以配合", .duty⟩
theorem rule_031f7a523a6c_15 (e : Evidence) :
    review check_031f7a523a6c_15 e = outcome check_031f7a523a6c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_15.context = .yes ∧ e.party check_031f7a523a6c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_15.action = .yes ∧ qualification check_031f7a523a6c_15 e = .yes :=
  review_iff check_031f7a523a6c_15 e
example : tests check_031f7a523a6c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十六条（节选）　邮政、快递、物流企业对寄递货物的相关单据及验视、登记的记录应当留存一年以上备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031f7a523a6c_16 : Rule :=
  ⟨"邮政、快递、物流企业对寄递货物的相关单据及验视、登记的记录", "邮政、快递、物流企业对寄递货物的相关单据及验视、登记的记录", "", "留存一年以上备查", .duty⟩
theorem rule_031f7a523a6c_16 (e : Evidence) :
    review check_031f7a523a6c_16 e = outcome check_031f7a523a6c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_16.context = .yes ∧ e.party check_031f7a523a6c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_16.action = .yes ∧ qualification check_031f7a523a6c_16 e = .yes :=
  review_iff check_031f7a523a6c_16 e
example : tests check_031f7a523a6c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十七条（节选）　网络运营者应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031f7a523a6c_17 : Rule :=
  ⟨"网络运营者", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_031f7a523a6c_17 (e : Evidence) :
    review check_031f7a523a6c_17 e = outcome check_031f7a523a6c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_17.context = .yes ∧ e.party check_031f7a523a6c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_17.action = .yes ∧ qualification check_031f7a523a6c_17 e = .yes :=
  review_iff check_031f7a523a6c_17 e
example : tests check_031f7a523a6c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处和相关主管部门应当为社区康复人员提供必要的心理治疗、行为矫治以及职业技能培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031f7a523a6c_33 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和相关主管部门", "乡（镇）人民政府、街道办事处和相关主管部门", "", "为社区康复人员提供必要的心理治疗、行为矫治以及职业技能培训", .duty⟩
theorem rule_031f7a523a6c_33 (e : Evidence) :
    review check_031f7a523a6c_33 e = outcome check_031f7a523a6c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_33.context = .yes ∧ e.party check_031f7a523a6c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_33.action = .yes ∧ qualification check_031f7a523a6c_33 e = .yes :=
  review_iff check_031f7a523a6c_33 e
example : tests check_031f7a523a6c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十六条（节选）　科协应当发挥科学技术普及（以下简称科普）主力军作用，协同有关部门，开展以弘扬科学精神、宣传科学思想、传播科学方法、普及科学知识为主要内容的经常性、群众性、社会性的科普活动，反对封建迷信和伪科学，提高全区各族人民的科学文化素质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae48ca3e0447_16 : Rule :=
  ⟨"科协", "本分句依上下文确定的适用主体", "", "发挥科学技术普及（以下简称科普）主力军作用，协同有关部门，开展以弘扬科学精神、宣传科学思想、传播科学方法、普及科学知识为主要内容的经常性、群众性、社会性的科普活动，反对封建迷信和伪科学，提高全区各族人民的科学文化素质", .duty⟩
theorem rule_ae48ca3e0447_16 (e : Evidence) :
    review check_ae48ca3e0447_16 e = outcome check_ae48ca3e0447_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae48ca3e0447_16.context = .yes ∧ e.party check_ae48ca3e0447_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae48ca3e0447_16.action = .yes ∧ qualification check_ae48ca3e0447_16 e = .yes :=
  review_iff check_ae48ca3e0447_16 e
example : tests check_ae48ca3e0447_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十条（节选）　学前教育机构应当开展幼儿科学启蒙教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01dabb1abfae_20 : Rule :=
  ⟨"学前教育机构", "学前教育机构", "", "开展幼儿科学启蒙教育", .duty⟩
theorem rule_01dabb1abfae_20 (e : Evidence) :
    review check_01dabb1abfae_20 e = outcome check_01dabb1abfae_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_20.context = .yes ∧ e.party check_01dabb1abfae_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_20.action = .yes ∧ qualification check_01dabb1abfae_20 e = .yes :=
  review_iff check_01dabb1abfae_20 e
example : tests check_01dabb1abfae_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十一条（节选）　开放大学、老年大学、老年科技大学、养老服务机构、社区学院等应当普及卫生健康、网络通信、智能技术、应急安全、反电信网络诈骗等知识技能，提升老年人、残疾人等群体信息获取、识别和应用等能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01dabb1abfae_21 : Rule :=
  ⟨"开放大学、老年大学、老年科技大学、养老服务机构、社区学院等", "本分句依上下文确定的适用主体", "", "普及卫生健康、网络通信、智能技术、应急安全、反电信网络诈骗等知识技能，提升老年人、残疾人等群体信息获取、识别和应用等能力", .duty⟩
theorem rule_01dabb1abfae_21 (e : Evidence) :
    review check_01dabb1abfae_21 e = outcome check_01dabb1abfae_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_21.context = .yes ∧ e.party check_01dabb1abfae_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_21.action = .yes ∧ qualification check_01dabb1abfae_21 e = .yes :=
  review_iff check_01dabb1abfae_21 e
example : tests check_01dabb1abfae_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十三条（节选）　科技企业应当把科普作为履行社会责任的重要内容，结合科技创新和职工技能培训开展科普活动，围绕自治区优势特色产业等向公众展示高新技术产品和成果，普及相关领域科技知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01dabb1abfae_23 : Rule :=
  ⟨"科技企业", "科技企业", "", "把科普作为履行社会责任的重要内容，结合科技创新和职工技能培训开展科普活动，围绕自治区优势特色产业等向公众展示高新技术产品和成果，普及相关领域科技知识", .duty⟩
theorem rule_01dabb1abfae_23 (e : Evidence) :
    review check_01dabb1abfae_23 e = outcome check_01dabb1abfae_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_23.context = .yes ∧ e.party check_01dabb1abfae_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_23.action = .yes ∧ qualification check_01dabb1abfae_23 e = .yes :=
  review_iff check_01dabb1abfae_23 e
example : tests check_01dabb1abfae_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十四条（节选）　医疗卫生机构应当普及卫生健康科学知识，在公共场所定期免费开展健康咨询、疾病筛查、康复指导以及心理咨询等服务，在诊疗过程中给予患者科学解释和指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01dabb1abfae_24 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "普及卫生健康科学知识，在公共场所定期免费开展健康咨询、疾病筛查、康复指导以及心理咨询等服务，在诊疗过程中给予患者科学解释和指导", .duty⟩
theorem rule_01dabb1abfae_24 (e : Evidence) :
    review check_01dabb1abfae_24 e = outcome check_01dabb1abfae_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_24.context = .yes ∧ e.party check_01dabb1abfae_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_24.action = .yes ∧ qualification check_01dabb1abfae_24 e = .yes :=
  review_iff check_01dabb1abfae_24 e
example : tests check_01dabb1abfae_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十条（节选）　履行国有资产出资人职责部门应当将创新投入、创新能力建设、创新成效等情况纳入对国有企业及负责人的考核范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_898d4aa30c8c_30 : Rule :=
  ⟨"履行国有资产出资人职责部门", "履行国有资产出资人职责部门", "", "将创新投入、创新能力建设、创新成效等情况纳入对国有企业及负责人的考核范围", .duty⟩
theorem rule_898d4aa30c8c_30 (e : Evidence) :
    review check_898d4aa30c8c_30 e = outcome check_898d4aa30c8c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_898d4aa30c8c_30.context = .yes ∧ e.party check_898d4aa30c8c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898d4aa30c8c_30.action = .yes ∧ qualification check_898d4aa30c8c_30 e = .yes :=
  review_iff check_898d4aa30c8c_30 e
example : tests check_898d4aa30c8c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十一条（节选）　各级人民政府应当加强科学技术保密能力建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_898d4aa30c8c_61 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强科学技术保密能力建设", .duty⟩
theorem rule_898d4aa30c8c_61 (e : Evidence) :
    review check_898d4aa30c8c_61 e = outcome check_898d4aa30c8c_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_898d4aa30c8c_61.context = .yes ∧ e.party check_898d4aa30c8c_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898d4aa30c8c_61.action = .yes ∧ qualification check_898d4aa30c8c_61 e = .yes :=
  review_iff check_898d4aa30c8c_61 e
example : tests check_898d4aa30c8c_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十一条（节选）　县级以上人民政府及其设立的突发事件应急指挥机构发布的有关突发事件的决定、命令、措施，应当及时报本级人民代表大会常务委员会备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_11 : Rule :=
  ⟨"县级以上人民政府及其设立的突发事件应急指挥机构发布的有关突发事件的决定、命令、措施，", "本分句依上下文确定的适用主体", "及时", "报本级人民代表大会常务委员会备案", .duty⟩
theorem rule_92ca26063da8_11 (e : Evidence) :
    review check_92ca26063da8_11 e = outcome check_92ca26063da8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_11.context = .yes ∧ e.party check_92ca26063da8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_11.action = .yes ∧ qualification check_92ca26063da8_11 e = .yes :=
  review_iff check_92ca26063da8_11 e
example : tests check_92ca26063da8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十二条（节选）　重大活动主办或者承办机构，危险区域、危险源的管理者，公共交通、公共场所和其他人员密集场所的管理者或者经营者，应当制定具体的安全保障应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_12 : Rule :=
  ⟨"重大活动主办或者承办机构，危险区域、危险源的管理者，公共交通、公共场所和其他人员密集场所的管理者或者经营者，", "本分句依上下文确定的适用主体", "", "制定具体的安全保障应急预案", .duty⟩
theorem rule_92ca26063da8_12 (e : Evidence) :
    review check_92ca26063da8_12 e = outcome check_92ca26063da8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_12.context = .yes ∧ e.party check_92ca26063da8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_12.action = .yes ∧ qualification check_92ca26063da8_12 e = .yes :=
  review_iff check_92ca26063da8_12 e
example : tests check_92ca26063da8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十四条（节选）　县级以上人民政府及其有关部门在作出行政决策、审批重大建设项目和组织重大活动前，应当对可能引发的突发事件进行社会风险评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门在作出行政决策、审批重大建设项目和组织重大活动前，", "本分句依上下文确定的适用主体", "", "对可能引发的突发事件进行社会风险评估", .duty⟩
theorem rule_92ca26063da8_14 (e : Evidence) :
    review check_92ca26063da8_14 e = outcome check_92ca26063da8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_14.context = .yes ∧ e.party check_92ca26063da8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_14.action = .yes ∧ qualification check_92ca26063da8_14 e = .yes :=
  review_iff check_92ca26063da8_14 e
example : tests check_92ca26063da8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十五条（节选）　县级以上人民政府及其直接涉及公共安全管理的部门、专业监测机构、直接涉及公共安全的企业事业单位，应当实行24小时应急值班制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_15 : Rule :=
  ⟨"县级以上人民政府及其直接涉及公共安全管理的部门、专业监测机构、直接涉及公共安全的企业事业单位，", "本分句依上下文确定的适用主体", "", "实行24小时应急值班制度", .duty⟩
theorem rule_92ca26063da8_15 (e : Evidence) :
    review check_92ca26063da8_15 e = outcome check_92ca26063da8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_15.context = .yes ∧ e.party check_92ca26063da8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_15.action = .yes ∧ qualification check_92ca26063da8_15 e = .yes :=
  review_iff check_92ca26063da8_15 e
example : tests check_92ca26063da8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十六条（节选）　公民、法人或者其他组织获悉突发事件信息后，应当立即向当地人民政府或者有关主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_26 : Rule :=
  ⟨"公民、法人或者其他组织获悉突发事件信息后，", "本分句依上下文确定的适用主体", "立即", "向当地人民政府或者有关主管部门报告", .duty⟩
theorem rule_92ca26063da8_26 (e : Evidence) :
    review check_92ca26063da8_26 e = outcome check_92ca26063da8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_26.context = .yes ∧ e.party check_92ca26063da8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_26.action = .yes ∧ qualification check_92ca26063da8_26 e = .yes :=
  review_iff check_92ca26063da8_26 e
example : tests check_92ca26063da8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十八条（节选）　新闻媒体应当真实、客观、准确报道突发事件的信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_28 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "真实、客观、准确报道突发事件的信息", .duty⟩
theorem rule_92ca26063da8_28 (e : Evidence) :
    review check_92ca26063da8_28 e = outcome check_92ca26063da8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_28.context = .yes ∧ e.party check_92ca26063da8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_28.action = .yes ∧ qualification check_92ca26063da8_28 e = .yes :=
  review_iff check_92ca26063da8_28 e
example : tests check_92ca26063da8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十一条（节选）　机关、企业事业单位、社会团体、公民接到预警信息后，应当采取有效措施做好防御工作，避免、减轻突发事件造成或者可能造成的损害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_31 : Rule :=
  ⟨"机关、企业事业单位、社会团体、公民接到预警信息后，", "本分句依上下文确定的适用主体", "", "采取有效措施做好防御工作，避免、减轻突发事件造成或者可能造成的损害", .duty⟩
theorem rule_92ca26063da8_31 (e : Evidence) :
    review check_92ca26063da8_31 e = outcome check_92ca26063da8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_31.context = .yes ∧ e.party check_92ca26063da8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_31.action = .yes ∧ qualification check_92ca26063da8_31 e = .yes :=
  review_iff check_92ca26063da8_31 e
example : tests check_92ca26063da8_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十八条（节选）　自治区人民政府及其有关部门对受突发事件影响较大的地区，可以依法给予税费减免、贷款贴息、财政转移支付等方面的支持。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ca26063da8_38 : Rule :=
  ⟨"自治区人民政府及其有关部门对受突发事件影响较大的地区，", "本分句依上下文确定的适用主体", "依法", "给予税费减免、贷款贴息、财政转移支付等方面的支持", .choice⟩
theorem rule_92ca26063da8_38 (e : Evidence) :
    review check_92ca26063da8_38 e = outcome check_92ca26063da8_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_38.context = .yes ∧ e.party check_92ca26063da8_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_38.action = .yes ∧ qualification check_92ca26063da8_38 e = .yes :=
  review_iff check_92ca26063da8_38 e
example : tests check_92ca26063da8_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第九条（节选）　县级以上人民政府卫生健康部门应当会同有关部门和工会、妇女联合会、残疾人联合会等团体，强化对抑郁症、焦虑症等常见精神障碍的早期发现和干预；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_375cf2a653a3_9 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "县级以上人民政府卫生健康部门", "", "会同有关部门和工会、妇女联合会、残疾人联合会等团体，强化对抑郁症、焦虑症等常见精神障碍的早期发现和干预", .duty⟩
theorem rule_375cf2a653a3_9 (e : Evidence) :
    review check_375cf2a653a3_9 e = outcome check_375cf2a653a3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_9.context = .yes ∧ e.party check_375cf2a653a3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_9.action = .yes ∧ qualification check_375cf2a653a3_9 e = .yes :=
  review_iff check_375cf2a653a3_9 e
example : tests check_375cf2a653a3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十八条（节选）　医疗机构不得因就诊者是精神障碍患者，推诿或者拒绝为其治疗属于本医疗机构诊疗范围的其他疾病。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_375cf2a653a3_18 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "因就诊者是精神障碍患者，推诿或者拒绝为其治疗属于本医疗机构诊疗范围的其他疾病", .ban⟩
theorem rule_375cf2a653a3_18 (e : Evidence) :
    review check_375cf2a653a3_18 e = outcome check_375cf2a653a3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_18.context = .yes ∧ e.party check_375cf2a653a3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_18.action = .yes ∧ qualification check_375cf2a653a3_18 e = .yes :=
  review_iff check_375cf2a653a3_18 e
example : tests check_375cf2a653a3_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十条（节选）　精神障碍患者符合出院标准的，精神卫生医疗机构应当通知患者及其监护人及时办理出院手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_375cf2a653a3_20 : Rule :=
  ⟨"精神障碍患者符合出院标准的", "精神卫生医疗机构", "", "通知患者及其监护人及时办理出院手续", .duty⟩
theorem rule_375cf2a653a3_20 (e : Evidence) :
    review check_375cf2a653a3_20 e = outcome check_375cf2a653a3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_20.context = .yes ∧ e.party check_375cf2a653a3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_20.action = .yes ∧ qualification check_375cf2a653a3_20 e = .yes :=
  review_iff check_375cf2a653a3_20 e
example : tests check_375cf2a653a3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十一条（节选）　结核病防治机构应当对确诊的结核病病人提供合格的抗结核病物；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e395d601de4_21 : Rule :=
  ⟨"结核病防治机构", "结核病防治机构", "", "对确诊的结核病病人提供合格的抗结核病物", .duty⟩
theorem rule_2e395d601de4_21 (e : Evidence) :
    review check_2e395d601de4_21 e = outcome check_2e395d601de4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e395d601de4_21.context = .yes ∧ e.party check_2e395d601de4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e395d601de4_21.action = .yes ∧ qualification check_2e395d601de4_21 e = .yes :=
  review_iff check_2e395d601de4_21 e
example : tests check_2e395d601de4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十四条（节选）　医疗保健机构对确诊为新发肺外结核病病人，应当于一周内向所在地的市、县（市辖区）结核病防治机构报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e395d601de4_24 : Rule :=
  ⟨"医疗保健机构对确诊为新发肺外结核病病人，", "本分句依上下文确定的适用主体", "", "于一周内向所在地的市、县（市辖区）结核病防治机构报告", .duty⟩
theorem rule_2e395d601de4_24 (e : Evidence) :
    review check_2e395d601de4_24 e = outcome check_2e395d601de4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e395d601de4_24.context = .yes ∧ e.party check_2e395d601de4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e395d601de4_24.action = .yes ∧ qualification check_2e395d601de4_24 e = .yes :=
  review_iff check_2e395d601de4_24 e
example : tests check_2e395d601de4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十七条（节选）　结核病防治机构应当按照国家规定，逐级上报结核病统计报表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e395d601de4_27 : Rule :=
  ⟨"结核病防治机构", "结核病防治机构", "", "按照国家规定，逐级上报结核病统计报表", .duty⟩
theorem rule_2e395d601de4_27 (e : Evidence) :
    review check_2e395d601de4_27 e = outcome check_2e395d601de4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e395d601de4_27.context = .yes ∧ e.party check_2e395d601de4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e395d601de4_27.action = .yes ∧ qualification check_2e395d601de4_27 e = .yes :=
  review_iff check_2e395d601de4_27 e
example : tests check_2e395d601de4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十九条（节选）　统计部门、统计机构及其统计人员应当严格执行国家保密法及有关统计资料保密管理规定，加强对统计资料保密管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08ed4e88bc27_19 : Rule :=
  ⟨"统计部门、统计机构及其统计人员", "统计部门、统计机构及其统计人员", "", "严格执行国家保密法及有关统计资料保密管理规定，加强对统计资料保密管理", .duty⟩
theorem rule_08ed4e88bc27_19 (e : Evidence) :
    review check_08ed4e88bc27_19 e = outcome check_08ed4e88bc27_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_08ed4e88bc27_19.context = .yes ∧ e.party check_08ed4e88bc27_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08ed4e88bc27_19.action = .yes ∧ qualification check_08ed4e88bc27_19 e = .yes :=
  review_iff check_08ed4e88bc27_19 e
example : tests check_08ed4e88bc27_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十三条（节选）　对经济困难的老年人，赡养人应当承担照料、医疗和护理费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a8c87355fcf_13 : Rule :=
  ⟨"对经济困难的老年人，赡养人", "本分句依上下文确定的适用主体", "", "承担照料、医疗和护理费用", .duty⟩
theorem rule_3a8c87355fcf_13 (e : Evidence) :
    review check_3a8c87355fcf_13 e = outcome check_3a8c87355fcf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_13.context = .yes ∧ e.party check_3a8c87355fcf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_13.action = .yes ∧ qualification check_3a8c87355fcf_13 e = .yes :=
  review_iff check_3a8c87355fcf_13 e
example : tests check_3a8c87355fcf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十八条（节选）　县级以上人民政府办理以本级人民政府工作部门为被申请人的行政复议案件，应当将发生法律效力的行政复议决定书、意见书在十五日内抄告被申请人的上一级主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df8f935d28cb_48 : Rule :=
  ⟨"县级以上人民政府办理以本级人民政府工作部门为被申请人的行政复议案件，", "本分句依上下文确定的适用主体", "", "将发生法律效力的行政复议决定书、意见书在十五日内抄告被申请人的上一级主管部门", .duty⟩
theorem rule_df8f935d28cb_48 (e : Evidence) :
    review check_df8f935d28cb_48 e = outcome check_df8f935d28cb_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_df8f935d28cb_48.context = .yes ∧ e.party check_df8f935d28cb_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df8f935d28cb_48.action = .yes ∧ qualification check_df8f935d28cb_48 e = .yes :=
  review_iff check_df8f935d28cb_48 e
example : tests check_df8f935d28cb_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第九条（节选）　见义勇为人员的申请确认、推荐应当自行为发生之日起两年内提出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d13b2347e786_9 : Rule :=
  ⟨"见义勇为人员的申请确认、推荐", "本分句依上下文确定的适用主体", "", "自行为发生之日起两年内提出", .duty⟩
theorem rule_d13b2347e786_9 (e : Evidence) :
    review check_d13b2347e786_9 e = outcome check_d13b2347e786_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d13b2347e786_9.context = .yes ∧ e.party check_d13b2347e786_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d13b2347e786_9.action = .yes ∧ qualification check_d13b2347e786_9 e = .yes :=
  review_iff check_d13b2347e786_9 e
example : tests check_d13b2347e786_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十九条（节选）　见义勇为人员及其近亲属因见义勇为致使其人身、财产安全受到危害或者威胁的，公安机关及有关部门应当及时采取措施予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d13b2347e786_29 : Rule :=
  ⟨"见义勇为人员及其近亲属因见义勇为致使其人身、财产安全受到危害或者威胁的", "公安机关及有关部门", "及时", "采取措施予以保护", .duty⟩
theorem rule_d13b2347e786_29 (e : Evidence) :
    review check_d13b2347e786_29 e = outcome check_d13b2347e786_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d13b2347e786_29.context = .yes ∧ e.party check_d13b2347e786_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d13b2347e786_29.action = .yes ∧ qualification check_d13b2347e786_29 e = .yes :=
  review_iff check_d13b2347e786_29 e
example : tests check_d13b2347e786_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第八条（节选）　第二级以上计算机信息系统运营、使用单位，应当自确定安全等级之日起三十日内，将信息系统保护的具体措施，向所在地设区的市以上公安机关报送备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eda0f7342eb_8 : Rule :=
  ⟨"第二级以上计算机信息系统运营、使用单位，", "本分句依上下文确定的适用主体", "", "自确定安全等级之日起三十日内，将信息系统保护的具体措施，向所在地设区的市以上公安机关报送备案", .duty⟩
theorem rule_9eda0f7342eb_8 (e : Evidence) :
    review check_9eda0f7342eb_8 e = outcome check_9eda0f7342eb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_8.context = .yes ∧ e.party check_9eda0f7342eb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_8.action = .yes ∧ qualification check_9eda0f7342eb_8 e = .yes :=
  review_iff check_9eda0f7342eb_8 e
example : tests check_9eda0f7342eb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十二条（节选）　公安机关和国家安全机关查处违法行为时，互联网服务提供者和联网使用单位应当如实提供有关数据文件、原始记录等信息资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eda0f7342eb_22 : Rule :=
  ⟨"公安机关和国家安全机关查处违法行为时", "互联网服务提供者和联网使用单位", "如实", "提供有关数据文件、原始记录等信息资料", .duty⟩
theorem rule_9eda0f7342eb_22 (e : Evidence) :
    review check_9eda0f7342eb_22 e = outcome check_9eda0f7342eb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_22.context = .yes ∧ e.party check_9eda0f7342eb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_22.action = .yes ∧ qualification check_9eda0f7342eb_22 e = .yes :=
  review_iff check_9eda0f7342eb_22 e
example : tests check_9eda0f7342eb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十七条（节选）　保密行政管理部门应当对秘密级、机密级信息系统每年至少进行一次保密检查，每两年进行一次保密系统测评；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eda0f7342eb_27 : Rule :=
  ⟨"保密行政管理部门", "保密行政管理部门", "", "对秘密级、机密级信息系统每年至少进行一次保密检查，每两年进行一次保密系统测评", .duty⟩
theorem rule_9eda0f7342eb_27 (e : Evidence) :
    review check_9eda0f7342eb_27 e = outcome check_9eda0f7342eb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_27.context = .yes ∧ e.party check_9eda0f7342eb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_27.action = .yes ∧ qualification check_9eda0f7342eb_27 e = .yes :=
  review_iff check_9eda0f7342eb_27 e
example : tests check_9eda0f7342eb_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十一条（节选）　自治区人民政府有关部门应当规划并实施贺兰山东麓葡萄酒标准体系、绿色防控体系、检验检测体系、质量保证体系和产品溯源体系等保护体系建设，引导产区内生产经营者按照标准和规范从事酿酒葡萄种植、葡萄酒生产经营等活动，提高产品质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c53e3c463fea_21 : Rule :=
  ⟨"自治区人民政府有关部门", "自治区人民政府有关部门", "", "规划并实施贺兰山东麓葡萄酒标准体系、绿色防控体系、检验检测体系、质量保证体系和产品溯源体系等保护体系建设，引导产区内生产经营者按照标准和规范从事酿酒葡萄种植、葡萄酒生产经营等活动，提高产品质量", .duty⟩
theorem rule_c53e3c463fea_21 (e : Evidence) :
    review check_c53e3c463fea_21 e = outcome check_c53e3c463fea_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_21.context = .yes ∧ e.party check_c53e3c463fea_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_21.action = .yes ∧ qualification check_c53e3c463fea_21 e = .yes :=
  review_iff check_c53e3c463fea_21 e
example : tests check_c53e3c463fea_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十四条（节选）　产区内酿酒葡萄种苗生产经营者应当依法取得苗木生产经营许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c53e3c463fea_24 : Rule :=
  ⟨"产区内酿酒葡萄种苗生产经营者", "产区内酿酒葡萄种苗生产经营者", "依法", "取得苗木生产经营许可证", .duty⟩
theorem rule_c53e3c463fea_24 (e : Evidence) :
    review check_c53e3c463fea_24 e = outcome check_c53e3c463fea_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_24.context = .yes ∧ e.party check_c53e3c463fea_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_24.action = .yes ∧ qualification check_c53e3c463fea_24 e = .yes :=
  review_iff check_c53e3c463fea_24 e
example : tests check_c53e3c463fea_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十六条（节选）　酿酒葡萄种植生产记录应当至少保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c53e3c463fea_26 : Rule :=
  ⟨"酿酒葡萄种植生产记录", "酿酒葡萄种植生产记录", "", "至少保存二年", .duty⟩
theorem rule_c53e3c463fea_26 (e : Evidence) :
    review check_c53e3c463fea_26 e = outcome check_c53e3c463fea_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_26.context = .yes ∧ e.party check_c53e3c463fea_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_26.action = .yes ∧ qualification check_c53e3c463fea_26 e = .yes :=
  review_iff check_c53e3c463fea_26 e
example : tests check_c53e3c463fea_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十一条（节选）　产区内酿酒葡萄、葡萄酒生产经营者应当对其生产经营的酿酒葡萄、葡萄酒等产品进行检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c53e3c463fea_31 : Rule :=
  ⟨"产区内酿酒葡萄、葡萄酒生产经营者", "产区内酿酒葡萄、葡萄酒生产经营者", "", "对其生产经营的酿酒葡萄、葡萄酒等产品进行检验", .duty⟩
theorem rule_c53e3c463fea_31 (e : Evidence) :
    review check_c53e3c463fea_31 e = outcome check_c53e3c463fea_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_31.context = .yes ∧ e.party check_c53e3c463fea_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_31.action = .yes ∧ qualification check_c53e3c463fea_31 e = .yes :=
  review_iff check_c53e3c463fea_31 e
example : tests check_c53e3c463fea_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二条（节选）　凡自治区行政区域内从事与进出口商品检验、鉴定及其监督管理有关的单位和个人，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_2 : Rule :=
  ⟨"凡自治区行政区域内从事与进出口商品检验、鉴定及其监督管理有关的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_f48e19602511_2 (e : Evidence) :
    review check_f48e19602511_2 e = outcome check_f48e19602511_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_2.context = .yes ∧ e.party check_f48e19602511_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_2.action = .yes ∧ qualification check_f48e19602511_2 e = .yes :=
  review_iff check_f48e19602511_2 e
example : tests check_f48e19602511_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第四条（节选）　根据本自治区对外经济贸易发展的需要，对涉及社会公共利益而未列入国家法定检验范围的进出口商品，宁夏商检局可以制定《宁夏商检机构实施检验的进出口商品补充目录》，报经自治区人民政府批准后公布实施，并向国家商检部门备案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_4 : Rule :=
  ⟨"根据本自治区对外经济贸易发展的需要，对涉及社会公共利益而未列入国家法定检验范围的进出口商品，宁夏商检局", "本分句依上下文确定的适用主体", "", "制定《宁夏商检机构实施检验的进出口商品补充目录》，报经自治区人民政府批准后公布实施，并向国家商检部门备案", .choice⟩
theorem rule_f48e19602511_4 (e : Evidence) :
    review check_f48e19602511_4 e = outcome check_f48e19602511_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_4.context = .yes ∧ e.party check_f48e19602511_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_4.action = .yes ∧ qualification check_f48e19602511_4 e = .yes :=
  review_iff check_f48e19602511_4 e
example : tests check_f48e19602511_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十三条（节选）　对关系国计民生、价值较高、技术复杂的重要进口商品和大型成套设备，收货人应当在对外贸易合同中约定在出口国装运前进行预检验、监造或者监装，以及保留到货后最终检验和索赔权的条款。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_13 : Rule :=
  ⟨"对关系国计民生、价值较高、技术复杂的重要进口商品和大型成套设备，收货人", "本分句依上下文确定的适用主体", "", "在对外贸易合同中约定在出口国装运前进行预检验、监造或者监装，以及保留到货后最终检验和索赔权的条款", .duty⟩
theorem rule_f48e19602511_13 (e : Evidence) :
    review check_f48e19602511_13 e = outcome check_f48e19602511_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_13.context = .yes ∧ e.party check_f48e19602511_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_13.action = .yes ∧ qualification check_f48e19602511_13 e = .yes :=
  review_iff check_f48e19602511_13 e
example : tests check_f48e19602511_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十七条（节选）　出口商品的生产、经营者，应当在出口贸易合同中明确约定商品的质量、规格、数量、重量、包装和安全、卫生要求及检验标准等条款，并按照合同、信用证或者有关标准规定，组织生产、加工、质量检验和验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_17 : Rule :=
  ⟨"出口商品的生产、经营者，", "本分句依上下文确定的适用主体", "", "在出口贸易合同中明确约定商品的质量、规格、数量、重量、包装和安全、卫生要求及检验标准等条款，并按照合同、信用证或者有关标准规定，组织生产、加工、质量检验和验收", .duty⟩
theorem rule_f48e19602511_17 (e : Evidence) :
    review check_f48e19602511_17 e = outcome check_f48e19602511_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_17.context = .yes ∧ e.party check_f48e19602511_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_17.action = .yes ∧ qualification check_f48e19602511_17 e = .yes :=
  review_iff check_f48e19602511_17 e
example : tests check_f48e19602511_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十九条（节选）　宁夏商检机构对法定检验以外的出口商品，应当在生产、经营单位检验的基础上定期或者不定期组织抽查检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_19 : Rule :=
  ⟨"宁夏商检机构对法定检验以外的出口商品，", "本分句依上下文确定的适用主体", "", "在生产、经营单位检验的基础上定期或者不定期组织抽查检验", .duty⟩
theorem rule_f48e19602511_19 (e : Evidence) :
    review check_f48e19602511_19 e = outcome check_f48e19602511_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_19.context = .yes ∧ e.party check_f48e19602511_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_19.action = .yes ∧ qualification check_f48e19602511_19 e = .yes :=
  review_iff check_f48e19602511_19 e
example : tests check_f48e19602511_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十二条（节选）　生产、加工出口商品的企业，应当将检验机构、检验人员、检测手段、检验制度和检验标准、方法、商品质量及质量保证措施等情况向宁夏商检机构备案，接受监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_32 : Rule :=
  ⟨"生产、加工出口商品的企业，", "本分句依上下文确定的适用主体", "", "将检验机构、检验人员、检测手段、检验制度和检验标准、方法、商品质量及质量保证措施等情况向宁夏商检机构备案，接受监督管理", .duty⟩
theorem rule_f48e19602511_32 (e : Evidence) :
    review check_f48e19602511_32 e = outcome check_f48e19602511_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_32.context = .yes ∧ e.party check_f48e19602511_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_32.action = .yes ∧ qualification check_f48e19602511_32 e = .yes :=
  review_iff check_f48e19602511_32 e
example : tests check_f48e19602511_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十四条（节选）　宁夏商检机构的工作人员到企业、建设现场、机场、车站、仓库等地依法进行检验、鉴定和监督管理时，有关单位应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f48e19602511_34 : Rule :=
  ⟨"宁夏商检机构的工作人员到企业、建设现场、机场、车站、仓库等地依法进行检验、鉴定和监督管理时", "有关单位", "", "予以协助", .duty⟩
theorem rule_f48e19602511_34 (e : Evidence) :
    review check_f48e19602511_34 e = outcome check_f48e19602511_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_34.context = .yes ∧ e.party check_f48e19602511_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_34.action = .yes ∧ qualification check_f48e19602511_34 e = .yes :=
  review_iff check_f48e19602511_34 e
example : tests check_f48e19602511_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十三条（节选）　教练车辆应当领取公安机关交通管理部门核发的教练车号牌和行驶证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_13 : Rule :=
  ⟨"教练车辆", "本分句依上下文确定的适用主体", "", "领取公安机关交通管理部门核发的教练车号牌和行驶证", .duty⟩
theorem rule_50e39f718b2e_13 (e : Evidence) :
    review check_50e39f718b2e_13 e = outcome check_50e39f718b2e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_13.context = .yes ∧ e.party check_50e39f718b2e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_13.action = .yes ∧ qualification check_50e39f718b2e_13 e = .yes :=
  review_iff check_50e39f718b2e_13 e
example : tests check_50e39f718b2e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十六条（节选）　公安机关交通管理部门发现驾驶拼装或者已达到报废标准的机动车上路行驶的，应当予以收缴，强制报废，按照就近原则通知机动车回收企业回收拆解。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_16 : Rule :=
  ⟨"公安机关交通管理部门发现驾驶拼装或者已达到报废标准的机动车上路行驶的，", "本分句依上下文确定的适用主体", "", "予以收缴，强制报废，按照就近原则通知机动车回收企业回收拆解", .duty⟩
theorem rule_50e39f718b2e_16 (e : Evidence) :
    review check_50e39f718b2e_16 e = outcome check_50e39f718b2e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_16.context = .yes ∧ e.party check_50e39f718b2e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_16.action = .yes ∧ qualification check_50e39f718b2e_16 e = .yes :=
  review_iff check_50e39f718b2e_16 e
example : tests check_50e39f718b2e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十九条（节选）　非机动车牌证丢失的，车辆所有人应当携带本人身份证明和车辆，到公安机关交通管理部门补领。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_19 : Rule :=
  ⟨"非机动车牌证丢失的", "车辆所有人", "", "携带本人身份证明和车辆，到公安机关交通管理部门补领", .duty⟩
theorem rule_50e39f718b2e_19 (e : Evidence) :
    review check_50e39f718b2e_19 e = outcome check_50e39f718b2e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_19.context = .yes ∧ e.party check_50e39f718b2e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_19.action = .yes ∧ qualification check_50e39f718b2e_19 e = .yes :=
  review_iff check_50e39f718b2e_19 e
example : tests check_50e39f718b2e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十五条（节选）　规划部门在审批城市大型建筑以及其他重大建设项目时，应当会同公安机关交通管理等部门组织进行交通影响评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_25 : Rule :=
  ⟨"规划部门在审批城市大型建筑以及其他重大建设项目时，", "本分句依上下文确定的适用主体", "", "会同公安机关交通管理等部门组织进行交通影响评价", .duty⟩
theorem rule_50e39f718b2e_25 (e : Evidence) :
    review check_50e39f718b2e_25 e = outcome check_50e39f718b2e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_25.context = .yes ∧ e.party check_50e39f718b2e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_25.action = .yes ∧ qualification check_50e39f718b2e_25 e = .yes :=
  review_iff check_50e39f718b2e_25 e
example : tests check_50e39f718b2e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十五条（节选）　因工程建设需要半幅封闭或者全部封闭高速公路的，道路主管部门在审批时，应当征得自治区公安机关交通管理部门同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_35 : Rule :=
  ⟨"因工程建设需要半幅封闭或者全部封闭高速公路的，道路主管部门在审批时，", "本分句依上下文确定的适用主体", "", "征得自治区公安机关交通管理部门同意", .duty⟩
theorem rule_50e39f718b2e_35 (e : Evidence) :
    review check_50e39f718b2e_35 e = outcome check_50e39f718b2e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_35.context = .yes ∧ e.party check_50e39f718b2e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_35.action = .yes ∧ qualification check_50e39f718b2e_35 e = .yes :=
  review_iff check_50e39f718b2e_35 e
example : tests check_50e39f718b2e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十六条（节选）　对确需经城区过境的农业机械和向城市运送农副产品的拖拉机，应当按照公安机关交通管理部门指定的行驶路线、时间行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_46 : Rule :=
  ⟨"对确需经城区过境的农业机械和向城市运送农副产品的拖拉机，", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的行驶路线、时间行驶", .duty⟩
theorem rule_50e39f718b2e_46 (e : Evidence) :
    review check_50e39f718b2e_46 e = outcome check_50e39f718b2e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_46.context = .yes ∧ e.party check_50e39f718b2e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_46.action = .yes ∧ qualification check_50e39f718b2e_46 e = .yes :=
  review_iff check_50e39f718b2e_46 e
example : tests check_50e39f718b2e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十九条（节选）　在同方向划有二条以上机动车道的道路上，遇重大活动或者紧急任务时，公安机关交通管理部门可以指定其中一条机动车道为应急车道。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_49 : Rule :=
  ⟨"在同方向划有二条以上机动车道的道路上，遇重大活动或者紧急任务时", "公安机关交通管理部门", "", "指定其中一条机动车道为应急车道", .choice⟩
theorem rule_50e39f718b2e_49 (e : Evidence) :
    review check_50e39f718b2e_49 e = outcome check_50e39f718b2e_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_49.context = .yes ∧ e.party check_50e39f718b2e_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_49.action = .yes ∧ qualification check_50e39f718b2e_49 e = .yes :=
  review_iff check_50e39f718b2e_49 e
example : tests check_50e39f718b2e_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十六条（节选）　高速公路救援车、清障车、养护作业车应当按照标准安装示警灯，喷涂明显的标志图案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_56 : Rule :=
  ⟨"高速公路救援车、清障车、养护作业车", "本分句依上下文确定的适用主体", "", "按照标准安装示警灯，喷涂明显的标志图案", .duty⟩
theorem rule_50e39f718b2e_56 (e : Evidence) :
    review check_50e39f718b2e_56 e = outcome check_50e39f718b2e_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_56.context = .yes ∧ e.party check_50e39f718b2e_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_56.action = .yes ∧ qualification check_50e39f718b2e_56 e = .yes :=
  review_iff check_50e39f718b2e_56 e
example : tests check_50e39f718b2e_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十二条（节选）　当地人民政府应当及时组织、协调事故处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_62 : Rule :=
  ⟨"当地人民政府", "当地人民政府", "及时", "组织、协调事故处理", .duty⟩
theorem rule_50e39f718b2e_62 (e : Evidence) :
    review check_50e39f718b2e_62 e = outcome check_50e39f718b2e_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_62.context = .yes ∧ e.party check_50e39f718b2e_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_62.action = .yes ∧ qualification check_50e39f718b2e_62 e = .yes :=
  review_iff check_50e39f718b2e_62 e
example : tests check_50e39f718b2e_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十四条（节选）　道路交通事故现场勘查完毕后，当事人、车辆所有人应当积极配合公安机关交通管理部门清理事故现场，迅速恢复交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_64 : Rule :=
  ⟨"道路交通事故现场勘查完毕后", "当事人、车辆所有人", "", "积极配合公安机关交通管理部门清理事故现场，迅速恢复交通", .duty⟩
theorem rule_50e39f718b2e_64 (e : Evidence) :
    review check_50e39f718b2e_64 e = outcome check_50e39f718b2e_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_64.context = .yes ∧ e.party check_50e39f718b2e_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_64.action = .yes ∧ qualification check_50e39f718b2e_64 e = .yes :=
  review_iff check_50e39f718b2e_64 e
example : tests check_50e39f718b2e_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十五条（节选）　其他任何单位或者个人不得以任何理由扣留事故车辆以及事故车辆所载物品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_65 : Rule :=
  ⟨"其他任何单位或者个人", "其他任何单位或者个人", "", "以任何理由扣留事故车辆以及事故车辆所载物品", .ban⟩
theorem rule_50e39f718b2e_65 (e : Evidence) :
    review check_50e39f718b2e_65 e = outcome check_50e39f718b2e_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_65.context = .yes ∧ e.party check_50e39f718b2e_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_65.action = .yes ∧ qualification check_50e39f718b2e_65 e = .yes :=
  review_iff check_50e39f718b2e_65 e
example : tests check_50e39f718b2e_65 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十八条（节选）　保险公司在接到公安机关交通管理部门出具的《道路交通事故抢救费支付（垫付）通知书》后，应当在机动车第三者责任强制保险责任限额范围内立即予以支付。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_68 : Rule :=
  ⟨"保险公司在接到公安机关交通管理部门出具的《道路交通事故抢救费支付（垫付）通知书》后，", "本分句依上下文确定的适用主体", "", "在机动车第三者责任强制保险责任限额范围内立即予以支付", .duty⟩
theorem rule_50e39f718b2e_68 (e : Evidence) :
    review check_50e39f718b2e_68 e = outcome check_50e39f718b2e_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_68.context = .yes ∧ e.party check_50e39f718b2e_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_68.action = .yes ∧ qualification check_50e39f718b2e_68 e = .yes :=
  review_iff check_50e39f718b2e_68 e
example : tests check_50e39f718b2e_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十三条（节选）　自治区实行道路交通事故损害赔偿纠纷调解制度，司法行政、公安机关交通管理部门应当建立、完善行政调解、人民调解与司法调解相衔接的交通事故损害赔偿纠纷调解机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_73 : Rule :=
  ⟨"自治区实行道路交通事故损害赔偿纠纷调解制度", "司法行政、公安机关交通管理部门", "", "建立、完善行政调解、人民调解与司法调解相衔接的交通事故损害赔偿纠纷调解机制", .duty⟩
theorem rule_50e39f718b2e_73 (e : Evidence) :
    review check_50e39f718b2e_73 e = outcome check_50e39f718b2e_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_73.context = .yes ∧ e.party check_50e39f718b2e_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_73.action = .yes ∧ qualification check_50e39f718b2e_73 e = .yes :=
  review_iff check_50e39f718b2e_73 e
example : tests check_50e39f718b2e_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十七条（节选）　交通警察执行职务时，应当按照规定着装，佩带人民警察标志，持有人民警察证件，保持警容严整，举止端庄，指挥规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_77 : Rule :=
  ⟨"交通警察执行职务时，", "本分句依上下文确定的适用主体", "", "按照规定着装，佩带人民警察标志，持有人民警察证件，保持警容严整，举止端庄，指挥规范", .duty⟩
theorem rule_50e39f718b2e_77 (e : Evidence) :
    review check_50e39f718b2e_77 e = outcome check_50e39f718b2e_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_77.context = .yes ∧ e.party check_50e39f718b2e_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_77.action = .yes ∧ qualification check_50e39f718b2e_77 e = .yes :=
  review_iff check_50e39f718b2e_77 e
example : tests check_50e39f718b2e_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十条（节选）　对道路交通安全违法行为情节轻微、未影响道路通行的，交通警察应当指出违法行为，给予口头警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39f718b2e_80 : Rule :=
  ⟨"对道路交通安全违法行为情节轻微、未影响道路通行的，交通警察", "本分句依上下文确定的适用主体", "", "指出违法行为，给予口头警告后放行", .duty⟩
theorem rule_50e39f718b2e_80 (e : Evidence) :
    review check_50e39f718b2e_80 e = outcome check_50e39f718b2e_80.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_80.context = .yes ∧ e.party check_50e39f718b2e_80.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_80.action = .yes ∧ qualification check_50e39f718b2e_80 e = .yes :=
  review_iff check_50e39f718b2e_80 e
example : tests check_50e39f718b2e_80 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
