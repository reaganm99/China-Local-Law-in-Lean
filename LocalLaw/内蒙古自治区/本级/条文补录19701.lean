import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二十五条（节选）　旗县级以上人民政府应当按照国家和自治区有关规定为中医医疗机构配备专业技术人员，其中中医药专业人员应当占主体。
分句前提与独立义务核查
-/
def check_ee63266b09b3_25 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府", "", "按照国家和自治区有关规定为中医医疗机构配备专业技术人员", .duty⟩
theorem rule_ee63266b09b3_25 (e : Evidence) :
    review check_ee63266b09b3_25 e = outcome check_ee63266b09b3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_25.context = .yes ∧ e.party check_ee63266b09b3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_25.action = .yes ∧ qualification check_ee63266b09b3_25 e = .yes :=
  review_iff check_ee63266b09b3_25 e
example : tests check_ee63266b09b3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十八条（节选）　实行区域自治的民族人口特少的自治旗，经自治区人民代表大会常务委员会决定，可以少于二分之一。
分句前提与独立选择许可核查
-/
def check_7af522fa468a_18 : Rule :=
  ⟨"实行区域自治的民族人口特少的自治旗，经自治区人民代表大会常务委员会决定，", "本分句依上下文确定的适用主体", "", "少于二分之一", .choice⟩
theorem rule_7af522fa468a_18 (e : Evidence) :
    review check_7af522fa468a_18 e = outcome check_7af522fa468a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7af522fa468a_18.context = .yes ∧ e.party check_7af522fa468a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7af522fa468a_18.action = .yes ∧ qualification check_7af522fa468a_18 e = .yes :=
  review_iff check_7af522fa468a_18 e
example : tests check_7af522fa468a_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第五十条（节选）　各级人民政府及其有关部门应当加强禁止、限制露天焚烧秸秆、落叶的法治宣传教育，广播、电视、报刊、网络等媒体应当发挥舆论引导和监督作用。
分句前提与独立义务核查
-/
def check_d4b55fb3a4a9_50 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及其有关部门", "", "加强禁止、限制露天焚烧秸秆、落叶的法治宣传教育", .duty⟩
theorem rule_d4b55fb3a4a9_50 (e : Evidence) :
    review check_d4b55fb3a4a9_50 e = outcome check_d4b55fb3a4a9_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b55fb3a4a9_50.context = .yes ∧ e.party check_d4b55fb3a4a9_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b55fb3a4a9_50.action = .yes ∧ qualification check_d4b55fb3a4a9_50 e = .yes :=
  review_iff check_d4b55fb3a4a9_50 e
example : tests check_d4b55fb3a4a9_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十六条（节选）　前款规定以外的其他生产经营单位，应当依法设置安全生产管理机构或者配备安全生产管理人员。
分句前提与独立义务核查
-/
def check_fafc701849f9_16 : Rule :=
  ⟨"前款规定以外的其他生产经营单位，", "本分句依上下文确定的适用主体", "依法", "设置安全生产管理机构或者配备安全生产管理人员", .duty⟩
theorem rule_fafc701849f9_16 (e : Evidence) :
    review check_fafc701849f9_16 e = outcome check_fafc701849f9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_16.context = .yes ∧ e.party check_fafc701849f9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_16.action = .yes ∧ qualification check_fafc701849f9_16 e = .yes :=
  review_iff check_fafc701849f9_16 e
example : tests check_fafc701849f9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十七条（节选）　前款规定以外的生产经营单位，应当配备注册安全工程师或者委托安全生产中介机构选派注册安全工程师提供安全生产服务。
分句前提与独立义务核查
-/
def check_fafc701849f9_17 : Rule :=
  ⟨"前款规定以外的生产经营单位，", "本分句依上下文确定的适用主体", "", "配备注册安全工程师或者委托安全生产中介机构选派注册安全工程师提供安全生产服务", .duty⟩
