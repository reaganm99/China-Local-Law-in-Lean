import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五十九条（节选）　规划主管部门、房屋主管部门或者政府指定的其他部门、街道办事处、乡镇人民政府以及其他有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对物业服务用房设计不符合本条例规定标准的建设项目，核发建设工程规划许可证或者房屋销售许可证的；（二）未依照本条例规定筹备、组织召开业主大会会议或者组织召开业主大会会议进行业主委员会换届选举的；（三）截留、挪用或者侵占住宅专项维修资金的；（四）发现违法行为或者接到违法行为举报不及时处理的；（五）滥用职权、玩忽职守、徇私舞弊以及其他不依法履行职责的情形。
列举行为处分核对
-/
def check_2c1429b4073b_59 : Rule := ⟨"规划主管部门、房屋主管部门或者政府指定的其他部门、街道办事处、乡镇人民政府以及其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对物业服务用房设计不符合本条例规定标准的建设项目，核发建设工程规划许可证或者房屋销售许可证的", ["未依照本条例规定筹备、组织召开业主大会会议或者组织召开业主大会会议进行业主委员会换届选举的", "截留、挪用或者侵占住宅专项维修资金的", "发现违法行为或者接到违法行为举报不及时处理的", "滥用职权、玩忽职守、徇私舞弊以及其他不依法履行职责的情形"]⟩
theorem rule_2c1429b4073b_59 (e : Evidence) :
    review check_2c1429b4073b_59 e = .matched ↔ supported check_2c1429b4073b_59 e :=
  matched_iff check_2c1429b4073b_59 e
example : tests check_2c1429b4073b_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十九条（节选）　负有恐龙地质遗迹保护监督管理职责的单位及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）发现违反本条例规定的行为不予查处的；（二）接到举报不依法处理的；（三）其他不依法履行监督管理职责的行为。
列举行为处分核对
-/
def check_3641c42cccde_29 : Rule := ⟨"负有恐龙地质遗迹保护监督管理职责的单位及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "发现违反本条例规定的行为不予查处的", ["接到举报不依法处理的", "其他不依法履行监督管理职责的行为"]⟩
theorem rule_3641c42cccde_29 (e : Evidence) :
    review check_3641c42cccde_29 e = .matched ↔ supported check_3641c42cccde_29 e :=
  matched_iff check_3641c42cccde_29 e
example : tests check_3641c42cccde_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二十八条（节选）　有关行政部门、武当山古建筑群管理使用单位及其工作人员，在武当山古建筑群保护管理工作中,滥用职权、玩忽职守、徇私舞弊的，对负有主管责任的人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9e6c0abf6ecb_28 : Rule := ⟨"", "对负有主管责任的人员和其他直接责任人员依法给予处分", none, some "负有主管责任的人员和其他直接责任人员", .discipline,
    "有关行政部门、武当山古建筑群管理使用单位及其工作人员，在武当山古建筑群保护管理工作中,滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_9e6c0abf6ecb_28 (e : Evidence) :
    review check_9e6c0abf6ecb_28 e = .matched ↔ supported check_9e6c0abf6ecb_28 e :=
  matched_iff check_9e6c0abf6ecb_28 e
example : tests check_9e6c0abf6ecb_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
