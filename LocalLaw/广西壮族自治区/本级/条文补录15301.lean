import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十五条（节选）　产业园区应当以中国一马来西亚合作为基础，推动中国-东盟全面合作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d28d182bb973_35 : Rule :=
  ⟨"产业园区", "本分句依上下文确定的适用主体", "", "以中国一马来西亚合作为基础，推动中国-东盟全面合作", .duty⟩
theorem rule_d28d182bb973_35 (e : Evidence) :
    review check_d28d182bb973_35 e = outcome check_d28d182bb973_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_35.context = .yes ∧ e.party check_d28d182bb973_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_35.action = .yes ∧ qualification check_d28d182bb973_35 e = .yes :=
  review_iff check_d28d182bb973_35 e
example : tests check_d28d182bb973_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十八条（节选）　产业园区应当按照先行先试、风险可控的原则，加快转变政府职能，建立与国际投资贸易通行规则相衔接的基本制度体系和监管模式，探索建设具有国际水准的投资贸易便利、口岸监管高效、法治环境规范的自由贸易体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d28d182bb973_38 : Rule :=
  ⟨"产业园区", "本分句依上下文确定的适用主体", "", "按照先行先试、风险可控的原则，加快转变政府职能，建立与国际投资贸易通行规则相衔接的基本制度体系和监管模式，探索建设具有国际水准的投资贸易便利、口岸监管高效、法治环境规范的自由贸易体系", .duty⟩
theorem rule_d28d182bb973_38 (e : Evidence) :
    review check_d28d182bb973_38 e = outcome check_d28d182bb973_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_38.context = .yes ∧ e.party check_d28d182bb973_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_38.action = .yes ∧ qualification check_d28d182bb973_38 e = .yes :=
  review_iff check_d28d182bb973_38 e
example : tests check_d28d182bb973_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十九条（节选）　北部湾经济区应当统筹推进土地利用、公共服务、劳动就业、人力资源开发、卫生健康、教育、社会保障等综合配套制度改革，优化营商环境，促进区域内经济社会协调发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2448ebc1a6ee_19 : Rule :=
  ⟨"北部湾经济区", "本分句依上下文确定的适用主体", "", "统筹推进土地利用、公共服务、劳动就业、人力资源开发、卫生健康、教育、社会保障等综合配套制度改革，优化营商环境，促进区域内经济社会协调发展", .duty⟩
theorem rule_2448ebc1a6ee_19 (e : Evidence) :
    review check_2448ebc1a6ee_19 e = outcome check_2448ebc1a6ee_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_19.context = .yes ∧ e.party check_2448ebc1a6ee_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_19.action = .yes ∧ qualification check_2448ebc1a6ee_19 e = .yes :=
  review_iff check_2448ebc1a6ee_19 e
example : tests check_2448ebc1a6ee_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第四条（节选）　对符合社会最低生活保障条件人员、下岗失业人员、大中专毕业生、退役军人以及其他符合规定条件从事个体经营的人员，各级人民政府及其有关行政主管部门应当按规定落实优惠政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7dfbe8463b86_4 : Rule :=
  ⟨"对符合社会最低生活保障条件人员、下岗失业人员、大中专毕业生、退役军人以及其他符合规定条件从事个体经营的人员", "各级人民政府及其有关行政主管部门", "", "按规定落实优惠政策", .duty⟩
theorem rule_7dfbe8463b86_4 (e : Evidence) :
    review check_7dfbe8463b86_4 e = outcome check_7dfbe8463b86_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dfbe8463b86_4.context = .yes ∧ e.party check_7dfbe8463b86_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dfbe8463b86_4.action = .yes ∧ qualification check_7dfbe8463b86_4 e = .yes :=
  review_iff check_7dfbe8463b86_4 e
example : tests check_7dfbe8463b86_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第六条（节选）　营业执照是个体工商户从事经营活动的合法凭证，除市场监督管理部门外，任何单位和个人不得扣缴或者吊销。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7dfbe8463b86_6 : Rule :=
  ⟨"营业执照是个体工商户从事经营活动的合法凭证，除市场监督管理部门外", "任何单位和个人", "", "扣缴或者吊销", .ban⟩
theorem rule_7dfbe8463b86_6 (e : Evidence) :
    review check_7dfbe8463b86_6 e = outcome check_7dfbe8463b86_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dfbe8463b86_6.context = .yes ∧ e.party check_7dfbe8463b86_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dfbe8463b86_6.action = .yes ∧ qualification check_7dfbe8463b86_6 e = .yes :=
  review_iff check_7dfbe8463b86_6 e
example : tests check_7dfbe8463b86_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第五条（节选）　县级以上人民政府应当将中医药事业的发展纳入国民经济和社会发展规划，建立健全中医药管理、服务、产业和保障等体系，将中医药工作纳入政府绩效考核范围，明确承担中医药管理职能的机构，合理配置人员力量，统筹推进中医药事业持续健康发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将中医药事业的发展纳入国民经济和社会发展规划，建立健全中医药管理、服务、产业和保障等体系，将中医药工作纳入政府绩效考核范围，明确承担中医药管理职能的机构，合理配置人员力量，统筹推进中医药事业持续健康发展", .duty⟩
theorem rule_3caa8f7fb4e6_5 (e : Evidence) :
    review check_3caa8f7fb4e6_5 e = outcome check_3caa8f7fb4e6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_5.context = .yes ∧ e.party check_3caa8f7fb4e6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_5.action = .yes ∧ qualification check_3caa8f7fb4e6_5 e = .yes :=
  review_iff check_3caa8f7fb4e6_5 e
example : tests check_3caa8f7fb4e6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第八条（节选）　县级以上人民政府及其中医药主管部门应当建立健全中医药宣传工作机制，加大中医药文化宣传力度，营造珍视、热爱、发展中医药的社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_8 : Rule :=
  ⟨"县级以上人民政府及其中医药主管部门", "县级以上人民政府及其中医药主管部门", "", "建立健全中医药宣传工作机制，加大中医药文化宣传力度，营造珍视、热爱、发展中医药的社会氛围", .duty⟩
theorem rule_3caa8f7fb4e6_8 (e : Evidence) :
    review check_3caa8f7fb4e6_8 e = outcome check_3caa8f7fb4e6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_8.context = .yes ∧ e.party check_3caa8f7fb4e6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_8.action = .yes ∧ qualification check_3caa8f7fb4e6_8 e = .yes :=
  review_iff check_3caa8f7fb4e6_8 e
example : tests check_3caa8f7fb4e6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十条（节选）　县级以上人民政府应当建立健全融预防保健、疾病治疗和康复为一体的中医药服务体系，合理配置中医药服务资源，健全中医药服务网络，提供服务全民和全生命周期的中医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全融预防保健、疾病治疗和康复为一体的中医药服务体系，合理配置中医药服务资源，健全中医药服务网络，提供服务全民和全生命周期的中医药服务", .duty⟩
theorem rule_3caa8f7fb4e6_10 (e : Evidence) :
    review check_3caa8f7fb4e6_10 e = outcome check_3caa8f7fb4e6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_10.context = .yes ∧ e.party check_3caa8f7fb4e6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_10.action = .yes ∧ qualification check_3caa8f7fb4e6_10 e = .yes :=
  review_iff check_3caa8f7fb4e6_10 e
example : tests check_3caa8f7fb4e6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十二条（节选）　政府举办的综合医院、妇幼保健机构和有条件的专科医院应当设置中医药科室和中医床位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_12 : Rule :=
  ⟨"政府举办的综合医院、妇幼保健机构和有条件的专科医院", "本分句依上下文确定的适用主体", "", "设置中医药科室和中医床位", .duty⟩
theorem rule_3caa8f7fb4e6_12 (e : Evidence) :
    review check_3caa8f7fb4e6_12 e = outcome check_3caa8f7fb4e6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_12.context = .yes ∧ e.party check_3caa8f7fb4e6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_12.action = .yes ∧ qualification check_3caa8f7fb4e6_12 e = .yes :=
  review_iff check_3caa8f7fb4e6_12 e
example : tests check_3caa8f7fb4e6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十三条（节选）　举办中医医疗机构应当按照国家有关医疗机构管理的规定办理审批手续，并遵守医疗机构管理的有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_13 : Rule :=
  ⟨"举办中医医疗机构", "举办中医医疗机构", "", "按照国家有关医疗机构管理的规定办理审批手续，并遵守医疗机构管理的有关规定", .duty⟩
theorem rule_3caa8f7fb4e6_13 (e : Evidence) :
    review check_3caa8f7fb4e6_13 e = outcome check_3caa8f7fb4e6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_13.context = .yes ∧ e.party check_3caa8f7fb4e6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_13.action = .yes ∧ qualification check_3caa8f7fb4e6_13 e = .yes :=
  review_iff check_3caa8f7fb4e6_13 e
example : tests check_3caa8f7fb4e6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十五条（节选）　县级以上人民政府应当加强基层医疗卫生机构的中医药专业技术人员配备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强基层医疗卫生机构的中医药专业技术人员配备", .duty⟩
theorem rule_3caa8f7fb4e6_15 (e : Evidence) :
    review check_3caa8f7fb4e6_15 e = outcome check_3caa8f7fb4e6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_15.context = .yes ∧ e.party check_3caa8f7fb4e6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_15.action = .yes ∧ qualification check_3caa8f7fb4e6_15 e = .yes :=
  review_iff check_3caa8f7fb4e6_15 e
example : tests check_3caa8f7fb4e6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十六条（节选）　从事中医医疗活动的人员应当按照国家有关规定，通过中医医师资格考试取得中医医师资格，并进行执业注册。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_16 : Rule :=
  ⟨"从事中医医疗活动的人员", "从事中医医疗活动的人员", "", "按照国家有关规定，通过中医医师资格考试取得中医医师资格，并进行执业注册", .duty⟩
theorem rule_3caa8f7fb4e6_16 (e : Evidence) :
    review check_3caa8f7fb4e6_16 e = outcome check_3caa8f7fb4e6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_16.context = .yes ∧ e.party check_3caa8f7fb4e6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_16.action = .yes ∧ qualification check_3caa8f7fb4e6_16 e = .yes :=
  review_iff check_3caa8f7fb4e6_16 e
