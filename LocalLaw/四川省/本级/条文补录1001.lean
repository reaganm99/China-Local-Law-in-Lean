import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十八条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_2767d51d3de0_48 : Rule := ⟨"2767d51d3de0_48", .criminal, "构成犯罪的"⟩
theorem rule_2767d51d3de0_48 (x : Evidence) :
    review check_2767d51d3de0_48 x = .criminal ↔ supported check_2767d51d3de0_48 x :=
  supported_iff check_2767d51d3de0_48 x
example : tests check_2767d51d3de0_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_831bb188b522_25 : Rule := ⟨"831bb188b522_25", .criminal, "构成犯罪的"⟩
theorem rule_831bb188b522_25 (x : Evidence) :
    review check_831bb188b522_25 x = .criminal ↔ supported check_831bb188b522_25 x :=
  supported_iff check_831bb188b522_25 x
example : tests check_831bb188b522_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7a8eaecd83d_45 : Rule := ⟨"b7a8eaecd83d_45", .criminal, "构成犯罪的"⟩
theorem rule_b7a8eaecd83d_45 (x : Evidence) :
    review check_b7a8eaecd83d_45 x = .criminal ↔ supported check_b7a8eaecd83d_45 x :=
  supported_iff check_b7a8eaecd83d_45 x
example : tests check_b7a8eaecd83d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7a8eaecd83d_47 : Rule := ⟨"b7a8eaecd83d_47", .criminal, "构成犯罪的"⟩
theorem rule_b7a8eaecd83d_47 (x : Evidence) :
    review check_b7a8eaecd83d_47 x = .criminal ↔ supported check_b7a8eaecd83d_47 x :=
  supported_iff check_b7a8eaecd83d_47 x
example : tests check_b7a8eaecd83d_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_77dc3832dd4d_61 : Rule := ⟨"77dc3832dd4d_61", .criminal, "构成犯罪的"⟩
theorem rule_77dc3832dd4d_61 (x : Evidence) :
    review check_77dc3832dd4d_61 x = .criminal ↔ supported check_77dc3832dd4d_61 x :=
  supported_iff check_77dc3832dd4d_61 x
example : tests check_77dc3832dd4d_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140b3322df49_21 : Rule := ⟨"140b3322df49_21", .criminal, "构成犯罪的"⟩
theorem rule_140b3322df49_21 (x : Evidence) :
    review check_140b3322df49_21 x = .criminal ↔ supported check_140b3322df49_21 x :=
  supported_iff check_140b3322df49_21 x
example : tests check_140b3322df49_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_76e25cb8a3bc_41 : Rule := ⟨"76e25cb8a3bc_41", .judicial, "构成犯罪的"⟩
theorem rule_76e25cb8a3bc_41 (x : Evidence) :
    review check_76e25cb8a3bc_41 x = .judicial ↔ supported check_76e25cb8a3bc_41 x :=
  supported_iff check_76e25cb8a3bc_41 x
example : tests check_76e25cb8a3bc_41 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76e25cb8a3bc_42 : Rule := ⟨"76e25cb8a3bc_42", .criminal, "构成犯罪的"⟩
theorem rule_76e25cb8a3bc_42 (x : Evidence) :
    review check_76e25cb8a3bc_42 x = .criminal ↔ supported check_76e25cb8a3bc_42 x :=
  supported_iff check_76e25cb8a3bc_42 x
example : tests check_76e25cb8a3bc_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_76e25cb8a3bc_45 : Rule := ⟨"76e25cb8a3bc_45", .judicial, "构成犯罪的"⟩
theorem rule_76e25cb8a3bc_45 (x : Evidence) :
    review check_76e25cb8a3bc_45 x = .judicial ↔ supported check_76e25cb8a3bc_45 x :=
  supported_iff check_76e25cb8a3bc_45 x
example : tests check_76e25cb8a3bc_45 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c5f79f45f1b_30 : Rule := ⟨"3c5f79f45f1b_30", .criminal, "构成犯罪的"⟩
theorem rule_3c5f79f45f1b_30 (x : Evidence) :
    review check_3c5f79f45f1b_30 x = .criminal ↔ supported check_3c5f79f45f1b_30 x :=
  supported_iff check_3c5f79f45f1b_30 x
example : tests check_3c5f79f45f1b_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c5f79f45f1b_31 : Rule := ⟨"3c5f79f45f1b_31", .criminal, "构成犯罪的"⟩
theorem rule_3c5f79f45f1b_31 (x : Evidence) :
    review check_3c5f79f45f1b_31 x = .criminal ↔ supported check_3c5f79f45f1b_31 x :=
  supported_iff check_3c5f79f45f1b_31 x
example : tests check_3c5f79f45f1b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c5f79f45f1b_33 : Rule := ⟨"3c5f79f45f1b_33", .criminal, "构成犯罪的"⟩
theorem rule_3c5f79f45f1b_33 (x : Evidence) :
    review check_3c5f79f45f1b_33 x = .criminal ↔ supported check_3c5f79f45f1b_33 x :=
  supported_iff check_3c5f79f45f1b_33 x
example : tests check_3c5f79f45f1b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9d360930a176_42 : Rule := ⟨"9d360930a176_42", .judicial, "构成犯罪的"⟩
theorem rule_9d360930a176_42 (x : Evidence) :
    review check_9d360930a176_42 x = .judicial ↔ supported check_9d360930a176_42 x :=
  supported_iff check_9d360930a176_42 x
example : tests check_9d360930a176_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9d360930a176_43 : Rule := ⟨"9d360930a176_43", .judicial, "构成犯罪的"⟩
theorem rule_9d360930a176_43 (x : Evidence) :
    review check_9d360930a176_43 x = .judicial ↔ supported check_9d360930a176_43 x :=
  supported_iff check_9d360930a176_43 x
example : tests check_9d360930a176_43 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86573cdf3649_38 : Rule := ⟨"86573cdf3649_38", .criminal, "构成犯罪的"⟩
theorem rule_86573cdf3649_38 (x : Evidence) :
    review check_86573cdf3649_38 x = .criminal ↔ supported check_86573cdf3649_38 x :=
  supported_iff check_86573cdf3649_38 x
example : tests check_86573cdf3649_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_c96271d04ce1_28 : Rule := ⟨"c96271d04ce1_28", .judicial, "构成犯罪的"⟩
theorem rule_c96271d04ce1_28 (x : Evidence) :
    review check_c96271d04ce1_28 x = .judicial ↔ supported check_c96271d04ce1_28 x :=
  supported_iff check_c96271d04ce1_28 x
