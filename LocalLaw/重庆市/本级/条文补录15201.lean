import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十九条（节选）　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托有关机构，对生产建设活动造成的水土流失进行监测，并将监测情况定期上报市、区县（自治县）水行政主管部门。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_8216a44c56b8_39 : Rule :=
  ⟨"对可能造成严重水土流失的大中型生产建设项目", "生产建设单位", "", "自行或者委托有关机构，对生产建设活动造成的水土流失进行监测，并将监测情况定期上报市、区县（自治县）水行政主管部门", .duty⟩
theorem rule_8216a44c56b8_39 (e : Evidence) :
    review check_8216a44c56b8_39 e = outcome check_8216a44c56b8_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8216a44c56b8_39.context = .yes ∧ e.party check_8216a44c56b8_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8216a44c56b8_39.action = .yes ∧ qualification check_8216a44c56b8_39 e = .yes :=
  review_iff check_8216a44c56b8_39 e
example : tests check_8216a44c56b8_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第三条（节选）　科技创新中心建设应当坚持服务国家战略，坚持科技创新引领全面创新，坚持数智赋能、人才引领、体制变革，坚持自立自强与开放合作，积极培育科产城人文深度融合的创新生态，推进教育科技人才一体发展，推动科技创新与产业创新深度融合，因地制宜发展新质生产力。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_502b691b0830_3 : Rule :=
  ⟨"科技创新中心建设", "科技创新中心建设", "", "坚持服务国家战略，坚持科技创新引领全面创新，坚持数智赋能、人才引领、体制变革，坚持自立自强与开放合作，积极培育科产城人文深度融合的创新生态，推进教育科技人才一体发展，推动科技创新与产业创新深度融合，因地制宜发展新质生产力", .duty⟩
theorem rule_502b691b0830_3 (e : Evidence) :
    review check_502b691b0830_3 e = outcome check_502b691b0830_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_502b691b0830_3.context = .yes ∧ e.party check_502b691b0830_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_502b691b0830_3.action = .yes ∧ qualification check_502b691b0830_3 e = .yes :=
  review_iff check_502b691b0830_3 e
example : tests check_502b691b0830_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第三条（节选）　村镇规划、建设和管理应当按照本市主体功能区域定位，坚持科学规划，合理布局，因地制宜，节约资源，保护历史文化和自然风貌，保持乡土特色，实现经济效益、社会效益和环境效益的统一。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_1130839cb8ba_3 : Rule :=
  ⟨"村镇规划、建设和管理", "村镇规划、建设和管理", "", "按照本市主体功能区域定位，坚持科学规划，合理布局，因地制宜，节约资源，保护历史文化和自然风貌，保持乡土特色，实现经济效益、社会效益和环境效益的统一", .duty⟩
theorem rule_1130839cb8ba_3 (e : Evidence) :
    review check_1130839cb8ba_3 e = outcome check_1130839cb8ba_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1130839cb8ba_3.context = .yes ∧ e.party check_1130839cb8ba_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1130839cb8ba_3.action = .yes ∧ qualification check_1130839cb8ba_3 e = .yes :=
  review_iff check_1130839cb8ba_3 e
example : tests check_1130839cb8ba_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
