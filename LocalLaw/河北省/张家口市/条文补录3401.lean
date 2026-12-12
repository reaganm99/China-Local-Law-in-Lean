import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第四十三条（节选）　本市各级人民政府和负有安全生产监督管理职责的部门的工作人员在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分；
履职行为处分核对
-/
def check_6bddf5aebdfd_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "本市各级人民政府和负有安全生产监督管理职责的部门的工作人员在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_6bddf5aebdfd_43 (e : Evidence) :
    review check_6bddf5aebdfd_43 e = .matched ↔ supported check_6bddf5aebdfd_43 e :=
  matched_iff check_6bddf5aebdfd_43 e
example : tests check_6bddf5aebdfd_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第三十二条（节选）　邮政管理机构和其他有关部门的工作人员在快递业监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_8b7e3df0e11c_32 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "邮政管理机构和其他有关部门的工作人员在快递业监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_8b7e3df0e11c_32 (e : Evidence) :
    review check_8b7e3df0e11c_32 e = .matched ↔ supported check_8b7e3df0e11c_32 e :=
  matched_iff check_8b7e3df0e11c_32 e
example : tests check_8b7e3df0e11c_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第十九条（节选）　国家机关工作人员在禁牧管理过程中玩忽职守、滥用职权、徇私舞弊的，给予行政处分;
履职行为行政处分核对
-/
def check_c0ec61b188f2_19 : Rule := ⟨"", "给予行政处分", none, none, .administrative,
    "国家机关工作人员在禁牧管理过程中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_c0ec61b188f2_19 (e : Evidence) :
    review check_c0ec61b188f2_19 e = .matched ↔ supported check_c0ec61b188f2_19 e :=
  matched_iff check_c0ec61b188f2_19 e
example : tests check_c0ec61b188f2_19 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
