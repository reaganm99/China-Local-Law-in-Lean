import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四十一条（节选）　公安、民政、财政、市场监管等部门应当对养老服务领域的非法集资、诈骗、欺诈销售等违法行为进行监测、分析和风险提示。
明示主体的整句履行义务
-/
def check_027ede070cb1_41 : Rule :=
  ⟨"公安、民政、财政、市场监管等部门", "公安、民政、财政、市场监管等部门", "", "对养老服务领域的非法集资、诈骗、欺诈销售等违法行为进行监测、分析和风险提示", .duty⟩
theorem rule_027ede070cb1_41 (e : Evidence) :
    review check_027ede070cb1_41 e = outcome check_027ede070cb1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_027ede070cb1_41.context = .yes ∧ e.party check_027ede070cb1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_027ede070cb1_41.action = .yes ∧ qualification check_027ede070cb1_41 e = .yes :=
  review_iff check_027ede070cb1_41 e
example : tests check_027ede070cb1_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十一条（节选）　市、区县人民政府应当按照国家消防站建设标准建立公安消防队、专职消防队。
明示主体的整句履行义务
-/
def check_7e20130375a1_41 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "按照国家消防站建设标准建立公安消防队、专职消防队", .duty⟩
theorem rule_7e20130375a1_41 (e : Evidence) :
    review check_7e20130375a1_41 e = outcome check_7e20130375a1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e20130375a1_41.context = .yes ∧ e.party check_7e20130375a1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e20130375a1_41.action = .yes ∧ qualification check_7e20130375a1_41 e = .yes :=
  review_iff check_7e20130375a1_41 e
example : tests check_7e20130375a1_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第七十六条（节选）　街道办事处、镇人民政府应当建立物业管理工作协调制度，召集居民委员会、公安派出所、物业服务人、业主委员会或者业主代表、专业经营单位和区县城市管理、发展改革、住房城乡建设、市场监督管理、消防救援等部门、单位参加，协调解决物业管理中的问题。
明示主体的整句履行义务
-/
def check_a19fcb1ab656_76 : Rule :=
  ⟨"街道办事处、镇人民政府", "街道办事处、镇人民政府", "", "建立物业管理工作协调制度，召集居民委员会、公安派出所、物业服务人、业主委员会或者业主代表、专业经营单位和区县城市管理、发展改革、住房城乡建设、市场监督管理、消防救援等部门、单位参加，协调解决物业管理中的问题", .duty⟩
theorem rule_a19fcb1ab656_76 (e : Evidence) :
    review check_a19fcb1ab656_76 e = outcome check_a19fcb1ab656_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_a19fcb1ab656_76.context = .yes ∧ e.party check_a19fcb1ab656_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a19fcb1ab656_76.action = .yes ∧ qualification check_a19fcb1ab656_76 e = .yes :=
  review_iff check_a19fcb1ab656_76 e
example : tests check_a19fcb1ab656_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十三条（节选）　使用管理单位应当按照应急预案立即处置，根据救援需要通知电梯维护保养和相关单位。
明示主体的整句履行义务
-/
def check_67190466cbb5_43 : Rule :=
  ⟨"使用管理单位", "使用管理单位", "", "按照应急预案立即处置，根据救援需要通知电梯维护保养和相关单位", .duty⟩
theorem rule_67190466cbb5_43 (e : Evidence) :
    review check_67190466cbb5_43 e = outcome check_67190466cbb5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_67190466cbb5_43.context = .yes ∧ e.party check_67190466cbb5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67190466cbb5_43.action = .yes ∧ qualification check_67190466cbb5_43 e = .yes :=
  review_iff check_67190466cbb5_43 e
example : tests check_67190466cbb5_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十二条（节选）　承担平安建设日常工作的机构应当依托矛盾纠纷信息化平台，有效整合12345政务服务便民热线受理矛盾纠纷事项、110矛盾纠纷类警情、社会治安综合治理中心受理事项、诉讼、信访、舆情等数据，加强对风险传导链条的梳理和主要风险指标监测，实现矛盾纠纷相关数据的汇集整合。
明示主体的整句履行义务
-/
def check_20d9fd2edc59_22 : Rule :=
  ⟨"承担平安建设日常工作的机构", "承担平安建设日常工作的机构", "", "依托矛盾纠纷信息化平台，有效整合12345政务服务便民热线受理矛盾纠纷事项、110矛盾纠纷类警情、社会治安综合治理中心受理事项、诉讼、信访、舆情等数据，加强对风险传导链条的梳理和主要风险指标监测，实现矛盾纠纷相关数据的汇集整合", .duty⟩
theorem rule_20d9fd2edc59_22 (e : Evidence) :
    review check_20d9fd2edc59_22 e = outcome check_20d9fd2edc59_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_20d9fd2edc59_22.context = .yes ∧ e.party check_20d9fd2edc59_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20d9fd2edc59_22.action = .yes ∧ qualification check_20d9fd2edc59_22 e = .yes :=
  review_iff check_20d9fd2edc59_22 e
example : tests check_20d9fd2edc59_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十三条（节选）　承担平安建设日常工作的机构应当发挥社会治安综合治理中心矛盾纠纷预防排查化解平台作用，加强各类矛盾纠纷信息数据应用，定期召集入驻部门及矛盾纠纷多发部门进行集体会商，分析研判苗头性、倾向性、趋势性问题，研究提出应对措施。
明示主体的整句履行义务
-/
def check_20d9fd2edc59_23 : Rule :=
  ⟨"承担平安建设日常工作的机构", "承担平安建设日常工作的机构", "", "发挥社会治安综合治理中心矛盾纠纷预防排查化解平台作用，加强各类矛盾纠纷信息数据应用，定期召集入驻部门及矛盾纠纷多发部门进行集体会商，分析研判苗头性、倾向性、趋势性问题，研究提出应对措施", .duty⟩
theorem rule_20d9fd2edc59_23 (e : Evidence) :
    review check_20d9fd2edc59_23 e = outcome check_20d9fd2edc59_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_20d9fd2edc59_23.context = .yes ∧ e.party check_20d9fd2edc59_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20d9fd2edc59_23.action = .yes ∧ qualification check_20d9fd2edc59_23 e = .yes :=
  review_iff check_20d9fd2edc59_23 e
example : tests check_20d9fd2edc59_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第八条（节选）　市、区县人民政府应当在院前医疗急救人员培养、聘用、待遇等方面制定优惠政策，鼓励医务人员从事院前医疗急救工作，稳定院前医疗急救队伍。
明示主体的整句履行义务
-/
def check_a3808cc90842_8 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "在院前医疗急救人员培养、聘用、待遇等方面制定优惠政策，鼓励医务人员从事院前医疗急救工作，稳定院前医疗急救队伍", .duty⟩
theorem rule_a3808cc90842_8 (e : Evidence) :
    review check_a3808cc90842_8 e = outcome check_a3808cc90842_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3808cc90842_8.context = .yes ∧ e.party check_a3808cc90842_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3808cc90842_8.action = .yes ∧ qualification check_a3808cc90842_8 e = .yes :=
  review_iff check_a3808cc90842_8 e
example : tests check_a3808cc90842_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
