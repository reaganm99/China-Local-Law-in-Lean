import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十一条（节选）　维护国家政治安全应当防范、制止和依法惩治任何叛国、分裂国家、煽动叛乱、颠覆或者煽动颠覆人民民主专政政权、煽动民族仇恨和民族歧视的行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_11 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "防范、制止和依法惩治任何叛国、分裂国家、煽动叛乱、颠覆或者煽动颠覆人民民主专政政权、煽动民族仇恨和民族歧视的行为", .duty⟩
theorem rule_18b607b76238_11 (e : Evidence) :
    review check_18b607b76238_11 e = outcome check_18b607b76238_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_11.context = .yes ∧ e.party check_18b607b76238_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_11.action = .yes ∧ qualification check_18b607b76238_11 e = .yes :=
  review_iff check_18b607b76238_11 e
example : tests check_18b607b76238_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十三条（节选）　维护国家政治安全应当坚持我国宗教中国化方向，反对境外势力干涉境内宗教事务，维护正常宗教活动秩序，防范、制止和依法惩治利用宗教名义进行危害国家安全的违法犯罪活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_13 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "坚持我国宗教中国化方向，反对境外势力干涉境内宗教事务，维护正常宗教活动秩序，防范、制止和依法惩治利用宗教名义进行危害国家安全的违法犯罪活动", .duty⟩
theorem rule_18b607b76238_13 (e : Evidence) :
    review check_18b607b76238_13 e = outcome check_18b607b76238_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_13.context = .yes ∧ e.party check_18b607b76238_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_13.action = .yes ∧ qualification check_18b607b76238_13 e = .yes :=
  review_iff check_18b607b76238_13 e
example : tests check_18b607b76238_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十五条（节选）　维护国家政治安全应当坚持马克思主义在意识形态领域指导地位的根本制度，深入实施马克思主义理论研究和建设工程，加强习近平新时代中国特色社会主义思想世界观和方法论研究，建设具有强大凝聚力和引领力的社会主义意识形态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_15 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "坚持马克思主义在意识形态领域指导地位的根本制度，深入实施马克思主义理论研究和建设工程，加强习近平新时代中国特色社会主义思想世界观和方法论研究，建设具有强大凝聚力和引领力的社会主义意识形态", .duty⟩
theorem rule_18b607b76238_15 (e : Evidence) :
    review check_18b607b76238_15 e = outcome check_18b607b76238_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_15.context = .yes ∧ e.party check_18b607b76238_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_15.action = .yes ∧ qualification check_18b607b76238_15 e = .yes :=
  review_iff check_18b607b76238_15 e
example : tests check_18b607b76238_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十六条（节选）　维护国家政治安全应当全面落实意识形态工作责任制，坚持主管主办和属地管理原则，加强意识形态阵地建设和管理，掌握意识形态工作主导权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_16 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "全面落实意识形态工作责任制，坚持主管主办和属地管理原则，加强意识形态阵地建设和管理，掌握意识形态工作主导权", .duty⟩
theorem rule_18b607b76238_16 (e : Evidence) :
    review check_18b607b76238_16 e = outcome check_18b607b76238_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_16.context = .yes ∧ e.party check_18b607b76238_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_16.action = .yes ∧ qualification check_18b607b76238_16 e = .yes :=
  review_iff check_18b607b76238_16 e
example : tests check_18b607b76238_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十七条（节选）　维护国家政治安全应当发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，践行社会主义核心价值观，统筹推进文明培育、文明实践、文明创建，提高全社会文明程度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_17 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，践行社会主义核心价值观，统筹推进文明培育、文明实践、文明创建，提高全社会文明程度", .duty⟩
theorem rule_18b607b76238_17 (e : Evidence) :
    review check_18b607b76238_17 e = outcome check_18b607b76238_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_17.context = .yes ∧ e.party check_18b607b76238_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_17.action = .yes ∧ qualification check_18b607b76238_17 e = .yes :=
  review_iff check_18b607b76238_17 e
example : tests check_18b607b76238_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十八条（节选）　维护国家政治安全应当加强全媒体传播体系建设，创新话语表达方式，组织开展丰富多彩的主题宣传教育活动，选树先进典型人物，宣传先进典型事迹，全景式展现内蒙古新成就，巩固壮大奋进新时代的主流思想舆论。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_18 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "加强全媒体传播体系建设，创新话语表达方式，组织开展丰富多彩的主题宣传教育活动，选树先进典型人物，宣传先进典型事迹，全景式展现内蒙古新成就，巩固壮大奋进新时代的主流思想舆论", .duty⟩
theorem rule_18b607b76238_18 (e : Evidence) :
    review check_18b607b76238_18 e = outcome check_18b607b76238_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_18.context = .yes ∧ e.party check_18b607b76238_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_18.action = .yes ∧ qualification check_18b607b76238_18 e = .yes :=
  review_iff check_18b607b76238_18 e
