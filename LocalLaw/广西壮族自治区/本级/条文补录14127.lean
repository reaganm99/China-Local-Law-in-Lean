import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0506156c8070_63 : Rule := ⟨"0506156c8070_63", .criminal, "构成犯罪的"⟩
theorem rule_0506156c8070_63 (x : Evidence) :
    review check_0506156c8070_63 x = .criminal ↔ supported check_0506156c8070_63 x :=
  supported_iff check_0506156c8070_63 x
example : tests check_0506156c8070_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_666f3d3ea3ae_52 : Rule := ⟨"666f3d3ea3ae_52", .criminal, "构成犯罪的"⟩
theorem rule_666f3d3ea3ae_52 (x : Evidence) :
    review check_666f3d3ea3ae_52 x = .criminal ↔ supported check_666f3d3ea3ae_52 x :=
  supported_iff check_666f3d3ea3ae_52 x
example : tests check_666f3d3ea3ae_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad8573023733_19 : Rule := ⟨"ad8573023733_19", .criminal, "构成犯罪的"⟩
theorem rule_ad8573023733_19 (x : Evidence) :
    review check_ad8573023733_19 x = .criminal ↔ supported check_ad8573023733_19 x :=
  supported_iff check_ad8573023733_19 x
example : tests check_ad8573023733_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d2660b36a4d_73 : Rule := ⟨"9d2660b36a4d_73", .criminal, "构成犯罪的"⟩
theorem rule_9d2660b36a4d_73 (x : Evidence) :
    review check_9d2660b36a4d_73 x = .criminal ↔ supported check_9d2660b36a4d_73 x :=
  supported_iff check_9d2660b36a4d_73 x
example : tests check_9d2660b36a4d_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d2660b36a4d_75 : Rule := ⟨"9d2660b36a4d_75", .criminal, "构成犯罪的"⟩
theorem rule_9d2660b36a4d_75 (x : Evidence) :
    review check_9d2660b36a4d_75 x = .criminal ↔ supported check_9d2660b36a4d_75 x :=
  supported_iff check_9d2660b36a4d_75 x
example : tests check_9d2660b36a4d_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81c1f7a66fad_24 : Rule := ⟨"81c1f7a66fad_24", .criminal, "构成犯罪的"⟩
theorem rule_81c1f7a66fad_24 (x : Evidence) :
    review check_81c1f7a66fad_24 x = .criminal ↔ supported check_81c1f7a66fad_24 x :=
  supported_iff check_81c1f7a66fad_24 x
example : tests check_81c1f7a66fad_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee0877faad2f_63 : Rule := ⟨"ee0877faad2f_63", .criminal, "构成犯罪的"⟩
theorem rule_ee0877faad2f_63 (x : Evidence) :
    review check_ee0877faad2f_63 x = .criminal ↔ supported check_ee0877faad2f_63 x :=
  supported_iff check_ee0877faad2f_63 x
example : tests check_ee0877faad2f_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee0877faad2f_64 : Rule := ⟨"ee0877faad2f_64", .criminal, "构成犯罪的"⟩
theorem rule_ee0877faad2f_64 (x : Evidence) :
    review check_ee0877faad2f_64 x = .criminal ↔ supported check_ee0877faad2f_64 x :=
  supported_iff check_ee0877faad2f_64 x
example : tests check_ee0877faad2f_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1249672d3bd7_35 : Rule := ⟨"1249672d3bd7_35", .criminal, "构成犯罪的"⟩
theorem rule_1249672d3bd7_35 (x : Evidence) :
    review check_1249672d3bd7_35 x = .criminal ↔ supported check_1249672d3bd7_35 x :=
  supported_iff check_1249672d3bd7_35 x
example : tests check_1249672d3bd7_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_84cb87b14cc1_43 : Rule := ⟨"84cb87b14cc1_43", .criminal, "构成犯罪的"⟩
theorem rule_84cb87b14cc1_43 (x : Evidence) :
    review check_84cb87b14cc1_43 x = .criminal ↔ supported check_84cb87b14cc1_43 x :=
  supported_iff check_84cb87b14cc1_43 x
