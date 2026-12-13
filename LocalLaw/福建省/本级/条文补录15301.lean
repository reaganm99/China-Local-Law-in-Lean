import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十一条（节选）　省人民政府和片区所在设区的市人民政府及其有关部门、平潭综合实验区应当遵循简政放权、高效便捷的原则，将经济社会管理权限依照法定程序授权或者委托给片区管理机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8238a70eabf2_11 : Rule :=
  ⟨"省人民政府和片区所在设区的市人民政府及其有关部门、平潭综合实验区", "本分句依上下文确定的适用主体", "", "遵循简政放权、高效便捷的原则，将经济社会管理权限依照法定程序授权或者委托给片区管理机构", .duty⟩
theorem rule_8238a70eabf2_11 (e : Evidence) :
    review check_8238a70eabf2_11 e = outcome check_8238a70eabf2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8238a70eabf2_11.context = .yes ∧ e.party check_8238a70eabf2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8238a70eabf2_11.action = .yes ∧ qualification check_8238a70eabf2_11 e = .yes :=
  review_iff check_8238a70eabf2_11 e
example : tests check_8238a70eabf2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十五条（节选）　实验区应当加强海洋环境及灾害的监测和预警预报工作，组织对海岸侵蚀、海水入侵、海洋污染等生态破坏或功能退化区域进行综合治理和生态修复，并定期向社会公布海洋环境质量状况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f566009be44a_55 : Rule :=
  ⟨"实验区", "本分句依上下文确定的适用主体", "", "加强海洋环境及灾害的监测和预警预报工作，组织对海岸侵蚀、海水入侵、海洋污染等生态破坏或功能退化区域进行综合治理和生态修复，并定期向社会公布海洋环境质量状况", .duty⟩
theorem rule_f566009be44a_55 (e : Evidence) :
    review check_f566009be44a_55 e = outcome check_f566009be44a_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_f566009be44a_55.context = .yes ∧ e.party check_f566009be44a_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f566009be44a_55.action = .yes ∧ qualification check_f566009be44a_55 e = .yes :=
  review_iff check_f566009be44a_55 e
example : tests check_f566009be44a_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十四条（节选）　保护专项经费实行专账核算，专款专用，严格管理，不得挪作他用，并接受财政、审计等部门的监督。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a48c0d79d73_24 : Rule :=
  ⟨"保护专项经费实行专账核算，专款专用，严格管理，", "本分句依上下文确定的适用主体", "", "挪作他用，并接受财政、审计等部门的监督", .ban⟩
theorem rule_1a48c0d79d73_24 (e : Evidence) :
    review check_1a48c0d79d73_24 e = outcome check_1a48c0d79d73_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a48c0d79d73_24.context = .yes ∧ e.party check_1a48c0d79d73_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a48c0d79d73_24.action = .yes ∧ qualification check_1a48c0d79d73_24 e = .yes :=
  review_iff check_1a48c0d79d73_24 e
example : tests check_1a48c0d79d73_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第七条（节选）　管理专利工作的部门以及有关行业协会，对在专利申请公布或者公告之前的发明创造内容，应当履行保密义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb3d125c8f0f_7 : Rule :=
  ⟨"管理专利工作的部门以及有关行业协会，对在专利申请公布或者公告之前的发明创造内容，", "本分句依上下文确定的适用主体", "", "履行保密义务", .duty⟩
theorem rule_cb3d125c8f0f_7 (e : Evidence) :
    review check_cb3d125c8f0f_7 e = outcome check_cb3d125c8f0f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb3d125c8f0f_7.context = .yes ∧ e.party check_cb3d125c8f0f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb3d125c8f0f_7.action = .yes ∧ qualification check_cb3d125c8f0f_7 e = .yes :=
  review_iff check_cb3d125c8f0f_7 e
example : tests check_cb3d125c8f0f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第十八条（节选）　停止作业或者作业结束后，作业单位的现场指挥员应当立即报告飞行管制部门和人工影响天气作业指挥机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6343aa00a7a_18 : Rule :=
  ⟨"停止作业或者作业结束后，作业单位的现场指挥员", "本分句依上下文确定的适用主体", "立即", "报告飞行管制部门和人工影响天气作业指挥机构", .duty⟩
theorem rule_a6343aa00a7a_18 (e : Evidence) :
    review check_a6343aa00a7a_18 e = outcome check_a6343aa00a7a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6343aa00a7a_18.context = .yes ∧ e.party check_a6343aa00a7a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6343aa00a7a_18.action = .yes ∧ qualification check_a6343aa00a7a_18 e = .yes :=
  review_iff check_a6343aa00a7a_18 e
example : tests check_a6343aa00a7a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十一条（节选）　人工影响天气作业单位应当建立健全人工影响天气现场作业登记和归档管理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6343aa00a7a_21 : Rule :=
  ⟨"人工影响天气作业单位", "人工影响天气作业单位", "", "建立健全人工影响天气现场作业登记和归档管理制度", .duty⟩
theorem rule_a6343aa00a7a_21 (e : Evidence) :
    review check_a6343aa00a7a_21 e = outcome check_a6343aa00a7a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6343aa00a7a_21.context = .yes ∧ e.party check_a6343aa00a7a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6343aa00a7a_21.action = .yes ∧ qualification check_a6343aa00a7a_21 e = .yes :=
  review_iff check_a6343aa00a7a_21 e
example : tests check_a6343aa00a7a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十三条（节选）　发生丢失、盗抢等情况时，应当立即向当地公安机关和气象主管机构报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6343aa00a7a_23 : Rule :=
  ⟨"发生丢失、盗抢等情况时，", "本分句依上下文确定的适用主体", "立即", "向当地公安机关和气象主管机构报告", .duty⟩
theorem rule_a6343aa00a7a_23 (e : Evidence) :
    review check_a6343aa00a7a_23 e = outcome check_a6343aa00a7a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6343aa00a7a_23.context = .yes ∧ e.party check_a6343aa00a7a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6343aa00a7a_23.action = .yes ∧ qualification check_a6343aa00a7a_23 e = .yes :=
  review_iff check_a6343aa00a7a_23 e
example : tests check_a6343aa00a7a_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十七条（节选）　实施人工影响天气作业的指挥车辆和作业车辆应当统一张贴标志，标志的式样由省气象主管机构确定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6343aa00a7a_27 : Rule :=
  ⟨"实施人工影响天气作业的指挥车辆和作业车辆", "本分句依上下文确定的适用主体", "", "统一张贴标志，标志的式样由省气象主管机构确定", .duty⟩
theorem rule_a6343aa00a7a_27 (e : Evidence) :
    review check_a6343aa00a7a_27 e = outcome check_a6343aa00a7a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6343aa00a7a_27.context = .yes ∧ e.party check_a6343aa00a7a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6343aa00a7a_27.action = .yes ∧ qualification check_a6343aa00a7a_27 e = .yes :=
  review_iff check_a6343aa00a7a_27 e
example : tests check_a6343aa00a7a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十九条（节选）　报废处置和回收处理情况应当及时向省气象主管机构报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6343aa00a7a_29 : Rule :=
  ⟨"报废处置和回收处理情况", "本分句依上下文确定的适用主体", "及时", "向省气象主管机构报告", .duty⟩
theorem rule_a6343aa00a7a_29 (e : Evidence) :
    review check_a6343aa00a7a_29 e = outcome check_a6343aa00a7a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6343aa00a7a_29.context = .yes ∧ e.party check_a6343aa00a7a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6343aa00a7a_29.action = .yes ∧ qualification check_a6343aa00a7a_29 e = .yes :=
  review_iff check_a6343aa00a7a_29 e
example : tests check_a6343aa00a7a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第九条（节选）　被检查单位应当根据本规定第四条和执法检查监督组的要求，事先认真开展自查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7567bd1001b7_9 : Rule :=
  ⟨"被检查单位", "被检查单位", "", "根据本规定第四条和执法检查监督组的要求，事先认真开展自查", .duty⟩
theorem rule_7567bd1001b7_9 (e : Evidence) :
    review check_7567bd1001b7_9 e = outcome check_7567bd1001b7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7567bd1001b7_9.context = .yes ∧ e.party check_7567bd1001b7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7567bd1001b7_9.action = .yes ∧ qualification check_7567bd1001b7_9 e = .yes :=
  review_iff check_7567bd1001b7_9 e
example : tests check_7567bd1001b7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第九条（节选）　常委会组成人员应当参加对议案的表决，及时审慎按键表决，杜绝不按表决器，服从依法表决的结果；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fca926bf7974_9 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "参加对议案的表决，及时审慎按键表决，杜绝不按表决器，服从依法表决的结果", .duty⟩
theorem rule_fca926bf7974_9 (e : Evidence) :
    review check_fca926bf7974_9 e = outcome check_fca926bf7974_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fca926bf7974_9.context = .yes ∧ e.party check_fca926bf7974_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fca926bf7974_9.action = .yes ∧ qualification check_fca926bf7974_9 e = .yes :=
  review_iff check_fca926bf7974_9 e
example : tests check_fca926bf7974_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第九条（节选）　代表团可以分设若干代表小组。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c39907991c8_9 : Rule :=
  ⟨"代表团", "代表团", "", "分设若干代表小组", .choice⟩
theorem rule_5c39907991c8_9 (e : Evidence) :
    review check_5c39907991c8_9 e = outcome check_5c39907991c8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c39907991c8_9.context = .yes ∧ e.party check_5c39907991c8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c39907991c8_9.action = .yes ∧ qualification check_5c39907991c8_9 e = .yes :=
  review_iff check_5c39907991c8_9 e
example : tests check_5c39907991c8_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第十二条（节选）　企业提供的职工宿舍、饭堂和工场必须符合安全、卫生条件，具备必要的防火、通风、采光和水电设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f623fb229e98_12 : Rule :=
  ⟨"企业提供的职工宿舍、饭堂和工场", "本分句依上下文确定的适用主体", "", "符合安全、卫生条件，具备必要的防火、通风、采光和水电设施", .duty⟩
theorem rule_f623fb229e98_12 (e : Evidence) :
    review check_f623fb229e98_12 e = outcome check_f623fb229e98_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f623fb229e98_12.context = .yes ∧ e.party check_f623fb229e98_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f623fb229e98_12.action = .yes ∧ qualification check_f623fb229e98_12 e = .yes :=
  review_iff check_f623fb229e98_12 e
