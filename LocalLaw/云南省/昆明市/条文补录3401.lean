import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十五条（节选）　城市管理综合行政执法部门及其执法人员有下列情形之一的，对直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）对违法行为不依法查处，情节严重的；（二）超越职权或者违反法定程序执法，情节严重的；（三）擅自变更已经作出的行政处罚决定的；（四）使用暴力手段执法的；（五）故意损坏或者擅自销毁当事人财物的；（六）使用、截留、私分扣押物或者罚没款的；（七）索取或者收受他人财物的；（八）泄露举报人信息的；（九）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_e0b7f11ad147_35 : Rule := ⟨"城市管理综合行政执法部门及其执法人员", "对直接责任人员给予行政处分", none, some "直接责任人员", .administrative,
    "对违法行为不依法查处，情节严重的", ["超越职权或者违反法定程序执法，情节严重的", "擅自变更已经作出的行政处罚决定的", "使用暴力手段执法的", "故意损坏或者擅自销毁当事人财物的", "使用、截留、私分扣押物或者罚没款的", "索取或者收受他人财物的", "泄露举报人信息的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_e0b7f11ad147_35 (e : Evidence) :
    review check_e0b7f11ad147_35 e = .matched ↔ supported check_e0b7f11ad147_35 e :=
  matched_iff check_e0b7f11ad147_35 e
example : tests check_e0b7f11ad147_35 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第二十一条（节选）　行政部门工作人员在民办教育服务和管理中玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或者行政监察部门依法给予处分。
履职行为处分核对
-/
def check_21dfa473474e_21 : Rule := ⟨"", "由其所在单位、上级主管部门或者行政监察部门依法给予处分", some "其所在单位、上级主管部门或者行政监察部门", none, .discipline,
    "行政部门工作人员在民办教育服务和管理中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_21dfa473474e_21 (e : Evidence) :
    review check_21dfa473474e_21 e = .matched ↔ supported check_21dfa473474e_21 e :=
  matched_iff check_21dfa473474e_21 e
example : tests check_21dfa473474e_21 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十八条（节选）　清水海保护机构及其他有关管理部门、输水工程设施管理单位及其工作人员，在清水海保护和管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_09c65fb6cccb_28 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "清水海保护机构及其他有关管理部门、输水工程设施管理单位及其工作人员，在清水海保护和管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_09c65fb6cccb_28 (e : Evidence) :
    review check_09c65fb6cccb_28 e = .matched ↔ supported check_09c65fb6cccb_28 e :=
  matched_iff check_09c65fb6cccb_28 e
example : tests check_09c65fb6cccb_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第四十四条（节选）　国家机关及其工作人员在社会医疗保险监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_b32455d340b4_44 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在社会医疗保险监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b32455d340b4_44 (e : Evidence) :
    review check_b32455d340b4_44 e = .matched ↔ supported check_b32455d340b4_44 e :=
  matched_iff check_b32455d340b4_44 e
example : tests check_b32455d340b4_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第四十七条（节选）　市、县（市、区）人民政府科学技术主管等有关部门及其工作人员在科技创新活动中存在滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9a320f1e1525_47 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市、区）人民政府科学技术主管等有关部门及其工作人员在科技创新活动中存在滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_9a320f1e1525_47 (e : Evidence) :
    review check_9a320f1e1525_47 e = .matched ↔ supported check_9a320f1e1525_47 e :=
  matched_iff check_9a320f1e1525_47 e
example : tests check_9a320f1e1525_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
