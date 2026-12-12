import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d45f46b5e009_33 : Rule := ⟨"d45f46b5e009_33", .criminal, "构成犯罪的"⟩
theorem rule_d45f46b5e009_33 (x : Evidence) :
    review check_d45f46b5e009_33 x = .criminal ↔ supported check_d45f46b5e009_33 x :=
  supported_iff check_d45f46b5e009_33 x
example : tests check_d45f46b5e009_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b76a7efce8a9_29 : Rule := ⟨"b76a7efce8a9_29", .criminal, "构成犯罪的"⟩
theorem rule_b76a7efce8a9_29 (x : Evidence) :
    review check_b76a7efce8a9_29 x = .criminal ↔ supported check_b76a7efce8a9_29 x :=
  supported_iff check_b76a7efce8a9_29 x
example : tests check_b76a7efce8a9_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_445459cded0a_40 : Rule := ⟨"445459cded0a_40", .criminal, "构成犯罪的"⟩
theorem rule_445459cded0a_40 (x : Evidence) :
    review check_445459cded0a_40 x = .criminal ↔ supported check_445459cded0a_40 x :=
  supported_iff check_445459cded0a_40 x
example : tests check_445459cded0a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa6199ec458d_43 : Rule := ⟨"aa6199ec458d_43", .criminal, "构成犯罪的"⟩
theorem rule_aa6199ec458d_43 (x : Evidence) :
    review check_aa6199ec458d_43 x = .criminal ↔ supported check_aa6199ec458d_43 x :=
  supported_iff check_aa6199ec458d_43 x
example : tests check_aa6199ec458d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f28d338bd12_60 : Rule := ⟨"9f28d338bd12_60", .criminal, "构成犯罪的"⟩
theorem rule_9f28d338bd12_60 (x : Evidence) :
    review check_9f28d338bd12_60 x = .criminal ↔ supported check_9f28d338bd12_60 x :=
  supported_iff check_9f28d338bd12_60 x
example : tests check_9f28d338bd12_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a0f5ab5fc11_58 : Rule := ⟨"7a0f5ab5fc11_58", .criminal, "构成犯罪的"⟩
theorem rule_7a0f5ab5fc11_58 (x : Evidence) :
    review check_7a0f5ab5fc11_58 x = .criminal ↔ supported check_7a0f5ab5fc11_58 x :=
  supported_iff check_7a0f5ab5fc11_58 x
example : tests check_7a0f5ab5fc11_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e45be31b32d_39 : Rule := ⟨"0e45be31b32d_39", .criminal, "构成犯罪的"⟩
theorem rule_0e45be31b32d_39 (x : Evidence) :
    review check_0e45be31b32d_39 x = .criminal ↔ supported check_0e45be31b32d_39 x :=
  supported_iff check_0e45be31b32d_39 x
example : tests check_0e45be31b32d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b092dfed780c_60 : Rule := ⟨"b092dfed780c_60", .criminal, "构成犯罪的"⟩
theorem rule_b092dfed780c_60 (x : Evidence) :
    review check_b092dfed780c_60 x = .criminal ↔ supported check_b092dfed780c_60 x :=
  supported_iff check_b092dfed780c_60 x
example : tests check_b092dfed780c_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f22cbfba19cb_30 : Rule := ⟨"f22cbfba19cb_30", .criminal, "构成犯罪的"⟩
theorem rule_f22cbfba19cb_30 (x : Evidence) :
    review check_f22cbfba19cb_30 x = .criminal ↔ supported check_f22cbfba19cb_30 x :=
  supported_iff check_f22cbfba19cb_30 x
example : tests check_f22cbfba19cb_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15495d608bd7_37 : Rule := ⟨"15495d608bd7_37", .criminal, "构成犯罪的"⟩
theorem rule_15495d608bd7_37 (x : Evidence) :
    review check_15495d608bd7_37 x = .criminal ↔ supported check_15495d608bd7_37 x :=
  supported_iff check_15495d608bd7_37 x
example : tests check_15495d608bd7_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d709e33ad1e_47 : Rule := ⟨"3d709e33ad1e_47", .criminal, "构成犯罪的"⟩
theorem rule_3d709e33ad1e_47 (x : Evidence) :
    review check_3d709e33ad1e_47 x = .criminal ↔ supported check_3d709e33ad1e_47 x :=
  supported_iff check_3d709e33ad1e_47 x
example : tests check_3d709e33ad1e_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1405020d9d6_38 : Rule := ⟨"d1405020d9d6_38", .criminal, "构成犯罪的"⟩
theorem rule_d1405020d9d6_38 (x : Evidence) :
    review check_d1405020d9d6_38 x = .criminal ↔ supported check_d1405020d9d6_38 x :=
  supported_iff check_d1405020d9d6_38 x
