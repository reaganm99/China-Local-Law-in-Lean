import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十条（节选）　新建、改建、扩建其他工程，可能对农村供水水源或者供水设施造成影响的，建设单位应当告知供水单位，
同一记录办理事项核对
-/
def check_0f646405c291_10 : Rule :=
  ⟨"新建、改建、扩建其他工程，可能对农村供水水源或者供水设施造成影响的，建设单位应当", false, .actInform, "供水单位"⟩
theorem rule_0f646405c291_10 (e : Evidence) :
    review check_0f646405c291_10 e = .matched ↔ backed check_0f646405c291_10 e :=
  matched_iff check_0f646405c291_10 e
example : tests check_0f646405c291_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_eda75d09a9c1_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_eda75d09a9c1_4 (e : Evidence) :
    review check_eda75d09a9c1_4 e = .matched ↔ backed check_eda75d09a9c1_4 e :=
  matched_iff check_eda75d09a9c1_4 e
example : tests check_eda75d09a9c1_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第九条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_eda75d09a9c1_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_eda75d09a9c1_9 (e : Evidence) :
    review check_eda75d09a9c1_9 e = .matched ↔ backed check_eda75d09a9c1_9 e :=
  matched_iff check_eda75d09a9c1_9 e
example : tests check_eda75d09a9c1_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十四条（节选）　有权提出法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_eda75d09a9c1_14 : Rule :=
  ⟨"有权提出法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_eda75d09a9c1_14 (e : Evidence) :
    review check_eda75d09a9c1_14 e = .matched ↔ backed check_eda75d09a9c1_14 e :=
  matched_iff check_eda75d09a9c1_14 e
example : tests check_eda75d09a9c1_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十三条（节选）　所有权人或者管理人应当建立巡查制度，
同一记录办理事项核对
-/
def check_acb4bdf41d93_23 : Rule :=
  ⟨"所有权人或者管理人应当", false, .actBuild, "巡查制度"⟩
theorem rule_acb4bdf41d93_23 (e : Evidence) :
    review check_acb4bdf41d93_23 e = .matched ↔ backed check_acb4bdf41d93_23 e :=
  matched_iff check_acb4bdf41d93_23 e
example : tests check_acb4bdf41d93_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十八条（节选）　市、县（区）生态环境主管部门应当建立延河流域生态环境资源承载能力预警制度。
同一记录办理事项核对
-/
def check_58458c5574c3_18 : Rule :=
  ⟨"市、县（区）生态环境主管部门应当", false, .actBuild, "延河流域生态环境资源承载能力预警制度"⟩
theorem rule_58458c5574c3_18 (e : Evidence) :
    review check_58458c5574c3_18 e = .matched ↔ backed check_58458c5574c3_18 e :=
  matched_iff check_58458c5574c3_18 e
example : tests check_58458c5574c3_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第三条（节选）　海绵城市建设管理应当遵循政府引导、社会参与，
同一记录办理事项核对
-/
def check_4c81fa3ef5d0_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "政府引导、社会参与"⟩
theorem rule_4c81fa3ef5d0_3 (e : Evidence) :
    review check_4c81fa3ef5d0_3 e = .matched ↔ backed check_4c81fa3ef5d0_3 e :=
  matched_iff check_4c81fa3ef5d0_3 e
example : tests check_4c81fa3ef5d0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十八条（节选）　对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，同级文化主管部门应当组织保护单位开展调查，
同一记录办理事项核对
-/
def check_1a8d9de1585a_28 : Rule :=
  ⟨"对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，同级文化主管部门应当", false, .actOrganize, "保护单位开展调查"⟩
theorem rule_1a8d9de1585a_28 (e : Evidence) :
    review check_1a8d9de1585a_28 e = .matched ↔ backed check_1a8d9de1585a_28 e :=
  matched_iff check_1a8d9de1585a_28 e
example : tests check_1a8d9de1585a_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第六条（节选）　市、魏长城所在地的县人民政府制定本行政区域的国民经济和社会发展规划、国土空间总体规划和相关专项规划，应当落实国家、陕西省长城保护总体规划规定的保护措施。
同一记录办理事项核对
-/
def check_e7cd2e14b1ae_6 : Rule :=
  ⟨"市、魏长城所在地的县人民政府制定本行政区域的国民经济和社会发展规划、国土空间总体规划和相关专项规划，应当", false, .actImplement, "国家、陕西省长城保护总体规划规定的保护措施"⟩
theorem rule_e7cd2e14b1ae_6 (e : Evidence) :
    review check_e7cd2e14b1ae_6 e = .matched ↔ backed check_e7cd2e14b1ae_6 e :=
  matched_iff check_e7cd2e14b1ae_6 e
example : tests check_e7cd2e14b1ae_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
