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

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第七条（节选）　确需变更的，应当通过论证、听证等方式听取专家和公众的意见，并报原审批机关批准。
条件下的两项义务
-/
def check_d9fef56c45ff_7 : Branch := ⟨.dd, "确需变更的", "", "通过论证、听证等方式听取专家和公众的意见", "报原审批机关批准"⟩
theorem rule_d9fef56c45ff_7 (e) :
    evaluate check_d9fef56c45ff_7 e = .opposed ↔ Violated check_d9fef56c45ff_7 e :=
  conflict_iff _ _
example : tests check_d9fef56c45ff_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第八条（节选）　因市政工程等公益性建设项目确需占用公园用地或者占用规划确定的公园建设用地的，应当按照法定程序和批准权限办理，并就近补划相应的公园用地。
条件下的两项义务
-/
def check_d9fef56c45ff_8 : Branch := ⟨.dd, "因市政工程等公益性建设项目确需占用公园用地或者占用规划确定的公园建设用地的", "", "按照法定程序和批准权限办理", "就近补划相应的公园用地"⟩
theorem rule_d9fef56c45ff_8 (e) :
    evaluate check_d9fef56c45ff_8 e = .opposed ↔ Violated check_d9fef56c45ff_8 e :=
  conflict_iff _ _
example : tests check_d9fef56c45ff_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十一条（节选）　被检查单位应当积极配合，不得阻挠、妨碍检查活动。
义务与禁止
-/
def check_05dff3cf953a_11 : Branch := ⟨.db, "", "被检查单位", "积极配合", "阻挠、妨碍检查活动"⟩
theorem rule_05dff3cf953a_11 (e) :
    evaluate check_05dff3cf953a_11 e = .opposed ↔ Violated check_05dff3cf953a_11 e :=
  conflict_iff _ _
example : tests check_05dff3cf953a_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第六条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_8141e4b42705_6 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_8141e4b42705_6 (e) :
    evaluate check_8141e4b42705_6 e = .opposed ↔ Violated check_8141e4b42705_6 e :=
  conflict_iff _ _
example : tests check_8141e4b42705_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文节选
第八条（节选）　在乡村规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，查处机关应当责令停止建设、限期改正；
分句条件义务
-/
def check_51c1307cb046_8 : Branch := ⟨.d, "在乡村规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "查处机关", "责令停止建设、限期改正", ""⟩
theorem rule_51c1307cb046_8 (e) :
    evaluate check_51c1307cb046_8 e = .opposed ↔ Violated check_51c1307cb046_8 e :=
  conflict_iff _ _
example : tests check_51c1307cb046_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第十条（节选）　确需驶入的，应当报经市人民政府公安机关批准。
分句条件义务
-/
def check_393c663015b8_10 : Branch := ⟨.d, "确需驶入的", "", "报经市人民政府公安机关批准", ""⟩
theorem rule_393c663015b8_10 (e) :
    evaluate check_393c663015b8_10 e = .opposed ↔ Violated check_393c663015b8_10 e :=
  conflict_iff _ _
example : tests check_393c663015b8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
