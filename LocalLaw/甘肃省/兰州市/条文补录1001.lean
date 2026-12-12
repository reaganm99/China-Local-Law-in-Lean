import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96a78d067c72_47 : Rule := ⟨"96a78d067c72_47", .criminal, "构成犯罪的"⟩
theorem rule_96a78d067c72_47 (x : Evidence) :
    review check_96a78d067c72_47 x = .criminal ↔ supported check_96a78d067c72_47 x :=
  supported_iff check_96a78d067c72_47 x
example : tests check_96a78d067c72_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96a78d067c72_48 : Rule := ⟨"96a78d067c72_48", .criminal, "构成犯罪的"⟩
theorem rule_96a78d067c72_48 (x : Evidence) :
    review check_96a78d067c72_48 x = .criminal ↔ supported check_96a78d067c72_48 x :=
  supported_iff check_96a78d067c72_48 x
example : tests check_96a78d067c72_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_452a65d7b3fd_33 : Rule := ⟨"452a65d7b3fd_33", .criminal, "构成犯罪的"⟩
theorem rule_452a65d7b3fd_33 (x : Evidence) :
    review check_452a65d7b3fd_33 x = .criminal ↔ supported check_452a65d7b3fd_33 x :=
  supported_iff check_452a65d7b3fd_33 x
example : tests check_452a65d7b3fd_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第五十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e6bc8387b3b0_53 : Rule := ⟨"e6bc8387b3b0_53", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_e6bc8387b3b0_53 (x : Evidence) :
    review check_e6bc8387b3b0_53 x = .follow ↔ supported check_e6bc8387b3b0_53 x :=
  supported_iff check_e6bc8387b3b0_53 x
example : tests check_e6bc8387b3b0_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6bc8387b3b0_54 : Rule := ⟨"e6bc8387b3b0_54", .criminal, "构成犯罪的"⟩
theorem rule_e6bc8387b3b0_54 (x : Evidence) :
    review check_e6bc8387b3b0_54 x = .criminal ↔ supported check_e6bc8387b3b0_54 x :=
  supported_iff check_e6bc8387b3b0_54 x
example : tests check_e6bc8387b3b0_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十六条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c5bd880177c3_16 : Rule := ⟨"c5bd880177c3_16", .criminal, "构成犯罪的"⟩
theorem rule_c5bd880177c3_16 (x : Evidence) :
    review check_c5bd880177c3_16 x = .criminal ↔ supported check_c5bd880177c3_16 x :=
  supported_iff check_c5bd880177c3_16 x
example : tests check_c5bd880177c3_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十八条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c5bd880177c3_18 : Rule := ⟨"c5bd880177c3_18", .criminal, "构成犯罪的"⟩
theorem rule_c5bd880177c3_18 (x : Evidence) :
    review check_c5bd880177c3_18 x = .criminal ↔ supported check_c5bd880177c3_18 x :=
  supported_iff check_c5bd880177c3_18 x
example : tests check_c5bd880177c3_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0910a5af7287_23 : Rule := ⟨"0910a5af7287_23", .criminal, "构成犯罪的"⟩
theorem rule_0910a5af7287_23 (x : Evidence) :
    review check_0910a5af7287_23 x = .criminal ↔ supported check_0910a5af7287_23 x :=
  supported_iff check_0910a5af7287_23 x
example : tests check_0910a5af7287_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0910a5af7287_28 : Rule := ⟨"0910a5af7287_28", .criminal, "构成犯罪的"⟩
theorem rule_0910a5af7287_28 (x : Evidence) :
    review check_0910a5af7287_28 x = .criminal ↔ supported check_0910a5af7287_28 x :=
  supported_iff check_0910a5af7287_28 x
example : tests check_0910a5af7287_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f2baaa8d7e87_50 : Rule := ⟨"f2baaa8d7e87_50", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_f2baaa8d7e87_50 (x : Evidence) :
    review check_f2baaa8d7e87_50 x = .follow ↔ supported check_f2baaa8d7e87_50 x :=
  supported_iff check_f2baaa8d7e87_50 x
