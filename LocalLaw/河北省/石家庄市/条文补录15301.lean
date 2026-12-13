import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十二条（节选）　税务机关应当持续优化纳税服务，依法推动相关税费合并申报及缴纳，精简办税资料和流程，压缩办税时限；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc0a9c3d7703_32 : Rule :=
  ⟨"税务机关", "税务机关", "", "持续优化纳税服务，依法推动相关税费合并申报及缴纳，精简办税资料和流程，压缩办税时限", .duty⟩
theorem rule_cc0a9c3d7703_32 (e : Evidence) :
    review check_cc0a9c3d7703_32 e = outcome check_cc0a9c3d7703_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc0a9c3d7703_32.context = .yes ∧ e.party check_cc0a9c3d7703_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc0a9c3d7703_32.action = .yes ∧ qualification check_cc0a9c3d7703_32 e = .yes :=
  review_iff check_cc0a9c3d7703_32 e
example : tests check_cc0a9c3d7703_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十三条（节选）　报刊杂志、广播电视、网络等公共媒体应当积极宣传社会公共文明建设成就，宣传报道公共文明行为先进典型，营造全社会鼓励和推进公共文明行为的氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c660a187536d_13 : Rule :=
  ⟨"报刊杂志、广播电视、网络等公共媒体", "本分句依上下文确定的适用主体", "", "积极宣传社会公共文明建设成就，宣传报道公共文明行为先进典型，营造全社会鼓励和推进公共文明行为的氛围", .duty⟩
theorem rule_c660a187536d_13 (e : Evidence) :
    review check_c660a187536d_13 e = outcome check_c660a187536d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c660a187536d_13.context = .yes ∧ e.party check_c660a187536d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c660a187536d_13.action = .yes ∧ qualification check_c660a187536d_13 e = .yes :=
  review_iff check_c660a187536d_13 e
example : tests check_c660a187536d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十七条（节选）　行为人拒不提供姓名、地址、联络电话的，现场行政执法人员可以按照规定通知公安机关进行现场查验，或者依法公示其不文明行为。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c660a187536d_17 : Rule :=
  ⟨"行为人拒不提供姓名、地址、联络电话的", "现场行政执法人员", "", "按照规定通知公安机关进行现场查验，或者依法公示其不文明行为", .choice⟩
theorem rule_c660a187536d_17 (e : Evidence) :
    review check_c660a187536d_17 e = outcome check_c660a187536d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c660a187536d_17.context = .yes ∧ e.party check_c660a187536d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c660a187536d_17.action = .yes ∧ qualification check_c660a187536d_17 e = .yes :=
  review_iff check_c660a187536d_17 e
example : tests check_c660a187536d_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十一条（节选）　法规案涉及就业、教育、医疗、养老服务，生态环境保护、公共交通安全等管理制度，以及涉及改革、发展、稳定大局的重大事项，在提请审议前，应当开展社会稳定风险评估，并将评估报告作为法规草案的附件一并报送。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9c707c404940_21 : Rule :=
  ⟨"法规案涉及就业、教育、医疗、养老服务，生态环境保护、公共交通安全等管理制度，以及涉及改革、发展、稳定大局的重大事项，在提请审议前，", "本分句依上下文确定的适用主体", "", "开展社会稳定风险评估，并将评估报告作为法规草案的附件一并报送", .duty⟩
theorem rule_9c707c404940_21 (e : Evidence) :
    review check_9c707c404940_21 e = outcome check_9c707c404940_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c707c404940_21.context = .yes ∧ e.party check_9c707c404940_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c707c404940_21.action = .yes ∧ qualification check_9c707c404940_21 e = .yes :=
  review_iff check_9c707c404940_21 e
example : tests check_9c707c404940_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第十五条（节选）　本条例第十四条规定以外的综合医院、专科医院、中医医院和公共卫生机构等医疗卫生设施的建设应当符合国家、行业建设标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dcbb980fafe_15 : Rule :=
  ⟨"本条例第十四条规定以外的综合医院、专科医院、中医医院和公共卫生机构等医疗卫生设施的建设", "本条例第十四条规定以外的综合医院、专科医院、中医医院和公共卫生机构等医疗卫生设施的建设", "", "符合国家、行业建设标准", .duty⟩
