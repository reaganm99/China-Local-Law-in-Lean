import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9d85b768dd_40 : Rule := ⟨"8c9d85b768dd_40", .criminal, "构成犯罪的"⟩
theorem rule_8c9d85b768dd_40 (x : Evidence) :
    review check_8c9d85b768dd_40 x = .criminal ↔ supported check_8c9d85b768dd_40 x :=
  supported_iff check_8c9d85b768dd_40 x
example : tests check_8c9d85b768dd_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5e54530b5b8_54 : Rule := ⟨"d5e54530b5b8_54", .criminal, "构成犯罪的"⟩
theorem rule_d5e54530b5b8_54 (x : Evidence) :
    review check_d5e54530b5b8_54 x = .criminal ↔ supported check_d5e54530b5b8_54 x :=
  supported_iff check_d5e54530b5b8_54 x
example : tests check_d5e54530b5b8_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5e54530b5b8_56 : Rule := ⟨"d5e54530b5b8_56", .criminal, "构成犯罪的"⟩
theorem rule_d5e54530b5b8_56 (x : Evidence) :
    review check_d5e54530b5b8_56 x = .criminal ↔ supported check_d5e54530b5b8_56 x :=
  supported_iff check_d5e54530b5b8_56 x
example : tests check_d5e54530b5b8_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ced354526ef_42 : Rule := ⟨"8ced354526ef_42", .criminal, "构成犯罪的"⟩
theorem rule_8ced354526ef_42 (x : Evidence) :
    review check_8ced354526ef_42 x = .criminal ↔ supported check_8ced354526ef_42 x :=
  supported_iff check_8ced354526ef_42 x
example : tests check_8ced354526ef_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccf5c4647fde_38 : Rule := ⟨"ccf5c4647fde_38", .criminal, "构成犯罪的"⟩
theorem rule_ccf5c4647fde_38 (x : Evidence) :
    review check_ccf5c4647fde_38 x = .criminal ↔ supported check_ccf5c4647fde_38 x :=
  supported_iff check_ccf5c4647fde_38 x
example : tests check_ccf5c4647fde_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83a6481c4672_50 : Rule := ⟨"83a6481c4672_50", .criminal, "构成犯罪的"⟩
theorem rule_83a6481c4672_50 (x : Evidence) :
    review check_83a6481c4672_50 x = .criminal ↔ supported check_83a6481c4672_50 x :=
  supported_iff check_83a6481c4672_50 x
example : tests check_83a6481c4672_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3bcca7453f14_35 : Rule := ⟨"3bcca7453f14_35", .judicial, "构成犯罪的"⟩
theorem rule_3bcca7453f14_35 (x : Evidence) :
    review check_3bcca7453f14_35 x = .judicial ↔ supported check_3bcca7453f14_35 x :=
  supported_iff check_3bcca7453f14_35 x
example : tests check_3bcca7453f14_35 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3627bc34ca93_32 : Rule := ⟨"3627bc34ca93_32", .criminal, "构成犯罪的"⟩
theorem rule_3627bc34ca93_32 (x : Evidence) :
    review check_3627bc34ca93_32 x = .criminal ↔ supported check_3627bc34ca93_32 x :=
  supported_iff check_3627bc34ca93_32 x
example : tests check_3627bc34ca93_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c500cf2f13d9_52 : Rule := ⟨"c500cf2f13d9_52", .criminal, "构成犯罪的"⟩
theorem rule_c500cf2f13d9_52 (x : Evidence) :
    review check_c500cf2f13d9_52 x = .criminal ↔ supported check_c500cf2f13d9_52 x :=
  supported_iff check_c500cf2f13d9_52 x
example : tests check_c500cf2f13d9_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89febef5e369_49 : Rule := ⟨"89febef5e369_49", .criminal, "构成犯罪的"⟩
theorem rule_89febef5e369_49 (x : Evidence) :
    review check_89febef5e369_49 x = .criminal ↔ supported check_89febef5e369_49 x :=
  supported_iff check_89febef5e369_49 x