example : tests check_f2baaa8d7e87_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2baaa8d7e87_51 : Rule := ⟨"f2baaa8d7e87_51", .criminal, "构成犯罪的"⟩
theorem rule_f2baaa8d7e87_51 (x : Evidence) :
    review check_f2baaa8d7e87_51 x = .criminal ↔ supported check_f2baaa8d7e87_51 x :=
  supported_iff check_f2baaa8d7e87_51 x
example : tests check_f2baaa8d7e87_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0f019f0edb5_67 : Rule := ⟨"e0f019f0edb5_67", .criminal, "构成犯罪的"⟩
theorem rule_e0f019f0edb5_67 (x : Evidence) :
    review check_e0f019f0edb5_67 x = .criminal ↔ supported check_e0f019f0edb5_67 x :=
  supported_iff check_e0f019f0edb5_67 x
example : tests check_e0f019f0edb5_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c7b9dc5af577_42 : Rule := ⟨"c7b9dc5af577_42", .criminal, "构成犯罪的"⟩
theorem rule_c7b9dc5af577_42 (x : Evidence) :
    review check_c7b9dc5af577_42 x = .criminal ↔ supported check_c7b9dc5af577_42 x :=
  supported_iff check_c7b9dc5af577_42 x
example : tests check_c7b9dc5af577_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7b9dc5af577_44 : Rule := ⟨"c7b9dc5af577_44", .criminal, "构成犯罪的"⟩
theorem rule_c7b9dc5af577_44 (x : Evidence) :
    review check_c7b9dc5af577_44 x = .criminal ↔ supported check_c7b9dc5af577_44 x :=
  supported_iff check_c7b9dc5af577_44 x
example : tests check_c7b9dc5af577_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_63e4f5ba690c_78 : Rule := ⟨"63e4f5ba690c_78", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_63e4f5ba690c_78 (x : Evidence) :
    review check_63e4f5ba690c_78 x = .follow ↔ supported check_63e4f5ba690c_78 x :=
  supported_iff check_63e4f5ba690c_78 x
example : tests check_63e4f5ba690c_78 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22902c37acd9_48 : Rule := ⟨"22902c37acd9_48", .criminal, "构成犯罪的"⟩
theorem rule_22902c37acd9_48 (x : Evidence) :
    review check_22902c37acd9_48 x = .criminal ↔ supported check_22902c37acd9_48 x :=
  supported_iff check_22902c37acd9_48 x
example : tests check_22902c37acd9_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea376b4fdee0_24 : Rule := ⟨"ea376b4fdee0_24", .criminal, "构成犯罪的"⟩
theorem rule_ea376b4fdee0_24 (x : Evidence) :
    review check_ea376b4fdee0_24 x = .criminal ↔ supported check_ea376b4fdee0_24 x :=
  supported_iff check_ea376b4fdee0_24 x
example : tests check_ea376b4fdee0_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8329ec8dcfcf_72 : Rule := ⟨"8329ec8dcfcf_72", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8329ec8dcfcf_72 (x : Evidence) :
    review check_8329ec8dcfcf_72 x = .follow ↔ supported check_8329ec8dcfcf_72 x :=
  supported_iff check_8329ec8dcfcf_72 x
example : tests check_8329ec8dcfcf_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8329ec8dcfcf_73 : Rule := ⟨"8329ec8dcfcf_73", .criminal, "构成犯罪的"⟩
theorem rule_8329ec8dcfcf_73 (x : Evidence) :
    review check_8329ec8dcfcf_73 x = .criminal ↔ supported check_8329ec8dcfcf_73 x :=
  supported_iff check_8329ec8dcfcf_73 x
