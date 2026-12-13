import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四十九条（节选）　如果法规解释草案比较成熟且修改意见较少，可以只提交审议结果的报告。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f42f8f9dbd44_49 : Rule :=
  ⟨"如果法规解释草案比较成熟且修改意见较少，", "本分句依上下文确定的适用主体", "", "只提交审议结果的报告", .choice⟩
theorem rule_f42f8f9dbd44_49 (e : Evidence) :
    review check_f42f8f9dbd44_49 e = outcome check_f42f8f9dbd44_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42f8f9dbd44_49.context = .yes ∧ e.party check_f42f8f9dbd44_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42f8f9dbd44_49.action = .yes ∧ qualification check_f42f8f9dbd44_49 e = .yes :=
  review_iff check_f42f8f9dbd44_49 e
example : tests check_f42f8f9dbd44_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五十九条（节选）　有关建议应当同时抄送市政府法制机构。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f42f8f9dbd44_59 : Rule :=
  ⟨"本条适用范围与共同条件", "有关建议", "", "同时抄送市政府法制机构", .duty⟩
theorem rule_f42f8f9dbd44_59 (e : Evidence) :
    review check_f42f8f9dbd44_59 e = outcome check_f42f8f9dbd44_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42f8f9dbd44_59.context = .yes ∧ e.party check_f42f8f9dbd44_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42f8f9dbd44_59.action = .yes ∧ qualification check_f42f8f9dbd44_59 e = .yes :=
  review_iff check_f42f8f9dbd44_59 e
example : tests check_f42f8f9dbd44_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十二条（节选）　向社会公布档案，应当遵守国家保密规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ee9238dac74_22 : Rule :=
  ⟨"向社会公布档案，", "本分句依上下文确定的适用主体", "", "遵守国家保密规定", .duty⟩
theorem rule_1ee9238dac74_22 (e : Evidence) :
    review check_1ee9238dac74_22 e = outcome check_1ee9238dac74_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee9238dac74_22.context = .yes ∧ e.party check_1ee9238dac74_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee9238dac74_22.action = .yes ∧ qualification check_1ee9238dac74_22 e = .yes :=
  review_iff check_1ee9238dac74_22 e
example : tests check_1ee9238dac74_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十三条（节选）　禁止采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a34b40b41280_43 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息", .ban⟩
theorem rule_a34b40b41280_43 (e : Evidence) :
    review check_a34b40b41280_43 e = outcome check_a34b40b41280_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34b40b41280_43.context = .yes ∧ e.party check_a34b40b41280_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34b40b41280_43.action = .yes ∧ qualification check_a34b40b41280_43 e = .yes :=
  review_iff check_a34b40b41280_43 e
example : tests check_a34b40b41280_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十四条（节选）　对学校、幼儿园、养老机构、医院、商场、地震避难场馆、交通枢纽等人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工，采取有效措施，增强抗震设防能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_514c960d3cd1_24 : Rule :=
  ⟨"对学校、幼儿园、养老机构、医院、商场、地震避难场馆、交通枢纽等人员密集场所的建设工程，", "本分句依上下文确定的适用主体", "", "按照高于当地房屋建筑的抗震设防要求进行设计和施工，采取有效措施，增强抗震设防能力", .duty⟩
theorem rule_514c960d3cd1_24 (e : Evidence) :
    review check_514c960d3cd1_24 e = outcome check_514c960d3cd1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_514c960d3cd1_24.context = .yes ∧ e.party check_514c960d3cd1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_514c960d3cd1_24.action = .yes ∧ qualification check_514c960d3cd1_24 e = .yes :=
  review_iff check_514c960d3cd1_24 e
example : tests check_514c960d3cd1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十一条（节选）　市、县级人民政府应当建设应急水源或者备用水源，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_481b91635ff2_11 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级人民政府", "", "建设应急水源或者备用水源", .duty⟩
theorem rule_481b91635ff2_11 (e : Evidence) :
    review check_481b91635ff2_11 e = outcome check_481b91635ff2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_481b91635ff2_11.context = .yes ∧ e.party check_481b91635ff2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_481b91635ff2_11.action = .yes ∧ qualification check_481b91635ff2_11 e = .yes :=
  review_iff check_481b91635ff2_11 e
example : tests check_481b91635ff2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
