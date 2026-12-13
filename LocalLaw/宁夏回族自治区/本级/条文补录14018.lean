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

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十二条（节选）　进入居民室内检查的，应当经居民用户同意。
分句条件义务
-/
def check_83a6481c4672_22 : Branch := ⟨.d, "进入居民室内检查的", "", "经居民用户同意", ""⟩
theorem rule_83a6481c4672_22 (e) :
    evaluate check_83a6481c4672_22 e = .opposed ↔ Violated check_83a6481c4672_22 e :=
  conflict_iff _ _
example : tests check_83a6481c4672_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十六条（节选）　制动器失效的，应当采用硬连接牵引装置；
分句条件义务
-/
def check_d56eaefacec4_16 : Branch := ⟨.d, "制动器失效的", "", "采用硬连接牵引装置", ""⟩
theorem rule_d56eaefacec4_16 (e) :
    evaluate check_d56eaefacec4_16 e = .opposed ↔ Violated check_d56eaefacec4_16 e :=
  conflict_iff _ _
example : tests check_d56eaefacec4_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十三条（节选）　确需延长期限的，应当报经颁发许可证的生态环境主管部门批准；
分句条件义务
-/
def check_81eb94a0b204_43 : Branch := ⟨.d, "确需延长期限的", "", "报经颁发许可证的生态环境主管部门批准", ""⟩
theorem rule_81eb94a0b204_43 (e) :
    evaluate check_81eb94a0b204_43 e = .opposed ↔ Violated check_81eb94a0b204_43 e :=
  conflict_iff _ _
example : tests check_81eb94a0b204_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十三条（节选）　从业人员超过一百人不足三百人的，应当设置安全生产管理机构或者配备专职安全生产管理人员；
分句条件义务
-/
def check_8f7023be3ad0_23 : Branch := ⟨.d, "从业人员超过一百人不足三百人的", "", "设置安全生产管理机构或者配备专职安全生产管理人员", ""⟩
theorem rule_8f7023be3ad0_23 (e) :
    evaluate check_8f7023be3ad0_23 e = .opposed ↔ Violated check_8f7023be3ad0_23 e :=
  conflict_iff _ _
example : tests check_8f7023be3ad0_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十五条（节选）　任何组织和个人不得拒绝、阻碍审计人员依法执行职务，不得打击报复审计人员。
两项禁止
-/
def check_4fb2fbdb2a09_15 : Branch := ⟨.bb, "", "任何组织和个人", "拒绝、阻碍审计人员依法执行职务", "打击报复审计人员"⟩
theorem rule_4fb2fbdb2a09_15 (e) :
    evaluate check_4fb2fbdb2a09_15 e = .opposed ↔ Violated check_4fb2fbdb2a09_15 e :=
  conflict_iff _ _
example : tests check_4fb2fbdb2a09_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十一条（节选）　对违法行为依法需要实施行政处罚或者其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
分句条件义务
-/
def check_dd13725a4479_41 : Branch := ⟨.d, "对违法行为依法需要实施行政处罚或者其他措施的", "", "与违法行为的事实、性质、情节以及社会危害程度相当", ""⟩
theorem rule_dd13725a4479_41 (e) :
    evaluate check_dd13725a4479_41 e = .opposed ↔ Violated check_dd13725a4479_41 e :=
  conflict_iff _ _
example : tests check_dd13725a4479_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十一条（节选）　没有《清真食品准营证》的，印刷企业不得承印。
分句条件禁止
-/
def check_90ce0cc03161_21 : Branch := ⟨.b, "没有《清真食品准营证》的", "印刷企业", "承印", ""⟩
theorem rule_90ce0cc03161_21 (e) :
    evaluate check_90ce0cc03161_21 e = .opposed ↔ Violated check_90ce0cc03161_21 e :=
  conflict_iff _ _
example : tests check_90ce0cc03161_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十四条（节选）　没有《清真食品准营证》的，不得授予。
分句条件禁止
-/
def check_90ce0cc03161_24 : Branch := ⟨.b, "没有《清真食品准营证》的", "", "授予", ""⟩
theorem rule_90ce0cc03161_24 (e) :
    evaluate check_90ce0cc03161_24 e = .opposed ↔ Violated check_90ce0cc03161_24 e :=
  conflict_iff _ _
example : tests check_90ce0cc03161_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十六条（节选）　给单位或者他人财产造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_9eda0f7342eb_36 : Branch := ⟨.d, "给单位或者他人财产造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_9eda0f7342eb_36 (e) :
    evaluate check_9eda0f7342eb_36 e = .opposed ↔ Violated check_9eda0f7342eb_36 e :=
  conflict_iff _ _
example : tests check_9eda0f7342eb_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
