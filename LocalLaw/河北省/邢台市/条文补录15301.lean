import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十七条（节选）　在传统村落核心保护区范围内，除建设必要的基础设施和公共服务设施外，不得进行其他新建、扩建活动；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c5890a747ac_17 : Rule :=
  ⟨"在传统村落核心保护区范围内，除建设必要的基础设施和公共服务设施外，", "本分句依上下文确定的适用主体", "", "进行其他新建、扩建活动", .ban⟩
theorem rule_4c5890a747ac_17 (e : Evidence) :
    review check_4c5890a747ac_17 e = outcome check_4c5890a747ac_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c5890a747ac_17.context = .yes ∧ e.party check_4c5890a747ac_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c5890a747ac_17.action = .yes ∧ qualification check_4c5890a747ac_17 e = .yes :=
  review_iff check_4c5890a747ac_17 e
example : tests check_4c5890a747ac_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十七条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，并先行垫付全部医疗费用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4d157941a6c_27 : Rule :=
  ⟨"犬只伤害他人的，养犬人", "本分句依上下文确定的适用主体", "立即", "将受害人送至医疗机构诊治，并先行垫付全部医疗费用", .duty⟩
theorem rule_b4d157941a6c_27 (e : Evidence) :
    review check_b4d157941a6c_27 e = outcome check_b4d157941a6c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d157941a6c_27.context = .yes ∧ e.party check_b4d157941a6c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d157941a6c_27.action = .yes ∧ qualification check_b4d157941a6c_27 e = .yes :=
  review_iff check_b4d157941a6c_27 e
example : tests check_b4d157941a6c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第十九条（节选）　古树名木原则上实行原地保护，不得移植。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1d8e80f35b_19 : Rule :=
  ⟨"古树名木原则上实行原地保护，", "本分句依上下文确定的适用主体", "", "移植", .ban⟩
theorem rule_5a1d8e80f35b_19 (e : Evidence) :
    review check_5a1d8e80f35b_19 e = outcome check_5a1d8e80f35b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1d8e80f35b_19.context = .yes ∧ e.party check_5a1d8e80f35b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1d8e80f35b_19.action = .yes ∧ qualification check_5a1d8e80f35b_19 e = .yes :=
  review_iff check_5a1d8e80f35b_19 e
example : tests check_5a1d8e80f35b_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十五条（节选）　市、县级人民政府古树名木主管部门应当建立古树名木分级保护巡查制度，根据古树名木的保护等级、分布地域、长势情况等确定巡查周期，定期开展巡查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1d8e80f35b_25 : Rule :=
  ⟨"市、县级人民政府古树名木主管部门", "市、县级人民政府古树名木主管部门", "", "建立古树名木分级保护巡查制度，根据古树名木的保护等级、分布地域、长势情况等确定巡查周期，定期开展巡查", .duty⟩
theorem rule_5a1d8e80f35b_25 (e : Evidence) :
    review check_5a1d8e80f35b_25 e = outcome check_5a1d8e80f35b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1d8e80f35b_25.context = .yes ∧ e.party check_5a1d8e80f35b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1d8e80f35b_25.action = .yes ∧ qualification check_5a1d8e80f35b_25 e = .yes :=
  review_iff check_5a1d8e80f35b_25 e
example : tests check_5a1d8e80f35b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十四条（节选）　市、县级人民政府及教育、妇女联合会、民政、人力资源和社会保障、卫生健康、公安、人民检察院、人民法院等有关部门，应当依托各级各类家长学校（家庭教育指导服务站点）、邢台市家庭教育学院、老年家长学校隔代教育培训班、“法护泉娃”家庭教育指导工作站等平台载体，组织建立家庭教育指导服务专业队伍，打造家庭教育研究基地、培训基地、实践基地，加强对专业人员的培养，提高家庭教育指导服务水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bae0cf870a55_24 : Rule :=
  ⟨"市、县级人民政府及教育、妇女联合会、民政、人力资源和社会保障、卫生健康、公安、人民检察院、人民法院等有关部门，", "本分句依上下文确定的适用主体", "", "依托各级各类家长学校（家庭教育指导服务站点）、邢台市家庭教育学院、老年家长学校隔代教育培训班、“法护泉娃”家庭教育指导工作站等平台载体，组织建立家庭教育指导服务专业队伍，打造家庭教育研究基地、培训基地、实践基地，加强对专业人员的培养，提高家庭教育指导服务水平", .duty⟩
