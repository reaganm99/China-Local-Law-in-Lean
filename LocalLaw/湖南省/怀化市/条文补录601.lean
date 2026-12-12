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

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十条（节选）　专门委员会、常务委员会工作机构以及有关部门和单位发现地方性法规内容与上位法相抵触、与本市其他地方性法规不协调或者与现实不适应的，应当提出修改或者废止地方性法规的意见和建议。
分句条件义务
-/
def check_11f709295a9f_40 : Branch := ⟨.d, "专门委员会、常务委员会工作机构以及有关部门和单位发现地方性法规内容与上位法相抵触、与本市其他地方性法规不协调或者与现实不适应的", "", "提出修改或者废止地方性法规的意见和建议", ""⟩
theorem rule_11f709295a9f_40 (e) :
    evaluate check_11f709295a9f_40 e = .opposed ↔ Violated check_11f709295a9f_40 e :=
  conflict_iff _ _
example : tests check_11f709295a9f_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第十条（节选）　确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_d9d0476b263e_10 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_d9d0476b263e_10 (e) :
    evaluate check_d9d0476b263e_10 e = .opposed ↔ Violated check_d9d0476b263e_10 e :=
  conflict_iff _ _
example : tests check_d9d0476b263e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第二十条（节选）　任何单位和个人不得擅自新建、改建、扩建城市公园配套服务设施和场地，不得因经营而改变或者破坏城市公园内建筑物、构筑物原有风貌和格局。
两项禁止
-/
def check_946653ca0774_20 : Branch := ⟨.bb, "", "任何单位和个人", "擅自新建、改建、扩建城市公园配套服务设施和场地", "因经营而改变或者破坏城市公园内建筑物、构筑物原有风貌和格局"⟩
theorem rule_946653ca0774_20 (e) :
    evaluate check_946653ca0774_20 e = .opposed ↔ Violated check_946653ca0774_20 e :=
  conflict_iff _ _
example : tests check_946653ca0774_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第十七条（节选）　超过三个月不能开工建设的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_4aadcdb051c4_17 : Branch := ⟨.d, "超过三个月不能开工建设的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_4aadcdb051c4_17 (e) :
    evaluate check_4aadcdb051c4_17 e = .opposed ↔ Violated check_4aadcdb051c4_17 e :=
  conflict_iff _ _
example : tests check_4aadcdb051c4_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十一条（节选）　现有管线布设不符合城市容貌标准的，管线产权单位应当按照规定逐步进行改造；
分句条件义务
-/
def check_4aadcdb051c4_21 : Branch := ⟨.d, "现有管线布设不符合城市容貌标准的", "管线产权单位", "按照规定逐步进行改造", ""⟩
theorem rule_4aadcdb051c4_21 (e) :
    evaluate check_4aadcdb051c4_21 e = .opposed ↔ Violated check_4aadcdb051c4_21 e :=
  conflict_iff _ _
example : tests check_4aadcdb051c4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十三条（节选）　任何单位和个人不得侵占、损坏和擅自关闭、闲置、拆除环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_4aadcdb051c4_23 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏和擅自关闭、闲置、拆除环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_4aadcdb051c4_23 (e) :
    evaluate check_4aadcdb051c4_23 e = .opposed ↔ Violated check_4aadcdb051c4_23 e :=
  conflict_iff _ _
example : tests check_4aadcdb051c4_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第三十二条（节选）　因教学、科研等特殊需要饲养的，应当实行圈养，并不得影响周围环境卫生。
条件下的义务与禁止
-/
def check_4aadcdb051c4_32 : Branch := ⟨.db, "因教学、科研等特殊需要饲养的", "", "实行圈养", "影响周围环境卫生"⟩
theorem rule_4aadcdb051c4_32 (e) :
    evaluate check_4aadcdb051c4_32 e = .opposed ↔ Violated check_4aadcdb051c4_32 e :=
  conflict_iff _ _
example : tests check_4aadcdb051c4_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
