import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六十一条（节选）　交通运输主管部门、公路管理机构的工作人员玩忽职守、徇私舞弊、滥用职权的，依法给予处分。
履职行为处分核对
-/
def check_fe13ece2359a_61 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "交通运输主管部门、公路管理机构的工作人员玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_fe13ece2359a_61 (e : Evidence) :
    review check_fe13ece2359a_61 e = .matched ↔ supported check_fe13ece2359a_61 e :=
  matched_iff check_fe13ece2359a_61 e
example : tests check_fe13ece2359a_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第二十六条（节选）　监督检查部门的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊或者泄露调查过程中知悉的商业秘密、个人隐私或者个人信息的，依法给予处分。
履职行为处分核对
-/
def check_023d3308a771_26 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "监督检查部门的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊或者泄露调查过程中知悉的商业秘密、个人隐私或者个人信息的", []⟩
theorem rule_023d3308a771_26 (e : Evidence) :
    review check_023d3308a771_26 e = .matched ↔ supported check_023d3308a771_26 e :=
  matched_iff check_023d3308a771_26 e
example : tests check_023d3308a771_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十六条（节选）　有关行政主管部门及其工作人员，在古茶树保护工作中玩忽职守、滥用职权、徇私舞弊，或者不履行保护古茶树职责，致使古茶树受到损害的，由其上级行政主管部门或者监察机关对直接负责的主管人员和其他直接责任人依法给予行政处分。
履职行为行政处分核对
-/
def check_6ef9cc845d8f_26 : Rule := ⟨"", "由其上级行政主管部门或者监察机关对直接负责的主管人员和其他直接责任人依法给予行政处分", some "其上级行政主管部门或者监察机关", some "直接负责的主管人员和其他直接责任人", .administrative,
    "有关行政主管部门及其工作人员，在古茶树保护工作中玩忽职守、滥用职权、徇私舞弊，或者不履行保护古茶树职责，致使古茶树受到损害的", []⟩
theorem rule_6ef9cc845d8f_26 (e : Evidence) :
    review check_6ef9cc845d8f_26 e = .matched ↔ supported check_6ef9cc845d8f_26 e :=
  matched_iff check_6ef9cc845d8f_26 e
example : tests check_6ef9cc845d8f_26 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十六条（节选）　县级以上人民政府语言文字工作部门或者其他有关部门及其工作人员，违反本条例规定的，依法给予行政处分。
履职行为行政处分核对
-/
def check_16e2b46b2076_16 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "县级以上人民政府语言文字工作部门或者其他有关部门及其工作人员，违反本条例规定的", []⟩
theorem rule_16e2b46b2076_16 (e : Evidence) :
    review check_16e2b46b2076_16 e = .matched ↔ supported check_16e2b46b2076_16 e :=
  matched_iff check_16e2b46b2076_16 e
example : tests check_16e2b46b2076_16 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第三十六条（节选）　行政机关、国有林场管理机构及其他部门工作人员有下列行为之一的，依法给予行政处分：（一）擅自划拨或者非法流转国有林场的森林、林木、林地的;（二）擅自变更、撤销国有林场的;（三）擅自调整国有林场发展规划的;（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_d2f6205bd09d_36 : Rule := ⟨"行政机关、国有林场管理机构及其他部门工作人员", "依法给予行政处分", none, none, .administrative,
    "擅自划拨或者非法流转国有林场的森林、林木、林地的", ["擅自变更、撤销国有林场的", "擅自调整国有林场发展规划的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_d2f6205bd09d_36 (e : Evidence) :
    review check_d2f6205bd09d_36 e = .matched ↔ supported check_d2f6205bd09d_36 e :=
  matched_iff check_d2f6205bd09d_36 e
example : tests check_d2f6205bd09d_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第三十一条（节选）　基本农田管理工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分。
履职行为行政处分核对
-/
def check_a5f4787c5811_31 : Rule := ⟨"", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "基本农田管理工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a5f4787c5811_31 (e : Evidence) :
    review check_a5f4787c5811_31 e = .matched ↔ supported check_a5f4787c5811_31 e :=
  matched_iff check_a5f4787c5811_31 e
example : tests check_a5f4787c5811_31 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第三十七条（节选）　广播电视工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予处分。
履职行为处分核对
-/
def check_375899f30040_37 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "广播电视工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_375899f30040_37 (e : Evidence) :
    review check_375899f30040_37 e = .matched ↔ supported check_375899f30040_37 e :=
  matched_iff check_375899f30040_37 e
example : tests check_375899f30040_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十五条（节选）　国家机关及其工作人员在未成年人保护工作中玩忽职守、滥用职权、徇私舞弊的，由上级机关、主管部门、任免机关、单位或者监察机关对直接负责的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_89d8fa268aac_85 : Rule := ⟨"", "由上级机关、主管部门、任免机关、单位或者监察机关对直接负责的主管人员和直接责任人员依法给予处分", some "上级机关、主管部门、任免机关、单位或者监察机关", some "直接负责的主管人员和直接责任人员", .discipline,
    "国家机关及其工作人员在未成年人保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_89d8fa268aac_85 (e : Evidence) :
    review check_89d8fa268aac_85 e = .matched ↔ supported check_89d8fa268aac_85 e :=
  matched_iff check_89d8fa268aac_85 e
example : tests check_89d8fa268aac_85 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十八条（节选）　卫生健康主管部门和有关部门的工作人员不履行职责或者滥用职权、玩忽职守、徇私舞弊的，由其主管部门或者监察机关依法给予行政处分。
履职行为行政处分核对
-/
def check_2cdefc8ea881_28 : Rule := ⟨"", "由其主管部门或者监察机关依法给予行政处分", some "其主管部门或者监察机关", none, .administrative,
    "卫生健康主管部门和有关部门的工作人员不履行职责或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2cdefc8ea881_28 (e : Evidence) :
    review check_2cdefc8ea881_28 e = .matched ↔ supported check_2cdefc8ea881_28 e :=
  matched_iff check_2cdefc8ea881_28 e
example : tests check_2cdefc8ea881_28 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十八条（节选）　科协的工作人员滥用职权、玩忽职守、徇私舞弊的，对主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bd5939e331e1_28 : Rule := ⟨"", "对主管人员和直接责任人员依法给予处分", none, some "主管人员和直接责任人员", .discipline,
    "科协的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_bd5939e331e1_28 (e : Evidence) :
    review check_bd5939e331e1_28 e = .matched ↔ supported check_bd5939e331e1_28 e :=
  matched_iff check_bd5939e331e1_28 e
example : tests check_bd5939e331e1_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十六条（节选）　违反本条例规定，国家机关及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_48c96caf5639_46 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，国家机关及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_48c96caf5639_46 (e : Evidence) :
    review check_48c96caf5639_46 e = .matched ↔ supported check_48c96caf5639_46 e :=
  matched_iff check_48c96caf5639_46 e
example : tests check_48c96caf5639_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第四十三条（节选）　国家机关及其工作人员未履行赤水河流域酱香型白酒生产环境保护职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_8d2333d41077_43 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员未履行赤水河流域酱香型白酒生产环境保护职责的", []⟩
theorem rule_8d2333d41077_43 (e : Evidence) :
    review check_8d2333d41077_43 e = .matched ↔ supported check_8d2333d41077_43 e :=
  matched_iff check_8d2333d41077_43 e
example : tests check_8d2333d41077_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
