import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十二条（节选）　申报县级传统村落应当经村（居）民会议或者村民代表会议讨论同意。
适用语境与履行义务
-/
def check_d877b82cdf5d_12 : Rule :=
  ⟨"申报县级传统村落", "申报县级传统村落", "", "经村（居）民会议或者村民代表会议讨论同意", .duty⟩
theorem rule_d877b82cdf5d_12 (e : Evidence) :
    review check_d877b82cdf5d_12 e = outcome check_d877b82cdf5d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d877b82cdf5d_12.context = .yes ∧ e.party check_d877b82cdf5d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d877b82cdf5d_12.action = .yes ∧ qualification check_d877b82cdf5d_12 e = .yes :=
  review_iff check_d877b82cdf5d_12 e
example : tests check_d877b82cdf5d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十九条（节选）　县（市）、乡（镇）人民政府应当组织相关部门开展传统村落、民族村寨地质灾害和白蚁防治工作。
适用语境与履行义务
-/
def check_d877b82cdf5d_29 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "县（市）、乡（镇）人民政府", "", "组织相关部门开展传统村落、民族村寨地质灾害和白蚁防治工作", .duty⟩
theorem rule_d877b82cdf5d_29 (e : Evidence) :
    review check_d877b82cdf5d_29 e = outcome check_d877b82cdf5d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d877b82cdf5d_29.context = .yes ∧ e.party check_d877b82cdf5d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d877b82cdf5d_29.action = .yes ∧ qualification check_d877b82cdf5d_29 e = .yes :=
  review_iff check_d877b82cdf5d_29 e
example : tests check_d877b82cdf5d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十四条（节选）　州、县（市）人民政府农业农村、人力资源和社会保障等主管部门应当加强对种茶、制茶、茶艺、评茶、销售等方面专业技能人才的培训。
适用语境与履行义务
-/
def check_da81aaf6bfe0_14 : Rule :=
  ⟨"州、县（市）人民政府农业农村、人力资源和社会保障等主管部门", "州、县（市）人民政府农业农村、人力资源和社会保障等主管部门", "", "加强对种茶、制茶、茶艺、评茶、销售等方面专业技能人才的培训", .duty⟩
theorem rule_da81aaf6bfe0_14 (e : Evidence) :
    review check_da81aaf6bfe0_14 e = outcome check_da81aaf6bfe0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_da81aaf6bfe0_14.context = .yes ∧ e.party check_da81aaf6bfe0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da81aaf6bfe0_14.action = .yes ∧ qualification check_da81aaf6bfe0_14 e = .yes :=
  review_iff check_da81aaf6bfe0_14 e
example : tests check_da81aaf6bfe0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第九条（节选）　州、县（市）爱卫会应当推进卫生城镇创建，全面提升公共卫生环境设施建设和管理水平，营造干净整洁舒适的宜居环境。
适用语境与履行义务
-/
def check_5dcd7165284e_9 : Rule :=
  ⟨"州、县（市）爱卫会", "州、县（市）爱卫会", "", "推进卫生城镇创建，全面提升公共卫生环境设施建设和管理水平，营造干净整洁舒适的宜居环境", .duty⟩
theorem rule_5dcd7165284e_9 (e : Evidence) :
    review check_5dcd7165284e_9 e = outcome check_5dcd7165284e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcd7165284e_9.context = .yes ∧ e.party check_5dcd7165284e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcd7165284e_9.action = .yes ∧ qualification check_5dcd7165284e_9 e = .yes :=
  review_iff check_5dcd7165284e_9 e
example : tests check_5dcd7165284e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第三条（节选）　保护与利用硒资源应当坚持统一规划、分类保护、合理利用、严格监管的原则。
适用语境与履行义务
-/
def check_8aceb647e993_3 : Rule :=
  ⟨"保护与利用硒资源", "保护与利用硒资源", "", "坚持统一规划、分类保护、合理利用、严格监管的原则", .duty⟩
theorem rule_8aceb647e993_3 (e : Evidence) :
    review check_8aceb647e993_3 e = outcome check_8aceb647e993_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aceb647e993_3.context = .yes ∧ e.party check_8aceb647e993_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aceb647e993_3.action = .yes ∧ qualification check_8aceb647e993_3 e = .yes :=
  review_iff check_8aceb647e993_3 e
example : tests check_8aceb647e993_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第七条（节选）　各级人民政府及有关部门应当加强硒科普工作，支持企业事业单位、社会团体、村（居）民委员会、新闻媒体及其他组织开展硒知识的宣传与普及。
适用语境与履行义务
-/
def check_8aceb647e993_7 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "加强硒科普工作，支持企业事业单位、社会团体、村（居）民委员会、新闻媒体及其他组织开展硒知识的宣传与普及", .duty⟩
theorem rule_8aceb647e993_7 (e : Evidence) :
    review check_8aceb647e993_7 e = outcome check_8aceb647e993_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aceb647e993_7.context = .yes ∧ e.party check_8aceb647e993_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aceb647e993_7.action = .yes ∧ qualification check_8aceb647e993_7 e = .yes :=
  review_iff check_8aceb647e993_7 e
