import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六十五条（节选）　省人民政府有关部门应当建立招标投标监督服务网络，记载并公告招标人、招标代理机构、投标人、评标委员会成员等招标投标活动参加人的信用记录和违法行为及其处理结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6718b0a6d5c_65 : Rule :=
  ⟨"省人民政府有关部门", "省人民政府有关部门", "", "建立招标投标监督服务网络，记载并公告招标人、招标代理机构、投标人、评标委员会成员等招标投标活动参加人的信用记录和违法行为及其处理结果", .duty⟩
theorem rule_e6718b0a6d5c_65 (e : Evidence) :
    review check_e6718b0a6d5c_65 e = outcome check_e6718b0a6d5c_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_65.context = .yes ∧ e.party check_e6718b0a6d5c_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_65.action = .yes ∧ qualification check_e6718b0a6d5c_65 e = .yes :=
  review_iff check_e6718b0a6d5c_65 e
example : tests check_e6718b0a6d5c_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业事业单位、其他组织和公民都应当依照国家有关法律法规和本条例规定，履行拥军优属的义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_2 : Rule :=
  ⟨"本省行政区域内的机关、团体、企业事业单位、其他组织和公民都", "本分句依上下文确定的适用主体", "", "依照国家有关法律法规和本条例规定，履行拥军优属的义务", .duty⟩
theorem rule_e28281b09d7b_2 (e : Evidence) :
    review check_e28281b09d7b_2 e = outcome check_e28281b09d7b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_2.context = .yes ∧ e.party check_e28281b09d7b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_2.action = .yes ∧ qualification check_e28281b09d7b_2 e = .yes :=
  review_iff check_e28281b09d7b_2 e
example : tests check_e28281b09d7b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三条（节选）　县级以上地方人民政府应当将拥军优属工作纳入国民经济和社会发展规划，依法保障拥军优属工作所需经费，建立军地联席会议制度，保证拥军优属工作的落实。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_3 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "将拥军优属工作纳入国民经济和社会发展规划，依法保障拥军优属工作所需经费，建立军地联席会议制度，保证拥军优属工作的落实", .duty⟩
theorem rule_e28281b09d7b_3 (e : Evidence) :
    review check_e28281b09d7b_3 e = outcome check_e28281b09d7b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_3.context = .yes ∧ e.party check_e28281b09d7b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_3.action = .yes ∧ qualification check_e28281b09d7b_3 e = .yes :=
  review_iff check_e28281b09d7b_3 e
example : tests check_e28281b09d7b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会及企业事业单位，应当落实拥军优属有关具体工作，积极开展经常性的服务活动，为军人军属等抚恤优待对象排忧解难，维护其合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会及企业事业单位，", "本分句依上下文确定的适用主体", "", "落实拥军优属有关具体工作，积极开展经常性的服务活动，为军人军属等抚恤优待对象排忧解难，维护其合法权益", .duty⟩
theorem rule_e28281b09d7b_5 (e : Evidence) :
    review check_e28281b09d7b_5 e = outcome check_e28281b09d7b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_5.context = .yes ∧ e.party check_e28281b09d7b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_5.action = .yes ∧ qualification check_e28281b09d7b_5 e = .yes :=
  review_iff check_e28281b09d7b_5 e
example : tests check_e28281b09d7b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十一条（节选）　军人服现役期间获得功勋荣誉表彰的，其入伍前户籍所在地或者家庭所在地退役军人工作主管部门应当按照规定会同有关部门，为立功受奖军人家庭送喜报，祝贺、慰问军人家庭。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_21 : Rule :=
  ⟨"军人服现役期间获得功勋荣誉表彰的", "其入伍前户籍所在地或者家庭所在地退役军人工作主管部门", "", "按照规定会同有关部门，为立功受奖军人家庭送喜报，祝贺、慰问军人家庭", .duty⟩
theorem rule_e28281b09d7b_21 (e : Evidence) :
    review check_e28281b09d7b_21 e = outcome check_e28281b09d7b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_21.context = .yes ∧ e.party check_e28281b09d7b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_21.action = .yes ∧ qualification check_e28281b09d7b_21 e = .yes :=
  review_iff check_e28281b09d7b_21 e
example : tests check_e28281b09d7b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十一条（节选）　军人配偶探亲假期间，工资、奖金照发，福利待遇不变，不得因其享受探亲假期而辞退、解聘或者解除劳动关系。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_31 : Rule :=
  ⟨"军人配偶探亲假期间，工资、奖金照发，福利待遇不变，", "本分句依上下文确定的适用主体", "", "因其享受探亲假期而辞退、解聘或者解除劳动关系", .ban⟩
theorem rule_e28281b09d7b_31 (e : Evidence) :
    review check_e28281b09d7b_31 e = outcome check_e28281b09d7b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_31.context = .yes ∧ e.party check_e28281b09d7b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_31.action = .yes ∧ qualification check_e28281b09d7b_31 e = .yes :=
  review_iff check_e28281b09d7b_31 e
example : tests check_e28281b09d7b_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十七条（节选）　烈士、因公牺牲军人、病故军人、一级至四级残疾军人的子女在接受学前教育时，教育行政部门可以在县（市、区）范围内根据法定监护人意愿安排就读相应幼儿园。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_37 : Rule :=
  ⟨"烈士、因公牺牲军人、病故军人、一级至四级残疾军人的子女在接受学前教育时", "教育行政部门", "", "在县（市、区）范围内根据法定监护人意愿安排就读相应幼儿园", .choice⟩
theorem rule_e28281b09d7b_37 (e : Evidence) :
    review check_e28281b09d7b_37 e = outcome check_e28281b09d7b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_37.context = .yes ∧ e.party check_e28281b09d7b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_37.action = .yes ∧ qualification check_e28281b09d7b_37 e = .yes :=
  review_iff check_e28281b09d7b_37 e
example : tests check_e28281b09d7b_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十八条（节选）　烈士、因公牺牲军人、病故军人、一级至四级残疾军人的子女，艰苦边远地区、高风险高危害岗位、获得功勋荣誉表彰军人的子女在接受义务教育时，教育行政部门在县（市、区）范围内可以按照其法定监护人意愿，就近优先安排学校就读。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_38 : Rule :=
  ⟨"烈士、因公牺牲军人、病故军人、一级至四级残疾军人的子女，艰苦边远地区、高风险高危害岗位、获得功勋荣誉表彰军人的子女在接受义务教育时，教育行政部门在县（市、区）范围内", "本分句依上下文确定的适用主体", "", "按照其法定监护人意愿，就近优先安排学校就读", .choice⟩
theorem rule_e28281b09d7b_38 (e : Evidence) :
    review check_e28281b09d7b_38 e = outcome check_e28281b09d7b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_38.context = .yes ∧ e.party check_e28281b09d7b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_38.action = .yes ∧ qualification check_e28281b09d7b_38 e = .yes :=
  review_iff check_e28281b09d7b_38 e
example : tests check_e28281b09d7b_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十条（节选）　省内普通高等学校应当按照国家和本省有关规定落实军人子女优待政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_40 : Rule :=
  ⟨"省内普通高等学校", "省内普通高等学校", "", "按照国家和本省有关规定落实军人子女优待政策", .duty⟩
theorem rule_e28281b09d7b_40 (e : Evidence) :
    review check_e28281b09d7b_40 e = outcome check_e28281b09d7b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_40.context = .yes ∧ e.party check_e28281b09d7b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_40.action = .yes ∧ qualification check_e28281b09d7b_40 e = .yes :=
  review_iff check_e28281b09d7b_40 e
example : tests check_e28281b09d7b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十二条（节选）　军属和烈士遗属、因公牺牲军人遗属、病故军人遗属，向地方人民政府或者有关部门申请保障性住房时，地方各级人民政府应当适当放宽其申请保障性住房的条件，具体办法由县级以上地方人民政府规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_42 : Rule :=
  ⟨"军属和烈士遗属、因公牺牲军人遗属、病故军人遗属，向地方人民政府或者有关部门申请保障性住房时", "地方各级人民政府", "", "适当放宽其申请保障性住房的条件，具体办法由县级以上地方人民政府规定", .duty⟩
theorem rule_e28281b09d7b_42 (e : Evidence) :
    review check_e28281b09d7b_42 e = outcome check_e28281b09d7b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_42.context = .yes ∧ e.party check_e28281b09d7b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_42.action = .yes ∧ qualification check_e28281b09d7b_42 e = .yes :=
  review_iff check_e28281b09d7b_42 e
example : tests check_e28281b09d7b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十七条（节选）　县级以上地方人民政府及有关部门应当按照国家有关规定，做好移交地方管理的离退休军人和残疾军人的接收、安置工作，落实离退休军人和残疾军人政治、生活待遇；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e28281b09d7b_47 : Rule :=
  ⟨"县级以上地方人民政府及有关部门", "县级以上地方人民政府及有关部门", "", "按照国家有关规定，做好移交地方管理的离退休军人和残疾军人的接收、安置工作，落实离退休军人和残疾军人政治、生活待遇", .duty⟩
theorem rule_e28281b09d7b_47 (e : Evidence) :
    review check_e28281b09d7b_47 e = outcome check_e28281b09d7b_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e28281b09d7b_47.context = .yes ∧ e.party check_e28281b09d7b_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e28281b09d7b_47.action = .yes ∧ qualification check_e28281b09d7b_47 e = .yes :=
  review_iff check_e28281b09d7b_47 e
example : tests check_e28281b09d7b_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十七条（节选）　文物建筑内配电设备、电气线路、电器选型、安装等应当符合相关规范和防火要求，并配备适用的电器火灾防控装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0463a945a8f_17 : Rule :=
  ⟨"文物建筑内配电设备、电气线路、电器选型、安装等", "本分句依上下文确定的适用主体", "", "符合相关规范和防火要求，并配备适用的电器火灾防控装置", .duty⟩