example : tests check_89febef5e369_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_5a3e4f3f5065_27 : Rule := ⟨"5a3e4f3f5065_27", .judicial, "构成犯罪的"⟩
theorem rule_5a3e4f3f5065_27 (x : Evidence) :
    review check_5a3e4f3f5065_27 x = .judicial ↔ supported check_5a3e4f3f5065_27 x :=
  supported_iff check_5a3e4f3f5065_27 x
example : tests check_5a3e4f3f5065_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f8ced0e476d_37 : Rule := ⟨"5f8ced0e476d_37", .criminal, "构成犯罪的"⟩
theorem rule_5f8ced0e476d_37 (x : Evidence) :
    review check_5f8ced0e476d_37 x = .criminal ↔ supported check_5f8ced0e476d_37 x :=
  supported_iff check_5f8ced0e476d_37 x
example : tests check_5f8ced0e476d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff1f1d0a0ad6_64 : Rule := ⟨"ff1f1d0a0ad6_64", .criminal, "构成犯罪的"⟩
theorem rule_ff1f1d0a0ad6_64 (x : Evidence) :
    review check_ff1f1d0a0ad6_64 x = .criminal ↔ supported check_ff1f1d0a0ad6_64 x :=
  supported_iff check_ff1f1d0a0ad6_64 x
example : tests check_ff1f1d0a0ad6_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_92d345c53998_50 : Rule := ⟨"92d345c53998_50", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_92d345c53998_50 (x : Evidence) :
    review check_92d345c53998_50 x = .follow ↔ supported check_92d345c53998_50 x :=
  supported_iff check_92d345c53998_50 x
example : tests check_92d345c53998_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f7023be3ad0_60 : Rule := ⟨"8f7023be3ad0_60", .criminal, "构成犯罪的"⟩
theorem rule_8f7023be3ad0_60 (x : Evidence) :
    review check_8f7023be3ad0_60 x = .criminal ↔ supported check_8f7023be3ad0_60 x :=
  supported_iff check_8f7023be3ad0_60 x
example : tests check_8f7023be3ad0_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f7023be3ad0_64 : Rule := ⟨"8f7023be3ad0_64", .criminal, "构成犯罪的"⟩
theorem rule_8f7023be3ad0_64 (x : Evidence) :
    review check_8f7023be3ad0_64 x = .criminal ↔ supported check_8f7023be3ad0_64 x :=
  supported_iff check_8f7023be3ad0_64 x
example : tests check_8f7023be3ad0_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb084507879e_75 : Rule := ⟨"cb084507879e_75", .criminal, "构成犯罪的"⟩
theorem rule_cb084507879e_75 (x : Evidence) :
    review check_cb084507879e_75 x = .criminal ↔ supported check_cb084507879e_75 x :=
  supported_iff check_cb084507879e_75 x
example : tests check_cb084507879e_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0422c44dafe8_53 : Rule := ⟨"0422c44dafe8_53", .criminal, "构成犯罪的"⟩
theorem rule_0422c44dafe8_53 (x : Evidence) :
    review check_0422c44dafe8_53 x = .criminal ↔ supported check_0422c44dafe8_53 x :=
  supported_iff check_0422c44dafe8_53 x
example : tests check_0422c44dafe8_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fb2fbdb2a09_47 : Rule := ⟨"4fb2fbdb2a09_47", .criminal, "构成犯罪的"⟩
theorem rule_4fb2fbdb2a09_47 (x : Evidence) :
    review check_4fb2fbdb2a09_47 x = .criminal ↔ supported check_4fb2fbdb2a09_47 x :=
  supported_iff check_4fb2fbdb2a09_47 x