example : tests check_3caa8f7fb4e6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十条（节选）　县级以上人民政府应当将中医药服务纳入公共卫生服务体系，将适宜的中医药服务项目纳入基本公共卫生服务项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将中医药服务纳入公共卫生服务体系，将适宜的中医药服务项目纳入基本公共卫生服务项目", .duty⟩
theorem rule_3caa8f7fb4e6_20 (e : Evidence) :
    review check_3caa8f7fb4e6_20 e = outcome check_3caa8f7fb4e6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_20.context = .yes ∧ e.party check_3caa8f7fb4e6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_20.action = .yes ∧ qualification check_3caa8f7fb4e6_20 e = .yes :=
  review_iff check_3caa8f7fb4e6_20 e
example : tests check_3caa8f7fb4e6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十三条（节选）　县级以上人民政府应当编制并组织实施中药材种植养殖产业规划，结合当地地域优势，将中药材产业发展纳入当地特色产业规划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "编制并组织实施中药材种植养殖产业规划，结合当地地域优势，将中药材产业发展纳入当地特色产业规划", .duty⟩
theorem rule_3caa8f7fb4e6_23 (e : Evidence) :
    review check_3caa8f7fb4e6_23 e = outcome check_3caa8f7fb4e6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_23.context = .yes ∧ e.party check_3caa8f7fb4e6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_23.action = .yes ∧ qualification check_3caa8f7fb4e6_23 e = .yes :=
  review_iff check_3caa8f7fb4e6_23 e
example : tests check_3caa8f7fb4e6_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十五条（节选）　自治区人民政府有关部门应当编制广西道地中药材目录，支持桂产道地中药材的品种选育、基地建设、产品开发和宣传推广，提升桂产道地中药材的产品品质、功能疗效和品牌市场认可度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_25 : Rule :=
  ⟨"自治区人民政府有关部门", "自治区人民政府有关部门", "", "编制广西道地中药材目录，支持桂产道地中药材的品种选育、基地建设、产品开发和宣传推广，提升桂产道地中药材的产品品质、功能疗效和品牌市场认可度", .duty⟩
theorem rule_3caa8f7fb4e6_25 (e : Evidence) :
    review check_3caa8f7fb4e6_25 e = outcome check_3caa8f7fb4e6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_25.context = .yes ∧ e.party check_3caa8f7fb4e6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_25.action = .yes ∧ qualification check_3caa8f7fb4e6_25 e = .yes :=
  review_iff check_3caa8f7fb4e6_25 e
example : tests check_3caa8f7fb4e6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十六条（节选）　中药材的采集、贮存和初加工应当符合国家和自治区有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_26 : Rule :=
  ⟨"中药材的采集、贮存和初加工", "本分句依上下文确定的适用主体", "", "符合国家和自治区有关技术规范、标准和管理规定", .duty⟩
theorem rule_3caa8f7fb4e6_26 (e : Evidence) :
    review check_3caa8f7fb4e6_26 e = outcome check_3caa8f7fb4e6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_26.context = .yes ∧ e.party check_3caa8f7fb4e6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_26.action = .yes ∧ qualification check_3caa8f7fb4e6_26 e = .yes :=
  review_iff check_3caa8f7fb4e6_26 e
example : tests check_3caa8f7fb4e6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十七条（节选）　自治区人民政府有关部门应当采取措施发展中药材现代流通体系，支持中药材指定进口口岸建设,支持玉林中药材专业市场等具有区域特色的国际中药材交易市场、中药材专业市场建设；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_27 : Rule :=
  ⟨"自治区人民政府有关部门", "自治区人民政府有关部门", "", "采取措施发展中药材现代流通体系，支持中药材指定进口口岸建设,支持玉林中药材专业市场等具有区域特色的国际中药材交易市场、中药材专业市场建设", .duty⟩
theorem rule_3caa8f7fb4e6_27 (e : Evidence) :
    review check_3caa8f7fb4e6_27 e = outcome check_3caa8f7fb4e6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_27.context = .yes ∧ e.party check_3caa8f7fb4e6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_27.action = .yes ∧ qualification check_3caa8f7fb4e6_27 e = .yes :=
  review_iff check_3caa8f7fb4e6_27 e
example : tests check_3caa8f7fb4e6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十八条（节选）　县级以上人民政府应当加大科技创新投入，开发与利用具有资源优势、疗效确切、原创性强的中药。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加大科技创新投入，开发与利用具有资源优势、疗效确切、原创性强的中药", .duty⟩
theorem rule_3caa8f7fb4e6_28 (e : Evidence) :
    review check_3caa8f7fb4e6_28 e = outcome check_3caa8f7fb4e6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_28.context = .yes ∧ e.party check_3caa8f7fb4e6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_28.action = .yes ∧ qualification check_3caa8f7fb4e6_28 e = .yes :=
  review_iff check_3caa8f7fb4e6_28 e
example : tests check_3caa8f7fb4e6_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十九条（节选）　医疗机构提供或者委托其他有关单位提供中药饮片代煎、配送服务的，应当加强对代煎、配送服务的监督管理，并对代煎中药的质量负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_29 : Rule :=
  ⟨"医疗机构提供或者委托其他有关单位提供中药饮片代煎、配送服务的，", "本分句依上下文确定的适用主体", "", "加强对代煎、配送服务的监督管理，并对代煎中药的质量负责", .duty⟩
theorem rule_3caa8f7fb4e6_29 (e : Evidence) :
    review check_3caa8f7fb4e6_29 e = outcome check_3caa8f7fb4e6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_29.context = .yes ∧ e.party check_3caa8f7fb4e6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_29.action = .yes ∧ qualification check_3caa8f7fb4e6_29 e = .yes :=
  review_iff check_3caa8f7fb4e6_29 e
example : tests check_3caa8f7fb4e6_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十二条（节选）　县级以上人民政府有关部门应当推动中医药与养老服务融合发展，支持中医医疗机构拓展老年预防保健、疾病诊疗、护理、康复、临终关怀等养老服务，支持养老机构设立中医诊疗服务站点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_32 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "推动中医药与养老服务融合发展，支持中医医疗机构拓展老年预防保健、疾病诊疗、护理、康复、临终关怀等养老服务，支持养老机构设立中医诊疗服务站点", .duty⟩
theorem rule_3caa8f7fb4e6_32 (e : Evidence) :
    review check_3caa8f7fb4e6_32 e = outcome check_3caa8f7fb4e6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_32.context = .yes ∧ e.party check_3caa8f7fb4e6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_32.action = .yes ∧ qualification check_3caa8f7fb4e6_32 e = .yes :=
  review_iff check_3caa8f7fb4e6_32 e
example : tests check_3caa8f7fb4e6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十三条（节选）　县级以上人民政府应当推动中医药与文化旅游产业有机融合，利用当地中医药资源优势，发展中医药养生、休闲等特色健康产业，建设中医药健康旅游示范基地，推动和促进中医药文化传播。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "推动中医药与文化旅游产业有机融合，利用当地中医药资源优势，发展中医药养生、休闲等特色健康产业，建设中医药健康旅游示范基地，推动和促进中医药文化传播", .duty⟩
theorem rule_3caa8f7fb4e6_33 (e : Evidence) :
    review check_3caa8f7fb4e6_33 e = outcome check_3caa8f7fb4e6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_33.context = .yes ∧ e.party check_3caa8f7fb4e6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_33.action = .yes ∧ qualification check_3caa8f7fb4e6_33 e = .yes :=
  review_iff check_3caa8f7fb4e6_33 e
example : tests check_3caa8f7fb4e6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十四条（节选）　自治区人民政府应当根据社会需求和中医药事业发展需要，建立健全规模适宜、学科专业布局和层次结构合理的中医药教育体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_34 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "根据社会需求和中医药事业发展需要，建立健全规模适宜、学科专业布局和层次结构合理的中医药教育体系", .duty⟩
theorem rule_3caa8f7fb4e6_34 (e : Evidence) :
    review check_3caa8f7fb4e6_34 e = outcome check_3caa8f7fb4e6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_34.context = .yes ∧ e.party check_3caa8f7fb4e6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_34.action = .yes ∧ qualification check_3caa8f7fb4e6_34 e = .yes :=
  review_iff check_3caa8f7fb4e6_34 e
example : tests check_3caa8f7fb4e6_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十六条（节选）　县级以上人民政府应当加强对基层医务人员中医药知识和技能的培训，支持中医药院校毕业生和有中医药服务资质的执业医师和药师到基层医疗卫生机构从事中医药工作，并在薪酬津贴、职称评定、职业发展、教育培训和表彰奖励等方面实行优惠待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_36 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对基层医务人员中医药知识和技能的培训，支持中医药院校毕业生和有中医药服务资质的执业医师和药师到基层医疗卫生机构从事中医药工作，并在薪酬津贴、职称评定、职业发展、教育培训和表彰奖励等方面实行优惠待遇", .duty⟩
theorem rule_3caa8f7fb4e6_36 (e : Evidence) :
    review check_3caa8f7fb4e6_36 e = outcome check_3caa8f7fb4e6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_36.context = .yes ∧ e.party check_3caa8f7fb4e6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_36.action = .yes ∧ qualification check_3caa8f7fb4e6_36 e = .yes :=
  review_iff check_3caa8f7fb4e6_36 e
example : tests check_3caa8f7fb4e6_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十七条（节选）　以壮族、瑶族等少数民族为主的少数民族聚居区中医医院应当加强少数民族医学学科建设，发展少数民族医特色专科。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_37 : Rule :=
  ⟨"以壮族、瑶族等少数民族为主的少数民族聚居区中医医院", "本分句依上下文确定的适用主体", "", "加强少数民族医学学科建设，发展少数民族医特色专科", .duty⟩
theorem rule_3caa8f7fb4e6_37 (e : Evidence) :
    review check_3caa8f7fb4e6_37 e = outcome check_3caa8f7fb4e6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_37.context = .yes ∧ e.party check_3caa8f7fb4e6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_37.action = .yes ∧ qualification check_3caa8f7fb4e6_37 e = .yes :=
  review_iff check_3caa8f7fb4e6_37 e