example : tests check_c96271d04ce1_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab01a316147c_26 : Rule := ⟨"ab01a316147c_26", .criminal, "构成犯罪的"⟩
theorem rule_ab01a316147c_26 (x : Evidence) :
    review check_ab01a316147c_26 x = .criminal ↔ supported check_ab01a316147c_26 x :=
  supported_iff check_ab01a316147c_26 x
example : tests check_ab01a316147c_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab01a316147c_27 : Rule := ⟨"ab01a316147c_27", .criminal, "构成犯罪的"⟩
theorem rule_ab01a316147c_27 (x : Evidence) :
    review check_ab01a316147c_27 x = .criminal ↔ supported check_ab01a316147c_27 x :=
  supported_iff check_ab01a316147c_27 x
example : tests check_ab01a316147c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_510d09dfe268_38 : Rule := ⟨"510d09dfe268_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_510d09dfe268_38 (x : Evidence) :
    review check_510d09dfe268_38 x = .follow ↔ supported check_510d09dfe268_38 x :=
  supported_iff check_510d09dfe268_38 x
example : tests check_510d09dfe268_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f1f6318e690d_2 : Rule := ⟨"f1f6318e690d_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_f1f6318e690d_2 (x : Evidence) :
    review check_f1f6318e690d_2 x = .follow ↔ supported check_f1f6318e690d_2 x :=
  supported_iff check_f1f6318e690d_2 x
example : tests check_f1f6318e690d_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bd567fc22f64_41 : Rule := ⟨"bd567fc22f64_41", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_bd567fc22f64_41 (x : Evidence) :
    review check_bd567fc22f64_41 x = .follow ↔ supported check_bd567fc22f64_41 x :=
  supported_iff check_bd567fc22f64_41 x
example : tests check_bd567fc22f64_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd567fc22f64_42 : Rule := ⟨"bd567fc22f64_42", .criminal, "构成犯罪的"⟩
theorem rule_bd567fc22f64_42 (x : Evidence) :
    review check_bd567fc22f64_42 x = .criminal ↔ supported check_bd567fc22f64_42 x :=
  supported_iff check_bd567fc22f64_42 x
example : tests check_bd567fc22f64_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_269e820c5cf3_57 : Rule := ⟨"269e820c5cf3_57", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_269e820c5cf3_57 (x : Evidence) :
    review check_269e820c5cf3_57 x = .follow ↔ supported check_269e820c5cf3_57 x :=
  supported_iff check_269e820c5cf3_57 x
example : tests check_269e820c5cf3_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第七十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4f55605d201f_70 : Rule := ⟨"4f55605d201f_70", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4f55605d201f_70 (x : Evidence) :
    review check_4f55605d201f_70 x = .follow ↔ supported check_4f55605d201f_70 x :=
  supported_iff check_4f55605d201f_70 x
example : tests check_4f55605d201f_70 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97e1d47f77c0_39 : Rule := ⟨"97e1d47f77c0_39", .criminal, "构成犯罪的"⟩
theorem rule_97e1d47f77c0_39 (x : Evidence) :
    review check_97e1d47f77c0_39 x = .criminal ↔ supported check_97e1d47f77c0_39 x :=
  supported_iff check_97e1d47f77c0_39 x
example : tests check_97e1d47f77c0_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbb4cd943c9c_32 : Rule := ⟨"cbb4cd943c9c_32", .criminal, "构成犯罪的"⟩
theorem rule_cbb4cd943c9c_32 (x : Evidence) :
    review check_cbb4cd943c9c_32 x = .criminal ↔ supported check_cbb4cd943c9c_32 x :=
  supported_iff check_cbb4cd943c9c_32 x
example : tests check_cbb4cd943c9c_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbb4cd943c9c_39 : Rule := ⟨"cbb4cd943c9c_39", .criminal, "构成犯罪的"⟩
theorem rule_cbb4cd943c9c_39 (x : Evidence) :
    review check_cbb4cd943c9c_39 x = .criminal ↔ supported check_cbb4cd943c9c_39 x :=
  supported_iff check_cbb4cd943c9c_39 x
example : tests check_cbb4cd943c9c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b18bf3acba7a_48 : Rule := ⟨"b18bf3acba7a_48", .criminal, "构成犯罪的"⟩
theorem rule_b18bf3acba7a_48 (x : Evidence) :
    review check_b18bf3acba7a_48 x = .criminal ↔ supported check_b18bf3acba7a_48 x :=
  supported_iff check_b18bf3acba7a_48 x
example : tests check_b18bf3acba7a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b18bf3acba7a_49 : Rule := ⟨"b18bf3acba7a_49", .criminal, "构成犯罪的"⟩
theorem rule_b18bf3acba7a_49 (x : Evidence) :
    review check_b18bf3acba7a_49 x = .criminal ↔ supported check_b18bf3acba7a_49 x :=
  supported_iff check_b18bf3acba7a_49 x
example : tests check_b18bf3acba7a_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_858059421c4d_25 : Rule := ⟨"858059421c4d_25", .criminal, "构成犯罪的"⟩
theorem rule_858059421c4d_25 (x : Evidence) :
    review check_858059421c4d_25 x = .criminal ↔ supported check_858059421c4d_25 x :=
  supported_iff check_858059421c4d_25 x
example : tests check_858059421c4d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_858059421c4d_26 : Rule := ⟨"858059421c4d_26", .criminal, "构成犯罪的"⟩
theorem rule_858059421c4d_26 (x : Evidence) :
    review check_858059421c4d_26 x = .criminal ↔ supported check_858059421c4d_26 x :=
  supported_iff check_858059421c4d_26 x
example : tests check_858059421c4d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2faf9ab3acd2_43 : Rule := ⟨"2faf9ab3acd2_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2faf9ab3acd2_43 (x : Evidence) :
    review check_2faf9ab3acd2_43 x = .follow ↔ supported check_2faf9ab3acd2_43 x :=
  supported_iff check_2faf9ab3acd2_43 x
example : tests check_2faf9ab3acd2_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f25451725166_59 : Rule := ⟨"f25451725166_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f25451725166_59 (x : Evidence) :
    review check_f25451725166_59 x = .follow ↔ supported check_f25451725166_59 x :=
  supported_iff check_f25451725166_59 x
example : tests check_f25451725166_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_cb02cc99a150_43 : Rule := ⟨"cb02cc99a150_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_cb02cc99a150_43 (x : Evidence) :
    review check_cb02cc99a150_43 x = .follow ↔ supported check_cb02cc99a150_43 x :=
  supported_iff check_cb02cc99a150_43 x
