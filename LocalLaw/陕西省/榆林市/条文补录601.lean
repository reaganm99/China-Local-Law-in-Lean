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

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十条（节选）　任何单位和个人应当尊重环境卫生工作人员的劳动，不得妨碍、阻扰环境卫生工作人员作业。
义务与禁止
-/
def check_58291c31fa99_10 : Branch := ⟨.db, "", "任何单位和个人", "尊重环境卫生工作人员的劳动", "妨碍、阻扰环境卫生工作人员作业"⟩
theorem rule_58291c31fa99_10 (e) :
    evaluate check_58291c31fa99_10 e = .opposed ↔ Violated check_58291c31fa99_10 e :=
  conflict_iff _ _
example : tests check_58291c31fa99_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十六条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖。
分句条件义务
-/
def check_58291c31fa99_16 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_58291c31fa99_16 (e) :
    evaluate check_58291c31fa99_16 e = .opposed ↔ Violated check_58291c31fa99_16 e :=
  conflict_iff _ _
example : tests check_58291c31fa99_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十七条（节选）　接到举报后，应当及时调查处理；
分句条件义务
-/
def check_58291c31fa99_37 : Branch := ⟨.d, "接到举报后", "", "及时调查处理", ""⟩
theorem rule_58291c31fa99_37 (e) :
    evaluate check_58291c31fa99_37 e = .opposed ↔ Violated check_58291c31fa99_37 e :=
  conflict_iff _ _
example : tests check_58291c31fa99_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第七条（节选）　各级网格责任主体发现本级网格内扬尘污染行为或者接到相关报告后，应当及时调查处理；
分句条件义务
-/
def check_c17c298c4dee_7 : Branch := ⟨.d, "各级网格责任主体发现本级网格内扬尘污染行为或者接到相关报告后", "", "及时调查处理", ""⟩
theorem rule_c17c298c4dee_7 (e) :
    evaluate check_c17c298c4dee_7 e = .opposed ↔ Violated check_c17c298c4dee_7 e :=
  conflict_iff _ _
example : tests check_c17c298c4dee_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十三条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖；
分句条件义务
-/
def check_c17c298c4dee_13 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_c17c298c4dee_13 (e) :
    evaluate check_c17c298c4dee_13 e = .opposed ↔ Violated check_c17c298c4dee_13 e :=
  conflict_iff _ _
example : tests check_c17c298c4dee_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十九条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡；
分句条件义务
-/
def check_c17c298c4dee_19 : Branch := ⟨.d, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", ""⟩
theorem rule_c17c298c4dee_19 (e) :
    evaluate check_c17c298c4dee_19 e = .opposed ↔ Violated check_c17c298c4dee_19 e :=
  conflict_iff _ _
example : tests check_c17c298c4dee_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第十一条（节选）　驾驶和乘坐摩托车时，应当按规定戴安全头盔。
分句条件义务
-/
def check_e047652abb26_11 : Branch := ⟨.d, "驾驶和乘坐摩托车时", "", "按规定戴安全头盔", ""⟩
theorem rule_e047652abb26_11 (e) :
    evaluate check_e047652abb26_11 e = .opposed ↔ Violated check_e047652abb26_11 e :=
  conflict_iff _ _
example : tests check_e047652abb26_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第十一条（节选）　对实名举报的，应当向举报人反馈处理结果。
分句条件义务
-/
def check_4454751c6179_11 : Branch := ⟨.d, "对实名举报的", "", "向举报人反馈处理结果", ""⟩
theorem rule_4454751c6179_11 (e) :
    evaluate check_4454751c6179_11 e = .opposed ↔ Violated check_4454751c6179_11 e :=
  conflict_iff _ _
example : tests check_4454751c6179_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五十一条（节选）　在饮用水水源二级保护区内从事养殖、旅游、烧烤等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_4454751c6179_51 : Branch := ⟨.d, "在饮用水水源二级保护区内从事养殖、旅游、烧烤等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_4454751c6179_51 (e) :
    evaluate check_4454751c6179_51 e = .opposed ↔ Violated check_4454751c6179_51 e :=
  conflict_iff _ _
example : tests check_4454751c6179_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五十二条（节选）　改建建设项目的，不得增加排污量。
分句条件禁止
-/
def check_4454751c6179_52 : Branch := ⟨.b, "改建建设项目的", "", "增加排污量", ""⟩
theorem rule_4454751c6179_52 (e) :
    evaluate check_4454751c6179_52 e = .opposed ↔ Violated check_4454751c6179_52 e :=
  conflict_iff _ _
example : tests check_4454751c6179_52 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十三条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_470d261d03ac_13 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_470d261d03ac_13 (e) :
    evaluate check_470d261d03ac_13 e = .opposed ↔ Violated check_470d261d03ac_13 e :=
  conflict_iff _ _
example : tests check_470d261d03ac_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第十一条（节选）　确需变更的，应当按照有关规定报批。
分句条件义务
-/
def check_78dccac06942_11 : Branch := ⟨.d, "确需变更的", "", "按照有关规定报批", ""⟩
theorem rule_78dccac06942_11 (e) :
    evaluate check_78dccac06942_11 e = .opposed ↔ Violated check_78dccac06942_11 e :=
  conflict_iff _ _
example : tests check_78dccac06942_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十一条（节选）　确需变更的，应当按照原审批程序报批。
分句条件义务
-/
def check_e57a31b82af3_11 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报批", ""⟩
theorem rule_e57a31b82af3_11 (e) :
    evaluate check_e57a31b82af3_11 e = .opposed ↔ Violated check_e57a31b82af3_11 e :=
  conflict_iff _ _
example : tests check_e57a31b82af3_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
