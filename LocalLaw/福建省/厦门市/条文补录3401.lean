import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第十八条（节选）　市海洋与渔业行政主管部门和有关行政管理部门违反本办法规定审核批准无居民海岛利用项目，或者对经批准利用的项目不进行监督管理，或者发现违反本办法的行为不予查处的，对直接负责的主管人员和其他直接责任人员给予行政处分；
履职行为行政处分核对
-/
def check_43da844c8fe7_18 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "市海洋与渔业行政主管部门和有关行政管理部门违反本办法规定审核批准无居民海岛利用项目，或者对经批准利用的项目不进行监督管理，或者发现违反本办法的行为不予查处的", []⟩
theorem rule_43da844c8fe7_18 (e : Evidence) :
    review check_43da844c8fe7_18 e = .matched ↔ supported check_43da844c8fe7_18 e :=
  matched_iff check_43da844c8fe7_18 e
example : tests check_43da844c8fe7_18 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
