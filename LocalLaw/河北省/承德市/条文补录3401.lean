import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第二十三条（节选）　邮政管理机构和其他有关部门的工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_ac6330a8d3fd_23 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "邮政管理机构和其他有关部门的工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ac6330a8d3fd_23 (e : Evidence) :
    review check_ac6330a8d3fd_23 e = .matched ↔ supported check_ac6330a8d3fd_23 e :=
  matched_iff check_ac6330a8d3fd_23 e
example : tests check_ac6330a8d3fd_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第三十二条（节选）　市、县级人民政府有关行政主管部门及其工作人员，不履行本条例规定的职责，有下列行为之一的，对直接负责的主管人员和其他责任人给予行政处分；构成犯罪的，依法追究刑事责任:（一）未按有关规定全面落实退耕还林、退耕还草还牧工作的；（二）河流交界断面地表水环境质量低于国家和省规定的标准，未采取有效措施进行整治的；（三）取用水总量控制不严，对超采未采取有效措施的；（四）对破损山体、被破坏的土地限期未达到治理标准的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_29d50d881d55_32 : Rule := ⟨"市、县级人民政府有关行政主管部门及其工作人员，不履行本条例规定的职责，", "对直接负责的主管人员和其他责任人给予行政处分", none, some "直接负责的主管人员和其他责任人", .administrative,
    "未按有关规定全面落实退耕还林、退耕还草还牧工作的", ["河流交界断面地表水环境质量低于国家和省规定的标准，未采取有效措施进行整治的", "取用水总量控制不严，对超采未采取有效措施的", "对破损山体、被破坏的土地限期未达到治理标准的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_29d50d881d55_32 (e : Evidence) :
    review check_29d50d881d55_32 e = .matched ↔ supported check_29d50d881d55_32 e :=
  matched_iff check_29d50d881d55_32 e
example : tests check_29d50d881d55_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第二十二条（节选）　县级以上人民政府旅游和文化主管部门及其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_e1996166b936_22 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府旅游和文化主管部门及其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e1996166b936_22 (e : Evidence) :
    review check_e1996166b936_22 e = .matched ↔ supported check_e1996166b936_22 e :=
  matched_iff check_e1996166b936_22 e
example : tests check_e1996166b936_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
