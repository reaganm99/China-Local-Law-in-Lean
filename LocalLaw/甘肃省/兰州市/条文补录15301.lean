import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十八条（节选）　本市各级人民政府应当在有条件的乡村，组织、支持兴建集中式供水工程设施，实行乡村集中供水；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6bc8387b3b0_18 : Rule :=
  ⟨"本市各级人民政府", "本市各级人民政府", "", "在有条件的乡村，组织、支持兴建集中式供水工程设施，实行乡村集中供水", .duty⟩
theorem rule_e6bc8387b3b0_18 (e : Evidence) :
    review check_e6bc8387b3b0_18 e = outcome check_e6bc8387b3b0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6bc8387b3b0_18.context = .yes ∧ e.party check_e6bc8387b3b0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6bc8387b3b0_18.action = .yes ∧ qualification check_e6bc8387b3b0_18 e = .yes :=
  review_iff check_e6bc8387b3b0_18 e
example : tests check_e6bc8387b3b0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织和支持供水企业、建设单位或者所有权人加快改造，逐步实现抄表到户；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6bc8387b3b0_24 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "组织和支持供水企业、建设单位或者所有权人加快改造，逐步实现抄表到户", .duty⟩
theorem rule_e6bc8387b3b0_24 (e : Evidence) :
    review check_e6bc8387b3b0_24 e = outcome check_e6bc8387b3b0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6bc8387b3b0_24.context = .yes ∧ e.party check_e6bc8387b3b0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6bc8387b3b0_24.action = .yes ∧ qualification check_e6bc8387b3b0_24 e = .yes :=
  review_iff check_e6bc8387b3b0_24 e
example : tests check_e6bc8387b3b0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十九条（节选）　确需进行施工作业的，应当征得供热单位同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_196f303b1151_39 : Rule :=
  ⟨"确需进行施工作业的，", "本分句依上下文确定的适用主体", "", "征得供热单位同意", .duty⟩
theorem rule_196f303b1151_39 (e : Evidence) :
    review check_196f303b1151_39 e = outcome check_196f303b1151_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_196f303b1151_39.context = .yes ∧ e.party check_196f303b1151_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_196f303b1151_39.action = .yes ∧ qualification check_196f303b1151_39 e = .yes :=
  review_iff check_196f303b1151_39 e
example : tests check_196f303b1151_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十八条（节选）　市、县（区）森林公安机关应当加强南北两山绿化规划范围的林地、林木、设施保护和林区社会治安管理，及时制止和查处违法行为，严厉打击滥伐、盗伐林木和破坏林地、水利配套设施等犯罪活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7b9dc5af577_28 : Rule :=
  ⟨"市、县（区）森林公安机关", "市、县（区）森林公安机关", "", "加强南北两山绿化规划范围的林地、林木、设施保护和林区社会治安管理，及时制止和查处违法行为，严厉打击滥伐、盗伐林木和破坏林地、水利配套设施等犯罪活动", .duty⟩
theorem rule_c7b9dc5af577_28 (e : Evidence) :
    review check_c7b9dc5af577_28 e = outcome check_c7b9dc5af577_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b9dc5af577_28.context = .yes ∧ e.party check_c7b9dc5af577_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b9dc5af577_28.action = .yes ∧ qualification check_c7b9dc5af577_28 e = .yes :=
  review_iff check_c7b9dc5af577_28 e
example : tests check_c7b9dc5af577_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第三十三条（节选）　南北两山绿化建设范围内应当严格控制火源；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7b9dc5af577_33 : Rule :=
  ⟨"南北两山绿化建设范围内", "本分句依上下文确定的适用主体", "", "严格控制火源", .duty⟩
theorem rule_c7b9dc5af577_33 (e : Evidence) :
    review check_c7b9dc5af577_33 e = outcome check_c7b9dc5af577_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b9dc5af577_33.context = .yes ∧ e.party check_c7b9dc5af577_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b9dc5af577_33.action = .yes ∧ qualification check_c7b9dc5af577_33 e = .yes :=
  review_iff check_c7b9dc5af577_33 e