example : tests check_4fb2fbdb2a09_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_270a545e5fe5_60 : Rule := ⟨"270a545e5fe5_60", .criminal, "构成犯罪的"⟩
theorem rule_270a545e5fe5_60 (x : Evidence) :
    review check_270a545e5fe5_60 x = .criminal ↔ supported check_270a545e5fe5_60 x :=
  supported_iff check_270a545e5fe5_60 x
example : tests check_270a545e5fe5_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4cfe08f06ad_39 : Rule := ⟨"d4cfe08f06ad_39", .criminal, "构成犯罪的"⟩
theorem rule_d4cfe08f06ad_39 (x : Evidence) :
    review check_d4cfe08f06ad_39 x = .criminal ↔ supported check_d4cfe08f06ad_39 x :=
  supported_iff check_d4cfe08f06ad_39 x
example : tests check_d4cfe08f06ad_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5131b4984288_25 : Rule := ⟨"5131b4984288_25", .criminal, "构成犯罪的"⟩
theorem rule_5131b4984288_25 (x : Evidence) :
    review check_5131b4984288_25 x = .criminal ↔ supported check_5131b4984288_25 x :=
  supported_iff check_5131b4984288_25 x
example : tests check_5131b4984288_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f0ce48c8e81_28 : Rule := ⟨"4f0ce48c8e81_28", .criminal, "构成犯罪的"⟩
theorem rule_4f0ce48c8e81_28 (x : Evidence) :
    review check_4f0ce48c8e81_28 x = .criminal ↔ supported check_4f0ce48c8e81_28 x :=
  supported_iff check_4f0ce48c8e81_28 x
example : tests check_4f0ce48c8e81_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3041c040a94d_33 : Rule := ⟨"3041c040a94d_33", .criminal, "构成犯罪的"⟩
theorem rule_3041c040a94d_33 (x : Evidence) :
    review check_3041c040a94d_33 x = .criminal ↔ supported check_3041c040a94d_33 x :=
  supported_iff check_3041c040a94d_33 x
example : tests check_3041c040a94d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31dd8a21a374_54 : Rule := ⟨"31dd8a21a374_54", .criminal, "构成犯罪的"⟩
theorem rule_31dd8a21a374_54 (x : Evidence) :
    review check_31dd8a21a374_54 x = .criminal ↔ supported check_31dd8a21a374_54 x :=
  supported_iff check_31dd8a21a374_54 x
example : tests check_31dd8a21a374_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cde6c0e0527e_46 : Rule := ⟨"cde6c0e0527e_46", .criminal, "构成犯罪的"⟩
theorem rule_cde6c0e0527e_46 (x : Evidence) :
    review check_cde6c0e0527e_46 x = .criminal ↔ supported check_cde6c0e0527e_46 x :=
  supported_iff check_cde6c0e0527e_46 x
example : tests check_cde6c0e0527e_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cde6c0e0527e_49 : Rule := ⟨"cde6c0e0527e_49", .criminal, "构成犯罪的"⟩
theorem rule_cde6c0e0527e_49 (x : Evidence) :
    review check_cde6c0e0527e_49 x = .criminal ↔ supported check_cde6c0e0527e_49 x :=
  supported_iff check_cde6c0e0527e_49 x
example : tests check_cde6c0e0527e_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_780393bb079a_22 : Rule := ⟨"780393bb079a_22", .criminal, "构成犯罪的"⟩
theorem rule_780393bb079a_22 (x : Evidence) :
    review check_780393bb079a_22 x = .criminal ↔ supported check_780393bb079a_22 x :=
  supported_iff check_780393bb079a_22 x
example : tests check_780393bb079a_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c587638c036_41 : Rule := ⟨"1c587638c036_41", .criminal, "构成犯罪的"⟩
theorem rule_1c587638c036_41 (x : Evidence) :
    review check_1c587638c036_41 x = .criminal ↔ supported check_1c587638c036_41 x :=
  supported_iff check_1c587638c036_41 x
