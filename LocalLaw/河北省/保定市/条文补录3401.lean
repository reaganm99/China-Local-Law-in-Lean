import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第四十二条（节选）　市容和环境卫生行政主管部门工作人员及其他执法人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依照法定程序进行行政执法的；（二）打骂、侮辱当事人的；（三）故意损坏、擅自处理或者侵占当事人物品的；（四）索取或者收受他人财物的；（五）对依法应当受理的举报、投诉不受理，对已受理的举报、投诉不调查、不处理的；（六）收取罚款未出具罚没收据的；（七）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_85481e54e05b_42 : Rule := ⟨"市容和环境卫生行政主管部门工作人员及其他执法人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依照法定程序进行行政执法的", ["打骂、侮辱当事人的", "故意损坏、擅自处理或者侵占当事人物品的", "索取或者收受他人财物的", "对依法应当受理的举报、投诉不受理，对已受理的举报、投诉不调查、不处理的", "收取罚款未出具罚没收据的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_85481e54e05b_42 (e : Evidence) :
    review check_85481e54e05b_42 e = .matched ↔ supported check_85481e54e05b_42 e :=
  matched_iff check_85481e54e05b_42 e
example : tests check_85481e54e05b_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五十九条（节选）　邮政管理部门和其他有关部门的工作人员在快递业监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_21a3c99fbc5d_59 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "邮政管理部门和其他有关部门的工作人员在快递业监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_21a3c99fbc5d_59 (e : Evidence) :
    review check_21a3c99fbc5d_59 e = .matched ↔ supported check_21a3c99fbc5d_59 e :=
  matched_iff check_21a3c99fbc5d_59 e
example : tests check_21a3c99fbc5d_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第四十五条（节选）　市、县级、乡（镇）人民政府、有关部门及其工作人员在生态环境保护工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_78435a9a53f3_45 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县级、乡（镇）人民政府、有关部门及其工作人员在生态环境保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_78435a9a53f3_45 (e : Evidence) :
    review check_78435a9a53f3_45 e = .matched ↔ supported check_78435a9a53f3_45 e :=
  matched_iff check_78435a9a53f3_45 e
example : tests check_78435a9a53f3_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
