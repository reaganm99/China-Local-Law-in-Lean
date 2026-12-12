import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b07c18552faf_30 : Rule := ⟨"b07c18552faf_30", .criminal, "构成犯罪的"⟩
theorem rule_b07c18552faf_30 (x : Evidence) :
    review check_b07c18552faf_30 x = .criminal ↔ supported check_b07c18552faf_30 x :=
  supported_iff check_b07c18552faf_30 x
example : tests check_b07c18552faf_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b07c18552faf_31 : Rule := ⟨"b07c18552faf_31", .criminal, "构成犯罪的"⟩
theorem rule_b07c18552faf_31 (x : Evidence) :
    review check_b07c18552faf_31 x = .criminal ↔ supported check_b07c18552faf_31 x :=
  supported_iff check_b07c18552faf_31 x
example : tests check_b07c18552faf_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9723e4b8a9b8_21 : Rule := ⟨"9723e4b8a9b8_21", .criminal, "构成犯罪的"⟩
theorem rule_9723e4b8a9b8_21 (x : Evidence) :
    review check_9723e4b8a9b8_21 x = .criminal ↔ supported check_9723e4b8a9b8_21 x :=
  supported_iff check_9723e4b8a9b8_21 x
example : tests check_9723e4b8a9b8_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3f2aa6336533_28 : Rule := ⟨"3f2aa6336533_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3f2aa6336533_28 (x : Evidence) :
    review check_3f2aa6336533_28 x = .follow ↔ supported check_3f2aa6336533_28 x :=
  supported_iff check_3f2aa6336533_28 x
example : tests check_3f2aa6336533_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d3b17c1168b_52 : Rule := ⟨"1d3b17c1168b_52", .criminal, "构成犯罪的"⟩
theorem rule_1d3b17c1168b_52 (x : Evidence) :
    review check_1d3b17c1168b_52 x = .criminal ↔ supported check_1d3b17c1168b_52 x :=
  supported_iff check_1d3b17c1168b_52 x
example : tests check_1d3b17c1168b_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d68ae3c5c176_19 : Rule := ⟨"d68ae3c5c176_19", .criminal, "构成犯罪的"⟩
theorem rule_d68ae3c5c176_19 (x : Evidence) :
    review check_d68ae3c5c176_19 x = .criminal ↔ supported check_d68ae3c5c176_19 x :=
  supported_iff check_d68ae3c5c176_19 x
example : tests check_d68ae3c5c176_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d68ae3c5c176_20 : Rule := ⟨"d68ae3c5c176_20", .criminal, "构成犯罪的"⟩
theorem rule_d68ae3c5c176_20 (x : Evidence) :
    review check_d68ae3c5c176_20 x = .criminal ↔ supported check_d68ae3c5c176_20 x :=
  supported_iff check_d68ae3c5c176_20 x
example : tests check_d68ae3c5c176_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d905177eea96_51 : Rule := ⟨"d905177eea96_51", .criminal, "构成犯罪的"⟩
theorem rule_d905177eea96_51 (x : Evidence) :
    review check_d905177eea96_51 x = .criminal ↔ supported check_d905177eea96_51 x :=
  supported_iff check_d905177eea96_51 x
example : tests check_d905177eea96_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5d0d0730aab_25 : Rule := ⟨"d5d0d0730aab_25", .criminal, "构成犯罪的"⟩
theorem rule_d5d0d0730aab_25 (x : Evidence) :
    review check_d5d0d0730aab_25 x = .criminal ↔ supported check_d5d0d0730aab_25 x :=
  supported_iff check_d5d0d0730aab_25 x
example : tests check_d5d0d0730aab_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_010ccf4d1ae8_51 : Rule := ⟨"010ccf4d1ae8_51", .criminal, "构成犯罪的"⟩
theorem rule_010ccf4d1ae8_51 (x : Evidence) :
    review check_010ccf4d1ae8_51 x = .criminal ↔ supported check_010ccf4d1ae8_51 x :=
  supported_iff check_010ccf4d1ae8_51 x
example : tests check_010ccf4d1ae8_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_010ccf4d1ae8_53 : Rule := ⟨"010ccf4d1ae8_53", .criminal, "构成犯罪的"⟩
theorem rule_010ccf4d1ae8_53 (x : Evidence) :
    review check_010ccf4d1ae8_53 x = .criminal ↔ supported check_010ccf4d1ae8_53 x :=
  supported_iff check_010ccf4d1ae8_53 x