theorem rule_a0463a945a8f_17 (e : Evidence) :
    review check_a0463a945a8f_17 e = outcome check_a0463a945a8f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0463a945a8f_17.context = .yes ∧ e.party check_a0463a945a8f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0463a945a8f_17.action = .yes ∧ qualification check_a0463a945a8f_17 e = .yes :=
  review_iff check_a0463a945a8f_17 e
example : tests check_a0463a945a8f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四十八条（节选）　县级以上地方人民政府文物、工商、公安等行政部门应当依法加强文物市场监督管理，查处文物非法经营行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0463a945a8f_48 : Rule :=
  ⟨"县级以上地方人民政府文物、工商、公安等行政部门", "县级以上地方人民政府文物、工商、公安等行政部门", "依法", "加强文物市场监督管理，查处文物非法经营行为", .duty⟩
theorem rule_a0463a945a8f_48 (e : Evidence) :
    review check_a0463a945a8f_48 e = outcome check_a0463a945a8f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0463a945a8f_48.context = .yes ∧ e.party check_a0463a945a8f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0463a945a8f_48.action = .yes ∧ qualification check_a0463a945a8f_48 e = .yes :=
  review_iff check_a0463a945a8f_48 e
example : tests check_a0463a945a8f_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五十六条（节选）　景区应当制定和实施安全预警机制，建立健全旅游景区突发事件、高峰期大客流应对处置机制；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50df47bf24e8_56 : Rule :=
  ⟨"景区", "本分句依上下文确定的适用主体", "", "制定和实施安全预警机制，建立健全旅游景区突发事件、高峰期大客流应对处置机制", .duty⟩
theorem rule_50df47bf24e8_56 (e : Evidence) :
    review check_50df47bf24e8_56 e = outcome check_50df47bf24e8_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_50df47bf24e8_56.context = .yes ∧ e.party check_50df47bf24e8_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50df47bf24e8_56.action = .yes ∧ qualification check_50df47bf24e8_56 e = .yes :=
  review_iff check_50df47bf24e8_56 e
example : tests check_50df47bf24e8_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二条（节选）　凡在本省行政区域内设置、使用无线电台（站）（以下简称无线电台），研制、生产、进口、销售、维修无线电发射设备，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e46d7b36361b_2 : Rule :=
  ⟨"凡在本省行政区域内设置、使用无线电台（站）（以下简称无线电台），研制、生产、进口、销售、维修无线电发射设备，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_e46d7b36361b_2 (e : Evidence) :
    review check_e46d7b36361b_2 e = outcome check_e46d7b36361b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e46d7b36361b_2.context = .yes ∧ e.party check_e46d7b36361b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e46d7b36361b_2.action = .yes ∧ qualification check_e46d7b36361b_2 e = .yes :=
  review_iff check_e46d7b36361b_2 e
example : tests check_e46d7b36361b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第五十三条（节选）　县级以上地方人民政府有关部门以及乡（镇）人民政府、街道办事处应当按照各自职责开展临水临崖公园景区、游船轮渡码头、海滨浴场以及沿海岸线、河湖江滩、水库河塘等涉水涉险重点场所的安全风险排查，督促相关管理者设置警示标志或者采取其他合理的防范措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db4030f7699c_53 : Rule :=
  ⟨"县级以上地方人民政府有关部门以及乡（镇）人民政府、街道办事处", "县级以上地方人民政府有关部门以及乡（镇）人民政府、街道办事处", "", "按照各自职责开展临水临崖公园景区、游船轮渡码头、海滨浴场以及沿海岸线、河湖江滩、水库河塘等涉水涉险重点场所的安全风险排查，督促相关管理者设置警示标志或者采取其他合理的防范措施", .duty⟩
theorem rule_db4030f7699c_53 (e : Evidence) :
    review check_db4030f7699c_53 e = outcome check_db4030f7699c_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_db4030f7699c_53.context = .yes ∧ e.party check_db4030f7699c_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db4030f7699c_53.action = .yes ∧ qualification check_db4030f7699c_53 e = .yes :=
  review_iff check_db4030f7699c_53 e
example : tests check_db4030f7699c_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十二条（节选）　存在严重伤害或者致使未成年人面临人身安全威胁等严重侵害未成年人合法权益行为的，公安机关应当立即制止，采取申请人身安全保护令、申请撤销监护人资格等保护措施，并通知和协助民政部门或者住所地村（居）民委员会依法进行安置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db4030f7699c_62 : Rule :=
  ⟨"存在严重伤害或者致使未成年人面临人身安全威胁等严重侵害未成年人合法权益行为的", "公安机关", "立即", "制止，采取申请人身安全保护令、申请撤销监护人资格等保护措施，并通知和协助民政部门或者住所地村（居）民委员会依法进行安置", .duty⟩
theorem rule_db4030f7699c_62 (e : Evidence) :
    review check_db4030f7699c_62 e = outcome check_db4030f7699c_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_db4030f7699c_62.context = .yes ∧ e.party check_db4030f7699c_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db4030f7699c_62.action = .yes ∧ qualification check_db4030f7699c_62 e = .yes :=
  review_iff check_db4030f7699c_62 e
example : tests check_db4030f7699c_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十条（节选）　编制乡（镇）域总体规划以县（市）域规划和社会经济发展计划为依据，内容应当包括乡（镇）域内村庄和集镇的布局、性质、规模、发展方向；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75a7ddc08d4e_10 : Rule :=
  ⟨"编制乡（镇）域总体规划以县（市）域规划和社会经济发展计划为依据", "内容", "", "包括乡（镇）域内村庄和集镇的布局、性质、规模、发展方向", .duty⟩
theorem rule_75a7ddc08d4e_10 (e : Evidence) :
    review check_75a7ddc08d4e_10 e = outcome check_75a7ddc08d4e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_75a7ddc08d4e_10.context = .yes ∧ e.party check_75a7ddc08d4e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75a7ddc08d4e_10.action = .yes ∧ qualification check_75a7ddc08d4e_10 e = .yes :=
  review_iff check_75a7ddc08d4e_10 e
example : tests check_75a7ddc08d4e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十三条（节选）　村集体应当设立专户依法管理土地补偿费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4e5b9f52cc8_13 : Rule :=
  ⟨"村集体", "本分句依上下文确定的适用主体", "", "设立专户依法管理土地补偿费", .duty⟩
theorem rule_a4e5b9f52cc8_13 (e : Evidence) :
    review check_a4e5b9f52cc8_13 e = outcome check_a4e5b9f52cc8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4e5b9f52cc8_13.context = .yes ∧ e.party check_a4e5b9f52cc8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4e5b9f52cc8_13.action = .yes ∧ qualification check_a4e5b9f52cc8_13 e = .yes :=
  review_iff check_a4e5b9f52cc8_13 e
example : tests check_a4e5b9f52cc8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第八条（节选）　林木林地权属争议发生后，当事人所在地人民政府共同的上一级地方人民政府可以根据实际情况对争议山场采取临时封闭措施，并予以公告，同时书面告知有关利害关系人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d05489d519a_8 : Rule :=
  ⟨"林木林地权属争议发生后", "当事人所在地人民政府共同的上一级地方人民政府", "", "根据实际情况对争议山场采取临时封闭措施，并予以公告，同时书面告知有关利害关系人", .choice⟩
theorem rule_4d05489d519a_8 (e : Evidence) :
    review check_4d05489d519a_8 e = outcome check_4d05489d519a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d05489d519a_8.context = .yes ∧ e.party check_4d05489d519a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d05489d519a_8.action = .yes ∧ qualification check_4d05489d519a_8 e = .yes :=
  review_iff check_4d05489d519a_8 e
example : tests check_4d05489d519a_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第十三条（节选）　《中华人民共和国林权证》记载的事项，应当与林权登记簿记载的事项一致；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1c0ba6a5e92_13 : Rule :=
  ⟨"《中华人民共和国林权证》记载的事项，", "本分句依上下文确定的适用主体", "", "与林权登记簿记载的事项一致", .duty⟩
theorem rule_b1c0ba6a5e92_13 (e : Evidence) :
    review check_b1c0ba6a5e92_13 e = outcome check_b1c0ba6a5e92_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1c0ba6a5e92_13.context = .yes ∧ e.party check_b1c0ba6a5e92_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1c0ba6a5e92_13.action = .yes ∧ qualification check_b1c0ba6a5e92_13 e = .yes :=
  review_iff check_b1c0ba6a5e92_13 e
example : tests check_b1c0ba6a5e92_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二条（节选）　在本省辖区内建设和管理森林和野生动物类型自然保护区（以下简称保护区）、自然保护小区（点），应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c2a5e439b99_2 : Rule :=
  ⟨"在本省辖区内建设和管理森林和野生动物类型自然保护区（以下简称保护区）、自然保护小区（点），", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_8c2a5e439b99_2 (e : Evidence) :
    review check_8c2a5e439b99_2 e = outcome check_8c2a5e439b99_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2a5e439b99_2.context = .yes ∧ e.party check_8c2a5e439b99_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2a5e439b99_2.action = .yes ∧ qualification check_8c2a5e439b99_2 e = .yes :=
  review_iff check_8c2a5e439b99_2 e
example : tests check_8c2a5e439b99_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十三条（节选）　负责核发林木采伐许可证的部门，应当在接到采伐林木申请之日起十五日内批准核发；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16e65e9f344c_23 : Rule :=
  ⟨"负责核发林木采伐许可证的部门，", "本分句依上下文确定的适用主体", "", "在接到采伐林木申请之日起十五日内批准核发", .duty⟩
theorem rule_16e65e9f344c_23 (e : Evidence) :
    review check_16e65e9f344c_23 e = outcome check_16e65e9f344c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_23.context = .yes ∧ e.party check_16e65e9f344c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_23.action = .yes ∧ qualification check_16e65e9f344c_23 e = .yes :=
  review_iff check_16e65e9f344c_23 e