example : tests check_1c587638c036_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c587638c036_45 : Rule := ⟨"1c587638c036_45", .criminal, "构成犯罪的"⟩
theorem rule_1c587638c036_45 (x : Evidence) :
    review check_1c587638c036_45 x = .criminal ↔ supported check_1c587638c036_45 x :=
  supported_iff check_1c587638c036_45 x
example : tests check_1c587638c036_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5bb3bfddc0f_16 : Rule := ⟨"e5bb3bfddc0f_16", .criminal, "构成犯罪的"⟩
theorem rule_e5bb3bfddc0f_16 (x : Evidence) :
    review check_e5bb3bfddc0f_16 x = .criminal ↔ supported check_e5bb3bfddc0f_16 x :=
  supported_iff check_e5bb3bfddc0f_16 x
example : tests check_e5bb3bfddc0f_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cfc2a16b61d_26 : Rule := ⟨"4cfc2a16b61d_26", .criminal, "构成犯罪的"⟩
theorem rule_4cfc2a16b61d_26 (x : Evidence) :
    review check_4cfc2a16b61d_26 x = .criminal ↔ supported check_4cfc2a16b61d_26 x :=
  supported_iff check_4cfc2a16b61d_26 x
example : tests check_4cfc2a16b61d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cfc2a16b61d_27 : Rule := ⟨"4cfc2a16b61d_27", .criminal, "构成犯罪的"⟩
theorem rule_4cfc2a16b61d_27 (x : Evidence) :
    review check_4cfc2a16b61d_27 x = .criminal ↔ supported check_4cfc2a16b61d_27 x :=
  supported_iff check_4cfc2a16b61d_27 x
example : tests check_4cfc2a16b61d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54615066a49c_66 : Rule := ⟨"54615066a49c_66", .criminal, "构成犯罪的"⟩
theorem rule_54615066a49c_66 (x : Evidence) :
    review check_54615066a49c_66 x = .criminal ↔ supported check_54615066a49c_66 x :=
  supported_iff check_54615066a49c_66 x
example : tests check_54615066a49c_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54615066a49c_67 : Rule := ⟨"54615066a49c_67", .criminal, "构成犯罪的"⟩
theorem rule_54615066a49c_67 (x : Evidence) :
    review check_54615066a49c_67 x = .criminal ↔ supported check_54615066a49c_67 x :=
  supported_iff check_54615066a49c_67 x
example : tests check_54615066a49c_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc0cb4762cbd_25 : Rule := ⟨"bc0cb4762cbd_25", .criminal, "构成犯罪的"⟩
theorem rule_bc0cb4762cbd_25 (x : Evidence) :
    review check_bc0cb4762cbd_25 x = .criminal ↔ supported check_bc0cb4762cbd_25 x :=
  supported_iff check_bc0cb4762cbd_25 x
example : tests check_bc0cb4762cbd_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_898d4aa30c8c_65 : Rule := ⟨"898d4aa30c8c_65", .criminal, "构成犯罪的"⟩
theorem rule_898d4aa30c8c_65 (x : Evidence) :
    review check_898d4aa30c8c_65 x = .criminal ↔ supported check_898d4aa30c8c_65 x :=
  supported_iff check_898d4aa30c8c_65 x
example : tests check_898d4aa30c8c_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a8c87355fcf_45 : Rule := ⟨"3a8c87355fcf_45", .criminal, "构成犯罪的"⟩
theorem rule_3a8c87355fcf_45 (x : Evidence) :
    review check_3a8c87355fcf_45 x = .criminal ↔ supported check_3a8c87355fcf_45 x :=
  supported_iff check_3a8c87355fcf_45 x
example : tests check_3a8c87355fcf_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df8f935d28cb_61 : Rule := ⟨"df8f935d28cb_61", .criminal, "构成犯罪的"⟩
theorem rule_df8f935d28cb_61 (x : Evidence) :
    review check_df8f935d28cb_61 x = .criminal ↔ supported check_df8f935d28cb_61 x :=
  supported_iff check_df8f935d28cb_61 x
