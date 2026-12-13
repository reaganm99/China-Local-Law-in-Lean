import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第六条（节选）　乡（镇）卫生院、社区卫生服务中心应当设置孙思邈中医堂，配备中医医师。
适用语境与履行义务
-/
def check_f2ddba0326f9_6 : Rule :=
  ⟨"乡（镇）卫生院、社区卫生服务中心", "乡（镇）卫生院、社区卫生服务中心", "", "设置孙思邈中医堂，配备中医医师", .duty⟩
theorem rule_f2ddba0326f9_6 (e : Evidence) :
    review check_f2ddba0326f9_6 e = outcome check_f2ddba0326f9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2ddba0326f9_6.context = .yes ∧ e.party check_f2ddba0326f9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2ddba0326f9_6.action = .yes ∧ qualification check_f2ddba0326f9_6 e = .yes :=
  review_iff check_f2ddba0326f9_6 e
example : tests check_f2ddba0326f9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十四条（节选）　机关、事业单位、国有企业等应当率先使用新能源和清洁能源机动车。
适用语境与履行义务
-/
def check_4b13ea9cd0e2_14 : Rule :=
  ⟨"机关、事业单位、国有企业等", "机关、事业单位、国有企业等", "", "率先使用新能源和清洁能源机动车", .duty⟩
theorem rule_4b13ea9cd0e2_14 (e : Evidence) :
    review check_4b13ea9cd0e2_14 e = outcome check_4b13ea9cd0e2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b13ea9cd0e2_14.context = .yes ∧ e.party check_4b13ea9cd0e2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b13ea9cd0e2_14.action = .yes ∧ qualification check_4b13ea9cd0e2_14 e = .yes :=
  review_iff check_4b13ea9cd0e2_14 e
example : tests check_4b13ea9cd0e2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十六条（节选）　对表现突出的献血者和捐献者，有关部门应当给予表彰、奖励。
适用语境与履行义务
-/
def check_f20c5e627f87_26 : Rule :=
  ⟨"对表现突出的献血者和捐献者", "有关部门", "", "给予表彰、奖励", .duty⟩
theorem rule_f20c5e627f87_26 (e : Evidence) :
    review check_f20c5e627f87_26 e = outcome check_f20c5e627f87_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20c5e627f87_26.context = .yes ∧ e.party check_f20c5e627f87_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20c5e627f87_26.action = .yes ∧ qualification check_f20c5e627f87_26 e = .yes :=
  review_iff check_f20c5e627f87_26 e
example : tests check_f20c5e627f87_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十八条（节选）　社会监督员可申请进入生活垃圾分类收集点、转运站以及处理单位等场所，了解生活垃圾分类处理情况，查阅环境监测相关数据并提出意见和建议，发现问题应当向所在地环境卫生主管部门报告。
适用语境与履行义务
-/
def check_b3e9e3a88205_48 : Rule :=
  ⟨"社会监督员可申请进入生活垃圾分类收集点、转运站以及处理单位等场所，了解生活垃圾分类处理情况，查阅环境监测相关数据并提出意见和建议", "发现问题", "", "向所在地环境卫生主管部门报告", .duty⟩
theorem rule_b3e9e3a88205_48 (e : Evidence) :
    review check_b3e9e3a88205_48 e = outcome check_b3e9e3a88205_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e9e3a88205_48.context = .yes ∧ e.party check_b3e9e3a88205_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e9e3a88205_48.action = .yes ∧ qualification check_b3e9e3a88205_48 e = .yes :=
  review_iff check_b3e9e3a88205_48 e
example : tests check_b3e9e3a88205_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十八条（节选）　市、区（县）人民政府文物行政主管部门和按照本条例第五条第四款设置的工作机构可以通过购买服务等方式聘用照金革命旧址保护员。
适用语境与选择办理
-/
def check_0b59817a509b_18 : Rule :=
  ⟨"市、区（县）人民政府文物行政主管部门和按照本条例第五条第四款设置的工作机构", "市、区（县）人民政府文物行政主管部门和按照本条例第五条第四款设置的工作机构", "", "通过购买服务等方式聘用照金革命旧址保护员", .choice⟩
theorem rule_0b59817a509b_18 (e : Evidence) :
    review check_0b59817a509b_18 e = outcome check_0b59817a509b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b59817a509b_18.context = .yes ∧ e.party check_0b59817a509b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b59817a509b_18.action = .yes ∧ qualification check_0b59817a509b_18 e = .yes :=
  review_iff check_0b59817a509b_18 e
example : tests check_0b59817a509b_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