example : tests check_16e65e9f344c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十五条（节选）　伐区调查设计、木材检验精度和质量不得低于国家和省定标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16e65e9f344c_25 : Rule :=
  ⟨"伐区调查设计、木材检验精度和质量", "伐区调查设计、木材检验精度和质量", "", "低于国家和省定标准", .ban⟩
theorem rule_16e65e9f344c_25 (e : Evidence) :
    review check_16e65e9f344c_25 e = outcome check_16e65e9f344c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_25.context = .yes ∧ e.party check_16e65e9f344c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_25.action = .yes ∧ qualification check_16e65e9f344c_25 e = .yes :=
  review_iff check_16e65e9f344c_25 e
example : tests check_16e65e9f344c_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第五条（节选）　有森林防火任务的乡（镇）人民政府应当设立森林防火指挥机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7241dc953955_5 : Rule :=
  ⟨"有森林防火任务的乡（镇）人民政府", "有森林防火任务的乡（镇）人民政府", "", "设立森林防火指挥机构", .duty⟩
theorem rule_7241dc953955_5 (e : Evidence) :
    review check_7241dc953955_5 e = outcome check_7241dc953955_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7241dc953955_5.context = .yes ∧ e.party check_7241dc953955_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7241dc953955_5.action = .yes ∧ qualification check_7241dc953955_5 e = .yes :=
  review_iff check_7241dc953955_5 e
example : tests check_7241dc953955_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第七条（节选）　森林、林木、林地的经营者应当建立森林防火责任制，确定森林防火责任人，在其经营范围内承担森林防火责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7241dc953955_7 : Rule :=
  ⟨"森林、林木、林地的经营者", "森林、林木、林地的经营者", "", "建立森林防火责任制，确定森林防火责任人，在其经营范围内承担森林防火责任", .duty⟩
theorem rule_7241dc953955_7 (e : Evidence) :
    review check_7241dc953955_7 e = outcome check_7241dc953955_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7241dc953955_7.context = .yes ∧ e.party check_7241dc953955_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7241dc953955_7.action = .yes ∧ qualification check_7241dc953955_7 e = .yes :=
  review_iff check_7241dc953955_7 e
example : tests check_7241dc953955_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十七条（节选）　县、乡级人民政府和其他有关单位、经营者，应当为专业和群众森林火灾扑救队伍人员投保人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7241dc953955_37 : Rule :=
  ⟨"县、乡级人民政府和其他有关单位、经营者，", "本分句依上下文确定的适用主体", "", "为专业和群众森林火灾扑救队伍人员投保人身意外伤害保险", .duty⟩
theorem rule_7241dc953955_37 (e : Evidence) :
    review check_7241dc953955_37 e = outcome check_7241dc953955_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7241dc953955_37.context = .yes ∧ e.party check_7241dc953955_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7241dc953955_37.action = .yes ∧ qualification check_7241dc953955_37 e = .yes :=
  review_iff check_7241dc953955_37 e
example : tests check_7241dc953955_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十二条（节选）　在城村汉城遗址保护区内，除按照规划建设保护设施和公用设施外，不得增建其他设施；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bc4ca759e9e_12 : Rule :=
  ⟨"在城村汉城遗址保护区内，除按照规划建设保护设施和公用设施外，", "本分句依上下文确定的适用主体", "", "增建其他设施", .ban⟩
theorem rule_0bc4ca759e9e_12 (e : Evidence) :
    review check_0bc4ca759e9e_12 e = outcome check_0bc4ca759e9e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bc4ca759e9e_12.context = .yes ∧ e.party check_0bc4ca759e9e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bc4ca759e9e_12.action = .yes ∧ qualification check_0bc4ca759e9e_12 e = .yes :=
  review_iff check_0bc4ca759e9e_12 e
example : tests check_0bc4ca759e9e_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十八条（节选）　武夷山世界遗产所在地的县级以上地方人民政府，应当根据生态保护的需要和社会经济发展的实际，逐步外迁并妥善安置生物多样性分布典型区域内的居民，减轻人为活动对生态造成影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bc4ca759e9e_28 : Rule :=
  ⟨"武夷山世界遗产所在地的县级以上地方人民政府，", "本分句依上下文确定的适用主体", "", "根据生态保护的需要和社会经济发展的实际，逐步外迁并妥善安置生物多样性分布典型区域内的居民，减轻人为活动对生态造成影响", .duty⟩
theorem rule_0bc4ca759e9e_28 (e : Evidence) :
    review check_0bc4ca759e9e_28 e = outcome check_0bc4ca759e9e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bc4ca759e9e_28.context = .yes ∧ e.party check_0bc4ca759e9e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bc4ca759e9e_28.action = .yes ∧ qualification check_0bc4ca759e9e_28 e = .yes :=
  review_iff check_0bc4ca759e9e_28 e
example : tests check_0bc4ca759e9e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十二条（节选）　符合武夷山国家公园规划的建设项目和确需改造、修缮、维护的项目，所在地设区的市、县（市、区）人民政府及其有关行政主管部门应当征求国家公园管理机构意见，依法审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3111ea86d4ef_12 : Rule :=
  ⟨"符合武夷山国家公园规划的建设项目和确需改造、修缮、维护的项目", "所在地设区的市、县（市、区）人民政府及其有关行政主管部门", "", "征求国家公园管理机构意见，依法审批", .duty⟩
theorem rule_3111ea86d4ef_12 (e : Evidence) :
    review check_3111ea86d4ef_12 e = outcome check_3111ea86d4ef_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3111ea86d4ef_12.context = .yes ∧ e.party check_3111ea86d4ef_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3111ea86d4ef_12.action = .yes ∧ qualification check_3111ea86d4ef_12 e = .yes :=
  review_iff check_3111ea86d4ef_12 e
example : tests check_3111ea86d4ef_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十条（节选）　武夷山国家公园管理机构应当采取便利措施方便国家公园内的原住居民通行，具体管理办法由国家公园管理机构会同国家公园所在地设区的市人民政府制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3111ea86d4ef_30 : Rule :=
  ⟨"武夷山国家公园管理机构", "武夷山国家公园管理机构", "", "采取便利措施方便国家公园内的原住居民通行，具体管理办法由国家公园管理机构会同国家公园所在地设区的市人民政府制定", .duty⟩
theorem rule_3111ea86d4ef_30 (e : Evidence) :
    review check_3111ea86d4ef_30 e = outcome check_3111ea86d4ef_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3111ea86d4ef_30.context = .yes ∧ e.party check_3111ea86d4ef_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3111ea86d4ef_30.action = .yes ∧ qualification check_3111ea86d4ef_30 e = .yes :=
  review_iff check_3111ea86d4ef_30 e
example : tests check_3111ea86d4ef_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第三十二条（节选）　县级以上地方人民政府科技部门应当推动科技特派员制度创新发展，通过订单式选派等方式选派科技特派员，为民营经济组织开展技术攻关、成果转化、人才培养等提供服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7598e0f34fdd_32 : Rule :=
  ⟨"县级以上地方人民政府科技部门", "县级以上地方人民政府科技部门", "", "推动科技特派员制度创新发展，通过订单式选派等方式选派科技特派员，为民营经济组织开展技术攻关、成果转化、人才培养等提供服务", .duty⟩
theorem rule_7598e0f34fdd_32 (e : Evidence) :
    review check_7598e0f34fdd_32 e = outcome check_7598e0f34fdd_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7598e0f34fdd_32.context = .yes ∧ e.party check_7598e0f34fdd_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7598e0f34fdd_32.action = .yes ∧ qualification check_7598e0f34fdd_32 e = .yes :=
  review_iff check_7598e0f34fdd_32 e
example : tests check_7598e0f34fdd_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第四十九条（节选）　县级以上地方人民政府及其有关部门，共产主义青年团、工商业联合会以及其他人民团体，应当加强民营经济组织经营者的法治教育，并根据民营经济组织需求，组织或者会同相关机构举办培训教育，重点培养领军企业家和新生代企业家，协助其提升能力素质，推动民营经济组织健康、可持续发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7598e0f34fdd_49 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门，共产主义青年团、工商业联合会以及其他人民团体，", "本分句依上下文确定的适用主体", "", "加强民营经济组织经营者的法治教育，并根据民营经济组织需求，组织或者会同相关机构举办培训教育，重点培养领军企业家和新生代企业家，协助其提升能力素质，推动民营经济组织健康、可持续发展", .duty⟩
theorem rule_7598e0f34fdd_49 (e : Evidence) :
    review check_7598e0f34fdd_49 e = outcome check_7598e0f34fdd_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_7598e0f34fdd_49.context = .yes ∧ e.party check_7598e0f34fdd_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7598e0f34fdd_49.action = .yes ∧ qualification check_7598e0f34fdd_49 e = .yes :=
  review_iff check_7598e0f34fdd_49 e
example : tests check_7598e0f34fdd_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十三条（节选）　县级以上地方人民政府应当组织有关部门加强防雷知识宣传，提高城乡居民的自身防护能力，完善农村中小学校舍雷电防护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff2f7382de5_23 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "组织有关部门加强防雷知识宣传，提高城乡居民的自身防护能力，完善农村中小学校舍雷电防护装置", .duty⟩
theorem rule_3ff2f7382de5_23 (e : Evidence) :
    review check_3ff2f7382de5_23 e = outcome check_3ff2f7382de5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff2f7382de5_23.context = .yes ∧ e.party check_3ff2f7382de5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff2f7382de5_23.action = .yes ∧ qualification check_3ff2f7382de5_23 e = .yes :=
  review_iff check_3ff2f7382de5_23 e
example : tests check_3ff2f7382de5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十六条（节选）　国家机关、社会团体、企业、事业单位、住宅区的物业服务企业或者未聘物业服务企业的业主应当做好本单位或者物业服务区域内雷电防护装置的日常检查、维护工作，并做好记录，存档备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff2f7382de5_26 : Rule :=
  ⟨"国家机关、社会团体、企业、事业单位、住宅区的物业服务企业或者未聘物业服务企业的业主", "国家机关、社会团体、企业、事业单位、住宅区的物业服务企业或者未聘物业服务企业的业主", "", "做好本单位或者物业服务区域内雷电防护装置的日常检查、维护工作，并做好记录，存档备查", .duty⟩
