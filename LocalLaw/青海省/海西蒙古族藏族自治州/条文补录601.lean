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

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四十三条（节选）　自治条例、单行条例、地方性法规被修改的，应当公布新的条例、法规文本；
分句条件义务
-/
def check_8d757626c2e2_43 : Branch := ⟨.d, "自治条例、单行条例、地方性法规被修改的", "", "公布新的条例、法规文本", ""⟩
theorem rule_8d757626c2e2_43 (e) :
    evaluate check_8d757626c2e2_43 e = .opposed ↔ Violated check_8d757626c2e2_43 e :=
  conflict_iff _ _
example : tests check_8d757626c2e2_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第十二条（节选）　共用消防设施因严重故障需紧急维修的，应当依法启动专项维修资金应急使用程序，确保建筑消防安全。
分句条件义务
-/
def check_edf68f6de4a6_12 : Branch := ⟨.d, "共用消防设施因严重故障需紧急维修的", "", "依法启动专项维修资金应急使用程序，确保建筑消防安全", ""⟩
theorem rule_edf68f6de4a6_12 (e) :
    evaluate check_edf68f6de4a6_12 e = .opposed ↔ Violated check_edf68f6de4a6_12 e :=
  conflict_iff _ _
example : tests check_edf68f6de4a6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