example : tests check_f623fb229e98_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第十八条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织起草、制定涉及经营者经济活动的地方性法规、政府规章、规范性文件以及具体政策措施（以下统称政策措施），应当尊重市场规律，最大限度减少政府对市场资源的直接配置和对市场活动的直接干预，保障经营者在市场准入和退出、招商引资、招标投标、资质标准等方面享有平等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_189e56389d61_18 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织起草、制定涉及经营者经济活动的地方性法规、政府规章、规范性文件以及具体政策措施（以下统称政策措施），", "本分句依上下文确定的适用主体", "", "尊重市场规律，最大限度减少政府对市场资源的直接配置和对市场活动的直接干预，保障经营者在市场准入和退出、招商引资、招标投标、资质标准等方面享有平等待遇", .duty⟩
theorem rule_189e56389d61_18 (e : Evidence) :
    review check_189e56389d61_18 e = outcome check_189e56389d61_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_189e56389d61_18.context = .yes ∧ e.party check_189e56389d61_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_189e56389d61_18.action = .yes ∧ qualification check_189e56389d61_18 e = .yes :=
  review_iff check_189e56389d61_18 e
example : tests check_189e56389d61_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十一条（节选）　县级以上地方人民政府在城乡规划中应当体现物流业用地布局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63bd457f2811_11 : Rule :=
  ⟨"县级以上地方人民政府在城乡规划中", "本分句依上下文确定的适用主体", "", "体现物流业用地布局", .duty⟩
theorem rule_63bd457f2811_11 (e : Evidence) :
    review check_63bd457f2811_11 e = outcome check_63bd457f2811_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_63bd457f2811_11.context = .yes ∧ e.party check_63bd457f2811_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63bd457f2811_11.action = .yes ∧ qualification check_63bd457f2811_11 e = .yes :=
  review_iff check_63bd457f2811_11 e
example : tests check_63bd457f2811_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十二条（节选）　信息化主管部门应当加强对物流信息化系统建设的协调和指导，负责做好物流信息系统建设与运行相关的信息管理、信息安全、共享范围、数据保密、信用认证等制度规范工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63bd457f2811_12 : Rule :=
  ⟨"信息化主管部门", "信息化主管部门", "", "加强对物流信息化系统建设的协调和指导，负责做好物流信息系统建设与运行相关的信息管理、信息安全、共享范围、数据保密、信用认证等制度规范工作", .duty⟩
theorem rule_63bd457f2811_12 (e : Evidence) :
    review check_63bd457f2811_12 e = outcome check_63bd457f2811_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_63bd457f2811_12.context = .yes ∧ e.party check_63bd457f2811_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63bd457f2811_12.action = .yes ∧ qualification check_63bd457f2811_12 e = .yes :=
  review_iff check_63bd457f2811_12 e
example : tests check_63bd457f2811_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十六条（节选）　公安交通管理部门应当为城市物流配送车辆在市区通行、停靠提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63bd457f2811_16 : Rule :=
  ⟨"公安交通管理部门", "公安交通管理部门", "", "为城市物流配送车辆在市区通行、停靠提供便利", .duty⟩
theorem rule_63bd457f2811_16 (e : Evidence) :
    review check_63bd457f2811_16 e = outcome check_63bd457f2811_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_63bd457f2811_16.context = .yes ∧ e.party check_63bd457f2811_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63bd457f2811_16.action = .yes ∧ qualification check_63bd457f2811_16 e = .yes :=
  review_iff check_63bd457f2811_16 e
example : tests check_63bd457f2811_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第二十三条（节选）　利用财政性资金购买、建设大型科学仪器设施的管理单位应当依法向社会提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36b1793e431f_23 : Rule :=
  ⟨"利用财政性资金购买、建设大型科学仪器设施的管理单位", "利用财政性资金购买、建设大型科学仪器设施的管理单位", "依法", "向社会提供共享服务", .duty⟩
theorem rule_36b1793e431f_23 (e : Evidence) :
    review check_36b1793e431f_23 e = outcome check_36b1793e431f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_36b1793e431f_23.context = .yes ∧ e.party check_36b1793e431f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36b1793e431f_23.action = .yes ∧ qualification check_36b1793e431f_23 e = .yes :=
  review_iff check_36b1793e431f_23 e
example : tests check_36b1793e431f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十七条（节选）　县级以上地方人民政府农业农村行政管理部门应当根据国家公布的可供茶树上使用的农药目录，指导茶农科学使用农药。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3dcf22360fa_27 : Rule :=
  ⟨"县级以上地方人民政府农业农村行政管理部门", "县级以上地方人民政府农业农村行政管理部门", "", "根据国家公布的可供茶树上使用的农药目录，指导茶农科学使用农药", .duty⟩
theorem rule_f3dcf22360fa_27 (e : Evidence) :
    review check_f3dcf22360fa_27 e = outcome check_f3dcf22360fa_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3dcf22360fa_27.context = .yes ∧ e.party check_f3dcf22360fa_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3dcf22360fa_27.action = .yes ∧ qualification check_f3dcf22360fa_27 e = .yes :=
  review_iff check_f3dcf22360fa_27 e
example : tests check_f3dcf22360fa_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第七条（节选）　地方各级人民政府设立的保护职工权益的劳动争议仲裁委员会、社会保险监督委员会、劳动安全生产委员会等机构，应当有同级地方工会参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2adbb8a66a25_7 : Rule :=
  ⟨"地方各级人民政府设立的保护职工权益的劳动争议仲裁委员会、社会保险监督委员会、劳动安全生产委员会等机构，", "本分句依上下文确定的适用主体", "", "有同级地方工会参加", .duty⟩
theorem rule_2adbb8a66a25_7 (e : Evidence) :
    review check_2adbb8a66a25_7 e = outcome check_2adbb8a66a25_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2adbb8a66a25_7.context = .yes ∧ e.party check_2adbb8a66a25_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2adbb8a66a25_7.action = .yes ∧ qualification check_2adbb8a66a25_7 e = .yes :=
  review_iff check_2adbb8a66a25_7 e
example : tests check_2adbb8a66a25_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十二条（节选）　公路监督检查人员对各种侵占、损坏公路路产以及在公路两侧建筑控制区内违法修建建筑物和地面构筑物的行为，应当责令当事人立即停止违法行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aafcd7199ffd_22 : Rule :=
  ⟨"公路监督检查人员对各种侵占、损坏公路路产以及在公路两侧建筑控制区内违法修建建筑物和地面构筑物的行为，", "本分句依上下文确定的适用主体", "", "责令当事人立即停止违法行为", .duty⟩
theorem rule_aafcd7199ffd_22 (e : Evidence) :
    review check_aafcd7199ffd_22 e = outcome check_aafcd7199ffd_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_aafcd7199ffd_22.context = .yes ∧ e.party check_aafcd7199ffd_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aafcd7199ffd_22.action = .yes ∧ qualification check_aafcd7199ffd_22 e = .yes :=
  review_iff check_aafcd7199ffd_22 e
example : tests check_aafcd7199ffd_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十五条（节选）　用作农田灌溉和养殖的水体，其水质必须符合国家或者地方规定的水质标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c793095b1b84_15 : Rule :=
  ⟨"用作农田灌溉和养殖的水体，其水质", "本分句依上下文确定的适用主体", "", "符合国家或者地方规定的水质标准", .duty⟩
theorem rule_c793095b1b84_15 (e : Evidence) :
    review check_c793095b1b84_15 e = outcome check_c793095b1b84_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c793095b1b84_15.context = .yes ∧ e.party check_c793095b1b84_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c793095b1b84_15.action = .yes ∧ qualification check_c793095b1b84_15 e = .yes :=
  review_iff check_c793095b1b84_15 e
example : tests check_c793095b1b84_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第六条（节选）　农产品生产经营者对其生产经营的农产品质量安全负责，应当依照法律、法规和农产品质量安全标准从事生产经营活动，采取措施预防和控制农产品质量安全风险，保证农产品质量安全，诚信自律，接受社会监督，承担社会责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7638779670e2_6 : Rule :=
  ⟨"农产品生产经营者对其生产经营的农产品质量安全负责，", "本分句依上下文确定的适用主体", "", "依照法律、法规和农产品质量安全标准从事生产经营活动，采取措施预防和控制农产品质量安全风险，保证农产品质量安全，诚信自律，接受社会监督，承担社会责任", .duty⟩
theorem rule_7638779670e2_6 (e : Evidence) :
    review check_7638779670e2_6 e = outcome check_7638779670e2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7638779670e2_6.context = .yes ∧ e.party check_7638779670e2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7638779670e2_6.action = .yes ∧ qualification check_7638779670e2_6 e = .yes :=
  review_iff check_7638779670e2_6 e
example : tests check_7638779670e2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十七条（节选）　农民专业合作社和农产品行业协会等应当及时为其成员提供生产技术服务，建立健全农产品质量安全控制体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7638779670e2_17 : Rule :=
  ⟨"农民专业合作社和农产品行业协会等", "本分句依上下文确定的适用主体", "及时", "为其成员提供生产技术服务，建立健全农产品质量安全控制体系", .duty⟩
theorem rule_7638779670e2_17 (e : Evidence) :
    review check_7638779670e2_17 e = outcome check_7638779670e2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7638779670e2_17.context = .yes ∧ e.party check_7638779670e2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7638779670e2_17.action = .yes ∧ qualification check_7638779670e2_17 e = .yes :=
  review_iff check_7638779670e2_17 e
example : tests check_7638779670e2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十八条（节选）　农产品生产记录应当至少保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7638779670e2_18 : Rule :=
  ⟨"农产品生产记录", "农产品生产记录", "", "至少保存二年", .duty⟩
theorem rule_7638779670e2_18 (e : Evidence) :
    review check_7638779670e2_18 e = outcome check_7638779670e2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7638779670e2_18.context = .yes ∧ e.party check_7638779670e2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7638779670e2_18.action = .yes ∧ qualification check_7638779670e2_18 e = .yes :=
  review_iff check_7638779670e2_18 e
