import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第四十五条（节选）　县级以上人民政府有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分:（一）擅自改变总体规划确定的公共绿地用地性质的；（二）在城市绿线、城市蓝线、城市紫线内违法增加营利性商业设施的；（三）未依法实施规划管理的其他行为。
列举行为处分核对
-/
def check_2022ca70e534_45 : Rule := ⟨"县级以上人民政府有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自改变总体规划确定的公共绿地用地性质的", ["在城市绿线、城市蓝线、城市紫线内违法增加营利性商业设施的", "未依法实施规划管理的其他行为"]⟩
theorem rule_2022ca70e534_45 (e : Evidence) :
    review check_2022ca70e534_45 e = .matched ↔ supported check_2022ca70e534_45 e :=
  matched_iff check_2022ca70e534_45 e
example : tests check_2022ca70e534_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第四十六条（节选）　县级以上人民政府管理城乡规划工作的部门及镇、乡人民政府有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分:（一）未依法组织编制、修改、公示城乡规划，或者编制、修改城乡规划后未经批准即行实施的；（二）未依法公布应当公布的规划审批事项的；（三）未依法组织制定农村住房建筑设计导则、编制农村住房建筑设计通用设计图册的；（四）对违法建设行为，不予查处或者接到举报后不依法处理的；（五）违反控制性详细规划，擅自批准更改建设项目用地性质、容积率、绿地率等规划条件的；（六）法律、法规规定的其他行为。
列举行为处分核对
-/
def check_2022ca70e534_46 : Rule := ⟨"县级以上人民政府管理城乡规划工作的部门及镇、乡人民政府", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法组织编制、修改、公示城乡规划，或者编制、修改城乡规划后未经批准即行实施的", ["未依法公布应当公布的规划审批事项的", "未依法组织制定农村住房建筑设计导则、编制农村住房建筑设计通用设计图册的", "对违法建设行为，不予查处或者接到举报后不依法处理的", "违反控制性详细规划，擅自批准更改建设项目用地性质、容积率、绿地率等规划条件的", "法律、法规规定的其他行为"]⟩
theorem rule_2022ca70e534_46 (e : Evidence) :
    review check_2022ca70e534_46 e = .matched ↔ supported check_2022ca70e534_46 e :=
  matched_iff check_2022ca70e534_46 e
example : tests check_2022ca70e534_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