example : tests check_84cb87b14cc1_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1bb91f5e4999_53 : Rule := ⟨"1bb91f5e4999_53", .criminal, "构成犯罪的"⟩
theorem rule_1bb91f5e4999_53 (x : Evidence) :
    review check_1bb91f5e4999_53 x = .criminal ↔ supported check_1bb91f5e4999_53 x :=
  supported_iff check_1bb91f5e4999_53 x
example : tests check_1bb91f5e4999_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33663d30cb0a_44 : Rule := ⟨"33663d30cb0a_44", .criminal, "构成犯罪的"⟩
theorem rule_33663d30cb0a_44 (x : Evidence) :
    review check_33663d30cb0a_44 x = .criminal ↔ supported check_33663d30cb0a_44 x :=
  supported_iff check_33663d30cb0a_44 x
example : tests check_33663d30cb0a_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc59ea3c9b87_16 : Rule := ⟨"fc59ea3c9b87_16", .criminal, "构成犯罪的"⟩
theorem rule_fc59ea3c9b87_16 (x : Evidence) :
    review check_fc59ea3c9b87_16 x = .criminal ↔ supported check_fc59ea3c9b87_16 x :=
  supported_iff check_fc59ea3c9b87_16 x
example : tests check_fc59ea3c9b87_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8874921c0d76_53 : Rule := ⟨"8874921c0d76_53", .criminal, "构成犯罪的"⟩
theorem rule_8874921c0d76_53 (x : Evidence) :
    review check_8874921c0d76_53 x = .criminal ↔ supported check_8874921c0d76_53 x :=
  supported_iff check_8874921c0d76_53 x
example : tests check_8874921c0d76_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3eb5c590b56d_35 : Rule := ⟨"3eb5c590b56d_35", .criminal, "构成犯罪的"⟩
theorem rule_3eb5c590b56d_35 (x : Evidence) :
    review check_3eb5c590b56d_35 x = .criminal ↔ supported check_3eb5c590b56d_35 x :=
  supported_iff check_3eb5c590b56d_35 x
example : tests check_3eb5c590b56d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8980488282e3_31 : Rule := ⟨"8980488282e3_31", .criminal, "构成犯罪的"⟩
theorem rule_8980488282e3_31 (x : Evidence) :
    review check_8980488282e3_31 x = .criminal ↔ supported check_8980488282e3_31 x :=
  supported_iff check_8980488282e3_31 x
example : tests check_8980488282e3_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8980488282e3_32 : Rule := ⟨"8980488282e3_32", .criminal, "构成犯罪的"⟩
theorem rule_8980488282e3_32 (x : Evidence) :
    review check_8980488282e3_32 x = .criminal ↔ supported check_8980488282e3_32 x :=
  supported_iff check_8980488282e3_32 x
example : tests check_8980488282e3_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36cb7aec25a5_47 : Rule := ⟨"36cb7aec25a5_47", .criminal, "构成犯罪的"⟩
theorem rule_36cb7aec25a5_47 (x : Evidence) :
    review check_36cb7aec25a5_47 x = .criminal ↔ supported check_36cb7aec25a5_47 x :=
  supported_iff check_36cb7aec25a5_47 x
example : tests check_36cb7aec25a5_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc06983fe49c_63 : Rule := ⟨"cc06983fe49c_63", .criminal, "构成犯罪的"⟩
theorem rule_cc06983fe49c_63 (x : Evidence) :
    review check_cc06983fe49c_63 x = .criminal ↔ supported check_cc06983fe49c_63 x :=
  supported_iff check_cc06983fe49c_63 x
example : tests check_cc06983fe49c_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_589507efeda6_48 : Rule := ⟨"589507efeda6_48", .criminal, "构成犯罪的"⟩
theorem rule_589507efeda6_48 (x : Evidence) :
    review check_589507efeda6_48 x = .criminal ↔ supported check_589507efeda6_48 x :=
  supported_iff check_589507efeda6_48 x
example : tests check_589507efeda6_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4b86dedb239_27 : Rule := ⟨"a4b86dedb239_27", .criminal, "构成犯罪的"⟩
theorem rule_a4b86dedb239_27 (x : Evidence) :
    review check_a4b86dedb239_27 x = .criminal ↔ supported check_a4b86dedb239_27 x :=
  supported_iff check_a4b86dedb239_27 x
