import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第五十四条（节选）　相关主管部门及其工作人员在南广河流域生态环境保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_3e0cae0666fa_54 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "相关主管部门及其工作人员在南广河流域生态环境保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的", []⟩
theorem rule_3e0cae0666fa_54 (e : Evidence) :
    review check_3e0cae0666fa_54 e = .matched ↔ supported check_3e0cae0666fa_54 e :=
  matched_iff check_3e0cae0666fa_54 e
example : tests check_3e0cae0666fa_54 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第四十九条（节选）　相关主管部门及其工作人员在蜀南竹海风景名胜区保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_f07a1a038f03_49 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "相关主管部门及其工作人员在蜀南竹海风景名胜区保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的", []⟩
theorem rule_f07a1a038f03_49 (e : Evidence) :
    review check_f07a1a038f03_49 e = .matched ↔ supported check_f07a1a038f03_49 e :=
  matched_iff check_f07a1a038f03_49 e
example : tests check_f07a1a038f03_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
