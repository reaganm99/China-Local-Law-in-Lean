import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十六条（节选）　人民法院、人民检察院、公安机关应当严格依法平等保护各类市场主体合法权益，依法慎用羁押性强制措施，最大限度降低对市场主体生产经营的不利影响。
明示主体的整句履行义务
-/
def check_3f81740941e3_46 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "严格依法平等保护各类市场主体合法权益，依法慎用羁押性强制措施，最大限度降低对市场主体生产经营的不利影响", .duty⟩
theorem rule_3f81740941e3_46 (e : Evidence) :
    review check_3f81740941e3_46 e = outcome check_3f81740941e3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f81740941e3_46.context = .yes ∧ e.party check_3f81740941e3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f81740941e3_46.action = .yes ∧ qualification check_3f81740941e3_46 e = .yes :=
  review_iff check_3f81740941e3_46 e
example : tests check_3f81740941e3_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十五条（节选）　公安机关交通管理部门可以根据道路交通状况，在重要交通枢纽、商业聚集区、学校、幼儿园、医院、景区、公共服务机构等人员聚集区域的道路两侧，设置临停快走区域，用于机动车临时停靠上下乘客。
明示主体的整句选择办理
-/
def check_097c51d32d21_25 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据道路交通状况，在重要交通枢纽、商业聚集区、学校、幼儿园、医院、景区、公共服务机构等人员聚集区域的道路两侧，设置临停快走区域，用于机动车临时停靠上下乘客", .choice⟩
theorem rule_097c51d32d21_25 (e : Evidence) :
    review check_097c51d32d21_25 e = outcome check_097c51d32d21_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_097c51d32d21_25.context = .yes ∧ e.party check_097c51d32d21_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097c51d32d21_25.action = .yes ∧ qualification check_097c51d32d21_25 e = .yes :=
  review_iff check_097c51d32d21_25 e
example : tests check_097c51d32d21_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第十条（节选）　公安、综合行政执法、农业农村、市场监督管理等部门应当建立举报奖励制度，接到举报后及时进行处理，并将处理情况告知举报人。
明示主体的整句履行义务
-/
def check_d8558067ceb3_10 : Rule :=
  ⟨"公安、综合行政执法、农业农村、市场监督管理等部门", "公安、综合行政执法、农业农村、市场监督管理等部门", "", "建立举报奖励制度，接到举报后及时进行处理，并将处理情况告知举报人", .duty⟩
theorem rule_d8558067ceb3_10 (e : Evidence) :
    review check_d8558067ceb3_10 e = outcome check_d8558067ceb3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8558067ceb3_10.context = .yes ∧ e.party check_d8558067ceb3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8558067ceb3_10.action = .yes ∧ qualification check_d8558067ceb3_10 e = .yes :=
  review_iff check_d8558067ceb3_10 e
example : tests check_d8558067ceb3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十一条（节选）　市、县（市）燃气主管部门应当会同规划、公安消防等有关部门，划定燃气设施安全保护范围并向社会公布。
明示主体的整句履行义务
-/
def check_828f9557fba9_31 : Rule :=
  ⟨"市、县（市）燃气主管部门", "市、县（市）燃气主管部门", "", "会同规划、公安消防等有关部门，划定燃气设施安全保护范围并向社会公布", .duty⟩
theorem rule_828f9557fba9_31 (e : Evidence) :
    review check_828f9557fba9_31 e = outcome check_828f9557fba9_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_828f9557fba9_31.context = .yes ∧ e.party check_828f9557fba9_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_828f9557fba9_31.action = .yes ∧ qualification check_828f9557fba9_31 e = .yes :=
  review_iff check_828f9557fba9_31 e
example : tests check_828f9557fba9_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十四条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当对一定时期内重点领域、重点类型案件进行分析研判，运用司法建议、检察建议、典型案例发布等形式，及时提出治理建议，预防和减少矛盾纠纷的产生。
明示主体的整句履行义务
-/
def check_dab875d950e5_14 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、司法行政部门", "人民法院、人民检察院、公安机关、司法行政部门", "", "对一定时期内重点领域、重点类型案件进行分析研判，运用司法建议、检察建议、典型案例发布等形式，及时提出治理建议，预防和减少矛盾纠纷的产生", .duty⟩
theorem rule_dab875d950e5_14 (e : Evidence) :
    review check_dab875d950e5_14 e = outcome check_dab875d950e5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab875d950e5_14.context = .yes ∧ e.party check_dab875d950e5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab875d950e5_14.action = .yes ∧ qualification check_dab875d950e5_14 e = .yes :=
  review_iff check_dab875d950e5_14 e
example : tests check_dab875d950e5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
