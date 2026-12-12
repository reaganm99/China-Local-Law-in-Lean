import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第四十二条（节选）　物业行政主管部门、街道办事处、乡镇人民政府以及其他有关行政主管部门及其工作人员，在对物业管理活动的监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a18a1f7e6601_42 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "物业行政主管部门、街道办事处、乡镇人民政府以及其他有关行政主管部门及其工作人员，在对物业管理活动的监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a18a1f7e6601_42 (e : Evidence) :
    review check_a18a1f7e6601_42 e = .matched ↔ supported check_a18a1f7e6601_42 e :=
  matched_iff check_a18a1f7e6601_42 e
example : tests check_a18a1f7e6601_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第十八条（节选）　负有餐厨垃圾管理职责的部门及其工作人员在工作中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_0a4ac5aa7591_18 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "负有餐厨垃圾管理职责的部门及其工作人员在工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0a4ac5aa7591_18 (e : Evidence) :
    review check_0a4ac5aa7591_18 e = .matched ↔ supported check_0a4ac5aa7591_18 e :=
  matched_iff check_0a4ac5aa7591_18 e
example : tests check_0a4ac5aa7591_18 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
