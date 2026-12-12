import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第二十五条（节选）　违反本条例规定，市和区、县（市）人民政府水行政主管部门和其他有关部门不依法履行农田水利设施管理和监督职责的，对负有责任的领导人员和直接责任人员依法给予处分；
履职行为处分核对
-/
def check_3bf5821a4a0a_25 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，市和区、县（市）人民政府水行政主管部门和其他有关部门不依法履行农田水利设施管理和监督职责的", []⟩
theorem rule_3bf5821a4a0a_25 (e : Evidence) :
    review check_3bf5821a4a0a_25 e = .matched ↔ supported check_3bf5821a4a0a_25 e :=
  matched_iff check_3bf5821a4a0a_25 e
example : tests check_3bf5821a4a0a_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十九条（节选）　城建档案管理工作人员，在城建档案管理工作中，玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_0567c9cbefc0_39 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城建档案管理工作人员，在城建档案管理工作中，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0567c9cbefc0_39 (e : Evidence) :
    review check_0567c9cbefc0_39 e = .matched ↔ supported check_0567c9cbefc0_39 e :=
  matched_iff check_0567c9cbefc0_39 e
example : tests check_0567c9cbefc0_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第五十条（节选）　市和区、县（市）城市绿化主管部门和绿地管理单位的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级机关给予行政处分。
履职行为行政处分核对
-/
def check_a1efe5e31b9a_50 : Rule := ⟨"", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "市和区、县（市）城市绿化主管部门和绿地管理单位的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a1efe5e31b9a_50 (e : Evidence) :
    review check_a1efe5e31b9a_50 e = .matched ↔ supported check_a1efe5e31b9a_50 e :=
  matched_iff check_a1efe5e31b9a_50 e
example : tests check_a1efe5e31b9a_50 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第二十一条（节选）　国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的，由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分。
履职行为行政处分核对
-/
def check_6c9e04c59817_21 : Rule := ⟨"", "由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分", some "其所在单位或者上级机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的", []⟩
theorem rule_6c9e04c59817_21 (e : Evidence) :
    review check_6c9e04c59817_21 e = .matched ↔ supported check_6c9e04c59817_21 e :=
  matched_iff check_6c9e04c59817_21 e
example : tests check_6c9e04c59817_21 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第四十七条（节选）　国家工作人员在电梯安全管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_14b30ad9922a_47 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家工作人员在电梯安全管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_14b30ad9922a_47 (e : Evidence) :
    review check_14b30ad9922a_47 e = .matched ↔ supported check_14b30ad9922a_47 e :=
  matched_iff check_14b30ad9922a_47 e
example : tests check_14b30ad9922a_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十七条（节选）　违反本条例规定，科学技术行政等有关部门及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c66ead70a2b7_57 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，科学技术行政等有关部门及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c66ead70a2b7_57 (e : Evidence) :
    review check_c66ead70a2b7_57 e = .matched ↔ supported check_c66ead70a2b7_57 e :=
  matched_iff check_c66ead70a2b7_57 e
example : tests check_c66ead70a2b7_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第三十二条（节选）　防雷工作人员由于玩忽职守，导致重大雷电灾害事故的，由所在单位依法给予行政处分；
履职行为行政处分核对
-/
def check_1a042d6476bf_32 : Rule := ⟨"", "由所在单位依法给予行政处分", some "所在单位", none, .administrative,
    "防雷工作人员由于玩忽职守，导致重大雷电灾害事故的", []⟩
theorem rule_1a042d6476bf_32 (e : Evidence) :
    review check_1a042d6476bf_32 e = .matched ↔ supported check_1a042d6476bf_32 e :=
  matched_iff check_1a042d6476bf_32 e
example : tests check_1a042d6476bf_32 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
