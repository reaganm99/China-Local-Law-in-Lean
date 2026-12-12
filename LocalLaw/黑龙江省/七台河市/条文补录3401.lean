import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第三十七条（节选）　城市绿化行政主管部门及其他有关部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分。
履职行为行政处分核对
-/
def check_3394170469fc_37 : Rule := ⟨"", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "城市绿化行政主管部门及其他有关部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_3394170469fc_37 (e : Evidence) :
    review check_3394170469fc_37 e = .matched ↔ supported check_3394170469fc_37 e :=
  matched_iff check_3394170469fc_37 e
example : tests check_3394170469fc_37 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