theorem rule_8dcbb980fafe_15 (e : Evidence) :
    review check_8dcbb980fafe_15 e = outcome check_8dcbb980fafe_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dcbb980fafe_15.context = .yes ∧ e.party check_8dcbb980fafe_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dcbb980fafe_15.action = .yes ∧ qualification check_8dcbb980fafe_15 e = .yes :=
  review_iff check_8dcbb980fafe_15 e
example : tests check_8dcbb980fafe_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第十五条（节选）　新建居民住宅应当按照一户一表、水表出户、计量到户的要求进行设计和施工。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b8c23510926_15 : Rule :=
  ⟨"新建居民住宅", "本分句依上下文确定的适用主体", "", "按照一户一表、水表出户、计量到户的要求进行设计和施工", .duty⟩
theorem rule_6b8c23510926_15 (e : Evidence) :
    review check_6b8c23510926_15 e = outcome check_6b8c23510926_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b8c23510926_15.context = .yes ∧ e.party check_6b8c23510926_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b8c23510926_15.action = .yes ∧ qualification check_6b8c23510926_15 e = .yes :=
  review_iff check_6b8c23510926_15 e
example : tests check_6b8c23510926_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五十八条（节选）　城市管理部门的执法人员应当依法行使职权；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8483990dde02_58 : Rule :=
  ⟨"城市管理部门的执法人员", "城市管理部门的执法人员", "依法", "行使职权", .duty⟩
theorem rule_8483990dde02_58 (e : Evidence) :
    review check_8483990dde02_58 e = outcome check_8483990dde02_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_8483990dde02_58.context = .yes ∧ e.party check_8483990dde02_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8483990dde02_58.action = .yes ∧ qualification check_8483990dde02_58 e = .yes :=
  review_iff check_8483990dde02_58 e
example : tests check_8483990dde02_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二十条（节选）　附设于城市桥梁的各类设施，应当按照其权属由相应部门和单位负责养护、维修。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58a254635a00_20 : Rule :=
  ⟨"附设于城市桥梁的各类设施，", "本分句依上下文确定的适用主体", "", "按照其权属由相应部门和单位负责养护、维修", .duty⟩
theorem rule_58a254635a00_20 (e : Evidence) :
    review check_58a254635a00_20 e = outcome check_58a254635a00_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a254635a00_20.context = .yes ∧ e.party check_58a254635a00_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a254635a00_20.action = .yes ∧ qualification check_58a254635a00_20 e = .yes :=
  review_iff check_58a254635a00_20 e
example : tests check_58a254635a00_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第三十四条（节选）　因工程建设或者其他原因，造成城市照明设施损坏的单位或者个人，应当保护事故现场，防止事故扩大，并立即通知市政工程设施主管部门和市政工程设施管理单位，在其指导下及时予以修复或者依法赔偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58a254635a00_34 : Rule :=
  ⟨"因工程建设或者其他原因，造成城市照明设施损坏的单位或者个人，", "本分句依上下文确定的适用主体", "", "保护事故现场，防止事故扩大，并立即通知市政工程设施主管部门和市政工程设施管理单位，在其指导下及时予以修复或者依法赔偿", .duty⟩
theorem rule_58a254635a00_34 (e : Evidence) :
    review check_58a254635a00_34 e = outcome check_58a254635a00_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a254635a00_34.context = .yes ∧ e.party check_58a254635a00_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a254635a00_34.action = .yes ∧ qualification check_58a254635a00_34 e = .yes :=
  review_iff check_58a254635a00_34 e
example : tests check_58a254635a00_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十八条（节选）　从事餐饮、洗浴、洗染、美容美发、洗车、汽车修理和加油等经营活动的单位和个人，应当按照国家技术规范建设自用排水设施，配置相应的隔油池、毛发收集池、沉砂池、化粪池等污水预处理设施，并定期清疏，保障正常运行，保证外排水质达标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8af34adee6d2_18 : Rule :=
  ⟨"从事餐饮、洗浴、洗染、美容美发、洗车、汽车修理和加油等经营活动的单位和个人，", "本分句依上下文确定的适用主体", "", "按照国家技术规范建设自用排水设施，配置相应的隔油池、毛发收集池、沉砂池、化粪池等污水预处理设施，并定期清疏，保障正常运行，保证外排水质达标", .duty⟩