theorem rule_3ff2f7382de5_26 (e : Evidence) :
    review check_3ff2f7382de5_26 e = outcome check_3ff2f7382de5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff2f7382de5_26.context = .yes ∧ e.party check_3ff2f7382de5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff2f7382de5_26.action = .yes ∧ qualification check_3ff2f7382de5_26 e = .yes :=
  review_iff check_3ff2f7382de5_26 e
example : tests check_3ff2f7382de5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十四条（节选）　地方各级人民政府应当合理开发利用水土资源，加强自然生态系统保护和修复工作，按照水土保持规划，采取封育保护、自然修复等措施，组织单位和个人植树造林，扩大森林覆盖面积，提高森林质量，增加和保护植被；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b2492101078_14 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "", "合理开发利用水土资源，加强自然生态系统保护和修复工作，按照水土保持规划，采取封育保护、自然修复等措施，组织单位和个人植树造林，扩大森林覆盖面积，提高森林质量，增加和保护植被", .duty⟩
theorem rule_2b2492101078_14 (e : Evidence) :
    review check_2b2492101078_14 e = outcome check_2b2492101078_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b2492101078_14.context = .yes ∧ e.party check_2b2492101078_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b2492101078_14.action = .yes ∧ qualification check_2b2492101078_14 e = .yes :=
  review_iff check_2b2492101078_14 e
example : tests check_2b2492101078_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第二十九条（节选）　生活污水不得排入雨水收集管网。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b68f96ee18c7_29 : Rule :=
  ⟨"生活污水", "本分句依上下文确定的适用主体", "", "排入雨水收集管网", .ban⟩
theorem rule_b68f96ee18c7_29 (e : Evidence) :
    review check_b68f96ee18c7_29 e = outcome check_b68f96ee18c7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b68f96ee18c7_29.context = .yes ∧ e.party check_b68f96ee18c7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b68f96ee18c7_29.action = .yes ∧ qualification check_b68f96ee18c7_29 e = .yes :=
  review_iff check_b68f96ee18c7_29 e
example : tests check_b68f96ee18c7_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十二条（节选）　设区的市、县（市、区）人民政府应当针对本行政区域水源地突发环境事件的特点，构建风险源、连接水体、取水口三级应急防控体系，完善风险防控措施，储备应急装备和物资。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b68f96ee18c7_52 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "针对本行政区域水源地突发环境事件的特点，构建风险源、连接水体、取水口三级应急防控体系，完善风险防控措施，储备应急装备和物资", .duty⟩
theorem rule_b68f96ee18c7_52 (e : Evidence) :
    review check_b68f96ee18c7_52 e = outcome check_b68f96ee18c7_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b68f96ee18c7_52.context = .yes ∧ e.party check_b68f96ee18c7_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b68f96ee18c7_52.action = .yes ∧ qualification check_b68f96ee18c7_52 e = .yes :=
  review_iff check_b68f96ee18c7_52 e
example : tests check_b68f96ee18c7_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十九条（节选）　县级以上地方人民政府应当将划定的饮用水水源保护区以及确定的管理单位目录向社会公布，并组织生态环境、水行政、自然资源、林业、农业农村、住房和城乡建设、卫生健康等有关部门以及所在地乡（镇）人民政府，按照各自职责加强饮用水水源保护区的日常监管，落实日常管理责任，建立巡查制度，及时发现并查处影响水源安全的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2cd644869775_19 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "将划定的饮用水水源保护区以及确定的管理单位目录向社会公布，并组织生态环境、水行政、自然资源、林业、农业农村、住房和城乡建设、卫生健康等有关部门以及所在地乡（镇）人民政府，按照各自职责加强饮用水水源保护区的日常监管，落实日常管理责任，建立巡查制度，及时发现并查处影响水源安全的行为", .duty⟩
theorem rule_2cd644869775_19 (e : Evidence) :
    review check_2cd644869775_19 e = outcome check_2cd644869775_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cd644869775_19.context = .yes ∧ e.party check_2cd644869775_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cd644869775_19.action = .yes ∧ qualification check_2cd644869775_19 e = .yes :=
  review_iff check_2cd644869775_19 e
example : tests check_2cd644869775_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十八条（节选）　在河道管理范围内的拦水、蓄水工程应当按照调度方案运行，保证河道合理生态流量，保护河道生态环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_798fa7fb70fa_28 : Rule :=
  ⟨"在河道管理范围内的拦水、蓄水工程", "本分句依上下文确定的适用主体", "", "按照调度方案运行，保证河道合理生态流量，保护河道生态环境", .duty⟩
theorem rule_798fa7fb70fa_28 (e : Evidence) :
    review check_798fa7fb70fa_28 e = outcome check_798fa7fb70fa_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_798fa7fb70fa_28.context = .yes ∧ e.party check_798fa7fb70fa_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798fa7fb70fa_28.action = .yes ∧ qualification check_798fa7fb70fa_28 e = .yes :=
  review_iff check_798fa7fb70fa_28 e
example : tests check_798fa7fb70fa_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十条（节选）　防护林建设应当以营造沿海基干林带和沿海农田林网为重点，建立木麻黄、红树林、相思树等多树种、多层次、多效益的防护林体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dadd7591e1dd_10 : Rule :=
  ⟨"防护林建设", "防护林建设", "", "以营造沿海基干林带和沿海农田林网为重点，建立木麻黄、红树林、相思树等多树种、多层次、多效益的防护林体系", .duty⟩
theorem rule_dadd7591e1dd_10 (e : Evidence) :
    review check_dadd7591e1dd_10 e = outcome check_dadd7591e1dd_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_dadd7591e1dd_10.context = .yes ∧ e.party check_dadd7591e1dd_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dadd7591e1dd_10.action = .yes ∧ qualification check_dadd7591e1dd_10 e = .yes :=
  review_iff check_dadd7591e1dd_10 e
example : tests check_dadd7591e1dd_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十五条（节选）　沿海地方各级人民政府及其有关部门在防护林规划范围内安排的水土保持、水利、港口、码头建设等项目投资，应当根据项目规模及防护需要，安排资金用于防护林建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dadd7591e1dd_15 : Rule :=
  ⟨"沿海地方各级人民政府及其有关部门在防护林规划范围内安排的水土保持、水利、港口、码头建设等项目投资，", "本分句依上下文确定的适用主体", "", "根据项目规模及防护需要，安排资金用于防护林建设", .duty⟩
theorem rule_dadd7591e1dd_15 (e : Evidence) :
    review check_dadd7591e1dd_15 e = outcome check_dadd7591e1dd_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_dadd7591e1dd_15.context = .yes ∧ e.party check_dadd7591e1dd_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dadd7591e1dd_15.action = .yes ∧ qualification check_dadd7591e1dd_15 e = .yes :=
  review_iff check_dadd7591e1dd_15 e
example : tests check_dadd7591e1dd_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二条（节选）　在本省从事浅海、滩涂水产增养殖的单位和个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9b5488f0aca_2 : Rule :=
  ⟨"在本省从事浅海、滩涂水产增养殖的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_c9b5488f0aca_2 (e : Evidence) :
    review check_c9b5488f0aca_2 e = outcome check_c9b5488f0aca_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b5488f0aca_2.context = .yes ∧ e.party check_c9b5488f0aca_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b5488f0aca_2.action = .yes ∧ qualification check_c9b5488f0aca_2 e = .yes :=
  review_iff check_c9b5488f0aca_2 e
example : tests check_c9b5488f0aca_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十九条（节选）　单位和个人使用海域的，应当按照国家规定缴纳海域使用金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d90097a694d_29 : Rule :=
  ⟨"单位和个人使用海域的，", "本分句依上下文确定的适用主体", "", "按照国家规定缴纳海域使用金", .duty⟩
theorem rule_5d90097a694d_29 (e : Evidence) :
    review check_5d90097a694d_29 e = outcome check_5d90097a694d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d90097a694d_29.context = .yes ∧ e.party check_5d90097a694d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d90097a694d_29.action = .yes ∧ qualification check_5d90097a694d_29 e = .yes :=
  review_iff check_5d90097a694d_29 e
example : tests check_5d90097a694d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十二条（节选）　公安机关应当加强海岸区域旅馆、民宿、网约房、洗浴场所、休闲露营地、房车露营基地等留宿场所治安管理，督促经营性留宿场所经营者依法核验、登记并报备入住人员的身份信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a297d8fe7c6_12 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强海岸区域旅馆、民宿、网约房、洗浴场所、休闲露营地、房车露营基地等留宿场所治安管理，督促经营性留宿场所经营者依法核验、登记并报备入住人员的身份信息", .duty⟩
theorem rule_2a297d8fe7c6_12 (e : Evidence) :
    review check_2a297d8fe7c6_12 e = outcome check_2a297d8fe7c6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a297d8fe7c6_12.context = .yes ∧ e.party check_2a297d8fe7c6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a297d8fe7c6_12.action = .yes ∧ qualification check_2a297d8fe7c6_12 e = .yes :=
  review_iff check_2a297d8fe7c6_12 e
example : tests check_2a297d8fe7c6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十一条（节选）　新建、改建、扩建海岸、海洋工程建设项目必须符合海洋功能区划和海洋环境保护规划，并采取措施保护海洋资源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_827a225daf50_21 : Rule :=
  ⟨"新建、改建、扩建海岸、海洋工程建设项目", "新建、改建、扩建海岸、海洋工程建设项目", "", "符合海洋功能区划和海洋环境保护规划，并采取措施保护海洋资源", .duty⟩
