import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第三十三条（节选）　国家机关及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不执行或者擅自修改已经批准的河道采砂规划或者违反河道采砂规划批准采砂的；（二）不按照规定审批发放河道采砂许可证的；（三）不履行监督职责，发现违法行为不予查处的；（四）有其他滥用职权、徇私舞弊、玩忽职守行为的。
列举行为处分核对
-/
def check_4f12ed2a15e7_33 : Rule := ⟨"国家机关及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不执行或者擅自修改已经批准的河道采砂规划或者违反河道采砂规划批准采砂的", ["不按照规定审批发放河道采砂许可证的", "不履行监督职责，发现违法行为不予查处的", "有其他滥用职权、徇私舞弊、玩忽职守行为的"]⟩
theorem rule_4f12ed2a15e7_33 (e : Evidence) :
    review check_4f12ed2a15e7_33 e = .matched ↔ supported check_4f12ed2a15e7_33 e :=
  matched_iff check_4f12ed2a15e7_33 e
example : tests check_4f12ed2a15e7_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
