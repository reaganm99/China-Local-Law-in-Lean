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

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第十七条（节选）　涉及多个行政管理部门的，应当征求相关部门的意见。
分句条件义务
-/
def check_fcaf3647d60e_17 : Branch := ⟨.d, "涉及多个行政管理部门的", "", "征求相关部门的意见", ""⟩
theorem rule_fcaf3647d60e_17 (e) :
    evaluate check_fcaf3647d60e_17 e = .opposed ↔ Violated check_fcaf3647d60e_17 e :=
  conflict_iff _ _
example : tests check_fcaf3647d60e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_fcaf3647d60e_30 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_fcaf3647d60e_30 (e) :
    evaluate check_fcaf3647d60e_30 e = .opposed ↔ Violated check_fcaf3647d60e_30 e :=
  conflict_iff _ _
example : tests check_fcaf3647d60e_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第九条（节选）　对不属于本单位职责范围的，应当及时转交有关单位处理，并将转交情况告知举报人。
条件下的两项义务
-/
def check_ac4e1145cbad_9 : Branch := ⟨.dd, "对不属于本单位职责范围的", "", "及时转交有关单位处理", "将转交情况告知举报人"⟩
theorem rule_ac4e1145cbad_9 (e) :
    evaluate check_ac4e1145cbad_9 e = .opposed ↔ Violated check_ac4e1145cbad_9 e :=
  conflict_iff _ _
example : tests check_ac4e1145cbad_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第二十一条（节选）　县级城市管理主管部门应当对举报及时处理、反馈，不得泄露举报人信息；
义务与禁止
-/
def check_7d02ce5c07da_21 : Branch := ⟨.db, "", "县级城市管理主管部门", "对举报及时处理、反馈", "泄露举报人信息"⟩
theorem rule_7d02ce5c07da_21 (e) :
    evaluate check_7d02ce5c07da_21 e = .opposed ↔ Violated check_7d02ce5c07da_21 e :=
  conflict_iff _ _
example : tests check_7d02ce5c07da_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十六条（节选）　在道路上临时停车的，应当按照规定停放，不得妨碍其他车辆和行人通行。
条件下的义务与禁止
-/
def check_0369012b6af4_36 : Branch := ⟨.db, "在道路上临时停车的", "", "按照规定停放", "妨碍其他车辆和行人通行"⟩
theorem rule_0369012b6af4_36 (e) :
    evaluate check_0369012b6af4_36 e = .opposed ↔ Violated check_0369012b6af4_36 e :=
  conflict_iff _ _
example : tests check_0369012b6af4_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十一条（节选）　确需调整或者修改的，应当依法按照程序报批。
分句条件义务
-/
def check_7f8ef39a9961_11 : Branch := ⟨.d, "确需调整或者修改的", "", "依法按照程序报批", ""⟩
theorem rule_7f8ef39a9961_11 (e) :
    evaluate check_7f8ef39a9961_11 e = .opposed ↔ Violated check_7f8ef39a9961_11 e :=
  conflict_iff _ _
example : tests check_7f8ef39a9961_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十八条（节选）　未书面告知的，不得安装。
分句条件禁止
-/
def check_4f107cc1857d_18 : Branch := ⟨.b, "未书面告知的", "", "安装", ""⟩
theorem rule_4f107cc1857d_18 (e) :
    evaluate check_4f107cc1857d_18 e = .opposed ↔ Violated check_4f107cc1857d_18 e :=
  conflict_iff _ _
example : tests check_4f107cc1857d_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第三十二条（节选）　市政管网未覆盖的，应当采取水污染防治措施，不得将未经处理或者处理后不达标的污水直接排入水体。
条件下的义务与禁止
-/
def check_ba0116bd5c90_32 : Branch := ⟨.db, "市政管网未覆盖的", "", "采取水污染防治措施", "将未经处理或者处理后不达标的污水直接排入水体"⟩
theorem rule_ba0116bd5c90_32 (e) :
    evaluate check_ba0116bd5c90_32 e = .opposed ↔ Violated check_ba0116bd5c90_32 e :=
  conflict_iff _ _
example : tests check_ba0116bd5c90_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第五十五条（节选）　发生洪水、暴雨等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。
分句条件义务
-/
def check_ba0116bd5c90_55 : Branch := ⟨.d, "发生洪水、暴雨等自然灾害和水污染事件等突发情况时", "", "协同采取应急预防和处置措施", ""⟩
theorem rule_ba0116bd5c90_55 (e) :
    evaluate check_ba0116bd5c90_55 e = .opposed ↔ Violated check_ba0116bd5c90_55 e :=
  conflict_iff _ _
example : tests check_ba0116bd5c90_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第十五条（节选）　发现异常情况的，应当及时采取措施，并同时向京山市文物行政主管部门报告。
条件下的两项义务
-/
def check_4fc121543f21_15 : Branch := ⟨.dd, "发现异常情况的", "", "及时采取措施", "同时向京山市文物行政主管部门报告"⟩
theorem rule_4fc121543f21_15 (e) :
    evaluate check_4fc121543f21_15 e = .opposed ↔ Violated check_4fc121543f21_15 e :=
  conflict_iff _ _
example : tests check_4fc121543f21_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
