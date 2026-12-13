import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第十一条（节选）　金华双龙风景名胜区管理机构应当会同林业主管部门对风景名胜区内的古树名木进行调查建档，建立健全古树名木管理责任制，实行挂牌介绍和保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acbe2022b5f8_11 : Rule :=
  ⟨"金华双龙风景名胜区管理机构", "金华双龙风景名胜区管理机构", "", "会同林业主管部门对风景名胜区内的古树名木进行调查建档，建立健全古树名木管理责任制，实行挂牌介绍和保护", .duty⟩
theorem rule_acbe2022b5f8_11 (e : Evidence) :
    review check_acbe2022b5f8_11 e = outcome check_acbe2022b5f8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_acbe2022b5f8_11.context = .yes ∧ e.party check_acbe2022b5f8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acbe2022b5f8_11.action = .yes ∧ qualification check_acbe2022b5f8_11 e = .yes :=
  review_iff check_acbe2022b5f8_11 e
example : tests check_acbe2022b5f8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十九条（节选）　县（市、区）传统村落保护主管部门应当会同消防救援、自然资源和规划、农业农村、文化（文物）旅游等部门根据传统村落的实际情况制定消防安全保障方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_caf39de3900f_29 : Rule :=
  ⟨"县（市、区）传统村落保护主管部门", "县（市、区）传统村落保护主管部门", "", "会同消防救援、自然资源和规划、农业农村、文化（文物）旅游等部门根据传统村落的实际情况制定消防安全保障方案", .duty⟩
theorem rule_caf39de3900f_29 (e : Evidence) :
    review check_caf39de3900f_29 e = outcome check_caf39de3900f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_caf39de3900f_29.context = .yes ∧ e.party check_caf39de3900f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caf39de3900f_29.action = .yes ∧ qualification check_caf39de3900f_29 e = .yes :=
  review_iff check_caf39de3900f_29 e
example : tests check_caf39de3900f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第五条（节选）　公安机关或者依法接受其职权划转的行政机关是养犬管理的主管部门，应当建立养犬管理电子信息平台，负责养犬的登记、违规养犬行为的查处和除中心镇建成区外重点管理区流浪犬的捕捉以及狂犬的捕杀工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b009fa80391_5 : Rule :=
  ⟨"公安机关或者依法接受其职权划转的行政机关是养犬管理的主管部门，", "本分句依上下文确定的适用主体", "", "建立养犬管理电子信息平台，负责养犬的登记、违规养犬行为的查处和除中心镇建成区外重点管理区流浪犬的捕捉以及狂犬的捕杀工作", .duty⟩
theorem rule_4b009fa80391_5 (e : Evidence) :
    review check_4b009fa80391_5 e = outcome check_4b009fa80391_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b009fa80391_5.context = .yes ∧ e.party check_4b009fa80391_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b009fa80391_5.action = .yes ∧ qualification check_4b009fa80391_5 e = .yes :=
  review_iff check_4b009fa80391_5 e
example : tests check_4b009fa80391_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第六条（节选）　村（居）民委员会、业主委员会、物业服务企业，应当协助养犬管理相关职能部门做好养犬管理工作，组织实施村（居）民公约、业主公约等养犬管理规约，开展文明养犬宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b009fa80391_6 : Rule :=
  ⟨"村（居）民委员会、业主委员会、物业服务企业，", "本分句依上下文确定的适用主体", "", "协助养犬管理相关职能部门做好养犬管理工作，组织实施村（居）民公约、业主公约等养犬管理规约，开展文明养犬宣传教育", .duty⟩
theorem rule_4b009fa80391_6 (e : Evidence) :
    review check_4b009fa80391_6 e = outcome check_4b009fa80391_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b009fa80391_6.context = .yes ∧ e.party check_4b009fa80391_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b009fa80391_6.action = .yes ∧ qualification check_4b009fa80391_6 e = .yes :=
  review_iff check_4b009fa80391_6 e