example : tests check_7638779670e2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十条（节选）　县级以上地方人民政府农业农村、海洋与渔业、林业主管部门应当加强对农业投入品使用的监督管理，督促和指导农产品生产者科学合理使用农业投入品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7638779670e2_20 : Rule :=
  ⟨"县级以上地方人民政府农业农村、海洋与渔业、林业主管部门", "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门", "", "加强对农业投入品使用的监督管理，督促和指导农产品生产者科学合理使用农业投入品", .duty⟩
theorem rule_7638779670e2_20 (e : Evidence) :
    review check_7638779670e2_20 e = outcome check_7638779670e2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7638779670e2_20.context = .yes ∧ e.party check_7638779670e2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7638779670e2_20.action = .yes ∧ qualification check_7638779670e2_20 e = .yes :=
  review_iff check_7638779670e2_20 e
example : tests check_7638779670e2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十九条（节选）　食品生产企业、食用农产品批发销售者、中型及以上超市、实行统一配送经营方式的食品经营企业、中型及以上餐饮服务单位、集体用餐配送单位、中央厨房、连锁餐饮企业、学校食堂（含托幼机构食堂）、养老机构食堂、医疗机构食堂采购食用农产品，应当查验并留存追溯凭证或者其他质量安全合格证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7638779670e2_29 : Rule :=
  ⟨"食品生产企业、食用农产品批发销售者、中型及以上超市、实行统一配送经营方式的食品经营企业、中型及以上餐饮服务单位、集体用餐配送单位、中央厨房、连锁餐饮企业、学校食堂（含托幼机构食堂）、养老机构食堂、医疗机构食堂采购食用农产品，", "本分句依上下文确定的适用主体", "", "查验并留存追溯凭证或者其他质量安全合格证明", .duty⟩
theorem rule_7638779670e2_29 (e : Evidence) :
    review check_7638779670e2_29 e = outcome check_7638779670e2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7638779670e2_29.context = .yes ∧ e.party check_7638779670e2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7638779670e2_29.action = .yes ∧ qualification check_7638779670e2_29 e = .yes :=
  review_iff check_7638779670e2_29 e
example : tests check_7638779670e2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三十六条（节选）　县级以上地方人民政府农业农村、海洋与渔业等主管部门应当根据农产品质量安全状况等，制定本行政区域农产品质量安全监测实施方案，定期开展农产品质量安全风险监测和监督抽查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7638779670e2_36 : Rule :=
  ⟨"县级以上地方人民政府农业农村、海洋与渔业等主管部门", "县级以上地方人民政府农业农村、海洋与渔业等主管部门", "", "根据农产品质量安全状况等，制定本行政区域农产品质量安全监测实施方案，定期开展农产品质量安全风险监测和监督抽查", .duty⟩
theorem rule_7638779670e2_36 (e : Evidence) :
    review check_7638779670e2_36 e = outcome check_7638779670e2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7638779670e2_36.context = .yes ∧ e.party check_7638779670e2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7638779670e2_36.action = .yes ∧ qualification check_7638779670e2_36 e = .yes :=
  review_iff check_7638779670e2_36 e
example : tests check_7638779670e2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十四条（节选）　税务部门应当为农民专业合作社办理税务手续提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8884e08eb54_24 : Rule :=
  ⟨"税务部门", "税务部门", "", "为农民专业合作社办理税务手续提供便利", .duty⟩
theorem rule_a8884e08eb54_24 (e : Evidence) :
    review check_a8884e08eb54_24 e = outcome check_a8884e08eb54_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8884e08eb54_24.context = .yes ∧ e.party check_a8884e08eb54_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8884e08eb54_24.action = .yes ∧ qualification check_a8884e08eb54_24 e = .yes :=
  review_iff check_a8884e08eb54_24 e
example : tests check_a8884e08eb54_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十条（节选）　申报省历史文化名城的，在所申报的历史文化名城保护范围内还应当有一个以上历史文化街区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87beb5c038b7_10 : Rule :=
  ⟨"申报省历史文化名城的，在所申报的历史文化名城保护范围内还", "本分句依上下文确定的适用主体", "", "有一个以上历史文化街区", .duty⟩
theorem rule_87beb5c038b7_10 (e : Evidence) :
    review check_87beb5c038b7_10 e = outcome check_87beb5c038b7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_87beb5c038b7_10.context = .yes ∧ e.party check_87beb5c038b7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87beb5c038b7_10.action = .yes ∧ qualification check_87beb5c038b7_10 e = .yes :=
  review_iff check_87beb5c038b7_10 e
example : tests check_87beb5c038b7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十五条（节选）　建筑的所有权人可以向所在地城乡规划（建设）主管部门或者文化（文物）主管部门提出确定为历史建筑的建议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87beb5c038b7_15 : Rule :=
  ⟨"建筑的所有权人", "建筑的所有权人", "", "向所在地城乡规划（建设）主管部门或者文化（文物）主管部门提出确定为历史建筑的建议", .choice⟩
theorem rule_87beb5c038b7_15 (e : Evidence) :
    review check_87beb5c038b7_15 e = outcome check_87beb5c038b7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_87beb5c038b7_15.context = .yes ∧ e.party check_87beb5c038b7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87beb5c038b7_15.action = .yes ∧ qualification check_87beb5c038b7_15 e = .yes :=
  review_iff check_87beb5c038b7_15 e
example : tests check_87beb5c038b7_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二十四条（节选）　历史文化名城、街区、名镇、名村，传统村落和历史建筑应当整体保护，保持传统格局、历史风貌和空间尺度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87beb5c038b7_24 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村，传统村落和历史建筑", "本分句依上下文确定的适用主体", "", "整体保护，保持传统格局、历史风貌和空间尺度", .duty⟩
theorem rule_87beb5c038b7_24 (e : Evidence) :
    review check_87beb5c038b7_24 e = outcome check_87beb5c038b7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_87beb5c038b7_24.context = .yes ∧ e.party check_87beb5c038b7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87beb5c038b7_24.action = .yes ∧ qualification check_87beb5c038b7_24 e = .yes :=
  review_iff check_87beb5c038b7_24 e
example : tests check_87beb5c038b7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二十八条（节选）　历史文化名城、街区、名镇、名村，传统村落和历史建筑遭受灾害造成重大损失、发生或者可能发生危及安全的突发事件时，所在地县级人民政府及其城乡规划（建设）主管部门应当及时采取应急措施，组织抢救保护，并向上一级人民政府及其城乡规划（建设）主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87beb5c038b7_28 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村，传统村落和历史建筑遭受灾害造成重大损失、发生或者可能发生危及安全的突发事件时", "所在地县级人民政府及其城乡规划（建设）主管部门", "及时", "采取应急措施，组织抢救保护，并向上一级人民政府及其城乡规划（建设）主管部门报告", .duty⟩
theorem rule_87beb5c038b7_28 (e : Evidence) :
    review check_87beb5c038b7_28 e = outcome check_87beb5c038b7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_87beb5c038b7_28.context = .yes ∧ e.party check_87beb5c038b7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87beb5c038b7_28.action = .yes ∧ qualification check_87beb5c038b7_28 e = .yes :=
  review_iff check_87beb5c038b7_28 e
example : tests check_87beb5c038b7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十三条（节选）　历史文化名城、街区、名镇、名村和传统村落所在地城市、县人民政府应当组织力量，挖掘和弘扬中华优秀传统文化，加强对当地历史沿革、思想学说、风物特产、民间文学、传统技艺、民风民俗、传统医药等非物质文化遗产和历史文化资源的搜集、整理、研究和保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87beb5c038b7_33 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村和传统村落所在地城市、县人民政府", "历史文化名城、街区、名镇、名村和传统村落所在地城市、县人民政府", "", "组织力量，挖掘和弘扬中华优秀传统文化，加强对当地历史沿革、思想学说、风物特产、民间文学、传统技艺、民风民俗、传统医药等非物质文化遗产和历史文化资源的搜集、整理、研究和保护工作", .duty⟩
theorem rule_87beb5c038b7_33 (e : Evidence) :
    review check_87beb5c038b7_33 e = outcome check_87beb5c038b7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_87beb5c038b7_33.context = .yes ∧ e.party check_87beb5c038b7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87beb5c038b7_33.action = .yes ∧ qualification check_87beb5c038b7_33 e = .yes :=
  review_iff check_87beb5c038b7_33 e
example : tests check_87beb5c038b7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十六条（节选）　代表候选人在第一次投票选举中，如均未获得过半数选票，可以在原代表候选人及另选人中，按得票多少的顺序和代表候选人人数应多于应选代表名额三分之一至一倍的规定，确定正式候选人，进行第二次投票选举。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27c48bbf3fdd_46 : Rule :=
  ⟨"代表候选人在第一次投票选举中，如均未获得过半数选票，", "本分句依上下文确定的适用主体", "", "在原代表候选人及另选人中，按得票多少的顺序和代表候选人人数应多于应选代表名额三分之一至一倍的规定，确定正式候选人，进行第二次投票选举", .choice⟩
theorem rule_27c48bbf3fdd_46 (e : Evidence) :
    review check_27c48bbf3fdd_46 e = outcome check_27c48bbf3fdd_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c48bbf3fdd_46.context = .yes ∧ e.party check_27c48bbf3fdd_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c48bbf3fdd_46.action = .yes ∧ qualification check_27c48bbf3fdd_46 e = .yes :=
  review_iff check_27c48bbf3fdd_46 e
example : tests check_27c48bbf3fdd_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十四条（节选）　对难以保管的大宗、危险、贵重以及其他需要专门条件进行保管的涉案财物，县级以上地方人民政府应当设置或者指定、协调有关部门提供符合条件的专门场所，并协调相关部门配合处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f50f37c1f6e_24 : Rule :=
  ⟨"对难以保管的大宗、危险、贵重以及其他需要专门条件进行保管的涉案财物", "县级以上地方人民政府", "", "设置或者指定、协调有关部门提供符合条件的专门场所，并协调相关部门配合处置", .duty⟩
theorem rule_3f50f37c1f6e_24 (e : Evidence) :
    review check_3f50f37c1f6e_24 e = outcome check_3f50f37c1f6e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f50f37c1f6e_24.context = .yes ∧ e.party check_3f50f37c1f6e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f50f37c1f6e_24.action = .yes ∧ qualification check_3f50f37c1f6e_24 e = .yes :=
  review_iff check_3f50f37c1f6e_24 e