theorem rule_bae0cf870a55_24 (e : Evidence) :
    review check_bae0cf870a55_24 e = outcome check_bae0cf870a55_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_24.context = .yes ∧ e.party check_bae0cf870a55_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_24.action = .yes ∧ qualification check_bae0cf870a55_24 e = .yes :=
  review_iff check_bae0cf870a55_24 e
example : tests check_bae0cf870a55_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十七条（节选）　公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，可以会同教育行政部门、妇女联合会和其他有关单位对未成年人的父母或者其他监护人进行家庭教育指导，督促其履行家庭教育责任并进行跟踪回访。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bae0cf870a55_47 : Rule :=
  ⟨"公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，", "本分句依上下文确定的适用主体", "", "会同教育行政部门、妇女联合会和其他有关单位对未成年人的父母或者其他监护人进行家庭教育指导，督促其履行家庭教育责任并进行跟踪回访", .choice⟩
theorem rule_bae0cf870a55_47 (e : Evidence) :
    review check_bae0cf870a55_47 e = outcome check_bae0cf870a55_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_47.context = .yes ∧ e.party check_bae0cf870a55_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_47.action = .yes ∧ qualification check_bae0cf870a55_47 e = .yes :=
  review_iff check_bae0cf870a55_47 e
example : tests check_bae0cf870a55_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第十八条（节选）　市、县级人民政府及其有关部门、快递企业应当分别履行安全生产属地管理责任、行业监管责任和企业主体责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34e1cbc683f0_18 : Rule :=
  ⟨"市、县级人民政府及其有关部门、快递企业", "市、县级人民政府及其有关部门、快递企业", "分别", "履行安全生产属地管理责任、行业监管责任和企业主体责任", .duty⟩
theorem rule_34e1cbc683f0_18 (e : Evidence) :
    review check_34e1cbc683f0_18 e = outcome check_34e1cbc683f0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e1cbc683f0_18.context = .yes ∧ e.party check_34e1cbc683f0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e1cbc683f0_18.action = .yes ∧ qualification check_34e1cbc683f0_18 e = .yes :=
  review_iff check_34e1cbc683f0_18 e
example : tests check_34e1cbc683f0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十四条（节选）　市、县级政务服务中心应当设置综合咨询窗口，为申请人提供综合性咨询、引导等服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f181d0377f91_14 : Rule :=
  ⟨"市、县级政务服务中心", "市、县级政务服务中心", "", "设置综合咨询窗口，为申请人提供综合性咨询、引导等服务", .duty⟩
theorem rule_f181d0377f91_14 (e : Evidence) :
    review check_f181d0377f91_14 e = outcome check_f181d0377f91_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f181d0377f91_14.context = .yes ∧ e.party check_f181d0377f91_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f181d0377f91_14.action = .yes ∧ qualification check_f181d0377f91_14 e = .yes :=
  review_iff check_f181d0377f91_14 e
example : tests check_f181d0377f91_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十四条（节选）　惩戒措施的实施应当按照合法、关联、比例原则，依照失信惩戒措施清单，根据失信行为的性质和严重程度，采取轻重适度的惩戒措施，防止小过重惩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14e16e130e0d_24 : Rule :=
  ⟨"惩戒措施的实施", "惩戒措施的实施", "", "按照合法、关联、比例原则，依照失信惩戒措施清单，根据失信行为的性质和严重程度，采取轻重适度的惩戒措施，防止小过重惩", .duty⟩
theorem rule_14e16e130e0d_24 (e : Evidence) :
    review check_14e16e130e0d_24 e = outcome check_14e16e130e0d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_14e16e130e0d_24.context = .yes ∧ e.party check_14e16e130e0d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14e16e130e0d_24.action = .yes ∧ qualification check_14e16e130e0d_24 e = .yes :=
  review_iff check_14e16e130e0d_24 e
example : tests check_14e16e130e0d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第四条（节选）　邢窑文化的保护传承利用应当以习近平文化思想为指导，弘扬社会主义核心价值观，坚持政府主导、社会参与；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe77a4f81f68_4 : Rule :=
  ⟨"邢窑文化的保护传承利用", "本分句依上下文确定的适用主体", "", "以习近平文化思想为指导，弘扬社会主义核心价值观，坚持政府主导、社会参与", .duty⟩
theorem rule_fe77a4f81f68_4 (e : Evidence) :
    review check_fe77a4f81f68_4 e = outcome check_fe77a4f81f68_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe77a4f81f68_4.context = .yes ∧ e.party check_fe77a4f81f68_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe77a4f81f68_4.action = .yes ∧ qualification check_fe77a4f81f68_4 e = .yes :=
  review_iff check_fe77a4f81f68_4 e
example : tests check_fe77a4f81f68_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