theorem rule_827a225daf50_21 (e : Evidence) :
    review check_827a225daf50_21 e = outcome check_827a225daf50_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_827a225daf50_21.context = .yes ∧ e.party check_827a225daf50_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_827a225daf50_21.action = .yes ∧ qualification check_827a225daf50_21 e = .yes :=
  review_iff check_827a225daf50_21 e
example : tests check_827a225daf50_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十五条（节选）　在港内从事油料补给和残油、污油水接收处理的船舶，应当依法办理油污损害民事责任保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_827a225daf50_25 : Rule :=
  ⟨"在港内从事油料补给和残油、污油水接收处理的船舶，", "本分句依上下文确定的适用主体", "依法", "办理油污损害民事责任保险", .duty⟩
theorem rule_827a225daf50_25 (e : Evidence) :
    review check_827a225daf50_25 e = outcome check_827a225daf50_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_827a225daf50_25.context = .yes ∧ e.party check_827a225daf50_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_827a225daf50_25.action = .yes ∧ qualification check_827a225daf50_25 e = .yes :=
  review_iff check_827a225daf50_25 e
example : tests check_827a225daf50_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五十条（节选）　县级以上地方人民政府及其财政、地方金融监管、发展和改革、工业和信息化、科技、海洋渔业等主管部门应当提供财政、金融等政策支持海洋经济发展，引导社会资本参与海洋经济领域重大项目建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ce44fbded7_50 : Rule :=
  ⟨"县级以上地方人民政府及其财政、地方金融监管、发展和改革、工业和信息化、科技、海洋渔业等主管部门", "县级以上地方人民政府及其财政、地方金融监管、发展和改革、工业和信息化、科技、海洋渔业等主管部门", "", "提供财政、金融等政策支持海洋经济发展，引导社会资本参与海洋经济领域重大项目建设", .duty⟩
theorem rule_94ce44fbded7_50 (e : Evidence) :
    review check_94ce44fbded7_50 e = outcome check_94ce44fbded7_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ce44fbded7_50.context = .yes ∧ e.party check_94ce44fbded7_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ce44fbded7_50.action = .yes ∧ qualification check_94ce44fbded7_50 e = .yes :=
  review_iff check_94ce44fbded7_50 e
example : tests check_94ce44fbded7_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十四条（节选）　公安派出所按照国务院公安部门的规定，可以负责日常消防监督检查、开展消防宣传教育。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef8e53219b83_14 : Rule :=
  ⟨"公安派出所按照国务院公安部门的规定，", "本分句依上下文确定的适用主体", "", "负责日常消防监督检查、开展消防宣传教育", .choice⟩
theorem rule_ef8e53219b83_14 (e : Evidence) :
    review check_ef8e53219b83_14 e = outcome check_ef8e53219b83_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_14.context = .yes ∧ e.party check_ef8e53219b83_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_14.action = .yes ∧ qualification check_ef8e53219b83_14 e = .yes :=
  review_iff check_ef8e53219b83_14 e
example : tests check_ef8e53219b83_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三十九条（节选）　设有消防控制室的管理单位，应当按照国家标准执行二十四小时双人值班制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef8e53219b83_39 : Rule :=
  ⟨"设有消防控制室的管理单位，", "本分句依上下文确定的适用主体", "", "按照国家标准执行二十四小时双人值班制度", .duty⟩
theorem rule_ef8e53219b83_39 (e : Evidence) :
    review check_ef8e53219b83_39 e = outcome check_ef8e53219b83_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_39.context = .yes ∧ e.party check_ef8e53219b83_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_39.action = .yes ∧ qualification check_ef8e53219b83_39 e = .yes :=
  review_iff check_ef8e53219b83_39 e
example : tests check_ef8e53219b83_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三十二条（节选）　渔业船舶经营者应当建立船舶航行、作业和停泊的安全保障制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e15f6fdb746a_32 : Rule :=
  ⟨"渔业船舶经营者", "渔业船舶经营者", "", "建立船舶航行、作业和停泊的安全保障制度", .duty⟩
theorem rule_e15f6fdb746a_32 (e : Evidence) :
    review check_e15f6fdb746a_32 e = outcome check_e15f6fdb746a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e15f6fdb746a_32.context = .yes ∧ e.party check_e15f6fdb746a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e15f6fdb746a_32.action = .yes ∧ qualification check_e15f6fdb746a_32 e = .yes :=
  review_iff check_e15f6fdb746a_32 e
example : tests check_e15f6fdb746a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第五条（节选）　港口总体规划应当符合港口布局规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ab1fd097ab2_5 : Rule :=
  ⟨"港口总体规划", "港口总体规划", "", "符合港口布局规划", .duty⟩
theorem rule_5ab1fd097ab2_5 (e : Evidence) :
    review check_5ab1fd097ab2_5 e = outcome check_5ab1fd097ab2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ab1fd097ab2_5.context = .yes ∧ e.party check_5ab1fd097ab2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ab1fd097ab2_5.action = .yes ∧ qualification check_5ab1fd097ab2_5 e = .yes :=
  review_iff check_5ab1fd097ab2_5 e
example : tests check_5ab1fd097ab2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十七条（节选）　在港区内，对货物实施卫生除害处理的，应当在港口行政管理部门批准的专用场所实施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ab1fd097ab2_27 : Rule :=
  ⟨"在港区内，对货物实施卫生除害处理的，", "本分句依上下文确定的适用主体", "", "在港口行政管理部门批准的专用场所实施", .duty⟩
theorem rule_5ab1fd097ab2_27 (e : Evidence) :
    review check_5ab1fd097ab2_27 e = outcome check_5ab1fd097ab2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ab1fd097ab2_27.context = .yes ∧ e.party check_5ab1fd097ab2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ab1fd097ab2_27.action = .yes ∧ qualification check_5ab1fd097ab2_27 e = .yes :=
  review_iff check_5ab1fd097ab2_27 e
example : tests check_5ab1fd097ab2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十四条（节选）　燃气经营者发现燃气安全事故或者接到燃气安全事故报告时，应当立即组织抢修抢险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1289ae3a3fe4_54 : Rule :=
  ⟨"燃气经营者发现燃气安全事故或者接到燃气安全事故报告时，", "本分句依上下文确定的适用主体", "立即", "组织抢修抢险", .duty⟩
theorem rule_1289ae3a3fe4_54 (e : Evidence) :
    review check_1289ae3a3fe4_54 e = outcome check_1289ae3a3fe4_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_1289ae3a3fe4_54.context = .yes ∧ e.party check_1289ae3a3fe4_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1289ae3a3fe4_54.action = .yes ∧ qualification check_1289ae3a3fe4_54 e = .yes :=
  review_iff check_1289ae3a3fe4_54 e
example : tests check_1289ae3a3fe4_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第六十五条（节选）　鼓励具备条件的老旧住宅小区结合改造整治，依法建设经营性用房、车位（库），经营收益归全体业主共有，可以纳入专项维修资金管理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52156570acf2_65 : Rule :=
  ⟨"鼓励具备条件的老旧住宅小区结合改造整治，依法建设经营性用房、车位（库），经营收益归全体业主共有，", "本分句依上下文确定的适用主体", "", "纳入专项维修资金管理", .choice⟩
theorem rule_52156570acf2_65 (e : Evidence) :
    review check_52156570acf2_65 e = outcome check_52156570acf2_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_52156570acf2_65.context = .yes ∧ e.party check_52156570acf2_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52156570acf2_65.action = .yes ∧ qualification check_52156570acf2_65 e = .yes :=
  review_iff check_52156570acf2_65 e
example : tests check_52156570acf2_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第二十九条（节选）　运输牲畜产品的运载工具应当安全、无害，防止牲畜产品污染，并符合保证牲畜产品安全所需的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f61940fa982d_29 : Rule :=
  ⟨"运输牲畜产品的运载工具", "本分句依上下文确定的适用主体", "", "安全、无害，防止牲畜产品污染，并符合保证牲畜产品安全所需的条件", .duty⟩
theorem rule_f61940fa982d_29 (e : Evidence) :
    review check_f61940fa982d_29 e = outcome check_f61940fa982d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f61940fa982d_29.context = .yes ∧ e.party check_f61940fa982d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f61940fa982d_29.action = .yes ∧ qualification check_f61940fa982d_29 e = .yes :=
  review_iff check_f61940fa982d_29 e
example : tests check_f61940fa982d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十三条（节选）　销售种猪、晚阉猪、种公羊等牲畜产品，销售者应当在销售场所或者网络销售平台显著位置以显著形式告知消费者。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f61940fa982d_33 : Rule :=
  ⟨"销售种猪、晚阉猪、种公羊等牲畜产品，销售者", "本分句依上下文确定的适用主体", "", "在销售场所或者网络销售平台显著位置以显著形式告知消费者", .duty⟩
theorem rule_f61940fa982d_33 (e : Evidence) :
    review check_f61940fa982d_33 e = outcome check_f61940fa982d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f61940fa982d_33.context = .yes ∧ e.party check_f61940fa982d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f61940fa982d_33.action = .yes ∧ qualification check_f61940fa982d_33 e = .yes :=
  review_iff check_f61940fa982d_33 e
example : tests check_f61940fa982d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三条（节选）　工商、文化、体育、卫生、劳动、经贸、交通、物价、环保、新闻出版等行政部门，应当按照各自职责配合公安机关做好特种行业、公共场所的治安管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4cdc9040c4a_3 : Rule :=
  ⟨"工商、文化、体育、卫生、劳动、经贸、交通、物价、环保、新闻出版等行政部门，", "本分句依上下文确定的适用主体", "", "按照各自职责配合公安机关做好特种行业、公共场所的治安管理工作", .duty⟩
theorem rule_c4cdc9040c4a_3 (e : Evidence) :
    review check_c4cdc9040c4a_3 e = outcome check_c4cdc9040c4a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_3.context = .yes ∧ e.party check_c4cdc9040c4a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_3.action = .yes ∧ qualification check_c4cdc9040c4a_3 e = .yes :=
  review_iff check_c4cdc9040c4a_3 e