example : tests check_3f50f37c1f6e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第二条（节选）　进入福建沿海的台湾船舶，应当在省人民政府批准的台湾船舶停泊点停泊（以下简称停泊点）。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc1610477d42_2 : Rule :=
  ⟨"进入福建沿海的台湾船舶，", "本分句依上下文确定的适用主体", "", "在省人民政府批准的台湾船舶停泊点停泊（以下简称停泊点）", .duty⟩
theorem rule_bc1610477d42_2 (e : Evidence) :
    review check_bc1610477d42_2 e = outcome check_bc1610477d42_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1610477d42_2.context = .yes ∧ e.party check_bc1610477d42_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1610477d42_2.action = .yes ∧ qualification check_bc1610477d42_2 e = .yes :=
  review_iff check_bc1610477d42_2 e
example : tests check_bc1610477d42_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第五条（节选）　台湾船舶进入停泊点后，船长应当主动向公安边防执勤人员出示船舶证书、船员证书或其他有效证件，说明来靠原因及泊港时间，协助检查人员对船体、货物和行李物品进行检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc1610477d42_5 : Rule :=
  ⟨"台湾船舶进入停泊点后，船长", "本分句依上下文确定的适用主体", "", "主动向公安边防执勤人员出示船舶证书、船员证书或其他有效证件，说明来靠原因及泊港时间，协助检查人员对船体、货物和行李物品进行检查", .duty⟩
theorem rule_bc1610477d42_5 (e : Evidence) :
    review check_bc1610477d42_5 e = outcome check_bc1610477d42_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1610477d42_5.context = .yes ∧ e.party check_bc1610477d42_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1610477d42_5.action = .yes ∧ qualification check_bc1610477d42_5 e = .yes :=
  review_iff check_bc1610477d42_5 e
example : tests check_bc1610477d42_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第十条（节选）　台湾居民需上岸的，应当持有效身份证件，向停泊点所在地公安边防部门申请办理《台湾居民登陆证》；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc1610477d42_10 : Rule :=
  ⟨"台湾居民需上岸的，", "本分句依上下文确定的适用主体", "", "持有效身份证件，向停泊点所在地公安边防部门申请办理《台湾居民登陆证》", .duty⟩
theorem rule_bc1610477d42_10 (e : Evidence) :
    review check_bc1610477d42_10 e = outcome check_bc1610477d42_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc1610477d42_10.context = .yes ∧ e.party check_bc1610477d42_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc1610477d42_10.action = .yes ∧ qualification check_bc1610477d42_10 e = .yes :=
  review_iff check_bc1610477d42_10 e
example : tests check_bc1610477d42_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体，应当加强固体废物污染环境防治宣传教育，普及法律、法规和科学知识，提高公众的固体废物污染环境防治意识，拓展公众参与固体废物污染环境防治途径。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ab292aad60d_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体，", "本分句依上下文确定的适用主体", "", "加强固体废物污染环境防治宣传教育，普及法律、法规和科学知识，提高公众的固体废物污染环境防治意识，拓展公众参与固体废物污染环境防治途径", .duty⟩
theorem rule_6ab292aad60d_8 (e : Evidence) :
    review check_6ab292aad60d_8 e = outcome check_6ab292aad60d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ab292aad60d_8.context = .yes ∧ e.party check_6ab292aad60d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ab292aad60d_8.action = .yes ∧ qualification check_6ab292aad60d_8 e = .yes :=
  review_iff check_6ab292aad60d_8 e
example : tests check_6ab292aad60d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十条（节选）　新建、改建、扩建的危险废物利用处置项目，其环境影响评价文件应当载明论证项目与危险废物污染防治相关规划符合性等详细分析以及危险废物产生、贮存、利用、处置及污染防控等措施内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ab292aad60d_30 : Rule :=
  ⟨"新建、改建、扩建的危险废物利用处置项目", "其环境影响评价文件", "", "载明论证项目与危险废物污染防治相关规划符合性等详细分析以及危险废物产生、贮存、利用、处置及污染防控等措施内容", .duty⟩
theorem rule_6ab292aad60d_30 (e : Evidence) :
    review check_6ab292aad60d_30 e = outcome check_6ab292aad60d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ab292aad60d_30.context = .yes ∧ e.party check_6ab292aad60d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ab292aad60d_30.action = .yes ∧ qualification check_6ab292aad60d_30 e = .yes :=
  review_iff check_6ab292aad60d_30 e
example : tests check_6ab292aad60d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十一条（节选）　危险废物专业收集转运和利用处置单位可以建设区域性收集网点和贮存设施，开展小微企业、科研机构、学校等产生的危险废物有偿收集转运，以及工业园区危险废物集中收集贮存等服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ab292aad60d_31 : Rule :=
  ⟨"危险废物专业收集转运和利用处置单位", "危险废物专业收集转运和利用处置单位", "", "建设区域性收集网点和贮存设施，开展小微企业、科研机构、学校等产生的危险废物有偿收集转运，以及工业园区危险废物集中收集贮存等服务", .choice⟩
theorem rule_6ab292aad60d_31 (e : Evidence) :
    review check_6ab292aad60d_31 e = outcome check_6ab292aad60d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ab292aad60d_31.context = .yes ∧ e.party check_6ab292aad60d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ab292aad60d_31.action = .yes ∧ qualification check_6ab292aad60d_31 e = .yes :=
  review_iff check_6ab292aad60d_31 e
example : tests check_6ab292aad60d_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十四条（节选）　危险废物综合利用产品应当明确产品标准及其有害物质的控制指标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ab292aad60d_34 : Rule :=
  ⟨"危险废物综合利用产品", "危险废物综合利用产品", "", "明确产品标准及其有害物质的控制指标", .duty⟩
theorem rule_6ab292aad60d_34 (e : Evidence) :
    review check_6ab292aad60d_34 e = outcome check_6ab292aad60d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ab292aad60d_34.context = .yes ∧ e.party check_6ab292aad60d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ab292aad60d_34.action = .yes ∧ qualification check_6ab292aad60d_34 e = .yes :=
  review_iff check_6ab292aad60d_34 e
example : tests check_6ab292aad60d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十五条（节选）　重点危险废物集中处置设施、场所退役管理，应当按照国家有关规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ab292aad60d_35 : Rule :=
  ⟨"重点危险废物集中处置设施、场所退役管理，", "本分句依上下文确定的适用主体", "", "按照国家有关规定执行", .duty⟩
theorem rule_6ab292aad60d_35 (e : Evidence) :
    review check_6ab292aad60d_35 e = outcome check_6ab292aad60d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ab292aad60d_35.context = .yes ∧ e.party check_6ab292aad60d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ab292aad60d_35.action = .yes ∧ qualification check_6ab292aad60d_35 e = .yes :=
  review_iff check_6ab292aad60d_35 e
example : tests check_6ab292aad60d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十三条（节选）　上级人民政府发现下级人民政府作出的处理决定确有错误的，可以责令其重新处理，或者直接予以纠正。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e799d3fb3980_23 : Rule :=
  ⟨"上级人民政府发现下级人民政府作出的处理决定确有错误的，", "本分句依上下文确定的适用主体", "", "责令其重新处理，或者直接予以纠正", .choice⟩
theorem rule_e799d3fb3980_23 (e : Evidence) :
    review check_e799d3fb3980_23 e = outcome check_e799d3fb3980_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e799d3fb3980_23.context = .yes ∧ e.party check_e799d3fb3980_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e799d3fb3980_23.action = .yes ∧ qualification check_e799d3fb3980_23 e = .yes :=
  review_iff check_e799d3fb3980_23 e
example : tests check_e799d3fb3980_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四十二条（节选）　发生突发事件可能造成土壤污染的，所在地县级以上地方人民政府及其有关部门和相关企业事业单位以及生产经营者应当迅速控制危险源、封锁危险场所，立即疏散、撤离并妥善安置有关人员，防止污染扩大或者发生次生、衍生事件，并依法做好土壤污染状况监测、调查和土壤污染风险评估、风险管控、修复等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6460a94dc013_42 : Rule :=
  ⟨"发生突发事件可能造成土壤污染的", "所在地县级以上地方人民政府及其有关部门和相关企业事业单位以及生产经营者", "", "迅速控制危险源、封锁危险场所，立即疏散、撤离并妥善安置有关人员，防止污染扩大或者发生次生、衍生事件，并依法做好土壤污染状况监测、调查和土壤污染风险评估、风险管控、修复等工作", .duty⟩
theorem rule_6460a94dc013_42 (e : Evidence) :
    review check_6460a94dc013_42 e = outcome check_6460a94dc013_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_42.context = .yes ∧ e.party check_6460a94dc013_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_42.action = .yes ∧ qualification check_6460a94dc013_42 e = .yes :=
  review_iff check_6460a94dc013_42 e
example : tests check_6460a94dc013_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三十一条（节选）　地方金融监管、市场监督管理、公安、网信、通信管理等部门和中央金融管理部门在本省的分支或者派出机构应当加强协作，在各自职权范围内依法开展对违法金融营销宣传的监测和查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1559be5bd051_31 : Rule :=
  ⟨"地方金融监管、市场监督管理、公安、网信、通信管理等部门和中央金融管理部门在本省的分支或者派出机构", "地方金融监管、市场监督管理、公安、网信、通信管理等部门和中央金融管理部门在本省的分支或者派出机构", "", "加强协作，在各自职权范围内依法开展对违法金融营销宣传的监测和查处", .duty⟩
theorem rule_1559be5bd051_31 (e : Evidence) :
    review check_1559be5bd051_31 e = outcome check_1559be5bd051_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1559be5bd051_31.context = .yes ∧ e.party check_1559be5bd051_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1559be5bd051_31.action = .yes ∧ qualification check_1559be5bd051_31 e = .yes :=
  review_iff check_1559be5bd051_31 e
example : tests check_1559be5bd051_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三十三条（节选）　有关部门及其工作人员对监督管理工作中知悉的商业秘密，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1559be5bd051_33 : Rule :=
  ⟨"有关部门及其工作人员对监督管理工作中知悉的商业秘密，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_1559be5bd051_33 (e : Evidence) :
    review check_1559be5bd051_33 e = outcome check_1559be5bd051_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1559be5bd051_33.context = .yes ∧ e.party check_1559be5bd051_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1559be5bd051_33.action = .yes ∧ qualification check_1559be5bd051_33 e = .yes :=
  review_iff check_1559be5bd051_33 e
