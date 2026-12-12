import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第三十三条（节选）　负有山海关古城保护相关职责的有关国家机关以及其他单位的公职人员在古城保护工作中徇私舞弊、滥用职权、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_0dc296fb761a_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有山海关古城保护相关职责的有关国家机关以及其他单位的公职人员在古城保护工作中徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_0dc296fb761a_33 (e : Evidence) :
    review check_0dc296fb761a_33 e = .matched ↔ supported check_0dc296fb761a_33 e :=
  matched_iff check_0dc296fb761a_33 e
example : tests check_0dc296fb761a_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六十五条（节选）　旅游主管部门和其他国家机关、单位的公职人员在旅游市场监督管理工作中徇私舞弊、滥用职权、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_c815a808ddc9_65 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "旅游主管部门和其他国家机关、单位的公职人员在旅游市场监督管理工作中徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_c815a808ddc9_65 (e : Evidence) :
    review check_c815a808ddc9_65 e = .matched ↔ supported check_c815a808ddc9_65 e :=
  matched_iff check_c815a808ddc9_65 e
example : tests check_c815a808ddc9_65 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第三十九条（节选）　市、县、区人民政府有关部门以及工作人员，在海水浴场管理过程中违反本条例规定，有徇私舞弊、滥用职权、玩忽职守等情形的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_89e5066661fc_39 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县、区人民政府有关部门以及工作人员，在海水浴场管理过程中违反本条例规定，有徇私舞弊、滥用职权、玩忽职守等情形的", []⟩
theorem rule_89e5066661fc_39 (e : Evidence) :
    review check_89e5066661fc_39 e = .matched ↔ supported check_89e5066661fc_39 e :=
  matched_iff check_89e5066661fc_39 e
example : tests check_89e5066661fc_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
