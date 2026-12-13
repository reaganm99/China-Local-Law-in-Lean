import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三十条（节选）　州、县人民政府应当进行城镇和旅游景点生活污水处理和固体废弃物处置设施建设，加强生活污水和固体废弃物排放管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ca40e61779d_30 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "进行城镇和旅游景点生活污水处理和固体废弃物处置设施建设，加强生活污水和固体废弃物排放管理", .duty⟩
theorem rule_4ca40e61779d_30 (e : Evidence) :
    review check_4ca40e61779d_30 e = outcome check_4ca40e61779d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ca40e61779d_30.context = .yes ∧ e.party check_4ca40e61779d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ca40e61779d_30.action = .yes ∧ qualification check_4ca40e61779d_30 e = .yes :=
  review_iff check_4ca40e61779d_30 e
example : tests check_4ca40e61779d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第四条（节选）　发展中医药事业应当遵循中医药发展规律，坚持挖掘和保护、继承和发展相结合，实行中西医并重的方针，发挥中医药在治未病、疾病治疗、疾病康复中的特色优势，运用现代科学技术，促进中医药理论和实践的发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2856aecad94c_4 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，坚持挖掘和保护、继承和发展相结合，实行中西医并重的方针，发挥中医药在治未病、疾病治疗、疾病康复中的特色优势，运用现代科学技术，促进中医药理论和实践的发展", .duty⟩
theorem rule_2856aecad94c_4 (e : Evidence) :
    review check_2856aecad94c_4 e = outcome check_2856aecad94c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2856aecad94c_4.context = .yes ∧ e.party check_2856aecad94c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2856aecad94c_4.action = .yes ∧ qualification check_2856aecad94c_4 e = .yes :=
  review_iff check_2856aecad94c_4 e
example : tests check_2856aecad94c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第十条（节选）　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2856aecad94c_10 : Rule :=
  ⟨"合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，", "本分句依上下文确定的适用主体", "", "征求上一级人民政府中医药主管部门的意见", .duty⟩
theorem rule_2856aecad94c_10 (e : Evidence) :
    review check_2856aecad94c_10 e = outcome check_2856aecad94c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2856aecad94c_10.context = .yes ∧ e.party check_2856aecad94c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2856aecad94c_10.action = .yes ∧ qualification check_2856aecad94c_10 e = .yes :=
  review_iff check_2856aecad94c_10 e
example : tests check_2856aecad94c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第三十八条（节选）　报刊、广播、电视、网络等媒体应当弘扬中医药文化，邀请中医药专业技术人员普及疾病预防、控制、康复以及养生保健等中医药知识，扩大中医药影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2856aecad94c_38 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", "本分句依上下文确定的适用主体", "", "弘扬中医药文化，邀请中医药专业技术人员普及疾病预防、控制、康复以及养生保健等中医药知识，扩大中医药影响", .duty⟩
theorem rule_2856aecad94c_38 (e : Evidence) :
    review check_2856aecad94c_38 e = outcome check_2856aecad94c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2856aecad94c_38.context = .yes ∧ e.party check_2856aecad94c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2856aecad94c_38.action = .yes ∧ qualification check_2856aecad94c_38 e = .yes :=
  review_iff check_2856aecad94c_38 e
example : tests check_2856aecad94c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十三条（节选）　人民调解委员会调解纠纷，应当分别向双方当事人询问纠纷的事实和情节，了解双方的要求和理由，必要时向有关部门调查核实，做好调解前的准备工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b40bb51e2733_23 : Rule :=
  ⟨"人民调解委员会调解纠纷，", "本分句依上下文确定的适用主体", "分别", "向双方当事人询问纠纷的事实和情节，了解双方的要求和理由，必要时向有关部门调查核实，做好调解前的准备工作", .duty⟩
theorem rule_b40bb51e2733_23 (e : Evidence) :
    review check_b40bb51e2733_23 e = outcome check_b40bb51e2733_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b40bb51e2733_23.context = .yes ∧ e.party check_b40bb51e2733_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b40bb51e2733_23.action = .yes ∧ qualification check_b40bb51e2733_23 e = .yes :=
  review_iff check_b40bb51e2733_23 e
example : tests check_b40bb51e2733_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十一条（节选）　职工方和企业方协商确定的劳动定额标准，应当是本企业百分之九十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e4dd505878b_21 : Rule :=
  ⟨"职工方和企业方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是本企业百分之九十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_2e4dd505878b_21 (e : Evidence) :
    review check_2e4dd505878b_21 e = outcome check_2e4dd505878b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e4dd505878b_21.context = .yes ∧ e.party check_2e4dd505878b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e4dd505878b_21.action = .yes ∧ qualification check_2e4dd505878b_21 e = .yes :=
  review_iff check_2e4dd505878b_21 e
example : tests check_2e4dd505878b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十四条（节选）　工资集体合同约定的工资，不得低于省人民政府规定的最低工资标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e4dd505878b_24 : Rule :=
  ⟨"工资集体合同约定的工资，", "本分句依上下文确定的适用主体", "", "低于省人民政府规定的最低工资标准", .ban⟩
theorem rule_2e4dd505878b_24 (e : Evidence) :
    review check_2e4dd505878b_24 e = outcome check_2e4dd505878b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e4dd505878b_24.context = .yes ∧ e.party check_2e4dd505878b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e4dd505878b_24.action = .yes ∧ qualification check_2e4dd505878b_24 e = .yes :=
  review_iff check_2e4dd505878b_24 e
example : tests check_2e4dd505878b_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第二十六条（节选）　职工代表依法行使职权，任何组织和个人不得压制、阻挠和打击报复。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33061315807e_26 : Rule :=
  ⟨"职工代表依法行使职权", "任何组织和个人", "", "压制、阻挠和打击报复", .ban⟩
theorem rule_33061315807e_26 (e : Evidence) :
    review check_33061315807e_26 e = outcome check_33061315807e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_33061315807e_26.context = .yes ∧ e.party check_33061315807e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33061315807e_26.action = .yes ∧ qualification check_33061315807e_26 e = .yes :=
  review_iff check_33061315807e_26 e
example : tests check_33061315807e_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十四条（节选）　企业工会与企业管理方因企业民主管理事项发生争议，双方应当协商解决；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33061315807e_44 : Rule :=
  ⟨"企业工会与企业管理方因企业民主管理事项发生争议，双方", "本分句依上下文确定的适用主体", "", "协商解决", .duty⟩
theorem rule_33061315807e_44 (e : Evidence) :
    review check_33061315807e_44 e = outcome check_33061315807e_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_33061315807e_44.context = .yes ∧ e.party check_33061315807e_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33061315807e_44.action = .yes ∧ qualification check_33061315807e_44 e = .yes :=
  review_iff check_33061315807e_44 e
example : tests check_33061315807e_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十五条（节选）　婴儿出生后，出生医院应当为其进行预防接种并办理《预防接种证》；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b889432c816e_15 : Rule :=
  ⟨"婴儿出生后，出生医院", "本分句依上下文确定的适用主体", "", "为其进行预防接种并办理《预防接种证》", .duty⟩
theorem rule_b889432c816e_15 (e : Evidence) :
    review check_b889432c816e_15 e = outcome check_b889432c816e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b889432c816e_15.context = .yes ∧ e.party check_b889432c816e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b889432c816e_15.action = .yes ∧ qualification check_b889432c816e_15 e = .yes :=
  review_iff check_b889432c816e_15 e
example : tests check_b889432c816e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十条（节选）　接种点必须配备数量充足、符合国家卫生标准的注射器材。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b889432c816e_20 : Rule :=
  ⟨"接种点", "本分句依上下文确定的适用主体", "", "配备数量充足、符合国家卫生标准的注射器材", .duty⟩
theorem rule_b889432c816e_20 (e : Evidence) :
    review check_b889432c816e_20 e = outcome check_b889432c816e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b889432c816e_20.context = .yes ∧ e.party check_b889432c816e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b889432c816e_20.action = .yes ∧ qualification check_b889432c816e_20 e = .yes :=
  review_iff check_b889432c816e_20 e
example : tests check_b889432c816e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第七条（节选）　辅警协助人民警察依法履行职责的行为受法律保护，公民、法人或者其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8259e09b21f0_7 : Rule :=
  ⟨"辅警协助人民警察依法履行职责的行为受法律保护", "公民、法人或者其他组织", "", "支持和配合", .duty⟩
