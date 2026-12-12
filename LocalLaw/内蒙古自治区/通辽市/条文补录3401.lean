import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第二十六条（节选）　市、旗县级人民政府有关部门和单位及其工作人员在移风易俗工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bb92fda25d60_26 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、旗县级人民政府有关部门和单位及其工作人员在移风易俗工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_bb92fda25d60_26 (e : Evidence) :
    review check_bb92fda25d60_26 e = .matched ↔ supported check_bb92fda25d60_26 e :=
  matched_iff check_bb92fda25d60_26 e
example : tests check_bb92fda25d60_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第十五条（节选）　市、旗两级人民政府及其工作部门和保护区管理机构违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不执行或者擅自变更保护区总体规划或者专项规划的；（二）超越权限批准进入保护区从事相关活动的；（三）未依法履行监督管理职责或者发现违法行为不予查处，造成严重后果的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_8b0ce4593f62_15 : Rule := ⟨"市、旗两级人民政府及其工作部门和保护区管理机构违反本条例规定，", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "不执行或者擅自变更保护区总体规划或者专项规划的", ["超越权限批准进入保护区从事相关活动的", "未依法履行监督管理职责或者发现违法行为不予查处，造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_8b0ce4593f62_15 (e : Evidence) :
    review check_8b0ce4593f62_15 e = .matched ↔ supported check_8b0ce4593f62_15 e :=
  matched_iff check_8b0ce4593f62_15 e
example : tests check_8b0ce4593f62_15 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
