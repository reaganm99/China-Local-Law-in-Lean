import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第十九条（节选）　任何单位和个人不得擅自移植、砍伐树木。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3161adc50523_19 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "移植、砍伐树木", .ban⟩
theorem rule_3161adc50523_19 (e : Evidence) :
    review check_3161adc50523_19 e = outcome check_3161adc50523_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3161adc50523_19.context = .yes ∧ e.party check_3161adc50523_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3161adc50523_19.action = .yes ∧ qualification check_3161adc50523_19 e = .yes :=
  review_iff check_3161adc50523_19 e
example : tests check_3161adc50523_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十三条（节选）　经水行政主管部门依法许可后，可以在堤防和护堤地外的河道管理范围内挖筑鱼塘从事水产养殖。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88d1553d1381_13 : Rule :=
  ⟨"经水行政主管部门依法许可后，", "本分句依上下文确定的适用主体", "", "在堤防和护堤地外的河道管理范围内挖筑鱼塘从事水产养殖", .choice⟩
theorem rule_88d1553d1381_13 (e : Evidence) :
    review check_88d1553d1381_13 e = outcome check_88d1553d1381_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_88d1553d1381_13.context = .yes ∧ e.party check_88d1553d1381_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88d1553d1381_13.action = .yes ∧ qualification check_88d1553d1381_13 e = .yes :=
  review_iff check_88d1553d1381_13 e
example : tests check_88d1553d1381_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第十五条（节选）　报刊、广播电视、网络等新闻媒体应当开设健康教育栏目，开展健康知识公益宣传，引导公民养成文明健康绿色环保生活方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2289e226f3f_15 : Rule :=
  ⟨"报刊、广播电视、网络等新闻媒体", "本分句依上下文确定的适用主体", "", "开设健康教育栏目，开展健康知识公益宣传，引导公民养成文明健康绿色环保生活方式", .duty⟩
theorem rule_c2289e226f3f_15 (e : Evidence) :
    review check_c2289e226f3f_15 e = outcome check_c2289e226f3f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2289e226f3f_15.context = .yes ∧ e.party check_c2289e226f3f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2289e226f3f_15.action = .yes ∧ qualification check_c2289e226f3f_15 e = .yes :=
  review_iff check_c2289e226f3f_15 e
example : tests check_c2289e226f3f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第十六条（节选）　健康教育专业机构及学校、医院、社区、机关、企事业单位等人员集中的公共场所，应当在日常健康教育活动中开展控烟宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2289e226f3f_16 : Rule :=
  ⟨"健康教育专业机构及学校、医院、社区、机关、企事业单位等人员集中的公共场所，", "本分句依上下文确定的适用主体", "", "在日常健康教育活动中开展控烟宣传", .duty⟩
theorem rule_c2289e226f3f_16 (e : Evidence) :
    review check_c2289e226f3f_16 e = outcome check_c2289e226f3f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2289e226f3f_16.context = .yes ∧ e.party check_c2289e226f3f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2289e226f3f_16.action = .yes ∧ qualification check_c2289e226f3f_16 e = .yes :=
  review_iff check_c2289e226f3f_16 e
example : tests check_c2289e226f3f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第三十条（节选）　人员聚集场所、易孳生病媒生物场所的开办者或者经营管理者应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，确定专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2289e226f3f_30 : Rule :=
  ⟨"人员聚集场所、易孳生病媒生物场所的开办者或者经营管理者", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，确定专人负责病媒生物预防控制工作", .duty⟩
theorem rule_c2289e226f3f_30 (e : Evidence) :
    review check_c2289e226f3f_30 e = outcome check_c2289e226f3f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2289e226f3f_30.context = .yes ∧ e.party check_c2289e226f3f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2289e226f3f_30.action = .yes ∧ qualification check_c2289e226f3f_30 e = .yes :=
  review_iff check_c2289e226f3f_30 e
example : tests check_c2289e226f3f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第三十一条（节选）　爱卫会应当健全委员会会议、重大事项报告、投诉举报、监督考核等工作体制机制，推进爱国卫生网格化管理体系建设；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2289e226f3f_31 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "健全委员会会议、重大事项报告、投诉举报、监督考核等工作体制机制，推进爱国卫生网格化管理体系建设", .duty⟩
theorem rule_c2289e226f3f_31 (e : Evidence) :
    review check_c2289e226f3f_31 e = outcome check_c2289e226f3f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2289e226f3f_31.context = .yes ∧ e.party check_c2289e226f3f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2289e226f3f_31.action = .yes ∧ qualification check_c2289e226f3f_31 e = .yes :=
  review_iff check_c2289e226f3f_31 e
example : tests check_c2289e226f3f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第三条（节选）　物质文化遗产保护应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持创造性转化、创新性发展，体现历史真实性、风貌完整性和文化延续性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acbcc32b65b7_3 : Rule :=
  ⟨"物质文化遗产保护", "物质文化遗产保护", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持创造性转化、创新性发展，体现历史真实性、风貌完整性和文化延续性", .duty⟩
theorem rule_acbcc32b65b7_3 (e : Evidence) :
    review check_acbcc32b65b7_3 e = outcome check_acbcc32b65b7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_acbcc32b65b7_3.context = .yes ∧ e.party check_acbcc32b65b7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acbcc32b65b7_3.action = .yes ∧ qualification check_acbcc32b65b7_3 e = .yes :=
  review_iff check_acbcc32b65b7_3 e
example : tests check_acbcc32b65b7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
