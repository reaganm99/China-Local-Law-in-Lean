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

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十一条（节选）　经督促后仍不支付的，调解组织应当及时调解。
分句条件义务
-/
def check_adebd5adb14a_21 : Branch := ⟨.d, "经督促后仍不支付的", "调解组织", "及时调解", ""⟩
theorem rule_adebd5adb14a_21 (e) :
    evaluate check_adebd5adb14a_21 e = .opposed ↔ Violated check_adebd5adb14a_21 e :=
  conflict_iff _ _
example : tests check_adebd5adb14a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十七条（节选）　投诉、举报内容明确具体的，受理举报的行政执法部门应当依法及时处理并告知投诉人、举报人处理结果，并对投诉人、举报人的身份信息予以保密。
条件下的两项义务
-/
def check_3a95945bff37_27 : Branch := ⟨.dd, "投诉、举报内容明确具体的", "受理举报的行政执法部门", "依法及时处理并告知投诉人、举报人处理结果", "对投诉人、举报人的身份信息予以保密"⟩
theorem rule_3a95945bff37_27 (e) :
    evaluate check_3a95945bff37_27 e = .opposed ↔ Violated check_3a95945bff37_27 e :=
  conflict_iff _ _
example : tests check_3a95945bff37_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第七条（节选）　确需修改的，应当按照原批准程序报送批准。
分句条件义务
-/
def check_fb2863c7aff1_7 : Branch := ⟨.d, "确需修改的", "", "按照原批准程序报送批准", ""⟩
theorem rule_fb2863c7aff1_7 (e) :
    evaluate check_fb2863c7aff1_7 e = .opposed ↔ Violated check_fb2863c7aff1_7 e :=
  conflict_iff _ _
example : tests check_fb2863c7aff1_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第三十二条（节选）　河道管理范围内的建设项目在规划立项时，应当征求县级人民政府水行政主管部门意见；
分句条件义务
-/
def check_93fc3bbf704f_32 : Branch := ⟨.d, "河道管理范围内的建设项目在规划立项时", "", "征求县级人民政府水行政主管部门意见", ""⟩
theorem rule_93fc3bbf704f_32 (e) :
    evaluate check_93fc3bbf704f_32 e = .opposed ↔ Violated check_93fc3bbf704f_32 e :=
  conflict_iff _ _
example : tests check_93fc3bbf704f_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
