import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第二十三条（节选）　负有扬尘污染防治监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_48f6f62d7d98_23 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有扬尘污染防治监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_48f6f62d7d98_23 (e : Evidence) :
    review check_48f6f62d7d98_23 e = .matched ↔ supported check_48f6f62d7d98_23 e :=
  matched_iff check_48f6f62d7d98_23 e
example : tests check_48f6f62d7d98_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第三十三条（节选）　违反本条例规定，市人民政府、博罗县人民政府及其有关主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反风景名胜区规划在风景名胜区内设立各类开发区的；（二）未依法编制或者修改风景名胜区规划的；（三）风景名胜区规划批准前批准在风景名胜区内进行建设活动的；（四）未经风景名胜区管理机构审核，批准在风景名胜区内进行建设活动的；（五）批准在风景名胜区内进行不符合风景名胜区规划的建设活动的；（六）未按照规定建立风景名胜资源保护名录和保护档案、制定保护措施的；（七）发现违法行为不予查处的；（八）不依法履行监督管理职责的其他行为。
列举行为处分核对
-/
def check_2f0eb137315d_33 : Rule := ⟨"违反本条例规定，市人民政府、博罗县人民政府及其有关主管部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反风景名胜区规划在风景名胜区内设立各类开发区的", ["未依法编制或者修改风景名胜区规划的", "风景名胜区规划批准前批准在风景名胜区内进行建设活动的", "未经风景名胜区管理机构审核，批准在风景名胜区内进行建设活动的", "批准在风景名胜区内进行不符合风景名胜区规划的建设活动的", "未按照规定建立风景名胜资源保护名录和保护档案、制定保护措施的", "发现违法行为不予查处的", "不依法履行监督管理职责的其他行为"]⟩
theorem rule_2f0eb137315d_33 (e : Evidence) :
    review check_2f0eb137315d_33 e = .matched ↔ supported check_2f0eb137315d_33 e :=
  matched_iff check_2f0eb137315d_33 e
example : tests check_2f0eb137315d_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第二十四条（节选）　西枝江流域各级人民政府及其负有生态环境监督管理职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对发现的生态环境违法行为不予查处或者对生态环境违法行为进行包庇的；（二）生态环境保护工作考核不合格的；（三）未落实水质保护联合防治、部门联合执法职责的；（四）篡改、伪造或者指使篡改、伪造监测数据的；（五）应当依法公开生态环境信息而未公开的；（六）截留、挤占或者挪用生态保护补偿专项资金的；（七）未依法履行监督管理职责，造成水污染事件的；（八）有法律法规规定的其他违法行为的。
列举行为处分核对
-/
def check_0faa1de155e8_24 : Rule := ⟨"西枝江流域各级人民政府及其负有生态环境监督管理职责的部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对发现的生态环境违法行为不予查处或者对生态环境违法行为进行包庇的", ["生态环境保护工作考核不合格的", "未落实水质保护联合防治、部门联合执法职责的", "篡改、伪造或者指使篡改、伪造监测数据的", "应当依法公开生态环境信息而未公开的", "截留、挤占或者挪用生态保护补偿专项资金的", "未依法履行监督管理职责，造成水污染事件的", "有法律法规规定的其他违法行为的"]⟩
theorem rule_0faa1de155e8_24 (e : Evidence) :
    review check_0faa1de155e8_24 e = .matched ↔ supported check_0faa1de155e8_24 e :=
  matched_iff check_0faa1de155e8_24 e
example : tests check_0faa1de155e8_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
