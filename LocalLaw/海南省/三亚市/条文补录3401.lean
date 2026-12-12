import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第三十五条（节选）　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员在扬尘污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_b054d8ec9ad5_35 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员在扬尘污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_b054d8ec9ad5_35 (e : Evidence) :
    review check_b054d8ec9ad5_35 e = .matched ↔ supported check_b054d8ec9ad5_35 e :=
  matched_iff check_b054d8ec9ad5_35 e
example : tests check_b054d8ec9ad5_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十八条（节选）　有关国家机关及其工作人员在河道管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6dc159cc91c3_28 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关国家机关及其工作人员在河道管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_6dc159cc91c3_28 (e : Evidence) :
    review check_6dc159cc91c3_28 e = .matched ↔ supported check_6dc159cc91c3_28 e :=
  matched_iff check_6dc159cc91c3_28 e
example : tests check_6dc159cc91c3_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第二十九条（节选）　生态环境主管部门和其他负有餐饮业油烟污染防治监督管理职责的部门及其工作人员在餐饮业油烟污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_314e030b4cd6_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "生态环境主管部门和其他负有餐饮业油烟污染防治监督管理职责的部门及其工作人员在餐饮业油烟污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_314e030b4cd6_29 (e : Evidence) :
    review check_314e030b4cd6_29 e = .matched ↔ supported check_314e030b4cd6_29 e :=
  matched_iff check_314e030b4cd6_29 e
example : tests check_314e030b4cd6_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
