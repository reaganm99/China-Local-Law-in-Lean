import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第四十一条（节选）　港口主管部门及其他在港口执行公务的国家机关工作人员不依法履行职责，玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管部门给予行政处分;
履职行为行政处分核对
-/
def check_4ad8bd349c7e_41 : Rule := ⟨"", "由所在单位或者上级主管部门给予行政处分", some "所在单位或者上级主管部门", none, .administrative,
    "港口主管部门及其他在港口执行公务的国家机关工作人员不依法履行职责，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4ad8bd349c7e_41 (e : Evidence) :
    review check_4ad8bd349c7e_41 e = .matched ↔ supported check_4ad8bd349c7e_41 e :=
  matched_iff check_4ad8bd349c7e_41 e
example : tests check_4ad8bd349c7e_41 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
