import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十二条（节选）　自治州、县（市）人民政府应当建立健全康养旅游人才培养、引进、激励工作机制，建设高素质康养旅游人才队伍。
明示主体的整句履行义务
-/
def check_326fc78b2464_22 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立健全康养旅游人才培养、引进、激励工作机制，建设高素质康养旅游人才队伍", .duty⟩
theorem rule_326fc78b2464_22 (e : Evidence) :
    review check_326fc78b2464_22 e = outcome check_326fc78b2464_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_22.context = .yes ∧ e.party check_326fc78b2464_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_22.action = .yes ∧ qualification check_326fc78b2464_22 e = .yes :=
  review_iff check_326fc78b2464_22 e
example : tests check_326fc78b2464_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十三条（节选）　文体广旅、公安、交通运输、市场监管、应急管理、环境保护、气象、通讯、水利、林草等部门应当按照各自职责加强监督检查，督促、指导旅游经营者对其从业人员开展安全教育和培训，提供规范化、标准化服务，保障安全运营，提高康养旅游服务质量和水平。
明示主体的整句履行义务
-/
def check_326fc78b2464_23 : Rule :=
  ⟨"文体广旅、公安、交通运输、市场监管、应急管理、环境保护、气象、通讯、水利、林草等部门", "文体广旅、公安、交通运输、市场监管、应急管理、环境保护、气象、通讯、水利、林草等部门", "", "按照各自职责加强监督检查，督促、指导旅游经营者对其从业人员开展安全教育和培训，提供规范化、标准化服务，保障安全运营，提高康养旅游服务质量和水平", .duty⟩
theorem rule_326fc78b2464_23 (e : Evidence) :
    review check_326fc78b2464_23 e = outcome check_326fc78b2464_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_23.context = .yes ∧ e.party check_326fc78b2464_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_23.action = .yes ∧ qualification check_326fc78b2464_23 e = .yes :=
  review_iff check_326fc78b2464_23 e
example : tests check_326fc78b2464_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十二条（节选）　赛里木湖管理机构应当制定重大活动安全应急预案，在重大活动和旅游旺季，合理确定游客接待量，保障游客安全。
明示主体的整句履行义务
-/
def check_3f5eb158991d_32 : Rule :=
  ⟨"赛里木湖管理机构", "赛里木湖管理机构", "", "制定重大活动安全应急预案，在重大活动和旅游旺季，合理确定游客接待量，保障游客安全", .duty⟩
theorem rule_3f5eb158991d_32 (e : Evidence) :
    review check_3f5eb158991d_32 e = outcome check_3f5eb158991d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f5eb158991d_32.context = .yes ∧ e.party check_3f5eb158991d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f5eb158991d_32.action = .yes ∧ qualification check_3f5eb158991d_32 e = .yes :=
  review_iff check_3f5eb158991d_32 e
example : tests check_3f5eb158991d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十条（节选）　自治州、博乐市人民政府文物行政部门应当会同公安等部门对古城遗址文物安全工作进行监督检查，对安全隐患提出整改意见。
明示主体的整句履行义务
-/
def check_3c7bcf4807aa_20 : Rule :=
  ⟨"自治州、博乐市人民政府文物行政部门", "自治州、博乐市人民政府文物行政部门", "", "会同公安等部门对古城遗址文物安全工作进行监督检查，对安全隐患提出整改意见", .duty⟩
theorem rule_3c7bcf4807aa_20 (e : Evidence) :
    review check_3c7bcf4807aa_20 e = outcome check_3c7bcf4807aa_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c7bcf4807aa_20.context = .yes ∧ e.party check_3c7bcf4807aa_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c7bcf4807aa_20.action = .yes ∧ qualification check_3c7bcf4807aa_20 e = .yes :=
  review_iff check_3c7bcf4807aa_20 e
example : tests check_3c7bcf4807aa_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