example : tests check_a4b86dedb239_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4b86dedb239_29 : Rule := ⟨"a4b86dedb239_29", .criminal, "构成犯罪的"⟩
theorem rule_a4b86dedb239_29 (x : Evidence) :
    review check_a4b86dedb239_29 x = .criminal ↔ supported check_a4b86dedb239_29 x :=
  supported_iff check_a4b86dedb239_29 x
example : tests check_a4b86dedb239_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_641e3d33b94c_66 : Rule := ⟨"641e3d33b94c_66", .criminal, "构成犯罪的"⟩
theorem rule_641e3d33b94c_66 (x : Evidence) :
    review check_641e3d33b94c_66 x = .criminal ↔ supported check_641e3d33b94c_66 x :=
  supported_iff check_641e3d33b94c_66 x
example : tests check_641e3d33b94c_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_641e3d33b94c_69 : Rule := ⟨"641e3d33b94c_69", .criminal, "构成犯罪的"⟩
theorem rule_641e3d33b94c_69 (x : Evidence) :
    review check_641e3d33b94c_69 x = .criminal ↔ supported check_641e3d33b94c_69 x :=
  supported_iff check_641e3d33b94c_69 x
example : tests check_641e3d33b94c_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14f0bb271a82_42 : Rule := ⟨"14f0bb271a82_42", .criminal, "构成犯罪的"⟩
theorem rule_14f0bb271a82_42 (x : Evidence) :
    review check_14f0bb271a82_42 x = .criminal ↔ supported check_14f0bb271a82_42 x :=
  supported_iff check_14f0bb271a82_42 x
example : tests check_14f0bb271a82_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea0fab5e7bb2_36 : Rule := ⟨"ea0fab5e7bb2_36", .criminal, "构成犯罪的"⟩
theorem rule_ea0fab5e7bb2_36 (x : Evidence) :
    review check_ea0fab5e7bb2_36 x = .criminal ↔ supported check_ea0fab5e7bb2_36 x :=
  supported_iff check_ea0fab5e7bb2_36 x
example : tests check_ea0fab5e7bb2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e68db408a5d3_45 : Rule := ⟨"e68db408a5d3_45", .criminal, "构成犯罪的"⟩
theorem rule_e68db408a5d3_45 (x : Evidence) :
    review check_e68db408a5d3_45 x = .criminal ↔ supported check_e68db408a5d3_45 x :=
  supported_iff check_e68db408a5d3_45 x
example : tests check_e68db408a5d3_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d61dcf6cbba_43 : Rule := ⟨"4d61dcf6cbba_43", .criminal, "构成犯罪的"⟩
theorem rule_4d61dcf6cbba_43 (x : Evidence) :
    review check_4d61dcf6cbba_43 x = .criminal ↔ supported check_4d61dcf6cbba_43 x :=
  supported_iff check_4d61dcf6cbba_43 x
example : tests check_4d61dcf6cbba_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d61dcf6cbba_45 : Rule := ⟨"4d61dcf6cbba_45", .criminal, "构成犯罪的"⟩
theorem rule_4d61dcf6cbba_45 (x : Evidence) :
    review check_4d61dcf6cbba_45 x = .criminal ↔ supported check_4d61dcf6cbba_45 x :=
  supported_iff check_4d61dcf6cbba_45 x
example : tests check_4d61dcf6cbba_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d61dcf6cbba_49 : Rule := ⟨"4d61dcf6cbba_49", .criminal, "构成犯罪的"⟩
theorem rule_4d61dcf6cbba_49 (x : Evidence) :
    review check_4d61dcf6cbba_49 x = .criminal ↔ supported check_4d61dcf6cbba_49 x :=
  supported_iff check_4d61dcf6cbba_49 x
example : tests check_4d61dcf6cbba_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d61dcf6cbba_50 : Rule := ⟨"4d61dcf6cbba_50", .criminal, "构成犯罪的"⟩
theorem rule_4d61dcf6cbba_50 (x : Evidence) :
    review check_4d61dcf6cbba_50 x = .criminal ↔ supported check_4d61dcf6cbba_50 x :=
  supported_iff check_4d61dcf6cbba_50 x
