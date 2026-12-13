import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，坚持传承和创新相结合，实行中医中药并重，保持和发挥中医药在医药卫生事业中的特色和优势。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4d0975baf0a_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，坚持传承和创新相结合，实行中医中药并重，保持和发挥中医药在医药卫生事业中的特色和优势", .duty⟩
theorem rule_b4d0975baf0a_3 (e : Evidence) :
    review check_b4d0975baf0a_3 e = outcome check_b4d0975baf0a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d0975baf0a_3.context = .yes ∧ e.party check_b4d0975baf0a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d0975baf0a_3.action = .yes ∧ qualification check_b4d0975baf0a_3 e = .yes :=
  review_iff check_b4d0975baf0a_3 e
example : tests check_b4d0975baf0a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第八条（节选）　县级以上人民政府及其有关部门以及广播、电视、报刊、互联网等媒体，应当弘扬中医药文化，普及中医药知识，扩大中医药影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4d0975baf0a_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门以及广播、电视、报刊、互联网等媒体，", "本分句依上下文确定的适用主体", "", "弘扬中医药文化，普及中医药知识，扩大中医药影响", .duty⟩
theorem rule_b4d0975baf0a_8 (e : Evidence) :
    review check_b4d0975baf0a_8 e = outcome check_b4d0975baf0a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d0975baf0a_8.context = .yes ∧ e.party check_b4d0975baf0a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d0975baf0a_8.action = .yes ∧ qualification check_b4d0975baf0a_8 e = .yes :=
  review_iff check_b4d0975baf0a_8 e
example : tests check_b4d0975baf0a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第二十六条（节选）　中药生产企业、医疗机构炮制中药材应当执行中药饮片炮制标准和技术规范，保证中药饮片的质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4d0975baf0a_26 : Rule :=
  ⟨"中药生产企业、医疗机构炮制中药材", "本分句依上下文确定的适用主体", "", "执行中药饮片炮制标准和技术规范，保证中药饮片的质量", .duty⟩
theorem rule_b4d0975baf0a_26 (e : Evidence) :
    review check_b4d0975baf0a_26 e = outcome check_b4d0975baf0a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d0975baf0a_26.context = .yes ∧ e.party check_b4d0975baf0a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d0975baf0a_26.action = .yes ∧ qualification check_b4d0975baf0a_26 e = .yes :=
  review_iff check_b4d0975baf0a_26 e
example : tests check_b4d0975baf0a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第二十八条（节选）　医疗机构应当规范进货渠道，建立中药饮片质量验收制度和来源去向追溯制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4d0975baf0a_28 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "规范进货渠道，建立中药饮片质量验收制度和来源去向追溯制度", .duty⟩
theorem rule_b4d0975baf0a_28 (e : Evidence) :
    review check_b4d0975baf0a_28 e = outcome check_b4d0975baf0a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d0975baf0a_28.context = .yes ∧ e.party check_b4d0975baf0a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d0975baf0a_28.action = .yes ∧ qualification check_b4d0975baf0a_28 e = .yes :=
  review_iff check_b4d0975baf0a_28 e
example : tests check_b4d0975baf0a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第六条（节选）　县级以上人民政府及其有关部门、红十字会、医疗机构以及广播、电视、报刊、网络等媒体，应当开展人体器官捐献公益性宣传，普及人体器官捐献知识，营造良好舆论环境和社会氛围，科学引导公众积极参与，推动人体器官捐献工作的开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f66958f37e39_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门、红十字会、医疗机构以及广播、电视、报刊、网络等媒体，", "本分句依上下文确定的适用主体", "", "开展人体器官捐献公益性宣传，普及人体器官捐献知识，营造良好舆论环境和社会氛围，科学引导公众积极参与，推动人体器官捐献工作的开展", .duty⟩
theorem rule_f66958f37e39_6 (e : Evidence) :
    review check_f66958f37e39_6 e = outcome check_f66958f37e39_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f66958f37e39_6.context = .yes ∧ e.party check_f66958f37e39_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f66958f37e39_6.action = .yes ∧ qualification check_f66958f37e39_6 e = .yes :=
  review_iff check_f66958f37e39_6 e
example : tests check_f66958f37e39_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十条（节选）　红十字会应当向捐献人亲属颁发人体器官捐献荣誉证书，建立人体器官捐献纪念设施、纪念网站，提供缅怀场所，组织开展悼念活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f66958f37e39_20 : Rule :=
  ⟨"红十字会", "本分句依上下文确定的适用主体", "", "向捐献人亲属颁发人体器官捐献荣誉证书，建立人体器官捐献纪念设施、纪念网站，提供缅怀场所，组织开展悼念活动", .duty⟩
theorem rule_f66958f37e39_20 (e : Evidence) :
    review check_f66958f37e39_20 e = outcome check_f66958f37e39_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f66958f37e39_20.context = .yes ∧ e.party check_f66958f37e39_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f66958f37e39_20.action = .yes ∧ qualification check_f66958f37e39_20 e = .yes :=
  review_iff check_f66958f37e39_20 e
example : tests check_f66958f37e39_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十七条（节选）　医疗机构及其医务人员获取、移植人体器官，应当对人体器官捐献人和获取的人体器官进行医学检查，对接受人接受人体器官移植的风险进行评估，并采取措施降低风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f66958f37e39_27 : Rule :=
  ⟨"医疗机构及其医务人员获取、移植人体器官，", "本分句依上下文确定的适用主体", "", "对人体器官捐献人和获取的人体器官进行医学检查，对接受人接受人体器官移植的风险进行评估，并采取措施降低风险", .duty⟩
theorem rule_f66958f37e39_27 (e : Evidence) :
    review check_f66958f37e39_27 e = outcome check_f66958f37e39_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f66958f37e39_27.context = .yes ∧ e.party check_f66958f37e39_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f66958f37e39_27.action = .yes ∧ qualification check_f66958f37e39_27 e = .yes :=
  review_iff check_f66958f37e39_27 e
example : tests check_f66958f37e39_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十二条（节选）　省人民代表大会及其常务委员会应当加强省人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52bf21deac90_12 : Rule :=
  ⟨"省人民代表大会及其常务委员会", "省人民代表大会及其常务委员会", "", "加强省人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化", .duty⟩
theorem rule_52bf21deac90_12 (e : Evidence) :
    review check_52bf21deac90_12 e = outcome check_52bf21deac90_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_52bf21deac90_12.context = .yes ∧ e.party check_52bf21deac90_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52bf21deac90_12.action = .yes ∧ qualification check_52bf21deac90_12 e = .yes :=
  review_iff check_52bf21deac90_12 e
example : tests check_52bf21deac90_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十四条（节选）　常委会会议除举行全体会议外，可以召开分组会议和联组会议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38997af1f283_14 : Rule :=
  ⟨"常委会会议除举行全体会议外，", "本分句依上下文确定的适用主体", "", "召开分组会议和联组会议", .choice⟩
theorem rule_38997af1f283_14 (e : Evidence) :
    review check_38997af1f283_14 e = outcome check_38997af1f283_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_38997af1f283_14.context = .yes ∧ e.party check_38997af1f283_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38997af1f283_14.action = .yes ∧ qualification check_38997af1f283_14 e = .yes :=
  review_iff check_38997af1f283_14 e
example : tests check_38997af1f283_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第九条（节选）　省人民代表大会举行会议前，代表按照选举单位组成代表团，代表人数较少的选举单位可以联合组成代表团；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84590a6880d3_9 : Rule :=
  ⟨"省人民代表大会举行会议前，代表按照选举单位组成代表团", "代表人数较少的选举单位", "", "联合组成代表团", .choice⟩
theorem rule_84590a6880d3_9 (e : Evidence) :
    review check_84590a6880d3_9 e = outcome check_84590a6880d3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_84590a6880d3_9.context = .yes ∧ e.party check_84590a6880d3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84590a6880d3_9.action = .yes ∧ qualification check_84590a6880d3_9 e = .yes :=
  review_iff check_84590a6880d3_9 e
example : tests check_84590a6880d3_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五十二条（节选）　各级人民法院应当会同相关部门和单位，建立健全信息共享和协同联动工作机制，提高财产查控、强制执行效率；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fccf89162cd6_52 : Rule :=
  ⟨"各级人民法院", "各级人民法院", "", "会同相关部门和单位，建立健全信息共享和协同联动工作机制，提高财产查控、强制执行效率", .duty⟩
theorem rule_fccf89162cd6_52 (e : Evidence) :
    review check_fccf89162cd6_52 e = outcome check_fccf89162cd6_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_fccf89162cd6_52.context = .yes ∧ e.party check_fccf89162cd6_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fccf89162cd6_52.action = .yes ∧ qualification check_fccf89162cd6_52 e = .yes :=
  review_iff check_fccf89162cd6_52 e
example : tests check_fccf89162cd6_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十五条（节选）　省人民政府应当制定政策，对长期在革命老区从事教育、科技、文化、卫生、农业等服务的专业技术人员，给予革命老区特殊工作津贴，在职务晋升、职称评定、业务培训、子女入学、医疗服务等方面实行倾斜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c07c8100ec8d_25 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "制定政策，对长期在革命老区从事教育、科技、文化、卫生、农业等服务的专业技术人员，给予革命老区特殊工作津贴，在职务晋升、职称评定、业务培训、子女入学、医疗服务等方面实行倾斜", .duty⟩
theorem rule_c07c8100ec8d_25 (e : Evidence) :
    review check_c07c8100ec8d_25 e = outcome check_c07c8100ec8d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c07c8100ec8d_25.context = .yes ∧ e.party check_c07c8100ec8d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c07c8100ec8d_25.action = .yes ∧ qualification check_c07c8100ec8d_25 e = .yes :=
  review_iff check_c07c8100ec8d_25 e
example : tests check_c07c8100ec8d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十三条（节选）　改革主体应当全面准确实施改革决策部署，提出改革任务清单、改革成果检验形式和改革时间表，加强统筹协调，强化改革责任，保障各项改革措施有效落实。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48e33b1633c8_23 : Rule :=
  ⟨"改革主体", "改革主体", "", "全面准确实施改革决策部署，提出改革任务清单、改革成果检验形式和改革时间表，加强统筹协调，强化改革责任，保障各项改革措施有效落实", .duty⟩
