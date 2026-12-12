import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第二十四条（节选）　行政执法人员和其他工作人员在快递监督管理中有滥用职权、玩忽职守、徇私舞弊行为的,依法给予处分；
履职行为处分核对
-/
def check_3b5399f23622_24 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "行政执法人员和其他工作人员在快递监督管理中有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_3b5399f23622_24 (e : Evidence) :
    review check_3b5399f23622_24 e = .matched ↔ supported check_3b5399f23622_24 e :=
  matched_iff check_3b5399f23622_24 e
example : tests check_3b5399f23622_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第三十九条（节选）　文化和旅游部门和其他行政管理部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）发现文物违法行为不予查处的；（三）接到发现文物的报告不及时到达现场采取措施，造成损失的；（四）非法借用、侵占国有文物的；（五）贪污、挪用文物保护资金的；（六）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_5ff8c5397f83_39 : Rule := ⟨"文化和旅游部门和其他行政管理部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可或者行政处罚的", ["发现文物违法行为不予查处的", "接到发现文物的报告不及时到达现场采取措施，造成损失的", "非法借用、侵占国有文物的", "贪污、挪用文物保护资金的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_5ff8c5397f83_39 (e : Evidence) :
    review check_5ff8c5397f83_39 e = .matched ↔ supported check_5ff8c5397f83_39 e :=
  matched_iff check_5ff8c5397f83_39 e
example : tests check_5ff8c5397f83_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
