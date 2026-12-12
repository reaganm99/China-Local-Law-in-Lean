import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十一条（节选）　提出立法建议项目，应当同时提出立法建议项目草案及其说明，
文书及材料核对
-/
def check_3cb1c0258161_11 : Rule := ⟨"提出立法建议项目，", .submit, some "同时", "提出", "立法建议项目草案及其说明", []⟩
theorem rule_3cb1c0258161_11 (e : Evidence) :
    review check_3cb1c0258161_11 e = .unmet ↔ deficient check_3cb1c0258161_11 e :=
  gap_iff check_3cb1c0258161_11 e
example : tests check_3cb1c0258161_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十条（节选）　质询案必须写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_d46332588422_60 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_d46332588422_60 (e : Evidence) :
    review check_d46332588422_60 e = .unmet ↔ deficient check_d46332588422_60 e :=
  gap_iff check_d46332588422_60 e
example : tests check_d46332588422_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十五条（节选）　新建、改建、扩建建设工程需要用水的，建设工程施工图应当包含供水设施设计方案；
明确事项核对
-/
def check_dd076b7da067_15 : Rule := ⟨"新建、改建、扩建建设工程需要用水的，建设工程施工图", .specify, none, "包含", "供水设施设计方案", []⟩
theorem rule_dd076b7da067_15 (e : Evidence) :
    review check_dd076b7da067_15 e = .unmet ↔ deficient check_dd076b7da067_15 e :=
  gap_iff check_dd076b7da067_15 e
example : tests check_dd076b7da067_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十五条（节选）　苏木乡规划还应当包括本行政区域内的嘎查村庄发展布局。
明确事项核对
-/
def check_4bcc27febdad_15 : Rule := ⟨"苏木乡规划还", .specify, none, "包括", "本行政区域内的嘎查村庄发展布局", []⟩
theorem rule_4bcc27febdad_15 (e : Evidence) :
    review check_4bcc27febdad_15 e = .unmet ↔ deficient check_4bcc27febdad_15 e :=
  gap_iff check_4bcc27febdad_15 e
example : tests check_4bcc27febdad_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十六条（节选）　改造计划应当明确改造范围、用地性质、功能分区，
明确事项核对
-/
def check_4bcc27febdad_36 : Rule := ⟨"改造计划", .specify, none, "明确", "改造范围、用地性质、功能分区", []⟩
theorem rule_4bcc27febdad_36 (e : Evidence) :
    review check_4bcc27febdad_36 e = .unmet ↔ deficient check_4bcc27febdad_36 e :=
  gap_iff check_4bcc27febdad_36 e
example : tests check_4bcc27febdad_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十八条（节选）　转让时必须签订转让合同。
签署事项核对
-/
def check_8b7e46a3ca14_18 : Rule := ⟨"转让时", .sign, none, "签订", "转让合同", []⟩
theorem rule_8b7e46a3ca14_18 (e : Evidence) :
    review check_8b7e46a3ca14_18 e = .unmet ↔ deficient check_8b7e46a3ca14_18 e :=
  gap_iff check_8b7e46a3ca14_18 e
example : tests check_8b7e46a3ca14_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第二十条（节选）　商品房销售，当事人双方应当签订书面合同。
签署事项核对
-/
def check_8b7e46a3ca14_20 : Rule := ⟨"商品房销售，当事人双方", .sign, none, "签订", "书面合同", []⟩
theorem rule_8b7e46a3ca14_20 (e : Evidence) :
    review check_8b7e46a3ca14_20 e = .unmet ↔ deficient check_8b7e46a3ca14_20 e :=
  gap_iff check_8b7e46a3ca14_20 e
example : tests check_8b7e46a3ca14_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第二十一条（节选）　各级人民政府制定的重点治理区的治理方案，应当明确治理目标、治理责任，
明确事项核对
-/
def check_c36a0377ffda_21 : Rule := ⟨"各级人民政府制定的重点治理区的治理方案，", .specify, none, "明确", "治理目标、治理责任", []⟩
theorem rule_c36a0377ffda_21 (e : Evidence) :
    review check_c36a0377ffda_21 e = .unmet ↔ deficient check_c36a0377ffda_21 e :=
  gap_iff check_c36a0377ffda_21 e
example : tests check_c36a0377ffda_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
