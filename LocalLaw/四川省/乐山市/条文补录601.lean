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

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三十三条（节选）　乐山大佛保护管理机构及其工作人员不得从事以营利为目的的经营活动，不得将规划、管理和监督等职能委托给企业或者个人行使。
两项禁止
-/
def check_97f6520b1cbd_33 : Branch := ⟨.bb, "", "乐山大佛保护管理机构及其工作人员", "从事以营利为目的的经营活动", "将规划、管理和监督等职能委托给企业或者个人行使"⟩
theorem rule_97f6520b1cbd_33 (e) :
    evaluate check_97f6520b1cbd_33 e = .opposed ↔ Violated check_97f6520b1cbd_33 e :=
  conflict_iff _ _
example : tests check_97f6520b1cbd_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十一条（节选）　确因公共利益需要修改的，应当按照原审批程序批准和备案，并确保岸线保护控制区面积不减少、功能不降低、性质不改变。
条件下的两项义务
-/
def check_c5a493458b75_11 : Branch := ⟨.dd, "确因公共利益需要修改的", "", "按照原审批程序批准和备案", "确保岸线保护控制区面积不减少、功能不降低、性质不改变"⟩
theorem rule_c5a493458b75_11 (e) :
    evaluate check_c5a493458b75_11 e = .opposed ↔ Violated check_c5a493458b75_11 e :=
  conflict_iff _ _
example : tests check_c5a493458b75_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第十四条（节选）　主城区规划经法定程序批准后，任何组织或者个人不得擅自修改；
分句条件禁止
-/
def check_df4e2491fc71_14 : Branch := ⟨.b, "主城区规划经法定程序批准后", "任何组织或者个人", "擅自修改", ""⟩
theorem rule_df4e2491fc71_14 (e) :
    evaluate check_df4e2491fc71_14 e = .opposed ↔ Violated check_df4e2491fc71_14 e :=
  conflict_iff _ _
example : tests check_df4e2491fc71_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十条（节选）　临街和城市主要道路沿线的建（构）筑物外立面出现破损、脱落、污秽等影响市容的，应当及时进行整修、清洗、更换；
分句条件义务
-/
def check_2aaf9b5d74ea_10 : Branch := ⟨.d, "临街和城市主要道路沿线的建（构）筑物外立面出现破损、脱落、污秽等影响市容的", "", "及时进行整修、清洗、更换", ""⟩
theorem rule_2aaf9b5d74ea_10 (e) :
    evaluate check_2aaf9b5d74ea_10 e = .opposed ↔ Violated check_2aaf9b5d74ea_10 e :=
  conflict_iff _ _
example : tests check_2aaf9b5d74ea_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十五条（节选）　不能入地的，应当按照规划要求设置。
分句条件义务
-/
def check_2aaf9b5d74ea_15 : Branch := ⟨.d, "不能入地的", "", "按照规划要求设置", ""⟩
theorem rule_2aaf9b5d74ea_15 (e) :
    evaluate check_2aaf9b5d74ea_15 e = .opposed ↔ Violated check_2aaf9b5d74ea_15 e :=
  conflict_iff _ _
example : tests check_2aaf9b5d74ea_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第二十条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_cedce146adaa_20 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_cedce146adaa_20 (e) :
    evaluate check_cedce146adaa_20 e = .opposed ↔ Violated check_cedce146adaa_20 e :=
  conflict_iff _ _
example : tests check_cedce146adaa_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第十三条（节选）　市、县（市、区）人民政府及有关部门在编制、修改、调整相关规划和实施行政许可时，应当明确与集中式饮用水水源保护区、准保护区的关系，不得违反集中式饮用水水源保护和管理规定。
条件下的义务与禁止
-/
def check_ee8a81935659_13 : Branch := ⟨.db, "市、县（市、区）人民政府及有关部门在编制、修改、调整相关规划和实施行政许可时", "", "明确与集中式饮用水水源保护区、准保护区的关系", "违反集中式饮用水水源保护和管理规定"⟩
theorem rule_ee8a81935659_13 (e) :
    evaluate check_ee8a81935659_13 e = .opposed ↔ Violated check_ee8a81935659_13 e :=
  conflict_iff _ _
example : tests check_ee8a81935659_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十九条（节选）　峨眉山保护管理机构及其工作人员不得从事以营利为目的的经营活动，不得将规划、管理和监督等职能委托给企业或者个人行使。
两项禁止
-/
def check_6ddf28d3f5e0_39 : Branch := ⟨.bb, "", "峨眉山保护管理机构及其工作人员", "从事以营利为目的的经营活动", "将规划、管理和监督等职能委托给企业或者个人行使"⟩
theorem rule_6ddf28d3f5e0_39 (e) :
    evaluate check_6ddf28d3f5e0_39 e = .opposed ↔ Violated check_6ddf28d3f5e0_39 e :=
  conflict_iff _ _
example : tests check_6ddf28d3f5e0_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