example : tests check_c7b9dc5af577_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以协同有关设区的市、自治州等的人民代表大会及其常务委员会，建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e40e3e9871ba_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "协同有关设区的市、自治州等的人民代表大会及其常务委员会，建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_e40e3e9871ba_6 (e : Evidence) :
    review check_e40e3e9871ba_6 e = outcome check_e40e3e9871ba_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e40e3e9871ba_6.context = .yes ∧ e.party check_e40e3e9871ba_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e40e3e9871ba_6.action = .yes ∧ qualification check_e40e3e9871ba_6 e = .yes :=
  review_iff check_e40e3e9871ba_6 e
example : tests check_e40e3e9871ba_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十五条（节选）　市、县（区）人民政府应当划定安全生产重大危险源周边土地开发利用的安全控制线，严格控制重大危险源周边土地开发利用，确保符合安全风险管控要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8329ec8dcfcf_15 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "划定安全生产重大危险源周边土地开发利用的安全控制线，严格控制重大危险源周边土地开发利用，确保符合安全风险管控要求", .duty⟩
theorem rule_8329ec8dcfcf_15 (e : Evidence) :
    review check_8329ec8dcfcf_15 e = outcome check_8329ec8dcfcf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_15.context = .yes ∧ e.party check_8329ec8dcfcf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_15.action = .yes ∧ qualification check_8329ec8dcfcf_15 e = .yes :=
  review_iff check_8329ec8dcfcf_15 e
example : tests check_8329ec8dcfcf_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门应当合理规划和建设城市路网。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8329ec8dcfcf_19 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "合理规划和建设城市路网", .duty⟩
theorem rule_8329ec8dcfcf_19 (e : Evidence) :
    review check_8329ec8dcfcf_19 e = outcome check_8329ec8dcfcf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_19.context = .yes ∧ e.party check_8329ec8dcfcf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_19.action = .yes ∧ qualification check_8329ec8dcfcf_19 e = .yes :=
  review_iff check_8329ec8dcfcf_19 e
example : tests check_8329ec8dcfcf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十二条（节选）　完善公共卫生应急管理体系，对可能引发较高风险等级和风险关注度趋势明显上升的事件，应当及时做好应急准备和资源配置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8329ec8dcfcf_32 : Rule :=
  ⟨"完善公共卫生应急管理体系，对可能引发较高风险等级和风险关注度趋势明显上升的事件，", "本分句依上下文确定的适用主体", "及时", "做好应急准备和资源配置", .duty⟩
theorem rule_8329ec8dcfcf_32 (e : Evidence) :
    review check_8329ec8dcfcf_32 e = outcome check_8329ec8dcfcf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_32.context = .yes ∧ e.party check_8329ec8dcfcf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_32.action = .yes ∧ qualification check_8329ec8dcfcf_32 e = .yes :=
  review_iff check_8329ec8dcfcf_32 e
example : tests check_8329ec8dcfcf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十条（节选）　市、县（区）人民政府应当建立应急装备物资保障体系，建立健全实物与产能、政府与企业相结合的储备机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8329ec8dcfcf_50 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立应急装备物资保障体系，建立健全实物与产能、政府与企业相结合的储备机制", .duty⟩
theorem rule_8329ec8dcfcf_50 (e : Evidence) :
    review check_8329ec8dcfcf_50 e = outcome check_8329ec8dcfcf_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_50.context = .yes ∧ e.party check_8329ec8dcfcf_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_50.action = .yes ∧ qualification check_8329ec8dcfcf_50 e = .yes :=
  review_iff check_8329ec8dcfcf_50 e
example : tests check_8329ec8dcfcf_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十二条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fa8fa7fea79_22 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物", .ban⟩
theorem rule_1fa8fa7fea79_22 (e : Evidence) :
    review check_1fa8fa7fea79_22 e = outcome check_1fa8fa7fea79_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fa8fa7fea79_22.context = .yes ∧ e.party check_1fa8fa7fea79_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fa8fa7fea79_22.action = .yes ∧ qualification check_1fa8fa7fea79_22 e = .yes :=
  review_iff check_1fa8fa7fea79_22 e
example : tests check_1fa8fa7fea79_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十四条（节选）　市政设施新建、改建、扩建时，沿线的防洪、供水、供电、供气、供热、通信、道路交通、广播电视、消防、园林绿化等公共设施应当统一规划、同步设计、同步建设、同步验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d08586e9de8_14 : Rule :=
  ⟨"市政设施新建、改建、扩建时", "沿线的防洪、供水、供电、供气、供热、通信、道路交通、广播电视、消防、园林绿化等公共设施", "", "统一规划、同步设计、同步建设、同步验收", .duty⟩