theorem rule_48e33b1633c8_23 (e : Evidence) :
    review check_48e33b1633c8_23 e = outcome check_48e33b1633c8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e33b1633c8_23.context = .yes ∧ e.party check_48e33b1633c8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e33b1633c8_23.action = .yes ∧ qualification check_48e33b1633c8_23 e = .yes :=
  review_iff check_48e33b1633c8_23 e
example : tests check_48e33b1633c8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第二十四条（节选）　必要时，可以责令暂停招标投标活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f89ec83c9176_24 : Rule :=
  ⟨"必要时，", "本分句依上下文确定的适用主体", "", "责令暂停招标投标活动", .choice⟩
theorem rule_f89ec83c9176_24 (e : Evidence) :
    review check_f89ec83c9176_24 e = outcome check_f89ec83c9176_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f89ec83c9176_24.context = .yes ∧ e.party check_f89ec83c9176_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f89ec83c9176_24.action = .yes ∧ qualification check_f89ec83c9176_24 e = .yes :=
  review_iff check_f89ec83c9176_24 e
example : tests check_f89ec83c9176_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第四十三条（节选）　公路管理机构应当完善公路保护举报制度，公开举报电话、通信地址或者电子邮件信箱，依法调查处理举报事项，将调查处理结果向举报人反馈，并为其保密；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90ef4a6a5fc5_43 : Rule :=
  ⟨"公路管理机构", "公路管理机构", "", "完善公路保护举报制度，公开举报电话、通信地址或者电子邮件信箱，依法调查处理举报事项，将调查处理结果向举报人反馈，并为其保密", .duty⟩
theorem rule_90ef4a6a5fc5_43 (e : Evidence) :
    review check_90ef4a6a5fc5_43 e = outcome check_90ef4a6a5fc5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ef4a6a5fc5_43.context = .yes ∧ e.party check_90ef4a6a5fc5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ef4a6a5fc5_43.action = .yes ∧ qualification check_90ef4a6a5fc5_43 e = .yes :=
  review_iff check_90ef4a6a5fc5_43 e
example : tests check_90ef4a6a5fc5_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第十四条（节选）　占地面积较小或者居住户数较少的多个相邻居住区，可以依照规定标准集中配建社区养老服务设施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fe3565e0c3c_14 : Rule :=
  ⟨"占地面积较小或者居住户数较少的多个相邻居住区，", "本分句依上下文确定的适用主体", "", "依照规定标准集中配建社区养老服务设施", .choice⟩
theorem rule_1fe3565e0c3c_14 (e : Evidence) :
    review check_1fe3565e0c3c_14 e = outcome check_1fe3565e0c3c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe3565e0c3c_14.context = .yes ∧ e.party check_1fe3565e0c3c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe3565e0c3c_14.action = .yes ∧ qualification check_1fe3565e0c3c_14 e = .yes :=
  review_iff check_1fe3565e0c3c_14 e
example : tests check_1fe3565e0c3c_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十四条（节选）　县级以上人民政府民政、卫生健康、人力资源和社会保障、教育等部门应当建立健全培训体系，加强养老服务从业人员职业技能培训和职业技能等级认定工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fe3565e0c3c_54 : Rule :=
  ⟨"县级以上人民政府民政、卫生健康、人力资源和社会保障、教育等部门", "县级以上人民政府民政、卫生健康、人力资源和社会保障、教育等部门", "", "建立健全培训体系，加强养老服务从业人员职业技能培训和职业技能等级认定工作", .duty⟩
theorem rule_1fe3565e0c3c_54 (e : Evidence) :
    review check_1fe3565e0c3c_54 e = outcome check_1fe3565e0c3c_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe3565e0c3c_54.context = .yes ∧ e.party check_1fe3565e0c3c_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe3565e0c3c_54.action = .yes ∧ qualification check_1fe3565e0c3c_54 e = .yes :=
  review_iff check_1fe3565e0c3c_54 e
example : tests check_1fe3565e0c3c_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第三十五条（节选）　拖拉机、联合收割机在行驶、作业过程中造成人身伤亡事故后驾驶人逃逸的，由农机监理机构吊销其驾驶证，且终生不得重新取得驾驶证；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b7b746f2e6a_35 : Rule :=
  ⟨"拖拉机、联合收割机在行驶、作业过程中造成人身伤亡事故后驾驶人逃逸的，由农机监理机构吊销其驾驶证，且终生", "本分句依上下文确定的适用主体", "", "重新取得驾驶证", .ban⟩
theorem rule_8b7b746f2e6a_35 (e : Evidence) :
    review check_8b7b746f2e6a_35 e = outcome check_8b7b746f2e6a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b7b746f2e6a_35.context = .yes ∧ e.party check_8b7b746f2e6a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b7b746f2e6a_35.action = .yes ∧ qualification check_8b7b746f2e6a_35 e = .yes :=
  review_iff check_8b7b746f2e6a_35 e
example : tests check_8b7b746f2e6a_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第二十四条（节选）　属于首次引进的，引进单位应当就引进物种对生态环境的潜在影响进行风险分析，并向审批部门提交风险评估报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aefc36a52986_24 : Rule :=
  ⟨"属于首次引进的", "引进单位", "", "就引进物种对生态环境的潜在影响进行风险分析，并向审批部门提交风险评估报告", .duty⟩
theorem rule_aefc36a52986_24 (e : Evidence) :
    review check_aefc36a52986_24 e = outcome check_aefc36a52986_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_aefc36a52986_24.context = .yes ∧ e.party check_aefc36a52986_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aefc36a52986_24.action = .yes ∧ qualification check_aefc36a52986_24 e = .yes :=
  review_iff check_aefc36a52986_24 e
example : tests check_aefc36a52986_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十一条（节选）　省人民政府农业农村等部门应当建立健全农药、兽药、化肥销售信息追溯体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c543ab12af9d_21 : Rule :=
  ⟨"省人民政府农业农村等部门", "省人民政府农业农村等部门", "", "建立健全农药、兽药、化肥销售信息追溯体系", .duty⟩
theorem rule_c543ab12af9d_21 (e : Evidence) :
    review check_c543ab12af9d_21 e = outcome check_c543ab12af9d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c543ab12af9d_21.context = .yes ∧ e.party check_c543ab12af9d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c543ab12af9d_21.action = .yes ∧ qualification check_c543ab12af9d_21 e = .yes :=
  review_iff check_c543ab12af9d_21 e
example : tests check_c543ab12af9d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十五条（节选）　有分级标准或者使用添加剂的，应当标明产品质量等级、添加剂名称。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c543ab12af9d_35 : Rule :=
  ⟨"有分级标准或者使用添加剂的，", "本分句依上下文确定的适用主体", "", "标明产品质量等级、添加剂名称", .duty⟩
theorem rule_c543ab12af9d_35 (e : Evidence) :
    review check_c543ab12af9d_35 e = outcome check_c543ab12af9d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c543ab12af9d_35.context = .yes ∧ e.party check_c543ab12af9d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c543ab12af9d_35.action = .yes ∧ qualification check_c543ab12af9d_35 e = .yes :=
  review_iff check_c543ab12af9d_35 e
example : tests check_c543ab12af9d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当组织医疗机构为供养对象建立护理记录和健康档案，提供日常诊疗和体检服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1ef06c1e5ea_20 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "组织医疗机构为供养对象建立护理记录和健康档案，提供日常诊疗和体检服务", .duty⟩
theorem rule_d1ef06c1e5ea_20 (e : Evidence) :
    review check_d1ef06c1e5ea_20 e = outcome check_d1ef06c1e5ea_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1ef06c1e5ea_20.context = .yes ∧ e.party check_d1ef06c1e5ea_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1ef06c1e5ea_20.action = .yes ∧ qualification check_d1ef06c1e5ea_20 e = .yes :=
  review_iff check_d1ef06c1e5ea_20 e
example : tests check_d1ef06c1e5ea_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第四条（节选）　开发利用农村可再生能源应当坚持因地制宜、多能互补、综合利用、讲求效益和节约与开发并举的方针，遵循政府扶持、市场引导、群众自愿、社会参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93db01053232_4 : Rule :=
  ⟨"开发利用农村可再生能源", "本分句依上下文确定的适用主体", "", "坚持因地制宜、多能互补、综合利用、讲求效益和节约与开发并举的方针，遵循政府扶持、市场引导、群众自愿、社会参与的原则", .duty⟩
theorem rule_93db01053232_4 (e : Evidence) :
    review check_93db01053232_4 e = outcome check_93db01053232_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_93db01053232_4.context = .yes ∧ e.party check_93db01053232_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93db01053232_4.action = .yes ∧ qualification check_93db01053232_4 e = .yes :=
  review_iff check_93db01053232_4 e
example : tests check_93db01053232_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二十六条（节选）　省人民政府及其相关部门应当完善贫困地区教师、医疗卫生人员和农业技术人员聘用及职称评审政策，对长期在贫困地区服务的教师、医疗卫生人员和农业技术人员在职称晋升、聘用中给予倾斜；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26c40f5c1c83_26 : Rule :=
  ⟨"省人民政府及其相关部门", "省人民政府及其相关部门", "", "完善贫困地区教师、医疗卫生人员和农业技术人员聘用及职称评审政策，对长期在贫困地区服务的教师、医疗卫生人员和农业技术人员在职称晋升、聘用中给予倾斜", .duty⟩
theorem rule_26c40f5c1c83_26 (e : Evidence) :
    review check_26c40f5c1c83_26 e = outcome check_26c40f5c1c83_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_26c40f5c1c83_26.context = .yes ∧ e.party check_26c40f5c1c83_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26c40f5c1c83_26.action = .yes ∧ qualification check_26c40f5c1c83_26 e = .yes :=
  review_iff check_26c40f5c1c83_26 e
example : tests check_26c40f5c1c83_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三条（节选）　分洪区安全建设与管理，必须立足于分洪，坚持局部利益服从全局利益的原则，实行分洪时保安全，平时保农业丰收、保经济发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65e679f0a48d_3 : Rule :=
  ⟨"分洪区安全建设与管理，", "本分句依上下文确定的适用主体", "", "立足于分洪，坚持局部利益服从全局利益的原则，实行分洪时保安全，平时保农业丰收、保经济发展的方针", .duty⟩
