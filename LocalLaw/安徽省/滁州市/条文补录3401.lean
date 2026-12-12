import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十六条（节选）　有关行政机关、明中都城和明皇陵遗址保护机构及其工作人员在保护管理中，玩忽职守、滥用职权、徇私枉法的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_71b5291fa827_26 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关行政机关、明中都城和明皇陵遗址保护机构及其工作人员在保护管理中，玩忽职守、滥用职权、徇私枉法的", []⟩
theorem rule_71b5291fa827_26 (e : Evidence) :
    review check_71b5291fa827_26 e = .matched ↔ supported check_71b5291fa827_26 e :=
  matched_iff check_71b5291fa827_26 e
example : tests check_71b5291fa827_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第三十一条（节选）　有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守、弄虚作假的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_1b32cbeff3d9_31 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守、弄虚作假的", []⟩
theorem rule_1b32cbeff3d9_31 (e : Evidence) :
    review check_1b32cbeff3d9_31 e = .matched ↔ supported check_1b32cbeff3d9_31 e :=
  matched_iff check_1b32cbeff3d9_31 e
example : tests check_1b32cbeff3d9_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第三十二条（节选）　文化主管部门、其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责的；（二）违反法定条件或者程序认定代表性项目和代表性传承人的；（三）对列入非物质文化遗产濒危项目名录的项目未及时采取抢救性保护措施的；（四）截留、挪用、挤占非物质文化遗产保护经费的；（五）其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_a13211c19c37_32 : Rule := ⟨"文化主管部门、其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护管理职责的", ["违反法定条件或者程序认定代表性项目和代表性传承人的", "对列入非物质文化遗产濒危项目名录的项目未及时采取抢救性保护措施的", "截留、挪用、挤占非物质文化遗产保护经费的", "其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_a13211c19c37_32 (e : Evidence) :
    review check_a13211c19c37_32 e = .matched ↔ supported check_a13211c19c37_32 e :=
  matched_iff check_a13211c19c37_32 e
example : tests check_a13211c19c37_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
