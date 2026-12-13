import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第十五条（节选）　乐陵市人民政府应当加强枣疯病的预防和治理工作，组织相关部门和乡镇人民政府、街道办事处等单位在枣疯病孳生地、源头区开展感病株治理、媒介昆虫防治及其宿主清除、环境整治等生态治理工作，防止枣疯病孳生和蔓延。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44f21b9e8bee_15 : Rule :=
  ⟨"乐陵市人民政府", "乐陵市人民政府", "", "加强枣疯病的预防和治理工作，组织相关部门和乡镇人民政府、街道办事处等单位在枣疯病孳生地、源头区开展感病株治理、媒介昆虫防治及其宿主清除、环境整治等生态治理工作，防止枣疯病孳生和蔓延", .duty⟩
theorem rule_44f21b9e8bee_15 (e : Evidence) :
    review check_44f21b9e8bee_15 e = outcome check_44f21b9e8bee_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_44f21b9e8bee_15.context = .yes ∧ e.party check_44f21b9e8bee_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44f21b9e8bee_15.action = .yes ∧ qualification check_44f21b9e8bee_15 e = .yes :=
  review_iff check_44f21b9e8bee_15 e
example : tests check_44f21b9e8bee_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当结合实际，在法治框架内探索具体可行的优化营商环境新办法、新措施，并复制推广行之有效的改革经验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c5dca763ec2_6 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "结合实际，在法治框架内探索具体可行的优化营商环境新办法、新措施，并复制推广行之有效的改革经验", .duty⟩
theorem rule_8c5dca763ec2_6 (e : Evidence) :
    review check_8c5dca763ec2_6 e = outcome check_8c5dca763ec2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c5dca763ec2_6.context = .yes ∧ e.party check_8c5dca763ec2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c5dca763ec2_6.action = .yes ∧ qualification check_8c5dca763ec2_6 e = .yes :=
  review_iff check_8c5dca763ec2_6 e
example : tests check_8c5dca763ec2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36473c9b213a_10 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_36473c9b213a_10 (e : Evidence) :
    review check_36473c9b213a_10 e = outcome check_36473c9b213a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_36473c9b213a_10.context = .yes ∧ e.party check_36473c9b213a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36473c9b213a_10.action = .yes ∧ qualification check_36473c9b213a_10 e = .yes :=
  review_iff check_36473c9b213a_10 e
example : tests check_36473c9b213a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三十条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当明确大运河文化遗产保护监测专业机构，开展日常监测、定期监测和反应性监测，维护运行大运河文化遗产监测预警管理平台，建立完善监测档案，并按照国家和省有关规定报送监测报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c277aa3a10cc_30 : Rule :=
  ⟨"市、大运河沿线县（区）文化和旅游主管部门", "市、大运河沿线县（区）文化和旅游主管部门", "", "明确大运河文化遗产保护监测专业机构，开展日常监测、定期监测和反应性监测，维护运行大运河文化遗产监测预警管理平台，建立完善监测档案，并按照国家和省有关规定报送监测报告", .duty⟩
theorem rule_c277aa3a10cc_30 (e : Evidence) :
    review check_c277aa3a10cc_30 e = outcome check_c277aa3a10cc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c277aa3a10cc_30.context = .yes ∧ e.party check_c277aa3a10cc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c277aa3a10cc_30.action = .yes ∧ qualification check_c277aa3a10cc_30 e = .yes :=
  review_iff check_c277aa3a10cc_30 e
example : tests check_c277aa3a10cc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十七条（节选）　发展改革、财政、农业农村、自然资源、交通运输、水行政、电力等部门、单位应当相互协调，加强高标准农田建设项目和项目区内的土地整理、农田水利、农田防护林、农田输配电、道路交通等的规划、建设和资金保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26e356267ebd_17 : Rule :=
  ⟨"发展改革、财政、农业农村、自然资源、交通运输、水行政、电力等部门、单位", "发展改革、财政、农业农村、自然资源、交通运输、水行政、电力等部门、单位", "", "相互协调，加强高标准农田建设项目和项目区内的土地整理、农田水利、农田防护林、农田输配电、道路交通等的规划、建设和资金保障", .duty⟩
theorem rule_26e356267ebd_17 (e : Evidence) :
    review check_26e356267ebd_17 e = outcome check_26e356267ebd_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_26e356267ebd_17.context = .yes ∧ e.party check_26e356267ebd_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26e356267ebd_17.action = .yes ∧ qualification check_26e356267ebd_17 e = .yes :=
  review_iff check_26e356267ebd_17 e
example : tests check_26e356267ebd_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当根据本行政区域实际情况，推进政府引导、企业为主、家庭参与社会化储粮方式，构建政府粮食储备与社会化粮食储备相结合的粮食安全保障模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26e356267ebd_41 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据本行政区域实际情况，推进政府引导、企业为主、家庭参与社会化储粮方式，构建政府粮食储备与社会化粮食储备相结合的粮食安全保障模式", .duty⟩
theorem rule_26e356267ebd_41 (e : Evidence) :
    review check_26e356267ebd_41 e = outcome check_26e356267ebd_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_26e356267ebd_41.context = .yes ∧ e.party check_26e356267ebd_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26e356267ebd_41.action = .yes ∧ qualification check_26e356267ebd_41 e = .yes :=
  review_iff check_26e356267ebd_41 e
example : tests check_26e356267ebd_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