theorem rule_65e679f0a48d_3 (e : Evidence) :
    review check_65e679f0a48d_3 e = outcome check_65e679f0a48d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e679f0a48d_3.context = .yes ∧ e.party check_65e679f0a48d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e679f0a48d_3.action = .yes ∧ qualification check_65e679f0a48d_3 e = .yes :=
  review_iff check_65e679f0a48d_3 e
example : tests check_65e679f0a48d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十条（节选）　分洪前必须将危险物品转至安全地带。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65e679f0a48d_10 : Rule :=
  ⟨"分洪前", "本分句依上下文确定的适用主体", "", "将危险物品转至安全地带", .duty⟩
theorem rule_65e679f0a48d_10 (e : Evidence) :
    review check_65e679f0a48d_10 e = outcome check_65e679f0a48d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e679f0a48d_10.context = .yes ∧ e.party check_65e679f0a48d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e679f0a48d_10.action = .yes ∧ qualification check_65e679f0a48d_10 e = .yes :=
  review_iff check_65e679f0a48d_10 e
example : tests check_65e679f0a48d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十六条（节选）　发展改革、商务等部门应当做好生活必需品的保障，及时供应灾民和防汛部队以及其他救灾人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65e679f0a48d_26 : Rule :=
  ⟨"发展改革、商务等部门", "发展改革、商务等部门", "", "做好生活必需品的保障，及时供应灾民和防汛部队以及其他救灾人员", .duty⟩
theorem rule_65e679f0a48d_26 (e : Evidence) :
    review check_65e679f0a48d_26 e = outcome check_65e679f0a48d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e679f0a48d_26.context = .yes ∧ e.party check_65e679f0a48d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e679f0a48d_26.action = .yes ∧ qualification check_65e679f0a48d_26 e = .yes :=
  review_iff check_65e679f0a48d_26 e
example : tests check_65e679f0a48d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第十九条（节选）　携犬只出户的，应当按照规定佩戴犬牌并束犬链牵引，及时清除犬只排泄物；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9375f55d4569_19 : Rule :=
  ⟨"携犬只出户的，", "本分句依上下文确定的适用主体", "", "按照规定佩戴犬牌并束犬链牵引，及时清除犬只排泄物", .duty⟩
theorem rule_9375f55d4569_19 (e : Evidence) :
    review check_9375f55d4569_19 e = outcome check_9375f55d4569_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9375f55d4569_19.context = .yes ∧ e.party check_9375f55d4569_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9375f55d4569_19.action = .yes ∧ qualification check_9375f55d4569_19 e = .yes :=
  review_iff check_9375f55d4569_19 e
example : tests check_9375f55d4569_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十五条（节选）　人身安全保护令应当送达申请人、被申请人、公安机关以及村（居）民委员会等有关组织。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a402c77fa88_35 : Rule :=
  ⟨"人身安全保护令", "本分句依上下文确定的适用主体", "", "送达申请人、被申请人、公安机关以及村（居）民委员会等有关组织", .duty⟩
theorem rule_6a402c77fa88_35 (e : Evidence) :
    review check_6a402c77fa88_35 e = outcome check_6a402c77fa88_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a402c77fa88_35.context = .yes ∧ e.party check_6a402c77fa88_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a402c77fa88_35.action = .yes ∧ qualification check_6a402c77fa88_35 e = .yes :=
  review_iff check_6a402c77fa88_35 e
example : tests check_6a402c77fa88_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三条（节选）　本省各级人大常委会任免国家机关工作人员，应当坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，贯彻新时代党的组织路线和干部工作方针政策，坚持党管干部原则，充分发扬民主，严格依法办事。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d0701d9bc1f_3 : Rule :=
  ⟨"本省各级人大常委会任免国家机关工作人员，", "本分句依上下文确定的适用主体", "", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，贯彻新时代党的组织路线和干部工作方针政策，坚持党管干部原则，充分发扬民主，严格依法办事", .duty⟩
theorem rule_6d0701d9bc1f_3 (e : Evidence) :
    review check_6d0701d9bc1f_3 e = outcome check_6d0701d9bc1f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d0701d9bc1f_3.context = .yes ∧ e.party check_6d0701d9bc1f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d0701d9bc1f_3.action = .yes ∧ qualification check_6d0701d9bc1f_3 e = .yes :=
  review_iff check_6d0701d9bc1f_3 e
example : tests check_6d0701d9bc1f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十条（节选）　省、市（州）土地行政主管部门经同级人民政府批准，可以聘请特邀土地监察专员或者向下一级人民政府土地行政主管部门委派土地监察专员，监督土地管理工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4631bcea6ac5_40 : Rule :=
  ⟨"省、市（州）土地行政主管部门经同级人民政府批准，", "本分句依上下文确定的适用主体", "", "聘请特邀土地监察专员或者向下一级人民政府土地行政主管部门委派土地监察专员，监督土地管理工作", .choice⟩
theorem rule_4631bcea6ac5_40 (e : Evidence) :
    review check_4631bcea6ac5_40 e = outcome check_4631bcea6ac5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_4631bcea6ac5_40.context = .yes ∧ e.party check_4631bcea6ac5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4631bcea6ac5_40.action = .yes ∧ qualification check_4631bcea6ac5_40 e = .yes :=
  review_iff check_4631bcea6ac5_40 e
example : tests check_4631bcea6ac5_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第二十一条（节选）　县级以上人民政府应当统一规划、科学布局开发区、工业园区等产业集聚区，依法进行规划环境影响评价，配套建设污水和固体废物集中处理设施，建立从源头到末端污染治理和资源化利用的全过程控制体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b306c911ce54_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "统一规划、科学布局开发区、工业园区等产业集聚区，依法进行规划环境影响评价，配套建设污水和固体废物集中处理设施，建立从源头到末端污染治理和资源化利用的全过程控制体系", .duty⟩
theorem rule_b306c911ce54_21 (e : Evidence) :
    review check_b306c911ce54_21 e = outcome check_b306c911ce54_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b306c911ce54_21.context = .yes ∧ e.party check_b306c911ce54_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b306c911ce54_21.action = .yes ∧ qualification check_b306c911ce54_21 e = .yes :=
  review_iff check_b306c911ce54_21 e
example : tests check_b306c911ce54_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十三条（节选）　地方金融组织存在重大风险隐患的，经注册地地方金融监督管理部门申请，省地方金融监督管理部门可以依法采取限制经营活动、责令暂停相关业务、责令停止增设分支机构、暂停登记事项变更等控制风险扩大的措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f44de9d7fdf_33 : Rule :=
  ⟨"地方金融组织存在重大风险隐患的，经注册地地方金融监督管理部门申请", "省地方金融监督管理部门", "依法", "采取限制经营活动、责令暂停相关业务、责令停止增设分支机构、暂停登记事项变更等控制风险扩大的措施", .choice⟩
theorem rule_4f44de9d7fdf_33 (e : Evidence) :
    review check_4f44de9d7fdf_33 e = outcome check_4f44de9d7fdf_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f44de9d7fdf_33.context = .yes ∧ e.party check_4f44de9d7fdf_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f44de9d7fdf_33.action = .yes ∧ qualification check_4f44de9d7fdf_33 e = .yes :=
  review_iff check_4f44de9d7fdf_33 e
example : tests check_4f44de9d7fdf_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十二条（节选）　在地质灾害易发区从事生产和建设的单位或者个人，应当采取预防措施，防止诱发地质灾害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c3a3bae48f9_12 : Rule :=
  ⟨"在地质灾害易发区从事生产和建设的单位或者个人，", "本分句依上下文确定的适用主体", "", "采取预防措施，防止诱发地质灾害", .duty⟩
theorem rule_0c3a3bae48f9_12 (e : Evidence) :
    review check_0c3a3bae48f9_12 e = outcome check_0c3a3bae48f9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c3a3bae48f9_12.context = .yes ∧ e.party check_0c3a3bae48f9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c3a3bae48f9_12.action = .yes ∧ qualification check_0c3a3bae48f9_12 e = .yes :=
  review_iff check_0c3a3bae48f9_12 e
example : tests check_0c3a3bae48f9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第六条（节选）　从事矿产资源勘查活动，必须申请勘查登记，领取矿产资源勘查许可证，取得探矿权，成为探矿权人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9b96ddbc9d3_6 : Rule :=
  ⟨"从事矿产资源勘查活动，", "本分句依上下文确定的适用主体", "", "申请勘查登记，领取矿产资源勘查许可证，取得探矿权，成为探矿权人", .duty⟩
theorem rule_f9b96ddbc9d3_6 (e : Evidence) :
    review check_f9b96ddbc9d3_6 e = outcome check_f9b96ddbc9d3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9b96ddbc9d3_6.context = .yes ∧ e.party check_f9b96ddbc9d3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9b96ddbc9d3_6.action = .yes ∧ qualification check_f9b96ddbc9d3_6 e = .yes :=
  review_iff check_f9b96ddbc9d3_6 e
example : tests check_f9b96ddbc9d3_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第二十二条（节选）　市、县人民政府应当划定城镇供水管道安全保护区，并设立警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d89cff50cae_22 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "划定城镇供水管道安全保护区，并设立警示标志", .duty⟩
theorem rule_8d89cff50cae_22 (e : Evidence) :
    review check_8d89cff50cae_22 e = outcome check_8d89cff50cae_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d89cff50cae_22.context = .yes ∧ e.party check_8d89cff50cae_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d89cff50cae_22.action = .yes ∧ qualification check_8d89cff50cae_22 e = .yes :=
  review_iff check_8d89cff50cae_22 e
example : tests check_8d89cff50cae_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三十七条（节选）　新建化工、印染、制药、涂装等工业项目，除统筹规划、单独布局的外，应当按照产业类别进入工业园区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5be3f7717b57_37 : Rule :=
  ⟨"新建化工、印染、制药、涂装等工业项目，除统筹规划、单独布局的外，", "本分句依上下文确定的适用主体", "", "按照产业类别进入工业园区", .duty⟩