theorem rule_8259e09b21f0_7 (e : Evidence) :
    review check_8259e09b21f0_7 e = outcome check_8259e09b21f0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8259e09b21f0_7.context = .yes ∧ e.party check_8259e09b21f0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8259e09b21f0_7.action = .yes ∧ qualification check_8259e09b21f0_7 e = .yes :=
  review_iff check_8259e09b21f0_7 e
example : tests check_8259e09b21f0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十一条（节选）　辅警招聘应当面向社会，遵循公开、平等、竞争、择优的原则，明确招聘岗位和条件，严格选拔聘用并接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8259e09b21f0_11 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "面向社会，遵循公开、平等、竞争、择优的原则，明确招聘岗位和条件，严格选拔聘用并接受社会监督", .duty⟩
theorem rule_8259e09b21f0_11 (e : Evidence) :
    review check_8259e09b21f0_11 e = outcome check_8259e09b21f0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8259e09b21f0_11.context = .yes ∧ e.party check_8259e09b21f0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8259e09b21f0_11.action = .yes ∧ qualification check_8259e09b21f0_11 e = .yes :=
  review_iff check_8259e09b21f0_11 e
example : tests check_8259e09b21f0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三十条（节选）　省人民政府公安机关在招录人民警察计划中，可以面向优秀辅警安排一定比例职位，按照规定程序报请批准后招录。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8259e09b21f0_30 : Rule :=
  ⟨"省人民政府公安机关在招录人民警察计划中，", "本分句依上下文确定的适用主体", "", "面向优秀辅警安排一定比例职位，按照规定程序报请批准后招录", .choice⟩
theorem rule_8259e09b21f0_30 (e : Evidence) :
    review check_8259e09b21f0_30 e = outcome check_8259e09b21f0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8259e09b21f0_30.context = .yes ∧ e.party check_8259e09b21f0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8259e09b21f0_30.action = .yes ∧ qualification check_8259e09b21f0_30 e = .yes :=
  review_iff check_8259e09b21f0_30 e
example : tests check_8259e09b21f0_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三十九条（节选）　有法律法规规定或者劳动合同约定的解除劳动关系情形的，公安机关或者辅警可以依法解除劳动合同。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8259e09b21f0_39 : Rule :=
  ⟨"有法律法规规定或者劳动合同约定的解除劳动关系情形的，公安机关或者辅警", "本分句依上下文确定的适用主体", "依法", "解除劳动合同", .choice⟩
theorem rule_8259e09b21f0_39 (e : Evidence) :
    review check_8259e09b21f0_39 e = outcome check_8259e09b21f0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8259e09b21f0_39.context = .yes ∧ e.party check_8259e09b21f0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8259e09b21f0_39.action = .yes ∧ qualification check_8259e09b21f0_39 e = .yes :=
  review_iff check_8259e09b21f0_39 e
example : tests check_8259e09b21f0_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第十五条（节选）　农业机械产品质量监督检验机构，可以根据生产、经营者的委托，进行农业机械产品适用性、安全性和可靠性检测，作出技术评价，并为农牧民和农牧业生产经营组织选购先进适用的农业机械提供可靠信息。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1da674b2f354_15 : Rule :=
  ⟨"农业机械产品质量监督检验机构，", "本分句依上下文确定的适用主体", "", "根据生产、经营者的委托，进行农业机械产品适用性、安全性和可靠性检测，作出技术评价，并为农牧民和农牧业生产经营组织选购先进适用的农业机械提供可靠信息", .choice⟩
theorem rule_1da674b2f354_15 (e : Evidence) :
    review check_1da674b2f354_15 e = outcome check_1da674b2f354_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1da674b2f354_15.context = .yes ∧ e.party check_1da674b2f354_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1da674b2f354_15.action = .yes ∧ qualification check_1da674b2f354_15 e = .yes :=
  review_iff check_1da674b2f354_15 e
example : tests check_1da674b2f354_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第十八条（节选）　公安机关应当对报案人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a22419e101fd_18 : Rule :=
  ⟨"公安机关", "公安机关", "", "对报案人的信息予以保密", .duty⟩
theorem rule_a22419e101fd_18 (e : Evidence) :
    review check_a22419e101fd_18 e = outcome check_a22419e101fd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22419e101fd_18.context = .yes ∧ e.party check_a22419e101fd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22419e101fd_18.action = .yes ∧ qualification check_a22419e101fd_18 e = .yes :=
  review_iff check_a22419e101fd_18 e
example : tests check_a22419e101fd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第七条（节选）　编制可可西里自然遗产地规划应当突出生态文明理念和普遍价值，保护地质遗迹、生态演变过程、自然风景美学价值、生物多样性，充分发挥科研、教育、展示功能，合理开展生态科普旅游，构建自然遗产地科学保护和合理利用机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5cdea476cfb_7 : Rule :=
  ⟨"编制可可西里自然遗产地规划", "编制可可西里自然遗产地规划", "", "突出生态文明理念和普遍价值，保护地质遗迹、生态演变过程、自然风景美学价值、生物多样性，充分发挥科研、教育、展示功能，合理开展生态科普旅游，构建自然遗产地科学保护和合理利用机制", .duty⟩
theorem rule_a5cdea476cfb_7 (e : Evidence) :
    review check_a5cdea476cfb_7 e = outcome check_a5cdea476cfb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5cdea476cfb_7.context = .yes ∧ e.party check_a5cdea476cfb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5cdea476cfb_7.action = .yes ∧ qualification check_a5cdea476cfb_7 e = .yes :=
  review_iff check_a5cdea476cfb_7 e
example : tests check_a5cdea476cfb_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第九条（节选）　当地人民政府及有关部门应当及时调查和处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a5f89e11c3b_9 : Rule :=
  ⟨"当地人民政府及有关部门", "当地人民政府及有关部门", "及时", "调查和处理", .duty⟩
theorem rule_1a5f89e11c3b_9 (e : Evidence) :
    review check_1a5f89e11c3b_9 e = outcome check_1a5f89e11c3b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a5f89e11c3b_9.context = .yes ∧ e.party check_1a5f89e11c3b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a5f89e11c3b_9.action = .yes ∧ qualification check_1a5f89e11c3b_9 e = .yes :=
  review_iff check_1a5f89e11c3b_9 e
example : tests check_1a5f89e11c3b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第十四条（节选）　有关部门及人员应当依法给予配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a5f89e11c3b_14 : Rule :=
  ⟨"有关部门及人员", "有关部门及人员", "依法", "给予配合", .duty⟩
theorem rule_1a5f89e11c3b_14 (e : Evidence) :
    review check_1a5f89e11c3b_14 e = outcome check_1a5f89e11c3b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a5f89e11c3b_14.context = .yes ∧ e.party check_1a5f89e11c3b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a5f89e11c3b_14.action = .yes ∧ qualification check_1a5f89e11c3b_14 e = .yes :=
  review_iff check_1a5f89e11c3b_14 e
example : tests check_1a5f89e11c3b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第十四条（节选）　学校、医院等人员密集场所的建设工程，应当在地震动参数区划图或者地震小区划图的基础上提高一档确定抗震设防要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fb85d647a08_14 : Rule :=
  ⟨"学校、医院等人员密集场所的建设工程，", "本分句依上下文确定的适用主体", "", "在地震动参数区划图或者地震小区划图的基础上提高一档确定抗震设防要求", .duty⟩
theorem rule_7fb85d647a08_14 (e : Evidence) :
    review check_7fb85d647a08_14 e = outcome check_7fb85d647a08_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb85d647a08_14.context = .yes ∧ e.party check_7fb85d647a08_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb85d647a08_14.action = .yes ∧ qualification check_7fb85d647a08_14 e = .yes :=
  review_iff check_7fb85d647a08_14 e
example : tests check_7fb85d647a08_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第九条（节选）　房地产开发用地应当以出让方式取得；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbe7b8f32a14_9 : Rule :=
  ⟨"房地产开发用地", "本分句依上下文确定的适用主体", "", "以出让方式取得", .duty⟩
theorem rule_fbe7b8f32a14_9 (e : Evidence) :
    review check_fbe7b8f32a14_9 e = outcome check_fbe7b8f32a14_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe7b8f32a14_9.context = .yes ∧ e.party check_fbe7b8f32a14_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe7b8f32a14_9.action = .yes ∧ qualification check_fbe7b8f32a14_9 e = .yes :=
  review_iff check_fbe7b8f32a14_9 e
