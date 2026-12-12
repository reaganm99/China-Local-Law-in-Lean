import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第三十五条（节选）　城市绿化主管部门及其他主管部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接负责人依法给予处分；构成犯罪的，依法追究刑事责任：（一）未组织编制城市绿化规划的；（二）擅自改变城市绿化用地性质的；（三）未按时收回临时占用城市绿地的；（四）对破坏绿地行为未及时制止的；（五）在城市绿化建设和管护工作中徇私舞弊、滥用职权、玩忽职守的其他行为。
列举行为处分核对
-/
def check_a7dab256e405_35 : Rule := ⟨"城市绿化主管部门及其他主管部门违反本条例规定，", "对直接负责的主管人员和其他直接负责人依法给予处分", none, some "直接负责的主管人员和其他直接负责人", .discipline,
    "未组织编制城市绿化规划的", ["擅自改变城市绿化用地性质的", "未按时收回临时占用城市绿地的", "对破坏绿地行为未及时制止的", "在城市绿化建设和管护工作中徇私舞弊、滥用职权、玩忽职守的其他行为"]⟩
theorem rule_a7dab256e405_35 (e : Evidence) :
    review check_a7dab256e405_35 e = .matched ↔ supported check_a7dab256e405_35 e :=
  matched_iff check_a7dab256e405_35 e
example : tests check_a7dab256e405_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第四十五条（节选）　负有电动自行车管理职责的相关行政管理部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_a5576143d476_45 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有电动自行车管理职责的相关行政管理部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a5576143d476_45 (e : Evidence) :
    review check_a5576143d476_45 e = .matched ↔ supported check_a5576143d476_45 e :=
  matched_iff check_a5576143d476_45 e
example : tests check_a5576143d476_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第二十六条（节选）　国家机关工作人员违反本条例规定，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变或者拒不执行古镇保护规划；（二）不履行古镇保护和监管职责；（三）对破坏古镇保护的行为不依法查处；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_f835dac31e6c_26 : Rule := ⟨"国家机关工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "擅自改变或者拒不执行古镇保护规划", ["不履行古镇保护和监管职责", "对破坏古镇保护的行为不依法查处", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_f835dac31e6c_26 (e : Evidence) :
    review check_f835dac31e6c_26 e = .matched ↔ supported check_f835dac31e6c_26 e :=
  matched_iff check_f835dac31e6c_26 e
example : tests check_f835dac31e6c_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十七条（节选）　市、县（市、区）文化主管部门和其他有关部门工作人员、非物质文化遗产保护机构及其工作人员在非物质文化遗产保护工作中有下列行为之一的，依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不履行非物质文化遗产保护、监督、管理职责的；（二）违反法定条件或者程序认定代表性项目及其保护单位或者代表性传承人的；（三）未建立非物质文化遗产档案及相关数据库，造成严重后果的；（四）对列入濒危项目名录的代表性项目未及时采取抢救性保护措施，造成严重后果的；（五）对非物质文化遗产调查时损害调查对象合法权益，造成严重后果的；（六）非法占有、损毁非物质文化遗产资料、实物的；（七）未落实非物质文化遗产保护经费的；（八）对保护经费实施情况未进行监督检查的；（九）截留、挪用、侵占非物质文化遗产保护专项资金的；（十）其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_ee9e0fdf7f8b_27 : Rule := ⟨"市、县（市、区）文化主管部门和其他有关部门工作人员、非物质文化遗产保护机构及其工作人员在非物质文化遗产保护工作中", "依法对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行非物质文化遗产保护、监督、管理职责的", ["违反法定条件或者程序认定代表性项目及其保护单位或者代表性传承人的", "未建立非物质文化遗产档案及相关数据库，造成严重后果的", "对列入濒危项目名录的代表性项目未及时采取抢救性保护措施，造成严重后果的", "对非物质文化遗产调查时损害调查对象合法权益，造成严重后果的", "非法占有、损毁非物质文化遗产资料、实物的", "未落实非物质文化遗产保护经费的", "对保护经费实施情况未进行监督检查的", "截留、挪用、侵占非物质文化遗产保护专项资金的", "其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_ee9e0fdf7f8b_27 (e : Evidence) :
    review check_ee9e0fdf7f8b_27 e = .matched ↔ supported check_ee9e0fdf7f8b_27 e :=
  matched_iff check_ee9e0fdf7f8b_27 e
example : tests check_ee9e0fdf7f8b_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
