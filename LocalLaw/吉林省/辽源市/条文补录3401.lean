import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第四十八条（节选）　市、县、区人民政府及其有关部门工作人员，在水源保护工作中滥用职权、徇私舞弊、玩忽职守的，由其所在单位、上级机关或者监察部门，依法给予行政处分。
履职行为行政处分核对
-/
def check_84ac870ae1df_48 : Rule := ⟨"", "由其所在单位、上级机关或者监察部门，依法给予行政处分", some "其所在单位、上级机关或者监察部门", none, .administrative,
    "市、县、区人民政府及其有关部门工作人员，在水源保护工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_84ac870ae1df_48 (e : Evidence) :
    review check_84ac870ae1df_48 e = .matched ↔ supported check_84ac870ae1df_48 e :=
  matched_iff check_84ac870ae1df_48 e
example : tests check_84ac870ae1df_48 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
