import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第四十三条（节选）　国家机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）滥用审批权限、不履行职责或者发现违法行为不予查处，造成严重后果的；（二）非法侵占国有赣南客家围屋的；（三）因不负责任造成赣南客家围屋损毁的；（四）贪污、挪用赣南客家围屋保护资金的；（五）法律、法规规定的其他违法行为。
列举行为处分核对
-/
def check_c6344acd3aa4_43 : Rule := ⟨"国家机关及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "滥用审批权限、不履行职责或者发现违法行为不予查处，造成严重后果的", ["非法侵占国有赣南客家围屋的", "因不负责任造成赣南客家围屋损毁的", "贪污、挪用赣南客家围屋保护资金的", "法律、法规规定的其他违法行为"]⟩
theorem rule_c6344acd3aa4_43 (e : Evidence) :
    review check_c6344acd3aa4_43 e = .matched ↔ supported check_c6344acd3aa4_43 e :=
  matched_iff check_c6344acd3aa4_43 e
example : tests check_c6344acd3aa4_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十五条（节选）　各级人民政府和负有赣南脐橙保护监督管理职责的部门，在监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_b5b0f644db03_35 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府和负有赣南脐橙保护监督管理职责的部门，在监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b5b0f644db03_35 (e : Evidence) :
    review check_b5b0f644db03_35 e = .matched ↔ supported check_b5b0f644db03_35 e :=
  matched_iff check_b5b0f644db03_35 e
example : tests check_b5b0f644db03_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第四十条（节选）　违反本条例规定，市、县（市、区）人民政府及其燃气主管部门和其他有关部门、单位有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到对违法行为的举报不予查处的；（三）有其他未依照本条例规定履行职责的行为的。
列举行为处分核对
-/
def check_0193af348d4b_40 : Rule := ⟨"违反本条例规定，市、县（市、区）人民政府及其燃气主管部门和其他有关部门、单位", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "有其他未依照本条例规定履行职责的行为的"]⟩
theorem rule_0193af348d4b_40 (e : Evidence) :
    review check_0193af348d4b_40 e = .matched ↔ supported check_0193af348d4b_40 e :=
  matched_iff check_0193af348d4b_40 e
example : tests check_0193af348d4b_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
