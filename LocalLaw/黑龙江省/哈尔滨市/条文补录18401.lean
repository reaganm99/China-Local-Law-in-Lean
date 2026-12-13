import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十七条（节选）　实施人工影响天气作业，应当使用符合国家强制性技术标准的作业设备，
首项明确行为的履行义务
-/
def check_b2d3751c88c0_27 : Rule :=
  ⟨"实施人工影响天气作业，", "本分句依上下文确定的适用主体", "", "使用符合国家强制性技术标准的作业设备", .duty⟩
theorem rule_b2d3751c88c0_27 (e : Evidence) :
    review check_b2d3751c88c0_27 e = outcome check_b2d3751c88c0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2d3751c88c0_27.context = .yes ∧ e.party check_b2d3751c88c0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2d3751c88c0_27.action = .yes ∧ qualification check_b2d3751c88c0_27 e = .yes :=
  review_iff check_b2d3751c88c0_27 e
example : tests check_b2d3751c88c0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十八条（节选）　城市轨道交通经营单位应当建立安全风险分级管控和隐患排查治理双重预防机制，
首项明确行为的履行义务
-/
def check_8bb90a4ad258_38 : Rule :=
  ⟨"本条适用范围与共同条件", "城市轨道交通经营单位", "", "建立安全风险分级管控和隐患排查治理双重预防机制", .duty⟩
theorem rule_8bb90a4ad258_38 (e : Evidence) :
    review check_8bb90a4ad258_38 e = outcome check_8bb90a4ad258_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bb90a4ad258_38.context = .yes ∧ e.party check_8bb90a4ad258_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bb90a4ad258_38.action = .yes ∧ qualification check_8bb90a4ad258_38 e = .yes :=
  review_iff check_8bb90a4ad258_38 e
example : tests check_8bb90a4ad258_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第三十六条（节选）　交易房屋已完成不动产转移登记的，或者房地产经纪服务合同、存量房买卖合同网签备案被注销的，受托银行应当依据房地产经纪网上管理和服务平台的不动产转移登记或者注销合同网签备案的信息，
首项明确行为的履行义务
-/
def check_149080b38a14_36 : Rule :=
  ⟨"交易房屋已完成不动产转移登记的，或者房地产经纪服务合同、存量房买卖合同网签备案被注销的，受托银行", "本分句依上下文确定的适用主体", "", "依据房地产经纪网上管理和服务平台的不动产转移登记或者注销合同网签备案的信息", .duty⟩
theorem rule_149080b38a14_36 (e : Evidence) :
    review check_149080b38a14_36 e = outcome check_149080b38a14_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_149080b38a14_36.context = .yes ∧ e.party check_149080b38a14_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_149080b38a14_36.action = .yes ∧ qualification check_149080b38a14_36 e = .yes :=
  review_iff check_149080b38a14_36 e
example : tests check_149080b38a14_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第五十一条（节选）　街道办事处、乡镇人民政府应当督促本辖区电梯使用管理单位查找和报告电梯安全隐患，
首项明确行为的履行义务
-/
def check_7772e4cc1411_51 : Rule :=
  ⟨"本条适用范围与共同条件", "街道办事处、乡镇人民政府", "", "督促本辖区电梯使用管理单位查找和报告电梯安全隐患", .duty⟩
theorem rule_7772e4cc1411_51 (e : Evidence) :
    review check_7772e4cc1411_51 e = outcome check_7772e4cc1411_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_7772e4cc1411_51.context = .yes ∧ e.party check_7772e4cc1411_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7772e4cc1411_51.action = .yes ∧ qualification check_7772e4cc1411_51 e = .yes :=
  review_iff check_7772e4cc1411_51 e
example : tests check_7772e4cc1411_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十八条（节选）　执行急救任务的院前医疗急救救护车应当配备三至五名随车人员，
首项明确行为的履行义务
-/
def check_f83d7fcb1036_18 : Rule :=
  ⟨"执行急救任务的院前医疗急救救护车", "本分句依上下文确定的适用主体", "", "配备三至五名随车人员", .duty⟩
theorem rule_f83d7fcb1036_18 (e : Evidence) :
    review check_f83d7fcb1036_18 e = outcome check_f83d7fcb1036_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f83d7fcb1036_18.context = .yes ∧ e.party check_f83d7fcb1036_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f83d7fcb1036_18.action = .yes ∧ qualification check_f83d7fcb1036_18 e = .yes :=
  review_iff check_f83d7fcb1036_18 e
example : tests check_f83d7fcb1036_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
