import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六十五条（节选）　违反本条例规定，有关部门及其工作人员，在人才发展工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_fd0676113048_65 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，有关部门及其工作人员，在人才发展工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_fd0676113048_65 (e : Evidence) :
    review check_fd0676113048_65 e = .matched ↔ supported check_fd0676113048_65 e :=
  matched_iff check_fd0676113048_65 e
example : tests check_fd0676113048_65 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第二十八条（节选）　市水行政主管部门和伊通河管理机构的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_e9fe6c53d35b_28 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "市水行政主管部门和伊通河管理机构的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e9fe6c53d35b_28 (e : Evidence) :
    review check_e9fe6c53d35b_28 e = .matched ↔ supported check_e9fe6c53d35b_28 e :=
  matched_iff check_e9fe6c53d35b_28 e
example : tests check_e9fe6c53d35b_28 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第四十二条（节选）　负有养犬管理职责的部门及其工作人员有下列行为之一的，由监察机关或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的；（二）接到投诉、举报，不依法处理或者相互推诿的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_f608e370159b_42 : Rule := ⟨"负有养犬管理职责的部门及其工作人员", "由监察机关或者上级主管部门依法给予处分", some "监察机关或者上级主管部门", none, .discipline,
    "对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的", ["接到投诉、举报，不依法处理或者相互推诿的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_f608e370159b_42 (e : Evidence) :
    review check_f608e370159b_42 e = .matched ↔ supported check_f608e370159b_42 e :=
  matched_iff check_f608e370159b_42 e
example : tests check_f608e370159b_42 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第三十二条（节选）　水行政主管部门以及相关部门的工作人员在农村供水工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_6c3174938729_32 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "水行政主管部门以及相关部门的工作人员在农村供水工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6c3174938729_32 (e : Evidence) :
    review check_6c3174938729_32 e = .matched ↔ supported check_6c3174938729_32 e :=
  matched_iff check_6c3174938729_32 e
example : tests check_6c3174938729_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第五十条（节选）　违反本条例规定，市、县（市）区人民政府及其有关部门、乡（镇）人民政府的工作人员在历史文化名城保护和管理工作中，滥用职权、玩忽职守、徇私舞弊或者有其他不依法履行职责行为的，依法给予处分。
履职行为处分核对
-/
def check_f7ea3c4dc2b8_50 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，市、县（市）区人民政府及其有关部门、乡（镇）人民政府的工作人员在历史文化名城保护和管理工作中，滥用职权、玩忽职守、徇私舞弊或者有其他不依法履行职责行为的", []⟩
theorem rule_f7ea3c4dc2b8_50 (e : Evidence) :
    review check_f7ea3c4dc2b8_50 e = .matched ↔ supported check_f7ea3c4dc2b8_50 e :=
  matched_iff check_f7ea3c4dc2b8_50 e
example : tests check_f7ea3c4dc2b8_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第十六条（节选）　负责地震安全性评价监督管理工作的部门以及其他有关部门及其工作人员，违反本条例规定，不依法履行职责的，由所在单位或者上级机关、监察机关依法给予处分。
履职行为处分核对
-/
def check_2a6b89065aaa_16 : Rule := ⟨"", "由所在单位或者上级机关、监察机关依法给予处分", some "所在单位或者上级机关、监察机关", none, .discipline,
    "负责地震安全性评价监督管理工作的部门以及其他有关部门及其工作人员，违反本条例规定，不依法履行职责的", []⟩
theorem rule_2a6b89065aaa_16 (e : Evidence) :
    review check_2a6b89065aaa_16 e = .matched ↔ supported check_2a6b89065aaa_16 e :=
  matched_iff check_2a6b89065aaa_16 e
example : tests check_2a6b89065aaa_16 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第四十七条（节选）　市、县（市）、双阳区、九台区人民政府及其交通运输主管部门、其他有关部门的工作人员在城市公共汽电车客运管理工作中，滥用职权、徇私舞弊、玩忽职守或者有其他不依法履行职责行为的，依法给予处分。
履职行为处分核对
-/
def check_73c706626289_47 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县（市）、双阳区、九台区人民政府及其交通运输主管部门、其他有关部门的工作人员在城市公共汽电车客运管理工作中，滥用职权、徇私舞弊、玩忽职守或者有其他不依法履行职责行为的", []⟩
theorem rule_73c706626289_47 (e : Evidence) :
    review check_73c706626289_47 e = .matched ↔ supported check_73c706626289_47 e :=
  matched_iff check_73c706626289_47 e
example : tests check_73c706626289_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第四十八条（节选）　有关部门工作人员在房地产交易管理工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_264a0976f5e9_48 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关部门工作人员在房地产交易管理工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_264a0976f5e9_48 (e : Evidence) :
    review check_264a0976f5e9_48 e = .matched ↔ supported check_264a0976f5e9_48 e :=
  matched_iff check_264a0976f5e9_48 e
example : tests check_264a0976f5e9_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第八十一条（节选）　房屋登记机构工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自涂改、毁损、伪造房屋登记簿；（二）对不符合登记条件的登记申请予以登记，或者对符合登记条件的登记申请不予登记；（三）玩忽职守、滥用职权、徇私舞弊。
列举行为处分核对
-/
def check_d00e61dcbfa1_81 : Rule := ⟨"房屋登记机构工作人员", "依法给予处分", none, none, .discipline,
    "擅自涂改、毁损、伪造房屋登记簿", ["对不符合登记条件的登记申请予以登记，或者对符合登记条件的登记申请不予登记", "玩忽职守、滥用职权、徇私舞弊"]⟩
theorem rule_d00e61dcbfa1_81 (e : Evidence) :
    review check_d00e61dcbfa1_81 e = .matched ↔ supported check_d00e61dcbfa1_81 e :=
  matched_iff check_d00e61dcbfa1_81 e
example : tests check_d00e61dcbfa1_81 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第四十七条（节选）　违反本条例规定，卫生健康主管部门、有关部门的工作人员在社会急救医疗管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_ce4d30c74586_47 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，卫生健康主管部门、有关部门的工作人员在社会急救医疗管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ce4d30c74586_47 (e : Evidence) :
    review check_ce4d30c74586_47 e = .matched ↔ supported check_ce4d30c74586_47 e :=
  matched_iff check_ce4d30c74586_47 e
example : tests check_ce4d30c74586_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第二十一条（节选）　参与社会科学优秀成果奖评审的成员及有关工作人员，在评审工作中弄虚作假、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_bc76fff56a18_21 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "参与社会科学优秀成果奖评审的成员及有关工作人员，在评审工作中弄虚作假、徇私舞弊的", []⟩
theorem rule_bc76fff56a18_21 (e : Evidence) :
    review check_bc76fff56a18_21 e = .matched ↔ supported check_bc76fff56a18_21 e :=
  matched_iff check_bc76fff56a18_21 e
example : tests check_bc76fff56a18_21 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十九条（节选）　违反本条例规定，科技主管部门、其他有关部门及其工作人员，以及其他依法履行公职的人员在科技创新管理活动中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_61cff7ee9619_79 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，科技主管部门、其他有关部门及其工作人员，以及其他依法履行公职的人员在科技创新管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_61cff7ee9619_79 (e : Evidence) :
    review check_61cff7ee9619_79 e = .matched ↔ supported check_61cff7ee9619_79 e :=
  matched_iff check_61cff7ee9619_79 e
example : tests check_61cff7ee9619_79 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第四十一条（节选）　卫生计生部门及其他有关部门的工作人员在精神卫生工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者相关部门依法给予处分;
履职行为处分核对
-/
def check_8107e6000256_41 : Rule := ⟨"", "由其所在单位或者相关部门依法给予处分", some "其所在单位或者相关部门", none, .discipline,
    "卫生计生部门及其他有关部门的工作人员在精神卫生工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_8107e6000256_41 (e : Evidence) :
    review check_8107e6000256_41 e = .matched ↔ supported check_8107e6000256_41 e :=
  matched_iff check_8107e6000256_41 e
example : tests check_8107e6000256_41 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
