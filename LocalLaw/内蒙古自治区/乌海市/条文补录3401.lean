import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第三十四条（节选）　市人民政府、海勃湾区人民政府相关主管部门及其工作人员，违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规划审批建设项目；（二）对违法违规行为不及时查处或者查处不力；（三）未履行保护、监督管理职责造成海勃湾生态涵养区环境污染、破坏；（四）法律、法规规定的其他违法行为。
列举行为处分核对
-/
def check_c28a15f0abe8_34 : Rule := ⟨"市人民政府、海勃湾区人民政府相关主管部门及其工作人员，违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反规划审批建设项目", ["对违法违规行为不及时查处或者查处不力", "未履行保护、监督管理职责造成海勃湾生态涵养区环境污染、破坏", "法律、法规规定的其他违法行为"]⟩
theorem rule_c28a15f0abe8_34 (e : Evidence) :
    review check_c28a15f0abe8_34 e = .matched ↔ supported check_c28a15f0abe8_34 e :=
  matched_iff check_c28a15f0abe8_34 e
example : tests check_c28a15f0abe8_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
