import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第三十五条（节选）　城市园林绿化行政主管部门、相关部门以及公园管理等单位工作人员违反本条例规定滥用职权、徇私舞弊、玩忽职守的，依法给予行政处分。
履职行为行政处分核对
-/
def check_88088082a1b0_35 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "城市园林绿化行政主管部门、相关部门以及公园管理等单位工作人员违反本条例规定滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_88088082a1b0_35 (e : Evidence) :
    review check_88088082a1b0_35 e = .matched ↔ supported check_88088082a1b0_35 e :=
  matched_iff check_88088082a1b0_35 e
example : tests check_88088082a1b0_35 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