theorem rule_2d08586e9de8_14 (e : Evidence) :
    review check_2d08586e9de8_14 e = outcome check_2d08586e9de8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_14.context = .yes ∧ e.party check_2d08586e9de8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_14.action = .yes ∧ qualification check_2d08586e9de8_14 e = .yes :=
  review_iff check_2d08586e9de8_14 e
example : tests check_2d08586e9de8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十五条（节选）　市政设施竣工后，建设单位应当依法组织竣工验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d08586e9de8_15 : Rule :=
  ⟨"市政设施竣工后", "建设单位", "依法", "组织竣工验收", .duty⟩
theorem rule_2d08586e9de8_15 (e : Evidence) :
    review check_2d08586e9de8_15 e = outcome check_2d08586e9de8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_15.context = .yes ∧ e.party check_2d08586e9de8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_15.action = .yes ∧ qualification check_2d08586e9de8_15 e = .yes :=
  review_iff check_2d08586e9de8_15 e
example : tests check_2d08586e9de8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十五条（节选）　履带车、铁轮车或者超重、超高、超长车辆需要在城市道路上行驶的，应当事先征得市政设施行政主管部门同意，采取必要的防护措施，并按照公安机关交通管理部门指定的时间、路线行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d08586e9de8_35 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长车辆需要在城市道路上行驶的，", "本分句依上下文确定的适用主体", "事先", "征得市政设施行政主管部门同意，采取必要的防护措施，并按照公安机关交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_2d08586e9de8_35 (e : Evidence) :
    review check_2d08586e9de8_35 e = outcome check_2d08586e9de8_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_35.context = .yes ∧ e.party check_2d08586e9de8_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_35.action = .yes ∧ qualification check_2d08586e9de8_35 e = .yes :=
  review_iff check_2d08586e9de8_35 e
example : tests check_2d08586e9de8_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十八条（节选）　经批准建设的公墓和农村公益性墓地，其规模必须控制在核准的用地范围内；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bbf353f357e_18 : Rule :=
  ⟨"经批准建设的公墓和农村公益性墓地，其规模", "本分句依上下文确定的适用主体", "", "控制在核准的用地范围内", .duty⟩
theorem rule_1bbf353f357e_18 (e : Evidence) :
    review check_1bbf353f357e_18 e = outcome check_1bbf353f357e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bbf353f357e_18.context = .yes ∧ e.party check_1bbf353f357e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bbf353f357e_18.action = .yes ∧ qualification check_1bbf353f357e_18 e = .yes :=
  review_iff check_1bbf353f357e_18 e
example : tests check_1bbf353f357e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第二十三条（节选）　殡葬服务单位及其从业人员，对在殡葬服务场所抛撒纸钱、使用封建迷信用品以及扰乱公共秩序的行为，应当予以劝阻、制止。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bbf353f357e_23 : Rule :=
  ⟨"殡葬服务单位及其从业人员，对在殡葬服务场所抛撒纸钱、使用封建迷信用品以及扰乱公共秩序的行为，", "本分句依上下文确定的适用主体", "", "予以劝阻、制止", .duty⟩
theorem rule_1bbf353f357e_23 (e : Evidence) :
    review check_1bbf353f357e_23 e = outcome check_1bbf353f357e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bbf353f357e_23.context = .yes ∧ e.party check_1bbf353f357e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bbf353f357e_23.action = .yes ∧ qualification check_1bbf353f357e_23 e = .yes :=
  review_iff check_1bbf353f357e_23 e
example : tests check_1bbf353f357e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十条（节选）　县级以上人民政府在编制城乡规划、重点领域或者区域发展建设规划时，应当组织开展气候可行性论证和气象灾害风险评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd3e8bf2a08b_20 : Rule :=
  ⟨"县级以上人民政府在编制城乡规划、重点领域或者区域发展建设规划时，", "本分句依上下文确定的适用主体", "", "组织开展气候可行性论证和气象灾害风险评估", .duty⟩