example : tests check_cb02cc99a150_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb02cc99a150_45 : Rule := ⟨"cb02cc99a150_45", .criminal, "构成犯罪的"⟩
theorem rule_cb02cc99a150_45 (x : Evidence) :
    review check_cb02cc99a150_45 x = .criminal ↔ supported check_cb02cc99a150_45 x :=
  supported_iff check_cb02cc99a150_45 x
example : tests check_cb02cc99a150_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb02cc99a150_46 : Rule := ⟨"cb02cc99a150_46", .criminal, "构成犯罪的"⟩
theorem rule_cb02cc99a150_46 (x : Evidence) :
    review check_cb02cc99a150_46 x = .criminal ↔ supported check_cb02cc99a150_46 x :=
  supported_iff check_cb02cc99a150_46 x
example : tests check_cb02cc99a150_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0cd6d75015f_78 : Rule := ⟨"f0cd6d75015f_78", .criminal, "构成犯罪的"⟩
theorem rule_f0cd6d75015f_78 (x : Evidence) :
    review check_f0cd6d75015f_78 x = .criminal ↔ supported check_f0cd6d75015f_78 x :=
  supported_iff check_f0cd6d75015f_78 x
example : tests check_f0cd6d75015f_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_34b61cae5968_53 : Rule := ⟨"34b61cae5968_53", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_34b61cae5968_53 (x : Evidence) :
    review check_34b61cae5968_53 x = .follow ↔ supported check_34b61cae5968_53 x :=
  supported_iff check_34b61cae5968_53 x
example : tests check_34b61cae5968_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34b61cae5968_55 : Rule := ⟨"34b61cae5968_55", .criminal, "构成犯罪的"⟩
theorem rule_34b61cae5968_55 (x : Evidence) :
    review check_34b61cae5968_55 x = .criminal ↔ supported check_34b61cae5968_55 x :=
  supported_iff check_34b61cae5968_55 x
example : tests check_34b61cae5968_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_82476df2b9e5_61 : Rule := ⟨"82476df2b9e5_61", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_82476df2b9e5_61 (x : Evidence) :
    review check_82476df2b9e5_61 x = .follow ↔ supported check_82476df2b9e5_61 x :=
  supported_iff check_82476df2b9e5_61 x
example : tests check_82476df2b9e5_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82476df2b9e5_65 : Rule := ⟨"82476df2b9e5_65", .criminal, "构成犯罪的"⟩
theorem rule_82476df2b9e5_65 (x : Evidence) :
    review check_82476df2b9e5_65 x = .criminal ↔ supported check_82476df2b9e5_65 x :=
  supported_iff check_82476df2b9e5_65 x
example : tests check_82476df2b9e5_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_711c07427cd1_58 : Rule := ⟨"711c07427cd1_58", .criminal, "构成犯罪的"⟩
theorem rule_711c07427cd1_58 (x : Evidence) :
    review check_711c07427cd1_58 x = .criminal ↔ supported check_711c07427cd1_58 x :=
  supported_iff check_711c07427cd1_58 x
example : tests check_711c07427cd1_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_711c07427cd1_59 : Rule := ⟨"711c07427cd1_59", .criminal, "构成犯罪的"⟩
theorem rule_711c07427cd1_59 (x : Evidence) :
    review check_711c07427cd1_59 x = .criminal ↔ supported check_711c07427cd1_59 x :=
  supported_iff check_711c07427cd1_59 x
example : tests check_711c07427cd1_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bb0f49ef4a59_27 : Rule := ⟨"bb0f49ef4a59_27", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_bb0f49ef4a59_27 (x : Evidence) :
    review check_bb0f49ef4a59_27 x = .follow ↔ supported check_bb0f49ef4a59_27 x :=
  supported_iff check_bb0f49ef4a59_27 x
example : tests check_bb0f49ef4a59_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1c5f20a953df_23 : Rule := ⟨"1c5f20a953df_23", .judicial, "构成犯罪的"⟩
theorem rule_1c5f20a953df_23 (x : Evidence) :
    review check_1c5f20a953df_23 x = .judicial ↔ supported check_1c5f20a953df_23 x :=
  supported_iff check_1c5f20a953df_23 x
example : tests check_1c5f20a953df_23 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1c5f20a953df_25 : Rule := ⟨"1c5f20a953df_25", .judicial, "构成犯罪的"⟩
theorem rule_1c5f20a953df_25 (x : Evidence) :
    review check_1c5f20a953df_25 x = .judicial ↔ supported check_1c5f20a953df_25 x :=
  supported_iff check_1c5f20a953df_25 x
example : tests check_1c5f20a953df_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca6aba71fa52_25 : Rule := ⟨"ca6aba71fa52_25", .criminal, "构成犯罪的"⟩
theorem rule_ca6aba71fa52_25 (x : Evidence) :
    review check_ca6aba71fa52_25 x = .criminal ↔ supported check_ca6aba71fa52_25 x :=
  supported_iff check_ca6aba71fa52_25 x
example : tests check_ca6aba71fa52_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第七十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_45cf83735c66_73 : Rule := ⟨"45cf83735c66_73", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_45cf83735c66_73 (x : Evidence) :
    review check_45cf83735c66_73 x = .follow ↔ supported check_45cf83735c66_73 x :=
  supported_iff check_45cf83735c66_73 x
example : tests check_45cf83735c66_73 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_45cf83735c66_74 : Rule := ⟨"45cf83735c66_74", .criminal, "构成犯罪的"⟩
theorem rule_45cf83735c66_74 (x : Evidence) :
    review check_45cf83735c66_74 x = .criminal ↔ supported check_45cf83735c66_74 x :=
  supported_iff check_45cf83735c66_74 x
example : tests check_45cf83735c66_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6cd9254226c_41 : Rule := ⟨"d6cd9254226c_41", .criminal, "构成犯罪的"⟩
theorem rule_d6cd9254226c_41 (x : Evidence) :
    review check_d6cd9254226c_41 x = .criminal ↔ supported check_d6cd9254226c_41 x :=
  supported_iff check_d6cd9254226c_41 x
example : tests check_d6cd9254226c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3aff882d0371_26 : Rule := ⟨"3aff882d0371_26", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_3aff882d0371_26 (x : Evidence) :
    review check_3aff882d0371_26 x = .follow ↔ supported check_3aff882d0371_26 x :=
  supported_iff check_3aff882d0371_26 x
example : tests check_3aff882d0371_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bd4995be051a_49 : Rule := ⟨"bd4995be051a_49", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bd4995be051a_49 (x : Evidence) :
    review check_bd4995be051a_49 x = .follow ↔ supported check_bd4995be051a_49 x :=
  supported_iff check_bd4995be051a_49 x