example : tests check_fbe7b8f32a14_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第四十四条（节选）　新建、改建、扩建危险物品的生产、经营、储存场所或者使用数量构成重大危险源的设施设备，应当符合相关规划要求，与居民区（楼）、幼儿园、学校、医院、商场、客运车站以及其他人员密集的建筑物保持国家和本省规定的安全距离。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a0c77326696_44 : Rule :=
  ⟨"新建、改建、扩建危险物品的生产、经营、储存场所或者使用数量构成重大危险源的设施设备，", "本分句依上下文确定的适用主体", "", "符合相关规划要求，与居民区（楼）、幼儿园、学校、医院、商场、客运车站以及其他人员密集的建筑物保持国家和本省规定的安全距离", .duty⟩
theorem rule_4a0c77326696_44 (e : Evidence) :
    review check_4a0c77326696_44 e = outcome check_4a0c77326696_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a0c77326696_44.context = .yes ∧ e.party check_4a0c77326696_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a0c77326696_44.action = .yes ∧ qualification check_4a0c77326696_44 e = .yes :=
  review_iff check_4a0c77326696_44 e
example : tests check_4a0c77326696_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第四十九条（节选）　负有安全生产监督管理职责的部门在行政执法过程中，发现生产经营单位和有关人员涉嫌安全生产犯罪的，应当移送公安机关依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a0c77326696_49 : Rule :=
  ⟨"负有安全生产监督管理职责的部门在行政执法过程中，发现生产经营单位和有关人员涉嫌安全生产犯罪的，", "本分句依上下文确定的适用主体", "", "移送公安机关依法处理", .duty⟩
theorem rule_4a0c77326696_49 (e : Evidence) :
    review check_4a0c77326696_49 e = outcome check_4a0c77326696_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a0c77326696_49.context = .yes ∧ e.party check_4a0c77326696_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a0c77326696_49.action = .yes ∧ qualification check_4a0c77326696_49 e = .yes :=
  review_iff check_4a0c77326696_49 e
example : tests check_4a0c77326696_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民应当遵守宪法、法律、法规和规章等有关规定，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3c20823b84a_6 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "", "遵守宪法、法律、法规和规章等有关规定，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_f3c20823b84a_6 (e : Evidence) :
    review check_f3c20823b84a_6 e = outcome check_f3c20823b84a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c20823b84a_6.context = .yes ∧ e.party check_f3c20823b84a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c20823b84a_6.action = .yes ∧ qualification check_f3c20823b84a_6 e = .yes :=
  review_iff check_f3c20823b84a_6 e
example : tests check_f3c20823b84a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第十九条（节选）　宗教院校应当在宗教团体和相关部门的指导下，建立健全招生、教学、学员、治安、消防、公共卫生、食品安全等管理制度，规范办学秩序，提高办学质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3c20823b84a_19 : Rule :=
  ⟨"宗教院校", "本分句依上下文确定的适用主体", "", "在宗教团体和相关部门的指导下，建立健全招生、教学、学员、治安、消防、公共卫生、食品安全等管理制度，规范办学秩序，提高办学质量", .duty⟩
theorem rule_f3c20823b84a_19 (e : Evidence) :
    review check_f3c20823b84a_19 e = outcome check_f3c20823b84a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c20823b84a_19.context = .yes ∧ e.party check_f3c20823b84a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c20823b84a_19.action = .yes ∧ qualification check_f3c20823b84a_19 e = .yes :=
  review_iff check_f3c20823b84a_19 e
example : tests check_f3c20823b84a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十五条（节选）　跨省、市（州）、县（市、区）举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行的参加人数超过一定规模、对社会影响较大的大型宗教活动，应当依法办理审批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3c20823b84a_45 : Rule :=
  ⟨"跨省、市（州）、县（市、区）举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行的参加人数超过一定规模、对社会影响较大的大型宗教活动，", "本分句依上下文确定的适用主体", "依法", "办理审批手续", .duty⟩
theorem rule_f3c20823b84a_45 (e : Evidence) :
    review check_f3c20823b84a_45 e = outcome check_f3c20823b84a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c20823b84a_45.context = .yes ∧ e.party check_f3c20823b84a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c20823b84a_45.action = .yes ∧ qualification check_f3c20823b84a_45 e = .yes :=
  review_iff check_f3c20823b84a_45 e
example : tests check_f3c20823b84a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十条（节选）　地方各级人民代表大会五分之一以上代表提议，经本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团决定，可以临时召集本级人民代表大会会议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_934efe060df5_30 : Rule :=
  ⟨"地方各级人民代表大会五分之一以上代表提议，经本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团决定，", "本分句依上下文确定的适用主体", "", "临时召集本级人民代表大会会议", .choice⟩
theorem rule_934efe060df5_30 (e : Evidence) :
    review check_934efe060df5_30 e = outcome check_934efe060df5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_934efe060df5_30.context = .yes ∧ e.party check_934efe060df5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934efe060df5_30.action = .yes ∧ qualification check_934efe060df5_30 e = .yes :=
  review_iff check_934efe060df5_30 e
example : tests check_934efe060df5_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三十八条（节选）　由选民直接选举的代表候选人的名额，应当多于应选代表名额三分之一至一倍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f133be2ef77_38 : Rule :=
  ⟨"由选民直接选举的代表候选人的名额，", "本分句依上下文确定的适用主体", "", "多于应选代表名额三分之一至一倍", .duty⟩
theorem rule_3f133be2ef77_38 (e : Evidence) :
    review check_3f133be2ef77_38 e = outcome check_3f133be2ef77_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_38.context = .yes ∧ e.party check_3f133be2ef77_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_38.action = .yes ∧ qualification check_3f133be2ef77_38 e = .yes :=
  review_iff check_3f133be2ef77_38 e
example : tests check_3f133be2ef77_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十一条（节选）　如果代表候选人得票数相等，应当就票数相等的候选人再次投票，以得票多的当选。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f133be2ef77_51 : Rule :=
  ⟨"如果代表候选人得票数相等，", "本分句依上下文确定的适用主体", "", "就票数相等的候选人再次投票，以得票多的当选", .duty⟩
theorem rule_3f133be2ef77_51 (e : Evidence) :
    review check_3f133be2ef77_51 e = outcome check_3f133be2ef77_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_51.context = .yes ∧ e.party check_3f133be2ef77_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_51.action = .yes ∧ qualification check_3f133be2ef77_51 e = .yes :=
  review_iff check_3f133be2ef77_51 e
example : tests check_3f133be2ef77_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十四条（节选）　承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f743455ffc4_14 : Rule :=
  ⟨"承包期内，妇女结婚，在新居住地未取得承包地的，发包方", "本分句依上下文确定的适用主体", "", "收回其原承包地", .ban⟩
theorem rule_3f743455ffc4_14 (e : Evidence) :
    review check_3f743455ffc4_14 e = outcome check_3f743455ffc4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f743455ffc4_14.context = .yes ∧ e.party check_3f743455ffc4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f743455ffc4_14.action = .yes ∧ qualification check_3f743455ffc4_14 e = .yes :=
  review_iff check_3f743455ffc4_14 e
example : tests check_3f743455ffc4_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第九条（节选）　多民族居住地区的居民委员会中应当有人数较少的民族的成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e3d8934cd13_9 : Rule :=
  ⟨"多民族居住地区的居民委员会中", "本分句依上下文确定的适用主体", "", "有人数较少的民族的成员", .duty⟩
theorem rule_2e3d8934cd13_9 (e : Evidence) :
    review check_2e3d8934cd13_9 e = outcome check_2e3d8934cd13_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e3d8934cd13_9.context = .yes ∧ e.party check_2e3d8934cd13_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e3d8934cd13_9.action = .yes ∧ qualification check_2e3d8934cd13_9 e = .yes :=
  review_iff check_2e3d8934cd13_9 e
example : tests check_2e3d8934cd13_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十三条（节选）　凡有可能发生污染事故或者其他突发性事件而造成大气污染事故的单位和区域，必须制定应急防范措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3bce4ed058a1_13 : Rule :=
  ⟨"凡有可能发生污染事故或者其他突发性事件而造成大气污染事故的单位和区域，", "本分句依上下文确定的适用主体", "", "制定应急防范措施", .duty⟩
