import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第二十五条（节选）　市人民政府环境卫生主管部门和其他有关部门的工作人员在餐厨废弃物监督管理活动中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_124fd57301a6_25 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市人民政府环境卫生主管部门和其他有关部门的工作人员在餐厨废弃物监督管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_124fd57301a6_25 (e : Evidence) :
    review check_124fd57301a6_25 e = .matched ↔ supported check_124fd57301a6_25 e :=
  matched_iff check_124fd57301a6_25 e
example : tests check_124fd57301a6_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第三十一条（节选）　国家机关及其工作人员在镜泊湖水生态环境保护工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7621443fc67e_31 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在镜泊湖水生态环境保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_7621443fc67e_31 (e : Evidence) :
    review check_7621443fc67e_31 e = .matched ↔ supported check_7621443fc67e_31 e :=
  matched_iff check_7621443fc67e_31 e
example : tests check_7621443fc67e_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
