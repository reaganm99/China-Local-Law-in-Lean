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
第四条（节选）　黔西南州人民政府应当协同百色市人民政府、曲靖市人民政府共同组织有关部门和县级人民政府，按照万峰湖生态保护与发展要求编制水资源及其生态、大气、土壤、生物多样性、森林资源、碳排放、资源环境承载能力等生态环境指标体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa39033faa96_4 : Rule :=
  ⟨"黔西南州人民政府", "黔西南州人民政府", "", "协同百色市人民政府、曲靖市人民政府共同组织有关部门和县级人民政府，按照万峰湖生态保护与发展要求编制水资源及其生态、大气、土壤、生物多样性、森林资源、碳排放、资源环境承载能力等生态环境指标体系", .duty⟩
theorem rule_aa39033faa96_4 (e : Evidence) :
    review check_aa39033faa96_4 e = outcome check_aa39033faa96_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_4.context = .yes ∧ e.party check_aa39033faa96_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_4.action = .yes ∧ qualification check_aa39033faa96_4 e = .yes :=
  review_iff check_aa39033faa96_4 e
example : tests check_aa39033faa96_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十二条（节选）　兴义市人民政府和安龙县人民政府应当核定本行政区域万峰湖生态养殖承载量，依据承载能力制定生态水产养殖规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa39033faa96_12 : Rule :=
  ⟨"兴义市人民政府和安龙县人民政府", "兴义市人民政府和安龙县人民政府", "", "核定本行政区域万峰湖生态养殖承载量，依据承载能力制定生态水产养殖规划", .duty⟩
theorem rule_aa39033faa96_12 (e : Evidence) :
    review check_aa39033faa96_12 e = outcome check_aa39033faa96_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_12.context = .yes ∧ e.party check_aa39033faa96_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_12.action = .yes ∧ qualification check_aa39033faa96_12 e = .yes :=
  review_iff check_aa39033faa96_12 e
example : tests check_aa39033faa96_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十五条（节选）　万峰湖保护区域县级人民政府应当在干流、支流重点村寨建设垃圾污水处理设施，控制垃圾、生活污水、畜禽废弃物排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa39033faa96_15 : Rule :=
  ⟨"万峰湖保护区域县级人民政府", "万峰湖保护区域县级人民政府", "", "在干流、支流重点村寨建设垃圾污水处理设施，控制垃圾、生活污水、畜禽废弃物排放", .duty⟩
theorem rule_aa39033faa96_15 (e : Evidence) :
    review check_aa39033faa96_15 e = outcome check_aa39033faa96_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_15.context = .yes ∧ e.party check_aa39033faa96_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_15.action = .yes ∧ qualification check_aa39033faa96_15 e = .yes :=
  review_iff check_aa39033faa96_15 e
example : tests check_aa39033faa96_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十六条（节选）　农民工遭受人身损害发生矛盾纠纷的，可以选择协商和解、申请调解、劳动仲裁、提起诉讼等方式，依法维护合法权益；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4e25d1c64d6_16 : Rule :=
  ⟨"农民工遭受人身损害发生矛盾纠纷的，", "本分句依上下文确定的适用主体", "", "选择协商和解、申请调解、劳动仲裁、提起诉讼等方式，依法维护合法权益", .choice⟩
theorem rule_f4e25d1c64d6_16 (e : Evidence) :
    review check_f4e25d1c64d6_16 e = outcome check_f4e25d1c64d6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e25d1c64d6_16.context = .yes ∧ e.party check_f4e25d1c64d6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e25d1c64d6_16.action = .yes ∧ qualification check_f4e25d1c64d6_16 e = .yes :=
  review_iff check_f4e25d1c64d6_16 e
example : tests check_f4e25d1c64d6_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十二条（节选）　个人和家庭应当树立文明、健康、理性、绿色消费理念，鼓励家庭培养形成科学健康、物尽其用、防止浪费的良好习惯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ecfb808a05d_12 : Rule :=
  ⟨"个人和家庭", "本分句依上下文确定的适用主体", "", "树立文明、健康、理性、绿色消费理念，鼓励家庭培养形成科学健康、物尽其用、防止浪费的良好习惯", .duty⟩
theorem rule_5ecfb808a05d_12 (e : Evidence) :
    review check_5ecfb808a05d_12 e = outcome check_5ecfb808a05d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ecfb808a05d_12.context = .yes ∧ e.party check_5ecfb808a05d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ecfb808a05d_12.action = .yes ∧ qualification check_5ecfb808a05d_12 e = .yes :=
  review_iff check_5ecfb808a05d_12 e
example : tests check_5ecfb808a05d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第十九条（节选）　古茶树生长环境受到威胁时，管护人应当向林业行政主管部门和农业行政主管部门报告，配合相关部门实施保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ef9ae6f3ce0_19 : Rule :=
  ⟨"古茶树生长环境受到威胁时，管护人", "本分句依上下文确定的适用主体", "", "向林业行政主管部门和农业行政主管部门报告，配合相关部门实施保护", .duty⟩
theorem rule_6ef9ae6f3ce0_19 (e : Evidence) :
    review check_6ef9ae6f3ce0_19 e = outcome check_6ef9ae6f3ce0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ef9ae6f3ce0_19.context = .yes ∧ e.party check_6ef9ae6f3ce0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ef9ae6f3ce0_19.action = .yes ∧ qualification check_6ef9ae6f3ce0_19 e = .yes :=
  review_iff check_6ef9ae6f3ce0_19 e
example : tests check_6ef9ae6f3ce0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