example : tests check_d1405020d9d6_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e673c210492_44 : Rule := ⟨"6e673c210492_44", .criminal, "构成犯罪的"⟩
theorem rule_6e673c210492_44 (x : Evidence) :
    review check_6e673c210492_44 x = .criminal ↔ supported check_6e673c210492_44 x :=
  supported_iff check_6e673c210492_44 x
example : tests check_6e673c210492_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f34818534d4b_51 : Rule := ⟨"f34818534d4b_51", .criminal, "构成犯罪的"⟩
theorem rule_f34818534d4b_51 (x : Evidence) :
    review check_f34818534d4b_51 x = .criminal ↔ supported check_f34818534d4b_51 x :=
  supported_iff check_f34818534d4b_51 x
example : tests check_f34818534d4b_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_031a5ec38e46_34 : Rule := ⟨"031a5ec38e46_34", .criminal, "构成犯罪的"⟩
theorem rule_031a5ec38e46_34 (x : Evidence) :
    review check_031a5ec38e46_34 x = .criminal ↔ supported check_031a5ec38e46_34 x :=
  supported_iff check_031a5ec38e46_34 x
example : tests check_031a5ec38e46_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50b22565abb8_52 : Rule := ⟨"50b22565abb8_52", .criminal, "构成犯罪的"⟩
theorem rule_50b22565abb8_52 (x : Evidence) :
    review check_50b22565abb8_52 x = .criminal ↔ supported check_50b22565abb8_52 x :=
  supported_iff check_50b22565abb8_52 x
example : tests check_50b22565abb8_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c3d3079b2da_27 : Rule := ⟨"3c3d3079b2da_27", .criminal, "构成犯罪的"⟩
theorem rule_3c3d3079b2da_27 (x : Evidence) :
    review check_3c3d3079b2da_27 x = .criminal ↔ supported check_3c3d3079b2da_27 x :=
  supported_iff check_3c3d3079b2da_27 x
example : tests check_3c3d3079b2da_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acf0f3999ed2_58 : Rule := ⟨"acf0f3999ed2_58", .criminal, "构成犯罪的"⟩
theorem rule_acf0f3999ed2_58 (x : Evidence) :
    review check_acf0f3999ed2_58 x = .criminal ↔ supported check_acf0f3999ed2_58 x :=
  supported_iff check_acf0f3999ed2_58 x
example : tests check_acf0f3999ed2_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_7071c553e9c2_48 : Rule := ⟨"7071c553e9c2_48", .criminal, "构成犯罪的"⟩
theorem rule_7071c553e9c2_48 (x : Evidence) :
    review check_7071c553e9c2_48 x = .criminal ↔ supported check_7071c553e9c2_48 x :=
  supported_iff check_7071c553e9c2_48 x
example : tests check_7071c553e9c2_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7071c553e9c2_52 : Rule := ⟨"7071c553e9c2_52", .criminal, "构成犯罪的"⟩
theorem rule_7071c553e9c2_52 (x : Evidence) :
    review check_7071c553e9c2_52 x = .criminal ↔ supported check_7071c553e9c2_52 x :=
  supported_iff check_7071c553e9c2_52 x
example : tests check_7071c553e9c2_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a2dd4f781f3_45 : Rule := ⟨"4a2dd4f781f3_45", .criminal, "构成犯罪的"⟩
theorem rule_4a2dd4f781f3_45 (x : Evidence) :
    review check_4a2dd4f781f3_45 x = .criminal ↔ supported check_4a2dd4f781f3_45 x :=
  supported_iff check_4a2dd4f781f3_45 x
example : tests check_4a2dd4f781f3_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64b1d751ff19_31 : Rule := ⟨"64b1d751ff19_31", .criminal, "构成犯罪的"⟩
theorem rule_64b1d751ff19_31 (x : Evidence) :
    review check_64b1d751ff19_31 x = .criminal ↔ supported check_64b1d751ff19_31 x :=
  supported_iff check_64b1d751ff19_31 x
example : tests check_64b1d751ff19_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97982fe04933_34 : Rule := ⟨"97982fe04933_34", .criminal, "构成犯罪的"⟩
theorem rule_97982fe04933_34 (x : Evidence) :
    review check_97982fe04933_34 x = .criminal ↔ supported check_97982fe04933_34 x :=
  supported_iff check_97982fe04933_34 x
example : tests check_97982fe04933_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_149fc2916d13_40 : Rule := ⟨"149fc2916d13_40", .criminal, "构成犯罪的"⟩
theorem rule_149fc2916d13_40 (x : Evidence) :
    review check_149fc2916d13_40 x = .criminal ↔ supported check_149fc2916d13_40 x :=
  supported_iff check_149fc2916d13_40 x
example : tests check_149fc2916d13_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
