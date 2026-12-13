import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十条（节选）　市人民代表大会法制委员会（以下简称法制委员会）根据各代表团、有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01f462d4213f_20 : Rule :=
  ⟨"市人民代表大会法制委员会（以下简称法制委员会）根据各代表团、有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_01f462d4213f_20 (e : Evidence) :
    review check_01f462d4213f_20 e = outcome check_01f462d4213f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_01f462d4213f_20.context = .yes ∧ e.party check_01f462d4213f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01f462d4213f_20.action = .yes ∧ qualification check_01f462d4213f_20 e = .yes :=
  review_iff check_01f462d4213f_20 e
example : tests check_01f462d4213f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第十九条（节选）　因供水企业抄表错误、水表计量不准等多收的水费，应当于错误校正后的下一个收费周期内予以退还。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22bbf3183a68_19 : Rule :=
  ⟨"因供水企业抄表错误、水表计量不准等多收的水费，", "本分句依上下文确定的适用主体", "", "于错误校正后的下一个收费周期内予以退还", .duty⟩
theorem rule_22bbf3183a68_19 (e : Evidence) :
    review check_22bbf3183a68_19 e = outcome check_22bbf3183a68_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_22bbf3183a68_19.context = .yes ∧ e.party check_22bbf3183a68_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22bbf3183a68_19.action = .yes ∧ qualification check_22bbf3183a68_19 e = .yes :=
  review_iff check_22bbf3183a68_19 e
example : tests check_22bbf3183a68_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十条（节选）　抗震防灾专项规划和专篇中的抗震设防标准、建设用地评价与要求、抗震防灾措施，应当列为城乡规划的强制性内容，作为编制详细规划和实施城乡建设的依据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8e6ea65a6e3_10 : Rule :=
  ⟨"抗震防灾专项规划和专篇中的抗震设防标准、建设用地评价与要求、抗震防灾措施，", "本分句依上下文确定的适用主体", "", "列为城乡规划的强制性内容，作为编制详细规划和实施城乡建设的依据", .duty⟩
theorem rule_d8e6ea65a6e3_10 (e : Evidence) :
    review check_d8e6ea65a6e3_10 e = outcome check_d8e6ea65a6e3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e6ea65a6e3_10.context = .yes ∧ e.party check_d8e6ea65a6e3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e6ea65a6e3_10.action = .yes ∧ qualification check_d8e6ea65a6e3_10 e = .yes :=
  review_iff check_d8e6ea65a6e3_10 e
example : tests check_d8e6ea65a6e3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十五条（节选）　在红枫湖、百花湖、花溪水库、松柏山水库饮用水源一、二级保护区以及准保护区距湖面最高水位线500米以内，其他饮用水源一、二级保护区内，除执行有关法律、法规规定外，禁止新建小规模畜禽养殖场，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_870b444ca203_25 : Rule :=
  ⟨"在红枫湖、百花湖、花溪水库、松柏山水库饮用水源一、二级保护区以及准保护区距湖面最高水位线500米以内，其他饮用水源一、二级保护区内，除执行有关法律、法规规定外，", "本分句依上下文确定的适用主体", "", "新建小规模畜禽养殖场", .ban⟩
theorem rule_870b444ca203_25 (e : Evidence) :
    review check_870b444ca203_25 e = outcome check_870b444ca203_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_870b444ca203_25.context = .yes ∧ e.party check_870b444ca203_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_870b444ca203_25.action = .yes ∧ qualification check_870b444ca203_25 e = .yes :=
  review_iff check_870b444ca203_25 e
example : tests check_870b444ca203_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第三十二条（节选）　本条例施行前，己经投入使用、但是未完成结算决算、审核审计、竣工验收、产权登记、项目移交的政府投资项目，县级以上人民政府应当制定计划、规定期限，依法处理完毕，向同级人民代表大会常务委员会报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de214a59729b_32 : Rule :=
  ⟨"本条例施行前，己经投入使用、但是未完成结算决算、审核审计、竣工验收、产权登记、项目移交的政府投资项目", "县级以上人民政府", "", "制定计划、规定期限，依法处理完毕，向同级人民代表大会常务委员会报告", .duty⟩
theorem rule_de214a59729b_32 (e : Evidence) :
    review check_de214a59729b_32 e = outcome check_de214a59729b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_de214a59729b_32.context = .yes ∧ e.party check_de214a59729b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de214a59729b_32.action = .yes ∧ qualification check_de214a59729b_32 e = .yes :=
  review_iff check_de214a59729b_32 e
example : tests check_de214a59729b_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十九条（节选）　未经湿地公园管理机构同意，禁止在湿地公园内放生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c73f9a51d1e1_19 : Rule :=
  ⟨"未经湿地公园管理机构同意，", "本分句依上下文确定的适用主体", "", "在湿地公园内放生动物", .ban⟩
theorem rule_c73f9a51d1e1_19 (e : Evidence) :
    review check_c73f9a51d1e1_19 e = outcome check_c73f9a51d1e1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c73f9a51d1e1_19.context = .yes ∧ e.party check_c73f9a51d1e1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c73f9a51d1e1_19.action = .yes ∧ qualification check_c73f9a51d1e1_19 e = .yes :=
  review_iff check_c73f9a51d1e1_19 e
example : tests check_c73f9a51d1e1_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二十三条（节选）　经依法批准在青岩古镇保护范围内举办相关活动的单位和个人，应当在现场设置必要的临时保护设施，确保传统格局、历史风貌和保护对象不受损害。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d95d3177fdf7_23 : Rule :=
  ⟨"经依法批准在青岩古镇保护范围内举办相关活动的单位和个人，", "本分句依上下文确定的适用主体", "", "在现场设置必要的临时保护设施，确保传统格局、历史风貌和保护对象不受损害", .duty⟩
theorem rule_d95d3177fdf7_23 (e : Evidence) :
    review check_d95d3177fdf7_23 e = outcome check_d95d3177fdf7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d95d3177fdf7_23.context = .yes ∧ e.party check_d95d3177fdf7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d95d3177fdf7_23.action = .yes ∧ qualification check_d95d3177fdf7_23 e = .yes :=
  review_iff check_d95d3177fdf7_23 e
example : tests check_d95d3177fdf7_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