example : tests check_18b607b76238_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第三十九条（节选）　加强社会治理应当畅通和规范群众诉求表达、利益协调、权益保障通道，利用互联网技术和信息化手段，引导群众依法依规理性有序表达利益诉求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_39 : Rule :=
  ⟨"加强社会治理", "加强社会治理", "", "畅通和规范群众诉求表达、利益协调、权益保障通道，利用互联网技术和信息化手段，引导群众依法依规理性有序表达利益诉求", .duty⟩
theorem rule_18b607b76238_39 (e : Evidence) :
    review check_18b607b76238_39 e = outcome check_18b607b76238_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_39.context = .yes ∧ e.party check_18b607b76238_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_39.action = .yes ∧ qualification check_18b607b76238_39 e = .yes :=
  review_iff check_18b607b76238_39 e
example : tests check_18b607b76238_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第二十六条（节选）　精神障碍患者已经发生危害他人安全的行为或者有危害他人安全的危险，监护人应当为其办理住院手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b498fa8ea938_26 : Rule :=
  ⟨"精神障碍患者已经发生危害他人安全的行为或者有危害他人安全的危险，监护人", "本分句依上下文确定的适用主体", "", "为其办理住院手续", .duty⟩
theorem rule_b498fa8ea938_26 (e : Evidence) :
    review check_b498fa8ea938_26 e = outcome check_b498fa8ea938_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b498fa8ea938_26.context = .yes ∧ e.party check_b498fa8ea938_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b498fa8ea938_26.action = .yes ∧ qualification check_b498fa8ea938_26 e = .yes :=
  review_iff check_b498fa8ea938_26 e
example : tests check_b498fa8ea938_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十九条（节选）　对见义勇为人员及其家属，公安等部门应当采取有效措施予以保护，防止遭受打击报复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e34661575be_19 : Rule :=
  ⟨"对见义勇为人员及其家属", "公安等部门", "", "采取有效措施予以保护，防止遭受打击报复", .duty⟩
theorem rule_3e34661575be_19 (e : Evidence) :
    review check_3e34661575be_19 e = outcome check_3e34661575be_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e34661575be_19.context = .yes ∧ e.party check_3e34661575be_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e34661575be_19.action = .yes ∧ qualification check_3e34661575be_19 e = .yes :=
  review_iff check_3e34661575be_19 e
example : tests check_3e34661575be_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十七条（节选）　船舶和人员需要进入界河（湖）活动的，应当由有关主管部门批准或者备案，将船员、船型、船号、用途、时间以及活动范围等情况向公安机关报告并接受查验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb974b80623e_17 : Rule :=
  ⟨"船舶和人员需要进入界河（湖）活动的，", "本分句依上下文确定的适用主体", "", "由有关主管部门批准或者备案，将船员、船型、船号、用途、时间以及活动范围等情况向公安机关报告并接受查验", .duty⟩
theorem rule_bb974b80623e_17 (e : Evidence) :
    review check_bb974b80623e_17 e = outcome check_bb974b80623e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb974b80623e_17.context = .yes ∧ e.party check_bb974b80623e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb974b80623e_17.action = .yes ∧ qualification check_bb974b80623e_17 e = .yes :=
  review_iff check_bb974b80623e_17 e
example : tests check_bb974b80623e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十条（节选）　持有边境地区出入境通行证的毗邻国家人员应当按照我国与邻国签订的条约、协定规定的期限、地域停留。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb974b80623e_20 : Rule :=
  ⟨"持有边境地区出入境通行证的毗邻国家人员", "持有边境地区出入境通行证的毗邻国家人员", "", "按照我国与邻国签订的条约、协定规定的期限、地域停留", .duty⟩
theorem rule_bb974b80623e_20 (e : Evidence) :
    review check_bb974b80623e_20 e = outcome check_bb974b80623e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb974b80623e_20.context = .yes ∧ e.party check_bb974b80623e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb974b80623e_20.action = .yes ∧ qualification check_bb974b80623e_20 e = .yes :=
  review_iff check_bb974b80623e_20 e
