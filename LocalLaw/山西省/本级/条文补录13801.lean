import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第三十九条（节选）　对需要重点办理的代表建议、批评和意见，由省人民代表大会常务委员会主任会议成员负责重点督办，省人民代表大会专门委员会、常务委员会工作机构和办事机构负责具体督办，省人民政府、省高级人民法院或者省人民检察院的负责人应当领办。
适用语境与履行义务
-/
def check_3cdd77cc9c63_39 : Rule :=
  ⟨"对需要重点办理的代表建议、批评和意见，由省人民代表大会常务委员会主任会议成员负责重点督办，省人民代表大会专门委员会、常务委员会工作机构和办事机构负责具体督办", "省人民政府、省高级人民法院或者省人民检察院的负责人", "", "领办", .duty⟩
theorem rule_3cdd77cc9c63_39 (e : Evidence) :
    review check_3cdd77cc9c63_39 e = outcome check_3cdd77cc9c63_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cdd77cc9c63_39.context = .yes ∧ e.party check_3cdd77cc9c63_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cdd77cc9c63_39.action = .yes ∧ qualification check_3cdd77cc9c63_39 e = .yes :=
  review_iff check_3cdd77cc9c63_39 e
example : tests check_3cdd77cc9c63_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第三条（节选）　常委会组成人员应当坚定维护以习近平同志为核心的党中央权威和集中统一领导，牢固树立政治意识、大局意识、核心意识、看齐意识，全面贯彻党的基本理论、基本路线、基本方略，紧紧围绕统筹推进经济建设、政治建设、文化建设、社会建设、生态文明建设的总体布局和协调推进全面建成小康社会、全面深化改革、全面依法治国、全面从严治党的战略布局，依法履职尽责，推动国家和本省重大决策部署的贯彻落实。
适用语境与履行义务
-/
def check_a752b9a72230_3 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "坚定维护以习近平同志为核心的党中央权威和集中统一领导，牢固树立政治意识、大局意识、核心意识、看齐意识，全面贯彻党的基本理论、基本路线、基本方略，紧紧围绕统筹推进经济建设、政治建设、文化建设、社会建设、生态文明建设的总体布局和协调推进全面建成小康社会、全面深化改革、全面依法治国、全面从严治党的战略布局，依法履职尽责，推动国家和本省重大决策部署的贯彻落实", .duty⟩
theorem rule_a752b9a72230_3 (e : Evidence) :
    review check_a752b9a72230_3 e = outcome check_a752b9a72230_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a752b9a72230_3.context = .yes ∧ e.party check_a752b9a72230_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a752b9a72230_3.action = .yes ∧ qualification check_a752b9a72230_3 e = .yes :=
  review_iff check_a752b9a72230_3 e
example : tests check_a752b9a72230_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第九条（节选）　企业应当按照准入条件和标准进行项目建设，履行承诺事项。
适用语境与履行义务
-/
def check_b55ef44ffe1b_9 : Rule :=
  ⟨"企业", "企业", "", "按照准入条件和标准进行项目建设，履行承诺事项", .duty⟩
theorem rule_b55ef44ffe1b_9 (e : Evidence) :
    review check_b55ef44ffe1b_9 e = outcome check_b55ef44ffe1b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b55ef44ffe1b_9.context = .yes ∧ e.party check_b55ef44ffe1b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b55ef44ffe1b_9.action = .yes ∧ qualification check_b55ef44ffe1b_9 e = .yes :=
  review_iff check_b55ef44ffe1b_9 e
example : tests check_b55ef44ffe1b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十五条（节选）　未经许可，超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆，不得在公路、公路桥梁和公路隧道行驶。
适用语境与禁止行为
-/
def check_42190a381f1e_35 : Rule :=
  ⟨"未经许可，超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆", "未经许可，超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆", "", "在公路、公路桥梁和公路隧道行驶", .ban⟩
theorem rule_42190a381f1e_35 (e : Evidence) :
    review check_42190a381f1e_35 e = outcome check_42190a381f1e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_42190a381f1e_35.context = .yes ∧ e.party check_42190a381f1e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42190a381f1e_35.action = .yes ∧ qualification check_42190a381f1e_35 e = .yes :=
  review_iff check_42190a381f1e_35 e