example : tests check_1559be5bd051_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第二十六条（节选）　设区的市人民政府城乡供水主管部门可以建立供水产品、材料、设备推荐名录库。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0188c5294eeb_26 : Rule :=
  ⟨"设区的市人民政府城乡供水主管部门", "设区的市人民政府城乡供水主管部门", "", "建立供水产品、材料、设备推荐名录库", .choice⟩
theorem rule_0188c5294eeb_26 (e : Evidence) :
    review check_0188c5294eeb_26 e = outcome check_0188c5294eeb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0188c5294eeb_26.context = .yes ∧ e.party check_0188c5294eeb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0188c5294eeb_26.action = .yes ∧ qualification check_0188c5294eeb_26 e = .yes :=
  review_iff check_0188c5294eeb_26 e
example : tests check_0188c5294eeb_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十九条（节选）　生活垃圾经过处置产生的生物肥料、炉渣、飞灰等，应当在符合环保要求的条件下，通过生产建筑材料、还田、绿化等方式进行综合利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d29a035b8004_39 : Rule :=
  ⟨"生活垃圾经过处置产生的生物肥料、炉渣、飞灰等，", "本分句依上下文确定的适用主体", "", "在符合环保要求的条件下，通过生产建筑材料、还田、绿化等方式进行综合利用", .duty⟩
theorem rule_d29a035b8004_39 (e : Evidence) :
    review check_d29a035b8004_39 e = outcome check_d29a035b8004_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d29a035b8004_39.context = .yes ∧ e.party check_d29a035b8004_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d29a035b8004_39.action = .yes ∧ qualification check_d29a035b8004_39 e = .yes :=
  review_iff check_d29a035b8004_39 e
example : tests check_d29a035b8004_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十九条（节选）　城市生活废弃物应当实行无害化处理和综合利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a67a2579b4a4_19 : Rule :=
  ⟨"城市生活废弃物", "本分句依上下文确定的适用主体", "", "实行无害化处理和综合利用", .duty⟩
theorem rule_a67a2579b4a4_19 (e : Evidence) :
    review check_a67a2579b4a4_19 e = outcome check_a67a2579b4a4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a67a2579b4a4_19.context = .yes ∧ e.party check_a67a2579b4a4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a67a2579b4a4_19.action = .yes ∧ qualification check_a67a2579b4a4_19 e = .yes :=
  review_iff check_a67a2579b4a4_19 e
example : tests check_a67a2579b4a4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十八条（节选）　城建监察大队或其主管部门应当按有关规定查处并为举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3cf5c86687a_18 : Rule :=
  ⟨"城建监察大队或其主管部门", "城建监察大队或其主管部门", "", "按有关规定查处并为举报人保密", .duty⟩
theorem rule_f3cf5c86687a_18 (e : Evidence) :
    review check_f3cf5c86687a_18 e = outcome check_f3cf5c86687a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3cf5c86687a_18.context = .yes ∧ e.party check_f3cf5c86687a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3cf5c86687a_18.action = .yes ∧ qualification check_f3cf5c86687a_18 e = .yes :=
  review_iff check_f3cf5c86687a_18 e
example : tests check_f3cf5c86687a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十一条（节选）　地方各级人民政府及有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织、企业事业单位和其他社会组织接受纠纷化解申请，有关法律工作者接受法律咨询、委托代理，应当告知当事人多元化解纠纷途径，并引导当事人选择成本较低、有利于修复关系的方式解决纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f21feb486e4_21 : Rule :=
  ⟨"地方各级人民政府及有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织、企业事业单位和其他社会组织接受纠纷化解申请，有关法律工作者接受法律咨询、委托代理，", "本分句依上下文确定的适用主体", "", "告知当事人多元化解纠纷途径，并引导当事人选择成本较低、有利于修复关系的方式解决纠纷", .duty⟩
theorem rule_9f21feb486e4_21 (e : Evidence) :
    review check_9f21feb486e4_21 e = outcome check_9f21feb486e4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f21feb486e4_21.context = .yes ∧ e.party check_9f21feb486e4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f21feb486e4_21.action = .yes ∧ qualification check_9f21feb486e4_21 e = .yes :=
  review_iff check_9f21feb486e4_21 e
example : tests check_9f21feb486e4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十六条（节选）　行政机关对资源开发、环境污染、公共工程建设和公共安全事故等方面的民事纠纷，以及涉及人数众多、影响较大、可能影响社会稳定的纠纷，应当依职权主动进行调解。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f21feb486e4_26 : Rule :=
  ⟨"行政机关对资源开发、环境污染、公共工程建设和公共安全事故等方面的民事纠纷，以及涉及人数众多、影响较大、可能影响社会稳定的纠纷，", "本分句依上下文确定的适用主体", "", "依职权主动进行调解", .duty⟩
theorem rule_9f21feb486e4_26 (e : Evidence) :
    review check_9f21feb486e4_26 e = outcome check_9f21feb486e4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f21feb486e4_26.context = .yes ∧ e.party check_9f21feb486e4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f21feb486e4_26.action = .yes ∧ qualification check_9f21feb486e4_26 e = .yes :=
  review_iff check_9f21feb486e4_26 e
example : tests check_9f21feb486e4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十二条（节选）　以下产生含挥发性有机物废气的生产和服务活动的，应当在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_451fcd34a361_42 : Rule :=
  ⟨"以下产生含挥发性有机物废气的生产和服务活动的，", "本分句依上下文确定的适用主体", "", "在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施", .duty⟩
theorem rule_451fcd34a361_42 (e : Evidence) :
    review check_451fcd34a361_42 e = outcome check_451fcd34a361_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_451fcd34a361_42.context = .yes ∧ e.party check_451fcd34a361_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_451fcd34a361_42.action = .yes ∧ qualification check_451fcd34a361_42 e = .yes :=
  review_iff check_451fcd34a361_42 e
example : tests check_451fcd34a361_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第八条（节选）　女职工在孕期、产期、哺乳期（指自婴儿出生之日起至满一周岁止）内，除有法律、法规规定的情形外，用人单位不得解除劳动关系。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c1afcf18f76_8 : Rule :=
  ⟨"女职工在孕期、产期、哺乳期（指自婴儿出生之日起至满一周岁止）内，除有法律、法规规定的情形外", "用人单位", "", "解除劳动关系", .ban⟩
theorem rule_6c1afcf18f76_8 (e : Evidence) :
    review check_6c1afcf18f76_8 e = outcome check_6c1afcf18f76_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c1afcf18f76_8.context = .yes ∧ e.party check_6c1afcf18f76_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c1afcf18f76_8.action = .yes ∧ qualification check_6c1afcf18f76_8 e = .yes :=
  review_iff check_6c1afcf18f76_8 e
example : tests check_6c1afcf18f76_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十八条（节选）　学校应当投保学生人身伤害校方责任险，具体办法由省人民政府教育行政部门商有关行政部门制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5496b09eb24_18 : Rule :=
  ⟨"学校", "学校", "", "投保学生人身伤害校方责任险，具体办法由省人民政府教育行政部门商有关行政部门制定", .duty⟩
theorem rule_b5496b09eb24_18 (e : Evidence) :
    review check_b5496b09eb24_18 e = outcome check_b5496b09eb24_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_18.context = .yes ∧ e.party check_b5496b09eb24_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_18.action = .yes ∧ qualification check_b5496b09eb24_18 e = .yes :=
  review_iff check_b5496b09eb24_18 e
example : tests check_b5496b09eb24_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十九条（节选）　特殊教育学校、专门学校应当有针对性地开展安全教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5496b09eb24_19 : Rule :=
  ⟨"特殊教育学校、专门学校", "特殊教育学校、专门学校", "", "有针对性地开展安全教育", .duty⟩
theorem rule_b5496b09eb24_19 (e : Evidence) :
    review check_b5496b09eb24_19 e = outcome check_b5496b09eb24_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_19.context = .yes ∧ e.party check_b5496b09eb24_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_19.action = .yes ∧ qualification check_b5496b09eb24_19 e = .yes :=
  review_iff check_b5496b09eb24_19 e
example : tests check_b5496b09eb24_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二十二条（节选）　县级以上地方人民政府公安机关应当按照规定，将辖区内符合条件的学校报请同级人民政府确定为治安保卫重点单位；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5496b09eb24_22 : Rule :=
  ⟨"县级以上地方人民政府公安机关", "县级以上地方人民政府公安机关", "", "按照规定，将辖区内符合条件的学校报请同级人民政府确定为治安保卫重点单位", .duty⟩
theorem rule_b5496b09eb24_22 (e : Evidence) :
    review check_b5496b09eb24_22 e = outcome check_b5496b09eb24_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_22.context = .yes ∧ e.party check_b5496b09eb24_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_22.action = .yes ∧ qualification check_b5496b09eb24_22 e = .yes :=
  review_iff check_b5496b09eb24_22 e
example : tests check_b5496b09eb24_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十三条（节选）　学校应当加强危险物品管控，按照有关规定对危险物品进行严格审批管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5496b09eb24_33 : Rule :=
  ⟨"学校", "学校", "", "加强危险物品管控，按照有关规定对危险物品进行严格审批管理", .duty⟩
theorem rule_b5496b09eb24_33 (e : Evidence) :
    review check_b5496b09eb24_33 e = outcome check_b5496b09eb24_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_33.context = .yes ∧ e.party check_b5496b09eb24_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_33.action = .yes ∧ qualification check_b5496b09eb24_33 e = .yes :=
  review_iff check_b5496b09eb24_33 e
example : tests check_b5496b09eb24_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十七条（节选）　学校发生安全事故时，县级以上地方人民政府教育行政部门按照有关规定及时上报事故情况，有关行政部门应当根据事故的类型和不同程度，依据各自职责依法按程序进行调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5496b09eb24_47 : Rule :=
  ⟨"学校发生安全事故时，县级以上地方人民政府教育行政部门按照有关规定及时上报事故情况", "有关行政部门", "", "根据事故的类型和不同程度，依据各自职责依法按程序进行调查处理", .duty⟩
theorem rule_b5496b09eb24_47 (e : Evidence) :
    review check_b5496b09eb24_47 e = outcome check_b5496b09eb24_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_47.context = .yes ∧ e.party check_b5496b09eb24_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_47.action = .yes ∧ qualification check_b5496b09eb24_47 e = .yes :=
  review_iff check_b5496b09eb24_47 e
