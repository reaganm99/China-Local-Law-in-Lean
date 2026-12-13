import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其相关部门应当提高嘉陵江流域大气环境质量监测和预警水平，加强大气重点排污单位污染防控，实施工业废气、锅炉深度治理，开展化工、涂装、医药、包装印刷等重点行业挥发性有机物污染综合治理，定期对垃圾焚烧发电厂开展二噁英等有害物质监督性监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca9bca9bef45_22 : Rule :=
  ⟨"市、县（市、区）人民政府及其相关部门", "市、县（市、区）人民政府及其相关部门", "", "提高嘉陵江流域大气环境质量监测和预警水平，加强大气重点排污单位污染防控，实施工业废气、锅炉深度治理，开展化工、涂装、医药、包装印刷等重点行业挥发性有机物污染综合治理，定期对垃圾焚烧发电厂开展二噁英等有害物质监督性监测", .duty⟩
theorem rule_ca9bca9bef45_22 (e : Evidence) :
    review check_ca9bca9bef45_22 e = outcome check_ca9bca9bef45_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9bca9bef45_22.context = .yes ∧ e.party check_ca9bca9bef45_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9bca9bef45_22.action = .yes ∧ qualification check_ca9bca9bef45_22 e = .yes :=
  review_iff check_ca9bca9bef45_22 e
example : tests check_ca9bca9bef45_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d463517bf8b4_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_d463517bf8b4_12 (e : Evidence) :
    review check_d463517bf8b4_12 e = outcome check_d463517bf8b4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d463517bf8b4_12.context = .yes ∧ e.party check_d463517bf8b4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d463517bf8b4_12.action = .yes ∧ qualification check_d463517bf8b4_12 e = .yes :=
  review_iff check_d463517bf8b4_12 e
example : tests check_d463517bf8b4_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第二十一条（节选）　城市绿地养护管理应当按照国家、省、市绿化养护技术规范和标准进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76e0923632b9_21 : Rule :=
  ⟨"城市绿地养护管理", "城市绿地养护管理", "", "按照国家、省、市绿化养护技术规范和标准进行", .duty⟩
theorem rule_76e0923632b9_21 (e : Evidence) :
    review check_76e0923632b9_21 e = outcome check_76e0923632b9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_76e0923632b9_21.context = .yes ∧ e.party check_76e0923632b9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76e0923632b9_21.action = .yes ∧ qualification check_76e0923632b9_21 e = .yes :=
  review_iff check_76e0923632b9_21 e
example : tests check_76e0923632b9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十六条（节选）　龙门古镇、川北行署、六合丝厂等历史文化街区和五星花园银行大厦、无量宝塔、西华师范大学北湖校区老建筑群、西南石油大学南充校区老建筑群、北湖宾馆莲花楼、朱德读书室、六合丝厂老建筑群、张家大院、朱凤寺、清泉寺、栖乐寺、万卷楼、西山书院等具有一定保护价值能够反映地方特色的历史建筑应当纳入城市景观风貌保护规划予以保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cff42ec3936d_46 : Rule :=
  ⟨"龙门古镇、川北行署、六合丝厂等历史文化街区和五星花园银行大厦、无量宝塔、西华师范大学北湖校区老建筑群、西南石油大学南充校区老建筑群、北湖宾馆莲花楼、朱德读书室、六合丝厂老建筑群、张家大院、朱凤寺、清泉寺、栖乐寺、万卷楼、西山书院等具有一定保护价值能够反映地方特色的历史建筑", "本分句依上下文确定的适用主体", "", "纳入城市景观风貌保护规划予以保护", .duty⟩
theorem rule_cff42ec3936d_46 (e : Evidence) :
    review check_cff42ec3936d_46 e = outcome check_cff42ec3936d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_cff42ec3936d_46.context = .yes ∧ e.party check_cff42ec3936d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cff42ec3936d_46.action = .yes ∧ qualification check_cff42ec3936d_46 e = .yes :=
  review_iff check_cff42ec3936d_46 e
example : tests check_cff42ec3936d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十六条（节选）　生活垃圾的处置应当采用焚烧发电、生物处置等资源化利用和无害化处置方式进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_421bb1e539e8_26 : Rule :=
  ⟨"生活垃圾的处置", "生活垃圾的处置", "", "采用焚烧发电、生物处置等资源化利用和无害化处置方式进行", .duty⟩
theorem rule_421bb1e539e8_26 (e : Evidence) :
    review check_421bb1e539e8_26 e = outcome check_421bb1e539e8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_421bb1e539e8_26.context = .yes ∧ e.party check_421bb1e539e8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_421bb1e539e8_26.action = .yes ∧ qualification check_421bb1e539e8_26 e = .yes :=
  review_iff check_421bb1e539e8_26 e
example : tests check_421bb1e539e8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第十五条（节选）　朱德纪念地管理机构应当会同仪陇县人民政府有关部门，配套建立健全红色资源保护、文物保护、生态环境保护、游客安全保障、讲解服务管理等工作制度，建立突发事件应急预防机制；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e0867b974c7_15 : Rule :=
  ⟨"朱德纪念地管理机构", "朱德纪念地管理机构", "", "会同仪陇县人民政府有关部门，配套建立健全红色资源保护、文物保护、生态环境保护、游客安全保障、讲解服务管理等工作制度，建立突发事件应急预防机制", .duty⟩
theorem rule_2e0867b974c7_15 (e : Evidence) :
    review check_2e0867b974c7_15 e = outcome check_2e0867b974c7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e0867b974c7_15.context = .yes ∧ e.party check_2e0867b974c7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e0867b974c7_15.action = .yes ∧ qualification check_2e0867b974c7_15 e = .yes :=
  review_iff check_2e0867b974c7_15 e
example : tests check_2e0867b974c7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十五条（节选）　海绵设施运行维护责任人应当在城市雨水行泄通道、易发生内涝路段、下沉式立交桥、下穿隧道、湿塘、雨水湿地等已建海绵设施的公共区域设置警示标识、监测预警装置，制定应急处理预案，对海绵设施和配套监测设施采取相应保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5e3af66f11c0_25 : Rule :=
  ⟨"海绵设施运行维护责任人", "海绵设施运行维护责任人", "", "在城市雨水行泄通道、易发生内涝路段、下沉式立交桥、下穿隧道、湿塘、雨水湿地等已建海绵设施的公共区域设置警示标识、监测预警装置，制定应急处理预案，对海绵设施和配套监测设施采取相应保护措施", .duty⟩
theorem rule_5e3af66f11c0_25 (e : Evidence) :
    review check_5e3af66f11c0_25 e = outcome check_5e3af66f11c0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e3af66f11c0_25.context = .yes ∧ e.party check_5e3af66f11c0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e3af66f11c0_25.action = .yes ∧ qualification check_5e3af66f11c0_25 e = .yes :=
  review_iff check_5e3af66f11c0_25 e
example : tests check_5e3af66f11c0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