example : tests check_42190a381f1e_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十条（节选）　省人民政府农业农村主管部门应当发布引种备案公告。
适用语境与履行义务
-/
def check_9b896986ddf7_20 : Rule :=
  ⟨"省人民政府农业农村主管部门", "省人民政府农业农村主管部门", "", "发布引种备案公告", .duty⟩
theorem rule_9b896986ddf7_20 (e : Evidence) :
    review check_9b896986ddf7_20 e = outcome check_9b896986ddf7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b896986ddf7_20.context = .yes ∧ e.party check_9b896986ddf7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b896986ddf7_20.action = .yes ∧ qualification check_9b896986ddf7_20 e = .yes :=
  review_iff check_9b896986ddf7_20 e
example : tests check_9b896986ddf7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十三条（节选）　迁出的所有权人可以优先享受政府相关优惠政策。
限定方式与选择办理
-/
def check_19d203796cb7_33 : Rule :=
  ⟨"迁出的所有权人", "迁出的所有权人", "优先", "享受政府相关优惠政策", .choice⟩
theorem rule_19d203796cb7_33 (e : Evidence) :
    review check_19d203796cb7_33 e = outcome check_19d203796cb7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_19d203796cb7_33.context = .yes ∧ e.party check_19d203796cb7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19d203796cb7_33.action = .yes ∧ qualification check_19d203796cb7_33 e = .yes :=
  review_iff check_19d203796cb7_33 e
example : tests check_19d203796cb7_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十三条（节选）　选民或者选举单位都有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_4d4f4eb0ccae_53 : Rule :=
  ⟨"选民或者选举单位都", "选民或者选举单位都", "", "罢免自己选出的代表", .right⟩
theorem rule_4d4f4eb0ccae_53 (e : Evidence) :
    review check_4d4f4eb0ccae_53 e = outcome check_4d4f4eb0ccae_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4f4eb0ccae_53.context = .yes ∧ e.party check_4d4f4eb0ccae_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4f4eb0ccae_53.action = .yes ∧ qualification check_4d4f4eb0ccae_53 e = .yes :=
  review_iff check_4d4f4eb0ccae_53 e
example : tests check_4d4f4eb0ccae_53 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十七条（节选）　哲学社会科学普及应当坚持科学精神，反对和抵制伪科学、迷信和邪教学说。
适用语境与履行义务
-/
def check_2ea40d7bdc68_17 : Rule :=
  ⟨"哲学社会科学普及", "哲学社会科学普及", "", "坚持科学精神，反对和抵制伪科学、迷信和邪教学说", .duty⟩
theorem rule_2ea40d7bdc68_17 (e : Evidence) :
    review check_2ea40d7bdc68_17 e = outcome check_2ea40d7bdc68_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ea40d7bdc68_17.context = .yes ∧ e.party check_2ea40d7bdc68_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ea40d7bdc68_17.action = .yes ∧ qualification check_2ea40d7bdc68_17 e = .yes :=
  review_iff check_2ea40d7bdc68_17 e
example : tests check_2ea40d7bdc68_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十六条（节选）　煤矿应当达到安全生产标准化二级以上等级标准。
适用语境与履行义务
-/
def check_d5ea0dcba52e_26 : Rule :=
  ⟨"煤矿", "煤矿", "", "达到安全生产标准化二级以上等级标准", .duty⟩
theorem rule_d5ea0dcba52e_26 (e : Evidence) :
    review check_d5ea0dcba52e_26 e = outcome check_d5ea0dcba52e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_26.context = .yes ∧ e.party check_d5ea0dcba52e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_26.action = .yes ∧ qualification check_d5ea0dcba52e_26 e = .yes :=
  review_iff check_d5ea0dcba52e_26 e
example : tests check_d5ea0dcba52e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十二条（节选）　新建化工项目应当进入化工园区。
适用语境与履行义务
-/
def check_d5ea0dcba52e_32 : Rule :=
  ⟨"新建化工项目", "新建化工项目", "", "进入化工园区", .duty⟩
theorem rule_d5ea0dcba52e_32 (e : Evidence) :
    review check_d5ea0dcba52e_32 e = outcome check_d5ea0dcba52e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_32.context = .yes ∧ e.party check_d5ea0dcba52e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_32.action = .yes ∧ qualification check_d5ea0dcba52e_32 e = .yes :=
  review_iff check_d5ea0dcba52e_32 e
