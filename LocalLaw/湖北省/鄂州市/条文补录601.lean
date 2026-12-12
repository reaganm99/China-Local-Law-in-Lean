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

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_0e62c40738f6_32 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_0e62c40738f6_32 (e) :
    evaluate check_0e62c40738f6_32 e = .opposed ↔ Violated check_0e62c40738f6_32 e :=
  conflict_iff _ _
example : tests check_0e62c40738f6_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十二条（节选）　城市管理主管部门应当对举报及时处理、反馈，不得泄露举报人信息。
义务与禁止
-/
def check_e953b6735b21_32 : Branch := ⟨.db, "", "城市管理主管部门", "对举报及时处理、反馈", "泄露举报人信息"⟩
theorem rule_e953b6735b21_32 (e) :
    evaluate check_e953b6735b21_32 e = .opposed ↔ Violated check_e953b6735b21_32 e :=
  conflict_iff _ _
example : tests check_e953b6735b21_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖；
分句条件义务
-/
def check_07c1cb5ad336_10 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_07c1cb5ad336_10 (e) :
    evaluate check_07c1cb5ad336_10 e = .opposed ↔ Violated check_07c1cb5ad336_10 e :=
  conflict_iff _ _
example : tests check_07c1cb5ad336_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十七条（节选）　不具备密闭化运输条件的，应当委托具有相应条件的单位或者个人承运。
分句条件义务
-/
def check_07c1cb5ad336_17 : Branch := ⟨.d, "不具备密闭化运输条件的", "", "委托具有相应条件的单位或者个人承运", ""⟩
theorem rule_07c1cb5ad336_17 (e) :
    evaluate check_07c1cb5ad336_17 e = .opposed ↔ Violated check_07c1cb5ad336_17 e :=
  conflict_iff _ _
example : tests check_07c1cb5ad336_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第二十七条（节选）　属于违法行为的，应当及时报告有关行政执法部门，并协助调查。
条件下的两项义务
-/
def check_abfb1bdaf2ed_27 : Branch := ⟨.dd, "属于违法行为的", "", "及时报告有关行政执法部门", "协助调查"⟩
theorem rule_abfb1bdaf2ed_27 (e) :
    evaluate check_abfb1bdaf2ed_27 e = .opposed ↔ Violated check_abfb1bdaf2ed_27 e :=
  conflict_iff _ _
example : tests check_abfb1bdaf2ed_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十三条（节选）　已经被围垦或者筑坝拦汊的，应当按照湖泊保护规划，限期退垸（田、渔）还湖。
分句条件义务
-/
def check_2def3514f422_13 : Branch := ⟨.d, "已经被围垦或者筑坝拦汊的", "", "按照湖泊保护规划，限期退垸（田、渔）还湖", ""⟩
theorem rule_2def3514f422_13 (e) :
    evaluate check_2def3514f422_13 e = .opposed ↔ Violated check_2def3514f422_13 e :=
  conflict_iff _ _
example : tests check_2def3514f422_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第十九条（节选）　餐饮服务业经营者应当将油烟经净化设施处理后排放，不得通过城市市政雨水或者污水管道等设施排放油烟。
义务与禁止
-/
def check_641d34ee6e63_19 : Branch := ⟨.db, "", "餐饮服务业经营者", "将油烟经净化设施处理后排放", "通过城市市政雨水或者污水管道等设施排放油烟"⟩
theorem rule_641d34ee6e63_19 (e) :
    evaluate check_641d34ee6e63_19 e = .opposed ↔ Violated check_641d34ee6e63_19 e :=
  conflict_iff _ _
example : tests check_641d34ee6e63_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