example : tests check_c4cdc9040c4a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十三条（节选）　举办大型公众性的文体、商贸、庆典、展览等活动，主办或者承办单位应当在举办活动十五日前向所在地县级以上公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4cdc9040c4a_13 : Rule :=
  ⟨"举办大型公众性的文体、商贸、庆典、展览等活动", "主办或者承办单位", "", "在举办活动十五日前向所在地县级以上公安机关报告", .duty⟩
theorem rule_c4cdc9040c4a_13 (e : Evidence) :
    review check_c4cdc9040c4a_13 e = outcome check_c4cdc9040c4a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_13.context = .yes ∧ e.party check_c4cdc9040c4a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_13.action = .yes ∧ qualification check_c4cdc9040c4a_13 e = .yes :=
  review_iff check_c4cdc9040c4a_13 e
example : tests check_c4cdc9040c4a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十六条（节选）　领取许可证的特种行业、公共场所停业或者变更名称、法定代表人、经营范围、经营地点的，经营单位或者个人应当在十五日内，向原发证的公安机关办理许可证注销或者变更手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4cdc9040c4a_16 : Rule :=
  ⟨"领取许可证的特种行业、公共场所停业或者变更名称、法定代表人、经营范围、经营地点的", "经营单位或者个人", "", "在十五日内，向原发证的公安机关办理许可证注销或者变更手续", .duty⟩
theorem rule_c4cdc9040c4a_16 (e : Evidence) :
    review check_c4cdc9040c4a_16 e = outcome check_c4cdc9040c4a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_16.context = .yes ∧ e.party check_c4cdc9040c4a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_16.action = .yes ∧ qualification check_c4cdc9040c4a_16 e = .yes :=
  review_iff check_c4cdc9040c4a_16 e
example : tests check_c4cdc9040c4a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十四条（节选）　治安责任人和保安人员、治安保卫人员应当履行治安责任，防范治安灾害事故、治安事件和违法犯罪活动的发生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4cdc9040c4a_24 : Rule :=
  ⟨"治安责任人和保安人员、治安保卫人员", "治安责任人和保安人员、治安保卫人员", "", "履行治安责任，防范治安灾害事故、治安事件和违法犯罪活动的发生", .duty⟩
theorem rule_c4cdc9040c4a_24 (e : Evidence) :
    review check_c4cdc9040c4a_24 e = outcome check_c4cdc9040c4a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_24.context = .yes ∧ e.party check_c4cdc9040c4a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_24.action = .yes ∧ qualification check_c4cdc9040c4a_24 e = .yes :=
  review_iff check_c4cdc9040c4a_24 e
example : tests check_c4cdc9040c4a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第八条（节选）　国家机关、社会团体、企业事业等单位每年应当至少组织一次献血活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87af5dab2e76_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业等单位每年", "本分句依上下文确定的适用主体", "", "至少组织一次献血活动", .duty⟩
theorem rule_87af5dab2e76_8 (e : Evidence) :
    review check_87af5dab2e76_8 e = outcome check_87af5dab2e76_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_87af5dab2e76_8.context = .yes ∧ e.party check_87af5dab2e76_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87af5dab2e76_8.action = .yes ∧ qualification check_87af5dab2e76_8 e = .yes :=
  review_iff check_87af5dab2e76_8 e
example : tests check_87af5dab2e76_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十二条（节选）　任何单位和个人不得擅自阻止流动献血车的停靠，干扰和妨碍流动献血车的正常工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87af5dab2e76_12 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "阻止流动献血车的停靠，干扰和妨碍流动献血车的正常工作", .ban⟩
theorem rule_87af5dab2e76_12 (e : Evidence) :
    review check_87af5dab2e76_12 e = outcome check_87af5dab2e76_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_87af5dab2e76_12.context = .yes ∧ e.party check_87af5dab2e76_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87af5dab2e76_12.action = .yes ∧ qualification check_87af5dab2e76_12 e = .yes :=
  review_iff check_87af5dab2e76_12 e
example : tests check_87af5dab2e76_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十六条（节选）　医疗机构应当积极采用成分输血、自体输血、节血或者零输血手术等先进技术，提高科学用血水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87af5dab2e76_16 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "积极采用成分输血、自体输血、节血或者零输血手术等先进技术，提高科学用血水平", .duty⟩
theorem rule_87af5dab2e76_16 (e : Evidence) :
    review check_87af5dab2e76_16 e = outcome check_87af5dab2e76_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_87af5dab2e76_16.context = .yes ∧ e.party check_87af5dab2e76_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87af5dab2e76_16.action = .yes ∧ qualification check_87af5dab2e76_16 e = .yes :=
  review_iff check_87af5dab2e76_16 e
example : tests check_87af5dab2e76_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十七条（节选）　生态公益林经依法批准，可以进行抚育和更新性质的采伐。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4396bc09c9d_27 : Rule :=
  ⟨"生态公益林经依法批准，", "本分句依上下文确定的适用主体", "", "进行抚育和更新性质的采伐", .choice⟩
theorem rule_f4396bc09c9d_27 (e : Evidence) :
    review check_f4396bc09c9d_27 e = outcome check_f4396bc09c9d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4396bc09c9d_27.context = .yes ∧ e.party check_f4396bc09c9d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4396bc09c9d_27.action = .yes ∧ qualification check_f4396bc09c9d_27 e = .yes :=
  review_iff check_f4396bc09c9d_27 e
example : tests check_f4396bc09c9d_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第二十七条（节选）　县级以上地方人民政府农业、林业、水利、海洋渔业、生态环境等主管部门应当加强生物多样性保护，建立生物多样性数据库，健全生物多样性保护协调工作机制，实施生物多样性保护行动计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6d04900bfbf_27 : Rule :=
  ⟨"县级以上地方人民政府农业、林业、水利、海洋渔业、生态环境等主管部门", "县级以上地方人民政府农业、林业、水利、海洋渔业、生态环境等主管部门", "", "加强生物多样性保护，建立生物多样性数据库，健全生物多样性保护协调工作机制，实施生物多样性保护行动计划", .duty⟩
theorem rule_a6d04900bfbf_27 (e : Evidence) :
    review check_a6d04900bfbf_27 e = outcome check_a6d04900bfbf_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6d04900bfbf_27.context = .yes ∧ e.party check_a6d04900bfbf_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6d04900bfbf_27.action = .yes ∧ qualification check_a6d04900bfbf_27 e = .yes :=
  review_iff check_a6d04900bfbf_27 e
example : tests check_a6d04900bfbf_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第四十二条（节选）　县级以上地方人民政府应当依法划定畜禽禁养区；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_476cf185ee3b_42 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "依法", "划定畜禽禁养区", .duty⟩
theorem rule_476cf185ee3b_42 (e : Evidence) :
    review check_476cf185ee3b_42 e = outcome check_476cf185ee3b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_476cf185ee3b_42.context = .yes ∧ e.party check_476cf185ee3b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476cf185ee3b_42.action = .yes ∧ qualification check_476cf185ee3b_42 e = .yes :=
  review_iff check_476cf185ee3b_42 e
example : tests check_476cf185ee3b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第五条（节选）　任何单位和个人都不得破坏电力设施和供用电秩序；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3195043a382_5 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "破坏电力设施和供用电秩序", .ban⟩
theorem rule_e3195043a382_5 (e : Evidence) :
    review check_e3195043a382_5 e = outcome check_e3195043a382_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3195043a382_5.context = .yes ∧ e.party check_e3195043a382_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3195043a382_5.action = .yes ∧ qualification check_e3195043a382_5 e = .yes :=
  review_iff check_e3195043a382_5 e
example : tests check_e3195043a382_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十九条（节选）　发生危及电力设施安全的突发事件，电力设施产权人或者管理人可以先行采取修剪、砍伐树木、中断供电以及其他必要的安全措施，防止事故发生或者最大程度减轻事故危害，并在规定时间内向有关行政管理部门报告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3195043a382_19 : Rule :=
  ⟨"发生危及电力设施安全的突发事件", "电力设施产权人或者管理人", "", "先行采取修剪、砍伐树木、中断供电以及其他必要的安全措施，防止事故发生或者最大程度减轻事故危害，并在规定时间内向有关行政管理部门报告", .choice⟩
theorem rule_e3195043a382_19 (e : Evidence) :
    review check_e3195043a382_19 e = outcome check_e3195043a382_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3195043a382_19.context = .yes ∧ e.party check_e3195043a382_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3195043a382_19.action = .yes ∧ qualification check_e3195043a382_19 e = .yes :=
  review_iff check_e3195043a382_19 e
example : tests check_e3195043a382_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十二条（节选）　邮政、快递企业应当建立并执行收寄验视制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_573f0acfc483_22 : Rule :=
  ⟨"邮政、快递企业", "邮政、快递企业", "", "建立并执行收寄验视制度", .duty⟩
theorem rule_573f0acfc483_22 (e : Evidence) :
    review check_573f0acfc483_22 e = outcome check_573f0acfc483_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_22.context = .yes ∧ e.party check_573f0acfc483_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_22.action = .yes ∧ qualification check_573f0acfc483_22 e = .yes :=
  review_iff check_573f0acfc483_22 e
example : tests check_573f0acfc483_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十三条（节选）　经国家、省级审定和登记的农作物品种应当依法向相关指定机构送交品种标准样品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8bdf4ba8a836_13 : Rule :=
  ⟨"经国家、省级审定和登记的农作物品种", "本分句依上下文确定的适用主体", "依法", "向相关指定机构送交品种标准样品", .duty⟩
theorem rule_8bdf4ba8a836_13 (e : Evidence) :
    review check_8bdf4ba8a836_13 e = outcome check_8bdf4ba8a836_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bdf4ba8a836_13.context = .yes ∧ e.party check_8bdf4ba8a836_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bdf4ba8a836_13.action = .yes ∧ qualification check_8bdf4ba8a836_13 e = .yes :=
  review_iff check_8bdf4ba8a836_13 e