theorem rule_8af34adee6d2_18 (e : Evidence) :
    review check_8af34adee6d2_18 e = outcome check_8af34adee6d2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8af34adee6d2_18.context = .yes ∧ e.party check_8af34adee6d2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8af34adee6d2_18.action = .yes ∧ qualification check_8af34adee6d2_18 e = .yes :=
  review_iff check_8af34adee6d2_18 e
example : tests check_8af34adee6d2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十五条（节选）　实施老旧小区、城中村更新改造的，应当统筹考虑群众意愿、规划布局、安全隐患等因素，节约集约利用土地，加强养老、托育、家政、快递等便民服务设施建设，改善居住条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f15c3b689913_25 : Rule :=
  ⟨"实施老旧小区、城中村更新改造的，", "本分句依上下文确定的适用主体", "", "统筹考虑群众意愿、规划布局、安全隐患等因素，节约集约利用土地，加强养老、托育、家政、快递等便民服务设施建设，改善居住条件", .duty⟩
theorem rule_f15c3b689913_25 (e : Evidence) :
    review check_f15c3b689913_25 e = outcome check_f15c3b689913_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f15c3b689913_25.context = .yes ∧ e.party check_f15c3b689913_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f15c3b689913_25.action = .yes ∧ qualification check_f15c3b689913_25 e = .yes :=
  review_iff check_f15c3b689913_25 e
example : tests check_f15c3b689913_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第二十二条（节选）　城市管理综合行政执法部门对正在施工的违法建设，采取行政强制措施的，在不影响居民基本生活情况下，可以函告供水、供电、供气、供热和商品混凝土供应单位停止对违法建设提供服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a37abb5fb9a_22 : Rule :=
  ⟨"城市管理综合行政执法部门对正在施工的违法建设，采取行政强制措施的，在不影响居民基本生活情况下，", "本分句依上下文确定的适用主体", "", "函告供水、供电、供气、供热和商品混凝土供应单位停止对违法建设提供服务", .choice⟩
theorem rule_9a37abb5fb9a_22 (e : Evidence) :
    review check_9a37abb5fb9a_22 e = outcome check_9a37abb5fb9a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a37abb5fb9a_22.context = .yes ∧ e.party check_9a37abb5fb9a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a37abb5fb9a_22.action = .yes ∧ qualification check_9a37abb5fb9a_22 e = .yes :=
  review_iff check_9a37abb5fb9a_22 e
example : tests check_9a37abb5fb9a_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十二条（节选）　生产经营活动中易产生恶臭气体的企业事业单位和其他生产经营者，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685506ab50f3_52 : Rule :=
  ⟨"生产经营活动中易产生恶臭气体的企业事业单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体", .duty⟩
theorem rule_685506ab50f3_52 (e : Evidence) :
    review check_685506ab50f3_52 e = outcome check_685506ab50f3_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_685506ab50f3_52.context = .yes ∧ e.party check_685506ab50f3_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685506ab50f3_52.action = .yes ∧ qualification check_685506ab50f3_52 e = .yes :=
  review_iff check_685506ab50f3_52 e
example : tests check_685506ab50f3_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第六十二条（节选）　重污染天气应急响应结束后，市、县级人民政府应当及时对应急预案实施情况进行评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685506ab50f3_62 : Rule :=
  ⟨"重污染天气应急响应结束后", "市、县级人民政府", "及时", "对应急预案实施情况进行评估", .duty⟩
theorem rule_685506ab50f3_62 (e : Evidence) :
    review check_685506ab50f3_62 e = outcome check_685506ab50f3_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_685506ab50f3_62.context = .yes ∧ e.party check_685506ab50f3_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685506ab50f3_62.action = .yes ∧ qualification check_685506ab50f3_62 e = .yes :=
  review_iff check_685506ab50f3_62 e