example : tests check_b5496b09eb24_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十八条（节选）　学生在学校学习、生活期间以及在学校组织的校外活动中受到人身伤害，学校未尽到国家和本省规定的预防、教育、管理职责的，学校应当依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5496b09eb24_48 : Rule :=
  ⟨"学生在学校学习、生活期间以及在学校组织的校外活动中受到人身伤害，学校未尽到国家和本省规定的预防、教育、管理职责的", "学校", "依法", "承担责任", .duty⟩
theorem rule_b5496b09eb24_48 (e : Evidence) :
    review check_b5496b09eb24_48 e = outcome check_b5496b09eb24_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_48.context = .yes ∧ e.party check_b5496b09eb24_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_48.action = .yes ∧ qualification check_b5496b09eb24_48 e = .yes :=
  review_iff check_b5496b09eb24_48 e
example : tests check_b5496b09eb24_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十二条（节选）　对危险物品进行托运的，托运人应当委托具有道路危险货物运输资质的企业承运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fd29a9da5cc_32 : Rule :=
  ⟨"对危险物品进行托运的，托运人", "本分句依上下文确定的适用主体", "", "委托具有道路危险货物运输资质的企业承运", .duty⟩
theorem rule_9fd29a9da5cc_32 (e : Evidence) :
    review check_9fd29a9da5cc_32 e = outcome check_9fd29a9da5cc_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fd29a9da5cc_32.context = .yes ∧ e.party check_9fd29a9da5cc_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fd29a9da5cc_32.action = .yes ∧ qualification check_9fd29a9da5cc_32 e = .yes :=
  review_iff check_9fd29a9da5cc_32 e
example : tests check_9fd29a9da5cc_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第四十四条（节选）　生产安全事故造成生产经营单位的从业人员死亡的，死亡者近亲属除依法享有工伤保险待遇外，生产安全事故责任单位还应当向其一次性支付生产安全事故死亡赔偿金并给予人文关怀，死亡赔偿金数额为本省上一年度城镇居民人均可支配收入的十二倍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fd29a9da5cc_44 : Rule :=
  ⟨"生产安全事故造成生产经营单位的从业人员死亡的，死亡者近亲属除依法享有工伤保险待遇外，生产安全事故责任单位还", "本分句依上下文确定的适用主体", "", "向其一次性支付生产安全事故死亡赔偿金并给予人文关怀，死亡赔偿金数额为本省上一年度城镇居民人均可支配收入的十二倍", .duty⟩
theorem rule_9fd29a9da5cc_44 (e : Evidence) :
    review check_9fd29a9da5cc_44 e = outcome check_9fd29a9da5cc_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fd29a9da5cc_44.context = .yes ∧ e.party check_9fd29a9da5cc_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fd29a9da5cc_44.action = .yes ∧ qualification check_9fd29a9da5cc_44 e = .yes :=
  review_iff check_9fd29a9da5cc_44 e
example : tests check_9fd29a9da5cc_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五条（节选）　各宗教应当坚持中国化方向，践行社会主义核心价值观；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac423f2b220e_5 : Rule :=
  ⟨"各宗教", "本分句依上下文确定的适用主体", "", "坚持中国化方向，践行社会主义核心价值观", .duty⟩
theorem rule_ac423f2b220e_5 (e : Evidence) :
    review check_ac423f2b220e_5 e = outcome check_ac423f2b220e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac423f2b220e_5.context = .yes ∧ e.party check_ac423f2b220e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac423f2b220e_5.action = .yes ∧ qualification check_ac423f2b220e_5 e = .yes :=
  review_iff check_ac423f2b220e_5 e
example : tests check_ac423f2b220e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十四条（节选）　从事会计工作的人员应当具备从事会计工作所需要的专业能力，遵守职业道德，提高业务素质，严格遵守国家有关保密规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f07590512103_24 : Rule :=
  ⟨"从事会计工作的人员", "从事会计工作的人员", "", "具备从事会计工作所需要的专业能力，遵守职业道德，提高业务素质，严格遵守国家有关保密规定", .duty⟩
theorem rule_f07590512103_24 (e : Evidence) :
    review check_f07590512103_24 e = outcome check_f07590512103_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f07590512103_24.context = .yes ∧ e.party check_f07590512103_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f07590512103_24.action = .yes ∧ qualification check_f07590512103_24 e = .yes :=
  review_iff check_f07590512103_24 e
example : tests check_f07590512103_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十三条（节选）　议案应当有案由、案据和方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79188b42c64e_13 : Rule :=
  ⟨"议案", "议案", "", "有案由、案据和方案", .duty⟩
theorem rule_79188b42c64e_13 (e : Evidence) :
    review check_79188b42c64e_13 e = outcome check_79188b42c64e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_79188b42c64e_13.context = .yes ∧ e.party check_79188b42c64e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79188b42c64e_13.action = .yes ∧ qualification check_79188b42c64e_13 e = .yes :=
  review_iff check_79188b42c64e_13 e
example : tests check_79188b42c64e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十九条（节选）　地方各级人民代表大会代表居住地点、工作单位、职务以及联系方式等发生变动，应当在一个月内向本级人民代表大会常务委员会代表工作机构，乡、民族乡、镇的人民代表大会主席团报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79188b42c64e_39 : Rule :=
  ⟨"地方各级人民代表大会代表居住地点、工作单位、职务以及联系方式等发生变动，", "本分句依上下文确定的适用主体", "", "在一个月内向本级人民代表大会常务委员会代表工作机构，乡、民族乡、镇的人民代表大会主席团报告", .duty⟩
theorem rule_79188b42c64e_39 (e : Evidence) :
    review check_79188b42c64e_39 e = outcome check_79188b42c64e_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_79188b42c64e_39.context = .yes ∧ e.party check_79188b42c64e_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79188b42c64e_39.action = .yes ∧ qualification check_79188b42c64e_39 e = .yes :=
  review_iff check_79188b42c64e_39 e
example : tests check_79188b42c64e_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十九条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，可以凭在台湾地区取得的有效机动车驾驶证，向公安交通管理部门申领本省同类型机动车驾驶证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72ec35c080a_19 : Rule :=
  ⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，", "本分句依上下文确定的适用主体", "", "凭在台湾地区取得的有效机动车驾驶证，向公安交通管理部门申领本省同类型机动车驾驶证", .choice⟩
theorem rule_c72ec35c080a_19 (e : Evidence) :
    review check_c72ec35c080a_19 e = outcome check_c72ec35c080a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ec35c080a_19.context = .yes ∧ e.party check_c72ec35c080a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ec35c080a_19.action = .yes ∧ qualification check_c72ec35c080a_19 e = .yes :=
  review_iff check_c72ec35c080a_19 e
example : tests check_c72ec35c080a_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三条（节选）　常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b08bedcdc43_3 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_0b08bedcdc43_3 (e : Evidence) :
    review check_0b08bedcdc43_3 e = outcome check_0b08bedcdc43_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b08bedcdc43_3.context = .yes ∧ e.party check_0b08bedcdc43_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b08bedcdc43_3.action = .yes ∧ qualification check_0b08bedcdc43_3 e = .yes :=
  review_iff check_0b08bedcdc43_3 e
example : tests check_0b08bedcdc43_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十六条（节选）　归侨、侨眷申请出境，公安出入境管理等有关主管部门应当在规定的期限内依法办理手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d876f5b6e0a_26 : Rule :=
  ⟨"归侨、侨眷申请出境", "公安出入境管理等有关主管部门", "", "在规定的期限内依法办理手续", .duty⟩
theorem rule_1d876f5b6e0a_26 (e : Evidence) :
    review check_1d876f5b6e0a_26 e = outcome check_1d876f5b6e0a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d876f5b6e0a_26.context = .yes ∧ e.party check_1d876f5b6e0a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d876f5b6e0a_26.action = .yes ∧ qualification check_1d876f5b6e0a_26 e = .yes :=
  review_iff check_1d876f5b6e0a_26 e
example : tests check_1d876f5b6e0a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第七条（节选）　男女双方结婚登记时，应当持有婚前医学检查机构出具的《婚前医学检查证明》，或者本办法第二十二条规定的母婴保健医学技术鉴定委员会出具的《母婴保健医学技术鉴定证明》；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66e0ce365311_7 : Rule :=
  ⟨"男女双方结婚登记时，", "本分句依上下文确定的适用主体", "", "持有婚前医学检查机构出具的《婚前医学检查证明》，或者本办法第二十二条规定的母婴保健医学技术鉴定委员会出具的《母婴保健医学技术鉴定证明》", .duty⟩
theorem rule_66e0ce365311_7 (e : Evidence) :
    review check_66e0ce365311_7 e = outcome check_66e0ce365311_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_66e0ce365311_7.context = .yes ∧ e.party check_66e0ce365311_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66e0ce365311_7.action = .yes ∧ qualification check_66e0ce365311_7 e = .yes :=
  review_iff check_66e0ce365311_7 e
example : tests check_66e0ce365311_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第八条（节选）　从事婚前医学检查的医师应当如实填写《婚前医学检查证明》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66e0ce365311_8 : Rule :=
  ⟨"从事婚前医学检查的医师", "本分句依上下文确定的适用主体", "如实", "填写《婚前医学检查证明》", .duty⟩
theorem rule_66e0ce365311_8 (e : Evidence) :
    review check_66e0ce365311_8 e = outcome check_66e0ce365311_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_66e0ce365311_8.context = .yes ∧ e.party check_66e0ce365311_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66e0ce365311_8.action = .yes ∧ qualification check_66e0ce365311_8 e = .yes :=
  review_iff check_66e0ce365311_8 e
example : tests check_66e0ce365311_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十四条（节选）　医疗保健机构应当对所接生的新生儿出具《出生医学证明》；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66e0ce365311_14 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "对所接生的新生儿出具《出生医学证明》", .duty⟩
theorem rule_66e0ce365311_14 (e : Evidence) :
    review check_66e0ce365311_14 e = outcome check_66e0ce365311_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_66e0ce365311_14.context = .yes ∧ e.party check_66e0ce365311_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66e0ce365311_14.action = .yes ∧ qualification check_66e0ce365311_14 e = .yes :=
  review_iff check_66e0ce365311_14 e