theorem rule_dd3e8bf2a08b_20 (e : Evidence) :
    review check_dd3e8bf2a08b_20 e = outcome check_dd3e8bf2a08b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd3e8bf2a08b_20.context = .yes ∧ e.party check_dd3e8bf2a08b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd3e8bf2a08b_20.action = .yes ∧ qualification check_dd3e8bf2a08b_20 e = .yes :=
  review_iff check_dd3e8bf2a08b_20 e
example : tests check_dd3e8bf2a08b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第三十四条（节选）　大雾、霾多发区域的各级人民政府及有关部门和单位应当建设和完善机场、高速公路、航道、码头等重要场所和交通要道的大雾、霾监测和防护等设施，并在大雾、霾天气期间，适时做好信息发布、交通疏导、调度和防护、人工影响天气作业、限制污染物排放等防范工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd3e8bf2a08b_34 : Rule :=
  ⟨"大雾、霾多发区域的各级人民政府及有关部门和单位", "大雾、霾多发区域的各级人民政府及有关部门和单位", "", "建设和完善机场、高速公路、航道、码头等重要场所和交通要道的大雾、霾监测和防护等设施，并在大雾、霾天气期间，适时做好信息发布、交通疏导、调度和防护、人工影响天气作业、限制污染物排放等防范工作", .duty⟩
theorem rule_dd3e8bf2a08b_34 (e : Evidence) :
    review check_dd3e8bf2a08b_34 e = outcome check_dd3e8bf2a08b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd3e8bf2a08b_34.context = .yes ∧ e.party check_dd3e8bf2a08b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd3e8bf2a08b_34.action = .yes ∧ qualification check_dd3e8bf2a08b_34 e = .yes :=
  review_iff check_dd3e8bf2a08b_34 e
example : tests check_dd3e8bf2a08b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第九条（节选）　无规划职权的城关区、七里河区、西固区、安宁区人民政府应当配合市人民政府燃气管理部门及有关部门做好本行政区域内的燃气发展规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5e104a6dae02_9 : Rule :=
  ⟨"无规划职权的城关区、七里河区、西固区、安宁区人民政府", "无规划职权的城关区、七里河区、西固区、安宁区人民政府", "", "配合市人民政府燃气管理部门及有关部门做好本行政区域内的燃气发展规划", .duty⟩
theorem rule_5e104a6dae02_9 (e : Evidence) :
    review check_5e104a6dae02_9 e = outcome check_5e104a6dae02_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e104a6dae02_9.context = .yes ∧ e.party check_5e104a6dae02_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e104a6dae02_9.action = .yes ∧ qualification check_5e104a6dae02_9 e = .yes :=
  review_iff check_5e104a6dae02_9 e
example : tests check_5e104a6dae02_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三十六条（节选）　燃气经营者使用的燃气贮运容器、气瓶、调压设备，应当符合有关标准，并按规定进行检修或更新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5e104a6dae02_36 : Rule :=
  ⟨"燃气经营者使用的燃气贮运容器、气瓶、调压设备，", "本分句依上下文确定的适用主体", "", "符合有关标准，并按规定进行检修或更新", .duty⟩
theorem rule_5e104a6dae02_36 (e : Evidence) :
    review check_5e104a6dae02_36 e = outcome check_5e104a6dae02_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e104a6dae02_36.context = .yes ∧ e.party check_5e104a6dae02_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e104a6dae02_36.action = .yes ∧ qualification check_5e104a6dae02_36 e = .yes :=
  review_iff check_5e104a6dae02_36 e
example : tests check_5e104a6dae02_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十八条（节选）　医疗卫生机构、学校、宾馆、饭店、单位食堂、铁路、民航等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理厂等易孳生病媒生物场所，应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，并将其负责的区域或者场所的病媒生物密度控制在国家标准规定范围内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8633607682b5_38 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆、饭店、单位食堂、铁路、民航等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理厂等易孳生病媒生物场所，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，并将其负责的区域或者场所的病媒生物密度控制在国家标准规定范围内", .duty⟩
theorem rule_8633607682b5_38 (e : Evidence) :
    review check_8633607682b5_38 e = outcome check_8633607682b5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8633607682b5_38.context = .yes ∧ e.party check_8633607682b5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8633607682b5_38.action = .yes ∧ qualification check_8633607682b5_38 e = .yes :=
  review_iff check_8633607682b5_38 e
