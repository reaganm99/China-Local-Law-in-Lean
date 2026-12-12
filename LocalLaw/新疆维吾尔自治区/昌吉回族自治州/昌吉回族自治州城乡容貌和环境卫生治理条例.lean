import Std

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2023-06-27，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡容貌和环境卫生治理条例»

/- 原文
第三十七条　县（市）城乡容貌和环境卫生主管部门和其他有关主管部门、乡（镇）人民政府、街道办事处应当建立城乡容貌和环境卫生投诉处理机制，设立并公布举报信箱、投诉电话和其他联系方式，及时查处影响城乡容貌和环境卫生的行为。
对损害城乡容貌和环境卫生行为的投诉，自受理投诉之日起三十个工作日内将处理意见答复投诉人。
-/

/- 第二款规定的投诉处理意见答复。对损害城乡容貌和环境卫生行为的投诉，受理后应在三十个工作日内将处理意见答复投诉人。 -/
def complaintReplyMet (sentOpinionToComplainant : Bool) (workingDaysAfterAcceptance : Nat) :
    Prop :=
  sentOpinionToComplainant = true ∧ workingDaysAfterAcceptance ≤ 30

theorem complaintReplyWithinThirtyWorkingDays {sent : Bool} {days : Nat}
    (h : complaintReplyMet sent days) : days ≤ 30 :=
  h.2

example : complaintReplyMet true 30 := by unfold complaintReplyMet; decide

example : ¬ complaintReplyMet true 31 := by unfold complaintReplyMet; decide

/- 原文
第四十条　违反本条例第十五条第三款规定的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正；拒不改正的，处以两百元以上五百元以下罚款。
-/

/- 违反第十五条第三款且拒不改正的罚款。违反第十五条第三款规定的，先责令改正；拒不改正的，罚款二百元至五百元，含上下限。 -/
def marketFineApplicable
    (violatesMarketRule orderedToCorrect refusesCorrection : Bool) (yuan : Nat) : Prop :=
  violatesMarketRule = true ∧ orderedToCorrect = true ∧ refusesCorrection = true ∧
    200 ≤ yuan ∧ yuan ≤ 500

theorem marketFineRequiresRefusalAfterOrder {violation order refusal : Bool} {yuan : Nat}
    (h : marketFineApplicable violation order refusal yuan) :
    order = true ∧ refusal = true :=
  ⟨h.2.1, h.2.2.1⟩

example : marketFineApplicable true true true 200 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true false 500 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true true 501 := by unfold marketFineApplicable; decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡容貌和环境卫生治理条例»
