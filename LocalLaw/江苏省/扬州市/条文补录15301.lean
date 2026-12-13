import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十二条（节选）　科研机构、高等学校和其他组织以市场委托方式取得的合同科研项目经费，可以自主确定使用范围、标准和分配方式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3dfeb309317_32 : Rule :=
  ⟨"科研机构、高等学校和其他组织以市场委托方式取得的合同科研项目经费，", "本分句依上下文确定的适用主体", "", "自主确定使用范围、标准和分配方式", .choice⟩
theorem rule_a3dfeb309317_32 (e : Evidence) :
    review check_a3dfeb309317_32 e = outcome check_a3dfeb309317_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3dfeb309317_32.context = .yes ∧ e.party check_a3dfeb309317_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3dfeb309317_32.action = .yes ∧ qualification check_a3dfeb309317_32 e = .yes :=
  review_iff check_a3dfeb309317_32 e
example : tests check_a3dfeb309317_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十四条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3416fc61315e_74 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_3416fc61315e_74 (e : Evidence) :
    review check_3416fc61315e_74 e = outcome check_3416fc61315e_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_3416fc61315e_74.context = .yes ∧ e.party check_3416fc61315e_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3416fc61315e_74.action = .yes ∧ qualification check_3416fc61315e_74 e = .yes :=
  review_iff check_3416fc61315e_74 e
example : tests check_3416fc61315e_74 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第二十三条（节选）　二层以上的养老服务用房应当设置电梯或者无障碍通道。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c8ef561e37f_23 : Rule :=
  ⟨"二层以上的养老服务用房", "本分句依上下文确定的适用主体", "", "设置电梯或者无障碍通道", .duty⟩
theorem rule_4c8ef561e37f_23 (e : Evidence) :
    review check_4c8ef561e37f_23 e = outcome check_4c8ef561e37f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c8ef561e37f_23.context = .yes ∧ e.party check_4c8ef561e37f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c8ef561e37f_23.action = .yes ∧ qualification check_4c8ef561e37f_23 e = .yes :=
  review_iff check_4c8ef561e37f_23 e
example : tests check_4c8ef561e37f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第二十四条（节选）　县（市、区）人民政府应当给予资金支持；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c8ef561e37f_24 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "给予资金支持", .duty⟩
theorem rule_4c8ef561e37f_24 (e : Evidence) :
    review check_4c8ef561e37f_24 e = outcome check_4c8ef561e37f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c8ef561e37f_24.context = .yes ∧ e.party check_4c8ef561e37f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c8ef561e37f_24.action = .yes ∧ qualification check_4c8ef561e37f_24 e = .yes :=
  review_iff check_4c8ef561e37f_24 e
example : tests check_4c8ef561e37f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第三十六条（节选）　非机动车在公共场所停放，应当有序停放在非机动车停放区（点）。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0512061ac914_36 : Rule :=
  ⟨"非机动车在公共场所停放，", "本分句依上下文确定的适用主体", "", "有序停放在非机动车停放区（点）", .duty⟩
theorem rule_0512061ac914_36 (e : Evidence) :
    review check_0512061ac914_36 e = outcome check_0512061ac914_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0512061ac914_36.context = .yes ∧ e.party check_0512061ac914_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0512061ac914_36.action = .yes ∧ qualification check_0512061ac914_36 e = .yes :=
  review_iff check_0512061ac914_36 e
example : tests check_0512061ac914_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十三条（节选）　出租人、承租人应当以书面形式明确双方的消防安全责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7479e7864e22_13 : Rule :=
  ⟨"出租人、承租人", "本分句依上下文确定的适用主体", "", "以书面形式明确双方的消防安全责任", .duty⟩
theorem rule_7479e7864e22_13 (e : Evidence) :
    review check_7479e7864e22_13 e = outcome check_7479e7864e22_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7479e7864e22_13.context = .yes ∧ e.party check_7479e7864e22_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7479e7864e22_13.action = .yes ∧ qualification check_7479e7864e22_13 e = .yes :=
  review_iff check_7479e7864e22_13 e
example : tests check_7479e7864e22_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十七条（节选）　使用电动自行车从事快递、外卖等配送活动的企业，应当制定电动自行车及蓄电池管理规定，督促驾驶人规范停放电动自行车和进行安全充换电，在站点设置集中停放场地以及充换电设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7479e7864e22_17 : Rule :=
  ⟨"使用电动自行车从事快递、外卖等配送活动的企业，", "本分句依上下文确定的适用主体", "", "制定电动自行车及蓄电池管理规定，督促驾驶人规范停放电动自行车和进行安全充换电，在站点设置集中停放场地以及充换电设施", .duty⟩