theorem rule_3bce4ed058a1_13 (e : Evidence) :
    review check_3bce4ed058a1_13 e = outcome check_3bce4ed058a1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bce4ed058a1_13.context = .yes ∧ e.party check_3bce4ed058a1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bce4ed058a1_13.action = .yes ∧ qualification check_3bce4ed058a1_13 e = .yes :=
  review_iff check_3bce4ed058a1_13 e
example : tests check_3bce4ed058a1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十二条（节选）　因建筑施工需要在城镇市区内熔化沥青的，必须使用符合环境保护要求的密闭设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3bce4ed058a1_22 : Rule :=
  ⟨"因建筑施工需要在城镇市区内熔化沥青的，", "本分句依上下文确定的适用主体", "", "使用符合环境保护要求的密闭设备", .duty⟩
theorem rule_3bce4ed058a1_22 (e : Evidence) :
    review check_3bce4ed058a1_22 e = outcome check_3bce4ed058a1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bce4ed058a1_22.context = .yes ∧ e.party check_3bce4ed058a1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bce4ed058a1_22.action = .yes ∧ qualification check_3bce4ed058a1_22 e = .yes :=
  review_iff check_3bce4ed058a1_22 e
example : tests check_3bce4ed058a1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十七条（节选）　在土地承包期内，妇女结婚，在新居住地未取得承包土地的，发包方不得收回其原承包土地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dfad5a081c20_27 : Rule :=
  ⟨"在土地承包期内，妇女结婚，在新居住地未取得承包土地的，发包方", "本分句依上下文确定的适用主体", "", "收回其原承包土地", .ban⟩
theorem rule_dfad5a081c20_27 (e : Evidence) :
    review check_dfad5a081c20_27 e = outcome check_dfad5a081c20_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfad5a081c20_27.context = .yes ∧ e.party check_dfad5a081c20_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfad5a081c20_27.action = .yes ∧ qualification check_dfad5a081c20_27 e = .yes :=
  review_iff check_dfad5a081c20_27 e
example : tests check_dfad5a081c20_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十九条（节选）　丧偶、离婚妇女有再婚和不再婚的自由，任何人不得干涉。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dfad5a081c20_29 : Rule :=
  ⟨"丧偶、离婚妇女有再婚和不再婚的自由，任何人", "本分句依上下文确定的适用主体", "", "干涉", .ban⟩
theorem rule_dfad5a081c20_29 (e : Evidence) :
    review check_dfad5a081c20_29 e = outcome check_dfad5a081c20_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfad5a081c20_29.context = .yes ∧ e.party check_dfad5a081c20_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfad5a081c20_29.action = .yes ∧ qualification check_dfad5a081c20_29 e = .yes :=
  review_iff check_dfad5a081c20_29 e
example : tests check_dfad5a081c20_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第六条（节选）　工会应当加强思想政治引领，培育和践行社会主义核心价值观，以铸牢中华民族共同体意识为主线，弘扬劳模精神、劳动精神、工匠精神，团结引领职工在打造生态文明高地、建设产业“四地”、促进民族团结进步中发挥主力军作用，推动本省经济社会高质量发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_caa763980188_6 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "加强思想政治引领，培育和践行社会主义核心价值观，以铸牢中华民族共同体意识为主线，弘扬劳模精神、劳动精神、工匠精神，团结引领职工在打造生态文明高地、建设产业“四地”、促进民族团结进步中发挥主力军作用，推动本省经济社会高质量发展", .duty⟩
theorem rule_caa763980188_6 (e : Evidence) :
    review check_caa763980188_6 e = outcome check_caa763980188_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_caa763980188_6.context = .yes ∧ e.party check_caa763980188_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caa763980188_6.action = .yes ∧ qualification check_caa763980188_6 e = .yes :=
  review_iff check_caa763980188_6 e
example : tests check_caa763980188_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十三条（节选）　实行婚前医学检查的地区，准备结婚的男女双方应当到医疗保健机构进行婚前医学检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fb228e6e27c_13 : Rule :=
  ⟨"实行婚前医学检查的地区，准备结婚的男女双方", "本分句依上下文确定的适用主体", "", "到医疗保健机构进行婚前医学检查", .duty⟩
theorem rule_6fb228e6e27c_13 (e : Evidence) :
    review check_6fb228e6e27c_13 e = outcome check_6fb228e6e27c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fb228e6e27c_13.context = .yes ∧ e.party check_6fb228e6e27c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fb228e6e27c_13.action = .yes ∧ qualification check_6fb228e6e27c_13 e = .yes :=
  review_iff check_6fb228e6e27c_13 e
example : tests check_6fb228e6e27c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十五条（节选）　享受最低生活保障待遇的城镇居民和农村、牧区易返贫致贫人口的新生儿进行疾病筛查，可以减免费用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fb228e6e27c_25 : Rule :=
  ⟨"享受最低生活保障待遇的城镇居民和农村、牧区易返贫致贫人口的新生儿进行疾病筛查，", "本分句依上下文确定的适用主体", "", "减免费用", .choice⟩
theorem rule_6fb228e6e27c_25 (e : Evidence) :
    review check_6fb228e6e27c_25 e = outcome check_6fb228e6e27c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fb228e6e27c_25.context = .yes ∧ e.party check_6fb228e6e27c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fb228e6e27c_25.action = .yes ∧ qualification check_6fb228e6e27c_25 e = .yes :=
  review_iff check_6fb228e6e27c_25 e
example : tests check_6fb228e6e27c_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第二十六条（节选）　县级以上人民政府生态环境部门和住房城乡建设、卫生健康、水行政管理等部门，应当在各自职责范围内，加强饮用水水质管理，保护饮用水水源，防治水源枯竭和饮用水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df3cae04d503_26 : Rule :=
  ⟨"县级以上人民政府生态环境部门和住房城乡建设、卫生健康、水行政管理等部门，", "本分句依上下文确定的适用主体", "", "在各自职责范围内，加强饮用水水质管理，保护饮用水水源，防治水源枯竭和饮用水污染", .duty⟩
theorem rule_df3cae04d503_26 (e : Evidence) :
    review check_df3cae04d503_26 e = outcome check_df3cae04d503_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_df3cae04d503_26.context = .yes ∧ e.party check_df3cae04d503_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df3cae04d503_26.action = .yes ∧ qualification check_df3cae04d503_26 e = .yes :=
  review_iff check_df3cae04d503_26 e
example : tests check_df3cae04d503_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第九条（节选）　经省公安部门批准，渔政监督管理机构可以在交通要道设立检查站，查处非法捕捞和运销活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f29f0a6fec_9 : Rule :=
  ⟨"经省公安部门批准", "渔政监督管理机构", "", "在交通要道设立检查站，查处非法捕捞和运销活动", .choice⟩
theorem rule_a0f29f0a6fec_9 (e : Evidence) :
    review check_a0f29f0a6fec_9 e = outcome check_a0f29f0a6fec_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f29f0a6fec_9.context = .yes ∧ e.party check_a0f29f0a6fec_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f29f0a6fec_9.action = .yes ∧ qualification check_a0f29f0a6fec_9 e = .yes :=
  review_iff check_a0f29f0a6fec_9 e
example : tests check_a0f29f0a6fec_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十三条（节选）　根据国家对水域利用的统一安排，县级以上人民政府可以将全民所有的水面承包给单位和个人从事养殖生产，核发养殖使用证；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f29f0a6fec_13 : Rule :=
  ⟨"根据国家对水域利用的统一安排", "县级以上人民政府", "", "将全民所有的水面承包给单位和个人从事养殖生产，核发养殖使用证", .choice⟩
theorem rule_a0f29f0a6fec_13 (e : Evidence) :
    review check_a0f29f0a6fec_13 e = outcome check_a0f29f0a6fec_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f29f0a6fec_13.context = .yes ∧ e.party check_a0f29f0a6fec_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f29f0a6fec_13.action = .yes ∧ qualification check_a0f29f0a6fec_13 e = .yes :=
  review_iff check_a0f29f0a6fec_13 e
example : tests check_a0f29f0a6fec_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十九条（节选）　因养殖、科研等特殊需要，在禁渔期、禁渔区作业，使用禁用的渔具、渔法，捕捞名贵水生动物必须经省渔业行政主管部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f29f0a6fec_29 : Rule :=
  ⟨"因养殖、科研等特殊需要，在禁渔期、禁渔区作业，使用禁用的渔具、渔法，捕捞名贵水生动物", "本分句依上下文确定的适用主体", "", "经省渔业行政主管部门批准", .duty⟩