example : tests check_3caa8f7fb4e6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十八条（节选）　自治区和设区的市人民政府应当将中医药科研纳入科学技术发展规划，制定中医药科学研究和技术开发计划，加大中医药科学技术投入，支持开展中医药科学研究，健全完善符合中医药特点的科学技术创新体系，促进中医药理论和技术方法的传承创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_38 : Rule :=
  ⟨"自治区和设区的市人民政府", "自治区和设区的市人民政府", "", "将中医药科研纳入科学技术发展规划，制定中医药科学研究和技术开发计划，加大中医药科学技术投入，支持开展中医药科学研究，健全完善符合中医药特点的科学技术创新体系，促进中医药理论和技术方法的传承创新", .duty⟩
theorem rule_3caa8f7fb4e6_38 (e : Evidence) :
    review check_3caa8f7fb4e6_38 e = outcome check_3caa8f7fb4e6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_38.context = .yes ∧ e.party check_3caa8f7fb4e6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_38.action = .yes ∧ qualification check_3caa8f7fb4e6_38 e = .yes :=
  review_iff check_3caa8f7fb4e6_38 e
example : tests check_3caa8f7fb4e6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十条（节选）　县级以上人民政府应当组织收集、整理、研究、利用中医药文献、古代经典名方、验方、秘方、传统诊疗方法和传统制药、鉴定、炮制工艺技术以及老药工经验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_40 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织收集、整理、研究、利用中医药文献、古代经典名方、验方、秘方、传统诊疗方法和传统制药、鉴定、炮制工艺技术以及老药工经验", .duty⟩
theorem rule_3caa8f7fb4e6_40 (e : Evidence) :
    review check_3caa8f7fb4e6_40 e = outcome check_3caa8f7fb4e6_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_40.context = .yes ∧ e.party check_3caa8f7fb4e6_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_40.action = .yes ∧ qualification check_3caa8f7fb4e6_40 e = .yes :=
  review_iff check_3caa8f7fb4e6_40 e
example : tests check_3caa8f7fb4e6_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十一条（节选）　县级以上人民政府应当将中医药文化建设纳入文化发展规划，支持中医药文化宣传教育基地建设，普及中医药文化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将中医药文化建设纳入文化发展规划，支持中医药文化宣传教育基地建设，普及中医药文化", .duty⟩
theorem rule_3caa8f7fb4e6_41 (e : Evidence) :
    review check_3caa8f7fb4e6_41 e = outcome check_3caa8f7fb4e6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_41.context = .yes ∧ e.party check_3caa8f7fb4e6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_41.action = .yes ∧ qualification check_3caa8f7fb4e6_41 e = .yes :=
  review_iff check_3caa8f7fb4e6_41 e
example : tests check_3caa8f7fb4e6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十二条（节选）　县级以上人民政府有关部门应当规范中医药文化宣传和知识普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_42 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "规范中医药文化宣传和知识普及活动", .duty⟩
theorem rule_3caa8f7fb4e6_42 (e : Evidence) :
    review check_3caa8f7fb4e6_42 e = outcome check_3caa8f7fb4e6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_42.context = .yes ∧ e.party check_3caa8f7fb4e6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_42.action = .yes ∧ qualification check_3caa8f7fb4e6_42 e = .yes :=
  review_iff check_3caa8f7fb4e6_42 e
example : tests check_3caa8f7fb4e6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十四条（节选）　县级以上人民政府应当加大中医药事业经费投入，将中医药事业发展经费纳入本级预算，统筹安排用于支持中医药医疗、教育、人才培养、科技创新和科技成果产业化等重点项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_44 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加大中医药事业经费投入，将中医药事业发展经费纳入本级预算，统筹安排用于支持中医药医疗、教育、人才培养、科技创新和科技成果产业化等重点项目", .duty⟩
theorem rule_3caa8f7fb4e6_44 (e : Evidence) :
    review check_3caa8f7fb4e6_44 e = outcome check_3caa8f7fb4e6_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_44.context = .yes ∧ e.party check_3caa8f7fb4e6_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_44.action = .yes ∧ qualification check_3caa8f7fb4e6_44 e = .yes :=
  review_iff check_3caa8f7fb4e6_44 e
example : tests check_3caa8f7fb4e6_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十五条（节选）　县级以上人民政府医疗保障、人力资源社会保障部门应当按照国家有关规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构或者工伤保险协议医疗机构范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_45 : Rule :=
  ⟨"县级以上人民政府医疗保障、人力资源社会保障部门", "县级以上人民政府医疗保障、人力资源社会保障部门", "", "按照国家有关规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构或者工伤保险协议医疗机构范围", .duty⟩
theorem rule_3caa8f7fb4e6_45 (e : Evidence) :
    review check_3caa8f7fb4e6_45 e = outcome check_3caa8f7fb4e6_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_45.context = .yes ∧ e.party check_3caa8f7fb4e6_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_45.action = .yes ∧ qualification check_3caa8f7fb4e6_45 e = .yes :=
  review_iff check_3caa8f7fb4e6_45 e
example : tests check_3caa8f7fb4e6_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当支持建设中医药数据中心，运用物联网、大数据技术，建立中药材、中药饮片、中成药追溯体系，实现对中药种子选取、种植环境、消费使用等全流程监管以及中药疗效的跟踪研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "支持建设中医药数据中心，运用物联网、大数据技术，建立中药材、中药饮片、中成药追溯体系，实现对中药种子选取、种植环境、消费使用等全流程监管以及中药疗效的跟踪研究", .duty⟩
theorem rule_3caa8f7fb4e6_46 (e : Evidence) :
    review check_3caa8f7fb4e6_46 e = outcome check_3caa8f7fb4e6_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_46.context = .yes ∧ e.party check_3caa8f7fb4e6_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_46.action = .yes ∧ qualification check_3caa8f7fb4e6_46 e = .yes :=
  review_iff check_3caa8f7fb4e6_46 e
example : tests check_3caa8f7fb4e6_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第五十条（节选）　县级以上人民政府市场监督管理部门应当会同有关部门加强对中医药养生保健服务的监督管理，依法查处假借中医名义的虚假宣传和欺诈行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3caa8f7fb4e6_50 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "", "会同有关部门加强对中医药养生保健服务的监督管理，依法查处假借中医名义的虚假宣传和欺诈行为", .duty⟩
theorem rule_3caa8f7fb4e6_50 (e : Evidence) :
    review check_3caa8f7fb4e6_50 e = outcome check_3caa8f7fb4e6_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_50.context = .yes ∧ e.party check_3caa8f7fb4e6_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_50.action = .yes ∧ qualification check_3caa8f7fb4e6_50 e = .yes :=
  review_iff check_3caa8f7fb4e6_50 e
example : tests check_3caa8f7fb4e6_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十二条（节选）　县级以上人民政府应当落实关爱激励政策和容错纠错机制，统筹县乡工作人员待遇标准，保障乡镇在编在岗公务员、事业编制人员年均工资收入高于县直机关同职级人员水平，鼓励改革创新、担当实干，建设懂农业、爱农村、爱农民的农业农村工作干部队伍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0abd633ae6c7_32 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "落实关爱激励政策和容错纠错机制，统筹县乡工作人员待遇标准，保障乡镇在编在岗公务员、事业编制人员年均工资收入高于县直机关同职级人员水平，鼓励改革创新、担当实干，建设懂农业、爱农村、爱农民的农业农村工作干部队伍", .duty⟩
theorem rule_0abd633ae6c7_32 (e : Evidence) :
    review check_0abd633ae6c7_32 e = outcome check_0abd633ae6c7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abd633ae6c7_32.context = .yes ∧ e.party check_0abd633ae6c7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abd633ae6c7_32.action = .yes ∧ qualification check_0abd633ae6c7_32 e = .yes :=
  review_iff check_0abd633ae6c7_32 e
example : tests check_0abd633ae6c7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十四条（节选）　县级以上人民政府应当加强乡村医疗卫生服务体系建设，加大对基层医疗卫生事业的投入，加强县级医疗卫生机构、乡镇卫生院、社区卫生服务机构和村卫生室标准化、信息化建设，建立支持县域医疗共同体、乡村一体化和分级诊疗制度的长效运行机制，提升基层医疗卫生服务能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0abd633ae6c7_64 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强乡村医疗卫生服务体系建设，加大对基层医疗卫生事业的投入，加强县级医疗卫生机构、乡镇卫生院、社区卫生服务机构和村卫生室标准化、信息化建设，建立支持县域医疗共同体、乡村一体化和分级诊疗制度的长效运行机制，提升基层医疗卫生服务能力", .duty⟩
theorem rule_0abd633ae6c7_64 (e : Evidence) :
    review check_0abd633ae6c7_64 e = outcome check_0abd633ae6c7_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abd633ae6c7_64.context = .yes ∧ e.party check_0abd633ae6c7_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abd633ae6c7_64.action = .yes ∧ qualification check_0abd633ae6c7_64 e = .yes :=
  review_iff check_0abd633ae6c7_64 e
example : tests check_0abd633ae6c7_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第二十条（节选）　乡村集贸市场、公共活动场所、畜禽养殖场、养殖小区、废旧物品收购摊点、旅游景点、商店、餐馆等场所的经营管理者，应当落实人员负责环境卫生保洁工作，完善和落实防范、灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的制度和措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72bb4eca39cd_20 : Rule :=
  ⟨"乡村集贸市场、公共活动场所、畜禽养殖场、养殖小区、废旧物品收购摊点、旅游景点、商店、餐馆等场所的经营管理者，", "本分句依上下文确定的适用主体", "", "落实人员负责环境卫生保洁工作，完善和落实防范、灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的制度和措施", .duty⟩
theorem rule_72bb4eca39cd_20 (e : Evidence) :
    review check_72bb4eca39cd_20 e = outcome check_72bb4eca39cd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_72bb4eca39cd_20.context = .yes ∧ e.party check_72bb4eca39cd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72bb4eca39cd_20.action = .yes ∧ qualification check_72bb4eca39cd_20 e = .yes :=
  review_iff check_72bb4eca39cd_20 e
