import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第十一条（节选）　受省人大常委会委托的下级人大常委会，应当在约见活动结束后的一个月内向省人大常委会代表工作机构书面报告约见活动的有关情况。
书面办理要求核对
-/
def check_72a3a43f4e28_11 : Rule :=
  ⟨"受省人大常委会委托的下级人大常委会，应当在约见活动结束后的一个月内向省人大常委会代表工作机构", false, .report, "约见活动的有关情况", false⟩
theorem rule_72a3a43f4e28_11 (e : Evidence) :
    review check_72a3a43f4e28_11 e = .met ↔ complete check_72a3a43f4e28_11 e :=
  review_iff check_72a3a43f4e28_11 e
example : tests check_72a3a43f4e28_11 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十五条（节选）　常委会会议期间，常委会组成人员五人以上联名，可以向常委会书面提出对省人民政府及其所属工作部门、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_38997af1f283_35 : Rule :=
  ⟨"常委会会议期间，常委会组成人员五人以上联名，可以向常委会", true, .submit, "对省人民政府及其所属工作部门、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_38997af1f283_35 (e : Evidence) :
    review check_38997af1f283_35 e = .met ↔ complete check_38997af1f283_35 e :=
  review_iff check_38997af1f283_35 e
example : tests check_38997af1f283_35 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第二十一条（节选）　（四）对不符合法律援助条件的，应当在5日内书面告知申请人并说明理由。
书面办理要求核对
-/
def check_09bf010a5a0e_21 : Rule :=
  ⟨"（四）对不符合法律援助条件的，应当在5日内", false, .inform, "申请人", true⟩
theorem rule_09bf010a5a0e_21 (e : Evidence) :
    review check_09bf010a5a0e_21 e = .met ↔ complete check_09bf010a5a0e_21 e :=
  review_iff check_09bf010a5a0e_21 e
example : tests check_09bf010a5a0e_21 =
    [.met, .missing, .pending, .formMismatch, .pending, .noReasons, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
