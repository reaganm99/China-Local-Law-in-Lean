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

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十八条（节选）　传统村落保护发展规划经批准后，不得擅自修改；
分句条件禁止
-/
def check_654e8fc2e62e_18 : Branch := ⟨.b, "传统村落保护发展规划经批准后", "", "擅自修改", ""⟩
theorem rule_654e8fc2e62e_18 (e) :
    evaluate check_654e8fc2e62e_18 e = .opposed ↔ Violated check_654e8fc2e62e_18 e :=
  conflict_iff _ _
example : tests check_654e8fc2e62e_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四十九条（节选）　建设单位在新区开发、旧区改造和大型公用建筑建设时，应当依照有关规定配套建设公共厕所和生活废弃物的收集、处理等环境卫生设施，并与主体工程同时设计、同时施工、同时验收、同时使用。
条件下的两项义务
-/
def check_cd9587d1fa35_49 : Branch := ⟨.dd, "建设单位在新区开发、旧区改造和大型公用建筑建设时", "", "依照有关规定配套建设公共厕所和生活废弃物的收集、处理等环境卫生设施", "与主体工程同时设计、同时施工、同时验收、同时使用"⟩
theorem rule_cd9587d1fa35_49 (e) :
    evaluate check_cd9587d1fa35_49 e = .opposed ↔ Violated check_cd9587d1fa35_49 e :=
  conflict_iff _ _
example : tests check_cd9587d1fa35_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二十五条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_0b0dd09056fd_25 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_0b0dd09056fd_25 (e) :
    evaluate check_0b0dd09056fd_25 e = .opposed ↔ Violated check_0b0dd09056fd_25 e :=
  conflict_iff _ _
example : tests check_0b0dd09056fd_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二十六条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_0b0dd09056fd_26 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_0b0dd09056fd_26 (e) :
    evaluate check_0b0dd09056fd_26 e = .opposed ↔ Violated check_0b0dd09056fd_26 e :=
  conflict_iff _ _
example : tests check_0b0dd09056fd_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第八条（节选）　村民会议或者其授权的村民代表会议决定村级重大事项前，村民委员会应当征求村民小组、村民的意见和建议；
分句条件义务
-/
def check_64aa5dbb1016_8 : Branch := ⟨.d, "村民会议或者其授权的村民代表会议决定村级重大事项前", "村民委员会", "征求村民小组、村民的意见和建议", ""⟩
theorem rule_64aa5dbb1016_8 (e) :
    evaluate check_64aa5dbb1016_8 e = .opposed ↔ Violated check_64aa5dbb1016_8 e :=
  conflict_iff _ _
example : tests check_64aa5dbb1016_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第十三条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_5d82162787d4_13 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_5d82162787d4_13 (e) :
    evaluate check_5d82162787d4_13 e = .opposed ↔ Violated check_5d82162787d4_13 e :=
  conflict_iff _ _
example : tests check_5d82162787d4_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第十四条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_5d82162787d4_14 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_5d82162787d4_14 (e) :
    evaluate check_5d82162787d4_14 e = .opposed ↔ Violated check_5d82162787d4_14 e :=
  conflict_iff _ _
example : tests check_5d82162787d4_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