example : tests check_8329ec8dcfcf_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fa8fa7fea79_40 : Rule := ⟨"1fa8fa7fea79_40", .criminal, "构成犯罪的"⟩
theorem rule_1fa8fa7fea79_40 (x : Evidence) :
    review check_1fa8fa7fea79_40 x = .criminal ↔ supported check_1fa8fa7fea79_40 x :=
  supported_iff check_1fa8fa7fea79_40 x
example : tests check_1fa8fa7fea79_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fa8fa7fea79_41 : Rule := ⟨"1fa8fa7fea79_41", .criminal, "构成犯罪的"⟩
theorem rule_1fa8fa7fea79_41 (x : Evidence) :
    review check_1fa8fa7fea79_41 x = .criminal ↔ supported check_1fa8fa7fea79_41 x :=
  supported_iff check_1fa8fa7fea79_41 x
example : tests check_1fa8fa7fea79_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第二十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_56c3efcd5cb8_22 : Rule := ⟨"56c3efcd5cb8_22", .criminal, "构成犯罪的"⟩
theorem rule_56c3efcd5cb8_22 (x : Evidence) :
    review check_56c3efcd5cb8_22 x = .criminal ↔ supported check_56c3efcd5cb8_22 x :=
  supported_iff check_56c3efcd5cb8_22 x
example : tests check_56c3efcd5cb8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50618bb65177_67 : Rule := ⟨"50618bb65177_67", .criminal, "构成犯罪的"⟩
theorem rule_50618bb65177_67 (x : Evidence) :
    review check_50618bb65177_67 x = .criminal ↔ supported check_50618bb65177_67 x :=
  supported_iff check_50618bb65177_67 x
example : tests check_50618bb65177_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5f79c8eeb78_62 : Rule := ⟨"b5f79c8eeb78_62", .criminal, "构成犯罪的"⟩
theorem rule_b5f79c8eeb78_62 (x : Evidence) :
    review check_b5f79c8eeb78_62 x = .criminal ↔ supported check_b5f79c8eeb78_62 x :=
  supported_iff check_b5f79c8eeb78_62 x
example : tests check_b5f79c8eeb78_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d08586e9de8_51 : Rule := ⟨"2d08586e9de8_51", .criminal, "构成犯罪的"⟩
theorem rule_2d08586e9de8_51 (x : Evidence) :
    review check_2d08586e9de8_51 x = .criminal ↔ supported check_2d08586e9de8_51 x :=
  supported_iff check_2d08586e9de8_51 x
example : tests check_2d08586e9de8_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24ab4220355f_54 : Rule := ⟨"24ab4220355f_54", .criminal, "构成犯罪的"⟩
theorem rule_24ab4220355f_54 (x : Evidence) :
    review check_24ab4220355f_54 x = .criminal ↔ supported check_24ab4220355f_54 x :=
  supported_iff check_24ab4220355f_54 x
example : tests check_24ab4220355f_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第四十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_903d833d992e_41 : Rule := ⟨"903d833d992e_41", .judicial, "构成犯罪的"⟩
theorem rule_903d833d992e_41 (x : Evidence) :
    review check_903d833d992e_41 x = .judicial ↔ supported check_903d833d992e_41 x :=
  supported_iff check_903d833d992e_41 x
example : tests check_903d833d992e_41 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb1297de6897_33 : Rule := ⟨"cb1297de6897_33", .criminal, "构成犯罪的"⟩
theorem rule_cb1297de6897_33 (x : Evidence) :
    review check_cb1297de6897_33 x = .criminal ↔ supported check_cb1297de6897_33 x :=
  supported_iff check_cb1297de6897_33 x
example : tests check_cb1297de6897_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1bbf353f357e_27 : Rule := ⟨"1bbf353f357e_27", .criminal, "构成犯罪的"⟩
theorem rule_1bbf353f357e_27 (x : Evidence) :
    review check_1bbf353f357e_27 x = .criminal ↔ supported check_1bbf353f357e_27 x :=
  supported_iff check_1bbf353f357e_27 x