example : tests check_bd4995be051a_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd4995be051a_51 : Rule := ⟨"bd4995be051a_51", .criminal, "构成犯罪的"⟩
theorem rule_bd4995be051a_51 (x : Evidence) :
    review check_bd4995be051a_51 x = .criminal ↔ supported check_bd4995be051a_51 x :=
  supported_iff check_bd4995be051a_51 x
example : tests check_bd4995be051a_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a98e25c936a4_62 : Rule := ⟨"a98e25c936a4_62", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a98e25c936a4_62 (x : Evidence) :
    review check_a98e25c936a4_62 x = .follow ↔ supported check_a98e25c936a4_62 x :=
  supported_iff check_a98e25c936a4_62 x
example : tests check_a98e25c936a4_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a98e25c936a4_68 : Rule := ⟨"a98e25c936a4_68", .criminal, "构成犯罪的"⟩
theorem rule_a98e25c936a4_68 (x : Evidence) :
    review check_a98e25c936a4_68 x = .criminal ↔ supported check_a98e25c936a4_68 x :=
  supported_iff check_a98e25c936a4_68 x
example : tests check_a98e25c936a4_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b6471b7a2ca4_42 : Rule := ⟨"b6471b7a2ca4_42", .judicial, "构成犯罪的"⟩
theorem rule_b6471b7a2ca4_42 (x : Evidence) :
    review check_b6471b7a2ca4_42 x = .judicial ↔ supported check_b6471b7a2ca4_42 x :=
  supported_iff check_b6471b7a2ca4_42 x
example : tests check_b6471b7a2ca4_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_54a20cbc41e7_46 : Rule := ⟨"54a20cbc41e7_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_54a20cbc41e7_46 (x : Evidence) :
    review check_54a20cbc41e7_46 x = .follow ↔ supported check_54a20cbc41e7_46 x :=
  supported_iff check_54a20cbc41e7_46 x
example : tests check_54a20cbc41e7_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第三十八条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_feb8921bf9fd_38 : Rule := ⟨"feb8921bf9fd_38", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_feb8921bf9fd_38 (x : Evidence) :
    review check_feb8921bf9fd_38 x = .follow ↔ supported check_feb8921bf9fd_38 x :=
  supported_iff check_feb8921bf9fd_38 x
example : tests check_feb8921bf9fd_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c250768a7f1e_68 : Rule := ⟨"c250768a7f1e_68", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c250768a7f1e_68 (x : Evidence) :
    review check_c250768a7f1e_68 x = .follow ↔ supported check_c250768a7f1e_68 x :=
  supported_iff check_c250768a7f1e_68 x
example : tests check_c250768a7f1e_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c250768a7f1e_69 : Rule := ⟨"c250768a7f1e_69", .criminal, "构成犯罪的"⟩
theorem rule_c250768a7f1e_69 (x : Evidence) :
    review check_c250768a7f1e_69 x = .criminal ↔ supported check_c250768a7f1e_69 x :=
  supported_iff check_c250768a7f1e_69 x
example : tests check_c250768a7f1e_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c250768a7f1e_77 : Rule := ⟨"c250768a7f1e_77", .criminal, "构成犯罪的"⟩
theorem rule_c250768a7f1e_77 (x : Evidence) :
    review check_c250768a7f1e_77 x = .criminal ↔ supported check_c250768a7f1e_77 x :=
  supported_iff check_c250768a7f1e_77 x
example : tests check_c250768a7f1e_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98f9dab39c31_26 : Rule := ⟨"98f9dab39c31_26", .criminal, "构成犯罪的"⟩
theorem rule_98f9dab39c31_26 (x : Evidence) :
    review check_98f9dab39c31_26 x = .criminal ↔ supported check_98f9dab39c31_26 x :=
  supported_iff check_98f9dab39c31_26 x
example : tests check_98f9dab39c31_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b3d5bda42de_28 : Rule := ⟨"4b3d5bda42de_28", .criminal, "构成犯罪的"⟩
theorem rule_4b3d5bda42de_28 (x : Evidence) :
    review check_4b3d5bda42de_28 x = .criminal ↔ supported check_4b3d5bda42de_28 x :=
  supported_iff check_4b3d5bda42de_28 x
example : tests check_4b3d5bda42de_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_32913db28e93_30 : Rule := ⟨"32913db28e93_30", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_32913db28e93_30 (x : Evidence) :
    review check_32913db28e93_30 x = .follow ↔ supported check_32913db28e93_30 x :=
  supported_iff check_32913db28e93_30 x
example : tests check_32913db28e93_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b4d576b45b1a_38 : Rule := ⟨"b4d576b45b1a_38", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_b4d576b45b1a_38 (x : Evidence) :
    review check_b4d576b45b1a_38 x = .follow ↔ supported check_b4d576b45b1a_38 x :=
  supported_iff check_b4d576b45b1a_38 x
example : tests check_b4d576b45b1a_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6e8a1f28d88d_32 : Rule := ⟨"6e8a1f28d88d_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6e8a1f28d88d_32 (x : Evidence) :
    review check_6e8a1f28d88d_32 x = .follow ↔ supported check_6e8a1f28d88d_32 x :=
  supported_iff check_6e8a1f28d88d_32 x
example : tests check_6e8a1f28d88d_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e8a1f28d88d_33 : Rule := ⟨"6e8a1f28d88d_33", .criminal, "构成犯罪的"⟩
theorem rule_6e8a1f28d88d_33 (x : Evidence) :
    review check_6e8a1f28d88d_33 x = .criminal ↔ supported check_6e8a1f28d88d_33 x :=
  supported_iff check_6e8a1f28d88d_33 x
example : tests check_6e8a1f28d88d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7268988f6dfc_53 : Rule := ⟨"7268988f6dfc_53", .criminal, "构成犯罪的"⟩
theorem rule_7268988f6dfc_53 (x : Evidence) :
    review check_7268988f6dfc_53 x = .criminal ↔ supported check_7268988f6dfc_53 x :=
  supported_iff check_7268988f6dfc_53 x
example : tests check_7268988f6dfc_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十四条（节选）　违反本条例的行为，法律、行政法规另有处罚规定的，从其规定。
法律行政法规转致
-/
def check_7268988f6dfc_54 : Rule := ⟨"7268988f6dfc_54", .administrative, "违反本条例的行为，法律、行政法规另有处罚规定的"⟩
theorem rule_7268988f6dfc_54 (x : Evidence) :
    review check_7268988f6dfc_54 x = .follow ↔ supported check_7268988f6dfc_54 x :=
  supported_iff check_7268988f6dfc_54 x
example : tests check_7268988f6dfc_54 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十七条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2776517efd7d_97 : Rule := ⟨"2776517efd7d_97", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_2776517efd7d_97 (x : Evidence) :
    review check_2776517efd7d_97 x = .follow ↔ supported check_2776517efd7d_97 x :=
  supported_iff check_2776517efd7d_97 x
