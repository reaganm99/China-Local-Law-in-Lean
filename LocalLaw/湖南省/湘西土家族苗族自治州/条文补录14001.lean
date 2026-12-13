import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三十一条（节选）　违反本条例规定，在浦市历史文化名镇保护管理工作中，相关主管部门及其工作人员不履行监督管理职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管机关依法给予处分；
履职行为处分核对
-/
def check_e88c8f675ce4_31 : Rule := ⟨"", "由其所在单位或者上级主管机关依法给予处分", some "其所在单位或者上级主管机关", none, .discipline,
    "违反本条例规定，在浦市历史文化名镇保护管理工作中，相关主管部门及其工作人员不履行监督管理职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_e88c8f675ce4_31 (e : Evidence) :
    review check_e88c8f675ce4_31 e = .matched ↔ supported check_e88c8f675ce4_31 e :=
  matched_iff check_e88c8f675ce4_31 e
example : tests check_e88c8f675ce4_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