example : tests check_4d61dcf6cbba_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d61dcf6cbba_51 : Rule := ⟨"4d61dcf6cbba_51", .criminal, "构成犯罪的"⟩
theorem rule_4d61dcf6cbba_51 (x : Evidence) :
    review check_4d61dcf6cbba_51 x = .criminal ↔ supported check_4d61dcf6cbba_51 x :=
  supported_iff check_4d61dcf6cbba_51 x
example : tests check_4d61dcf6cbba_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b298f7706940_55 : Rule := ⟨"b298f7706940_55", .criminal, "构成犯罪的"⟩
theorem rule_b298f7706940_55 (x : Evidence) :
    review check_b298f7706940_55 x = .criminal ↔ supported check_b298f7706940_55 x :=
  supported_iff check_b298f7706940_55 x
example : tests check_b298f7706940_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2c63f5fc350_108 : Rule := ⟨"d2c63f5fc350_108", .criminal, "构成犯罪的"⟩
theorem rule_d2c63f5fc350_108 (x : Evidence) :
    review check_d2c63f5fc350_108 x = .criminal ↔ supported check_d2c63f5fc350_108 x :=
  supported_iff check_d2c63f5fc350_108 x
example : tests check_d2c63f5fc350_108 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bc53df7de51_24 : Rule := ⟨"7bc53df7de51_24", .criminal, "构成犯罪的"⟩
theorem rule_7bc53df7de51_24 (x : Evidence) :
    review check_7bc53df7de51_24 x = .criminal ↔ supported check_7bc53df7de51_24 x :=
  supported_iff check_7bc53df7de51_24 x
example : tests check_7bc53df7de51_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bac753f9712_36 : Rule := ⟨"9bac753f9712_36", .criminal, "构成犯罪的"⟩
theorem rule_9bac753f9712_36 (x : Evidence) :
    review check_9bac753f9712_36 x = .criminal ↔ supported check_9bac753f9712_36 x :=
  supported_iff check_9bac753f9712_36 x
example : tests check_9bac753f9712_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7fee84fa050b_38 : Rule := ⟨"7fee84fa050b_38", .criminal, "构成犯罪的"⟩
theorem rule_7fee84fa050b_38 (x : Evidence) :
    review check_7fee84fa050b_38 x = .criminal ↔ supported check_7fee84fa050b_38 x :=
  supported_iff check_7fee84fa050b_38 x
example : tests check_7fee84fa050b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84890e31113d_40 : Rule := ⟨"84890e31113d_40", .criminal, "构成犯罪的"⟩
theorem rule_84890e31113d_40 (x : Evidence) :
    review check_84890e31113d_40 x = .criminal ↔ supported check_84890e31113d_40 x :=
  supported_iff check_84890e31113d_40 x
example : tests check_84890e31113d_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84890e31113d_44 : Rule := ⟨"84890e31113d_44", .criminal, "构成犯罪的"⟩
theorem rule_84890e31113d_44 (x : Evidence) :
    review check_84890e31113d_44 x = .criminal ↔ supported check_84890e31113d_44 x :=
  supported_iff check_84890e31113d_44 x
example : tests check_84890e31113d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e52eec342f2_57 : Rule := ⟨"0e52eec342f2_57", .criminal, "构成犯罪的"⟩
theorem rule_0e52eec342f2_57 (x : Evidence) :
    review check_0e52eec342f2_57 x = .criminal ↔ supported check_0e52eec342f2_57 x :=
  supported_iff check_0e52eec342f2_57 x
example : tests check_0e52eec342f2_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e52eec342f2_59 : Rule := ⟨"0e52eec342f2_59", .criminal, "构成犯罪的"⟩
theorem rule_0e52eec342f2_59 (x : Evidence) :
    review check_0e52eec342f2_59 x = .criminal ↔ supported check_0e52eec342f2_59 x :=
  supported_iff check_0e52eec342f2_59 x
example : tests check_0e52eec342f2_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efda952372af_30 : Rule := ⟨"efda952372af_30", .criminal, "构成犯罪的"⟩
theorem rule_efda952372af_30 (x : Evidence) :
    review check_efda952372af_30 x = .criminal ↔ supported check_efda952372af_30 x :=
  supported_iff check_efda952372af_30 x