theorem rule_5be3f7717b57_37 (e : Evidence) :
    review check_5be3f7717b57_37 e = outcome check_5be3f7717b57_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5be3f7717b57_37.context = .yes ∧ e.party check_5be3f7717b57_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5be3f7717b57_37.action = .yes ∧ qualification check_5be3f7717b57_37 e = .yes :=
  review_iff check_5be3f7717b57_37 e
example : tests check_5be3f7717b57_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十二条（节选）　施工单位应当在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染防治措施、举报电话等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5be3f7717b57_52 : Rule :=
  ⟨"施工单位", "施工单位", "", "在施工现场出入口公示施工现场负责人、环保监督员、扬尘污染防治措施、举报电话等信息", .duty⟩
theorem rule_5be3f7717b57_52 (e : Evidence) :
    review check_5be3f7717b57_52 e = outcome check_5be3f7717b57_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_5be3f7717b57_52.context = .yes ∧ e.party check_5be3f7717b57_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5be3f7717b57_52.action = .yes ∧ qualification check_5be3f7717b57_52 e = .yes :=
  review_iff check_5be3f7717b57_52 e
example : tests check_5be3f7717b57_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第二条（节选）　本省天然林应当全部纳入保护范围；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4ed74d30762_2 : Rule :=
  ⟨"本省天然林", "本分句依上下文确定的适用主体", "", "全部纳入保护范围", .duty⟩
theorem rule_a4ed74d30762_2 (e : Evidence) :
    review check_a4ed74d30762_2 e = outcome check_a4ed74d30762_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4ed74d30762_2.context = .yes ∧ e.party check_a4ed74d30762_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4ed74d30762_2.action = .yes ∧ qualification check_a4ed74d30762_2 e = .yes :=
  review_iff check_a4ed74d30762_2 e
example : tests check_a4ed74d30762_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第三十四条（节选）　学校在实验教学、实践教学、体育教学和科学实验前，应当对仪器电路、化学试剂、药品、体育设施、活动场所等进行检查，确保安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baff3bd55a11_34 : Rule :=
  ⟨"学校在实验教学、实践教学、体育教学和科学实验前，", "本分句依上下文确定的适用主体", "", "对仪器电路、化学试剂、药品、体育设施、活动场所等进行检查，确保安全", .duty⟩
theorem rule_baff3bd55a11_34 (e : Evidence) :
    review check_baff3bd55a11_34 e = outcome check_baff3bd55a11_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_baff3bd55a11_34.context = .yes ∧ e.party check_baff3bd55a11_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baff3bd55a11_34.action = .yes ∧ qualification check_baff3bd55a11_34 e = .yes :=
  review_iff check_baff3bd55a11_34 e
example : tests check_baff3bd55a11_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第三十九条（节选）　学校应当开设公共安全和生命安全教育课程，举办安全主题教育日（周、月）活动，定期组织开展突发事件应急演练；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baff3bd55a11_39 : Rule :=
  ⟨"学校", "学校", "", "开设公共安全和生命安全教育课程，举办安全主题教育日（周、月）活动，定期组织开展突发事件应急演练", .duty⟩
theorem rule_baff3bd55a11_39 (e : Evidence) :
    review check_baff3bd55a11_39 e = outcome check_baff3bd55a11_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_baff3bd55a11_39.context = .yes ∧ e.party check_baff3bd55a11_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baff3bd55a11_39.action = .yes ∧ qualification check_baff3bd55a11_39 e = .yes :=
  review_iff check_baff3bd55a11_39 e
example : tests check_baff3bd55a11_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险，消除重大安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aada10e7d458_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险，消除重大安全隐患", .duty⟩
theorem rule_aada10e7d458_3 (e : Evidence) :
    review check_aada10e7d458_3 e = outcome check_aada10e7d458_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_3.context = .yes ∧ e.party check_aada10e7d458_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_3.action = .yes ∧ qualification check_aada10e7d458_3 e = .yes :=
  review_iff check_aada10e7d458_3 e
example : tests check_aada10e7d458_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第十一条（节选）　生产经营单位应当采用有利于改善安全生产条件的新工艺、新技术、新材料、新设备，运用现代科学技术提高安全生产水平和事故防范能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aada10e7d458_11 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "采用有利于改善安全生产条件的新工艺、新技术、新材料、新设备，运用现代科学技术提高安全生产水平和事故防范能力", .duty⟩
theorem rule_aada10e7d458_11 (e : Evidence) :
    review check_aada10e7d458_11 e = outcome check_aada10e7d458_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_11.context = .yes ∧ e.party check_aada10e7d458_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_11.action = .yes ∧ qualification check_aada10e7d458_11 e = .yes :=
  review_iff check_aada10e7d458_11 e
example : tests check_aada10e7d458_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第十七条（节选）　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aada10e7d458_17 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_aada10e7d458_17 (e : Evidence) :
    review check_aada10e7d458_17 e = outcome check_aada10e7d458_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_17.context = .yes ∧ e.party check_aada10e7d458_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_17.action = .yes ∧ qualification check_aada10e7d458_17 e = .yes :=
  review_iff check_aada10e7d458_17 e
example : tests check_aada10e7d458_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四十一条（节选）　教学单位、培训机构和科研机构等应当加强安全教育和管理，保证教学、科研活动和生活设施、设备符合安全标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aada10e7d458_41 : Rule :=
  ⟨"教学单位、培训机构和科研机构等", "本分句依上下文确定的适用主体", "", "加强安全教育和管理，保证教学、科研活动和生活设施、设备符合安全标准", .duty⟩
theorem rule_aada10e7d458_41 (e : Evidence) :
    review check_aada10e7d458_41 e = outcome check_aada10e7d458_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_41.context = .yes ∧ e.party check_aada10e7d458_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_41.action = .yes ∧ qualification check_aada10e7d458_41 e = .yes :=
  review_iff check_aada10e7d458_41 e
example : tests check_aada10e7d458_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十一条（节选）　县级以上人民政府及负有安全生产监督管理职责的部门应当建立健全生产经营单位重大事故隐患治理督办制度，明确督办内容、流程、时限；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aada10e7d458_51 : Rule :=
  ⟨"县级以上人民政府及负有安全生产监督管理职责的部门", "县级以上人民政府及负有安全生产监督管理职责的部门", "", "建立健全生产经营单位重大事故隐患治理督办制度，明确督办内容、流程、时限", .duty⟩
theorem rule_aada10e7d458_51 (e : Evidence) :
    review check_aada10e7d458_51 e = outcome check_aada10e7d458_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_51.context = .yes ∧ e.party check_aada10e7d458_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_51.action = .yes ∧ qualification check_aada10e7d458_51 e = .yes :=
  review_iff check_aada10e7d458_51 e
example : tests check_aada10e7d458_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所、信教公民应当遵守宪法、法律、法规、规章，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb60720ae008_6 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、信教公民", "宗教团体、宗教院校、宗教活动场所、信教公民", "", "遵守宪法、法律、法规、规章，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_eb60720ae008_6 (e : Evidence) :
    review check_eb60720ae008_6 e = outcome check_eb60720ae008_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb60720ae008_6.context = .yes ∧ e.party check_eb60720ae008_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb60720ae008_6.action = .yes ∧ qualification check_eb60720ae008_6 e = .yes :=
  review_iff check_eb60720ae008_6 e
example : tests check_eb60720ae008_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第三十四条（节选）　省人民政府及其有关部门应当建立高校、科研机构创新资源共享平台，为中小企业和创业人员提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d76a19df33c5_34 : Rule :=
  ⟨"省人民政府及其有关部门", "省人民政府及其有关部门", "", "建立高校、科研机构创新资源共享平台，为中小企业和创业人员提供便利", .duty⟩
theorem rule_d76a19df33c5_34 (e : Evidence) :
    review check_d76a19df33c5_34 e = outcome check_d76a19df33c5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d76a19df33c5_34.context = .yes ∧ e.party check_d76a19df33c5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d76a19df33c5_34.action = .yes ∧ qualification check_d76a19df33c5_34 e = .yes :=
  review_iff check_d76a19df33c5_34 e
example : tests check_d76a19df33c5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第三条（节选）　县级以上人民政府应当对科技成果转化合理安排财政资金投入，积极发挥各类财政资金的引导作用，引导社会资金投入，构建多层次、多渠道投融资保障体系，推动科技成果转化资金投入的多元化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c92c55ac398_3 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "对科技成果转化合理安排财政资金投入，积极发挥各类财政资金的引导作用，引导社会资金投入，构建多层次、多渠道投融资保障体系，推动科技成果转化资金投入的多元化", .duty⟩
theorem rule_3c92c55ac398_3 (e : Evidence) :
    review check_3c92c55ac398_3 e = outcome check_3c92c55ac398_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c92c55ac398_3.context = .yes ∧ e.party check_3c92c55ac398_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c92c55ac398_3.action = .yes ∧ qualification check_3c92c55ac398_3 e = .yes :=
  review_iff check_3c92c55ac398_3 e
example : tests check_3c92c55ac398_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十条（节选）　以财政资金全额或者部分出资购买、建设的大型科学仪器设施，设施管理单位应当依法向社会提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c92c55ac398_10 : Rule :=
  ⟨"以财政资金全额或者部分出资购买、建设的大型科学仪器设施", "设施管理单位", "依法", "向社会提供共享服务", .duty⟩
theorem rule_3c92c55ac398_10 (e : Evidence) :
    review check_3c92c55ac398_10 e = outcome check_3c92c55ac398_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c92c55ac398_10.context = .yes ∧ e.party check_3c92c55ac398_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c92c55ac398_10.action = .yes ∧ qualification check_3c92c55ac398_10 e = .yes :=
  review_iff check_3c92c55ac398_10 e
example : tests check_3c92c55ac398_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十五条（节选）　在本省投资或者受聘于本省企业的台湾同胞及其随行眷属，从事经贸活动需要多次入出境的，可以按有关规定向公安机关申请办理一定期限多次有效入出境手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fad502b8d07c_15 : Rule :=
  ⟨"在本省投资或者受聘于本省企业的台湾同胞及其随行眷属，从事经贸活动需要多次入出境的，", "本分句依上下文确定的适用主体", "", "按有关规定向公安机关申请办理一定期限多次有效入出境手续", .choice⟩