example : tests check_d5ea0dcba52e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十七条（节选）　县级以上人民政府语言文字工作委员会对违反本办法有关规定的单位，可以提出整改意见，限期改正。
适用语境与选择办理
-/
def check_9d43749ef6bb_27 : Rule :=
  ⟨"县级以上人民政府语言文字工作委员会对违反本办法有关规定的单位", "县级以上人民政府语言文字工作委员会对违反本办法有关规定的单位", "", "提出整改意见，限期改正", .choice⟩
theorem rule_9d43749ef6bb_27 (e : Evidence) :
    review check_9d43749ef6bb_27 e = outcome check_9d43749ef6bb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d43749ef6bb_27.context = .yes ∧ e.party check_9d43749ef6bb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d43749ef6bb_27.action = .yes ∧ qualification check_9d43749ef6bb_27 e = .yes :=
  review_iff check_9d43749ef6bb_27 e
example : tests check_9d43749ef6bb_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十三条（节选）　接到征召通知的预备役人员应当按照通知要求，准时到指定地点报到。
适用语境与履行义务
-/
def check_c3ed34ecc74f_23 : Rule :=
  ⟨"接到征召通知的预备役人员", "接到征召通知的预备役人员", "", "按照通知要求，准时到指定地点报到", .duty⟩
theorem rule_c3ed34ecc74f_23 (e : Evidence) :
    review check_c3ed34ecc74f_23 e = outcome check_c3ed34ecc74f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3ed34ecc74f_23.context = .yes ∧ e.party check_c3ed34ecc74f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3ed34ecc74f_23.action = .yes ∧ qualification check_c3ed34ecc74f_23 e = .yes :=
  review_iff check_c3ed34ecc74f_23 e
example : tests check_c3ed34ecc74f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十九条（节选）　居民委员会的财产和兴办的便民利民服务事业，由居民委员会负责管理，任何单位和部门都不得上收、平调或侵占。
适用语境与禁止行为
-/
def check_01a905e14c02_19 : Rule :=
  ⟨"居民委员会的财产和兴办的便民利民服务事业，由居民委员会负责管理", "任何单位和部门都", "", "上收、平调或侵占", .ban⟩
theorem rule_01a905e14c02_19 (e : Evidence) :
    review check_01a905e14c02_19 e = outcome check_01a905e14c02_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a905e14c02_19.context = .yes ∧ e.party check_01a905e14c02_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a905e14c02_19.action = .yes ∧ qualification check_01a905e14c02_19 e = .yes :=
  review_iff check_01a905e14c02_19 e
example : tests check_01a905e14c02_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第五条（节选）　县级以上人民政府教育行政部门是本行政区域民办教育工作的主管部门，应当依法加强对民办学校的服务、监督和管理。
适用语境与履行义务
-/
def check_047247a013ef_5 : Rule :=
  ⟨"县级以上人民政府教育行政部门是本行政区域民办教育工作的主管部门", "县级以上人民政府教育行政部门是本行政区域民办教育工作的主管部门", "", "依法加强对民办学校的服务、监督和管理", .duty⟩
theorem rule_047247a013ef_5 (e : Evidence) :
    review check_047247a013ef_5 e = outcome check_047247a013ef_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_047247a013ef_5.context = .yes ∧ e.party check_047247a013ef_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047247a013ef_5.action = .yes ∧ qualification check_047247a013ef_5 e = .yes :=
  review_iff check_047247a013ef_5 e
example : tests check_047247a013ef_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十八条（节选）　本办法第十九条、第二十条、第三十六条、第三十七条规定的老年人社会保障、社会优待措施，有条件的地方可以根据当地经济社会发展状况，扩大范围、提高标准。
适用语境与选择办理
-/
def check_d192356ce639_48 : Rule :=
  ⟨"本办法第十九条、第二十条、第三十六条、第三十七条规定的老年人社会保障、社会优待措施", "有条件的地方", "", "根据当地经济社会发展状况，扩大范围、提高标准", .choice⟩
theorem rule_d192356ce639_48 (e : Evidence) :
    review check_d192356ce639_48 e = outcome check_d192356ce639_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d192356ce639_48.context = .yes ∧ e.party check_d192356ce639_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d192356ce639_48.action = .yes ∧ qualification check_d192356ce639_48 e = .yes :=
  review_iff check_d192356ce639_48 e
example : tests check_d192356ce639_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十二条（节选）　尚未登记的机动车，需要临时上道路行驶的，应当取得临时通行牌证。
适用语境与履行义务
-/
def check_4729a5747ba5_12 : Rule :=
  ⟨"尚未登记的机动车，需要临时上道路行驶的", "尚未登记的机动车，需要临时上道路行驶的", "", "取得临时通行牌证", .duty⟩