example : tests check_8bdf4ba8a836_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十六条（节选）　引种具有植物新品种权的品种，应当经过品种权人书面同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8bdf4ba8a836_16 : Rule :=
  ⟨"引种具有植物新品种权的品种，", "本分句依上下文确定的适用主体", "", "经过品种权人书面同意", .duty⟩
theorem rule_8bdf4ba8a836_16 (e : Evidence) :
    review check_8bdf4ba8a836_16 e = outcome check_8bdf4ba8a836_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bdf4ba8a836_16.context = .yes ∧ e.party check_8bdf4ba8a836_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bdf4ba8a836_16.action = .yes ∧ qualification check_8bdf4ba8a836_16 e = .yes :=
  review_iff check_8bdf4ba8a836_16 e
example : tests check_8bdf4ba8a836_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十条（节选）　高等院校、科学研究和技术开发机构、自然科学和社会科学类社会团体，应当组织和支持科学技术工作者和教师开展科普活动，鼓励其结合本职工作进行科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d253e906b541_20 : Rule :=
  ⟨"高等院校、科学研究和技术开发机构、自然科学和社会科学类社会团体，", "本分句依上下文确定的适用主体", "", "组织和支持科学技术工作者和教师开展科普活动，鼓励其结合本职工作进行科普宣传", .duty⟩
theorem rule_d253e906b541_20 (e : Evidence) :
    review check_d253e906b541_20 e = outcome check_d253e906b541_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d253e906b541_20.context = .yes ∧ e.party check_d253e906b541_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d253e906b541_20.action = .yes ∧ qualification check_d253e906b541_20 e = .yes :=
  review_iff check_d253e906b541_20 e
example : tests check_d253e906b541_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第十七条（节选）　县级以上地方人民政府及其有关部门应当加强对粮食生产者的指导和服务，鼓励粮食生产者采取有利于防止土壤污染的农业耕作措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3eec6a90b5bc_17 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", "县级以上地方人民政府及其有关部门", "", "加强对粮食生产者的指导和服务，鼓励粮食生产者采取有利于防止土壤污染的农业耕作措施", .duty⟩
theorem rule_3eec6a90b5bc_17 (e : Evidence) :
    review check_3eec6a90b5bc_17 e = outcome check_3eec6a90b5bc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eec6a90b5bc_17.context = .yes ∧ e.party check_3eec6a90b5bc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eec6a90b5bc_17.action = .yes ∧ qualification check_3eec6a90b5bc_17 e = .yes :=
  review_iff check_3eec6a90b5bc_17 e
example : tests check_3eec6a90b5bc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第九条（节选）　县级以上地方红十字会应当参与、推动无偿献血的宣传动员和表彰工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73a95ddf73e6_9 : Rule :=
  ⟨"县级以上地方红十字会", "本分句依上下文确定的适用主体", "", "参与、推动无偿献血的宣传动员和表彰工作", .duty⟩
theorem rule_73a95ddf73e6_9 (e : Evidence) :
    review check_73a95ddf73e6_9 e = outcome check_73a95ddf73e6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_73a95ddf73e6_9.context = .yes ∧ e.party check_73a95ddf73e6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73a95ddf73e6_9.action = .yes ∧ qualification check_73a95ddf73e6_9 e = .yes :=
  review_iff check_73a95ddf73e6_9 e
example : tests check_73a95ddf73e6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十八条（节选）　县级人民政府文物、民政、退役军人事务部门应当与所管辖的不可移动红色文化遗存的保护责任人签订遗存保护协议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e274fecfd86_18 : Rule :=
  ⟨"县级人民政府文物、民政、退役军人事务部门", "县级人民政府文物、民政、退役军人事务部门", "", "与所管辖的不可移动红色文化遗存的保护责任人签订遗存保护协议", .duty⟩
theorem rule_3e274fecfd86_18 (e : Evidence) :
    review check_3e274fecfd86_18 e = outcome check_3e274fecfd86_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e274fecfd86_18.context = .yes ∧ e.party check_3e274fecfd86_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e274fecfd86_18.action = .yes ∧ qualification check_3e274fecfd86_18 e = .yes :=
  review_iff check_3e274fecfd86_18 e
example : tests check_3e274fecfd86_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十七条（节选）　发展适合农村特点的养老模式，农村集体经济组织可以依托农村社区综合服务设施，拓展养老服务功能；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_852b3b54a213_47 : Rule :=
  ⟨"发展适合农村特点的养老模式", "农村集体经济组织", "", "依托农村社区综合服务设施，拓展养老服务功能", .choice⟩
theorem rule_852b3b54a213_47 (e : Evidence) :
    review check_852b3b54a213_47 e = outcome check_852b3b54a213_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_852b3b54a213_47.context = .yes ∧ e.party check_852b3b54a213_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_852b3b54a213_47.action = .yes ∧ qualification check_852b3b54a213_47 e = .yes :=
  review_iff check_852b3b54a213_47 e
example : tests check_852b3b54a213_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第八条（节选）　财政部门对审计等部门依法出具的能够满足其履行职责需要的检查结论，应当加以利用，避免重复检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69957600e75c_8 : Rule :=
  ⟨"财政部门对审计等部门依法出具的能够满足其履行职责需要的检查结论，", "本分句依上下文确定的适用主体", "", "加以利用，避免重复检查", .duty⟩
theorem rule_69957600e75c_8 (e : Evidence) :
    review check_69957600e75c_8 e = outcome check_69957600e75c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_69957600e75c_8.context = .yes ∧ e.party check_69957600e75c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69957600e75c_8.action = .yes ∧ qualification check_69957600e75c_8 e = .yes :=
  review_iff check_69957600e75c_8 e
example : tests check_69957600e75c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十三条（节选）　违法建设处置部门或者乡（镇）人民政府发现正在进行的违法建设行为，应当责令违法建设当事人停止建设、限期自行拆除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb9214469b24_13 : Rule :=
  ⟨"违法建设处置部门或者乡（镇）人民政府发现正在进行的违法建设行为，", "本分句依上下文确定的适用主体", "", "责令违法建设当事人停止建设、限期自行拆除", .duty⟩
theorem rule_bb9214469b24_13 (e : Evidence) :
    review check_bb9214469b24_13 e = outcome check_bb9214469b24_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb9214469b24_13.context = .yes ∧ e.party check_bb9214469b24_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb9214469b24_13.action = .yes ∧ qualification check_bb9214469b24_13 e = .yes :=
  review_iff check_bb9214469b24_13 e
example : tests check_bb9214469b24_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十八条（节选）　捐献人可以将捐献的活体器官指定移植给近亲属。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c08378a8bc7_18 : Rule :=
  ⟨"捐献人", "本分句依上下文确定的适用主体", "", "将捐献的活体器官指定移植给近亲属", .choice⟩
theorem rule_4c08378a8bc7_18 (e : Evidence) :
    review check_4c08378a8bc7_18 e = outcome check_4c08378a8bc7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c08378a8bc7_18.context = .yes ∧ e.party check_4c08378a8bc7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c08378a8bc7_18.action = .yes ∧ qualification check_4c08378a8bc7_18 e = .yes :=
  review_iff check_4c08378a8bc7_18 e
example : tests check_4c08378a8bc7_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第十一条（节选）　培育销售的苗种必须符合国家、行业或者地方标准规定的质量要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5620425e5eb3_11 : Rule :=
  ⟨"培育销售的苗种", "本分句依上下文确定的适用主体", "", "符合国家、行业或者地方标准规定的质量要求", .duty⟩
theorem rule_5620425e5eb3_11 (e : Evidence) :
    review check_5620425e5eb3_11 e = outcome check_5620425e5eb3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5620425e5eb3_11.context = .yes ∧ e.party check_5620425e5eb3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5620425e5eb3_11.action = .yes ∧ qualification check_5620425e5eb3_11 e = .yes :=
  review_iff check_5620425e5eb3_11 e
example : tests check_5620425e5eb3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十八条（节选）　闽江、九龙江流域农业生产应当科学使用农业投入品，合理施用化肥农药，推广有机肥使用，科学处置农用薄膜、农药包装、农作物秸秆等农业废弃物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c69bb6a47609_28 : Rule :=
  ⟨"闽江、九龙江流域农业生产", "本分句依上下文确定的适用主体", "", "科学使用农业投入品，合理施用化肥农药，推广有机肥使用，科学处置农用薄膜、农药包装、农作物秸秆等农业废弃物", .duty⟩
theorem rule_c69bb6a47609_28 (e : Evidence) :
    review check_c69bb6a47609_28 e = outcome check_c69bb6a47609_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c69bb6a47609_28.context = .yes ∧ e.party check_c69bb6a47609_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c69bb6a47609_28.action = .yes ∧ qualification check_c69bb6a47609_28 e = .yes :=
  review_iff check_c69bb6a47609_28 e
example : tests check_c69bb6a47609_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十九条（节选）　闽江、九龙江流域应当严格水环境监管，加强水产养殖污染防治；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c69bb6a47609_49 : Rule :=
  ⟨"闽江、九龙江流域", "本分句依上下文确定的适用主体", "", "严格水环境监管，加强水产养殖污染防治", .duty⟩
theorem rule_c69bb6a47609_49 (e : Evidence) :
    review check_c69bb6a47609_49 e = outcome check_c69bb6a47609_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_c69bb6a47609_49.context = .yes ∧ e.party check_c69bb6a47609_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c69bb6a47609_49.action = .yes ∧ qualification check_c69bb6a47609_49 e = .yes :=
  review_iff check_c69bb6a47609_49 e
example : tests check_c69bb6a47609_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十四条（节选）　省人民政府有关部门和闽江、九龙江流域所在设区的市人民政府对流域保护工作不力、问题突出、群众反映集中的地区，可以约谈所在地区地方人民政府及其有关部门主要负责人，要求其采取措施及时整改。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c69bb6a47609_54 : Rule :=
  ⟨"省人民政府有关部门和闽江、九龙江流域所在设区的市人民政府对流域保护工作不力、问题突出、群众反映集中的地区，", "本分句依上下文确定的适用主体", "", "约谈所在地区地方人民政府及其有关部门主要负责人，要求其采取措施及时整改", .choice⟩
