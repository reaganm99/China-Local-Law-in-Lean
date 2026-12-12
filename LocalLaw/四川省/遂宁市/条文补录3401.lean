import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第七十五条（节选）　本行政区域内各级人民政府及相关部门工作人员在城市管理中滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_7a4e2b8569ae_75 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "本行政区域内各级人民政府及相关部门工作人员在城市管理中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_7a4e2b8569ae_75 (e : Evidence) :
    review check_7a4e2b8569ae_75 e = .matched ↔ supported check_7a4e2b8569ae_75 e :=
  matched_iff check_7a4e2b8569ae_75 e
example : tests check_7a4e2b8569ae_75 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