theorem rule_4729a5747ba5_12 (e : Evidence) :
    review check_4729a5747ba5_12 e = outcome check_4729a5747ba5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_12.context = .yes ∧ e.party check_4729a5747ba5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_12.action = .yes ∧ qualification check_4729a5747ba5_12 e = .yes :=
  review_iff check_4729a5747ba5_12 e
example : tests check_4729a5747ba5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第九十一条（节选）　当事人提供相应合法证明或者补办相应手续的，应当及时退还机动车。
限定方式与履行义务
-/
def check_4729a5747ba5_91 : Rule :=
  ⟨"当事人提供相应合法证明或者补办相应手续的", "当事人提供相应合法证明或者补办相应手续的", "及时", "退还机动车", .duty⟩
theorem rule_4729a5747ba5_91 (e : Evidence) :
    review check_4729a5747ba5_91 e = outcome check_4729a5747ba5_91.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_91.context = .yes ∧ e.party check_4729a5747ba5_91.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_91.action = .yes ∧ qualification check_4729a5747ba5_91 e = .yes :=
  review_iff check_4729a5747ba5_91 e
example : tests check_4729a5747ba5_91 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第四十四条（节选）　受到挂牌督办的平安建设主体，在整改期限内取消其评选综合性荣誉称号的资格，其主要负责人、分管负责人和直接责任人员在整改期限内不得评优评先、晋职晋级。
适用语境与禁止行为
-/
def check_2398f0b83a2f_44 : Rule :=
  ⟨"受到挂牌督办的平安建设主体，在整改期限内取消其评选综合性荣誉称号的资格", "其主要负责人、分管负责人和直接责任人员在整改期限内", "", "评优评先、晋职晋级", .ban⟩
theorem rule_2398f0b83a2f_44 (e : Evidence) :
    review check_2398f0b83a2f_44 e = outcome check_2398f0b83a2f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2398f0b83a2f_44.context = .yes ∧ e.party check_2398f0b83a2f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2398f0b83a2f_44.action = .yes ∧ qualification check_2398f0b83a2f_44 e = .yes :=
  review_iff check_2398f0b83a2f_44 e
example : tests check_2398f0b83a2f_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第十八条（节选）　依法必须公开招标的建设工程招标投标活动及其监督管理推行电子化，通过信息化平台组织实施。
适用语境与履行义务
-/
def check_b7b396a2af4b_18 : Rule :=
  ⟨"依法", "依法", "", "公开招标的建设工程招标投标活动及其监督管理推行电子化，通过信息化平台组织实施", .duty⟩
theorem rule_b7b396a2af4b_18 (e : Evidence) :
    review check_b7b396a2af4b_18 e = outcome check_b7b396a2af4b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7b396a2af4b_18.context = .yes ∧ e.party check_b7b396a2af4b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7b396a2af4b_18.action = .yes ∧ qualification check_b7b396a2af4b_18 e = .yes :=
  review_iff check_b7b396a2af4b_18 e
example : tests check_b7b396a2af4b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十条（节选）　律师应当在法定期限内提交有关法律文书。
适用语境与履行义务
-/
def check_772230c88c82_20 : Rule :=
  ⟨"律师", "律师", "", "在法定期限内提交有关法律文书", .duty⟩
theorem rule_772230c88c82_20 (e : Evidence) :
    review check_772230c88c82_20 e = outcome check_772230c88c82_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_772230c88c82_20.context = .yes ∧ e.party check_772230c88c82_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_772230c88c82_20.action = .yes ∧ qualification check_772230c88c82_20 e = .yes :=
  review_iff check_772230c88c82_20 e
example : tests check_772230c88c82_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第十四条（节选）　社会救助站（点）、社区服务中心等应当为自然人、法人和非法人组织开展慈善活动以及与慈善有关的活动提供便利条件。
适用语境与履行义务
-/
def check_62dfd32adbe0_14 : Rule :=
  ⟨"社会救助站（点）、社区服务中心等", "社会救助站（点）、社区服务中心等", "", "为自然人、法人和非法人组织开展慈善活动以及与慈善有关的活动提供便利条件", .duty⟩