theorem rule_fad502b8d07c_15 (e : Evidence) :
    review check_fad502b8d07c_15 e = outcome check_fad502b8d07c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fad502b8d07c_15.context = .yes ∧ e.party check_fad502b8d07c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fad502b8d07c_15.action = .yes ∧ qualification check_fad502b8d07c_15 e = .yes :=
  review_iff check_fad502b8d07c_15 e
example : tests check_fad502b8d07c_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十二条（节选）　工会应当积极与企业、行业协会就灵活就业和新就业形态女性劳动者的特殊权益保护和相关待遇开展协商，依法合理确定行业计件单价、订单分配、抽成比例、劳动定额、报酬支付办法、进入退出平台规则、工作时间、休息休假、劳动保护、奖惩制度、职业伤害保障等标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_404c86af48be_42 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "积极与企业、行业协会就灵活就业和新就业形态女性劳动者的特殊权益保护和相关待遇开展协商，依法合理确定行业计件单价、订单分配、抽成比例、劳动定额、报酬支付办法、进入退出平台规则、工作时间、休息休假、劳动保护、奖惩制度、职业伤害保障等标准", .duty⟩
theorem rule_404c86af48be_42 (e : Evidence) :
    review check_404c86af48be_42 e = outcome check_404c86af48be_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_404c86af48be_42.context = .yes ∧ e.party check_404c86af48be_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_404c86af48be_42.action = .yes ∧ qualification check_404c86af48be_42 e = .yes :=
  review_iff check_404c86af48be_42 e
example : tests check_404c86af48be_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十二条（节选）　工会应当积极与行业协会、平台企业、平台合作用工企业等就计件单价、抽成比例、报酬构成及支付办法、劳动量与劳动强度、工作时间、劳动保护和订单分配、职业伤害保障等涉及劳动者权益的事项开展集体协商，签订集体合同，维护新就业形态劳动者合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d2ca807370c_22 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "积极与行业协会、平台企业、平台合作用工企业等就计件单价、抽成比例、报酬构成及支付办法、劳动量与劳动强度、工作时间、劳动保护和订单分配、职业伤害保障等涉及劳动者权益的事项开展集体协商，签订集体合同，维护新就业形态劳动者合法权益", .duty⟩
theorem rule_6d2ca807370c_22 (e : Evidence) :
    review check_6d2ca807370c_22 e = outcome check_6d2ca807370c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2ca807370c_22.context = .yes ∧ e.party check_6d2ca807370c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2ca807370c_22.action = .yes ∧ qualification check_6d2ca807370c_22 e = .yes :=
  review_iff check_6d2ca807370c_22 e
example : tests check_6d2ca807370c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十六条（节选）　企业或者主管部门应当依照国家规定通知工会参加劳动条件、安全卫生设施的设计审查、竣工验收工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d2ca807370c_26 : Rule :=
  ⟨"企业或者主管部门", "企业或者主管部门", "", "依照国家规定通知工会参加劳动条件、安全卫生设施的设计审查、竣工验收工作", .duty⟩
theorem rule_6d2ca807370c_26 (e : Evidence) :
    review check_6d2ca807370c_26 e = outcome check_6d2ca807370c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2ca807370c_26.context = .yes ∧ e.party check_6d2ca807370c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2ca807370c_26.action = .yes ∧ qualification check_6d2ca807370c_26 e = .yes :=
  review_iff check_6d2ca807370c_26 e
example : tests check_6d2ca807370c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十八条（节选）　归侨、侨眷因境外亲属病危、死亡或者限期处理境外财产等特殊情况急需出境，并符合出境条件的，公安机关应当优先办理手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51376753f2ce_28 : Rule :=
  ⟨"归侨、侨眷因境外亲属病危、死亡或者限期处理境外财产等特殊情况急需出境，并符合出境条件的", "公安机关", "优先", "办理手续", .duty⟩
theorem rule_51376753f2ce_28 (e : Evidence) :
    review check_51376753f2ce_28 e = outcome check_51376753f2ce_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_51376753f2ce_28.context = .yes ∧ e.party check_51376753f2ce_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51376753f2ce_28.action = .yes ∧ qualification check_51376753f2ce_28 e = .yes :=
  review_iff check_51376753f2ce_28 e
example : tests check_51376753f2ce_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十四条（节选）　在国家机关、人民团体、企业事业单位工作的归侨，在人员精简、企业改制中应当照顾，妥善安排。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51376753f2ce_34 : Rule :=
  ⟨"在国家机关、人民团体、企业事业单位工作的归侨，在人员精简、企业改制中", "本分句依上下文确定的适用主体", "", "照顾，妥善安排", .duty⟩
theorem rule_51376753f2ce_34 (e : Evidence) :
    review check_51376753f2ce_34 e = outcome check_51376753f2ce_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_51376753f2ce_34.context = .yes ∧ e.party check_51376753f2ce_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51376753f2ce_34.action = .yes ∧ qualification check_51376753f2ce_34 e = .yes :=
  review_iff check_51376753f2ce_34 e
example : tests check_51376753f2ce_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第九条（节选）　对文物保护单位保护范围和建设控制地带内已有的危及文物保护单位安全、污染文物保护单位及其周边环境、影响文物保护单位历史风貌及景观的设施，所在地人民政府应当采取措施限期治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_803b2cd5f430_9 : Rule :=
  ⟨"对文物保护单位保护范围和建设控制地带内已有的危及文物保护单位安全、污染文物保护单位及其周边环境、影响文物保护单位历史风貌及景观的设施", "所在地人民政府", "", "采取措施限期治理", .duty⟩
theorem rule_803b2cd5f430_9 (e : Evidence) :
    review check_803b2cd5f430_9 e = outcome check_803b2cd5f430_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_803b2cd5f430_9.context = .yes ∧ e.party check_803b2cd5f430_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_803b2cd5f430_9.action = .yes ∧ qualification check_803b2cd5f430_9 e = .yes :=
  review_iff check_803b2cd5f430_9 e
example : tests check_803b2cd5f430_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十二条（节选）　学校、幼儿园应当建立校园安全制度，配备或者聘请专兼职保卫人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e363feb4d1f9_22 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "建立校园安全制度，配备或者聘请专兼职保卫人员", .duty⟩
theorem rule_e363feb4d1f9_22 (e : Evidence) :
    review check_e363feb4d1f9_22 e = outcome check_e363feb4d1f9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_22.context = .yes ∧ e.party check_e363feb4d1f9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_22.action = .yes ∧ qualification check_e363feb4d1f9_22 e = .yes :=
  review_iff check_e363feb4d1f9_22 e
example : tests check_e363feb4d1f9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十七条（节选）　公安、卫生、文化、环境保护、工商、住房和城乡建设等行政部门，应当加强对学校、幼儿园、托儿所周边治安、交通、食品安全、文化市场、环境、广告、市政设施等方面的监管和综合治理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e363feb4d1f9_27 : Rule :=
  ⟨"公安、卫生、文化、环境保护、工商、住房和城乡建设等行政部门，", "本分句依上下文确定的适用主体", "", "加强对学校、幼儿园、托儿所周边治安、交通、食品安全、文化市场、环境、广告、市政设施等方面的监管和综合治理", .duty⟩
theorem rule_e363feb4d1f9_27 (e : Evidence) :
    review check_e363feb4d1f9_27 e = outcome check_e363feb4d1f9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_27.context = .yes ∧ e.party check_e363feb4d1f9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_27.action = .yes ∧ qualification check_e363feb4d1f9_27 e = .yes :=
  review_iff check_e363feb4d1f9_27 e
example : tests check_e363feb4d1f9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十九条（节选）　中小学校园周边二百米范围内不得开设互联网上网服务营业场所、营业性歌舞娱乐场所等不适宜未成年人活动的场所；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e363feb4d1f9_29 : Rule :=
  ⟨"中小学校园周边二百米范围内", "本分句依上下文确定的适用主体", "", "开设互联网上网服务营业场所、营业性歌舞娱乐场所等不适宜未成年人活动的场所", .ban⟩
theorem rule_e363feb4d1f9_29 (e : Evidence) :
    review check_e363feb4d1f9_29 e = outcome check_e363feb4d1f9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_29.context = .yes ∧ e.party check_e363feb4d1f9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_29.action = .yes ∧ qualification check_e363feb4d1f9_29 e = .yes :=
  review_iff check_e363feb4d1f9_29 e
example : tests check_e363feb4d1f9_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十一条（节选）　公安机关、人民检察院讯问未成年犯罪嫌疑人，询问未成年被害人、未成年证人时，应当通知监护人到场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e363feb4d1f9_41 : Rule :=
  ⟨"公安机关、人民检察院讯问未成年犯罪嫌疑人，询问未成年被害人、未成年证人时，", "本分句依上下文确定的适用主体", "", "通知监护人到场", .duty⟩
theorem rule_e363feb4d1f9_41 (e : Evidence) :
    review check_e363feb4d1f9_41 e = outcome check_e363feb4d1f9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_41.context = .yes ∧ e.party check_e363feb4d1f9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_41.action = .yes ∧ qualification check_e363feb4d1f9_41 e = .yes :=
  review_iff check_e363feb4d1f9_41 e
example : tests check_e363feb4d1f9_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第八条（节选）　从事婚检的单位和医务人员，应当严格执行国家和省卫生健康主管部门的有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55aa4e3a1c75_8 : Rule :=
  ⟨"从事婚检的单位和医务人员，", "本分句依上下文确定的适用主体", "", "严格执行国家和省卫生健康主管部门的有关规定", .duty⟩
theorem rule_55aa4e3a1c75_8 (e : Evidence) :
    review check_55aa4e3a1c75_8 e = outcome check_55aa4e3a1c75_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_55aa4e3a1c75_8.context = .yes ∧ e.party check_55aa4e3a1c75_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55aa4e3a1c75_8.action = .yes ∧ qualification check_55aa4e3a1c75_8 e = .yes :=
  review_iff check_55aa4e3a1c75_8 e
example : tests check_55aa4e3a1c75_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十五条（节选）　高危孕妇应当到有条件的医疗保健机构住院分娩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55aa4e3a1c75_15 : Rule :=
  ⟨"高危孕妇", "本分句依上下文确定的适用主体", "", "到有条件的医疗保健机构住院分娩", .duty⟩