theorem rule_c69bb6a47609_54 (e : Evidence) :
    review check_c69bb6a47609_54 e = outcome check_c69bb6a47609_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_c69bb6a47609_54.context = .yes ∧ e.party check_c69bb6a47609_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c69bb6a47609_54.action = .yes ∧ qualification check_c69bb6a47609_54 e = .yes :=
  review_iff check_c69bb6a47609_54 e
example : tests check_c69bb6a47609_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第四十二条（节选）　在汛期，公安、交通等有关部门应当保障防汛指挥抢险车辆优先通行，并按照特种车辆对待；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0948cd3f72e_42 : Rule :=
  ⟨"在汛期", "公安、交通等有关部门", "", "保障防汛指挥抢险车辆优先通行，并按照特种车辆对待", .duty⟩
theorem rule_f0948cd3f72e_42 (e : Evidence) :
    review check_f0948cd3f72e_42 e = outcome check_f0948cd3f72e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0948cd3f72e_42.context = .yes ∧ e.party check_f0948cd3f72e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0948cd3f72e_42.action = .yes ∧ qualification check_f0948cd3f72e_42 e = .yes :=
  review_iff check_f0948cd3f72e_42 e
example : tests check_f0948cd3f72e_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十六条（节选）　建设工程的抗震设防要求应当纳入基本建设管理程序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_184ed64d7549_26 : Rule :=
  ⟨"建设工程的抗震设防要求", "建设工程的抗震设防要求", "", "纳入基本建设管理程序", .duty⟩
theorem rule_184ed64d7549_26 (e : Evidence) :
    review check_184ed64d7549_26 e = outcome check_184ed64d7549_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_184ed64d7549_26.context = .yes ∧ e.party check_184ed64d7549_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_184ed64d7549_26.action = .yes ∧ qualification check_184ed64d7549_26 e = .yes :=
  review_iff check_184ed64d7549_26 e
example : tests check_184ed64d7549_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第二十一条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现未成年人的父母或者其他监护人存在不依法履行监护职责、管教不严、监护缺位等问题的，可以通过训诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，并及时跟踪回访，督促其履行监护职责。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e5c80193a1b_21 : Rule :=
  ⟨"公安机关、人民检察院、人民法院在办理案件过程中发现未成年人的父母或者其他监护人存在不依法履行监护职责、管教不严、监护缺位等问题的，", "本分句依上下文确定的适用主体", "", "通过训诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，并及时跟踪回访，督促其履行监护职责", .choice⟩
theorem rule_9e5c80193a1b_21 (e : Evidence) :
    review check_9e5c80193a1b_21 e = outcome check_9e5c80193a1b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e5c80193a1b_21.context = .yes ∧ e.party check_9e5c80193a1b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e5c80193a1b_21.action = .yes ∧ qualification check_9e5c80193a1b_21 e = .yes :=
  review_iff check_9e5c80193a1b_21 e
example : tests check_9e5c80193a1b_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三十七条（节选）　风景名胜区管理机构负责出售风景名胜区的门票，门票价格的确定和调整应当依照有关价格的法律、法规的规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73e408255b19_37 : Rule :=
  ⟨"风景名胜区管理机构负责出售风景名胜区的门票", "门票价格的确定和调整", "", "依照有关价格的法律、法规的规定执行", .duty⟩
theorem rule_73e408255b19_37 (e : Evidence) :
    review check_73e408255b19_37 e = outcome check_73e408255b19_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_73e408255b19_37.context = .yes ∧ e.party check_73e408255b19_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73e408255b19_37.action = .yes ∧ qualification check_73e408255b19_37 e = .yes :=
  review_iff check_73e408255b19_37 e
example : tests check_73e408255b19_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第三条（节选）　食品生产经营者对其生产经营食品的安全负责，应当依照法律、法规以及食品安全标准从事生产经营活动，建立健全食品安全管理制度，保证食品安全，诚信自律，对社会和公众负责，接受社会监督，承担社会责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_3 : Rule :=
  ⟨"食品生产经营者对其生产经营食品的安全负责，", "本分句依上下文确定的适用主体", "", "依照法律、法规以及食品安全标准从事生产经营活动，建立健全食品安全管理制度，保证食品安全，诚信自律，对社会和公众负责，接受社会监督，承担社会责任", .duty⟩
theorem rule_13c31f72871c_3 (e : Evidence) :
    review check_13c31f72871c_3 e = outcome check_13c31f72871c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_3.context = .yes ∧ e.party check_13c31f72871c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_3.action = .yes ∧ qualification check_13c31f72871c_3 e = .yes :=
  review_iff check_13c31f72871c_3 e
example : tests check_13c31f72871c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十六条（节选）　食品生产经营者从事食品生产经营活动，应当依法取得许可，在生产经营场所的显著位置公示食品生产经营许可、食品安全承诺、食品召回和停止经营、不符合食品安全要求的食品处置等信息，并按照许可范围从事生产经营活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_16 : Rule :=
  ⟨"食品生产经营者从事食品生产经营活动，", "本分句依上下文确定的适用主体", "依法", "取得许可，在生产经营场所的显著位置公示食品生产经营许可、食品安全承诺、食品召回和停止经营、不符合食品安全要求的食品处置等信息，并按照许可范围从事生产经营活动", .duty⟩
theorem rule_13c31f72871c_16 (e : Evidence) :
    review check_13c31f72871c_16 e = outcome check_13c31f72871c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_16.context = .yes ∧ e.party check_13c31f72871c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_16.action = .yes ∧ qualification check_13c31f72871c_16 e = .yes :=
  review_iff check_13c31f72871c_16 e
example : tests check_13c31f72871c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十四条（节选）　食品生产经营企业应当建立健全食品安全管理制度和职工健康管理制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_24 : Rule :=
  ⟨"食品生产经营企业", "食品生产经营企业", "", "建立健全食品安全管理制度和职工健康管理制度", .duty⟩
theorem rule_13c31f72871c_24 (e : Evidence) :
    review check_13c31f72871c_24 e = outcome check_13c31f72871c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_24.context = .yes ∧ e.party check_13c31f72871c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_24.action = .yes ∧ qualification check_13c31f72871c_24 e = .yes :=
  review_iff check_13c31f72871c_24 e
example : tests check_13c31f72871c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十七条（节选）　在本省注册登记的网络食品交易第三方平台提供者，应当在通信管理部门批准后三十日内，向省人民政府食品安全监督管理部门备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_47 : Rule :=
  ⟨"在本省注册登记的网络食品交易第三方平台提供者，", "本分句依上下文确定的适用主体", "", "在通信管理部门批准后三十日内，向省人民政府食品安全监督管理部门备案", .duty⟩
theorem rule_13c31f72871c_47 (e : Evidence) :
    review check_13c31f72871c_47 e = outcome check_13c31f72871c_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_47.context = .yes ∧ e.party check_13c31f72871c_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_47.action = .yes ∧ qualification check_13c31f72871c_47 e = .yes :=
  review_iff check_13c31f72871c_47 e
example : tests check_13c31f72871c_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第八十六条（节选）　县级以上地方人民政府农业农村、海洋与渔业行政部门应当对食用农产品生产者使用农业投入品，执行生产技术规程、安全间隔期等情况进行监督检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_86 : Rule :=
  ⟨"县级以上地方人民政府农业农村、海洋与渔业行政部门", "县级以上地方人民政府农业农村、海洋与渔业行政部门", "", "对食用农产品生产者使用农业投入品，执行生产技术规程、安全间隔期等情况进行监督检查", .duty⟩
theorem rule_13c31f72871c_86 (e : Evidence) :
    review check_13c31f72871c_86 e = outcome check_13c31f72871c_86.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_86.context = .yes ∧ e.party check_13c31f72871c_86.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_86.action = .yes ∧ qualification check_13c31f72871c_86 e = .yes :=
  review_iff check_13c31f72871c_86 e
example : tests check_13c31f72871c_86 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第九十二条（节选）　经检验确认的抽检结论，可以作为判定同一批次食品、食品添加剂、食品相关产品质量安全的依据；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_92 : Rule :=
  ⟨"经检验确认的抽检结论，", "本分句依上下文确定的适用主体", "", "作为判定同一批次食品、食品添加剂、食品相关产品质量安全的依据", .choice⟩
theorem rule_13c31f72871c_92 (e : Evidence) :
    review check_13c31f72871c_92 e = outcome check_13c31f72871c_92.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_92.context = .yes ∧ e.party check_13c31f72871c_92.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_92.action = .yes ∧ qualification check_13c31f72871c_92 e = .yes :=
  review_iff check_13c31f72871c_92 e
example : tests check_13c31f72871c_92 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第九十四条（节选）　农业农村、海洋与渔业、食品安全监督管理等行政部门对依法查封、扣押的易腐烂、变质等不宜保管的食品以及食品原料，应当在留存证据后根据实际情况采用无害化处理、销毁、拍卖等方式先行处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c31f72871c_94 : Rule :=
  ⟨"农业农村、海洋与渔业、食品安全监督管理等行政部门对依法查封、扣押的易腐烂、变质等不宜保管的食品以及食品原料，", "本分句依上下文确定的适用主体", "", "在留存证据后根据实际情况采用无害化处理、销毁、拍卖等方式先行处理", .duty⟩
theorem rule_13c31f72871c_94 (e : Evidence) :
    review check_13c31f72871c_94 e = outcome check_13c31f72871c_94.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_94.context = .yes ∧ e.party check_13c31f72871c_94.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_94.action = .yes ∧ qualification check_13c31f72871c_94 e = .yes :=
  review_iff check_13c31f72871c_94 e
example : tests check_13c31f72871c_94 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
