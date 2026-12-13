import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十条（节选）　市、区人民政府应当依法与相邻同级人民政府建立跨行政区域河涌水污染联防联控机制，协同开展跨行政区域河涌水污染防治工作，实施统一监测、共同治理、联合执法、应急联动，加强河涌水生态环境信息共享，协调处理跨行政区域的河涌水污染纠纷。
明示主体的整句履行义务
-/
def check_a0cb29cc9591_20 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "依法与相邻同级人民政府建立跨行政区域河涌水污染联防联控机制，协同开展跨行政区域河涌水污染防治工作，实施统一监测、共同治理、联合执法、应急联动，加强河涌水生态环境信息共享，协调处理跨行政区域的河涌水污染纠纷", .duty⟩
theorem rule_a0cb29cc9591_20 (e : Evidence) :
    review check_a0cb29cc9591_20 e = outcome check_a0cb29cc9591_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0cb29cc9591_20.context = .yes ∧ e.party check_a0cb29cc9591_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0cb29cc9591_20.action = .yes ∧ qualification check_a0cb29cc9591_20 e = .yes :=
  review_iff check_a0cb29cc9591_20 e
example : tests check_a0cb29cc9591_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十四条（节选）　公安机关、服务管理机构应当拓宽非本市户籍人口居住登记信息的申报、采集、核对方式，运用移动终端、互联网等现代信息技术以及其他便捷途径，为居所报送人报送非本市户籍人口居住信息，非本市户籍人口申报居住登记、居住变更登记和申领居住证以及查询相关信息提供便利。
明示主体的整句履行义务
-/
def check_3f45855cd70b_14 : Rule :=
  ⟨"公安机关、服务管理机构", "公安机关、服务管理机构", "", "拓宽非本市户籍人口居住登记信息的申报、采集、核对方式，运用移动终端、互联网等现代信息技术以及其他便捷途径，为居所报送人报送非本市户籍人口居住信息，非本市户籍人口申报居住登记、居住变更登记和申领居住证以及查询相关信息提供便利", .duty⟩
theorem rule_3f45855cd70b_14 (e : Evidence) :
    review check_3f45855cd70b_14 e = outcome check_3f45855cd70b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f45855cd70b_14.context = .yes ∧ e.party check_3f45855cd70b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f45855cd70b_14.action = .yes ∧ qualification check_3f45855cd70b_14 e = .yes :=
  review_iff check_3f45855cd70b_14 e
example : tests check_3f45855cd70b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十九条（节选）　房地产中介服务机构、物业服务企业、相关行业协会应当配合公安机关、相关行政主管部门和服务管理机构开展非本市户籍人口居住信息登记、巡查等服务管理工作。
明示主体的整句履行义务
-/
def check_3f45855cd70b_19 : Rule :=
  ⟨"房地产中介服务机构、物业服务企业、相关行业协会", "房地产中介服务机构、物业服务企业、相关行业协会", "", "配合公安机关、相关行政主管部门和服务管理机构开展非本市户籍人口居住信息登记、巡查等服务管理工作", .duty⟩
theorem rule_3f45855cd70b_19 (e : Evidence) :
    review check_3f45855cd70b_19 e = outcome check_3f45855cd70b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f45855cd70b_19.context = .yes ∧ e.party check_3f45855cd70b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f45855cd70b_19.action = .yes ∧ qualification check_3f45855cd70b_19 e = .yes :=
  review_iff check_3f45855cd70b_19 e
example : tests check_3f45855cd70b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