example : tests check_72bb4eca39cd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第七条（节选）　产品质量监督检查应当以可能危及人体健康和人身、财产安全的产品，影响国计民生的重要工业产品，消费者和有关组织反映有质量问题的产品，以及用于评价产品质量指数的代表性产品为重点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b689571f0aea_7 : Rule :=
  ⟨"产品质量监督检查", "本分句依上下文确定的适用主体", "", "以可能危及人体健康和人身、财产安全的产品，影响国计民生的重要工业产品，消费者和有关组织反映有质量问题的产品，以及用于评价产品质量指数的代表性产品为重点", .duty⟩
theorem rule_b689571f0aea_7 (e : Evidence) :
    review check_b689571f0aea_7 e = outcome check_b689571f0aea_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_7.context = .yes ∧ e.party check_b689571f0aea_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_7.action = .yes ∧ qualification check_b689571f0aea_7 e = .yes :=
  review_iff check_b689571f0aea_7 e
example : tests check_b689571f0aea_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第九条（节选）　经国家和自治区市场监督管理部门或者其授权的部门考核合格的检验机构，可以承担产品质量检验工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b689571f0aea_9 : Rule :=
  ⟨"经国家和自治区市场监督管理部门或者其授权的部门考核合格的检验机构，", "本分句依上下文确定的适用主体", "", "承担产品质量检验工作", .choice⟩
theorem rule_b689571f0aea_9 (e : Evidence) :
    review check_b689571f0aea_9 e = outcome check_b689571f0aea_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_9.context = .yes ∧ e.party check_b689571f0aea_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_9.action = .yes ∧ qualification check_b689571f0aea_9 e = .yes :=
  review_iff check_b689571f0aea_9 e
example : tests check_b689571f0aea_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十三条（节选）　市场监督管理部门和其他部门组织的监督抽查不得向被抽查人收费，所需检验费用由同级财政在部门预算中统筹安排。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b689571f0aea_13 : Rule :=
  ⟨"市场监督管理部门和其他部门组织的监督抽查", "本分句依上下文确定的适用主体", "", "向被抽查人收费，所需检验费用由同级财政在部门预算中统筹安排", .ban⟩
theorem rule_b689571f0aea_13 (e : Evidence) :
    review check_b689571f0aea_13 e = outcome check_b689571f0aea_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_13.context = .yes ∧ e.party check_b689571f0aea_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_13.action = .yes ∧ qualification check_b689571f0aea_13 e = .yes :=
  review_iff check_b689571f0aea_13 e
example : tests check_b689571f0aea_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十四条（节选）　市场监督管理部门执法人员在实施监督检查时，应当为被检查人保守技术秘密和商业秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b689571f0aea_14 : Rule :=
  ⟨"市场监督管理部门执法人员在实施监督检查时，", "本分句依上下文确定的适用主体", "", "为被检查人保守技术秘密和商业秘密", .duty⟩
theorem rule_b689571f0aea_14 (e : Evidence) :
    review check_b689571f0aea_14 e = outcome check_b689571f0aea_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_14.context = .yes ∧ e.party check_b689571f0aea_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_14.action = .yes ∧ qualification check_b689571f0aea_14 e = .yes :=
  review_iff check_b689571f0aea_14 e
example : tests check_b689571f0aea_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十二条（节选）　销售者应当根据产品的特点以及产品包装上的警示标志或者中文警示说明，采取必要措施，保持产品质量，依法对销售的产品承担质量责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b689571f0aea_22 : Rule :=
  ⟨"销售者", "本分句依上下文确定的适用主体", "", "根据产品的特点以及产品包装上的警示标志或者中文警示说明，采取必要措施，保持产品质量，依法对销售的产品承担质量责任", .duty⟩
theorem rule_b689571f0aea_22 (e : Evidence) :
    review check_b689571f0aea_22 e = outcome check_b689571f0aea_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_22.context = .yes ∧ e.party check_b689571f0aea_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_22.action = .yes ∧ qualification check_b689571f0aea_22 e = .yes :=
  review_iff check_b689571f0aea_22 e
example : tests check_b689571f0aea_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十六条（节选）　承办单位应当按照应公开尽公开的原则，利用本单位门户网站等平台，主动公开涉及公共利益、公众权益、社会关切以及需要社会广泛知晓的代表建议、批评和意见的答复内容，并公开本单位办理代表建议、批评和意见的总体工作情况以及吸收采纳代表建议、批评和意见的情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0dc394c97bb9_36 : Rule :=
  ⟨"承办单位", "承办单位", "", "按照应公开尽公开的原则，利用本单位门户网站等平台，主动公开涉及公共利益、公众权益、社会关切以及需要社会广泛知晓的代表建议、批评和意见的答复内容，并公开本单位办理代表建议、批评和意见的总体工作情况以及吸收采纳代表建议、批评和意见的情况", .duty⟩
theorem rule_0dc394c97bb9_36 (e : Evidence) :
    review check_0dc394c97bb9_36 e = outcome check_0dc394c97bb9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_36.context = .yes ∧ e.party check_0dc394c97bb9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_36.action = .yes ∧ qualification check_0dc394c97bb9_36 e = .yes :=
  review_iff check_0dc394c97bb9_36 e
example : tests check_0dc394c97bb9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十七条（节选）　协商代表应当保守在工资集体协商过程中知悉的企业商业秘密，维护企业正常的生产经营秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_666f3d3ea3ae_17 : Rule :=
  ⟨"协商代表", "协商代表", "", "保守在工资集体协商过程中知悉的企业商业秘密，维护企业正常的生产经营秩序", .duty⟩
theorem rule_666f3d3ea3ae_17 (e : Evidence) :
    review check_666f3d3ea3ae_17 e = outcome check_666f3d3ea3ae_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_17.context = .yes ∧ e.party check_666f3d3ea3ae_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_17.action = .yes ∧ qualification check_666f3d3ea3ae_17 e = .yes :=
  review_iff check_666f3d3ea3ae_17 e
example : tests check_666f3d3ea3ae_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十条（节选）　工资集体合同中约定的工资标准不得低于自治区人民政府规定的当地最低工资标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_666f3d3ea3ae_20 : Rule :=
  ⟨"工资集体合同中约定的工资标准", "工资集体合同中约定的工资标准", "", "低于自治区人民政府规定的当地最低工资标准", .ban⟩
theorem rule_666f3d3ea3ae_20 (e : Evidence) :
    review check_666f3d3ea3ae_20 e = outcome check_666f3d3ea3ae_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_20.context = .yes ∧ e.party check_666f3d3ea3ae_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_20.action = .yes ∧ qualification check_666f3d3ea3ae_20 e = .yes :=
  review_iff check_666f3d3ea3ae_20 e
example : tests check_666f3d3ea3ae_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第五条（节选）　县级以上人民政府体育、市场监督管理、税务、公安、卫生健康、价格等有关行政部门，应当按照各自的职责做好体育市场的监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97341722720b_5 : Rule :=
  ⟨"县级以上人民政府体育、市场监督管理、税务、公安、卫生健康、价格等有关行政部门，", "本分句依上下文确定的适用主体", "", "按照各自的职责做好体育市场的监督管理工作", .duty⟩
theorem rule_97341722720b_5 (e : Evidence) :
    review check_97341722720b_5 e = outcome check_97341722720b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_5.context = .yes ∧ e.party check_97341722720b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_5.action = .yes ∧ qualification check_97341722720b_5 e = .yes :=
  review_iff check_97341722720b_5 e
example : tests check_97341722720b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第六条（节选）　县级以上人民政府体育行政部门应当结合本行政区域的实际情况研究制定体育市场发展规划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97341722720b_6 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "县级以上人民政府体育行政部门", "", "结合本行政区域的实际情况研究制定体育市场发展规划", .duty⟩
theorem rule_97341722720b_6 (e : Evidence) :
    review check_97341722720b_6 e = outcome check_97341722720b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_6.context = .yes ∧ e.party check_97341722720b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_6.action = .yes ∧ qualification check_97341722720b_6 e = .yes :=
  review_iff check_97341722720b_6 e
example : tests check_97341722720b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第九条（节选）　从事高危险性体育经营活动的，应当取得县级以上人民政府体育行政部门的许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97341722720b_9 : Rule :=
  ⟨"从事高危险性体育经营活动的，", "本分句依上下文确定的适用主体", "", "取得县级以上人民政府体育行政部门的许可", .duty⟩
theorem rule_97341722720b_9 (e : Evidence) :
    review check_97341722720b_9 e = outcome check_97341722720b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_9.context = .yes ∧ e.party check_97341722720b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_9.action = .yes ∧ qualification check_97341722720b_9 e = .yes :=
  review_iff check_97341722720b_9 e
example : tests check_97341722720b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十二条（节选）　经营者应当加强对从业人员的管理，保证服务质量，并自觉接受体育、市场监督管理、税务、公安、卫生健康和价格等有关行政部门和消费者的监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97341722720b_12 : Rule :=
  ⟨"经营者", "经营者", "", "加强对从业人员的管理，保证服务质量，并自觉接受体育、市场监督管理、税务、公安、卫生健康和价格等有关行政部门和消费者的监督", .duty⟩
theorem rule_97341722720b_12 (e : Evidence) :
    review check_97341722720b_12 e = outcome check_97341722720b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_12.context = .yes ∧ e.party check_97341722720b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_12.action = .yes ∧ qualification check_97341722720b_12 e = .yes :=
  review_iff check_97341722720b_12 e
example : tests check_97341722720b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四条（节选）　县级以上人民政府应当加强对本行政区域内警务辅助人员管理工作的领导，研究解决警务辅助人员管理工作中的重大问题，将警务辅助人员队伍建设纳入国民经济和社会发展相关专项规划，科学配置并严格控制警务辅助人员规模，警务辅助人员的工资福利、装备配置、教育培训以及日常管理等所需经费列入本级预算予以保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对本行政区域内警务辅助人员管理工作的领导，研究解决警务辅助人员管理工作中的重大问题，将警务辅助人员队伍建设纳入国民经济和社会发展相关专项规划，科学配置并严格控制警务辅助人员规模，警务辅助人员的工资福利、装备配置、教育培训以及日常管理等所需经费列入本级预算予以保障", .duty⟩
theorem rule_0725ff15442c_4 (e : Evidence) :
    review check_0725ff15442c_4 e = outcome check_0725ff15442c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_4.context = .yes ∧ e.party check_0725ff15442c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_4.action = .yes ∧ qualification check_0725ff15442c_4 e = .yes :=
  review_iff check_0725ff15442c_4 e