theorem rule_a0f29f0a6fec_29 (e : Evidence) :
    review check_a0f29f0a6fec_29 e = outcome check_a0f29f0a6fec_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f29f0a6fec_29.context = .yes ∧ e.party check_a0f29f0a6fec_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f29f0a6fec_29.action = .yes ∧ qualification check_a0f29f0a6fec_29 e = .yes :=
  review_iff check_a0f29f0a6fec_29 e
example : tests check_a0f29f0a6fec_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第八条（节选）　县级以上人民政府卫生健康主管部门应当会同工会、共青团、妇联等社会团体推动、指导献血志愿服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb302f924219_8 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "县级以上人民政府卫生健康主管部门", "", "会同工会、共青团、妇联等社会团体推动、指导献血志愿服务", .duty⟩
theorem rule_cb302f924219_8 (e : Evidence) :
    review check_cb302f924219_8 e = outcome check_cb302f924219_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb302f924219_8.context = .yes ∧ e.party check_cb302f924219_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb302f924219_8.action = .yes ∧ qualification check_cb302f924219_8 e = .yes :=
  review_iff check_cb302f924219_8 e
example : tests check_cb302f924219_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十二条（节选）　获得国家献血奉献奖的公民，在非营利性医疗机构就诊时，应当给予其医疗费用减免优待，提供便利服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb302f924219_22 : Rule :=
  ⟨"获得国家献血奉献奖的公民，在非营利性医疗机构就诊时，", "本分句依上下文确定的适用主体", "", "给予其医疗费用减免优待，提供便利服务", .duty⟩
theorem rule_cb302f924219_22 (e : Evidence) :
    review check_cb302f924219_22 e = outcome check_cb302f924219_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb302f924219_22.context = .yes ∧ e.party check_cb302f924219_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb302f924219_22.action = .yes ∧ qualification check_cb302f924219_22 e = .yes :=
  review_iff check_cb302f924219_22 e
example : tests check_cb302f924219_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第五条（节选）　有瓦斯突出危险的矿井，应当装备瓦斯监测装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92ee84967417_5 : Rule :=
  ⟨"有瓦斯突出危险的矿井，", "本分句依上下文确定的适用主体", "", "装备瓦斯监测装置", .duty⟩
theorem rule_92ee84967417_5 (e : Evidence) :
    review check_92ee84967417_5 e = outcome check_92ee84967417_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ee84967417_5.context = .yes ∧ e.party check_92ee84967417_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ee84967417_5.action = .yes ∧ qualification check_92ee84967417_5 e = .yes :=
  review_iff check_92ee84967417_5 e
example : tests check_92ee84967417_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十七条（节选）　红十字会接收的捐赠物资，公安、公路、铁路、民航、海关、邮政、银行等部门应当优先办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47495c5b81e5_17 : Rule :=
  ⟨"红十字会接收的捐赠物资", "公安、公路、铁路、民航、海关、邮政、银行等部门", "优先", "办理相关手续", .duty⟩
theorem rule_47495c5b81e5_17 (e : Evidence) :
    review check_47495c5b81e5_17 e = outcome check_47495c5b81e5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_47495c5b81e5_17.context = .yes ∧ e.party check_47495c5b81e5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47495c5b81e5_17.action = .yes ∧ qualification check_47495c5b81e5_17 e = .yes :=
  review_iff check_47495c5b81e5_17 e
example : tests check_47495c5b81e5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第十六条（节选）　从事体育比赛等活动的车辆，需要悬挂机动车号牌以外的专用号牌的，其主办单位或者主管机构应当经省公安机关交通管理部门批准，在规定的时间和道路上行驶，并随车携带原车牌和行驶证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_066e86fbdc3a_16 : Rule :=
  ⟨"从事体育比赛等活动的车辆，需要悬挂机动车号牌以外的专用号牌的", "其主办单位或者主管机构", "", "经省公安机关交通管理部门批准，在规定的时间和道路上行驶，并随车携带原车牌和行驶证", .duty⟩
theorem rule_066e86fbdc3a_16 (e : Evidence) :
    review check_066e86fbdc3a_16 e = outcome check_066e86fbdc3a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_16.context = .yes ∧ e.party check_066e86fbdc3a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_16.action = .yes ∧ qualification check_066e86fbdc3a_16 e = .yes :=
  review_iff check_066e86fbdc3a_16 e
example : tests check_066e86fbdc3a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十七条（节选）　道路交叉路口，学校、幼儿园、医院、养老院门前的道路以及行人横过道路较为集中的路段，应当科学合理设置交通信号灯、人行横道、过街天桥或者过街地下通道。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_066e86fbdc3a_27 : Rule :=
  ⟨"道路交叉路口，学校、幼儿园、医院、养老院门前的道路以及行人横过道路较为集中的路段，", "本分句依上下文确定的适用主体", "", "科学合理设置交通信号灯、人行横道、过街天桥或者过街地下通道", .duty⟩
theorem rule_066e86fbdc3a_27 (e : Evidence) :
    review check_066e86fbdc3a_27 e = outcome check_066e86fbdc3a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_27.context = .yes ∧ e.party check_066e86fbdc3a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_27.action = .yes ∧ qualification check_066e86fbdc3a_27 e = .yes :=
  review_iff check_066e86fbdc3a_27 e
example : tests check_066e86fbdc3a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五十条（节选）　处理交通事故所需的检验、鉴定项目，属公安机关交通管理部门承担的，不得向当事人收取费用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_066e86fbdc3a_50 : Rule :=
  ⟨"处理交通事故所需的检验、鉴定项目，属公安机关交通管理部门承担的，", "本分句依上下文确定的适用主体", "", "向当事人收取费用", .ban⟩
theorem rule_066e86fbdc3a_50 (e : Evidence) :
    review check_066e86fbdc3a_50 e = outcome check_066e86fbdc3a_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_50.context = .yes ∧ e.party check_066e86fbdc3a_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_50.action = .yes ∧ qualification check_066e86fbdc3a_50 e = .yes :=
  review_iff check_066e86fbdc3a_50 e
example : tests check_066e86fbdc3a_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五十六条（节选）　公安机关交通管理部门及其交通警察实施道路交通安全管理，应当宣传道路交通安全法律、法规，依据法定的职权和程序，公开办事制度，简化办事手续，做到公正、严格、文明、高效。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_066e86fbdc3a_56 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察实施道路交通安全管理，", "本分句依上下文确定的适用主体", "", "宣传道路交通安全法律、法规，依据法定的职权和程序，公开办事制度，简化办事手续，做到公正、严格、文明、高效", .duty⟩
theorem rule_066e86fbdc3a_56 (e : Evidence) :
    review check_066e86fbdc3a_56 e = outcome check_066e86fbdc3a_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_56.context = .yes ∧ e.party check_066e86fbdc3a_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_56.action = .yes ∧ qualification check_066e86fbdc3a_56 e = .yes :=
  review_iff check_066e86fbdc3a_56 e
example : tests check_066e86fbdc3a_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六十四条（节选）　公安机关交通管理部门及其交通警察对道路交通安全违法行为，应当及时纠正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_066e86fbdc3a_64 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察对道路交通安全违法行为，", "本分句依上下文确定的适用主体", "", "及时纠正", .duty⟩
theorem rule_066e86fbdc3a_64 (e : Evidence) :
    review check_066e86fbdc3a_64 e = outcome check_066e86fbdc3a_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_64.context = .yes ∧ e.party check_066e86fbdc3a_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_64.action = .yes ∧ qualification check_066e86fbdc3a_64 e = .yes :=
  review_iff check_066e86fbdc3a_64 e
example : tests check_066e86fbdc3a_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十二条（节选）　对依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50a0708a700a_12 : Rule :=
  ⟨"对依法举行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序", .duty⟩
theorem rule_50a0708a700a_12 (e : Evidence) :
    review check_50a0708a700a_12 e = outcome check_50a0708a700a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_50a0708a700a_12.context = .yes ∧ e.party check_50a0708a700a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50a0708a700a_12.action = .yes ∧ qualification check_50a0708a700a_12 e = .yes :=
  review_iff check_50a0708a700a_12 e
example : tests check_50a0708a700a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十七条（节选）　集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50a0708a700a_17 : Rule :=
  ⟨"集会、游行、示威", "本分句依上下文确定的适用主体", "", "按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平进行", .duty⟩