example : tests check_bb974b80623e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十六条（节选）　在国界线附近修建永久性建筑物应当按照我国与邻国签订的条约、协定以及国家有关规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb974b80623e_26 : Rule :=
  ⟨"在国界线附近修建永久性建筑物", "在国界线附近修建永久性建筑物", "", "按照我国与邻国签订的条约、协定以及国家有关规定执行", .duty⟩
theorem rule_bb974b80623e_26 (e : Evidence) :
    review check_bb974b80623e_26 e = outcome check_bb974b80623e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb974b80623e_26.context = .yes ∧ e.party check_bb974b80623e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb974b80623e_26.action = .yes ∧ qualification check_bb974b80623e_26 e = .yes :=
  review_iff check_bb974b80623e_26 e
example : tests check_bb974b80623e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第四十条（节选）　邮政企业、快递企业应当依法建立并执行邮件、快件收寄验视制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af706742a885_40 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "依法", "建立并执行邮件、快件收寄验视制度", .duty⟩
theorem rule_af706742a885_40 (e : Evidence) :
    review check_af706742a885_40 e = outcome check_af706742a885_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_af706742a885_40.context = .yes ∧ e.party check_af706742a885_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af706742a885_40.action = .yes ∧ qualification check_af706742a885_40 e = .yes :=
  review_iff check_af706742a885_40 e
example : tests check_af706742a885_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第四条（节选）　旗县级以上人民政府应当构建全方位预算绩效管理格局，对本级政府预算、部门预算、政策和项目预算实施绩效管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dab818efd14d_4 : Rule :=
  ⟨"旗县级以上人民政府", "旗县级以上人民政府", "", "构建全方位预算绩效管理格局，对本级政府预算、部门预算、政策和项目预算实施绩效管理", .duty⟩
theorem rule_dab818efd14d_4 (e : Evidence) :
    review check_dab818efd14d_4 e = outcome check_dab818efd14d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab818efd14d_4.context = .yes ∧ e.party check_dab818efd14d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab818efd14d_4.action = .yes ∧ qualification check_dab818efd14d_4 e = .yes :=
  review_iff check_dab818efd14d_4 e
example : tests check_dab818efd14d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十三条（节选）　窃电造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电者应当依法承担民事责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2c2f9f0e4c1_23 : Rule :=
  ⟨"窃电造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电者", "本分句依上下文确定的适用主体", "依法", "承担民事责任", .duty⟩
theorem rule_e2c2f9f0e4c1_23 (e : Evidence) :
    review check_e2c2f9f0e4c1_23 e = outcome check_e2c2f9f0e4c1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2c2f9f0e4c1_23.context = .yes ∧ e.party check_e2c2f9f0e4c1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2c2f9f0e4c1_23.action = .yes ∧ qualification check_e2c2f9f0e4c1_23 e = .yes :=
  review_iff check_e2c2f9f0e4c1_23 e
example : tests check_e2c2f9f0e4c1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十一条（节选）　经检测未超限的货物运输车辆，盟行政公署、设区的市以上人民政府交通运输主管部门应当立即放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e52f676acb8_31 : Rule :=
  ⟨"经检测未超限的货物运输车辆", "盟行政公署、设区的市以上人民政府交通运输主管部门", "", "立即放行", .duty⟩
theorem rule_3e52f676acb8_31 (e : Evidence) :
    review check_3e52f676acb8_31 e = outcome check_3e52f676acb8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e52f676acb8_31.context = .yes ∧ e.party check_3e52f676acb8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e52f676acb8_31.action = .yes ∧ qualification check_3e52f676acb8_31 e = .yes :=
  review_iff check_3e52f676acb8_31 e
example : tests check_3e52f676acb8_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第四十九条（节选）　运输危险物品车辆发生事故的，当事人应当立即报告公安机关或者有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e52f676acb8_49 : Rule :=
  ⟨"运输危险物品车辆发生事故的", "当事人", "立即", "报告公安机关或者有关部门", .duty⟩
theorem rule_3e52f676acb8_49 (e : Evidence) :
    review check_3e52f676acb8_49 e = outcome check_3e52f676acb8_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e52f676acb8_49.context = .yes ∧ e.party check_3e52f676acb8_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e52f676acb8_49.action = .yes ∧ qualification check_3e52f676acb8_49 e = .yes :=
  review_iff check_3e52f676acb8_49 e
example : tests check_3e52f676acb8_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