example : tests check_0725ff15442c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第七条（节选）　县级以上人民政府公安机关应当会同机构编制、财政、人力资源社会保障等部门，在公安机关警务辅助人员用人额度管理办法规定的限额内，确定本级警务辅助人员用人额度，报本级人民政府批准后实施，并报上一级人民政府公安机关备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_7 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "会同机构编制、财政、人力资源社会保障等部门，在公安机关警务辅助人员用人额度管理办法规定的限额内，确定本级警务辅助人员用人额度，报本级人民政府批准后实施，并报上一级人民政府公安机关备案", .duty⟩
theorem rule_0725ff15442c_7 (e : Evidence) :
    review check_0725ff15442c_7 e = outcome check_0725ff15442c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_7.context = .yes ∧ e.party check_0725ff15442c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_7.action = .yes ∧ qualification check_0725ff15442c_7 e = .yes :=
  review_iff check_0725ff15442c_7 e
example : tests check_0725ff15442c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第八条（节选）　警务辅助人员协助人民警察依法履行职责的行为受法律保护，公民、法人和其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_8 : Rule :=
  ⟨"警务辅助人员协助人民警察依法履行职责的行为受法律保护", "公民、法人和其他组织", "", "支持和配合", .duty⟩
theorem rule_0725ff15442c_8 (e : Evidence) :
    review check_0725ff15442c_8 e = outcome check_0725ff15442c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_8.context = .yes ∧ e.party check_0725ff15442c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_8.action = .yes ∧ qualification check_0725ff15442c_8 e = .yes :=
  review_iff check_0725ff15442c_8 e
example : tests check_0725ff15442c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十五条（节选）　公安机关各警种、单位和基层所队不得自行组织警务辅助人员招聘工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_15 : Rule :=
  ⟨"公安机关各警种、单位和基层所队", "本分句依上下文确定的适用主体", "", "自行组织警务辅助人员招聘工作", .ban⟩
theorem rule_0725ff15442c_15 (e : Evidence) :
    review check_0725ff15442c_15 e = outcome check_0725ff15442c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_15.context = .yes ∧ e.party check_0725ff15442c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_15.action = .yes ∧ qualification check_0725ff15442c_15 e = .yes :=
  review_iff check_0725ff15442c_15 e
example : tests check_0725ff15442c_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十一条（节选）　新招聘的警务辅助人员上岗前，公安机关应当参照人民警察宣誓规定组织其宣誓。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_21 : Rule :=
  ⟨"新招聘的警务辅助人员上岗前", "公安机关", "", "参照人民警察宣誓规定组织其宣誓", .duty⟩
theorem rule_0725ff15442c_21 (e : Evidence) :
    review check_0725ff15442c_21 e = outcome check_0725ff15442c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_21.context = .yes ∧ e.party check_0725ff15442c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_21.action = .yes ∧ qualification check_0725ff15442c_21 e = .yes :=
  review_iff check_0725ff15442c_21 e
example : tests check_0725ff15442c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十二条（节选）　县级以上人民政府公安机关应当明确专门管理机构，建立健全警务辅助人员监督管理制度，落实监督管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_22 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "明确专门管理机构，建立健全警务辅助人员监督管理制度，落实监督管理责任", .duty⟩
theorem rule_0725ff15442c_22 (e : Evidence) :
    review check_0725ff15442c_22 e = outcome check_0725ff15442c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_22.context = .yes ∧ e.party check_0725ff15442c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_22.action = .yes ∧ qualification check_0725ff15442c_22 e = .yes :=
  review_iff check_0725ff15442c_22 e
example : tests check_0725ff15442c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十五条（节选）　县级以上人民政府公安机关应当对警务辅助人员的思想政治素质、履职能力、工作实绩、纪律作风、廉洁自律、教育培训等情况进行考核，考核结果作为层级升降、奖惩、续签或者解除劳动合同的主要依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_25 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "对警务辅助人员的思想政治素质、履职能力、工作实绩、纪律作风、廉洁自律、教育培训等情况进行考核，考核结果作为层级升降、奖惩、续签或者解除劳动合同的主要依据", .duty⟩
theorem rule_0725ff15442c_25 (e : Evidence) :
    review check_0725ff15442c_25 e = outcome check_0725ff15442c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_25.context = .yes ∧ e.party check_0725ff15442c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_25.action = .yes ∧ qualification check_0725ff15442c_25 e = .yes :=
  review_iff check_0725ff15442c_25 e
example : tests check_0725ff15442c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十八条（节选）　县级以上人民政府公安机关应当建立健全警务辅助人员管理责任机制，落实带辅人民警察对警务辅助人员的监督管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_28 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "建立健全警务辅助人员管理责任机制，落实带辅人民警察对警务辅助人员的监督管理责任", .duty⟩
theorem rule_0725ff15442c_28 (e : Evidence) :
    review check_0725ff15442c_28 e = outcome check_0725ff15442c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_28.context = .yes ∧ e.party check_0725ff15442c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_28.action = .yes ∧ qualification check_0725ff15442c_28 e = .yes :=
  review_iff check_0725ff15442c_28 e
example : tests check_0725ff15442c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十九条（节选）　经公安机关批准，警务辅助人员履行职责期间可以驾驶警用车辆、船艇等交通工具。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_29 : Rule :=
  ⟨"经公安机关批准，警务辅助人员履行职责期间", "本分句依上下文确定的适用主体", "", "驾驶警用车辆、船艇等交通工具", .choice⟩
theorem rule_0725ff15442c_29 (e : Evidence) :
    review check_0725ff15442c_29 e = outcome check_0725ff15442c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_29.context = .yes ∧ e.party check_0725ff15442c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_29.action = .yes ∧ qualification check_0725ff15442c_29 e = .yes :=
  review_iff check_0725ff15442c_29 e
example : tests check_0725ff15442c_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十条（节选）　警务辅助人员协助人民警察开展与执法有关的辅助性工作时，应当佩戴执法记录仪全程录音录像，并按照国家有关规定存贮备查和执法公示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_30 : Rule :=
  ⟨"警务辅助人员协助人民警察开展与执法有关的辅助性工作时，", "本分句依上下文确定的适用主体", "", "佩戴执法记录仪全程录音录像，并按照国家有关规定存贮备查和执法公示", .duty⟩
theorem rule_0725ff15442c_30 (e : Evidence) :
    review check_0725ff15442c_30 e = outcome check_0725ff15442c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_30.context = .yes ∧ e.party check_0725ff15442c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_30.action = .yes ∧ qualification check_0725ff15442c_30 e = .yes :=
  review_iff check_0725ff15442c_30 e
example : tests check_0725ff15442c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十五条（节选）　县级以上人民政府应当在经费预算范围内，参照当地上年度在岗职工平均工资标准，合理确定警务辅助人员工资水平，并根据当地经济社会发展情况和财政状况，建立动态调整机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_35 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "在经费预算范围内，参照当地上年度在岗职工平均工资标准，合理确定警务辅助人员工资水平，并根据当地经济社会发展情况和财政状况，建立动态调整机制", .duty⟩
theorem rule_0725ff15442c_35 (e : Evidence) :
    review check_0725ff15442c_35 e = outcome check_0725ff15442c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_35.context = .yes ∧ e.party check_0725ff15442c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_35.action = .yes ∧ qualification check_0725ff15442c_35 e = .yes :=
  review_iff check_0725ff15442c_35 e
example : tests check_0725ff15442c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十六条（节选）　公安机关应当依法为警务辅助人员缴纳企业职工基本养老、基本医疗（含生育）、失业、工伤等社会保险费，缴存住房公积金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0725ff15442c_36 : Rule :=
  ⟨"公安机关", "公安机关", "依法", "为警务辅助人员缴纳企业职工基本养老、基本医疗（含生育）、失业、工伤等社会保险费，缴存住房公积金", .duty⟩
theorem rule_0725ff15442c_36 (e : Evidence) :
    review check_0725ff15442c_36 e = outcome check_0725ff15442c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_36.context = .yes ∧ e.party check_0725ff15442c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_36.action = .yes ∧ qualification check_0725ff15442c_36 e = .yes :=
  review_iff check_0725ff15442c_36 e
example : tests check_0725ff15442c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十一条（节选）　六堡茶产区人民政府茶产业发展主管部门应当加强对茶树种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用适合提高鲜叶品质的生物农药和有机肥等绿色农业投入品，保障六堡茶质量安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8100787380ef_11 : Rule :=
  ⟨"六堡茶产区人民政府茶产业发展主管部门", "六堡茶产区人民政府茶产业发展主管部门", "", "加强对茶树种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用适合提高鲜叶品质的生物农药和有机肥等绿色农业投入品，保障六堡茶质量安全", .duty⟩
theorem rule_8100787380ef_11 (e : Evidence) :
    review check_8100787380ef_11 e = outcome check_8100787380ef_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_11.context = .yes ∧ e.party check_8100787380ef_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_11.action = .yes ∧ qualification check_8100787380ef_11 e = .yes :=
  review_iff check_8100787380ef_11 e
example : tests check_8100787380ef_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十六条（节选）　发生公共卫生突发事件时，各级人民政府及有关部门应当通过上门服务、开辟绿色通道等方式，为行动不便的老年人提供便利服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d2660b36a4d_26 : Rule :=
  ⟨"发生公共卫生突发事件时", "各级人民政府及有关部门", "", "通过上门服务、开辟绿色通道等方式，为行动不便的老年人提供便利服务", .duty⟩
theorem rule_9d2660b36a4d_26 (e : Evidence) :
    review check_9d2660b36a4d_26 e = outcome check_9d2660b36a4d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_26.context = .yes ∧ e.party check_9d2660b36a4d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_26.action = .yes ∧ qualification check_9d2660b36a4d_26 e = .yes :=
  review_iff check_9d2660b36a4d_26 e