example : tests check_010ccf4d1ae8_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96d06283357f_29 : Rule := ⟨"96d06283357f_29", .criminal, "构成犯罪的"⟩
theorem rule_96d06283357f_29 (x : Evidence) :
    review check_96d06283357f_29 x = .criminal ↔ supported check_96d06283357f_29 x :=
  supported_iff check_96d06283357f_29 x
example : tests check_96d06283357f_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_936d43f730bf_44 : Rule := ⟨"936d43f730bf_44", .criminal, "构成犯罪的"⟩
theorem rule_936d43f730bf_44 (x : Evidence) :
    review check_936d43f730bf_44 x = .criminal ↔ supported check_936d43f730bf_44 x :=
  supported_iff check_936d43f730bf_44 x
example : tests check_936d43f730bf_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_34afc8529bbb_2 : Rule := ⟨"34afc8529bbb_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_34afc8529bbb_2 (x : Evidence) :
    review check_34afc8529bbb_2 x = .follow ↔ supported check_34afc8529bbb_2 x :=
  supported_iff check_34afc8529bbb_2 x
example : tests check_34afc8529bbb_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d35091af297d_2 : Rule := ⟨"d35091af297d_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_d35091af297d_2 (x : Evidence) :
    review check_d35091af297d_2 x = .follow ↔ supported check_d35091af297d_2 x :=
  supported_iff check_d35091af297d_2 x
example : tests check_d35091af297d_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d35091af297d_27 : Rule := ⟨"d35091af297d_27", .criminal, "构成犯罪的"⟩
theorem rule_d35091af297d_27 (x : Evidence) :
    review check_d35091af297d_27 x = .criminal ↔ supported check_d35091af297d_27 x :=
  supported_iff check_d35091af297d_27 x
example : tests check_d35091af297d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d35091af297d_28 : Rule := ⟨"d35091af297d_28", .criminal, "构成犯罪的"⟩
theorem rule_d35091af297d_28 (x : Evidence) :
    review check_d35091af297d_28 x = .criminal ↔ supported check_d35091af297d_28 x :=
  supported_iff check_d35091af297d_28 x
example : tests check_d35091af297d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_6e79316bbad8_34 : Rule := ⟨"6e79316bbad8_34", .criminal, "构成犯罪的"⟩
theorem rule_6e79316bbad8_34 (x : Evidence) :
    review check_6e79316bbad8_34 x = .criminal ↔ supported check_6e79316bbad8_34 x :=
  supported_iff check_6e79316bbad8_34 x
example : tests check_6e79316bbad8_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3da03c6a3dc5_25 : Rule := ⟨"3da03c6a3dc5_25", .criminal, "构成犯罪的"⟩
theorem rule_3da03c6a3dc5_25 (x : Evidence) :
    review check_3da03c6a3dc5_25 x = .criminal ↔ supported check_3da03c6a3dc5_25 x :=
  supported_iff check_3da03c6a3dc5_25 x
example : tests check_3da03c6a3dc5_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3da03c6a3dc5_27 : Rule := ⟨"3da03c6a3dc5_27", .criminal, "构成犯罪的"⟩
theorem rule_3da03c6a3dc5_27 (x : Evidence) :
    review check_3da03c6a3dc5_27 x = .criminal ↔ supported check_3da03c6a3dc5_27 x :=
  supported_iff check_3da03c6a3dc5_27 x
example : tests check_3da03c6a3dc5_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad31adc68c0c_16 : Rule := ⟨"ad31adc68c0c_16", .criminal, "构成犯罪的"⟩
theorem rule_ad31adc68c0c_16 (x : Evidence) :
    review check_ad31adc68c0c_16 x = .criminal ↔ supported check_ad31adc68c0c_16 x :=
  supported_iff check_ad31adc68c0c_16 x
example : tests check_ad31adc68c0c_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad31adc68c0c_17 : Rule := ⟨"ad31adc68c0c_17", .criminal, "构成犯罪的"⟩
theorem rule_ad31adc68c0c_17 (x : Evidence) :
    review check_ad31adc68c0c_17 x = .criminal ↔ supported check_ad31adc68c0c_17 x :=
  supported_iff check_ad31adc68c0c_17 x
example : tests check_ad31adc68c0c_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