example : tests check_2776517efd7d_97 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2776517efd7d_98 : Rule := ⟨"2776517efd7d_98", .criminal, "构成犯罪的"⟩
theorem rule_2776517efd7d_98 (x : Evidence) :
    review check_2776517efd7d_98 x = .criminal ↔ supported check_2776517efd7d_98 x :=
  supported_iff check_2776517efd7d_98 x
example : tests check_2776517efd7d_98 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14484e8f536d_49 : Rule := ⟨"14484e8f536d_49", .criminal, "构成犯罪的"⟩
theorem rule_14484e8f536d_49 (x : Evidence) :
    review check_14484e8f536d_49 x = .criminal ↔ supported check_14484e8f536d_49 x :=
  supported_iff check_14484e8f536d_49 x
example : tests check_14484e8f536d_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22082081f069_50 : Rule := ⟨"22082081f069_50", .criminal, "构成犯罪的"⟩
theorem rule_22082081f069_50 (x : Evidence) :
    review check_22082081f069_50 x = .criminal ↔ supported check_22082081f069_50 x :=
  supported_iff check_22082081f069_50 x
example : tests check_22082081f069_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22082081f069_51 : Rule := ⟨"22082081f069_51", .criminal, "构成犯罪的"⟩
theorem rule_22082081f069_51 (x : Evidence) :
    review check_22082081f069_51 x = .criminal ↔ supported check_22082081f069_51 x :=
  supported_iff check_22082081f069_51 x
example : tests check_22082081f069_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22082081f069_52 : Rule := ⟨"22082081f069_52", .criminal, "构成犯罪的"⟩
theorem rule_22082081f069_52 (x : Evidence) :
    review check_22082081f069_52 x = .criminal ↔ supported check_22082081f069_52 x :=
  supported_iff check_22082081f069_52 x
example : tests check_22082081f069_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22082081f069_53 : Rule := ⟨"22082081f069_53", .criminal, "构成犯罪的"⟩
theorem rule_22082081f069_53 (x : Evidence) :
    review check_22082081f069_53 x = .criminal ↔ supported check_22082081f069_53 x :=
  supported_iff check_22082081f069_53 x
example : tests check_22082081f069_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adafe324f6f5_30 : Rule := ⟨"adafe324f6f5_30", .criminal, "构成犯罪的"⟩
theorem rule_adafe324f6f5_30 (x : Evidence) :
    review check_adafe324f6f5_30 x = .criminal ↔ supported check_adafe324f6f5_30 x :=
  supported_iff check_adafe324f6f5_30 x
example : tests check_adafe324f6f5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bc2c28dcaf05_65 : Rule := ⟨"bc2c28dcaf05_65", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_bc2c28dcaf05_65 (x : Evidence) :
    review check_bc2c28dcaf05_65 x = .follow ↔ supported check_bc2c28dcaf05_65 x :=
  supported_iff check_bc2c28dcaf05_65 x
example : tests check_bc2c28dcaf05_65 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11fdf6b33132_38 : Rule := ⟨"11fdf6b33132_38", .criminal, "构成犯罪的"⟩
theorem rule_11fdf6b33132_38 (x : Evidence) :
    review check_11fdf6b33132_38 x = .criminal ↔ supported check_11fdf6b33132_38 x :=
  supported_iff check_11fdf6b33132_38 x
example : tests check_11fdf6b33132_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8e7ec063d542_61 : Rule := ⟨"8e7ec063d542_61", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_8e7ec063d542_61 (x : Evidence) :
    review check_8e7ec063d542_61 x = .follow ↔ supported check_8e7ec063d542_61 x :=
  supported_iff check_8e7ec063d542_61 x
example : tests check_8e7ec063d542_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_875e9e82cd67_35 : Rule := ⟨"875e9e82cd67_35", .criminal, "构成犯罪的"⟩
theorem rule_875e9e82cd67_35 (x : Evidence) :
    review check_875e9e82cd67_35 x = .criminal ↔ supported check_875e9e82cd67_35 x :=
  supported_iff check_875e9e82cd67_35 x
example : tests check_875e9e82cd67_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_875e9e82cd67_37 : Rule := ⟨"875e9e82cd67_37", .criminal, "构成犯罪的"⟩
theorem rule_875e9e82cd67_37 (x : Evidence) :
    review check_875e9e82cd67_37 x = .criminal ↔ supported check_875e9e82cd67_37 x :=
  supported_iff check_875e9e82cd67_37 x
example : tests check_875e9e82cd67_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_3b3cf57934b0_62 : Rule := ⟨"3b3cf57934b0_62", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_3b3cf57934b0_62 (x : Evidence) :
    review check_3b3cf57934b0_62 x = .follow ↔ supported check_3b3cf57934b0_62 x :=
  supported_iff check_3b3cf57934b0_62 x
example : tests check_3b3cf57934b0_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b3cf57934b0_63 : Rule := ⟨"3b3cf57934b0_63", .criminal, "构成犯罪的"⟩
theorem rule_3b3cf57934b0_63 (x : Evidence) :
    review check_3b3cf57934b0_63 x = .criminal ↔ supported check_3b3cf57934b0_63 x :=
  supported_iff check_3b3cf57934b0_63 x
example : tests check_3b3cf57934b0_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9d1e62c7bd2_52 : Rule := ⟨"c9d1e62c7bd2_52", .criminal, "构成犯罪的"⟩
theorem rule_c9d1e62c7bd2_52 (x : Evidence) :
    review check_c9d1e62c7bd2_52 x = .criminal ↔ supported check_c9d1e62c7bd2_52 x :=
  supported_iff check_c9d1e62c7bd2_52 x
example : tests check_c9d1e62c7bd2_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c9d1e62c7bd2_56 : Rule := ⟨"c9d1e62c7bd2_56", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c9d1e62c7bd2_56 (x : Evidence) :
    review check_c9d1e62c7bd2_56 x = .follow ↔ supported check_c9d1e62c7bd2_56 x :=
  supported_iff check_c9d1e62c7bd2_56 x
example : tests check_c9d1e62c7bd2_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69c6da57150c_44 : Rule := ⟨"69c6da57150c_44", .criminal, "构成犯罪的"⟩
theorem rule_69c6da57150c_44 (x : Evidence) :
    review check_69c6da57150c_44 x = .criminal ↔ supported check_69c6da57150c_44 x :=
  supported_iff check_69c6da57150c_44 x