example : tests check_1bbf353f357e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1bbf353f357e_28 : Rule := ⟨"1bbf353f357e_28", .criminal, "构成犯罪的"⟩
theorem rule_1bbf353f357e_28 (x : Evidence) :
    review check_1bbf353f357e_28 x = .criminal ↔ supported check_1bbf353f357e_28 x :=
  supported_iff check_1bbf353f357e_28 x
example : tests check_1bbf353f357e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_dd3e8bf2a08b_48 : Rule := ⟨"dd3e8bf2a08b_48", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_dd3e8bf2a08b_48 (x : Evidence) :
    review check_dd3e8bf2a08b_48 x = .follow ↔ supported check_dd3e8bf2a08b_48 x :=
  supported_iff check_dd3e8bf2a08b_48 x
example : tests check_dd3e8bf2a08b_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd3e8bf2a08b_50 : Rule := ⟨"dd3e8bf2a08b_50", .criminal, "构成犯罪的"⟩
theorem rule_dd3e8bf2a08b_50 (x : Evidence) :
    review check_dd3e8bf2a08b_50 x = .criminal ↔ supported check_dd3e8bf2a08b_50 x :=
  supported_iff check_dd3e8bf2a08b_50 x
example : tests check_dd3e8bf2a08b_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f772148ff8c2_38 : Rule := ⟨"f772148ff8c2_38", .criminal, "构成犯罪的"⟩
theorem rule_f772148ff8c2_38 (x : Evidence) :
    review check_f772148ff8c2_38 x = .criminal ↔ supported check_f772148ff8c2_38 x :=
  supported_iff check_f772148ff8c2_38 x
example : tests check_f772148ff8c2_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第三十七条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ce5c991bd739_37 : Rule := ⟨"ce5c991bd739_37", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_ce5c991bd739_37 (x : Evidence) :
    review check_ce5c991bd739_37 x = .follow ↔ supported check_ce5c991bd739_37 x :=
  supported_iff check_ce5c991bd739_37 x
example : tests check_ce5c991bd739_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8633607682b5_47 : Rule := ⟨"8633607682b5_47", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8633607682b5_47 (x : Evidence) :
    review check_8633607682b5_47 x = .follow ↔ supported check_8633607682b5_47 x :=
  supported_iff check_8633607682b5_47 x
example : tests check_8633607682b5_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8633607682b5_48 : Rule := ⟨"8633607682b5_48", .criminal, "构成犯罪的"⟩
theorem rule_8633607682b5_48 (x : Evidence) :
    review check_8633607682b5_48 x = .criminal ↔ supported check_8633607682b5_48 x :=
  supported_iff check_8633607682b5_48 x
example : tests check_8633607682b5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1688784fbd3c_73 : Rule := ⟨"1688784fbd3c_73", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1688784fbd3c_73 (x : Evidence) :
    review check_1688784fbd3c_73 x = .follow ↔ supported check_1688784fbd3c_73 x :=
  supported_iff check_1688784fbd3c_73 x
example : tests check_1688784fbd3c_73 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1688784fbd3c_80 : Rule := ⟨"1688784fbd3c_80", .criminal, "构成犯罪的"⟩
theorem rule_1688784fbd3c_80 (x : Evidence) :
    review check_1688784fbd3c_80 x = .criminal ↔ supported check_1688784fbd3c_80 x :=
  supported_iff check_1688784fbd3c_80 x
example : tests check_1688784fbd3c_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e245bdd920b_48 : Rule := ⟨"7e245bdd920b_48", .criminal, "构成犯罪的"⟩
theorem rule_7e245bdd920b_48 (x : Evidence) :
    review check_7e245bdd920b_48 x = .criminal ↔ supported check_7e245bdd920b_48 x :=
  supported_iff check_7e245bdd920b_48 x
example : tests check_7e245bdd920b_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e245bdd920b_53 : Rule := ⟨"7e245bdd920b_53", .criminal, "构成犯罪的"⟩
theorem rule_7e245bdd920b_53 (x : Evidence) :
    review check_7e245bdd920b_53 x = .criminal ↔ supported check_7e245bdd920b_53 x :=
  supported_iff check_7e245bdd920b_53 x