theorem rule_55aa4e3a1c75_15 (e : Evidence) :
    review check_55aa4e3a1c75_15 e = outcome check_55aa4e3a1c75_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_55aa4e3a1c75_15.context = .yes ∧ e.party check_55aa4e3a1c75_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55aa4e3a1c75_15.action = .yes ∧ qualification check_55aa4e3a1c75_15 e = .yes :=
  review_iff check_55aa4e3a1c75_15 e
example : tests check_55aa4e3a1c75_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十六条（节选）　各级人民政府应当加强对人工影响天气工作的领导，将人工影响天气工作纳入当地抗灾常备计划，提供所需的条件和经费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb57d4479c58_16 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强对人工影响天气工作的领导，将人工影响天气工作纳入当地抗灾常备计划，提供所需的条件和经费", .duty⟩
theorem rule_cb57d4479c58_16 (e : Evidence) :
    review check_cb57d4479c58_16 e = outcome check_cb57d4479c58_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb57d4479c58_16.context = .yes ∧ e.party check_cb57d4479c58_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb57d4479c58_16.action = .yes ∧ qualification check_cb57d4479c58_16 e = .yes :=
  review_iff check_cb57d4479c58_16 e
example : tests check_cb57d4479c58_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十八条（节选）　从事防雷检测的机构应当具备相应资质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb57d4479c58_18 : Rule :=
  ⟨"从事防雷检测的机构", "从事防雷检测的机构", "", "具备相应资质", .duty⟩
theorem rule_cb57d4479c58_18 (e : Evidence) :
    review check_cb57d4479c58_18 e = outcome check_cb57d4479c58_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb57d4479c58_18.context = .yes ∧ e.party check_cb57d4479c58_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb57d4479c58_18.action = .yes ∧ qualification check_cb57d4479c58_18 e = .yes :=
  review_iff check_cb57d4479c58_18 e
example : tests check_cb57d4479c58_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十四条（节选）　对渔业资源造成损害的，应当责令其赔偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cb718d21210_24 : Rule :=
  ⟨"对渔业资源造成损害的，", "本分句依上下文确定的适用主体", "", "责令其赔偿", .duty⟩
theorem rule_0cb718d21210_24 (e : Evidence) :
    review check_0cb718d21210_24 e = outcome check_0cb718d21210_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cb718d21210_24.context = .yes ∧ e.party check_0cb718d21210_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cb718d21210_24.action = .yes ∧ qualification check_0cb718d21210_24 e = .yes :=
  review_iff check_0cb718d21210_24 e
example : tests check_0cb718d21210_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，模范遵守和执行道路交通安全法律、法规，公正、文明执法，维护道路交通秩序，保障道路交通安全畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c95c89e21102_6 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "依法", "履行职责，模范遵守和执行道路交通安全法律、法规，公正、文明执法，维护道路交通秩序，保障道路交通安全畅通", .duty⟩
theorem rule_c95c89e21102_6 (e : Evidence) :
    review check_c95c89e21102_6 e = outcome check_c95c89e21102_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_6.context = .yes ∧ e.party check_c95c89e21102_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_6.action = .yes ∧ qualification check_c95c89e21102_6 e = .yes :=
  review_iff check_c95c89e21102_6 e
example : tests check_c95c89e21102_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十六条（节选）　持本省机动车驾驶证的驾驶人在道路交通安全违法行为或者交通事故处理完毕后，一个记分周期内累积记分未达到满分的，可以申请参加驾驶证核发地或者经常居住地公安机关交通管理部门组织的为期一日的道路交通安全法律法规和相关知识教育。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c95c89e21102_16 : Rule :=
  ⟨"持本省机动车驾驶证的驾驶人在道路交通安全违法行为或者交通事故处理完毕后，一个记分周期内累积记分未达到满分的，", "本分句依上下文确定的适用主体", "", "申请参加驾驶证核发地或者经常居住地公安机关交通管理部门组织的为期一日的道路交通安全法律法规和相关知识教育", .choice⟩
theorem rule_c95c89e21102_16 (e : Evidence) :
    review check_c95c89e21102_16 e = outcome check_c95c89e21102_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_16.context = .yes ∧ e.party check_c95c89e21102_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_16.action = .yes ∧ qualification check_c95c89e21102_16 e = .yes :=
  review_iff check_c95c89e21102_16 e
example : tests check_c95c89e21102_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十九条（节选）　运送货币和有价证券的押运车、执行邮件运输投递任务的邮政车，可以在禁停地段临时停车，在不影响交通安全的情况下通过禁行路段。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c95c89e21102_29 : Rule :=
  ⟨"运送货币和有价证券的押运车、执行邮件运输投递任务的邮政车，", "本分句依上下文确定的适用主体", "", "在禁停地段临时停车，在不影响交通安全的情况下通过禁行路段", .choice⟩
theorem rule_c95c89e21102_29 (e : Evidence) :
    review check_c95c89e21102_29 e = outcome check_c95c89e21102_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_29.context = .yes ∧ e.party check_c95c89e21102_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_29.action = .yes ∧ qualification check_c95c89e21102_29 e = .yes :=
  review_iff check_c95c89e21102_29 e
example : tests check_c95c89e21102_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十条（节选）　公安机关交通管理部门接到交通事故报警后，应当按照规定迅速处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c95c89e21102_40 : Rule :=
  ⟨"公安机关交通管理部门接到交通事故报警后，", "本分句依上下文确定的适用主体", "", "按照规定迅速处理", .duty⟩
theorem rule_c95c89e21102_40 (e : Evidence) :
    review check_c95c89e21102_40 e = outcome check_c95c89e21102_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_40.context = .yes ∧ e.party check_c95c89e21102_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_40.action = .yes ∧ qualification check_c95c89e21102_40 e = .yes :=
  review_iff check_c95c89e21102_40 e
example : tests check_c95c89e21102_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十四条（节选）　交通事故现场勘查完毕，当事人应当按照公安机关交通管理部门的要求，及时将车辆移至不妨碍交通的地方并清理现场，迅速恢复交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c95c89e21102_44 : Rule :=
  ⟨"交通事故现场勘查完毕", "当事人", "", "按照公安机关交通管理部门的要求，及时将车辆移至不妨碍交通的地方并清理现场，迅速恢复交通", .duty⟩
theorem rule_c95c89e21102_44 (e : Evidence) :
    review check_c95c89e21102_44 e = outcome check_c95c89e21102_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_44.context = .yes ∧ e.party check_c95c89e21102_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_44.action = .yes ∧ qualification check_c95c89e21102_44 e = .yes :=
  review_iff check_c95c89e21102_44 e
example : tests check_c95c89e21102_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十六条（节选）　运输、邮寄、携带国家和省重点保护的野生动物或其产品，必须办理准运证或允许进出口证明书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5354f9d80627_26 : Rule :=
  ⟨"运输、邮寄、携带国家和省重点保护的野生动物或其产品，", "本分句依上下文确定的适用主体", "", "办理准运证或允许进出口证明书", .duty⟩
theorem rule_5354f9d80627_26 (e : Evidence) :
    review check_5354f9d80627_26 e = outcome check_5354f9d80627_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5354f9d80627_26.context = .yes ∧ e.party check_5354f9d80627_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5354f9d80627_26.action = .yes ∧ qualification check_5354f9d80627_26 e = .yes :=
  review_iff check_5354f9d80627_26 e
example : tests check_5354f9d80627_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十二条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5ce9bba9c43_12 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_f5ce9bba9c43_12 (e : Evidence) :
    review check_f5ce9bba9c43_12 e = outcome check_f5ce9bba9c43_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5ce9bba9c43_12.context = .yes ∧ e.party check_f5ce9bba9c43_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5ce9bba9c43_12.action = .yes ∧ qualification check_f5ce9bba9c43_12 e = .yes :=
  review_iff check_f5ce9bba9c43_12 e
example : tests check_f5ce9bba9c43_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十三条（节选）　依法举行的集会、游行、示威除主管机关批准许可参加者外，其他人员不得加入；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5ce9bba9c43_13 : Rule :=
  ⟨"依法举行的集会、游行、示威除主管机关批准许可参加者外", "其他人员", "", "加入", .ban⟩
theorem rule_f5ce9bba9c43_13 (e : Evidence) :
    review check_f5ce9bba9c43_13 e = outcome check_f5ce9bba9c43_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5ce9bba9c43_13.context = .yes ∧ e.party check_f5ce9bba9c43_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5ce9bba9c43_13.action = .yes ∧ qualification check_f5ce9bba9c43_13 e = .yes :=
  review_iff check_f5ce9bba9c43_13 e
example : tests check_f5ce9bba9c43_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十一条（节选）　各项操作过程和监测数据应当有完整、准确的记录和统计报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2128ffcf33db_11 : Rule :=
  ⟨"各项操作过程和监测数据", "本分句依上下文确定的适用主体", "", "有完整、准确的记录和统计报告", .duty⟩
theorem rule_2128ffcf33db_11 (e : Evidence) :
    review check_2128ffcf33db_11 e = outcome check_2128ffcf33db_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2128ffcf33db_11.context = .yes ∧ e.party check_2128ffcf33db_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2128ffcf33db_11.action = .yes ∧ qualification check_2128ffcf33db_11 e = .yes :=
  review_iff check_2128ffcf33db_11 e
example : tests check_2128ffcf33db_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十一条（节选）　县级以上人民政府公安、司法行政、人力资源和社会保障、文化和旅游、市场监督管理、广播电视、体育等主管部门，人民法院、人民检察院以及工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会应当按照各自职责做好家庭教育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab603a8d45d2_21 : Rule :=
  ⟨"县级以上人民政府公安、司法行政、人力资源和社会保障、文化和旅游、市场监督管理、广播电视、体育等主管部门", "人民法院、人民检察院以及工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会", "", "按照各自职责做好家庭教育工作", .duty⟩
theorem rule_ab603a8d45d2_21 (e : Evidence) :
    review check_ab603a8d45d2_21 e = outcome check_ab603a8d45d2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab603a8d45d2_21.context = .yes ∧ e.party check_ab603a8d45d2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab603a8d45d2_21.action = .yes ∧ qualification check_ab603a8d45d2_21 e = .yes :=
  review_iff check_ab603a8d45d2_21 e
