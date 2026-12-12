import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第二十九条（节选）　有关管理部门及其工作人员违反本条例规定，在养犬管理工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_816d71ce1a18_29 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关管理部门及其工作人员违反本条例规定，在养犬管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_816d71ce1a18_29 (e : Evidence) :
    review check_816d71ce1a18_29 e = .matched ↔ supported check_816d71ce1a18_29 e :=
  matched_iff check_816d71ce1a18_29 e
example : tests check_816d71ce1a18_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十八条（节选）　有关管理部门及其工作人员违反本条例规定，在养老服务管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他责任人员，依法给予处分。
履职行为处分核对
-/
def check_9fdd23174186_58 : Rule := ⟨"", "对直接负责的主管人员和其他责任人员，依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "有关管理部门及其工作人员违反本条例规定，在养老服务管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_9fdd23174186_58 (e : Evidence) :
    review check_9fdd23174186_58 e = .matched ↔ supported check_9fdd23174186_58 e :=
  matched_iff check_9fdd23174186_58 e
example : tests check_9fdd23174186_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第四十一条（节选）　有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_7a374cbff06e_41 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_7a374cbff06e_41 (e : Evidence) :
    review check_7a374cbff06e_41 e = .matched ↔ supported check_7a374cbff06e_41 e :=
  matched_iff check_7a374cbff06e_41 e
example : tests check_7a374cbff06e_41 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第三十三条（节选）　有关管理部门及其工作人员违反本条例规定，在文物保护工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_ca0e308ea003_33 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关管理部门及其工作人员违反本条例规定，在文物保护工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_ca0e308ea003_33 (e : Evidence) :
    review check_ca0e308ea003_33 e = .matched ↔ supported check_ca0e308ea003_33 e :=
  matched_iff check_ca0e308ea003_33 e
example : tests check_ca0e308ea003_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十八条（节选）　有关主管部门及其工作人员违反本规定，在停车管理工作中滥用职权、徇私舞弊、玩忽职守的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_c77c1758e643_18 : Rule := ⟨"", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关主管部门及其工作人员违反本规定，在停车管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_c77c1758e643_18 (e : Evidence) :
    review check_c77c1758e643_18 e = .matched ↔ supported check_c77c1758e643_18 e :=
  matched_iff check_c77c1758e643_18 e
example : tests check_c77c1758e643_18 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第三十五条（节选）　有关管理部门及其工作人员违反本条例规定，在生活垃圾分类管理工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_4bf8addc7eae_35 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关管理部门及其工作人员违反本条例规定，在生活垃圾分类管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_4bf8addc7eae_35 (e : Evidence) :
    review check_4bf8addc7eae_35 e = .matched ↔ supported check_4bf8addc7eae_35 e :=
  matched_iff check_4bf8addc7eae_35 e
example : tests check_4bf8addc7eae_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第三十九条（节选）　有关管理部门及其工作人员违反本条例规定，在电梯安全监督管理工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_65c545c4f346_39 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关管理部门及其工作人员违反本条例规定，在电梯安全监督管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_65c545c4f346_39 (e : Evidence) :
    review check_65c545c4f346_39 e = .matched ↔ supported check_65c545c4f346_39 e :=
  matched_iff check_65c545c4f346_39 e
example : tests check_65c545c4f346_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十七条（节选）　文化主管部门、其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责的；（二）在代表性项目和传承人的评审认定过程中徇私舞弊的；（三）未对濒危的非物质文化遗产及时采取抢救性保护措施的；（四）侵吞、截留、挪用、挤占非物质文化遗产保护经费的。
列举行为处分核对
-/
def check_db93bfc20414_27 : Rule := ⟨"文化主管部门、其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护管理职责的", ["在代表性项目和传承人的评审认定过程中徇私舞弊的", "未对濒危的非物质文化遗产及时采取抢救性保护措施的", "侵吞、截留、挪用、挤占非物质文化遗产保护经费的"]⟩
theorem rule_db93bfc20414_27 (e : Evidence) :
    review check_db93bfc20414_27 e = .matched ↔ supported check_db93bfc20414_27 e :=
  matched_iff check_db93bfc20414_27 e
example : tests check_db93bfc20414_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