example : tests check_9d2660b36a4d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十二条（节选）　县级以上人民政府卫生健康部门应当将养老机构医疗卫生服务能力建设纳入区域卫生规划，支持养老机构根据服务需求和自身能力依法举办医院、疗养院、护理院、门诊部、卫生所（室）等医疗卫生机构，为入住的老年人提供疾病治疗、康复护理、心理咨询、安宁疗护等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d2660b36a4d_42 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "县级以上人民政府卫生健康部门", "", "将养老机构医疗卫生服务能力建设纳入区域卫生规划，支持养老机构根据服务需求和自身能力依法举办医院、疗养院、护理院、门诊部、卫生所（室）等医疗卫生机构，为入住的老年人提供疾病治疗、康复护理、心理咨询、安宁疗护等服务", .duty⟩
theorem rule_9d2660b36a4d_42 (e : Evidence) :
    review check_9d2660b36a4d_42 e = outcome check_9d2660b36a4d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_42.context = .yes ∧ e.party check_9d2660b36a4d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_42.action = .yes ∧ qualification check_9d2660b36a4d_42 e = .yes :=
  review_iff check_9d2660b36a4d_42 e
example : tests check_9d2660b36a4d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十八条（节选）　县级以上人民政府地方金融监督管理、公安、民政等部门应当加强对养老服务领域非法集资、诈骗等违法行为的监测和分析，强化风险防范、预警工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d2660b36a4d_68 : Rule :=
  ⟨"县级以上人民政府地方金融监督管理、公安、民政等部门", "县级以上人民政府地方金融监督管理、公安、民政等部门", "", "加强对养老服务领域非法集资、诈骗等违法行为的监测和分析，强化风险防范、预警工作", .duty⟩
theorem rule_9d2660b36a4d_68 (e : Evidence) :
    review check_9d2660b36a4d_68 e = outcome check_9d2660b36a4d_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_68.context = .yes ∧ e.party check_9d2660b36a4d_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_68.action = .yes ∧ qualification check_9d2660b36a4d_68 e = .yes :=
  review_iff check_9d2660b36a4d_68 e
example : tests check_9d2660b36a4d_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十一条（节选）　实行登记管理的农业机械登记证书、号牌、行驶证、检验合格标志以及驾驶操作证件由自治区农机监理机构按照国家规定式样监制，任何单位和个人不得伪造、变造或者挪用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db16ac8789e5_21 : Rule :=
  ⟨"实行登记管理的农业机械登记证书、号牌、行驶证、检验合格标志以及驾驶操作证件由自治区农机监理机构按照国家规定式样监制", "任何单位和个人", "", "伪造、变造或者挪用", .ban⟩
theorem rule_db16ac8789e5_21 (e : Evidence) :
    review check_db16ac8789e5_21 e = outcome check_db16ac8789e5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_21.context = .yes ∧ e.party check_db16ac8789e5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_21.action = .yes ∧ qualification check_db16ac8789e5_21 e = .yes :=
  review_iff check_db16ac8789e5_21 e
example : tests check_db16ac8789e5_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十四条（节选）　因发生事故或者其他突然性事件，造成或者可能造成农业环境污染事故的，当事人必须立即采取措施处理，及时通报可能受到危害的单位和个人，并向当地人民政府环境保护行政主管部门和农业行政主管部门报告，接受调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38c2bb4ab0e1_14 : Rule :=
  ⟨"因发生事故或者其他突然性事件，造成或者可能造成农业环境污染事故的", "当事人", "立即", "采取措施处理，及时通报可能受到危害的单位和个人，并向当地人民政府环境保护行政主管部门和农业行政主管部门报告，接受调查处理", .duty⟩
theorem rule_38c2bb4ab0e1_14 (e : Evidence) :
    review check_38c2bb4ab0e1_14 e = outcome check_38c2bb4ab0e1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_38c2bb4ab0e1_14.context = .yes ∧ e.party check_38c2bb4ab0e1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38c2bb4ab0e1_14.action = .yes ∧ qualification check_38c2bb4ab0e1_14 e = .yes :=
  review_iff check_38c2bb4ab0e1_14 e
example : tests check_38c2bb4ab0e1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十六条（节选）　通过自治区级审定的主要农作物品种，由自治区农作物品种审定委员会颁发品种审定证书，由自治区人民政府农业农村主管部门予以公告，可以在本自治区行政区域内的适宜生态区推广、销售。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4664004c6ae_16 : Rule :=
  ⟨"通过自治区级审定的主要农作物品种，由自治区农作物品种审定委员会颁发品种审定证书，由自治区人民政府农业农村主管部门予以公告，", "本分句依上下文确定的适用主体", "", "在本自治区行政区域内的适宜生态区推广、销售", .choice⟩
theorem rule_d4664004c6ae_16 (e : Evidence) :
    review check_d4664004c6ae_16 e = outcome check_d4664004c6ae_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_16.context = .yes ∧ e.party check_d4664004c6ae_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_16.action = .yes ∧ qualification check_d4664004c6ae_16 e = .yes :=
  review_iff check_d4664004c6ae_16 e
example : tests check_d4664004c6ae_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十二条（节选）　销售的种子应当符合国家或者行业标准，附有标签和使用说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4664004c6ae_22 : Rule :=
  ⟨"销售的种子", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准，附有标签和使用说明", .duty⟩
theorem rule_d4664004c6ae_22 (e : Evidence) :
    review check_d4664004c6ae_22 e = outcome check_d4664004c6ae_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_22.context = .yes ∧ e.party check_d4664004c6ae_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_22.action = .yes ∧ qualification check_d4664004c6ae_22 e = .yes :=
  review_iff check_d4664004c6ae_22 e
example : tests check_d4664004c6ae_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十七条（节选）　对种子质量的监督检查，不得收取费用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4664004c6ae_27 : Rule :=
  ⟨"对种子质量的监督检查，", "本分句依上下文确定的适用主体", "", "收取费用", .ban⟩
theorem rule_d4664004c6ae_27 (e : Evidence) :
    review check_d4664004c6ae_27 e = outcome check_d4664004c6ae_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_27.context = .yes ∧ e.party check_d4664004c6ae_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_27.action = .yes ∧ qualification check_d4664004c6ae_27 e = .yes :=
  review_iff check_d4664004c6ae_27 e
example : tests check_d4664004c6ae_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十七条（节选）　运行管护主体应当为直接从事集中供水工程运行管护的工作人员建立健康档案,并定期组织体检。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a762b80d8c52_17 : Rule :=
  ⟨"运行管护主体", "运行管护主体", "", "为直接从事集中供水工程运行管护的工作人员建立健康档案,并定期组织体检", .duty⟩
theorem rule_a762b80d8c52_17 (e : Evidence) :
    review check_a762b80d8c52_17 e = outcome check_a762b80d8c52_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_17.context = .yes ∧ e.party check_a762b80d8c52_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_17.action = .yes ∧ qualification check_a762b80d8c52_17 e = .yes :=
  review_iff check_a762b80d8c52_17 e
example : tests check_a762b80d8c52_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十九条（节选）　县级以上人民政府应当按照国家和自治区有关规定，划定农村供水工程保护范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a762b80d8c52_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照国家和自治区有关规定，划定农村供水工程保护范围", .duty⟩
theorem rule_a762b80d8c52_19 (e : Evidence) :
    review check_a762b80d8c52_19 e = outcome check_a762b80d8c52_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_19.context = .yes ∧ e.party check_a762b80d8c52_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_19.action = .yes ∧ qualification check_a762b80d8c52_19 e = .yes :=
  review_iff check_a762b80d8c52_19 e
example : tests check_a762b80d8c52_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十三条（节选）　运行管护主体应当定期巡查供水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a762b80d8c52_23 : Rule :=
  ⟨"运行管护主体", "运行管护主体", "定期", "巡查供水水源", .duty⟩
theorem rule_a762b80d8c52_23 (e : Evidence) :
    review check_a762b80d8c52_23 e = outcome check_a762b80d8c52_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_23.context = .yes ∧ e.party check_a762b80d8c52_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_23.action = .yes ∧ qualification check_a762b80d8c52_23 e = .yes :=
  review_iff check_a762b80d8c52_23 e
example : tests check_a762b80d8c52_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十六条（节选）　县级以上人民政府水行政、卫生健康和生态环境主管部门所属水质检测机构、委托检测机构按照计划开展的水质检测费用纳入本级预算,不得向运行管护主体收取。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a762b80d8c52_26 : Rule :=
  ⟨"县级以上人民政府水行政、卫生健康和生态环境主管部门所属水质检测机构、委托检测机构按照计划开展的水质检测费用纳入本级预算,", "本分句依上下文确定的适用主体", "", "向运行管护主体收取", .ban⟩
theorem rule_a762b80d8c52_26 (e : Evidence) :
    review check_a762b80d8c52_26 e = outcome check_a762b80d8c52_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_26.context = .yes ∧ e.party check_a762b80d8c52_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_26.action = .yes ∧ qualification check_a762b80d8c52_26 e = .yes :=
  review_iff check_a762b80d8c52_26 e
example : tests check_a762b80d8c52_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十四条（节选）　县级人民政府以及乡镇人民政府、街道办事处应当组织编制农村供水应急预案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a762b80d8c52_34 : Rule :=
  ⟨"县级人民政府以及乡镇人民政府、街道办事处", "县级人民政府以及乡镇人民政府、街道办事处", "", "组织编制农村供水应急预案", .duty⟩
theorem rule_a762b80d8c52_34 (e : Evidence) :
    review check_a762b80d8c52_34 e = outcome check_a762b80d8c52_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_34.context = .yes ∧ e.party check_a762b80d8c52_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_34.action = .yes ∧ qualification check_a762b80d8c52_34 e = .yes :=
  review_iff check_a762b80d8c52_34 e
example : tests check_a762b80d8c52_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十条（节选）　农村公路的突发事件应急预案应当按照法律规定制定，定期组织应急演练，提高农村公路沿线居民群众应急能力和安全意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b794883fe0ab_30 : Rule :=
  ⟨"农村公路的突发事件应急预案", "本分句依上下文确定的适用主体", "", "按照法律规定制定，定期组织应急演练，提高农村公路沿线居民群众应急能力和安全意识", .duty⟩