example : tests check_685506ab50f3_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第六十三条（节选）　县级人民政府主要负责人任期内，区域大气环境质量持续恶化的，应当追究行政责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685506ab50f3_63 : Rule :=
  ⟨"县级人民政府主要负责人任期内，区域大气环境质量持续恶化的，", "本分句依上下文确定的适用主体", "", "追究行政责任", .duty⟩
theorem rule_685506ab50f3_63 (e : Evidence) :
    review check_685506ab50f3_63 e = outcome check_685506ab50f3_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_685506ab50f3_63.context = .yes ∧ e.party check_685506ab50f3_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685506ab50f3_63.action = .yes ∧ qualification check_685506ab50f3_63 e = .yes :=
  review_iff check_685506ab50f3_63 e
example : tests check_685506ab50f3_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十九条（节选）　教育设施建设应当功能分区合理，满足教育教学需要；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf6832bcf45d_29 : Rule :=
  ⟨"教育设施建设", "教育设施建设", "", "功能分区合理，满足教育教学需要", .duty⟩
theorem rule_cf6832bcf45d_29 (e : Evidence) :
    review check_cf6832bcf45d_29 e = outcome check_cf6832bcf45d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf6832bcf45d_29.context = .yes ∧ e.party check_cf6832bcf45d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf6832bcf45d_29.action = .yes ∧ qualification check_cf6832bcf45d_29 e = .yes :=
  review_iff check_cf6832bcf45d_29 e
example : tests check_cf6832bcf45d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十三条（节选）　市人民政府科学技术、工业和信息化、教育、市场监管等部门应当支持科技研发与知识生产数字化转型，推动数据要素在科技创新产、学、研、用全流程的赋能及应用，积极探索跨学科知识创新和知识生产新模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc1a52ed38b8_23 : Rule :=
  ⟨"市人民政府科学技术、工业和信息化、教育、市场监管等部门", "市人民政府科学技术、工业和信息化、教育、市场监管等部门", "", "支持科技研发与知识生产数字化转型，推动数据要素在科技创新产、学、研、用全流程的赋能及应用，积极探索跨学科知识创新和知识生产新模式", .duty⟩
theorem rule_fc1a52ed38b8_23 (e : Evidence) :
    review check_fc1a52ed38b8_23 e = outcome check_fc1a52ed38b8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a52ed38b8_23.context = .yes ∧ e.party check_fc1a52ed38b8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a52ed38b8_23.action = .yes ∧ qualification check_fc1a52ed38b8_23 e = .yes :=
  review_iff check_fc1a52ed38b8_23 e
example : tests check_fc1a52ed38b8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十七条（节选）　市人民政府行政审批、数据资源管理部门应当会同有关部门推进全市政务服务“一网通办”体系建设，完善市一体化政务服务平台；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc1a52ed38b8_37 : Rule :=
  ⟨"市人民政府行政审批、数据资源管理部门", "市人民政府行政审批、数据资源管理部门", "", "会同有关部门推进全市政务服务“一网通办”体系建设，完善市一体化政务服务平台", .duty⟩
theorem rule_fc1a52ed38b8_37 (e : Evidence) :
    review check_fc1a52ed38b8_37 e = outcome check_fc1a52ed38b8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a52ed38b8_37.context = .yes ∧ e.party check_fc1a52ed38b8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a52ed38b8_37.action = .yes ∧ qualification check_fc1a52ed38b8_37 e = .yes :=
  review_iff check_fc1a52ed38b8_37 e
example : tests check_fc1a52ed38b8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强数字技术在突发自然灾害、事故灾难、公共卫生事件和社会安全事件中的应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc1a52ed38b8_39 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "加强数字技术在突发自然灾害、事故灾难、公共卫生事件和社会安全事件中的应用", .duty⟩
theorem rule_fc1a52ed38b8_39 (e : Evidence) :
    review check_fc1a52ed38b8_39 e = outcome check_fc1a52ed38b8_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a52ed38b8_39.context = .yes ∧ e.party check_fc1a52ed38b8_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a52ed38b8_39.action = .yes ∧ qualification check_fc1a52ed38b8_39 e = .yes :=
  review_iff check_fc1a52ed38b8_39 e