example : tests check_8633607682b5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第六条（节选）　市、县（区）、乡镇（街道）应当统筹规划和推动社会治安综合治理机构标准化、规范化和信息化建设，整合基层治理资源，创新基层治理方式，提升基层治理能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6cc13ee45bf_6 : Rule :=
  ⟨"市、县（区）、乡镇（街道）", "本分句依上下文确定的适用主体", "", "统筹规划和推动社会治安综合治理机构标准化、规范化和信息化建设，整合基层治理资源，创新基层治理方式，提升基层治理能力", .duty⟩
theorem rule_a6cc13ee45bf_6 (e : Evidence) :
    review check_a6cc13ee45bf_6 e = outcome check_a6cc13ee45bf_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6cc13ee45bf_6.context = .yes ∧ e.party check_a6cc13ee45bf_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6cc13ee45bf_6.action = .yes ∧ qualification check_a6cc13ee45bf_6 e = .yes :=
  review_iff check_a6cc13ee45bf_6 e
example : tests check_a6cc13ee45bf_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十五条（节选）　市、县（区）人民政府、乡镇人民政府（街道办事处）应当按照常态化运行和应急响应的要求，建立专兼职平安巡防队伍，推动健全平安志愿服务组织，发挥平安志愿服务组织作用，动员企业事业单位、社会组织等社会力量参与治安巡防和平安建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6cc13ee45bf_25 : Rule :=
  ⟨"市、县（区）人民政府、乡镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "按照常态化运行和应急响应的要求，建立专兼职平安巡防队伍，推动健全平安志愿服务组织，发挥平安志愿服务组织作用，动员企业事业单位、社会组织等社会力量参与治安巡防和平安建设", .duty⟩
theorem rule_a6cc13ee45bf_25 (e : Evidence) :
    review check_a6cc13ee45bf_25 e = outcome check_a6cc13ee45bf_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6cc13ee45bf_25.context = .yes ∧ e.party check_a6cc13ee45bf_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6cc13ee45bf_25.action = .yes ∧ qualification check_a6cc13ee45bf_25 e = .yes :=
  review_iff check_a6cc13ee45bf_25 e
example : tests check_a6cc13ee45bf_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十六条（节选）　市、县（区）审计机关应当对财政科技经费的使用情况进行审计监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e245bdd920b_46 : Rule :=
  ⟨"市、县（区）审计机关", "市、县（区）审计机关", "", "对财政科技经费的使用情况进行审计监督", .duty⟩
theorem rule_7e245bdd920b_46 (e : Evidence) :
    review check_7e245bdd920b_46 e = outcome check_7e245bdd920b_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e245bdd920b_46.context = .yes ∧ e.party check_7e245bdd920b_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e245bdd920b_46.action = .yes ∧ qualification check_7e245bdd920b_46 e = .yes :=
  review_iff check_7e245bdd920b_46 e
example : tests check_7e245bdd920b_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第六条（节选）　对在药品和医疗器械流通监督管理工作中做出突出贡献或者显著成绩的单位和个人，县级以上人民政府应当给予表彰、奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42fd2c4c8f83_6 : Rule :=
  ⟨"对在药品和医疗器械流通监督管理工作中做出突出贡献或者显著成绩的单位和个人", "县级以上人民政府", "", "给予表彰、奖励", .duty⟩
theorem rule_42fd2c4c8f83_6 (e : Evidence) :
    review check_42fd2c4c8f83_6 e = outcome check_42fd2c4c8f83_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_42fd2c4c8f83_6.context = .yes ∧ e.party check_42fd2c4c8f83_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42fd2c4c8f83_6.action = .yes ∧ qualification check_42fd2c4c8f83_6 e = .yes :=
  review_iff check_42fd2c4c8f83_6 e
example : tests check_42fd2c4c8f83_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第七条（节选）　药品经营企业和使用单位应当从具有药品生产、经营资格的企业采购药品；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42fd2c4c8f83_7 : Rule :=
  ⟨"药品经营企业和使用单位", "药品经营企业和使用单位", "", "从具有药品生产、经营资格的企业采购药品", .duty⟩
