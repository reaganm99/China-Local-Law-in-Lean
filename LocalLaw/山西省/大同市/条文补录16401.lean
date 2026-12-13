import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第八条（节选）　不得布局老年人社会福利、教育和劳动密集型工业等设施项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8950c058a24_8 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "布局老年人社会福利、教育和劳动密集型工业等设施项目", .ban⟩
theorem rule_d8950c058a24_8 (e : Evidence) :
    review check_d8950c058a24_8 e = outcome check_d8950c058a24_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8950c058a24_8.context = .yes ∧ e.party check_d8950c058a24_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8950c058a24_8.action = .yes ∧ qualification check_d8950c058a24_8 e = .yes :=
  review_iff check_d8950c058a24_8 e
example : tests check_d8950c058a24_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十三条（节选）　城乡规划确定的铁路、公路、港口、机场、道路、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、人防工程设施、河道、水库、水源地、历史文化保护区、自然保护区、风景名胜区、防汛通道、消防通道、垃圾填埋场及焚烧厂、污水处理厂和公共服务设施用地以及其他需要依法保护的用地，禁止擅自改变用途。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f61218c63b89_33 : Rule :=
  ⟨"城乡规划确定的铁路、公路、港口、机场、道路、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、人防工程设施、河道、水库、水源地、历史文化保护区、自然保护区、风景名胜区、防汛通道、消防通道、垃圾填埋场及焚烧厂、污水处理厂和公共服务设施用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "", "擅自改变用途", .ban⟩
theorem rule_f61218c63b89_33 (e : Evidence) :
    review check_f61218c63b89_33 e = outcome check_f61218c63b89_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f61218c63b89_33.context = .yes ∧ e.party check_f61218c63b89_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f61218c63b89_33.action = .yes ∧ qualification check_f61218c63b89_33 e = .yes :=
  review_iff check_f61218c63b89_33 e
example : tests check_f61218c63b89_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第十六条（节选）　逾期未办理的，养犬登记证失效，登记机关应当注销其养犬登记。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5432534a8641_16 : Rule :=
  ⟨"逾期未办理的，养犬登记证失效", "登记机关", "", "注销其养犬登记", .duty⟩
theorem rule_5432534a8641_16 (e : Evidence) :
    review check_5432534a8641_16 e = outcome check_5432534a8641_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5432534a8641_16.context = .yes ∧ e.party check_5432534a8641_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5432534a8641_16.action = .yes ∧ qualification check_5432534a8641_16 e = .yes :=
  review_iff check_5432534a8641_16 e
example : tests check_5432534a8641_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十一条（节选）　禁止买卖、加工、随意弃置犬只尸体。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5432534a8641_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "买卖、加工、随意弃置犬只尸体", .ban⟩
theorem rule_5432534a8641_21 (e : Evidence) :
    review check_5432534a8641_21 e = outcome check_5432534a8641_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5432534a8641_21.context = .yes ∧ e.party check_5432534a8641_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5432534a8641_21.action = .yes ∧ qualification check_5432534a8641_21 e = .yes :=
  review_iff check_5432534a8641_21 e
example : tests check_5432534a8641_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十五条（节选）　未经施工图审查机构审查合格的工程，市、县（区）住房城乡建设主管部门不予办理工程报建、招标备案手续，不得颁发施工许可证，工程质量监督机构不予办理质量监督注册。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f8c9cf8043e2_15 : Rule :=
  ⟨"未经施工图审查机构审查合格的工程，市、县（区）住房城乡建设主管部门不予办理工程报建、招标备案手续，", "本分句依上下文确定的适用主体", "", "颁发施工许可证，工程质量监督机构不予办理质量监督注册", .ban⟩
theorem rule_f8c9cf8043e2_15 (e : Evidence) :
    review check_f8c9cf8043e2_15 e = outcome check_f8c9cf8043e2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8c9cf8043e2_15.context = .yes ∧ e.party check_f8c9cf8043e2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8c9cf8043e2_15.action = .yes ∧ qualification check_f8c9cf8043e2_15 e = .yes :=
  review_iff check_f8c9cf8043e2_15 e
example : tests check_f8c9cf8043e2_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第四条（节选）　户外广告应当规范设置，合理布局，符合城市规划的要求，与城市风貌相协调。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bb825c5980f3_4 : Rule :=
  ⟨"户外广告", "本分句依上下文确定的适用主体", "", "规范设置，合理布局，符合城市规划的要求，与城市风貌相协调", .duty⟩
theorem rule_bb825c5980f3_4 (e : Evidence) :
    review check_bb825c5980f3_4 e = outcome check_bb825c5980f3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb825c5980f3_4.context = .yes ∧ e.party check_bb825c5980f3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb825c5980f3_4.action = .yes ∧ qualification check_bb825c5980f3_4 e = .yes :=
  review_iff check_bb825c5980f3_4 e
example : tests check_bb825c5980f3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第三条（节选）　提倡文明节俭办事，反对大操大办，严禁借办丧事搞封建迷信活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4282971dfe6b_3 : Rule :=
  ⟨"提倡文明节俭办事，反对大操大办，", "本分句依上下文确定的适用主体", "", "借办丧事搞封建迷信活动", .ban⟩
theorem rule_4282971dfe6b_3 (e : Evidence) :
    review check_4282971dfe6b_3 e = outcome check_4282971dfe6b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4282971dfe6b_3.context = .yes ∧ e.party check_4282971dfe6b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4282971dfe6b_3.action = .yes ∧ qualification check_4282971dfe6b_3 e = .yes :=
  review_iff check_4282971dfe6b_3 e
example : tests check_4282971dfe6b_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十七条（节选）　不可移动文物、历史建筑、传统风貌建筑的管理人或者使用人，应当按照有关消防技术标准和管理规定，建立健全消防安全管理制度，并根据建筑结构、文物性质等特点，采取针对性的消防安全措施，消除火灾隐患。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_117594f21418_17 : Rule :=
  ⟨"不可移动文物、历史建筑、传统风貌建筑的管理人或者使用人，", "本分句依上下文确定的适用主体", "", "按照有关消防技术标准和管理规定，建立健全消防安全管理制度，并根据建筑结构、文物性质等特点，采取针对性的消防安全措施，消除火灾隐患", .duty⟩
theorem rule_117594f21418_17 (e : Evidence) :
    review check_117594f21418_17 e = outcome check_117594f21418_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_117594f21418_17.context = .yes ∧ e.party check_117594f21418_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_117594f21418_17.action = .yes ∧ qualification check_117594f21418_17 e = .yes :=
  review_iff check_117594f21418_17 e
example : tests check_117594f21418_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第十三条（节选）　禁止在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋，破坏鸟巢等危及水鸟生存、繁衍的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cf50ac249548_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋，破坏鸟巢等危及水鸟生存、繁衍的活动", .ban⟩
theorem rule_cf50ac249548_13 (e : Evidence) :
    review check_cf50ac249548_13 e = outcome check_cf50ac249548_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf50ac249548_13.context = .yes ∧ e.party check_cf50ac249548_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf50ac249548_13.action = .yes ∧ qualification check_cf50ac249548_13 e = .yes :=
  review_iff check_cf50ac249548_13 e
example : tests check_cf50ac249548_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