example : tests check_fc1a52ed38b8_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十四条（节选）　开发、利用水资源，应当首先满足城乡居民生活用水，保障基本生态用水，统筹生产用水；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c434f227a4e4_14 : Rule :=
  ⟨"开发、利用水资源，", "本分句依上下文确定的适用主体", "", "首先满足城乡居民生活用水，保障基本生态用水，统筹生产用水", .duty⟩
theorem rule_c434f227a4e4_14 (e : Evidence) :
    review check_c434f227a4e4_14 e = outcome check_c434f227a4e4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c434f227a4e4_14.context = .yes ∧ e.party check_c434f227a4e4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c434f227a4e4_14.action = .yes ∧ qualification check_c434f227a4e4_14 e = .yes :=
  review_iff check_c434f227a4e4_14 e
example : tests check_c434f227a4e4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十九条（节选）　农业灌溉工程在确保农业生产用水的前提下，可以为工业生产、城镇集中供水、改善生态环境等非农业生产单位提供支持。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c434f227a4e4_19 : Rule :=
  ⟨"农业灌溉工程在确保农业生产用水的前提下，", "本分句依上下文确定的适用主体", "", "为工业生产、城镇集中供水、改善生态环境等非农业生产单位提供支持", .choice⟩
theorem rule_c434f227a4e4_19 (e : Evidence) :
    review check_c434f227a4e4_19 e = outcome check_c434f227a4e4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c434f227a4e4_19.context = .yes ∧ e.party check_c434f227a4e4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c434f227a4e4_19.action = .yes ∧ qualification check_c434f227a4e4_19 e = .yes :=
  review_iff check_c434f227a4e4_19 e
example : tests check_c434f227a4e4_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三十一条（节选）　各级人民政府应当推广应用节水型器具，保障城乡供水管网安全畅通，提高生活、生产用水效率，减少水的漏失和浪费；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c434f227a4e4_31 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "推广应用节水型器具，保障城乡供水管网安全畅通，提高生活、生产用水效率，减少水的漏失和浪费", .duty⟩
theorem rule_c434f227a4e4_31 (e : Evidence) :
    review check_c434f227a4e4_31 e = outcome check_c434f227a4e4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c434f227a4e4_31.context = .yes ∧ e.party check_c434f227a4e4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c434f227a4e4_31.action = .yes ∧ qualification check_c434f227a4e4_31 e = .yes :=
  review_iff check_c434f227a4e4_31 e
example : tests check_c434f227a4e4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第十六条（节选）　市、沿河县（市、区）人民政府农业农村、园林等有关部门应当指导农林生产者科学使用化肥、农药、地膜等投入品，控制面源污染，防止污染滹沱河水环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63307f983d56_16 : Rule :=
  ⟨"市、沿河县（市、区）人民政府农业农村、园林等有关部门", "市、沿河县（市、区）人民政府农业农村、园林等有关部门", "", "指导农林生产者科学使用化肥、农药、地膜等投入品，控制面源污染，防止污染滹沱河水环境", .duty⟩
theorem rule_63307f983d56_16 (e : Evidence) :
    review check_63307f983d56_16 e = outcome check_63307f983d56_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_63307f983d56_16.context = .yes ∧ e.party check_63307f983d56_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63307f983d56_16.action = .yes ∧ qualification check_63307f983d56_16 e = .yes :=
  review_iff check_63307f983d56_16 e
example : tests check_63307f983d56_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十二条（节选）　市、沿河县（市、区）人民政府及其有关部门应当加强对滹沱河生物资源的保护和管理，依法保护野生动植物，促进原生动植物种类和种群增加，保护鸟类栖息地，提高生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63307f983d56_22 : Rule :=
  ⟨"市、沿河县（市、区）人民政府及其有关部门", "市、沿河县（市、区）人民政府及其有关部门", "", "加强对滹沱河生物资源的保护和管理，依法保护野生动植物，促进原生动植物种类和种群增加，保护鸟类栖息地，提高生物多样性", .duty⟩
theorem rule_63307f983d56_22 (e : Evidence) :
    review check_63307f983d56_22 e = outcome check_63307f983d56_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_63307f983d56_22.context = .yes ∧ e.party check_63307f983d56_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63307f983d56_22.action = .yes ∧ qualification check_63307f983d56_22 e = .yes :=
  review_iff check_63307f983d56_22 e