theorem rule_7479e7864e22_17 (e : Evidence) :
    review check_7479e7864e22_17 e = outcome check_7479e7864e22_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7479e7864e22_17.context = .yes ∧ e.party check_7479e7864e22_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7479e7864e22_17.action = .yes ∧ qualification check_7479e7864e22_17 e = .yes :=
  review_iff check_7479e7864e22_17 e
example : tests check_7479e7864e22_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十三条（节选）　建设小型消防站应当符合有关标准和规定，配备消防车辆、器材装备、火灾报警和消防通信指挥系统等设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7479e7864e22_23 : Rule :=
  ⟨"建设小型消防站", "本分句依上下文确定的适用主体", "", "符合有关标准和规定，配备消防车辆、器材装备、火灾报警和消防通信指挥系统等设施", .duty⟩
theorem rule_7479e7864e22_23 (e : Evidence) :
    review check_7479e7864e22_23 e = outcome check_7479e7864e22_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7479e7864e22_23.context = .yes ∧ e.party check_7479e7864e22_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7479e7864e22_23.action = .yes ∧ qualification check_7479e7864e22_23 e = .yes :=
  review_iff check_7479e7864e22_23 e
example : tests check_7479e7864e22_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十五条（节选）　扬州古城内应当按照消防技术规范科学设置防火间距和防火分隔，防止火灾蔓延。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7479e7864e22_25 : Rule :=
  ⟨"扬州古城内", "本分句依上下文确定的适用主体", "", "按照消防技术规范科学设置防火间距和防火分隔，防止火灾蔓延", .duty⟩
theorem rule_7479e7864e22_25 (e : Evidence) :
    review check_7479e7864e22_25 e = outcome check_7479e7864e22_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7479e7864e22_25.context = .yes ∧ e.party check_7479e7864e22_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7479e7864e22_25.action = .yes ∧ qualification check_7479e7864e22_25 e = .yes :=
  review_iff check_7479e7864e22_25 e
example : tests check_7479e7864e22_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十条（节选）　市住房和城乡建设、自然资源和规划、消防救援等部门和机构，应当编制历史文化街区与历史建筑活化利用的防火安全保障方案消防技术指引。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7479e7864e22_30 : Rule :=
  ⟨"市住房和城乡建设、自然资源和规划、消防救援等部门和机构，", "本分句依上下文确定的适用主体", "", "编制历史文化街区与历史建筑活化利用的防火安全保障方案消防技术指引", .duty⟩
theorem rule_7479e7864e22_30 (e : Evidence) :
    review check_7479e7864e22_30 e = outcome check_7479e7864e22_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7479e7864e22_30.context = .yes ∧ e.party check_7479e7864e22_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7479e7864e22_30.action = .yes ∧ qualification check_7479e7864e22_30 e = .yes :=
  review_iff check_7479e7864e22_30 e
example : tests check_7479e7864e22_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十八条（节选）　畜禽养殖场（小区）、畜禽养殖户应当根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水与雨水分流设施，畜禽粪便、污水的贮存设施并确保正常运行，及时收集、贮存、清运粪便、污水等畜禽养殖废弃物，防止恶臭气体排放和畜禽养殖废弃物渗出、泄漏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71acaa7a4db3_18 : Rule :=
  ⟨"畜禽养殖场（小区）、畜禽养殖户", "本分句依上下文确定的适用主体", "", "根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水与雨水分流设施，畜禽粪便、污水的贮存设施并确保正常运行，及时收集、贮存、清运粪便、污水等畜禽养殖废弃物，防止恶臭气体排放和畜禽养殖废弃物渗出、泄漏", .duty⟩
theorem rule_71acaa7a4db3_18 (e : Evidence) :
    review check_71acaa7a4db3_18 e = outcome check_71acaa7a4db3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_71acaa7a4db3_18.context = .yes ∧ e.party check_71acaa7a4db3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71acaa7a4db3_18.action = .yes ∧ qualification check_71acaa7a4db3_18 e = .yes :=
  review_iff check_71acaa7a4db3_18 e
example : tests check_71acaa7a4db3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