example : tests check_69c6da57150c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_460ad363fe79_48 : Rule := ⟨"460ad363fe79_48", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_460ad363fe79_48 (x : Evidence) :
    review check_460ad363fe79_48 x = .follow ↔ supported check_460ad363fe79_48 x :=
  supported_iff check_460ad363fe79_48 x
example : tests check_460ad363fe79_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e3d0b87b23a_40 : Rule := ⟨"4e3d0b87b23a_40", .criminal, "构成犯罪的"⟩
theorem rule_4e3d0b87b23a_40 (x : Evidence) :
    review check_4e3d0b87b23a_40 x = .criminal ↔ supported check_4e3d0b87b23a_40 x :=
  supported_iff check_4e3d0b87b23a_40 x
example : tests check_4e3d0b87b23a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第四十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_54a1352e089c_40 : Rule := ⟨"54a1352e089c_40", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_54a1352e089c_40 (x : Evidence) :
    review check_54a1352e089c_40 x = .follow ↔ supported check_54a1352e089c_40 x :=
  supported_iff check_54a1352e089c_40 x
example : tests check_54a1352e089c_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54a1352e089c_43 : Rule := ⟨"54a1352e089c_43", .criminal, "构成犯罪的"⟩
theorem rule_54a1352e089c_43 (x : Evidence) :
    review check_54a1352e089c_43 x = .criminal ↔ supported check_54a1352e089c_43 x :=
  supported_iff check_54a1352e089c_43 x
example : tests check_54a1352e089c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa60f12b1b44_34 : Rule := ⟨"fa60f12b1b44_34", .criminal, "构成犯罪的"⟩
theorem rule_fa60f12b1b44_34 (x : Evidence) :
    review check_fa60f12b1b44_34 x = .criminal ↔ supported check_fa60f12b1b44_34 x :=
  supported_iff check_fa60f12b1b44_34 x
example : tests check_fa60f12b1b44_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa60f12b1b44_37 : Rule := ⟨"fa60f12b1b44_37", .criminal, "构成犯罪的"⟩
theorem rule_fa60f12b1b44_37 (x : Evidence) :
    review check_fa60f12b1b44_37 x = .criminal ↔ supported check_fa60f12b1b44_37 x :=
  supported_iff check_fa60f12b1b44_37 x
example : tests check_fa60f12b1b44_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_eec87d4dc73c_57 : Rule := ⟨"eec87d4dc73c_57", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_eec87d4dc73c_57 (x : Evidence) :
    review check_eec87d4dc73c_57 x = .follow ↔ supported check_eec87d4dc73c_57 x :=
  supported_iff check_eec87d4dc73c_57 x
example : tests check_eec87d4dc73c_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f8489137bad8_71 : Rule := ⟨"f8489137bad8_71", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f8489137bad8_71 (x : Evidence) :
    review check_f8489137bad8_71 x = .follow ↔ supported check_f8489137bad8_71 x :=
  supported_iff check_f8489137bad8_71 x
example : tests check_f8489137bad8_71 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de1a15ab58c6_39 : Rule := ⟨"de1a15ab58c6_39", .criminal, "构成犯罪的"⟩
theorem rule_de1a15ab58c6_39 (x : Evidence) :
    review check_de1a15ab58c6_39 x = .criminal ↔ supported check_de1a15ab58c6_39 x :=
  supported_iff check_de1a15ab58c6_39 x
example : tests check_de1a15ab58c6_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de1a15ab58c6_40 : Rule := ⟨"de1a15ab58c6_40", .criminal, "构成犯罪的"⟩
theorem rule_de1a15ab58c6_40 (x : Evidence) :
    review check_de1a15ab58c6_40 x = .criminal ↔ supported check_de1a15ab58c6_40 x :=
  supported_iff check_de1a15ab58c6_40 x
example : tests check_de1a15ab58c6_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_41b71eea06fb_71 : Rule := ⟨"41b71eea06fb_71", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_41b71eea06fb_71 (x : Evidence) :
    review check_41b71eea06fb_71 x = .follow ↔ supported check_41b71eea06fb_71 x :=
  supported_iff check_41b71eea06fb_71 x
example : tests check_41b71eea06fb_71 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41b71eea06fb_74 : Rule := ⟨"41b71eea06fb_74", .criminal, "构成犯罪的"⟩
theorem rule_41b71eea06fb_74 (x : Evidence) :
    review check_41b71eea06fb_74 x = .criminal ↔ supported check_41b71eea06fb_74 x :=
  supported_iff check_41b71eea06fb_74 x
example : tests check_41b71eea06fb_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbe9936eb733_27 : Rule := ⟨"bbe9936eb733_27", .criminal, "构成犯罪的"⟩
theorem rule_bbe9936eb733_27 (x : Evidence) :
    review check_bbe9936eb733_27 x = .criminal ↔ supported check_bbe9936eb733_27 x :=
  supported_iff check_bbe9936eb733_27 x
example : tests check_bbe9936eb733_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d190300b76ac_29 : Rule := ⟨"d190300b76ac_29", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d190300b76ac_29 (x : Evidence) :
    review check_d190300b76ac_29 x = .follow ↔ supported check_d190300b76ac_29 x :=
  supported_iff check_d190300b76ac_29 x
example : tests check_d190300b76ac_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ec83db58aa3_18 : Rule := ⟨"2ec83db58aa3_18", .criminal, "构成犯罪的"⟩
theorem rule_2ec83db58aa3_18 (x : Evidence) :
    review check_2ec83db58aa3_18 x = .criminal ↔ supported check_2ec83db58aa3_18 x :=
  supported_iff check_2ec83db58aa3_18 x
example : tests check_2ec83db58aa3_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2ec83db58aa3_21 : Rule := ⟨"2ec83db58aa3_21", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2ec83db58aa3_21 (x : Evidence) :
    review check_2ec83db58aa3_21 x = .follow ↔ supported check_2ec83db58aa3_21 x :=
  supported_iff check_2ec83db58aa3_21 x
example : tests check_2ec83db58aa3_21 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0b3ea3538ae3_39 : Rule := ⟨"0b3ea3538ae3_39", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_0b3ea3538ae3_39 (x : Evidence) :
    review check_0b3ea3538ae3_39 x = .follow ↔ supported check_0b3ea3538ae3_39 x :=
  supported_iff check_0b3ea3538ae3_39 x
example : tests check_0b3ea3538ae3_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第四十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e334d9eded5e_42 : Rule := ⟨"e334d9eded5e_42", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_e334d9eded5e_42 (x : Evidence) :
    review check_e334d9eded5e_42 x = .criminal ↔ supported check_e334d9eded5e_42 x :=
  supported_iff check_e334d9eded5e_42 x