example : tests check_efda952372af_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8917d8171631_36 : Rule := ⟨"8917d8171631_36", .criminal, "构成犯罪的"⟩
theorem rule_8917d8171631_36 (x : Evidence) :
    review check_8917d8171631_36 x = .criminal ↔ supported check_8917d8171631_36 x :=
  supported_iff check_8917d8171631_36 x
example : tests check_8917d8171631_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e9ac936dafa_33 : Rule := ⟨"0e9ac936dafa_33", .criminal, "构成犯罪的"⟩
theorem rule_0e9ac936dafa_33 (x : Evidence) :
    review check_0e9ac936dafa_33 x = .criminal ↔ supported check_0e9ac936dafa_33 x :=
  supported_iff check_0e9ac936dafa_33 x
example : tests check_0e9ac936dafa_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e9ac936dafa_35 : Rule := ⟨"0e9ac936dafa_35", .criminal, "构成犯罪的"⟩
theorem rule_0e9ac936dafa_35 (x : Evidence) :
    review check_0e9ac936dafa_35 x = .criminal ↔ supported check_0e9ac936dafa_35 x :=
  supported_iff check_0e9ac936dafa_35 x
example : tests check_0e9ac936dafa_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2defe9659d0d_55 : Rule := ⟨"2defe9659d0d_55", .criminal, "构成犯罪的"⟩
theorem rule_2defe9659d0d_55 (x : Evidence) :
    review check_2defe9659d0d_55 x = .criminal ↔ supported check_2defe9659d0d_55 x :=
  supported_iff check_2defe9659d0d_55 x
example : tests check_2defe9659d0d_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1bc0869c33b6_56 : Rule := ⟨"1bc0869c33b6_56", .criminal, "构成犯罪的"⟩
theorem rule_1bc0869c33b6_56 (x : Evidence) :
    review check_1bc0869c33b6_56 x = .criminal ↔ supported check_1bc0869c33b6_56 x :=
  supported_iff check_1bc0869c33b6_56 x
example : tests check_1bc0869c33b6_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e38e2c5daf31_19 : Rule := ⟨"e38e2c5daf31_19", .criminal, "构成犯罪的"⟩
theorem rule_e38e2c5daf31_19 (x : Evidence) :
    review check_e38e2c5daf31_19 x = .criminal ↔ supported check_e38e2c5daf31_19 x :=
  supported_iff check_e38e2c5daf31_19 x
example : tests check_e38e2c5daf31_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e38e2c5daf31_21 : Rule := ⟨"e38e2c5daf31_21", .criminal, "构成犯罪的"⟩
theorem rule_e38e2c5daf31_21 (x : Evidence) :
    review check_e38e2c5daf31_21 x = .criminal ↔ supported check_e38e2c5daf31_21 x :=
  supported_iff check_e38e2c5daf31_21 x
example : tests check_e38e2c5daf31_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e38e2c5daf31_22 : Rule := ⟨"e38e2c5daf31_22", .criminal, "构成犯罪的"⟩
theorem rule_e38e2c5daf31_22 (x : Evidence) :
    review check_e38e2c5daf31_22 x = .criminal ↔ supported check_e38e2c5daf31_22 x :=
  supported_iff check_e38e2c5daf31_22 x
example : tests check_e38e2c5daf31_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad85c9b891b0_45 : Rule := ⟨"ad85c9b891b0_45", .criminal, "构成犯罪的"⟩
theorem rule_ad85c9b891b0_45 (x : Evidence) :
    review check_ad85c9b891b0_45 x = .criminal ↔ supported check_ad85c9b891b0_45 x :=
  supported_iff check_ad85c9b891b0_45 x
example : tests check_ad85c9b891b0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a940fc36abe8_48 : Rule := ⟨"a940fc36abe8_48", .criminal, "构成犯罪的"⟩
theorem rule_a940fc36abe8_48 (x : Evidence) :
    review check_a940fc36abe8_48 x = .criminal ↔ supported check_a940fc36abe8_48 x :=
  supported_iff check_a940fc36abe8_48 x
example : tests check_a940fc36abe8_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