theorem rule_42fd2c4c8f83_7 (e : Evidence) :
    review check_42fd2c4c8f83_7 e = outcome check_42fd2c4c8f83_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_42fd2c4c8f83_7.context = .yes ∧ e.party check_42fd2c4c8f83_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42fd2c4c8f83_7.action = .yes ∧ qualification check_42fd2c4c8f83_7 e = .yes :=
  review_iff check_42fd2c4c8f83_7 e
example : tests check_42fd2c4c8f83_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第十一条（节选）　药品经营企业和使用单位采购中药材，应当索取和留存供货方的基本信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42fd2c4c8f83_11 : Rule :=
  ⟨"药品经营企业和使用单位采购中药材，", "本分句依上下文确定的适用主体", "", "索取和留存供货方的基本信息", .duty⟩
theorem rule_42fd2c4c8f83_11 (e : Evidence) :
    review check_42fd2c4c8f83_11 e = outcome check_42fd2c4c8f83_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_42fd2c4c8f83_11.context = .yes ∧ e.party check_42fd2c4c8f83_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42fd2c4c8f83_11.action = .yes ∧ qualification check_42fd2c4c8f83_11 e = .yes :=
  review_iff check_42fd2c4c8f83_11 e
example : tests check_42fd2c4c8f83_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三十三条（节选）　广告发布者、广告经营者受委托代理、发布药品和医疗器械广告的，应当查验《药品广告审查表》或者《医疗器械广告审查表》原件，按照审查批准的内容发布，并将该《药品广告审查表》或《医疗器械广告审查表》复印件保存二年备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42fd2c4c8f83_33 : Rule :=
  ⟨"广告发布者、广告经营者受委托代理、发布药品和医疗器械广告的，", "本分句依上下文确定的适用主体", "", "查验《药品广告审查表》或者《医疗器械广告审查表》原件，按照审查批准的内容发布，并将该《药品广告审查表》或《医疗器械广告审查表》复印件保存二年备查", .duty⟩
theorem rule_42fd2c4c8f83_33 (e : Evidence) :
    review check_42fd2c4c8f83_33 e = outcome check_42fd2c4c8f83_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_42fd2c4c8f83_33.context = .yes ∧ e.party check_42fd2c4c8f83_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42fd2c4c8f83_33.action = .yes ∧ qualification check_42fd2c4c8f83_33 e = .yes :=
  review_iff check_42fd2c4c8f83_33 e
example : tests check_42fd2c4c8f83_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三十六条（节选）　药品和医疗器械使用单位设置的药房（柜），应当符合规范化药房设置规定，设置标准由市药监部门会同市卫生部门制定并予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42fd2c4c8f83_36 : Rule :=
  ⟨"药品和医疗器械使用单位设置的药房（柜），", "本分句依上下文确定的适用主体", "", "符合规范化药房设置规定，设置标准由市药监部门会同市卫生部门制定并予以公布", .duty⟩
theorem rule_42fd2c4c8f83_36 (e : Evidence) :
    review check_42fd2c4c8f83_36 e = outcome check_42fd2c4c8f83_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_42fd2c4c8f83_36.context = .yes ∧ e.party check_42fd2c4c8f83_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42fd2c4c8f83_36.action = .yes ∧ qualification check_42fd2c4c8f83_36 e = .yes :=
  review_iff check_42fd2c4c8f83_36 e
example : tests check_42fd2c4c8f83_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五条（节选）　供电、供水、排水、供热、供气、通信等城市基础设施有关单位，应当保障轨道交通正常建设和运营的需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2472ad7ec116_5 : Rule :=
  ⟨"供电、供水、排水、供热、供气、通信等城市基础设施有关单位，", "本分句依上下文确定的适用主体", "", "保障轨道交通正常建设和运营的需要", .duty⟩
theorem rule_2472ad7ec116_5 (e : Evidence) :
    review check_2472ad7ec116_5 e = outcome check_2472ad7ec116_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2472ad7ec116_5.context = .yes ∧ e.party check_2472ad7ec116_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2472ad7ec116_5.action = .yes ∧ qualification check_2472ad7ec116_5 e = .yes :=
  review_iff check_2472ad7ec116_5 e