example : tests check_8aceb647e993_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十三条（节选）　硒资源保护区内的土地、林地、林木、建（构）筑物等权属受法律保护，其相关权益人的生产经营活动应当服从保护区的统一规划和管理。
适用语境与履行义务
-/
def check_8aceb647e993_13 : Rule :=
  ⟨"硒资源保护区内的土地、林地、林木、建（构）筑物等权属受法律保护", "其相关权益人的生产经营活动", "", "服从保护区的统一规划和管理", .duty⟩
theorem rule_8aceb647e993_13 (e : Evidence) :
    review check_8aceb647e993_13 e = outcome check_8aceb647e993_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aceb647e993_13.context = .yes ∧ e.party check_8aceb647e993_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aceb647e993_13.action = .yes ∧ qualification check_8aceb647e993_13 e = .yes :=
  review_iff check_8aceb647e993_13 e
example : tests check_8aceb647e993_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第九条（节选）　酉水河流域的县级以上人民政府及行政主管部门应当建立酉水河保护信息公开制度，依法公开水功能区、饮用水源保护区、水生态环境质量、重点污染源环境监测、排污口设置、水生态环境保护责任区域、责任人、举报方式等信息。
适用语境与履行义务
-/
def check_7d43e321c21c_9 : Rule :=
  ⟨"酉水河流域的县级以上人民政府及行政主管部门", "酉水河流域的县级以上人民政府及行政主管部门", "", "建立酉水河保护信息公开制度，依法公开水功能区、饮用水源保护区、水生态环境质量、重点污染源环境监测、排污口设置、水生态环境保护责任区域、责任人、举报方式等信息", .duty⟩
theorem rule_7d43e321c21c_9 (e : Evidence) :
    review check_7d43e321c21c_9 e = outcome check_7d43e321c21c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d43e321c21c_9.context = .yes ∧ e.party check_7d43e321c21c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d43e321c21c_9.action = .yes ∧ qualification check_7d43e321c21c_9 e = .yes :=
  review_iff check_7d43e321c21c_9 e
example : tests check_7d43e321c21c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十五条（节选）　酉水河流域的县级以上人民政府之间可以通过签订协议等方式明确跨行政区域保护协调的事项和职责。
适用语境与选择办理
-/
def check_7d43e321c21c_15 : Rule :=
  ⟨"酉水河流域的县级以上人民政府之间", "酉水河流域的县级以上人民政府之间", "", "通过签订协议等方式明确跨行政区域保护协调的事项和职责", .choice⟩
theorem rule_7d43e321c21c_15 (e : Evidence) :
    review check_7d43e321c21c_15 e = outcome check_7d43e321c21c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d43e321c21c_15.context = .yes ∧ e.party check_7d43e321c21c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d43e321c21c_15.action = .yes ∧ qualification check_7d43e321c21c_15 e = .yes :=
  review_iff check_7d43e321c21c_15 e
example : tests check_7d43e321c21c_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十三条（节选）　酉水河流域的乡（镇）以上人民政府应当组织酉水河沿岸村庄、居民集中区建设垃圾分类收集、集中转运、无害化处理设施和污水处理设施。
适用语境与履行义务
-/
def check_7d43e321c21c_23 : Rule :=
  ⟨"酉水河流域的乡（镇）以上人民政府", "酉水河流域的乡（镇）以上人民政府", "", "组织酉水河沿岸村庄、居民集中区建设垃圾分类收集、集中转运、无害化处理设施和污水处理设施", .duty⟩
theorem rule_7d43e321c21c_23 (e : Evidence) :
    review check_7d43e321c21c_23 e = outcome check_7d43e321c21c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d43e321c21c_23.context = .yes ∧ e.party check_7d43e321c21c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d43e321c21c_23.action = .yes ∧ qualification check_7d43e321c21c_23 e = .yes :=
  review_iff check_7d43e321c21c_23 e
example : tests check_7d43e321c21c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十条（节选）　未经行政主管部门批准，不得在酉水河河道管理范围内违法从事采砂、采矿、采石、取土、开采地下资源或者进行考古发掘等活动。
适用语境与禁止行为
-/
def check_7d43e321c21c_30 : Rule :=
  ⟨"未经行政主管部门批准", "未经行政主管部门批准", "", "在酉水河河道管理范围内违法从事采砂、采矿、采石、取土、开采地下资源或者进行考古发掘等活动", .ban⟩
theorem rule_7d43e321c21c_30 (e : Evidence) :
    review check_7d43e321c21c_30 e = outcome check_7d43e321c21c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d43e321c21c_30.context = .yes ∧ e.party check_7d43e321c21c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d43e321c21c_30.action = .yes ∧ qualification check_7d43e321c21c_30 e = .yes :=
  review_iff check_7d43e321c21c_30 e
example : tests check_7d43e321c21c_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
