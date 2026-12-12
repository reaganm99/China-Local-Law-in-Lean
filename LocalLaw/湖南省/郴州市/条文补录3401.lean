import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处有下列行为之一的，对直接负责的主管人员和其他直接责任人依法给予处分：（一）未按照规定受理申请、办理规划许可和用地审批手续的；（二）未按照规定免费提供放线服务的;（三）未按照规定进行用地、规划核实的；（四）对非法占用耕地、违法违规建设住房监管治理不到位、制止查处不力的；（五）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_52d8074c8eb8_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处", "对直接负责的主管人员和其他直接责任人依法给予处分", none, some "直接负责的主管人员和其他直接责任人", .discipline,
    "未按照规定受理申请、办理规划许可和用地审批手续的", ["未按照规定免费提供放线服务的", "未按照规定进行用地、规划核实的", "对非法占用耕地、违法违规建设住房监管治理不到位、制止查处不力的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_52d8074c8eb8_25 (e : Evidence) :
    review check_52d8074c8eb8_25 e = .matched ↔ supported check_52d8074c8eb8_25 e :=
  matched_iff check_52d8074c8eb8_25 e
example : tests check_52d8074c8eb8_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第三十六条（节选）　负有农贸市场监督管理职责的管理部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c4557adc36ee_36 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负有农贸市场监督管理职责的管理部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_c4557adc36ee_36 (e : Evidence) :
    review check_c4557adc36ee_36 e = .matched ↔ supported check_c4557adc36ee_36 e :=
  matched_iff check_c4557adc36ee_36 e
example : tests check_c4557adc36ee_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十九条（节选）　苏仙岭―万华岩风景名胜区管理机构违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任:（一）超过苏仙岭―万华岩风景名胜区规划确定的接待容量接纳游客或者没有为游览活动提供必要安全保障的；（二）发现违法行为应当查处而不予查处的；（三）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；（四）擅自提高门票价格的；（五）苏仙岭―万华岩风景名胜区管理机构的工作人员在苏仙岭―万华岩风景名胜区内的企业兼职的；（六）其他不履行保护、利用和统一管理职责的行为。
列举行为处分核对
-/
def check_2e11101802d3_39 : Rule := ⟨"苏仙岭―万华岩风景名胜区管理机构违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "超过苏仙岭―万华岩风景名胜区规划确定的接待容量接纳游客或者没有为游览活动提供必要安全保障的", ["发现违法行为应当查处而不予查处的", "将规划、管理和监督等行政管理职能委托给企业或者个人行使的", "擅自提高门票价格的", "苏仙岭―万华岩风景名胜区管理机构的工作人员在苏仙岭―万华岩风景名胜区内的企业兼职的", "其他不履行保护、利用和统一管理职责的行为"]⟩
theorem rule_2e11101802d3_39 (e : Evidence) :
    review check_2e11101802d3_39 e = .matched ↔ supported check_2e11101802d3_39 e :=
  matched_iff check_2e11101802d3_39 e
example : tests check_2e11101802d3_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