theorem rule_b794883fe0ab_30 (e : Evidence) :
    review check_b794883fe0ab_30 e = outcome check_b794883fe0ab_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_30.context = .yes ∧ e.party check_b794883fe0ab_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_30.action = .yes ∧ qualification check_b794883fe0ab_30 e = .yes :=
  review_iff check_b794883fe0ab_30 e
example : tests check_b794883fe0ab_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十六条（节选）　农村公路建设项目通过交工验收后，县级人民政府应当组织公安、应急管理、交通运输等相关部门以及农村客运班线沿线乡镇人民政府、街道办事处对开通客运条件进行综合评估，评估合格后按照相关规定开通客运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b794883fe0ab_36 : Rule :=
  ⟨"农村公路建设项目通过交工验收后", "县级人民政府", "", "组织公安、应急管理、交通运输等相关部门以及农村客运班线沿线乡镇人民政府、街道办事处对开通客运条件进行综合评估，评估合格后按照相关规定开通客运", .duty⟩
theorem rule_b794883fe0ab_36 (e : Evidence) :
    review check_b794883fe0ab_36 e = outcome check_b794883fe0ab_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_36.context = .yes ∧ e.party check_b794883fe0ab_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_36.action = .yes ∧ qualification check_b794883fe0ab_36 e = .yes :=
  review_iff check_b794883fe0ab_36 e
example : tests check_b794883fe0ab_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十五条（节选）　违法超限运输车辆和超过农村公路限载、限高、限宽、限长标准的车辆，不得在农村公路上行驶。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b794883fe0ab_45 : Rule :=
  ⟨"违法超限运输车辆和超过农村公路限载、限高、限宽、限长标准的车辆，", "本分句依上下文确定的适用主体", "", "在农村公路上行驶", .ban⟩
theorem rule_b794883fe0ab_45 (e : Evidence) :
    review check_b794883fe0ab_45 e = outcome check_b794883fe0ab_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_45.context = .yes ∧ e.party check_b794883fe0ab_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_45.action = .yes ∧ qualification check_b794883fe0ab_45 e = .yes :=
  review_iff check_b794883fe0ab_45 e
example : tests check_b794883fe0ab_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十二条（节选）　从事农村能源技术和产品推广的单位和个人，应当推广技术成熟、性能先进、质量合格、安全可靠、经济合理的技术、设备、器材，对用户实行建、管、用跟踪服务，传授安全操作知识，防止造成人身伤害和主体工程损坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81c1f7a66fad_12 : Rule :=
  ⟨"从事农村能源技术和产品推广的单位和个人，", "本分句依上下文确定的适用主体", "", "推广技术成熟、性能先进、质量合格、安全可靠、经济合理的技术、设备、器材，对用户实行建、管、用跟踪服务，传授安全操作知识，防止造成人身伤害和主体工程损坏", .duty⟩
theorem rule_81c1f7a66fad_12 (e : Evidence) :
    review check_81c1f7a66fad_12 e = outcome check_81c1f7a66fad_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1f7a66fad_12.context = .yes ∧ e.party check_81c1f7a66fad_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1f7a66fad_12.action = .yes ∧ qualification check_81c1f7a66fad_12 e = .yes :=
  review_iff check_81c1f7a66fad_12 e
example : tests check_81c1f7a66fad_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十二条（节选）　农村集体经济组织的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品等，应当明确专人保管，建立健全产品物资入库、出库、保管、领用制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fdd8cbc6f7a_22 : Rule :=
  ⟨"农村集体经济组织的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品等，", "本分句依上下文确定的适用主体", "", "明确专人保管，建立健全产品物资入库、出库、保管、领用制度", .duty⟩
theorem rule_7fdd8cbc6f7a_22 (e : Evidence) :
    review check_7fdd8cbc6f7a_22 e = outcome check_7fdd8cbc6f7a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fdd8cbc6f7a_22.context = .yes ∧ e.party check_7fdd8cbc6f7a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fdd8cbc6f7a_22.action = .yes ∧ qualification check_7fdd8cbc6f7a_22 e = .yes :=
  review_iff check_7fdd8cbc6f7a_22 e
example : tests check_7fdd8cbc6f7a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十五条（节选）　集体资金在不改变资金所有权的前提下，按照自愿、平等、互利、有偿的原则，依照国家有关法律规定，可以以入股的形式，参加乡（镇）农村合作基金组织。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fdd8cbc6f7a_25 : Rule :=
  ⟨"集体资金在不改变资金所有权的前提下，按照自愿、平等、互利、有偿的原则，依照国家有关法律规定，", "本分句依上下文确定的适用主体", "", "以入股的形式，参加乡（镇）农村合作基金组织", .choice⟩
theorem rule_7fdd8cbc6f7a_25 (e : Evidence) :
    review check_7fdd8cbc6f7a_25 e = outcome check_7fdd8cbc6f7a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fdd8cbc6f7a_25.context = .yes ∧ e.party check_7fdd8cbc6f7a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fdd8cbc6f7a_25.action = .yes ∧ qualification check_7fdd8cbc6f7a_25 e = .yes :=
  review_iff check_7fdd8cbc6f7a_25 e
example : tests check_7fdd8cbc6f7a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十七条（节选）　通过铁路、航空、航运等方式向本自治区运输动物的，货主或者承运人应当提供相关运输凭证以备查验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_17 : Rule :=
  ⟨"通过铁路、航空、航运等方式向本自治区运输动物的，货主或者承运人", "本分句依上下文确定的适用主体", "", "提供相关运输凭证以备查验", .duty⟩
theorem rule_3e6731c08208_17 (e : Evidence) :
    review check_3e6731c08208_17 e = outcome check_3e6731c08208_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_17.context = .yes ∧ e.party check_3e6731c08208_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_17.action = .yes ∧ qualification check_3e6731c08208_17 e = .yes :=
  review_iff check_3e6731c08208_17 e
example : tests check_3e6731c08208_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十一条（节选）　公安、交通运输、农业农村、卫生健康、市场监督管理、林业等部门和海关应当互通信息，按照各自职责做好联防联控工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_21 : Rule :=
  ⟨"公安、交通运输、农业农村、卫生健康、市场监督管理、林业等部门和海关", "本分句依上下文确定的适用主体", "", "互通信息，按照各自职责做好联防联控工作", .duty⟩
theorem rule_3e6731c08208_21 (e : Evidence) :
    review check_3e6731c08208_21 e = outcome check_3e6731c08208_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_21.context = .yes ∧ e.party check_3e6731c08208_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_21.action = .yes ∧ qualification check_3e6731c08208_21 e = .yes :=
  review_iff check_3e6731c08208_21 e
example : tests check_3e6731c08208_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十二条（节选）　其他单位和个人需要采集的，应当具备国家规定的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_22 : Rule :=
  ⟨"其他单位和个人需要采集的，", "本分句依上下文确定的适用主体", "", "具备国家规定的条件", .duty⟩
theorem rule_3e6731c08208_22 (e : Evidence) :
    review check_3e6731c08208_22 e = outcome check_3e6731c08208_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_22.context = .yes ∧ e.party check_3e6731c08208_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_22.action = .yes ∧ qualification check_3e6731c08208_22 e = .yes :=
  review_iff check_3e6731c08208_22 e
example : tests check_3e6731c08208_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十三条（节选）　城乡居民应当做好自养动物死亡后的无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_33 : Rule :=
  ⟨"城乡居民", "城乡居民", "", "做好自养动物死亡后的无害化处理", .duty⟩
theorem rule_3e6731c08208_33 (e : Evidence) :
    review check_3e6731c08208_33 e = outcome check_3e6731c08208_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_33.context = .yes ∧ e.party check_3e6731c08208_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_33.action = .yes ∧ qualification check_3e6731c08208_33 e = .yes :=
  review_iff check_3e6731c08208_33 e
example : tests check_3e6731c08208_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十四条（节选）　设区的市、县级人民政府应当依据自治区人民政府制定的动物和动物产品集中无害化处理场所建设规划，按照统筹规划、合理布局的原则，组织建设无害化处理公共设施，确定运行单位及其相应责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_34 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "依据自治区人民政府制定的动物和动物产品集中无害化处理场所建设规划，按照统筹规划、合理布局的原则，组织建设无害化处理公共设施，确定运行单位及其相应责任", .duty⟩
theorem rule_3e6731c08208_34 (e : Evidence) :
    review check_3e6731c08208_34 e = outcome check_3e6731c08208_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_34.context = .yes ∧ e.party check_3e6731c08208_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_34.action = .yes ∧ qualification check_3e6731c08208_34 e = .yes :=
  review_iff check_3e6731c08208_34 e
example : tests check_3e6731c08208_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十五条（节选）　县级以上人民政府可以设立区域性动物和动物产品无害化处理场所。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_35 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "设立区域性动物和动物产品无害化处理场所", .choice⟩
theorem rule_3e6731c08208_35 (e : Evidence) :
    review check_3e6731c08208_35 e = outcome check_3e6731c08208_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_35.context = .yes ∧ e.party check_3e6731c08208_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_35.action = .yes ∧ qualification check_3e6731c08208_35 e = .yes :=
  review_iff check_3e6731c08208_35 e
example : tests check_3e6731c08208_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十六条（节选）　无害化处理场所或者设施设备应当符合国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e6731c08208_36 : Rule :=
  ⟨"无害化处理场所或者设施设备", "本分句依上下文确定的适用主体", "", "符合国家有关规定", .duty⟩
theorem rule_3e6731c08208_36 (e : Evidence) :
    review check_3e6731c08208_36 e = outcome check_3e6731c08208_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_36.context = .yes ∧ e.party check_3e6731c08208_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_36.action = .yes ∧ qualification check_3e6731c08208_36 e = .yes :=
  review_iff check_3e6731c08208_36 e
example : tests check_3e6731c08208_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十一条（节选）　双方当事人也可以自调解协议生效之日起三十日内，共同向人民法院申请司法确认。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee0877faad2f_31 : Rule :=
  ⟨"双方当事人也", "本分句依上下文确定的适用主体", "", "自调解协议生效之日起三十日内，共同向人民法院申请司法确认", .choice⟩
theorem rule_ee0877faad2f_31 (e : Evidence) :
    review check_ee0877faad2f_31 e = outcome check_ee0877faad2f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_31.context = .yes ∧ e.party check_ee0877faad2f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_31.action = .yes ∧ qualification check_ee0877faad2f_31 e = .yes :=
  review_iff check_ee0877faad2f_31 e