example : tests check_63307f983d56_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十五条（节选）　滹沱河滨水慢行路（绿道）以外其他道路兼做公路的，公安机关交通管理部门应当设置交通标志，实施交通安全管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63307f983d56_25 : Rule :=
  ⟨"滹沱河滨水慢行路（绿道）以外其他道路兼做公路的", "公安机关交通管理部门", "", "设置交通标志，实施交通安全管理", .duty⟩
theorem rule_63307f983d56_25 (e : Evidence) :
    review check_63307f983d56_25 e = outcome check_63307f983d56_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_63307f983d56_25.context = .yes ∧ e.party check_63307f983d56_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63307f983d56_25.action = .yes ∧ qualification check_63307f983d56_25 e = .yes :=
  review_iff check_63307f983d56_25 e
example : tests check_63307f983d56_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十条（节选）　市、县(市、区)爱卫会应当健全爱国卫生工作机制,推进爱国卫生网格化管理体系建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b79d3df4ead1_10 : Rule :=
  ⟨"市、县(市、区)爱卫会", "本分句依上下文确定的适用主体", "", "健全爱国卫生工作机制,推进爱国卫生网格化管理体系建设", .duty⟩
theorem rule_b79d3df4ead1_10 (e : Evidence) :
    review check_b79d3df4ead1_10 e = outcome check_b79d3df4ead1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_10.context = .yes ∧ e.party check_b79d3df4ead1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_10.action = .yes ∧ qualification check_b79d3df4ead1_10 e = .yes :=
  review_iff check_b79d3df4ead1_10 e
example : tests check_b79d3df4ead1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十条（节选）　报刊、广播、电视、网络等新闻媒体应当通过公益广告、专题报道、典型宣传等方式积极开展健康知识宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b79d3df4ead1_20 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", "本分句依上下文确定的适用主体", "", "通过公益广告、专题报道、典型宣传等方式积极开展健康知识宣传", .duty⟩
theorem rule_b79d3df4ead1_20 (e : Evidence) :
    review check_b79d3df4ead1_20 e = outcome check_b79d3df4ead1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_20.context = .yes ∧ e.party check_b79d3df4ead1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_20.action = .yes ∧ qualification check_b79d3df4ead1_20 e = .yes :=
  review_iff check_b79d3df4ead1_20 e
example : tests check_b79d3df4ead1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十一条（节选）　爱卫会应当建立健全病媒生物预防控制宣传教育工作机制,根据病媒生物孳生和习性特点,组织开展消除病媒生物活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b79d3df4ead1_31 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制宣传教育工作机制,根据病媒生物孳生和习性特点,组织开展消除病媒生物活动", .duty⟩
theorem rule_b79d3df4ead1_31 (e : Evidence) :
    review check_b79d3df4ead1_31 e = outcome check_b79d3df4ead1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_31.context = .yes ∧ e.party check_b79d3df4ead1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_31.action = .yes ∧ qualification check_b79d3df4ead1_31 e = .yes :=
  review_iff check_b79d3df4ead1_31 e
example : tests check_b79d3df4ead1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十五条（节选）　市、县(市、区)人民政府应当建立健全爱国卫生工作监督检查制度,落实卫生创建、健康中国行动、病媒生物预防控制、控制吸烟等专项工作的考核评价、督查、暗访等措施,并向社会公布监督检查结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b79d3df4ead1_35 : Rule :=
  ⟨"市、县(市、区)人民政府", "市、县(市、区)人民政府", "", "建立健全爱国卫生工作监督检查制度,落实卫生创建、健康中国行动、病媒生物预防控制、控制吸烟等专项工作的考核评价、督查、暗访等措施,并向社会公布监督检查结果", .duty⟩
theorem rule_b79d3df4ead1_35 (e : Evidence) :
    review check_b79d3df4ead1_35 e = outcome check_b79d3df4ead1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_35.context = .yes ∧ e.party check_b79d3df4ead1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_35.action = .yes ∧ qualification check_b79d3df4ead1_35 e = .yes :=
  review_iff check_b79d3df4ead1_35 e