theorem rule_62dfd32adbe0_14 (e : Evidence) :
    review check_62dfd32adbe0_14 e = outcome check_62dfd32adbe0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_62dfd32adbe0_14.context = .yes ∧ e.party check_62dfd32adbe0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62dfd32adbe0_14.action = .yes ∧ qualification check_62dfd32adbe0_14 e = .yes :=
  review_iff check_62dfd32adbe0_14 e
example : tests check_62dfd32adbe0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十条（节选）　凡违反有关法律、法规，损害国家利益和社会公共利益以及侵犯他人合法权益的技术，不得进入技术市场。
适用语境与禁止行为
-/
def check_6dd7ebcc7278_20 : Rule :=
  ⟨"凡违反有关法律、法规，损害国家利益和社会公共利益以及侵犯他人合法权益的技术", "凡违反有关法律、法规，损害国家利益和社会公共利益以及侵犯他人合法权益的技术", "", "进入技术市场", .ban⟩
theorem rule_6dd7ebcc7278_20 (e : Evidence) :
    review check_6dd7ebcc7278_20 e = outcome check_6dd7ebcc7278_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd7ebcc7278_20.context = .yes ∧ e.party check_6dd7ebcc7278_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd7ebcc7278_20.action = .yes ∧ qualification check_6dd7ebcc7278_20 e = .yes :=
  review_iff check_6dd7ebcc7278_20 e
example : tests check_6dd7ebcc7278_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十七条（节选）　申请认定登记的技术合同，其内容不得违反有关法律、法规的强制性规定和限制性要求。
适用语境与禁止行为
-/
def check_6dd7ebcc7278_27 : Rule :=
  ⟨"申请认定登记的技术合同", "其内容", "", "违反有关法律、法规的强制性规定和限制性要求", .ban⟩
theorem rule_6dd7ebcc7278_27 (e : Evidence) :
    review check_6dd7ebcc7278_27 e = outcome check_6dd7ebcc7278_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd7ebcc7278_27.context = .yes ∧ e.party check_6dd7ebcc7278_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd7ebcc7278_27.action = .yes ∧ qualification check_6dd7ebcc7278_27 e = .yes :=
  review_iff check_6dd7ebcc7278_27 e
example : tests check_6dd7ebcc7278_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二十七条（节选）　旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，应当询问未成年人的父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记。
适用语境与履行义务
-/
def check_cb49d8ffcad8_27 : Rule :=
  ⟨"旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时", "旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时", "", "询问未成年人的父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记", .duty⟩
theorem rule_cb49d8ffcad8_27 (e : Evidence) :
    review check_cb49d8ffcad8_27 e = outcome check_cb49d8ffcad8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb49d8ffcad8_27.context = .yes ∧ e.party check_cb49d8ffcad8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb49d8ffcad8_27.action = .yes ∧ qualification check_cb49d8ffcad8_27 e = .yes :=
  review_iff check_cb49d8ffcad8_27 e
example : tests check_cb49d8ffcad8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十四条（节选）　森林公园内的林木应当严格保护。
限定方式与履行义务
-/
def check_11f5a6be7026_24 : Rule :=
  ⟨"森林公园内的林木", "森林公园内的林木", "严格", "保护", .duty⟩
theorem rule_11f5a6be7026_24 (e : Evidence) :
    review check_11f5a6be7026_24 e = outcome check_11f5a6be7026_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_11f5a6be7026_24.context = .yes ∧ e.party check_11f5a6be7026_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11f5a6be7026_24.action = .yes ∧ qualification check_11f5a6be7026_24 e = .yes :=
  review_iff check_11f5a6be7026_24 e
example : tests check_11f5a6be7026_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报，气象信息使用、传播，气象灾害防御，气候资源开发利用、保护和其他涉及气象的活动，必须遵守本条例。
适用语境与履行义务
-/
def check_01531b6967f5_2 : Rule :=
  ⟨"在本省行政区域内从事气象探测、预报，气象信息使用、传播，气象灾害防御，气候资源开发利用、保护和其他涉及气象的活动", "在本省行政区域内从事气象探测、预报，气象信息使用、传播，气象灾害防御，气候资源开发利用、保护和其他涉及气象的活动", "", "遵守本条例", .duty⟩
theorem rule_01531b6967f5_2 (e : Evidence) :
    review check_01531b6967f5_2 e = outcome check_01531b6967f5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_01531b6967f5_2.context = .yes ∧ e.party check_01531b6967f5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01531b6967f5_2.action = .yes ∧ qualification check_01531b6967f5_2 e = .yes :=
  review_iff check_01531b6967f5_2 e