example : tests check_2472ad7ec116_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五十六条（节选）　轨道交通运营中发生人员伤亡事故时，轨道交通运营单位应当先行抢救人员，及时排除故障，维持现场秩序，尽快恢复正常运营，并按照有关规定及时向有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2472ad7ec116_56 : Rule :=
  ⟨"轨道交通运营中发生人员伤亡事故时", "轨道交通运营单位", "", "先行抢救人员，及时排除故障，维持现场秩序，尽快恢复正常运营，并按照有关规定及时向有关部门报告", .duty⟩
theorem rule_2472ad7ec116_56 (e : Evidence) :
    review check_2472ad7ec116_56 e = outcome check_2472ad7ec116_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_2472ad7ec116_56.context = .yes ∧ e.party check_2472ad7ec116_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2472ad7ec116_56.action = .yes ∧ qualification check_2472ad7ec116_56 e = .yes :=
  review_iff check_2472ad7ec116_56 e
example : tests check_2472ad7ec116_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十七条（节选）　市、县（区）人民政府及其有关部门应当建立黄河文化保护人才引进、培养和激励机制，鼓励、支持文化专业人员、高校毕业生和志愿者到基层工作，扶持和培养黄河文化遗产保护修复、研究传承、宣传推广、文旅开发、资源管理等人才，加强黄河文化保护队伍建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5b7f3e671d2_47 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "建立黄河文化保护人才引进、培养和激励机制，鼓励、支持文化专业人员、高校毕业生和志愿者到基层工作，扶持和培养黄河文化遗产保护修复、研究传承、宣传推广、文旅开发、资源管理等人才，加强黄河文化保护队伍建设", .duty⟩
theorem rule_e5b7f3e671d2_47 (e : Evidence) :
    review check_e5b7f3e671d2_47 e = outcome check_e5b7f3e671d2_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5b7f3e671d2_47.context = .yes ∧ e.party check_e5b7f3e671d2_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5b7f3e671d2_47.action = .yes ∧ qualification check_e5b7f3e671d2_47 e = .yes :=
  review_iff check_e5b7f3e671d2_47 e
example : tests check_e5b7f3e671d2_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第六条（节选）　开发区的财政收入，除按照规定上缴外，应当用于开发区的建设和发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0d80e4bd7f5_6 : Rule :=
  ⟨"开发区的财政收入，除按照规定上缴外，", "本分句依上下文确定的适用主体", "", "用于开发区的建设和发展", .duty⟩
theorem rule_b0d80e4bd7f5_6 (e : Evidence) :
    review check_b0d80e4bd7f5_6 e = outcome check_b0d80e4bd7f5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d80e4bd7f5_6.context = .yes ∧ e.party check_b0d80e4bd7f5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d80e4bd7f5_6.action = .yes ∧ qualification check_b0d80e4bd7f5_6 e = .yes :=
  review_iff check_b0d80e4bd7f5_6 e
example : tests check_b0d80e4bd7f5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十三条（节选）　企业和员工可以在劳动合同中约定保密条款或者单独签订保密合同。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_946244cafcce_13 : Rule :=
  ⟨"企业和员工", "本分句依上下文确定的适用主体", "", "在劳动合同中约定保密条款或者单独签订保密合同", .choice⟩
theorem rule_946244cafcce_13 (e : Evidence) :
    review check_946244cafcce_13 e = outcome check_946244cafcce_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_946244cafcce_13.context = .yes ∧ e.party check_946244cafcce_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_946244cafcce_13.action = .yes ∧ qualification check_946244cafcce_13 e = .yes :=
  review_iff check_946244cafcce_13 e
example : tests check_946244cafcce_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第二十条（节选）　保护区管理机构应当对出入保护区实验区的车辆、人员进行检查登记；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f0b676b9184_20 : Rule :=
  ⟨"保护区管理机构", "保护区管理机构", "", "对出入保护区实验区的车辆、人员进行检查登记", .duty⟩
theorem rule_0f0b676b9184_20 (e : Evidence) :
    review check_0f0b676b9184_20 e = outcome check_0f0b676b9184_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f0b676b9184_20.context = .yes ∧ e.party check_0f0b676b9184_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f0b676b9184_20.action = .yes ∧ qualification check_0f0b676b9184_20 e = .yes :=
  review_iff check_0f0b676b9184_20 e
example : tests check_0f0b676b9184_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
