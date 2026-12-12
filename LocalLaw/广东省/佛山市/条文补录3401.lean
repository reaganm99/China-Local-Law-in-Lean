import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第五十条（节选）　违反本条例规定，市、区人民政府及其有关部门的工作人员有以下情形之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；
履职行为处分核对
-/
def check_998ca2410280_50 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，市、区人民政府及其有关部门的工作人员有以下情形之一的", []⟩
theorem rule_998ca2410280_50 (e : Evidence) :
    review check_998ca2410280_50 e = .matched ↔ supported check_998ca2410280_50 e :=
  matched_iff check_998ca2410280_50 e
example : tests check_998ca2410280_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十八条（节选）　各级人民政府、生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_c1a3000fc9b2_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府、生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_c1a3000fc9b2_28 (e : Evidence) :
    review check_c1a3000fc9b2_28 e = .matched ↔ supported check_c1a3000fc9b2_28 e :=
  matched_iff check_c1a3000fc9b2_28 e
example : tests check_c1a3000fc9b2_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第二十九条（节选）　违反本条例的规定，国家机关及其工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行货运源头单位超限超载治理职责的；（二）不履行货运源头单位装载配载安全生产监管职责的；（三）收取或变相收取称重检测费用的；（四）玩忽职守、徇私舞弊、滥用职权的。
列举行为处分核对
-/
def check_55ea5c3b1fac_29 : Rule := ⟨"违反本条例的规定，国家机关及其工作人员", "依法给予处分", none, none, .discipline,
    "不履行货运源头单位超限超载治理职责的", ["不履行货运源头单位装载配载安全生产监管职责的", "收取或变相收取称重检测费用的", "玩忽职守、徇私舞弊、滥用职权的"]⟩
theorem rule_55ea5c3b1fac_29 (e : Evidence) :
    review check_55ea5c3b1fac_29 e = .matched ↔ supported check_55ea5c3b1fac_29 e :=
  matched_iff check_55ea5c3b1fac_29 e
example : tests check_55ea5c3b1fac_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