example : tests check_e334d9eded5e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0173abf23bc5_36 : Rule := ⟨"0173abf23bc5_36", .criminal, "构成犯罪的"⟩
theorem rule_0173abf23bc5_36 (x : Evidence) :
    review check_0173abf23bc5_36 x = .criminal ↔ supported check_0173abf23bc5_36 x :=
  supported_iff check_0173abf23bc5_36 x
example : tests check_0173abf23bc5_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a1f24bec953_45 : Rule := ⟨"5a1f24bec953_45", .criminal, "构成犯罪的"⟩
theorem rule_5a1f24bec953_45 (x : Evidence) :
    review check_5a1f24bec953_45 x = .criminal ↔ supported check_5a1f24bec953_45 x :=
  supported_iff check_5a1f24bec953_45 x
example : tests check_5a1f24bec953_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a1f24bec953_46 : Rule := ⟨"5a1f24bec953_46", .criminal, "构成犯罪的"⟩
theorem rule_5a1f24bec953_46 (x : Evidence) :
    review check_5a1f24bec953_46 x = .criminal ↔ supported check_5a1f24bec953_46 x :=
  supported_iff check_5a1f24bec953_46 x
example : tests check_5a1f24bec953_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa9f1e9728de_20 : Rule := ⟨"fa9f1e9728de_20", .criminal, "构成犯罪的"⟩
theorem rule_fa9f1e9728de_20 (x : Evidence) :
    review check_fa9f1e9728de_20 x = .criminal ↔ supported check_fa9f1e9728de_20 x :=
  supported_iff check_fa9f1e9728de_20 x
example : tests check_fa9f1e9728de_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa9f1e9728de_21 : Rule := ⟨"fa9f1e9728de_21", .criminal, "构成犯罪的"⟩
theorem rule_fa9f1e9728de_21 (x : Evidence) :
    review check_fa9f1e9728de_21 x = .criminal ↔ supported check_fa9f1e9728de_21 x :=
  supported_iff check_fa9f1e9728de_21 x
example : tests check_fa9f1e9728de_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_cf9894ad5548_26 : Rule := ⟨"cf9894ad5548_26", .regulations, "违反本条例规定的行为，法律、法规有规定的"⟩
theorem rule_cf9894ad5548_26 (x : Evidence) :
    review check_cf9894ad5548_26 x = .follow ↔ supported check_cf9894ad5548_26 x :=
  supported_iff check_cf9894ad5548_26 x
example : tests check_cf9894ad5548_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_caffaa55116a_37 : Rule := ⟨"caffaa55116a_37", .criminal, "构成犯罪的"⟩
theorem rule_caffaa55116a_37 (x : Evidence) :
    review check_caffaa55116a_37 x = .criminal ↔ supported check_caffaa55116a_37 x :=
  supported_iff check_caffaa55116a_37 x
example : tests check_caffaa55116a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_94f90ffcbcdb_26 : Rule := ⟨"94f90ffcbcdb_26", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_94f90ffcbcdb_26 (x : Evidence) :
    review check_94f90ffcbcdb_26 x = .follow ↔ supported check_94f90ffcbcdb_26 x :=
  supported_iff check_94f90ffcbcdb_26 x
example : tests check_94f90ffcbcdb_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c49cfdfca5ba_83 : Rule := ⟨"c49cfdfca5ba_83", .criminal, "构成犯罪的"⟩
theorem rule_c49cfdfca5ba_83 (x : Evidence) :
    review check_c49cfdfca5ba_83 x = .criminal ↔ supported check_c49cfdfca5ba_83 x :=
  supported_iff check_c49cfdfca5ba_83 x
example : tests check_c49cfdfca5ba_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第一百零一条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_fc14fff78fca_101 : Rule := ⟨"fc14fff78fca_101", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_fc14fff78fca_101 (x : Evidence) :
    review check_fc14fff78fca_101 x = .follow ↔ supported check_fc14fff78fca_101 x :=
  supported_iff check_fc14fff78fca_101 x
example : tests check_fc14fff78fca_101 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_95d83ec817d1_56 : Rule := ⟨"95d83ec817d1_56", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_95d83ec817d1_56 (x : Evidence) :
    review check_95d83ec817d1_56 x = .follow ↔ supported check_95d83ec817d1_56 x :=
  supported_iff check_95d83ec817d1_56 x
example : tests check_95d83ec817d1_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_818dbe345820_25 : Rule := ⟨"818dbe345820_25", .criminal, "构成犯罪的"⟩
theorem rule_818dbe345820_25 (x : Evidence) :
    review check_818dbe345820_25 x = .criminal ↔ supported check_818dbe345820_25 x :=
  supported_iff check_818dbe345820_25 x
example : tests check_818dbe345820_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_68b2532774be_50 : Rule := ⟨"68b2532774be_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_68b2532774be_50 (x : Evidence) :
    review check_68b2532774be_50 x = .follow ↔ supported check_68b2532774be_50 x :=
  supported_iff check_68b2532774be_50 x
example : tests check_68b2532774be_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第四十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_2ae89507143a_49 : Rule := ⟨"2ae89507143a_49", .judicial, "构成犯罪的"⟩
theorem rule_2ae89507143a_49 (x : Evidence) :
    review check_2ae89507143a_49 x = .judicial ↔ supported check_2ae89507143a_49 x :=
  supported_iff check_2ae89507143a_49 x
example : tests check_2ae89507143a_49 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第五十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_2ae89507143a_50 : Rule := ⟨"2ae89507143a_50", .judicial, "构成犯罪的"⟩
theorem rule_2ae89507143a_50 (x : Evidence) :
    review check_2ae89507143a_50 x = .judicial ↔ supported check_2ae89507143a_50 x :=
  supported_iff check_2ae89507143a_50 x
example : tests check_2ae89507143a_50 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_87c33af3c91a_30 : Rule := ⟨"87c33af3c91a_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_87c33af3c91a_30 (x : Evidence) :
    review check_87c33af3c91a_30 x = .follow ↔ supported check_87c33af3c91a_30 x :=
  supported_iff check_87c33af3c91a_30 x
example : tests check_87c33af3c91a_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69bcf05b0150_29 : Rule := ⟨"69bcf05b0150_29", .criminal, "构成犯罪的"⟩
theorem rule_69bcf05b0150_29 (x : Evidence) :
    review check_69bcf05b0150_29 x = .criminal ↔ supported check_69bcf05b0150_29 x :=
  supported_iff check_69bcf05b0150_29 x
example : tests check_69bcf05b0150_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69bcf05b0150_30 : Rule := ⟨"69bcf05b0150_30", .criminal, "构成犯罪的"⟩
theorem rule_69bcf05b0150_30 (x : Evidence) :
    review check_69bcf05b0150_30 x = .criminal ↔ supported check_69bcf05b0150_30 x :=
  supported_iff check_69bcf05b0150_30 x