theorem rule_50a0708a700a_17 (e : Evidence) :
    review check_50a0708a700a_17 e = outcome check_50a0708a700a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_50a0708a700a_17.context = .yes ∧ e.party check_50a0708a700a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50a0708a700a_17.action = .yes ∧ qualification check_50a0708a700a_17 e = .yes :=
  review_iff check_50a0708a700a_17 e
example : tests check_50a0708a700a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十八条（节选）　因户外广告经营者或发布者的过错，导致户外广告或者户外广告专用设施坠落、倒塌等，造成他人人身伤害的，经营者或者发布者应当依法承担民事责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0466b24a3275_28 : Rule :=
  ⟨"因户外广告经营者或发布者的过错，导致户外广告或者户外广告专用设施坠落、倒塌等，造成他人人身伤害的，经营者或者发布者", "本分句依上下文确定的适用主体", "依法", "承担民事责任", .duty⟩
theorem rule_0466b24a3275_28 (e : Evidence) :
    review check_0466b24a3275_28 e = outcome check_0466b24a3275_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0466b24a3275_28.context = .yes ∧ e.party check_0466b24a3275_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0466b24a3275_28.action = .yes ∧ qualification check_0466b24a3275_28 e = .yes :=
  review_iff check_0466b24a3275_28 e
example : tests check_0466b24a3275_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十五条（节选）　旅游景区景点应当明示优惠政策，对残疾人、老年人、未成年人、现役军人、全日制在校学生以及其他符合条件的旅游者依照法律、法规和有关规定实行门票减免。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b7d01b36648_35 : Rule :=
  ⟨"旅游景区景点", "本分句依上下文确定的适用主体", "", "明示优惠政策，对残疾人、老年人、未成年人、现役军人、全日制在校学生以及其他符合条件的旅游者依照法律、法规和有关规定实行门票减免", .duty⟩
theorem rule_6b7d01b36648_35 (e : Evidence) :
    review check_6b7d01b36648_35 e = outcome check_6b7d01b36648_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b7d01b36648_35.context = .yes ∧ e.party check_6b7d01b36648_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b7d01b36648_35.action = .yes ∧ qualification check_6b7d01b36648_35 e = .yes :=
  review_iff check_6b7d01b36648_35 e
example : tests check_6b7d01b36648_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十条（节选）　依法进行查询的单位和个人应当对相关记录信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6fcc620bbf9_50 : Rule :=
  ⟨"依法进行查询的单位和个人", "依法进行查询的单位和个人", "", "对相关记录信息予以保密", .duty⟩
theorem rule_d6fcc620bbf9_50 (e : Evidence) :
    review check_d6fcc620bbf9_50 e = outcome check_d6fcc620bbf9_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6fcc620bbf9_50.context = .yes ∧ e.party check_d6fcc620bbf9_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6fcc620bbf9_50.action = .yes ∧ qualification check_d6fcc620bbf9_50 e = .yes :=
  review_iff check_d6fcc620bbf9_50 e
example : tests check_d6fcc620bbf9_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十七条（节选）　从事档案服务的企业，应当依法具备相关条件、资质要求，遵守有关安全保密规定，并接受档案主管部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe9300b3a859_17 : Rule :=
  ⟨"从事档案服务的企业，", "本分句依上下文确定的适用主体", "依法", "具备相关条件、资质要求，遵守有关安全保密规定，并接受档案主管部门的监督检查", .duty⟩
theorem rule_fe9300b3a859_17 (e : Evidence) :
    review check_fe9300b3a859_17 e = outcome check_fe9300b3a859_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe9300b3a859_17.context = .yes ∧ e.party check_fe9300b3a859_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe9300b3a859_17.action = .yes ∧ qualification check_fe9300b3a859_17 e = .yes :=
  review_iff check_fe9300b3a859_17 e
example : tests check_fe9300b3a859_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第八条（节选）　民用机场属于公共基础设施，应当依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a87929740bc3_8 : Rule :=
  ⟨"民用机场属于公共基础设施，", "本分句依上下文确定的适用主体", "依法", "予以保护", .duty⟩
theorem rule_a87929740bc3_8 (e : Evidence) :
    review check_a87929740bc3_8 e = outcome check_a87929740bc3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a87929740bc3_8.context = .yes ∧ e.party check_a87929740bc3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a87929740bc3_8.action = .yes ∧ qualification check_a87929740bc3_8 e = .yes :=
  review_iff check_a87929740bc3_8 e
example : tests check_a87929740bc3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第九条（节选）　运输机场的规划、建设应当符合全国民用机场布局和建设规划以及国家有关标准和规范，并按照国家有关规定办理审批、核准、备案和验收手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a87929740bc3_9 : Rule :=
  ⟨"运输机场的规划、建设", "运输机场的规划、建设", "", "符合全国民用机场布局和建设规划以及国家有关标准和规范，并按照国家有关规定办理审批、核准、备案和验收手续", .duty⟩
theorem rule_a87929740bc3_9 (e : Evidence) :
    review check_a87929740bc3_9 e = outcome check_a87929740bc3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a87929740bc3_9.context = .yes ∧ e.party check_a87929740bc3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a87929740bc3_9.action = .yes ∧ qualification check_a87929740bc3_9 e = .yes :=
  review_iff check_a87929740bc3_9 e
example : tests check_a87929740bc3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十四条（节选）　在运输机场内散发广告、宣传品，开展募捐活动，拍摄影视片，举办展销会、促销会、文娱、体育等活动，应当征得机场管理机构同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a87929740bc3_34 : Rule :=
  ⟨"在运输机场内散发广告、宣传品，开展募捐活动，拍摄影视片，举办展销会、促销会、文娱、体育等活动，", "本分句依上下文确定的适用主体", "", "征得机场管理机构同意", .duty⟩
theorem rule_a87929740bc3_34 (e : Evidence) :
    review check_a87929740bc3_34 e = outcome check_a87929740bc3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a87929740bc3_34.context = .yes ∧ e.party check_a87929740bc3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a87929740bc3_34.action = .yes ∧ qualification check_a87929740bc3_34 e = .yes :=
  review_iff check_a87929740bc3_34 e
example : tests check_a87929740bc3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第二条（节选）　在本省行政区域内从事气象探测监测、预报预警、服务，气象灾害防御，气候资源开发利用和保护，气象科学技术研究和气象工作管理等活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88d50fc3e043_2 : Rule :=
  ⟨"在本省行政区域内从事气象探测监测、预报预警、服务，气象灾害防御，气候资源开发利用和保护，气象科学技术研究和气象工作管理等活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_88d50fc3e043_2 (e : Evidence) :
    review check_88d50fc3e043_2 e = outcome check_88d50fc3e043_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_88d50fc3e043_2.context = .yes ∧ e.party check_88d50fc3e043_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88d50fc3e043_2.action = .yes ∧ qualification check_88d50fc3e043_2 e = .yes :=
  review_iff check_88d50fc3e043_2 e
example : tests check_88d50fc3e043_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第二十七条（节选）　雷电防护装置检测单位应当按照国家有关标准和规范，进行雷电防护装置检测，对检测结果负责，并接受当地气象主管机构的抽检。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88d50fc3e043_27 : Rule :=
  ⟨"雷电防护装置检测单位", "雷电防护装置检测单位", "", "按照国家有关标准和规范，进行雷电防护装置检测，对检测结果负责，并接受当地气象主管机构的抽检", .duty⟩
theorem rule_88d50fc3e043_27 (e : Evidence) :
    review check_88d50fc3e043_27 e = outcome check_88d50fc3e043_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_88d50fc3e043_27.context = .yes ∧ e.party check_88d50fc3e043_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88d50fc3e043_27.action = .yes ∧ qualification check_88d50fc3e043_27 e = .yes :=
  review_iff check_88d50fc3e043_27 e
example : tests check_88d50fc3e043_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十八条（节选）　气象灾害发生地的乡（镇）人民政府、村（居）民委员会、社区应当组织群众开展自救互救，协助县级以上人民政府维护社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6da46b3c6fbf_38 : Rule :=
  ⟨"气象灾害发生地的乡（镇）人民政府、村（居）民委员会、社区", "本分句依上下文确定的适用主体", "", "组织群众开展自救互救，协助县级以上人民政府维护社会秩序", .duty⟩
theorem rule_6da46b3c6fbf_38 (e : Evidence) :
    review check_6da46b3c6fbf_38 e = outcome check_6da46b3c6fbf_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6da46b3c6fbf_38.context = .yes ∧ e.party check_6da46b3c6fbf_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6da46b3c6fbf_38.action = .yes ∧ qualification check_6da46b3c6fbf_38 e = .yes :=
  review_iff check_6da46b3c6fbf_38 e