theorem rule_fafc701849f9_17 (e : Evidence) :
    review check_fafc701849f9_17 e = outcome check_fafc701849f9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_17.context = .yes ∧ e.party check_fafc701849f9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_17.action = .yes ∧ qualification check_fafc701849f9_17 e = .yes :=
  review_iff check_fafc701849f9_17 e
example : tests check_fafc701849f9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十四条（节选）　宗教活动场所应当自觉抵御境外势力利用宗教进行渗透，不得进行违背社会公德、违背本宗教教义教规的活动，不得利用宗教非法敛财或者利用封建迷信骗取钱财，不得为他人非法敛财或者骗取钱财等违法活动提供条件。
分句前提与独立义务核查
-/
def check_2e018201071f_34 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所", "", "自觉抵御境外势力利用宗教进行渗透", .duty⟩
theorem rule_2e018201071f_34 (e : Evidence) :
    review check_2e018201071f_34 e = outcome check_2e018201071f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e018201071f_34.context = .yes ∧ e.party check_2e018201071f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e018201071f_34.action = .yes ∧ qualification check_2e018201071f_34 e = .yes :=
  review_iff check_2e018201071f_34 e
example : tests check_2e018201071f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十一条（节选）　经营者应当向消费者提供商品或者服务的真实情况，不得作虚假表示，不得进行欺骗性的现场演示和说明等销售诱导活动。
分句前提与独立义务核查
-/
def check_ea70e8b522a3_11 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "向消费者提供商品或者服务的真实情况", .duty⟩
theorem rule_ea70e8b522a3_11 (e : Evidence) :
    review check_ea70e8b522a3_11 e = outcome check_ea70e8b522a3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_11.context = .yes ∧ e.party check_ea70e8b522a3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_11.action = .yes ∧ qualification check_ea70e8b522a3_11 e = .yes :=
  review_iff check_ea70e8b522a3_11 e
example : tests check_ea70e8b522a3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十六条（节选）　提供家政服务的经营者应当向消费者明示营业执照等合法证件、资质等级、服务项目、收费标准等信息，核实并提供家政服务人员身份资料、健康状况、技能培训等有关情况，不得擅自更换家政服务人员或者降低服务标准，不得作虚假或者引人误解的宣传。
分句前提与独立义务核查
-/
def check_ea70e8b522a3_36 : Rule :=
  ⟨"本条适用范围与共同条件", "提供家政服务的经营者", "", "向消费者明示营业执照等合法证件、资质等级、服务项目、收费标准等信息", .duty⟩
theorem rule_ea70e8b522a3_36 (e : Evidence) :
    review check_ea70e8b522a3_36 e = outcome check_ea70e8b522a3_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_36.context = .yes ∧ e.party check_ea70e8b522a3_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_36.action = .yes ∧ qualification check_ea70e8b522a3_36 e = .yes :=
  review_iff check_ea70e8b522a3_36 e
example : tests check_ea70e8b522a3_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第六十四条（节选）　对被决定不起诉、附条件不起诉、被判处管制、宣告缓刑、免予刑事处罚、暂予监外执行、裁定假释等的未成年人，嘎查村民委员会、居民委员会应当协助公安机关、人民检察院、司法行政等部门开展帮助、教育、复学、行为矫正等工作。
分句前提与独立义务核查
-/
def check_061993441a02_64 : Rule :=
  ⟨"对被决定不起诉、附条件不起诉、被判处管制、宣告缓刑、免予刑事处罚、暂予监外执行、裁定假释等的未成年人", "嘎查村民委员会、居民委员会", "", "协助公安机关、人民检察院、司法行政等部门开展帮助、教育、复学、行为矫正等工作", .duty⟩
theorem rule_061993441a02_64 (e : Evidence) :
    review check_061993441a02_64 e = outcome check_061993441a02_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_64.context = .yes ∧ e.party check_061993441a02_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_64.action = .yes ∧ qualification check_061993441a02_64 e = .yes :=
  review_iff check_061993441a02_64 e
example : tests check_061993441a02_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