example : tests check_b79d3df4ead1_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第九条（节选）　畜禽贩运企业或个人应当向县级以上动物卫生监督机构备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05399d7e0318_9 : Rule :=
  ⟨"畜禽贩运企业或个人", "畜禽贩运企业或个人", "", "向县级以上动物卫生监督机构备案", .duty⟩
theorem rule_05399d7e0318_9 (e : Evidence) :
    review check_05399d7e0318_9 e = outcome check_05399d7e0318_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_05399d7e0318_9.context = .yes ∧ e.party check_05399d7e0318_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05399d7e0318_9.action = .yes ∧ qualification check_05399d7e0318_9 e = .yes :=
  review_iff check_05399d7e0318_9 e
example : tests check_05399d7e0318_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十四条（节选）　肉品应当使用符合国家卫生标准的冷藏专用车辆运输。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05399d7e0318_24 : Rule :=
  ⟨"肉品", "本分句依上下文确定的适用主体", "", "使用符合国家卫生标准的冷藏专用车辆运输", .duty⟩
theorem rule_05399d7e0318_24 (e : Evidence) :
    review check_05399d7e0318_24 e = outcome check_05399d7e0318_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_05399d7e0318_24.context = .yes ∧ e.party check_05399d7e0318_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05399d7e0318_24.action = .yes ∧ qualification check_05399d7e0318_24 e = .yes :=
  review_iff check_05399d7e0318_24 e
example : tests check_05399d7e0318_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十三条（节选）　轨道交通建设期间，市公安机关交通管理部门应当会同城市管理综合行政执法等部门和轨道交通经营单位编制交通组织方案，避免或者减少轨道交通工程施工对交通造成的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4c2352d23d0_23 : Rule :=
  ⟨"轨道交通建设期间", "市公安机关交通管理部门", "", "会同城市管理综合行政执法等部门和轨道交通经营单位编制交通组织方案，避免或者减少轨道交通工程施工对交通造成的影响", .duty⟩
theorem rule_a4c2352d23d0_23 (e : Evidence) :
    review check_a4c2352d23d0_23 e = outcome check_a4c2352d23d0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4c2352d23d0_23.context = .yes ∧ e.party check_a4c2352d23d0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4c2352d23d0_23.action = .yes ∧ qualification check_a4c2352d23d0_23 e = .yes :=
  review_iff check_a4c2352d23d0_23 e
example : tests check_a4c2352d23d0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三十六条（节选）　轨道交通经营单位不得擅自变更运营线路、停靠站点、运营时间或者中断运营服务；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4c2352d23d0_36 : Rule :=
  ⟨"轨道交通经营单位", "轨道交通经营单位", "擅自", "变更运营线路、停靠站点、运营时间或者中断运营服务", .ban⟩
theorem rule_a4c2352d23d0_36 (e : Evidence) :
    review check_a4c2352d23d0_36 e = outcome check_a4c2352d23d0_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4c2352d23d0_36.context = .yes ∧ e.party check_a4c2352d23d0_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4c2352d23d0_36.action = .yes ∧ qualification check_a4c2352d23d0_36 e = .yes :=
  review_iff check_a4c2352d23d0_36 e
example : tests check_a4c2352d23d0_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十四条（节选）　管委会在核定编制内享有选人用人自主权，应当深化人事薪酬制度改革，创新符合高新区实际的选人用人机制、薪酬激励机制和人才培养、评价、交流机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cddf7c614ada_14 : Rule :=
  ⟨"管委会在核定编制内享有选人用人自主权，", "本分句依上下文确定的适用主体", "", "深化人事薪酬制度改革，创新符合高新区实际的选人用人机制、薪酬激励机制和人才培养、评价、交流机制", .duty⟩
theorem rule_cddf7c614ada_14 (e : Evidence) :
    review check_cddf7c614ada_14 e = outcome check_cddf7c614ada_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cddf7c614ada_14.context = .yes ∧ e.party check_cddf7c614ada_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cddf7c614ada_14.action = .yes ∧ qualification check_cddf7c614ada_14 e = .yes :=
  review_iff check_cddf7c614ada_14 e
example : tests check_cddf7c614ada_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
