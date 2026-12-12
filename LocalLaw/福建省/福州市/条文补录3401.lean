import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第四十一条（节选）　从事燃气管理工作的国家工作人员滥用职权、玩忽职守、徇私舞弊的，由所在单位或上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_101afdfa5aa6_41 : Rule := ⟨"", "由所在单位或上级主管机关给予行政处分", some "所在单位或上级主管机关", none, .administrative,
    "从事燃气管理工作的国家工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_101afdfa5aa6_41 (e : Evidence) :
    review check_101afdfa5aa6_41 e = .matched ↔ supported check_101afdfa5aa6_41 e :=
  matched_iff check_101afdfa5aa6_41 e
example : tests check_101afdfa5aa6_41 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第四十六条（节选）　市、县（市、区）物业管理主管部门和其他监督管理部门的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行监督管理职责的；（二）对举报、投诉等的违法行为不予查处或者查处不力的；（三）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_e2cc5eec283e_46 : Rule := ⟨"市、县（市、区）物业管理主管部门和其他监督管理部门的工作人员", "依法给予处分", none, none, .discipline,
    "不依法履行监督管理职责的", ["对举报、投诉等的违法行为不予查处或者查处不力的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_e2cc5eec283e_46 (e : Evidence) :
    review check_e2cc5eec283e_46 e = .matched ↔ supported check_e2cc5eec283e_46 e :=
  matched_iff check_e2cc5eec283e_46 e
example : tests check_e2cc5eec283e_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十九条（节选）　市、县（市、区）生态环境主管部门和其他监督管理部门的工作人员在环境噪声污染防治管理工作中，有下列行为之一的，由其所在单位或者有关部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不按规定的条件和程序审批环境影响评价文件的；（二）违反规定批准午、夜间建筑施工的；（三）不按规定程序颁发经营许可证件的；（四）对举报、投诉的环境违法行为不予查处或者查处不力的；（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_64e94754a8af_19 : Rule := ⟨"市、县（市、区）生态环境主管部门和其他监督管理部门的工作人员在环境噪声污染防治管理工作中，", "由其所在单位或者有关部门依法给予行政处分", some "其所在单位或者有关部门", none, .administrative,
    "不按规定的条件和程序审批环境影响评价文件的", ["违反规定批准午、夜间建筑施工的", "不按规定程序颁发经营许可证件的", "对举报、投诉的环境违法行为不予查处或者查处不力的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_64e94754a8af_19 (e : Evidence) :
    review check_64e94754a8af_19 e = .matched ↔ supported check_64e94754a8af_19 e :=
  matched_iff check_64e94754a8af_19 e
example : tests check_64e94754a8af_19 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
