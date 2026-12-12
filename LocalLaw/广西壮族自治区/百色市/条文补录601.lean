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

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第二十七条（节选）　停车收费的，应当在显著位置设置收费标识和信息公示牌；
分句条件义务
-/
def check_d8bfaac483b1_27 : Branch := ⟨.d, "停车收费的", "", "在显著位置设置收费标识和信息公示牌", ""⟩
theorem rule_d8bfaac483b1_27 (e) :
    evaluate check_d8bfaac483b1_27 e = .opposed ↔ Violated check_d8bfaac483b1_27 e :=
  conflict_iff _ _
example : tests check_d8bfaac483b1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第三十四条（节选）　举行重大活动或者发生突发公共事件时，相关区域道路停车泊位的经营者应当按照公安机关交通管理部门的要求，暂停该区域道路停车泊位经营。
分句条件义务
-/
def check_d8bfaac483b1_34 : Branch := ⟨.d, "举行重大活动或者发生突发公共事件时", "相关区域道路停车泊位的经营者", "按照公安机关交通管理部门的要求，暂停该区域道路停车泊位经营", ""⟩
theorem rule_d8bfaac483b1_34 (e) :
    evaluate check_d8bfaac483b1_34 e = .opposed ↔ Violated check_d8bfaac483b1_34 e :=
  conflict_iff _ _
example : tests check_d8bfaac483b1_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第九条（节选）　农贸市场专项规划经批准后，不得擅自修改；
分句条件禁止
-/
def check_a218b639cc4c_9 : Branch := ⟨.b, "农贸市场专项规划经批准后", "", "擅自修改", ""⟩
theorem rule_a218b639cc4c_9 (e) :
    evaluate check_a218b639cc4c_9 e = .opposed ↔ Violated check_a218b639cc4c_9 e :=
  conflict_iff _ _
example : tests check_a218b639cc4c_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第二十条（节选）　农贸市场经营管理者应当按照与经营者的约定及公示的服务内容、项目和标准收取相关费用，不得超出范围自立项目或者擅自加价；
义务与禁止
-/
def check_a218b639cc4c_20 : Branch := ⟨.db, "", "农贸市场经营管理者", "按照与经营者的约定及公示的服务内容、项目和标准收取相关费用", "超出范围自立项目或者擅自加价"⟩
theorem rule_a218b639cc4c_20 (e) :
    evaluate check_a218b639cc4c_20 e = .opposed ↔ Violated check_a218b639cc4c_20 e :=
  conflict_iff _ _
example : tests check_a218b639cc4c_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第十二条（节选）　对不属于本部门管理职责的，应当移送有管理权的部门依法处理。
分句条件义务
-/
def check_61ffad8d2e7d_12 : Branch := ⟨.d, "对不属于本部门管理职责的", "", "移送有管理权的部门依法处理", ""⟩
theorem rule_61ffad8d2e7d_12 (e) :
    evaluate check_61ffad8d2e7d_12 e = .opposed ↔ Violated check_61ffad8d2e7d_12 e :=
  conflict_iff _ _
example : tests check_61ffad8d2e7d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第十七条（节选）　工业集聚区污水集中处理设施运营单位应当保证污水处理设施正常运行，不得擅自停运。
义务与禁止
-/
def check_61ffad8d2e7d_17 : Branch := ⟨.db, "", "工业集聚区污水集中处理设施运营单位", "保证污水处理设施正常运行", "擅自停运"⟩
theorem rule_61ffad8d2e7d_17 (e) :
    evaluate check_61ffad8d2e7d_17 e = .opposed ↔ Violated check_61ffad8d2e7d_17 e :=
  conflict_iff _ _
example : tests check_61ffad8d2e7d_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第七条（节选）　明确市容和环境卫生管理责任区和管理责任人后，应当与责任人签订责任书，并向社会公布。
条件下的两项义务
-/
def check_5e148edcf900_7 : Branch := ⟨.dd, "明确市容和环境卫生管理责任区和管理责任人后", "", "与责任人签订责任书", "向社会公布"⟩
theorem rule_5e148edcf900_7 (e) :
    evaluate check_5e148edcf900_7 e = .opposed ↔ Violated check_5e148edcf900_7 e :=
  conflict_iff _ _
example : tests check_5e148edcf900_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十七条（节选）　采用密闭输送设备作业的，应当在装料、卸料处配备吸尘、喷淋等防尘设施，并保证其正常使用；
条件下的两项义务
-/
def check_dda2eaa1bdba_17 : Branch := ⟨.dd, "采用密闭输送设备作业的", "", "在装料、卸料处配备吸尘、喷淋等防尘设施", "保证其正常使用"⟩
theorem rule_dda2eaa1bdba_17 (e) :
    evaluate check_dda2eaa1bdba_17 e = .opposed ↔ Violated check_dda2eaa1bdba_17 e :=
  conflict_iff _ _
example : tests check_dda2eaa1bdba_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十九条（节选）　建设用地暂时不能开工的，建设单位应当对裸露土地进行覆盖；
分句条件义务
-/
def check_dda2eaa1bdba_19 : Branch := ⟨.d, "建设用地暂时不能开工的", "建设单位", "对裸露土地进行覆盖", ""⟩
theorem rule_dda2eaa1bdba_19 (e) :
    evaluate check_dda2eaa1bdba_19 e = .opposed ↔ Violated check_dda2eaa1bdba_19 e :=
  conflict_iff _ _
example : tests check_dda2eaa1bdba_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十二条（节选）　设计单位开展方案设计、初步设计和施工图设计时，应当按照规划条件、海绵城市建设技术标准和规范，同步编制海绵城市建设设计专篇。
分句条件义务
-/
def check_0201aaa4c06d_12 : Branch := ⟨.d, "设计单位开展方案设计、初步设计和施工图设计时", "", "按照规划条件、海绵城市建设技术标准和规范，同步编制海绵城市建设设计专篇", ""⟩
theorem rule_0201aaa4c06d_12 (e) :
    evaluate check_0201aaa4c06d_12 e = .opposed ↔ Violated check_0201aaa4c06d_12 e :=
  conflict_iff _ _
example : tests check_0201aaa4c06d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十四条（节选）　经验收合格的，建设单位应当将海绵城市设施以及相关资料移交运行维护主体。
分句条件义务
-/
def check_0201aaa4c06d_14 : Branch := ⟨.d, "经验收合格的", "建设单位", "将海绵城市设施以及相关资料移交运行维护主体", ""⟩
theorem rule_0201aaa4c06d_14 (e) :
    evaluate check_0201aaa4c06d_14 e = .opposed ↔ Violated check_0201aaa4c06d_14 e :=
  conflict_iff _ _
example : tests check_0201aaa4c06d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