example : tests check_6da46b3c6fbf_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十三条（节选）　依法建立单位专职消防队，可以采取一个单位自建或者多个单位联建等形式组建，所需经费由组建单位承担。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_355d2b53d59e_43 : Rule :=
  ⟨"依法建立单位专职消防队，", "本分句依上下文确定的适用主体", "", "采取一个单位自建或者多个单位联建等形式组建，所需经费由组建单位承担", .choice⟩
theorem rule_355d2b53d59e_43 (e : Evidence) :
    review check_355d2b53d59e_43 e = outcome check_355d2b53d59e_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_355d2b53d59e_43.context = .yes ∧ e.party check_355d2b53d59e_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_355d2b53d59e_43.action = .yes ∧ qualification check_355d2b53d59e_43 e = .yes :=
  review_iff check_355d2b53d59e_43 e
example : tests check_355d2b53d59e_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第六条（节选）　专门生产经营清真食品的个体工商户，应当是有清真饮食习惯的少数民族人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4a70640f0d7_6 : Rule :=
  ⟨"专门生产经营清真食品的个体工商户，", "本分句依上下文确定的适用主体", "", "是有清真饮食习惯的少数民族人员", .duty⟩
theorem rule_f4a70640f0d7_6 (e : Evidence) :
    review check_f4a70640f0d7_6 e = outcome check_f4a70640f0d7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4a70640f0d7_6.context = .yes ∧ e.party check_f4a70640f0d7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4a70640f0d7_6.action = .yes ∧ qualification check_f4a70640f0d7_6 e = .yes :=
  review_iff check_f4a70640f0d7_6 e
example : tests check_f4a70640f0d7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第二十条（节选）　勘探、采矿、开采地下水和兴建地下工程，必须采取防护性措施，防止污染地下水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_886bc59cec07_20 : Rule :=
  ⟨"勘探、采矿、开采地下水和兴建地下工程，", "本分句依上下文确定的适用主体", "", "采取防护性措施，防止污染地下水", .duty⟩
theorem rule_886bc59cec07_20 (e : Evidence) :
    review check_886bc59cec07_20 e = outcome check_886bc59cec07_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_886bc59cec07_20.context = .yes ∧ e.party check_886bc59cec07_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_886bc59cec07_20.action = .yes ∧ qualification check_886bc59cec07_20 e = .yes :=
  review_iff check_886bc59cec07_20 e
example : tests check_886bc59cec07_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十二条（节选）　对违背科学发展要求、造成生态环境和资源严重破坏的人民政府及有关部门、产业园区主要负责人、直接负责的主管人员和其他直接责任人员，应当依法依规严格追究责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d11045ed66cf_22 : Rule :=
  ⟨"对违背科学发展要求、造成生态环境和资源严重破坏的人民政府及有关部门、产业园区主要负责人、直接负责的主管人员和其他直接责任人员，", "本分句依上下文确定的适用主体", "依法", "依规严格追究责任", .duty⟩
theorem rule_d11045ed66cf_22 (e : Evidence) :
    review check_d11045ed66cf_22 e = outcome check_d11045ed66cf_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d11045ed66cf_22.context = .yes ∧ e.party check_d11045ed66cf_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d11045ed66cf_22.action = .yes ∧ qualification check_d11045ed66cf_22 e = .yes :=
  review_iff check_d11045ed66cf_22 e
example : tests check_d11045ed66cf_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十九条（节选）　商场、医院、广场、公园、机场、车站、风景名胜区等公共场所经营和管理单位，应当通过宣传栏、橱窗、电子屏幕等设施宣传社会科学知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d4de8d3b67a_19 : Rule :=
  ⟨"商场、医院、广场、公园、机场、车站、风景名胜区等公共场所经营和管理单位，", "本分句依上下文确定的适用主体", "", "通过宣传栏、橱窗、电子屏幕等设施宣传社会科学知识", .duty⟩
theorem rule_5d4de8d3b67a_19 (e : Evidence) :
    review check_5d4de8d3b67a_19 e = outcome check_5d4de8d3b67a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d4de8d3b67a_19.context = .yes ∧ e.party check_5d4de8d3b67a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d4de8d3b67a_19.action = .yes ∧ qualification check_5d4de8d3b67a_19 e = .yes :=
  review_iff check_5d4de8d3b67a_19 e
example : tests check_5d4de8d3b67a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十二条（节选）　各级人民政府和有关部门应当建立举报奖励和保密制度，对举报人的信息予以保密，依法保护举报人，对举报有功的单位和个人给予表彰和奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc3f6704bba5_12 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "建立举报奖励和保密制度，对举报人的信息予以保密，依法保护举报人，对举报有功的单位和个人给予表彰和奖励", .duty⟩
theorem rule_dc3f6704bba5_12 (e : Evidence) :
    review check_dc3f6704bba5_12 e = outcome check_dc3f6704bba5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc3f6704bba5_12.context = .yes ∧ e.party check_dc3f6704bba5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc3f6704bba5_12.action = .yes ∧ qualification check_dc3f6704bba5_12 e = .yes :=
  review_iff check_dc3f6704bba5_12 e
example : tests check_dc3f6704bba5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十四条（节选）　学校等教育机构应当把科普教育纳入素质教育内容，通过实验教学、现代教育技术、实践课以及夏令营等途径，开展青少年科普活动，培养青少年的科学兴趣，提高青少年的科学素养、思维能力、实践能力和创造能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c0ae4883950_14 : Rule :=
  ⟨"学校等教育机构", "学校等教育机构", "", "把科普教育纳入素质教育内容，通过实验教学、现代教育技术、实践课以及夏令营等途径，开展青少年科普活动，培养青少年的科学兴趣，提高青少年的科学素养、思维能力、实践能力和创造能力", .duty⟩
theorem rule_1c0ae4883950_14 (e : Evidence) :
    review check_1c0ae4883950_14 e = outcome check_1c0ae4883950_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c0ae4883950_14.context = .yes ∧ e.party check_1c0ae4883950_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c0ae4883950_14.action = .yes ∧ qualification check_1c0ae4883950_14 e = .yes :=
  review_iff check_1c0ae4883950_14 e
example : tests check_1c0ae4883950_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十五条（节选）　城市街道办事处、居民委员会，应当在本辖区内开展环境保护、节约资源、公共卫生、疾病预防、健康保健、优生优育、安全自救以及再就业职业技能等相关科学技术知识的宣传和培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c0ae4883950_15 : Rule :=
  ⟨"城市街道办事处、居民委员会，", "本分句依上下文确定的适用主体", "", "在本辖区内开展环境保护、节约资源、公共卫生、疾病预防、健康保健、优生优育、安全自救以及再就业职业技能等相关科学技术知识的宣传和培训", .duty⟩
theorem rule_1c0ae4883950_15 (e : Evidence) :
    review check_1c0ae4883950_15 e = outcome check_1c0ae4883950_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c0ae4883950_15.context = .yes ∧ e.party check_1c0ae4883950_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c0ae4883950_15.action = .yes ∧ qualification check_1c0ae4883950_15 e = .yes :=
  review_iff check_1c0ae4883950_15 e
example : tests check_1c0ae4883950_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十六条（节选）　县级以上人民政府应当逐步提高财政科技经费投入总体水平，保证财政科技经费投入增长幅度高于同级财政经常性收入的增长幅度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_522700cae99f_46 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "逐步提高财政科技经费投入总体水平，保证财政科技经费投入增长幅度高于同级财政经常性收入的增长幅度", .duty⟩
theorem rule_522700cae99f_46 (e : Evidence) :
    review check_522700cae99f_46 e = outcome check_522700cae99f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_522700cae99f_46.context = .yes ∧ e.party check_522700cae99f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_522700cae99f_46.action = .yes ∧ qualification check_522700cae99f_46 e = .yes :=
  review_iff check_522700cae99f_46 e
example : tests check_522700cae99f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十九条（节选）　开发绿化“四荒”地，必须坚持合理规划、治理开发与绿化建设相结合、以小流域为单元进行综合治理的原则，恢复和建设林草植被，改善生态环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485e4db4bdc5_19 : Rule :=
  ⟨"开发绿化“四荒”地，", "本分句依上下文确定的适用主体", "", "坚持合理规划、治理开发与绿化建设相结合、以小流域为单元进行综合治理的原则，恢复和建设林草植被，改善生态环境", .duty⟩
