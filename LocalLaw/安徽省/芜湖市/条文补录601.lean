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

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第二十条（节选）　常务委员会分组审议法规案时，应当全文宣读法规草案或者法规草案修改稿；
分句条件义务
-/
def check_abaac634bcf3_20 : Branch := ⟨.d, "常务委员会分组审议法规案时", "", "全文宣读法规草案或者法规草案修改稿", ""⟩
theorem rule_abaac634bcf3_20 (e) :
    evaluate check_abaac634bcf3_20 e = .opposed ↔ Violated check_abaac634bcf3_20 e :=
  conflict_iff _ _
example : tests check_abaac634bcf3_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十二条（节选）　犬只完成免疫接种后，农业农村部门应当向养犬人发放犬只狂犬病免疫证明，并为犬只植入电子标识。
条件下的两项义务
-/
def check_4442d830991b_12 : Branch := ⟨.dd, "犬只完成免疫接种后", "农业农村部门", "向养犬人发放犬只狂犬病免疫证明", "为犬只植入电子标识"⟩
theorem rule_4442d830991b_12 (e) :
    evaluate check_4442d830991b_12 e = .opposed ↔ Violated check_4442d830991b_12 e :=
  conflict_iff _ _
example : tests check_4442d830991b_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十八条（节选）　属于违法行为的，应当及时采取合理措施制止、向有关行政主管部门报告并协助处理。
分句条件义务
-/
def check_aa450d498e0e_18 : Branch := ⟨.d, "属于违法行为的", "", "及时采取合理措施制止、向有关行政主管部门报告并协助处理", ""⟩
theorem rule_aa450d498e0e_18 (e) :
    evaluate check_aa450d498e0e_18 e = .opposed ↔ Violated check_aa450d498e0e_18 e :=
  conflict_iff _ _
example : tests check_aa450d498e0e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十八条（节选）　采伐护堤护岸林木的，应当依法办理采伐许可手续，并完成规定的更新补种任务。
条件下的两项义务
-/
def check_f9994dfa1545_18 : Branch := ⟨.dd, "采伐护堤护岸林木的", "", "依法办理采伐许可手续", "完成规定的更新补种任务"⟩
theorem rule_f9994dfa1545_18 (e) :
    evaluate check_f9994dfa1545_18 e = .opposed ↔ Violated check_f9994dfa1545_18 e :=
  conflict_iff _ _
example : tests check_f9994dfa1545_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《芜湖市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
原文节选
第六条（节选）　劝阻不成的，应当向公安机关报告。
分句条件义务
-/
def check_20cef27b6b12_6 : Branch := ⟨.d, "劝阻不成的", "", "向公安机关报告", ""⟩
theorem rule_20cef27b6b12_6 (e) :
    evaluate check_20cef27b6b12_6 e = .opposed ↔ Violated check_20cef27b6b12_6 e :=
  conflict_iff _ _
example : tests check_20cef27b6b12_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第二十条（节选）　发现吸烟的，场所的所有者、经营者、管理者应当即时劝阻。
分句条件义务
-/
def check_01d12d6e9bbe_20 : Branch := ⟨.d, "发现吸烟的", "场所的所有者、经营者、管理者", "即时劝阻", ""⟩
theorem rule_01d12d6e9bbe_20 (e) :
    evaluate check_01d12d6e9bbe_20 e = .opposed ↔ Violated check_01d12d6e9bbe_20 e :=
  conflict_iff _ _
example : tests check_01d12d6e9bbe_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