example : tests check_df8f935d28cb_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df8f935d28cb_62 : Rule := ⟨"df8f935d28cb_62", .criminal, "构成犯罪的"⟩
theorem rule_df8f935d28cb_62 (x : Evidence) :
    review check_df8f935d28cb_62 x = .criminal ↔ supported check_df8f935d28cb_62 x :=
  supported_iff check_df8f935d28cb_62 x
example : tests check_df8f935d28cb_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d13b2347e786_38 : Rule := ⟨"d13b2347e786_38", .criminal, "构成犯罪的"⟩
theorem rule_d13b2347e786_38 (x : Evidence) :
    review check_d13b2347e786_38 x = .criminal ↔ supported check_d13b2347e786_38 x :=
  supported_iff check_d13b2347e786_38 x
example : tests check_d13b2347e786_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eda0f7342eb_33 : Rule := ⟨"9eda0f7342eb_33", .criminal, "构成犯罪的"⟩
theorem rule_9eda0f7342eb_33 (x : Evidence) :
    review check_9eda0f7342eb_33 x = .criminal ↔ supported check_9eda0f7342eb_33 x :=
  supported_iff check_9eda0f7342eb_33 x
example : tests check_9eda0f7342eb_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eda0f7342eb_37 : Rule := ⟨"9eda0f7342eb_37", .criminal, "构成犯罪的"⟩
theorem rule_9eda0f7342eb_37 (x : Evidence) :
    review check_9eda0f7342eb_37 x = .criminal ↔ supported check_9eda0f7342eb_37 x :=
  supported_iff check_9eda0f7342eb_37 x
example : tests check_9eda0f7342eb_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4014c059d9c5_50 : Rule := ⟨"4014c059d9c5_50", .criminal, "构成犯罪的"⟩
theorem rule_4014c059d9c5_50 (x : Evidence) :
    review check_4014c059d9c5_50 x = .criminal ↔ supported check_4014c059d9c5_50 x :=
  supported_iff check_4014c059d9c5_50 x
example : tests check_4014c059d9c5_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4014c059d9c5_53 : Rule := ⟨"4014c059d9c5_53", .criminal, "构成犯罪的"⟩
theorem rule_4014c059d9c5_53 (x : Evidence) :
    review check_4014c059d9c5_53 x = .criminal ↔ supported check_4014c059d9c5_53 x :=
  supported_iff check_4014c059d9c5_53 x
example : tests check_4014c059d9c5_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0653c7d0b8f3_35 : Rule := ⟨"0653c7d0b8f3_35", .criminal, "构成犯罪的"⟩
theorem rule_0653c7d0b8f3_35 (x : Evidence) :
    review check_0653c7d0b8f3_35 x = .criminal ↔ supported check_0653c7d0b8f3_35 x :=
  supported_iff check_0653c7d0b8f3_35 x
example : tests check_0653c7d0b8f3_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a37e4e8b3cfc_51 : Rule := ⟨"a37e4e8b3cfc_51", .criminal, "构成犯罪的"⟩
theorem rule_a37e4e8b3cfc_51 (x : Evidence) :
    review check_a37e4e8b3cfc_51 x = .criminal ↔ supported check_a37e4e8b3cfc_51 x :=
  supported_iff check_a37e4e8b3cfc_51 x
example : tests check_a37e4e8b3cfc_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1ca83c44c25_42 : Rule := ⟨"a1ca83c44c25_42", .criminal, "构成犯罪的"⟩
theorem rule_a1ca83c44c25_42 (x : Evidence) :
    review check_a1ca83c44c25_42 x = .criminal ↔ supported check_a1ca83c44c25_42 x :=
  supported_iff check_a1ca83c44c25_42 x
example : tests check_a1ca83c44c25_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