example : tests check_69bcf05b0150_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0228fd29d47e_47 : Rule := ⟨"0228fd29d47e_47", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0228fd29d47e_47 (x : Evidence) :
    review check_0228fd29d47e_47 x = .follow ↔ supported check_0228fd29d47e_47 x :=
  supported_iff check_0228fd29d47e_47 x
example : tests check_0228fd29d47e_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff6dbec764d2_24 : Rule := ⟨"ff6dbec764d2_24", .criminal, "构成犯罪的"⟩
theorem rule_ff6dbec764d2_24 (x : Evidence) :
    review check_ff6dbec764d2_24 x = .criminal ↔ supported check_ff6dbec764d2_24 x :=
  supported_iff check_ff6dbec764d2_24 x
example : tests check_ff6dbec764d2_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ebfc8ee6000_32 : Rule := ⟨"9ebfc8ee6000_32", .criminal, "构成犯罪的"⟩
theorem rule_9ebfc8ee6000_32 (x : Evidence) :
    review check_9ebfc8ee6000_32 x = .criminal ↔ supported check_9ebfc8ee6000_32 x :=
  supported_iff check_9ebfc8ee6000_32 x
example : tests check_9ebfc8ee6000_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ebfc8ee6000_36 : Rule := ⟨"9ebfc8ee6000_36", .criminal, "构成犯罪的"⟩
theorem rule_9ebfc8ee6000_36 (x : Evidence) :
    review check_9ebfc8ee6000_36 x = .criminal ↔ supported check_9ebfc8ee6000_36 x :=
  supported_iff check_9ebfc8ee6000_36 x
example : tests check_9ebfc8ee6000_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ebfc8ee6000_37 : Rule := ⟨"9ebfc8ee6000_37", .criminal, "构成犯罪的"⟩
theorem rule_9ebfc8ee6000_37 (x : Evidence) :
    review check_9ebfc8ee6000_37 x = .criminal ↔ supported check_9ebfc8ee6000_37 x :=
  supported_iff check_9ebfc8ee6000_37 x
example : tests check_9ebfc8ee6000_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第七十二条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3442ad3a94db_72 : Rule := ⟨"3442ad3a94db_72", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3442ad3a94db_72 (x : Evidence) :
    review check_3442ad3a94db_72 x = .follow ↔ supported check_3442ad3a94db_72 x :=
  supported_iff check_3442ad3a94db_72 x
example : tests check_3442ad3a94db_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3442ad3a94db_73 : Rule := ⟨"3442ad3a94db_73", .criminal, "构成犯罪的"⟩
theorem rule_3442ad3a94db_73 (x : Evidence) :
    review check_3442ad3a94db_73 x = .criminal ↔ supported check_3442ad3a94db_73 x :=
  supported_iff check_3442ad3a94db_73 x
example : tests check_3442ad3a94db_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十六条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1547c0c6a78f_26 : Rule := ⟨"1547c0c6a78f_26", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_1547c0c6a78f_26 (x : Evidence) :
    review check_1547c0c6a78f_26 x = .judicial ↔ supported check_1547c0c6a78f_26 x :=
  supported_iff check_1547c0c6a78f_26 x
example : tests check_1547c0c6a78f_26 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1547c0c6a78f_27 : Rule := ⟨"1547c0c6a78f_27", .judicial, "构成犯罪的"⟩
theorem rule_1547c0c6a78f_27 (x : Evidence) :
    review check_1547c0c6a78f_27 x = .judicial ↔ supported check_1547c0c6a78f_27 x :=
  supported_iff check_1547c0c6a78f_27 x
example : tests check_1547c0c6a78f_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4be96bf117c6_49 : Rule := ⟨"4be96bf117c6_49", .criminal, "构成犯罪的"⟩
theorem rule_4be96bf117c6_49 (x : Evidence) :
    review check_4be96bf117c6_49 x = .criminal ↔ supported check_4be96bf117c6_49 x :=
  supported_iff check_4be96bf117c6_49 x
example : tests check_4be96bf117c6_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第六十五条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_034771c40f9d_65 : Rule := ⟨"034771c40f9d_65", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_034771c40f9d_65 (x : Evidence) :
    review check_034771c40f9d_65 x = .criminal ↔ supported check_034771c40f9d_65 x :=
  supported_iff check_034771c40f9d_65 x
example : tests check_034771c40f9d_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十六条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1ef748246169_46 : Rule := ⟨"1ef748246169_46", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_1ef748246169_46 (x : Evidence) :
    review check_1ef748246169_46 x = .follow ↔ supported check_1ef748246169_46 x :=
  supported_iff check_1ef748246169_46 x
example : tests check_1ef748246169_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a58e0a5b1a2_38 : Rule := ⟨"4a58e0a5b1a2_38", .criminal, "构成犯罪的"⟩
theorem rule_4a58e0a5b1a2_38 (x : Evidence) :
    review check_4a58e0a5b1a2_38 x = .criminal ↔ supported check_4a58e0a5b1a2_38 x :=
  supported_iff check_4a58e0a5b1a2_38 x
example : tests check_4a58e0a5b1a2_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f870708159c4_56 : Rule := ⟨"f870708159c4_56", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f870708159c4_56 (x : Evidence) :
    review check_f870708159c4_56 x = .follow ↔ supported check_f870708159c4_56 x :=
  supported_iff check_f870708159c4_56 x
example : tests check_f870708159c4_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_5395ba9b949f_49 : Rule := ⟨"5395ba9b949f_49", .judicial, "构成犯罪的"⟩
theorem rule_5395ba9b949f_49 (x : Evidence) :
    review check_5395ba9b949f_49 x = .judicial ↔ supported check_5395ba9b949f_49 x :=
  supported_iff check_5395ba9b949f_49 x
example : tests check_5395ba9b949f_49 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第四十一条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f73a5d331b4b_41 : Rule := ⟨"f73a5d331b4b_41", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_f73a5d331b4b_41 (x : Evidence) :
    review check_f73a5d331b4b_41 x = .criminal ↔ supported check_f73a5d331b4b_41 x :=
  supported_iff check_f73a5d331b4b_41 x
example : tests check_f73a5d331b4b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c156a77d699_69 : Rule := ⟨"1c156a77d699_69", .criminal, "构成犯罪的"⟩
theorem rule_1c156a77d699_69 (x : Evidence) :
    review check_1c156a77d699_69 x = .criminal ↔ supported check_1c156a77d699_69 x :=
  supported_iff check_1c156a77d699_69 x
example : tests check_1c156a77d699_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