example : tests check_4b009fa80391_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第三十条（节选）　城市绿化行政主管部门应当对列为城市古树后备资源的城市树木进行鉴定、编号、登记，建立档案，设立标志，划定保护范围，明确养护责任人，加强养护管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76c62f684cd1_30 : Rule :=
  ⟨"城市绿化行政主管部门", "城市绿化行政主管部门", "", "对列为城市古树后备资源的城市树木进行鉴定、编号、登记，建立档案，设立标志，划定保护范围，明确养护责任人，加强养护管理", .duty⟩
theorem rule_76c62f684cd1_30 (e : Evidence) :
    review check_76c62f684cd1_30 e = outcome check_76c62f684cd1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c62f684cd1_30.context = .yes ∧ e.party check_76c62f684cd1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c62f684cd1_30.action = .yes ∧ qualification check_76c62f684cd1_30 e = .yes :=
  review_iff check_76c62f684cd1_30 e
example : tests check_76c62f684cd1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十条（节选）　医疗、金融、通信、交通、生活缴费等服务行业，应当保留人工咨询、现金支付等传统服务方式，为老年人提供优先、便利服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c4d12b4644d_20 : Rule :=
  ⟨"医疗、金融、通信、交通、生活缴费等服务行业，", "本分句依上下文确定的适用主体", "", "保留人工咨询、现金支付等传统服务方式，为老年人提供优先、便利服务", .duty⟩
theorem rule_1c4d12b4644d_20 (e : Evidence) :
    review check_1c4d12b4644d_20 e = outcome check_1c4d12b4644d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c4d12b4644d_20.context = .yes ∧ e.party check_1c4d12b4644d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c4d12b4644d_20.action = .yes ∧ qualification check_1c4d12b4644d_20 e = .yes :=
  review_iff check_1c4d12b4644d_20 e
example : tests check_1c4d12b4644d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十七条（节选）　革除滥食野生动物陋习，不得非法食用、买卖野生动物及其制品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_801df106f9dd_17 : Rule :=
  ⟨"革除滥食野生动物陋习，", "本分句依上下文确定的适用主体", "", "非法食用、买卖野生动物及其制品", .ban⟩
theorem rule_801df106f9dd_17 (e : Evidence) :
    review check_801df106f9dd_17 e = outcome check_801df106f9dd_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_801df106f9dd_17.context = .yes ∧ e.party check_801df106f9dd_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_801df106f9dd_17.action = .yes ∧ qualification check_801df106f9dd_17 e = .yes :=
  review_iff check_801df106f9dd_17 e
example : tests check_801df106f9dd_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十二条（节选）　市、县（市、区）人民政府可以根据保护工作的实际需要划定不可移动红色资源保护范围，并向社会公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c75a32c3a4b7_12 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据保护工作的实际需要划定不可移动红色资源保护范围，并向社会公布", .choice⟩
theorem rule_c75a32c3a4b7_12 (e : Evidence) :
    review check_c75a32c3a4b7_12 e = outcome check_c75a32c3a4b7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c75a32c3a4b7_12.context = .yes ∧ e.party check_c75a32c3a4b7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c75a32c3a4b7_12.action = .yes ∧ qualification check_c75a32c3a4b7_12 e = .yes :=
  review_iff check_c75a32c3a4b7_12 e
example : tests check_c75a32c3a4b7_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第三十条（节选）　在轨道交通特别保护区内，除必需的道路、市政、园林、环卫、人防等基础设施工程和特别保护区划定前已经取得规划许可的建设工程以及其他依法取得规划许可的建设项目外，不得进行与轨道交通工程无关的建设活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0df844969d1_30 : Rule :=
  ⟨"在轨道交通特别保护区内，除必需的道路、市政、园林、环卫、人防等基础设施工程和特别保护区划定前已经取得规划许可的建设工程以及其他依法取得规划许可的建设项目外，", "本分句依上下文确定的适用主体", "", "进行与轨道交通工程无关的建设活动", .ban⟩
theorem rule_f0df844969d1_30 (e : Evidence) :
    review check_f0df844969d1_30 e = outcome check_f0df844969d1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0df844969d1_30.context = .yes ∧ e.party check_f0df844969d1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0df844969d1_30.action = .yes ∧ qualification check_f0df844969d1_30 e = .yes :=
  review_iff check_f0df844969d1_30 e
example : tests check_f0df844969d1_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
