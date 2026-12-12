import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第六十条（节选）　城市供水行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级机关给予行政处分；
履职行为行政处分核对
-/
def check_32a51c9df1f8_60 : Rule := ⟨"", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "城市供水行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_32a51c9df1f8_60 (e : Evidence) :
    review check_32a51c9df1f8_60 e = .matched ↔ supported check_32a51c9df1f8_60 e :=
  matched_iff check_32a51c9df1f8_60 e
example : tests check_32a51c9df1f8_60 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