example : tests check_66e0ce365311_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十五条（节选）　医疗机构不得使用无生产批准文号的药品；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_daa5c4dc28a9_35 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "使用无生产批准文号的药品", .ban⟩
theorem rule_daa5c4dc28a9_35 (e : Evidence) :
    review check_daa5c4dc28a9_35 e = outcome check_daa5c4dc28a9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_35.context = .yes ∧ e.party check_daa5c4dc28a9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_35.action = .yes ∧ qualification check_daa5c4dc28a9_35 e = .yes :=
  review_iff check_daa5c4dc28a9_35 e
example : tests check_daa5c4dc28a9_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十九条（节选）　道路或者交通设施养护部门、管理部门应当根据技术标准或者规范要求，在急弯、陡坡、临水、临崖等危险路段，设置警告标志及防撞墙（栏）等防护设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_29 : Rule :=
  ⟨"道路或者交通设施养护部门、管理部门", "道路或者交通设施养护部门、管理部门", "", "根据技术标准或者规范要求，在急弯、陡坡、临水、临崖等危险路段，设置警告标志及防撞墙（栏）等防护设施", .duty⟩
theorem rule_cfc84faa2a5f_29 (e : Evidence) :
    review check_cfc84faa2a5f_29 e = outcome check_cfc84faa2a5f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_29.context = .yes ∧ e.party check_cfc84faa2a5f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_29.action = .yes ∧ qualification check_cfc84faa2a5f_29 e = .yes :=
  review_iff check_cfc84faa2a5f_29 e
example : tests check_cfc84faa2a5f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十八条（节选）　运载危险物品的车辆不得牵引车辆。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_38 : Rule :=
  ⟨"运载危险物品的车辆", "本分句依上下文确定的适用主体", "", "牵引车辆", .ban⟩
theorem rule_cfc84faa2a5f_38 (e : Evidence) :
    review check_cfc84faa2a5f_38 e = outcome check_cfc84faa2a5f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_38.context = .yes ∧ e.party check_cfc84faa2a5f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_38.action = .yes ∧ qualification check_cfc84faa2a5f_38 e = .yes :=
  review_iff check_cfc84faa2a5f_38 e
example : tests check_cfc84faa2a5f_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十七条（节选）　需要封道分流车辆的，应当按照施工组织计划，制定安全保障方案，并报高速公路管理机构和公安机关交通管理部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_47 : Rule :=
  ⟨"需要封道分流车辆的，", "本分句依上下文确定的适用主体", "", "按照施工组织计划，制定安全保障方案，并报高速公路管理机构和公安机关交通管理部门批准", .duty⟩
theorem rule_cfc84faa2a5f_47 (e : Evidence) :
    review check_cfc84faa2a5f_47 e = outcome check_cfc84faa2a5f_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_47.context = .yes ∧ e.party check_cfc84faa2a5f_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_47.action = .yes ∧ qualification check_cfc84faa2a5f_47 e = .yes :=
  review_iff check_cfc84faa2a5f_47 e
example : tests check_cfc84faa2a5f_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十八条（节选）　公安机关交通管理部门在高速公路上执行公安交通管理任务时，需要对涉嫌违法车辆进行检查的，在不影响道路交通安全情况下，应当将涉嫌违法车辆引导到出口、服务区或者收费站停车检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_48 : Rule :=
  ⟨"公安机关交通管理部门在高速公路上执行公安交通管理任务时，需要对涉嫌违法车辆进行检查的，在不影响道路交通安全情况下，", "本分句依上下文确定的适用主体", "", "将涉嫌违法车辆引导到出口、服务区或者收费站停车检查", .duty⟩
theorem rule_cfc84faa2a5f_48 (e : Evidence) :
    review check_cfc84faa2a5f_48 e = outcome check_cfc84faa2a5f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_48.context = .yes ∧ e.party check_cfc84faa2a5f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_48.action = .yes ∧ qualification check_cfc84faa2a5f_48 e = .yes :=
  review_iff check_cfc84faa2a5f_48 e
example : tests check_cfc84faa2a5f_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五十四条（节选）　公安机关交通管理部门对下级公安机关交通管理部门及其交通警察的执法活动进行指导和监督，发现行政执法行为有错误的，应当依法予以纠正，并追究直接责任人和直接负责的主管人员的责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_54 : Rule :=
  ⟨"公安机关交通管理部门对下级公安机关交通管理部门及其交通警察的执法活动进行指导和监督，发现行政执法行为有错误的，", "本分句依上下文确定的适用主体", "依法", "予以纠正，并追究直接责任人和直接负责的主管人员的责任", .duty⟩
theorem rule_cfc84faa2a5f_54 (e : Evidence) :
    review check_cfc84faa2a5f_54 e = outcome check_cfc84faa2a5f_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_54.context = .yes ∧ e.party check_cfc84faa2a5f_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_54.action = .yes ∧ qualification check_cfc84faa2a5f_54 e = .yes :=
  review_iff check_cfc84faa2a5f_54 e
example : tests check_cfc84faa2a5f_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五十九条（节选）　交通警察依法执行职务受法律保护，公民、法人和其他组织应当给予支持和协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_59 : Rule :=
  ⟨"交通警察依法执行职务受法律保护", "公民、法人和其他组织", "", "给予支持和协助", .duty⟩
theorem rule_cfc84faa2a5f_59 (e : Evidence) :
    review check_cfc84faa2a5f_59 e = outcome check_cfc84faa2a5f_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_59.context = .yes ∧ e.party check_cfc84faa2a5f_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_59.action = .yes ∧ qualification check_cfc84faa2a5f_59 e = .yes :=
  review_iff check_cfc84faa2a5f_59 e
example : tests check_cfc84faa2a5f_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十条（节选）　公安机关交通管理部门及其交通警察对情节轻微、未影响交通安全与通行的道路交通安全违法行为，应当以教育为主，指出违法行为，给予口头警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc84faa2a5f_60 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察对情节轻微、未影响交通安全与通行的道路交通安全违法行为，", "本分句依上下文确定的适用主体", "", "以教育为主，指出违法行为，给予口头警告后放行", .duty⟩
theorem rule_cfc84faa2a5f_60 (e : Evidence) :
    review check_cfc84faa2a5f_60 e = outcome check_cfc84faa2a5f_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_60.context = .yes ∧ e.party check_cfc84faa2a5f_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_60.action = .yes ∧ qualification check_cfc84faa2a5f_60 e = .yes :=
  review_iff check_cfc84faa2a5f_60 e
example : tests check_cfc84faa2a5f_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第三条（节选）　野生动物保护应当坚持保护优先、规范利用、严格监管的原则,秉持生态文明理念，推动绿色发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_428e7be28098_3 : Rule :=
  ⟨"野生动物保护", "野生动物保护", "", "坚持保护优先、规范利用、严格监管的原则,秉持生态文明理念，推动绿色发展", .duty⟩
theorem rule_428e7be28098_3 (e : Evidence) :
    review check_428e7be28098_3 e = outcome check_428e7be28098_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_428e7be28098_3.context = .yes ∧ e.party check_428e7be28098_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428e7be28098_3.action = .yes ∧ qualification check_428e7be28098_3 e = .yes :=
  review_iff check_428e7be28098_3 e
example : tests check_428e7be28098_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当协助做好本区域内野生动物保护相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_428e7be28098_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", "乡（镇）人民政府、街道办事处、村（居）民委员会", "", "协助做好本区域内野生动物保护相关工作", .duty⟩
theorem rule_428e7be28098_5 (e : Evidence) :
    review check_428e7be28098_5 e = outcome check_428e7be28098_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_428e7be28098_5.context = .yes ∧ e.party check_428e7be28098_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428e7be28098_5.action = .yes ∧ qualification check_428e7be28098_5 e = .yes :=
  review_iff check_428e7be28098_5 e
example : tests check_428e7be28098_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第十五条（节选）　县级人民政府野生动物保护主管部门应当在省人民政府野生动物保护主管部门或者其授权单位核准的年度猎捕量限额内，批准核发狩猎证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_428e7be28098_15 : Rule :=
  ⟨"县级人民政府野生动物保护主管部门", "县级人民政府野生动物保护主管部门", "", "在省人民政府野生动物保护主管部门或者其授权单位核准的年度猎捕量限额内，批准核发狩猎证", .duty⟩
theorem rule_428e7be28098_15 (e : Evidence) :
    review check_428e7be28098_15 e = outcome check_428e7be28098_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_428e7be28098_15.context = .yes ∧ e.party check_428e7be28098_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428e7be28098_15.action = .yes ∧ qualification check_428e7be28098_15 e = .yes :=
  review_iff check_428e7be28098_15 e
example : tests check_428e7be28098_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十条（节选）　展示展演野生动物应当加强观众管理，防止擅自投喂或者惊扰野生动物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_428e7be28098_20 : Rule :=
  ⟨"展示展演野生动物", "本分句依上下文确定的适用主体", "", "加强观众管理，防止擅自投喂或者惊扰野生动物", .duty⟩
theorem rule_428e7be28098_20 (e : Evidence) :
    review check_428e7be28098_20 e = outcome check_428e7be28098_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_428e7be28098_20.context = .yes ∧ e.party check_428e7be28098_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428e7be28098_20.action = .yes ∧ qualification check_428e7be28098_20 e = .yes :=
  review_iff check_428e7be28098_20 e
example : tests check_428e7be28098_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十五条（节选）　县级以上地方人民政府野生动物保护主管部门负责野生动物保护监督管理工作，可以依法委托符合法定条件的自然保护地管理机构查处自然保护地辖区内破坏野生动物资源的行为。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_428e7be28098_25 : Rule :=
  ⟨"县级以上地方人民政府野生动物保护主管部门负责野生动物保护监督管理工作，", "本分句依上下文确定的适用主体", "依法", "委托符合法定条件的自然保护地管理机构查处自然保护地辖区内破坏野生动物资源的行为", .choice⟩
theorem rule_428e7be28098_25 (e : Evidence) :
    review check_428e7be28098_25 e = outcome check_428e7be28098_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_428e7be28098_25.context = .yes ∧ e.party check_428e7be28098_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428e7be28098_25.action = .yes ∧ qualification check_428e7be28098_25 e = .yes :=
  review_iff check_428e7be28098_25 e
