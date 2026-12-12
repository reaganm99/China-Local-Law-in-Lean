import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十九条（节选）　在人大常委会会议期间，市人大常委会组成人员五人以上联名，区县（自治县）人大常委会组成人员三人以上联名，可以向人大常委会书面提出对本级人民政府及其有关部门和派出机构、监察委员会、人民法院、人民检察院的质询案。
书面可选程序核对
-/
def check_5da8a2c44507_49 : Rule :=
  ⟨"在人大常委会会议期间，市人大常委会组成人员五人以上联名，区县（自治县）人大常委会组成人员三人以上联名，可以向人大常委会", true, .submit, "对本级人民政府及其有关部门和派出机构、监察委员会、人民法院、人民检察院的质询案", false⟩
theorem rule_5da8a2c44507_49 (e : Evidence) :
    review check_5da8a2c44507_49 e = .met ↔ complete check_5da8a2c44507_49 e :=
  review_iff check_5da8a2c44507_49 e
example : tests check_5da8a2c44507_49 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第十六条（节选）　占物业管理区域内业主总人数百分之二十以上的业主，可以向物业所在地街道办事处、乡（镇）人民政府书面申请召开首次业主大会会议。
书面可选程序核对
-/
def check_53b44a05d5c7_16 : Rule :=
  ⟨"占物业管理区域内业主总人数百分之二十以上的业主，可以向物业所在地街道办事处、乡（镇）人民政府", true, .request, "召开首次业主大会会议", false⟩
theorem rule_53b44a05d5c7_16 (e : Evidence) :
    review check_53b44a05d5c7_16 e = .met ↔ complete check_53b44a05d5c7_16 e :=
  review_iff check_53b44a05d5c7_16 e
example : tests check_53b44a05d5c7_16 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