example : tests check_7e245bdd920b_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f5ac9f18c67_28 : Rule := ⟨"4f5ac9f18c67_28", .criminal, "构成犯罪的"⟩
theorem rule_4f5ac9f18c67_28 (x : Evidence) :
    review check_4f5ac9f18c67_28 x = .criminal ↔ supported check_4f5ac9f18c67_28 x :=
  supported_iff check_4f5ac9f18c67_28 x
example : tests check_4f5ac9f18c67_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2472ad7ec116_57 : Rule := ⟨"2472ad7ec116_57", .criminal, "构成犯罪的"⟩
theorem rule_2472ad7ec116_57 (x : Evidence) :
    review check_2472ad7ec116_57 x = .criminal ↔ supported check_2472ad7ec116_57 x :=
  supported_iff check_2472ad7ec116_57 x
example : tests check_2472ad7ec116_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第六十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2472ad7ec116_65 : Rule := ⟨"2472ad7ec116_65", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2472ad7ec116_65 (x : Evidence) :
    review check_2472ad7ec116_65 x = .follow ↔ supported check_2472ad7ec116_65 x :=
  supported_iff check_2472ad7ec116_65 x
example : tests check_2472ad7ec116_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e6dd975685d_12 : Rule := ⟨"8e6dd975685d_12", .criminal, "构成犯罪的"⟩
theorem rule_8e6dd975685d_12 (x : Evidence) :
    review check_8e6dd975685d_12 x = .criminal ↔ supported check_8e6dd975685d_12 x :=
  supported_iff check_8e6dd975685d_12 x
example : tests check_8e6dd975685d_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5b7f3e671d2_53 : Rule := ⟨"e5b7f3e671d2_53", .criminal, "构成犯罪的"⟩
theorem rule_e5b7f3e671d2_53 (x : Evidence) :
    review check_e5b7f3e671d2_53 x = .criminal ↔ supported check_e5b7f3e671d2_53 x :=
  supported_iff check_e5b7f3e671d2_53 x
example : tests check_e5b7f3e671d2_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02bf2fd9aeaf_51 : Rule := ⟨"02bf2fd9aeaf_51", .criminal, "构成犯罪的"⟩
theorem rule_02bf2fd9aeaf_51 (x : Evidence) :
    review check_02bf2fd9aeaf_51 x = .criminal ↔ supported check_02bf2fd9aeaf_51 x :=
  supported_iff check_02bf2fd9aeaf_51 x
example : tests check_02bf2fd9aeaf_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_738d7c8bed5c_44 : Rule := ⟨"738d7c8bed5c_44", .criminal, "构成犯罪的"⟩
theorem rule_738d7c8bed5c_44 (x : Evidence) :
    review check_738d7c8bed5c_44 x = .criminal ↔ supported check_738d7c8bed5c_44 x :=
  supported_iff check_738d7c8bed5c_44 x
example : tests check_738d7c8bed5c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b0d80e4bd7f5_27 : Rule := ⟨"b0d80e4bd7f5_27", .judicial, "构成犯罪的"⟩
theorem rule_b0d80e4bd7f5_27 (x : Evidence) :
    review check_b0d80e4bd7f5_27 x = .judicial ↔ supported check_b0d80e4bd7f5_27 x :=
  supported_iff check_b0d80e4bd7f5_27 x
example : tests check_b0d80e4bd7f5_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f0b676b9184_24 : Rule := ⟨"0f0b676b9184_24", .criminal, "构成犯罪的"⟩
theorem rule_0f0b676b9184_24 (x : Evidence) :
    review check_0f0b676b9184_24 x = .criminal ↔ supported check_0f0b676b9184_24 x :=
  supported_iff check_0f0b676b9184_24 x
example : tests check_0f0b676b9184_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