example : tests check_ee0877faad2f_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十二条（节选）　仲裁委员会可以根据案件处理需要，在其管辖区域内设立仲裁分院。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee0877faad2f_32 : Rule :=
  ⟨"仲裁委员会", "仲裁委员会", "", "根据案件处理需要，在其管辖区域内设立仲裁分院", .choice⟩
theorem rule_ee0877faad2f_32 (e : Evidence) :
    review check_ee0877faad2f_32 e = outcome check_ee0877faad2f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_32.context = .yes ∧ e.party check_ee0877faad2f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_32.action = .yes ∧ qualification check_ee0877faad2f_32 e = .yes :=
  review_iff check_ee0877faad2f_32 e
example : tests check_ee0877faad2f_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十条（节选）　北海银滩保护范围内的港口、码头、装卸站、船舶修造厂和船舶应当配置相应的防污除污设施、器材，并处于正常工作状态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a758dd9a3a8e_30 : Rule :=
  ⟨"北海银滩保护范围内的港口、码头、装卸站、船舶修造厂和船舶", "本分句依上下文确定的适用主体", "", "配置相应的防污除污设施、器材，并处于正常工作状态", .duty⟩
theorem rule_a758dd9a3a8e_30 (e : Evidence) :
    review check_a758dd9a3a8e_30 e = outcome check_a758dd9a3a8e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_30.context = .yes ∧ e.party check_a758dd9a3a8e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_30.action = .yes ∧ qualification check_a758dd9a3a8e_30 e = .yes :=
  review_iff check_a758dd9a3a8e_30 e
example : tests check_a758dd9a3a8e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十三条（节选）　公安机关应当对报案人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4857007dc93b_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "对报案人的信息予以保密", .duty⟩
theorem rule_4857007dc93b_23 (e : Evidence) :
    review check_4857007dc93b_23 e = outcome check_4857007dc93b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_23.context = .yes ∧ e.party check_4857007dc93b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_23.action = .yes ∧ qualification check_4857007dc93b_23 e = .yes :=
  review_iff check_4857007dc93b_23 e
example : tests check_4857007dc93b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十条（节选）　县级以上人民政府卫生健康部门应当指导医疗机构做好未成年人心理危机干预以及心理治疗等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4857007dc93b_30 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "县级以上人民政府卫生健康部门", "", "指导医疗机构做好未成年人心理危机干预以及心理治疗等工作", .duty⟩
theorem rule_4857007dc93b_30 (e : Evidence) :
    review check_4857007dc93b_30 e = outcome check_4857007dc93b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_30.context = .yes ∧ e.party check_4857007dc93b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_30.action = .yes ∧ qualification check_4857007dc93b_30 e = .yes :=
  review_iff check_4857007dc93b_30 e
example : tests check_4857007dc93b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十一条（节选）　当事人是无民事行为能力人、限制民事行为能力人，或者因受到强制、威吓等原因无法申请人身安全保护令的，其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构等可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4857007dc93b_31 : Rule :=
  ⟨"当事人是无民事行为能力人、限制民事行为能力人，或者因受到强制、威吓等原因无法申请人身安全保护令的，其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构等", "本分句依上下文确定的适用主体", "", "代为申请", .choice⟩
theorem rule_4857007dc93b_31 (e : Evidence) :
    review check_4857007dc93b_31 e = outcome check_4857007dc93b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_31.context = .yes ∧ e.party check_4857007dc93b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_31.action = .yes ∧ qualification check_4857007dc93b_31 e = .yes :=
  review_iff check_4857007dc93b_31 e
example : tests check_4857007dc93b_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十三条（节选）　人身安全保护令应当送达申请人、被申请人、公安机关、居民委员会、村民委员会以及其他有协助执行义务的组织。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4857007dc93b_33 : Rule :=
  ⟨"人身安全保护令", "本分句依上下文确定的适用主体", "", "送达申请人、被申请人、公安机关、居民委员会、村民委员会以及其他有协助执行义务的组织", .duty⟩
theorem rule_4857007dc93b_33 (e : Evidence) :
    review check_4857007dc93b_33 e = outcome check_4857007dc93b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_33.context = .yes ∧ e.party check_4857007dc93b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_33.action = .yes ∧ qualification check_4857007dc93b_33 e = .yes :=
  review_iff check_4857007dc93b_33 e
example : tests check_4857007dc93b_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十二条（节选）　政府可以通过购买服务的方式，聘请古树名木专业养护单位等为古树名木养护提供专业化服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84cb87b14cc1_22 : Rule :=
  ⟨"政府", "政府", "", "通过购买服务的方式，聘请古树名木专业养护单位等为古树名木养护提供专业化服务", .choice⟩
theorem rule_84cb87b14cc1_22 (e : Evidence) :
    review check_84cb87b14cc1_22 e = outcome check_84cb87b14cc1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_84cb87b14cc1_22.context = .yes ∧ e.party check_84cb87b14cc1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84cb87b14cc1_22.action = .yes ∧ qualification check_84cb87b14cc1_22 e = .yes :=
  review_iff check_84cb87b14cc1_22 e
example : tests check_84cb87b14cc1_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十六条（节选）　涉及实行特级保护、一级保护的古树和名木的，自治区人民政府古树名木主管部门应当报告国务院古树名木主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84cb87b14cc1_26 : Rule :=
  ⟨"涉及实行特级保护、一级保护的古树和名木的", "自治区人民政府古树名木主管部门", "", "报告国务院古树名木主管部门", .duty⟩
theorem rule_84cb87b14cc1_26 (e : Evidence) :
    review check_84cb87b14cc1_26 e = outcome check_84cb87b14cc1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_84cb87b14cc1_26.context = .yes ∧ e.party check_84cb87b14cc1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84cb87b14cc1_26.action = .yes ∧ qualification check_84cb87b14cc1_26 e = .yes :=
  review_iff check_84cb87b14cc1_26 e
example : tests check_84cb87b14cc1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十七条（节选）　古树名木原则上实行原地保护，不得移植。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84cb87b14cc1_27 : Rule :=
  ⟨"古树名木原则上实行原地保护，", "本分句依上下文确定的适用主体", "", "移植", .ban⟩
theorem rule_84cb87b14cc1_27 (e : Evidence) :
    review check_84cb87b14cc1_27 e = outcome check_84cb87b14cc1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_84cb87b14cc1_27.context = .yes ∧ e.party check_84cb87b14cc1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84cb87b14cc1_27.action = .yes ∧ qualification check_84cb87b14cc1_27 e = .yes :=
  review_iff check_84cb87b14cc1_27 e
example : tests check_84cb87b14cc1_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第六条（节选）　自治区人民政府司法行政部门收到人民检察院、公安机关、国家安全机关的有关备案登记材料后，应当在一个月内予以备案登记，单独编制名册并公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31a6894971ec_6 : Rule :=
  ⟨"自治区人民政府司法行政部门收到人民检察院、公安机关、国家安全机关的有关备案登记材料后，", "本分句依上下文确定的适用主体", "", "在一个月内予以备案登记，单独编制名册并公告", .duty⟩
theorem rule_31a6894971ec_6 (e : Evidence) :
    review check_31a6894971ec_6 e = outcome check_31a6894971ec_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_6.context = .yes ∧ e.party check_31a6894971ec_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_6.action = .yes ∧ qualification check_31a6894971ec_6 e = .yes :=
  review_iff check_31a6894971ec_6 e
example : tests check_31a6894971ec_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十五条（节选）　重新鉴定应当由原司法鉴定机构以外的其他司法鉴定机构进行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31a6894971ec_35 : Rule :=
  ⟨"重新鉴定", "本分句依上下文确定的适用主体", "", "由原司法鉴定机构以外的其他司法鉴定机构进行", .duty⟩
theorem rule_31a6894971ec_35 (e : Evidence) :
    review check_31a6894971ec_35 e = outcome check_31a6894971ec_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_35.context = .yes ∧ e.party check_31a6894971ec_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_35.action = .yes ∧ qualification check_31a6894971ec_35 e = .yes :=
  review_iff check_31a6894971ec_35 e
example : tests check_31a6894971ec_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十九条（节选）　办事机构应当在常委会会议结束后十日内，向本级人大代表通报常委会听取的专项工作报告、审议意见和作出的决议，并通过常委会公报、网站或者其他新闻媒体向社会公布；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bcaa70420bf_19 : Rule :=
  ⟨"办事机构", "办事机构", "", "在常委会会议结束后十日内，向本级人大代表通报常委会听取的专项工作报告、审议意见和作出的决议，并通过常委会公报、网站或者其他新闻媒体向社会公布", .duty⟩
theorem rule_4bcaa70420bf_19 (e : Evidence) :
    review check_4bcaa70420bf_19 e = outcome check_4bcaa70420bf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcaa70420bf_19.context = .yes ∧ e.party check_4bcaa70420bf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcaa70420bf_19.action = .yes ∧ qualification check_4bcaa70420bf_19 e = .yes :=
  review_iff check_4bcaa70420bf_19 e
example : tests check_4bcaa70420bf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十五条（节选）　公安、卫生健康、农业农村、市场监督管理等主管部门和海关部门依法处理违禁品、假冒伪劣商品以及其他违法物品的，应当采取符合环境保护要求的方式进行资源化利用或者无害化处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bb91f5e4999_35 : Rule :=
  ⟨"公安、卫生健康、农业农村、市场监督管理等主管部门和海关部门依法处理违禁品、假冒伪劣商品以及其他违法物品的，", "本分句依上下文确定的适用主体", "", "采取符合环境保护要求的方式进行资源化利用或者无害化处置", .duty⟩
theorem rule_1bb91f5e4999_35 (e : Evidence) :
    review check_1bb91f5e4999_35 e = outcome check_1bb91f5e4999_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb91f5e4999_35.context = .yes ∧ e.party check_1bb91f5e4999_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb91f5e4999_35.action = .yes ∧ qualification check_1bb91f5e4999_35 e = .yes :=
  review_iff check_1bb91f5e4999_35 e
example : tests check_1bb91f5e4999_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
