import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第三十一条（节选）　违反本条例规定，人民防空主管部门和其他有关机关工作人员，在人民防空工程建设和管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接负责人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对应当依法修建防空地下室的建设单位，批准缴纳易地建设费的；（二）对不符合减免条件的新建民用建设项目，批准减免易地建设费的；（三）除国家规定的减免项目外，批准少建或者不建防空地下室的；（四）挤占、截留和挪用防空地下室易地建设费的；（五）擅自发给建设单位建设工程规划许可证、施工许可证等相关手续的；（六）对建设单位提出的申请，未在规定时限内出具人民防空工程建设审查批准书，或者未在规定的时限内作出批准或者不批准的决定，或者作出不批准的决定没有书面说明理由的；（七）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_487e52c86d28_31 : Rule := ⟨"违反本条例规定，人民防空主管部门和其他有关机关工作人员，在人民防空工程建设和管理工作中，", "对直接负责的主管人员和其他直接负责人员依法给予行政处分", none, some "直接负责的主管人员和其他直接负责人员", .administrative,
    "对应当依法修建防空地下室的建设单位，批准缴纳易地建设费的", ["对不符合减免条件的新建民用建设项目，批准减免易地建设费的", "除国家规定的减免项目外，批准少建或者不建防空地下室的", "挤占、截留和挪用防空地下室易地建设费的", "擅自发给建设单位建设工程规划许可证、施工许可证等相关手续的", "对建设单位提出的申请，未在规定时限内出具人民防空工程建设审查批准书，或者未在规定的时限内作出批准或者不批准的决定，或者作出不批准的决定没有书面说明理由的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_487e52c86d28_31 (e : Evidence) :
    review check_487e52c86d28_31 e = .matched ↔ supported check_487e52c86d28_31 e :=
  matched_iff check_487e52c86d28_31 e
example : tests check_487e52c86d28_31 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十六条（节选）　教育行政部门或者其他行政管理部门及其工作人员在学校环境保护工作中，玩忽职守、徇私舞弊的，由其所在单位或上级主管部门给予行政处分。
履职行为行政处分核对
-/
def check_ad8cd816021b_36 : Rule := ⟨"", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "教育行政部门或者其他行政管理部门及其工作人员在学校环境保护工作中，玩忽职守、徇私舞弊的", []⟩
theorem rule_ad8cd816021b_36 (e : Evidence) :
    review check_ad8cd816021b_36 e = .matched ↔ supported check_ad8cd816021b_36 e :=
  matched_iff check_ad8cd816021b_36 e
example : tests check_ad8cd816021b_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十八条（节选）　负有煤炭资源勘查、开发利用和保护监督管理职责的国家工作人员不认真履行职责，徇私舞弊、玩忽职守、失职渎职的，依法给予行政处分；
履职行为行政处分核对
-/
def check_a58592d3c24a_48 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "负有煤炭资源勘查、开发利用和保护监督管理职责的国家工作人员不认真履行职责，徇私舞弊、玩忽职守、失职渎职的", []⟩
theorem rule_a58592d3c24a_48 (e : Evidence) :
    review check_a58592d3c24a_48 e = .matched ↔ supported check_a58592d3c24a_48 e :=
  matched_iff check_a58592d3c24a_48 e
example : tests check_a58592d3c24a_48 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