example : tests check_ab603a8d45d2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十九条（节选）　作出责令接受家庭教育指导决定的公安机关、人民法院、人民检察院可以会同妇女联合会和教育行政主管部门，组织或者委托从事家庭教育服务的机构对未成年人的父母或者其他监护人开展家庭教育指导。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab603a8d45d2_49 : Rule :=
  ⟨"作出责令接受家庭教育指导决定的公安机关、人民法院、人民检察院", "作出责令接受家庭教育指导决定的公安机关、人民法院、人民检察院", "", "会同妇女联合会和教育行政主管部门，组织或者委托从事家庭教育服务的机构对未成年人的父母或者其他监护人开展家庭教育指导", .choice⟩
theorem rule_ab603a8d45d2_49 (e : Evidence) :
    review check_ab603a8d45d2_49 e = outcome check_ab603a8d45d2_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab603a8d45d2_49.context = .yes ∧ e.party check_ab603a8d45d2_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab603a8d45d2_49.action = .yes ∧ qualification check_ab603a8d45d2_49 e = .yes :=
  review_iff check_ab603a8d45d2_49 e
example : tests check_ab603a8d45d2_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十五条（节选）　公安、金融管理、人力资源和社会保障、住房和城乡建设、卫生健康、民政、农业农村、信访等部门和工会、共青团、妇联应当分类施策、综合施策，定期排查、及时预防化解重点领域矛盾纠纷以及其他社会矛盾风险，防止社会矛盾激化引发突发事件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f657c3caf6d_15 : Rule :=
  ⟨"公安、金融管理、人力资源和社会保障、住房和城乡建设、卫生健康、民政、农业农村、信访等部门和工会、共青团、妇联", "本分句依上下文确定的适用主体", "", "分类施策、综合施策，定期排查、及时预防化解重点领域矛盾纠纷以及其他社会矛盾风险，防止社会矛盾激化引发突发事件", .duty⟩
theorem rule_1f657c3caf6d_15 (e : Evidence) :
    review check_1f657c3caf6d_15 e = outcome check_1f657c3caf6d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f657c3caf6d_15.context = .yes ∧ e.party check_1f657c3caf6d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f657c3caf6d_15.action = .yes ∧ qualification check_1f657c3caf6d_15 e = .yes :=
  review_iff check_1f657c3caf6d_15 e
example : tests check_1f657c3caf6d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十条（节选）　建设工程开工前，建设单位应当依法向工程所在地建设行政主管部门申请领取施工许可证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f4ef5f0be3e_10 : Rule :=
  ⟨"建设工程开工前", "建设单位", "依法", "向工程所在地建设行政主管部门申请领取施工许可证", .duty⟩
theorem rule_6f4ef5f0be3e_10 (e : Evidence) :
    review check_6f4ef5f0be3e_10 e = outcome check_6f4ef5f0be3e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f4ef5f0be3e_10.context = .yes ∧ e.party check_6f4ef5f0be3e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f4ef5f0be3e_10.action = .yes ∧ qualification check_6f4ef5f0be3e_10 e = .yes :=
  review_iff check_6f4ef5f0be3e_10 e
example : tests check_6f4ef5f0be3e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十九条（节选）　建设行政主管部门、公安机关、司法机关应当密切配合，加强对建设工程发包、承包以及施工环境的综合治理，依法查处非法经营、强迫交易、欺行霸市等违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f4ef5f0be3e_19 : Rule :=
  ⟨"建设行政主管部门、公安机关、司法机关", "建设行政主管部门、公安机关、司法机关", "", "密切配合，加强对建设工程发包、承包以及施工环境的综合治理，依法查处非法经营、强迫交易、欺行霸市等违法犯罪行为", .duty⟩
theorem rule_6f4ef5f0be3e_19 (e : Evidence) :
    review check_6f4ef5f0be3e_19 e = outcome check_6f4ef5f0be3e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f4ef5f0be3e_19.context = .yes ∧ e.party check_6f4ef5f0be3e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f4ef5f0be3e_19.action = .yes ∧ qualification check_6f4ef5f0be3e_19 e = .yes :=
  review_iff check_6f4ef5f0be3e_19 e
example : tests check_6f4ef5f0be3e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十九条（节选）　建设单位、建筑业企业及其从业人员在建筑活动中应当讲诚信、守合同、重信誉，在建设工程的市场准入、发包承包、招标投标、合同造价、质量安全、中介服务等各个环节严格遵守法律法规和合同约定，自觉履行社会责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f4ef5f0be3e_49 : Rule :=
  ⟨"建设单位、建筑业企业及其从业人员在建筑活动中", "本分句依上下文确定的适用主体", "", "讲诚信、守合同、重信誉，在建设工程的市场准入、发包承包、招标投标、合同造价、质量安全、中介服务等各个环节严格遵守法律法规和合同约定，自觉履行社会责任", .duty⟩
theorem rule_6f4ef5f0be3e_49 (e : Evidence) :
    review check_6f4ef5f0be3e_49 e = outcome check_6f4ef5f0be3e_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f4ef5f0be3e_49.context = .yes ∧ e.party check_6f4ef5f0be3e_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f4ef5f0be3e_49.action = .yes ∧ qualification check_6f4ef5f0be3e_49 e = .yes :=
  review_iff check_6f4ef5f0be3e_49 e
example : tests check_6f4ef5f0be3e_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第二十九条（节选）　开发区所在地人民政府应当综合运用政府购买服务、资助、奖励等方式，支持建设各种形式的协同创新平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bc1d3a5fdd7_29 : Rule :=
  ⟨"开发区所在地人民政府", "开发区所在地人民政府", "", "综合运用政府购买服务、资助、奖励等方式，支持建设各种形式的协同创新平台", .duty⟩
theorem rule_6bc1d3a5fdd7_29 (e : Evidence) :
    review check_6bc1d3a5fdd7_29 e = outcome check_6bc1d3a5fdd7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bc1d3a5fdd7_29.context = .yes ∧ e.party check_6bc1d3a5fdd7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bc1d3a5fdd7_29.action = .yes ∧ qualification check_6bc1d3a5fdd7_29 e = .yes :=
  review_iff check_6bc1d3a5fdd7_29 e
example : tests check_6bc1d3a5fdd7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四条（节选）　依法服兵役是公民的光荣义务，公民应当自觉按照法律法规规定接受征集。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_4 : Rule :=
  ⟨"依法服兵役是公民的光荣义务", "公民", "", "自觉按照法律法规规定接受征集", .duty⟩
theorem rule_968c326561c4_4 (e : Evidence) :
    review check_968c326561c4_4 e = outcome check_968c326561c4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_4.context = .yes ∧ e.party check_968c326561c4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_4.action = .yes ∧ qualification check_968c326561c4_4 e = .yes :=
  review_iff check_968c326561c4_4 e
example : tests check_968c326561c4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第八条（节选）　机关、团体、企业事业单位和乡镇人民政府、街道办事处，应当根据县级人民政府的安排和要求，在征兵办公室组织下，办理本单位和本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_8 : Rule :=
  ⟨"机关、团体、企业事业单位和乡镇人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "根据县级人民政府的安排和要求，在征兵办公室组织下，办理本单位和本行政区域的征兵工作", .duty⟩
theorem rule_968c326561c4_8 (e : Evidence) :
    review check_968c326561c4_8 e = outcome check_968c326561c4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_8.context = .yes ∧ e.party check_968c326561c4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_8.action = .yes ∧ qualification check_968c326561c4_8 e = .yes :=
  review_iff check_968c326561c4_8 e
example : tests check_968c326561c4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第九条（节选）　县级以上人民政府兵役机关应当会同宣传、教育、人力资源和社会保障、文化和旅游、退役军人事务等部门，加强征兵工作相关法律、法规和政策宣传，鼓励公民积极应征。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_9 : Rule :=
  ⟨"县级以上人民政府兵役机关", "县级以上人民政府兵役机关", "", "会同宣传、教育、人力资源和社会保障、文化和旅游、退役军人事务等部门，加强征兵工作相关法律、法规和政策宣传，鼓励公民积极应征", .duty⟩
theorem rule_968c326561c4_9 (e : Evidence) :
    review check_968c326561c4_9 e = outcome check_968c326561c4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_9.context = .yes ∧ e.party check_968c326561c4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_9.action = .yes ∧ qualification check_968c326561c4_9 e = .yes :=
  review_iff check_968c326561c4_9 e
example : tests check_968c326561c4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十四条（节选）　县级以上人民政府兵役机关和教育、人力资源和社会保障等部门以及共产主义青年团，应当指导、支持和协调普通高等学校、高级技工学校和技师学院等开展兵员预征预储工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_14 : Rule :=
  ⟨"县级以上人民政府兵役机关和教育、人力资源和社会保障等部门以及共产主义青年团，", "本分句依上下文确定的适用主体", "", "指导、支持和协调普通高等学校、高级技工学校和技师学院等开展兵员预征预储工作", .duty⟩
theorem rule_968c326561c4_14 (e : Evidence) :
    review check_968c326561c4_14 e = outcome check_968c326561c4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_14.context = .yes ∧ e.party check_968c326561c4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_14.action = .yes ∧ qualification check_968c326561c4_14 e = .yes :=
  review_iff check_968c326561c4_14 e
example : tests check_968c326561c4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十九条（节选）　应征公民为普通高等学校的全日制在校生、应届毕业生的，可以在入学前户籍所在地或者学校所在地应征。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_19 : Rule :=
  ⟨"应征公民为普通高等学校的全日制在校生、应届毕业生的，", "本分句依上下文确定的适用主体", "", "在入学前户籍所在地或者学校所在地应征", .choice⟩
theorem rule_968c326561c4_19 (e : Evidence) :
    review check_968c326561c4_19 e = outcome check_968c326561c4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_19.context = .yes ∧ e.party check_968c326561c4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_19.action = .yes ∧ qualification check_968c326561c4_19 e = .yes :=
  review_iff check_968c326561c4_19 e
example : tests check_968c326561c4_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十条（节选）　县级以上人民政府公安、卫生健康、教育等部门应当按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_20 : Rule :=
  ⟨"县级以上人民政府公安、卫生健康、教育等部门", "县级以上人民政府公安、卫生健康、教育等部门", "", "按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查", .duty⟩
