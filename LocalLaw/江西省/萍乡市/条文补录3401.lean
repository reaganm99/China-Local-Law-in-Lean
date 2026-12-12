import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第二十五条（节选）　各级人民政府、有关单位及其工作人员在饮用水水源保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_14375d131758_25 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、有关单位及其工作人员在饮用水水源保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_14375d131758_25 (e : Evidence) :
    review check_14375d131758_25 e = .matched ↔ supported check_14375d131758_25 e :=
  matched_iff check_14375d131758_25 e
example : tests check_14375d131758_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第五十三条（节选）　违反本条例规定，市、县（区）人民政府及其燃气主管部门和其他有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到对违法行为的举报不予查处的；（三）其他未依照本条例规定履行职责的行为。
列举行为处分核对
-/
def check_481862debaf4_53 : Rule := ⟨"违反本条例规定，市、县（区）人民政府及其燃气主管部门和其他有关部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "其他未依照本条例规定履行职责的行为"]⟩
theorem rule_481862debaf4_53 (e : Evidence) :
    review check_481862debaf4_53 e = .matched ↔ supported check_481862debaf4_53 e :=
  matched_iff check_481862debaf4_53 e
example : tests check_481862debaf4_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第十九条（节选）　有关单位及其工作人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_76e8e76704ba_19 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关单位及其工作人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_76e8e76704ba_19 (e : Evidence) :
    review check_76e8e76704ba_19 e = .matched ↔ supported check_76e8e76704ba_19 e :=
  matched_iff check_76e8e76704ba_19 e
example : tests check_76e8e76704ba_19 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第二十五条（节选）　气象主管机构和其他有关部门及其工作人员在雷电灾害防御工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b44bc086ec0b_25 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "气象主管机构和其他有关部门及其工作人员在雷电灾害防御工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b44bc086ec0b_25 (e : Evidence) :
    review check_b44bc086ec0b_25 e = .matched ↔ supported check_b44bc086ec0b_25 e :=
  matched_iff check_b44bc086ec0b_25 e
example : tests check_b44bc086ec0b_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
