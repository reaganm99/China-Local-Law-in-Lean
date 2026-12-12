import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十三条（节选）　制止无效的，应当向市场监督管理、工业商务和信息化、文体旅游广电等部门举报或者反映。
分句条件义务
-/
def check_1eb94c265baf_13 : Branch := ⟨.d, "制止无效的", "", "向市场监督管理、工业商务和信息化、文体旅游广电等部门举报或者反映", ""⟩
theorem rule_1eb94c265baf_13 (e) :
    evaluate check_1eb94c265baf_13 e = .opposed ↔ Violated check_1eb94c265baf_13 e :=
  conflict_iff _ _
example : tests check_1eb94c265baf_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第四十七条（节选）　自治条例、单行条例、地方性法规被修改的，应当公布新的文本；
分句条件义务
-/
def check_79f67560119f_47 : Branch := ⟨.d, "自治条例、单行条例、地方性法规被修改的", "", "公布新的文本", ""⟩
theorem rule_79f67560119f_47 (e) :
    evaluate check_79f67560119f_47 e = .opposed ↔ Violated check_79f67560119f_47 e :=
  conflict_iff _ _
example : tests check_79f67560119f_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第十三条（节选）　县（市）人民政府及其工作部门不得将各自职责范围内的职责事项派交村(居)民委员会承担，不得直接向村（居）民委员会派交工作任务。
两项禁止
-/
def check_d296dc6e4d52_13 : Branch := ⟨.bb, "", "县（市）人民政府及其工作部门", "将各自职责范围内的职责事项派交村(居)民委员会承担", "直接向村（居）民委员会派交工作任务"⟩
theorem rule_d296dc6e4d52_13 (e) :
    evaluate check_d296dc6e4d52_13 e = .opposed ↔ Violated check_d296dc6e4d52_13 e :=
  conflict_iff _ _
example : tests check_d296dc6e4d52_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
