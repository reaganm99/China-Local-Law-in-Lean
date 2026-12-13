import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第五条（节选）　黔西南州人民政府和万峰湖保护区域县级人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告万峰湖保护工作情况。
适用语境与履行义务
-/
def check_aa39033faa96_5 : Rule :=
  ⟨"黔西南州人民政府和万峰湖保护区域县级人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时", "黔西南州人民政府和万峰湖保护区域县级人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时", "", "报告万峰湖保护工作情况", .duty⟩
theorem rule_aa39033faa96_5 (e : Evidence) :
    review check_aa39033faa96_5 e = outcome check_aa39033faa96_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_5.context = .yes ∧ e.party check_aa39033faa96_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_5.action = .yes ∧ qualification check_aa39033faa96_5 e = .yes :=
  review_iff check_aa39033faa96_5 e
example : tests check_aa39033faa96_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第九条（节选）　对万峰湖保护区域生态环境造成损害的行为，法律规定的机关或者有关组织可以依法向人民法院提起诉讼。
限定方式与选择办理
-/
def check_aa39033faa96_9 : Rule :=
  ⟨"对万峰湖保护区域生态环境造成损害的行为", "法律规定的机关或者有关组织", "依法", "向人民法院提起诉讼", .choice⟩
theorem rule_aa39033faa96_9 (e : Evidence) :
    review check_aa39033faa96_9 e = outcome check_aa39033faa96_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_9.context = .yes ∧ e.party check_aa39033faa96_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_9.action = .yes ∧ qualification check_aa39033faa96_9 e = .yes :=
  review_iff check_aa39033faa96_9 e
example : tests check_aa39033faa96_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十条（节选）　万峰湖保护区域县级以上人民政府应当加强对万峰湖的生态环境保护和监管力度，制定万峰湖保护区域的水质、农业、林业、居民生活、工业、交通等专项污染防治方案，预防、控制和减少生态环境污染。
适用语境与履行义务
-/
def check_aa39033faa96_10 : Rule :=
  ⟨"万峰湖保护区域县级以上人民政府", "万峰湖保护区域县级以上人民政府", "", "加强对万峰湖的生态环境保护和监管力度，制定万峰湖保护区域的水质、农业、林业、居民生活、工业、交通等专项污染防治方案，预防、控制和减少生态环境污染", .duty⟩
theorem rule_aa39033faa96_10 (e : Evidence) :
    review check_aa39033faa96_10 e = outcome check_aa39033faa96_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_10.context = .yes ∧ e.party check_aa39033faa96_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_10.action = .yes ∧ qualification check_aa39033faa96_10 e = .yes :=
  review_iff check_aa39033faa96_10 e
example : tests check_aa39033faa96_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十四条（节选）　沿湖码头、岸上综合服务站点应当建设船舶油污水、生活垃圾接收设施和进行无害化处理。
适用语境与履行义务
-/
def check_aa39033faa96_14 : Rule :=
  ⟨"沿湖码头、岸上综合服务站点", "沿湖码头、岸上综合服务站点", "", "建设船舶油污水、生活垃圾接收设施和进行无害化处理", .duty⟩
theorem rule_aa39033faa96_14 (e : Evidence) :
    review check_aa39033faa96_14 e = outcome check_aa39033faa96_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_14.context = .yes ∧ e.party check_aa39033faa96_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_14.action = .yes ∧ qualification check_aa39033faa96_14 e = .yes :=
  review_iff check_aa39033faa96_14 e
example : tests check_aa39033faa96_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第六条（节选）　工会、共青团、妇联、残联等群团组织应当在各自工作范围内，做好农民工人身损害救助服务工作。
适用语境与履行义务
-/
def check_f4e25d1c64d6_6 : Rule :=
  ⟨"工会、共青团、妇联、残联等群团组织", "工会、共青团、妇联、残联等群团组织", "", "在各自工作范围内，做好农民工人身损害救助服务工作", .duty⟩
theorem rule_f4e25d1c64d6_6 (e : Evidence) :
    review check_f4e25d1c64d6_6 e = outcome check_f4e25d1c64d6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e25d1c64d6_6.context = .yes ∧ e.party check_f4e25d1c64d6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e25d1c64d6_6.action = .yes ∧ qualification check_f4e25d1c64d6_6 e = .yes :=
  review_iff check_f4e25d1c64d6_6 e
