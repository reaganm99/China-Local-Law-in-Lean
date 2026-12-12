import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第二十一条（节选）　有关部门、单位及其工作人员在公园规划、建设、保护和管理工作中，徇私舞弊、玩忽职守、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d9fef56c45ff_21 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门、单位及其工作人员在公园规划、建设、保护和管理工作中，徇私舞弊、玩忽职守、滥用职权的", []⟩
theorem rule_d9fef56c45ff_21 (e : Evidence) :
    review check_d9fef56c45ff_21 e = .matched ↔ supported check_d9fef56c45ff_21 e :=
  matched_iff check_d9fef56c45ff_21 e
example : tests check_d9fef56c45ff_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第十九条（节选）　有关部门、单位及其工作人员在水源保护管理工作中徇私舞弊、玩忽职守、滥用职权的，依法给予处分。
履职行为处分核对
-/
def check_393c663015b8_19 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关部门、单位及其工作人员在水源保护管理工作中徇私舞弊、玩忽职守、滥用职权的", []⟩
theorem rule_393c663015b8_19 (e : Evidence) :
    review check_393c663015b8_19 e = .matched ↔ supported check_393c663015b8_19 e :=
  matched_iff check_393c663015b8_19 e
example : tests check_393c663015b8_19 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