theorem rule_485e4db4bdc5_19 (e : Evidence) :
    review check_485e4db4bdc5_19 e = outcome check_485e4db4bdc5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_485e4db4bdc5_19.context = .yes ∧ e.party check_485e4db4bdc5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485e4db4bdc5_19.action = .yes ∧ qualification check_485e4db4bdc5_19 e = .yes :=
  review_iff check_485e4db4bdc5_19 e
example : tests check_485e4db4bdc5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十一条（节选）　纳入绿化规划的“四荒”地，必须按规划进行绿化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485e4db4bdc5_21 : Rule :=
  ⟨"纳入绿化规划的“四荒”地，", "本分句依上下文确定的适用主体", "", "按规划进行绿化", .duty⟩
theorem rule_485e4db4bdc5_21 (e : Evidence) :
    review check_485e4db4bdc5_21 e = outcome check_485e4db4bdc5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_485e4db4bdc5_21.context = .yes ∧ e.party check_485e4db4bdc5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485e4db4bdc5_21.action = .yes ∧ qualification check_485e4db4bdc5_21 e = .yes :=
  review_iff check_485e4db4bdc5_21 e
example : tests check_485e4db4bdc5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第三十六条（节选）　道路运输发生重特大安全责任事故的客运经营者，自事故发生之日起一年内不得申请新增班线。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b44766a6920_36 : Rule :=
  ⟨"道路运输发生重特大安全责任事故的客运经营者，自事故发生之日起一年内", "本分句依上下文确定的适用主体", "", "申请新增班线", .ban⟩
theorem rule_2b44766a6920_36 (e : Evidence) :
    review check_2b44766a6920_36 e = outcome check_2b44766a6920_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_36.context = .yes ∧ e.party check_2b44766a6920_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_36.action = .yes ∧ qualification check_2b44766a6920_36 e = .yes :=
  review_iff check_2b44766a6920_36 e
example : tests check_2b44766a6920_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四十四条（节选）　因搬运装卸经营者的过错，造成货损、货差和货物灭失的，应当依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b44766a6920_44 : Rule :=
  ⟨"因搬运装卸经营者的过错，造成货损、货差和货物灭失的，", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_2b44766a6920_44 (e : Evidence) :
    review check_2b44766a6920_44 e = outcome check_2b44766a6920_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_44.context = .yes ∧ e.party check_2b44766a6920_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_44.action = .yes ∧ qualification check_2b44766a6920_44 e = .yes :=
  review_iff check_2b44766a6920_44 e
example : tests check_2b44766a6920_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第三十六条（节选）　邮政企业、快递企业发现禁寄限寄物品，应当及时报告邮政管理、公安、国家安全、海关等有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66dc5d6ff3a0_36 : Rule :=
  ⟨"邮政企业、快递企业发现禁寄限寄物品，", "本分句依上下文确定的适用主体", "及时", "报告邮政管理、公安、国家安全、海关等有关部门", .duty⟩
theorem rule_66dc5d6ff3a0_36 (e : Evidence) :
    review check_66dc5d6ff3a0_36 e = outcome check_66dc5d6ff3a0_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_66dc5d6ff3a0_36.context = .yes ∧ e.party check_66dc5d6ff3a0_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66dc5d6ff3a0_36.action = .yes ∧ qualification check_66dc5d6ff3a0_36 e = .yes :=
  review_iff check_66dc5d6ff3a0_36 e
example : tests check_66dc5d6ff3a0_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第八条（节选）　县级以上人民政府野生动物保护主管部门按照国家有关规定根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过环境容量的物种，可以采取迁地保护、猎捕等种群调控措施，保障人身财产安全、生态安全和农业生产。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3080f840915f_8 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门按照国家有关规定根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过环境容量的物种，", "本分句依上下文确定的适用主体", "", "采取迁地保护、猎捕等种群调控措施，保障人身财产安全、生态安全和农业生产", .choice⟩
theorem rule_3080f840915f_8 (e : Evidence) :
    review check_3080f840915f_8 e = outcome check_3080f840915f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3080f840915f_8.context = .yes ∧ e.party check_3080f840915f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3080f840915f_8.action = .yes ∧ qualification check_3080f840915f_8 e = .yes :=
  review_iff check_3080f840915f_8 e
example : tests check_3080f840915f_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十六条（节选）　野外观察、拍摄野生动物不得惊扰其正常栖息。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3080f840915f_16 : Rule :=
  ⟨"野外观察、拍摄野生动物", "本分句依上下文确定的适用主体", "", "惊扰其正常栖息", .ban⟩
theorem rule_3080f840915f_16 (e : Evidence) :
    review check_3080f840915f_16 e = outcome check_3080f840915f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3080f840915f_16.context = .yes ∧ e.party check_3080f840915f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3080f840915f_16.action = .yes ∧ qualification check_3080f840915f_16 e = .yes :=
  review_iff check_3080f840915f_16 e
example : tests check_3080f840915f_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第五条（节选）　非物质文化遗产保护应当以社会主义核心价值观为引领，注重真实性、整体性、传承性，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府负责、部门协同、社会参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c83bb455641_5 : Rule :=
  ⟨"非物质文化遗产保护", "非物质文化遗产保护", "", "以社会主义核心价值观为引领，注重真实性、整体性、传承性，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府负责、部门协同、社会参与的原则", .duty⟩
theorem rule_5c83bb455641_5 (e : Evidence) :
    review check_5c83bb455641_5 e = outcome check_5c83bb455641_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c83bb455641_5.context = .yes ∧ e.party check_5c83bb455641_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c83bb455641_5.action = .yes ∧ qualification check_5c83bb455641_5 e = .yes :=
  review_iff check_5c83bb455641_5 e
example : tests check_5c83bb455641_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十九条（节选）　上下级分成的非税收入，按照就地缴款、分级划解、及时结算的原则，由县级以上人民政府财政部门通过非税收入账户定期划解、结算，不得隐瞒、截留、滞留、挪用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a90a90ede142_19 : Rule :=
  ⟨"上下级分成的非税收入，按照就地缴款、分级划解、及时结算的原则，由县级以上人民政府财政部门通过非税收入账户定期划解、结算，", "本分句依上下文确定的适用主体", "", "隐瞒、截留、滞留、挪用", .ban⟩
theorem rule_a90a90ede142_19 (e : Evidence) :
    review check_a90a90ede142_19 e = outcome check_a90a90ede142_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a90a90ede142_19.context = .yes ∧ e.party check_a90a90ede142_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a90a90ede142_19.action = .yes ∧ qualification check_a90a90ede142_19 e = .yes :=
  review_iff check_a90a90ede142_19 e
example : tests check_a90a90ede142_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十条（节选）　各部门、各单位对预算执行与绩效目标偏离较大、已经或者预计造成重大损失浪费或者风险等情况，应当暂停项目实施，及时报告本级财政部门，按照程序调减预算，并停止拨付资金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90d2ae39de53_20 : Rule :=
  ⟨"各部门、各单位对预算执行与绩效目标偏离较大、已经或者预计造成重大损失浪费或者风险等情况，", "本分句依上下文确定的适用主体", "", "暂停项目实施，及时报告本级财政部门，按照程序调减预算，并停止拨付资金", .duty⟩
theorem rule_90d2ae39de53_20 (e : Evidence) :
    review check_90d2ae39de53_20 e = outcome check_90d2ae39de53_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_90d2ae39de53_20.context = .yes ∧ e.party check_90d2ae39de53_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90d2ae39de53_20.action = .yes ∧ qualification check_90d2ae39de53_20 e = .yes :=
  review_iff check_90d2ae39de53_20 e
example : tests check_90d2ae39de53_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十一条（节选）　高速公路应当设置应急车道，最右侧车道为应急车道。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32250ed8d37c_41 : Rule :=
  ⟨"高速公路", "本分句依上下文确定的适用主体", "", "设置应急车道，最右侧车道为应急车道", .duty⟩
theorem rule_32250ed8d37c_41 (e : Evidence) :
    review check_32250ed8d37c_41 e = outcome check_32250ed8d37c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_32250ed8d37c_41.context = .yes ∧ e.party check_32250ed8d37c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32250ed8d37c_41.action = .yes ∧ qualification check_32250ed8d37c_41 e = .yes :=
  review_iff check_32250ed8d37c_41 e
example : tests check_32250ed8d37c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