example : tests check_428e7be28098_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第十五条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f0192212018_15 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_1f0192212018_15 (e : Evidence) :
    review check_1f0192212018_15 e = outcome check_1f0192212018_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f0192212018_15.context = .yes ∧ e.party check_1f0192212018_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f0192212018_15.action = .yes ∧ qualification check_1f0192212018_15 e = .yes :=
  review_iff check_1f0192212018_15 e
example : tests check_1f0192212018_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十三条（节选）　医疗保健机构应当结合孕产期保健、儿童保健等工作，开展三周岁以下婴幼儿早期发育的指导服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6192947366f_33 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "结合孕产期保健、儿童保健等工作，开展三周岁以下婴幼儿早期发育的指导服务", .duty⟩
theorem rule_a6192947366f_33 (e : Evidence) :
    review check_a6192947366f_33 e = outcome check_a6192947366f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6192947366f_33.context = .yes ∧ e.party check_a6192947366f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6192947366f_33.action = .yes ∧ qualification check_a6192947366f_33 e = .yes :=
  review_iff check_a6192947366f_33 e
example : tests check_a6192947366f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第四条（节选）　建设、勘察、设计、施工、工程监理等单位应当建立和完善建设工程质量责任制，依法对建设工程质量负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9cdd2da3691_4 : Rule :=
  ⟨"建设、勘察、设计、施工、工程监理等单位", "建设、勘察、设计、施工、工程监理等单位", "", "建立和完善建设工程质量责任制，依法对建设工程质量负责", .duty⟩
theorem rule_e9cdd2da3691_4 (e : Evidence) :
    review check_e9cdd2da3691_4 e = outcome check_e9cdd2da3691_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9cdd2da3691_4.context = .yes ∧ e.party check_e9cdd2da3691_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9cdd2da3691_4.action = .yes ∧ qualification check_e9cdd2da3691_4 e = .yes :=
  review_iff check_e9cdd2da3691_4 e
example : tests check_e9cdd2da3691_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第三条（节选）　县级以上地方人民政府应当组织同级兵役机关和宣传、教育、公安、卫生、民政、交通、财政、人力资源和社会保障、监察等有关部门组成征兵办公室，负责办理本行政区域的征兵具体工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39a786f2b6fd_3 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "组织同级兵役机关和宣传、教育、公安、卫生、民政、交通、财政、人力资源和社会保障、监察等有关部门组成征兵办公室，负责办理本行政区域的征兵具体工作", .duty⟩
theorem rule_39a786f2b6fd_3 (e : Evidence) :
    review check_39a786f2b6fd_3 e = outcome check_39a786f2b6fd_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_39a786f2b6fd_3.context = .yes ∧ e.party check_39a786f2b6fd_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39a786f2b6fd_3.action = .yes ∧ qualification check_39a786f2b6fd_3 e = .yes :=
  review_iff check_39a786f2b6fd_3 e
example : tests check_39a786f2b6fd_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十条（节选）　适龄公民应当按照兵役机关的通知要求，持本人居民身份证、学历证明到户籍所在地的兵役登记站进行兵役登记，填写《兵役登记表》；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39a786f2b6fd_10 : Rule :=
  ⟨"适龄公民", "适龄公民", "", "按照兵役机关的通知要求，持本人居民身份证、学历证明到户籍所在地的兵役登记站进行兵役登记，填写《兵役登记表》", .duty⟩
theorem rule_39a786f2b6fd_10 (e : Evidence) :
    review check_39a786f2b6fd_10 e = outcome check_39a786f2b6fd_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_39a786f2b6fd_10.context = .yes ∧ e.party check_39a786f2b6fd_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39a786f2b6fd_10.action = .yes ∧ qualification check_39a786f2b6fd_10 e = .yes :=
  review_iff check_39a786f2b6fd_10 e
example : tests check_39a786f2b6fd_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十八条（节选）　义务兵和服现役不满十二年的士官退出现役自主就业的，以及符合安排工作条件的退役士兵退役时自愿选择自主就业的，除依法领取的国家一次性退役金外，县（市、区）人民政府应当发给一次性经济补助金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39a786f2b6fd_28 : Rule :=
  ⟨"义务兵和服现役不满十二年的士官退出现役自主就业的，以及符合安排工作条件的退役士兵退役时自愿选择自主就业的，除依法领取的国家一次性退役金外", "县（市、区）人民政府", "", "发给一次性经济补助金", .duty⟩
theorem rule_39a786f2b6fd_28 (e : Evidence) :
    review check_39a786f2b6fd_28 e = outcome check_39a786f2b6fd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_39a786f2b6fd_28.context = .yes ∧ e.party check_39a786f2b6fd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39a786f2b6fd_28.action = .yes ∧ qualification check_39a786f2b6fd_28 e = .yes :=
  review_iff check_39a786f2b6fd_28 e
example : tests check_39a786f2b6fd_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十五条（节选）　对受到工程建设影响出现明显裂缝、变形、不均匀沉降等异常现象的房屋，建设单位应当立即委托监测单位进行监测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acc8978a5a84_35 : Rule :=
  ⟨"对受到工程建设影响出现明显裂缝、变形、不均匀沉降等异常现象的房屋", "建设单位", "立即", "委托监测单位进行监测", .duty⟩
theorem rule_acc8978a5a84_35 (e : Evidence) :
    review check_acc8978a5a84_35 e = outcome check_acc8978a5a84_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc8978a5a84_35.context = .yes ∧ e.party check_acc8978a5a84_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc8978a5a84_35.action = .yes ∧ qualification check_acc8978a5a84_35 e = .yes :=
  review_iff check_acc8978a5a84_35 e
example : tests check_acc8978a5a84_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十三条（节选）　台湾学生入学后，由所在学校向所在地的公安机关办理就学期间的多次有效入出境签证和暂住手续，公安机关应当及时办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51b8f05c8d4d_13 : Rule :=
  ⟨"台湾学生入学后，由所在学校向所在地的公安机关办理就学期间的多次有效入出境签证和暂住手续", "公安机关", "", "及时办理", .duty⟩
theorem rule_51b8f05c8d4d_13 (e : Evidence) :
    review check_51b8f05c8d4d_13 e = outcome check_51b8f05c8d4d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_51b8f05c8d4d_13.context = .yes ∧ e.party check_51b8f05c8d4d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51b8f05c8d4d_13.action = .yes ∧ qualification check_51b8f05c8d4d_13 e = .yes :=
  review_iff check_51b8f05c8d4d_13 e
example : tests check_51b8f05c8d4d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第八条（节选）　医疗设备、医疗器械和药品采购项目，使用财政性资金的货物和服务采购项目，达到规定规模和标准的，以及省人民政府决定招标的其他项目，必须进行招标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6718b0a6d5c_8 : Rule :=
  ⟨"医疗设备、医疗器械和药品采购项目，使用财政性资金的货物和服务采购项目，达到规定规模和标准的，以及省人民政府决定招标的其他项目，", "本分句依上下文确定的适用主体", "", "进行招标", .duty⟩
theorem rule_e6718b0a6d5c_8 (e : Evidence) :
    review check_e6718b0a6d5c_8 e = outcome check_e6718b0a6d5c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_8.context = .yes ∧ e.party check_e6718b0a6d5c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_8.action = .yes ∧ qualification check_e6718b0a6d5c_8 e = .yes :=
  review_iff check_e6718b0a6d5c_8 e
example : tests check_e6718b0a6d5c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十五条（节选）　医疗设备、医疗器械和药品采购项目，使用财政性资金的货物和服务采购项目，招标人应当在招标文件中明确采购数量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6718b0a6d5c_25 : Rule :=
  ⟨"医疗设备、医疗器械和药品采购项目，使用财政性资金的货物和服务采购项目，招标人", "本分句依上下文确定的适用主体", "", "在招标文件中明确采购数量", .duty⟩
theorem rule_e6718b0a6d5c_25 (e : Evidence) :
    review check_e6718b0a6d5c_25 e = outcome check_e6718b0a6d5c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_25.context = .yes ∧ e.party check_e6718b0a6d5c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_25.action = .yes ∧ qualification check_e6718b0a6d5c_25 e = .yes :=
  review_iff check_e6718b0a6d5c_25 e
example : tests check_e6718b0a6d5c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十二条（节选）　招标项目设有标底的，标底必须保密；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6718b0a6d5c_32 : Rule :=
  ⟨"招标项目设有标底的，标底", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_e6718b0a6d5c_32 (e : Evidence) :
    review check_e6718b0a6d5c_32 e = outcome check_e6718b0a6d5c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_32.context = .yes ∧ e.party check_e6718b0a6d5c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_32.action = .yes ∧ qualification check_e6718b0a6d5c_32 e = .yes :=
  review_iff check_e6718b0a6d5c_32 e
example : tests check_e6718b0a6d5c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四十三条（节选）　中标人的投标应当能够最大限度地满足招标文件中规定的各项综合评价标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6718b0a6d5c_43 : Rule :=
  ⟨"中标人的投标", "本分句依上下文确定的适用主体", "", "能够最大限度地满足招标文件中规定的各项综合评价标准", .duty⟩
theorem rule_e6718b0a6d5c_43 (e : Evidence) :
    review check_e6718b0a6d5c_43 e = outcome check_e6718b0a6d5c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_43.context = .yes ∧ e.party check_e6718b0a6d5c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_43.action = .yes ∧ qualification check_e6718b0a6d5c_43 e = .yes :=
  review_iff check_e6718b0a6d5c_43 e
example : tests check_e6718b0a6d5c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四十七条（节选）　招标方式已经核准的项目，连续两次招标失败的，经原核准机关审查批准，可以调整招标方式；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6718b0a6d5c_47 : Rule :=
  ⟨"招标方式已经核准的项目，连续两次招标失败的，经原核准机关审查批准，", "本分句依上下文确定的适用主体", "", "调整招标方式", .choice⟩
theorem rule_e6718b0a6d5c_47 (e : Evidence) :
    review check_e6718b0a6d5c_47 e = outcome check_e6718b0a6d5c_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6718b0a6d5c_47.context = .yes ∧ e.party check_e6718b0a6d5c_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6718b0a6d5c_47.action = .yes ∧ qualification check_e6718b0a6d5c_47 e = .yes :=
  review_iff check_e6718b0a6d5c_47 e
example : tests check_e6718b0a6d5c_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
