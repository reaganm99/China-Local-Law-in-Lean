import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第三十条（节选）　有关主管部门工作人员在城镇居民二次供水管理工作中滥用职权、徇私舞弊、玩忽职守的，由其所在单位或者上级机关依法给予处分。
履职行为处分核对
-/
def check_2d399d8d95c9_30 : Rule := ⟨"", "由其所在单位或者上级机关依法给予处分", some "其所在单位或者上级机关", none, .discipline,
    "有关主管部门工作人员在城镇居民二次供水管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_2d399d8d95c9_30 (e : Evidence) :
    review check_2d399d8d95c9_30 e = .matched ↔ supported check_2d399d8d95c9_30 e :=
  matched_iff check_2d399d8d95c9_30 e
example : tests check_2d399d8d95c9_30 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