theorem rule_968c326561c4_20 (e : Evidence) :
    review check_968c326561c4_20 e = outcome check_968c326561c4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_20.context = .yes ∧ e.party check_968c326561c4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_20.action = .yes ∧ qualification check_968c326561c4_20 e = .yes :=
  review_iff check_968c326561c4_20 e
example : tests check_968c326561c4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十一条（节选）　预定征集的应征公民应当根据县级人民政府兵役机关的通知按时应征。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_21 : Rule :=
  ⟨"预定征集的应征公民", "预定征集的应征公民", "", "根据县级人民政府兵役机关的通知按时应征", .duty⟩
theorem rule_968c326561c4_21 (e : Evidence) :
    review check_968c326561c4_21 e = outcome check_968c326561c4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_21.context = .yes ∧ e.party check_968c326561c4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_21.action = .yes ∧ qualification check_968c326561c4_21 e = .yes :=
  review_iff check_968c326561c4_21 e
example : tests check_968c326561c4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十四条（节选）　体格检查前，县级以上人民政府征兵办公室应当组织对体检对象的身份、户籍、文化程度、专业技能、病史等相关信息进行现场核对；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_24 : Rule :=
  ⟨"体格检查前，县级以上人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "组织对体检对象的身份、户籍、文化程度、专业技能、病史等相关信息进行现场核对", .duty⟩
theorem rule_968c326561c4_24 (e : Evidence) :
    review check_968c326561c4_24 e = outcome check_968c326561c4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_24.context = .yes ∧ e.party check_968c326561c4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_24.action = .yes ∧ qualification check_968c326561c4_24 e = .yes :=
  review_iff check_968c326561c4_24 e
example : tests check_968c326561c4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十一条（节选）　烈士、因公牺牲军人、病故军人的子女、兄弟姐妹和现役军人子女，本人自愿应征并且符合条件的，应当优先批准其服现役。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_31 : Rule :=
  ⟨"烈士、因公牺牲军人、病故军人的子女、兄弟姐妹和现役军人子女，本人自愿应征并且符合条件的，", "本分句依上下文确定的适用主体", "优先", "批准其服现役", .duty⟩
theorem rule_968c326561c4_31 (e : Evidence) :
    review check_968c326561c4_31 e = outcome check_968c326561c4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_31.context = .yes ∧ e.party check_968c326561c4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_31.action = .yes ∧ qualification check_968c326561c4_31 e = .yes :=
  review_iff check_968c326561c4_31 e
example : tests check_968c326561c4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十三条（节选）　公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，建立新兵入伍档案，并通知其户籍所在地的户口登记机关、户籍所在地和征集地的退役军人事务部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_33 : Rule :=
  ⟨"公示期满，县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，建立新兵入伍档案，并通知其户籍所在地的户口登记机关、户籍所在地和征集地的退役军人事务部门", .duty⟩
theorem rule_968c326561c4_33 (e : Evidence) :
    review check_968c326561c4_33 e = outcome check_968c326561c4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_33.context = .yes ∧ e.party check_968c326561c4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_33.action = .yes ∧ qualification check_968c326561c4_33 e = .yes :=
  review_iff check_968c326561c4_33 e
example : tests check_968c326561c4_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十五条（节选）　征兵工作应当严格遵守廉洁征兵有关规定，依法实行公开公示制度，开展军地联合监督检查，发挥廉洁征兵监督员作用，确保征兵工作公平、公正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968c326561c4_45 : Rule :=
  ⟨"征兵工作", "征兵工作", "", "严格遵守廉洁征兵有关规定，依法实行公开公示制度，开展军地联合监督检查，发挥廉洁征兵监督员作用，确保征兵工作公平、公正", .duty⟩
theorem rule_968c326561c4_45 (e : Evidence) :
    review check_968c326561c4_45 e = outcome check_968c326561c4_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_45.context = .yes ∧ e.party check_968c326561c4_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_45.action = .yes ∧ qualification check_968c326561c4_45 e = .yes :=
  review_iff check_968c326561c4_45 e
example : tests check_968c326561c4_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第五十三条（节选）　公安机关、国家安全机关以及网信、数据等部门应当按照职责分工建立健全数据安全审查、风险评估、信息共享、监测预警、报告机制，加强数据安全风险信息的获取、分析、研判、预警工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20f8718c0a5b_53 : Rule :=
  ⟨"公安机关、国家安全机关以及网信、数据等部门", "公安机关、国家安全机关以及网信、数据等部门", "", "按照职责分工建立健全数据安全审查、风险评估、信息共享、监测预警、报告机制，加强数据安全风险信息的获取、分析、研判、预警工作", .duty⟩
theorem rule_20f8718c0a5b_53 (e : Evidence) :
    review check_20f8718c0a5b_53 e = outcome check_20f8718c0a5b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_20f8718c0a5b_53.context = .yes ∧ e.party check_20f8718c0a5b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20f8718c0a5b_53.action = .yes ∧ qualification check_20f8718c0a5b_53 e = .yes :=
  review_iff check_20f8718c0a5b_53 e
example : tests check_20f8718c0a5b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三十三条（节选）　旅游经营者及其从业人员在旅游经营活动中应当向旅游者宣传旅游生态环境保护知识，引导旅游者健康、文明旅游，劝阻破坏旅游生态环境和违反社会公德的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1ee77ccddae_33 : Rule :=
  ⟨"旅游经营者及其从业人员在旅游经营活动中", "本分句依上下文确定的适用主体", "", "向旅游者宣传旅游生态环境保护知识，引导旅游者健康、文明旅游，劝阻破坏旅游生态环境和违反社会公德的行为", .duty⟩
theorem rule_f1ee77ccddae_33 (e : Evidence) :
    review check_f1ee77ccddae_33 e = outcome check_f1ee77ccddae_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1ee77ccddae_33.context = .yes ∧ e.party check_f1ee77ccddae_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1ee77ccddae_33.action = .yes ∧ qualification check_f1ee77ccddae_33 e = .yes :=
  review_iff check_f1ee77ccddae_33 e
example : tests check_f1ee77ccddae_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十四条（节选）　销售依法取得型号核准的无线电发射设备，应当通过无线电发射设备销售备案信息平台向省无线电管理机构办理销售备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4f7a9a06d81_24 : Rule :=
  ⟨"销售依法取得型号核准的无线电发射设备，", "本分句依上下文确定的适用主体", "", "通过无线电发射设备销售备案信息平台向省无线电管理机构办理销售备案", .duty⟩
theorem rule_f4f7a9a06d81_24 (e : Evidence) :
    review check_f4f7a9a06d81_24 e = outcome check_f4f7a9a06d81_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4f7a9a06d81_24.context = .yes ∧ e.party check_f4f7a9a06d81_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4f7a9a06d81_24.action = .yes ∧ qualification check_f4f7a9a06d81_24 e = .yes :=
  review_iff check_f4f7a9a06d81_24 e
example : tests check_f4f7a9a06d81_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十九条（节选）　省无线电管理机构和其他有关部门、单位的工作人员应当对履行职责过程中知悉的通信秘密和无线电信号保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4f7a9a06d81_39 : Rule :=
  ⟨"省无线电管理机构和其他有关部门、单位的工作人员", "省无线电管理机构和其他有关部门、单位的工作人员", "", "对履行职责过程中知悉的通信秘密和无线电信号保密", .duty⟩
theorem rule_f4f7a9a06d81_39 (e : Evidence) :
    review check_f4f7a9a06d81_39 e = outcome check_f4f7a9a06d81_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4f7a9a06d81_39.context = .yes ∧ e.party check_f4f7a9a06d81_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4f7a9a06d81_39.action = .yes ∧ qualification check_f4f7a9a06d81_39 e = .yes :=
  review_iff check_f4f7a9a06d81_39 e
example : tests check_f4f7a9a06d81_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十九条（节选）　采伐疫木的单位或者个人应当按照疫区和疫木管理规定作业，并做好采伐山场和疫木堆场监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b3e925060c1_29 : Rule :=
  ⟨"采伐疫木的单位或者个人", "采伐疫木的单位或者个人", "", "按照疫区和疫木管理规定作业，并做好采伐山场和疫木堆场监管", .duty⟩
theorem rule_1b3e925060c1_29 (e : Evidence) :
    review check_1b3e925060c1_29 e = outcome check_1b3e925060c1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b3e925060c1_29.context = .yes ∧ e.party check_1b3e925060c1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b3e925060c1_29.action = .yes ∧ qualification check_1b3e925060c1_29 e = .yes :=
  review_iff check_1b3e925060c1_29 e
example : tests check_1b3e925060c1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第三十七条（节选）　县级以上人民政府林业主管部门和有关机关应当健全举报制度，公布举报电话，及时核实举报情况，依法处理并适时反馈；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b3e925060c1_37 : Rule :=
  ⟨"县级以上人民政府林业主管部门和有关机关", "县级以上人民政府林业主管部门和有关机关", "", "健全举报制度，公布举报电话，及时核实举报情况，依法处理并适时反馈", .duty⟩
theorem rule_1b3e925060c1_37 (e : Evidence) :
    review check_1b3e925060c1_37 e = outcome check_1b3e925060c1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b3e925060c1_37.context = .yes ∧ e.party check_1b3e925060c1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b3e925060c1_37.action = .yes ∧ qualification check_1b3e925060c1_37 e = .yes :=
  review_iff check_1b3e925060c1_37 e
example : tests check_1b3e925060c1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十五条（节选）　发生森林火灾时，当地人民政府应当立即组织有关部门和当地军民，采取措施，全力扑救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f689939c800a_15 : Rule :=
  ⟨"发生森林火灾时", "当地人民政府", "立即", "组织有关部门和当地军民，采取措施，全力扑救", .duty⟩
theorem rule_f689939c800a_15 (e : Evidence) :
    review check_f689939c800a_15 e = outcome check_f689939c800a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f689939c800a_15.context = .yes ∧ e.party check_f689939c800a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f689939c800a_15.action = .yes ∧ qualification check_f689939c800a_15 e = .yes :=
  review_iff check_f689939c800a_15 e
example : tests check_f689939c800a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