example : tests check_f4e25d1c64d6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十三条（节选）　报刊、广播、电视、网络等新闻媒体应当多形式多渠道宣传安全生产等法律法规，营造安全和谐社会环境。
适用语境与履行义务
-/
def check_f4e25d1c64d6_13 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", "报刊、广播、电视、网络等新闻媒体", "", "多形式多渠道宣传安全生产等法律法规，营造安全和谐社会环境", .duty⟩
theorem rule_f4e25d1c64d6_13 (e : Evidence) :
    review check_f4e25d1c64d6_13 e = outcome check_f4e25d1c64d6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e25d1c64d6_13.context = .yes ∧ e.party check_f4e25d1c64d6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e25d1c64d6_13.action = .yes ∧ qualification check_f4e25d1c64d6_13 e = .yes :=
  review_iff check_f4e25d1c64d6_13 e
example : tests check_f4e25d1c64d6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十八条（节选）　遭受人身损害的农民工应当积极主动维护自身合法权益。
适用语境与履行义务
-/
def check_f4e25d1c64d6_18 : Rule :=
  ⟨"遭受人身损害的农民工", "遭受人身损害的农民工", "", "积极主动维护自身合法权益", .duty⟩
theorem rule_f4e25d1c64d6_18 (e : Evidence) :
    review check_f4e25d1c64d6_18 e = outcome check_f4e25d1c64d6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e25d1c64d6_18.context = .yes ∧ e.party check_f4e25d1c64d6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e25d1c64d6_18.action = .yes ∧ qualification check_f4e25d1c64d6_18 e = .yes :=
  review_iff check_f4e25d1c64d6_18 e
example : tests check_f4e25d1c64d6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第二十一条（节选）　承办单位对救助服务事项作出处理决定以后，应当制作救助服务处理意见书。
适用语境与履行义务
-/
def check_f4e25d1c64d6_21 : Rule :=
  ⟨"承办单位对救助服务事项作出处理决定以后", "承办单位对救助服务事项作出处理决定以后", "", "制作救助服务处理意见书", .duty⟩
theorem rule_f4e25d1c64d6_21 (e : Evidence) :
    review check_f4e25d1c64d6_21 e = outcome check_f4e25d1c64d6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e25d1c64d6_21.context = .yes ∧ e.party check_f4e25d1c64d6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e25d1c64d6_21.action = .yes ∧ qualification check_f4e25d1c64d6_21 e = .yes :=
  review_iff check_f4e25d1c64d6_21 e
example : tests check_f4e25d1c64d6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十三条（节选）　婚丧嫁娶、民俗节庆、商务活动、亲友聚会等用餐的组织者应当自觉抵制奢侈浪费陋习，合理安排餐饮品种、数量，倡导文明健康餐饮方式，反对酗酒。
适用语境与履行义务
-/
def check_5ecfb808a05d_13 : Rule :=
  ⟨"婚丧嫁娶、民俗节庆、商务活动、亲友聚会等用餐的组织者", "婚丧嫁娶、民俗节庆、商务活动、亲友聚会等用餐的组织者", "", "自觉抵制奢侈浪费陋习，合理安排餐饮品种、数量，倡导文明健康餐饮方式，反对酗酒", .duty⟩
theorem rule_5ecfb808a05d_13 (e : Evidence) :
    review check_5ecfb808a05d_13 e = outcome check_5ecfb808a05d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ecfb808a05d_13.context = .yes ∧ e.party check_5ecfb808a05d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ecfb808a05d_13.action = .yes ∧ qualification check_5ecfb808a05d_13 e = .yes :=
  review_iff check_5ecfb808a05d_13 e
example : tests check_5ecfb808a05d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第七条（节选）　自治州人民政府应当对古茶树资源开发利用进行统一规划。
适用语境与履行义务
-/
def check_6ef9ae6f3ce0_7 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "对古茶树资源开发利用进行统一规划", .duty⟩
theorem rule_6ef9ae6f3ce0_7 (e : Evidence) :
    review check_6ef9ae6f3ce0_7 e = outcome check_6ef9ae6f3ce0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ef9ae6f3ce0_7.context = .yes ∧ e.party check_6ef9ae6f3ce0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ef9ae6f3ce0_7.action = .yes ∧ qualification check_6ef9ae6f3ce0_7 e = .yes :=
  review_iff check_6ef9ae6f3ce0_7 e
example : tests check_6ef9ae6f3ce0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