example : tests check_01531b6967f5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第十三条（节选）　需要实地踏勘的，应当指派两名以上国家安全机关工作人员共同进行，采集相关数据和图像资料，做好现场踏勘记录。
适用语境与履行义务
-/
def check_7d93b769f2d4_13 : Rule :=
  ⟨"需要实地踏勘的", "需要实地踏勘的", "", "指派两名以上国家安全机关工作人员共同进行，采集相关数据和图像资料，做好现场踏勘记录", .duty⟩
theorem rule_7d93b769f2d4_13 (e : Evidence) :
    review check_7d93b769f2d4_13 e = outcome check_7d93b769f2d4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d93b769f2d4_13.context = .yes ∧ e.party check_7d93b769f2d4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d93b769f2d4_13.action = .yes ∧ qualification check_7d93b769f2d4_13 e = .yes :=
  review_iff check_7d93b769f2d4_13 e
example : tests check_7d93b769f2d4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第四十六条（节选）　业主共同决定自行管理物业的，应当制定自行管理方案，并向街道办事处或者乡镇人民政府备案。
适用语境与履行义务
-/
def check_17b1f4937134_46 : Rule :=
  ⟨"业主共同决定自行管理物业的", "业主共同决定自行管理物业的", "", "制定自行管理方案，并向街道办事处或者乡镇人民政府备案", .duty⟩
theorem rule_17b1f4937134_46 (e : Evidence) :
    review check_17b1f4937134_46 e = outcome check_17b1f4937134_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_17b1f4937134_46.context = .yes ∧ e.party check_17b1f4937134_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17b1f4937134_46.action = .yes ∧ qualification check_17b1f4937134_46 e = .yes :=
  review_iff check_17b1f4937134_46 e
example : tests check_17b1f4937134_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十六条（节选）　信用主体中的法人和非法人组织公共信用信息的收集应当以统一社会信用代码作为标识。
适用语境与履行义务
-/
def check_6a9c7b1d79ed_16 : Rule :=
  ⟨"信用主体中的法人和非法人组织公共信用信息的收集", "信用主体中的法人和非法人组织公共信用信息的收集", "", "以统一社会信用代码作为标识", .duty⟩
theorem rule_6a9c7b1d79ed_16 (e : Evidence) :
    review check_6a9c7b1d79ed_16 e = outcome check_6a9c7b1d79ed_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a9c7b1d79ed_16.context = .yes ∧ e.party check_6a9c7b1d79ed_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a9c7b1d79ed_16.action = .yes ∧ qualification check_6a9c7b1d79ed_16 e = .yes :=
  review_iff check_6a9c7b1d79ed_16 e
example : tests check_6a9c7b1d79ed_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第六条（节选）　经济林发展规划应当与农业发展规划、林业和草原发展规划、生态保护与建设规划、乡村振兴规划等有关规划相衔接。
适用语境与履行义务
-/
def check_9ec36233b1da_6 : Rule :=
  ⟨"经济林发展规划", "经济林发展规划", "", "与农业发展规划、林业和草原发展规划、生态保护与建设规划、乡村振兴规划等有关规划相衔接", .duty⟩
theorem rule_9ec36233b1da_6 (e : Evidence) :
    review check_9ec36233b1da_6 e = outcome check_9ec36233b1da_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ec36233b1da_6.context = .yes ∧ e.party check_9ec36233b1da_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ec36233b1da_6.action = .yes ∧ qualification check_9ec36233b1da_6 e = .yes :=
  review_iff check_9ec36233b1da_6 e
example : tests check_9ec36233b1da_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第八条（节选）　非强制检定的计量器具，使用单位或者个人必须自行定期检定或者送计量检定机构定期检定。
适用语境与履行义务
-/
def check_e2127be64680_8 : Rule :=
  ⟨"非强制检定的计量器具", "使用单位或者个人", "", "自行定期检定或者送计量检定机构定期检定", .duty⟩
theorem rule_e2127be64680_8 (e : Evidence) :
    review check_e2127be64680_8 e = outcome check_e2127be64680_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2127be64680_8.context = .yes ∧ e.party check_e2127be64680_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2127be64680_8.action = .yes ∧ qualification check_e2127be64680_8 e = .yes :=
  review_iff check_e2127be64680_8 e
example : tests check_e2127be64680_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
