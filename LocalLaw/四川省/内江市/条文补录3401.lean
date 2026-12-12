import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第三十条（节选）　甜城湖保护相关部门工作人员玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5df02355e17d_30 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "甜城湖保护相关部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_5df02355e17d_30 (e : Evidence) :
    review check_5df02355e17d_30 e = .matched ↔ supported check_5df02355e17d_30 e :=
  matched_iff check_5df02355e17d_30 e
example : tests check_5df02355e17d_30 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第二十七条（节选）　市、县（市、区）、镇人民政府，市、县（市、区）人民政府有关部门及其工作人员，以及其他依法履行公职的人员，在石窟石刻保护管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6023f0a55c06_27 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "市、县（市、区）、镇人民政府，市、县（市、区）人民政府有关部门及其工作人员，以及其他依法履行公职的人员，在石窟石刻保护管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6023f0a55c06_27 (e : Evidence) :
    review check_6023f0a55c06_27 e = .matched ↔ supported check_6023f0a55c06_27 e :=
  matched_iff check_6023f0a55c06_27 e
example : tests check_6023f0a55c06_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
