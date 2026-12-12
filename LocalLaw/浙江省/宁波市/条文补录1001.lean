import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12f93dcd5b03_22 : Rule := ⟨"12f93dcd5b03_22", .criminal, "构成犯罪的"⟩
theorem rule_12f93dcd5b03_22 (x : Evidence) :
    review check_12f93dcd5b03_22 x = .criminal ↔ supported check_12f93dcd5b03_22 x :=
  supported_iff check_12f93dcd5b03_22 x
example : tests check_12f93dcd5b03_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c92b2b524862_18 : Rule := ⟨"c92b2b524862_18", .criminal, "构成犯罪的"⟩
theorem rule_c92b2b524862_18 (x : Evidence) :
    review check_c92b2b524862_18 x = .criminal ↔ supported check_c92b2b524862_18 x :=
  supported_iff check_c92b2b524862_18 x
example : tests check_c92b2b524862_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_459260f1d5f9_29 : Rule := ⟨"459260f1d5f9_29", .criminal, "构成犯罪的"⟩
theorem rule_459260f1d5f9_29 (x : Evidence) :
    review check_459260f1d5f9_29 x = .criminal ↔ supported check_459260f1d5f9_29 x :=
  supported_iff check_459260f1d5f9_29 x
example : tests check_459260f1d5f9_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a89cd1c9031c_40 : Rule := ⟨"a89cd1c9031c_40", .criminal, "构成犯罪的"⟩
theorem rule_a89cd1c9031c_40 (x : Evidence) :
    review check_a89cd1c9031c_40 x = .criminal ↔ supported check_a89cd1c9031c_40 x :=
  supported_iff check_a89cd1c9031c_40 x
example : tests check_a89cd1c9031c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_059b6c9e0ed7_35 : Rule := ⟨"059b6c9e0ed7_35", .criminal, "构成犯罪的"⟩
theorem rule_059b6c9e0ed7_35 (x : Evidence) :
    review check_059b6c9e0ed7_35 x = .criminal ↔ supported check_059b6c9e0ed7_35 x :=
  supported_iff check_059b6c9e0ed7_35 x
example : tests check_059b6c9e0ed7_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_724d51797d69_43 : Rule := ⟨"724d51797d69_43", .criminal, "构成犯罪的"⟩
theorem rule_724d51797d69_43 (x : Evidence) :
    review check_724d51797d69_43 x = .criminal ↔ supported check_724d51797d69_43 x :=
  supported_iff check_724d51797d69_43 x
example : tests check_724d51797d69_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第四十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_ee8ab006d478_41 : Rule := ⟨"ee8ab006d478_41", .criminal, "构成犯罪的"⟩
theorem rule_ee8ab006d478_41 (x : Evidence) :
    review check_ee8ab006d478_41 x = .criminal ↔ supported check_ee8ab006d478_41 x :=
  supported_iff check_ee8ab006d478_41 x
example : tests check_ee8ab006d478_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26dac7a75827_46 : Rule := ⟨"26dac7a75827_46", .criminal, "构成犯罪的"⟩
theorem rule_26dac7a75827_46 (x : Evidence) :
    review check_26dac7a75827_46 x = .criminal ↔ supported check_26dac7a75827_46 x :=
  supported_iff check_26dac7a75827_46 x
example : tests check_26dac7a75827_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d7c07634606_36 : Rule := ⟨"5d7c07634606_36", .criminal, "构成犯罪的"⟩
theorem rule_5d7c07634606_36 (x : Evidence) :
    review check_5d7c07634606_36 x = .criminal ↔ supported check_5d7c07634606_36 x :=
  supported_iff check_5d7c07634606_36 x
example : tests check_5d7c07634606_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c395085d9ab_42 : Rule := ⟨"0c395085d9ab_42", .criminal, "构成犯罪的"⟩
theorem rule_0c395085d9ab_42 (x : Evidence) :
    review check_0c395085d9ab_42 x = .criminal ↔ supported check_0c395085d9ab_42 x :=
  supported_iff check_0c395085d9ab_42 x
example : tests check_0c395085d9ab_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c395085d9ab_44 : Rule := ⟨"0c395085d9ab_44", .criminal, "构成犯罪的"⟩
theorem rule_0c395085d9ab_44 (x : Evidence) :
    review check_0c395085d9ab_44 x = .criminal ↔ supported check_0c395085d9ab_44 x :=
  supported_iff check_0c395085d9ab_44 x
example : tests check_0c395085d9ab_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a100655474b_23 : Rule := ⟨"8a100655474b_23", .criminal, "构成犯罪的"⟩
theorem rule_8a100655474b_23 (x : Evidence) :
    review check_8a100655474b_23 x = .criminal ↔ supported check_8a100655474b_23 x :=
  supported_iff check_8a100655474b_23 x
example : tests check_8a100655474b_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a100655474b_25 : Rule := ⟨"8a100655474b_25", .criminal, "构成犯罪的"⟩
theorem rule_8a100655474b_25 (x : Evidence) :
    review check_8a100655474b_25 x = .criminal ↔ supported check_8a100655474b_25 x :=
  supported_iff check_8a100655474b_25 x
example : tests check_8a100655474b_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_51ede8742c23_25 : Rule := ⟨"51ede8742c23_25", .regulations, "法律、法规另有规定的"⟩
theorem rule_51ede8742c23_25 (x : Evidence) :
    review check_51ede8742c23_25 x = .follow ↔ supported check_51ede8742c23_25 x :=
  supported_iff check_51ede8742c23_25 x
example : tests check_51ede8742c23_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3235b669d0ec_45 : Rule := ⟨"3235b669d0ec_45", .criminal, "构成犯罪的"⟩
theorem rule_3235b669d0ec_45 (x : Evidence) :
    review check_3235b669d0ec_45 x = .criminal ↔ supported check_3235b669d0ec_45 x :=
  supported_iff check_3235b669d0ec_45 x
example : tests check_3235b669d0ec_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50d1ce11ad48_41 : Rule := ⟨"50d1ce11ad48_41", .criminal, "构成犯罪的"⟩
theorem rule_50d1ce11ad48_41 (x : Evidence) :
    review check_50d1ce11ad48_41 x = .criminal ↔ supported check_50d1ce11ad48_41 x :=
  supported_iff check_50d1ce11ad48_41 x
example : tests check_50d1ce11ad48_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50d1ce11ad48_42 : Rule := ⟨"50d1ce11ad48_42", .criminal, "构成犯罪的"⟩
theorem rule_50d1ce11ad48_42 (x : Evidence) :
    review check_50d1ce11ad48_42 x = .criminal ↔ supported check_50d1ce11ad48_42 x :=
  supported_iff check_50d1ce11ad48_42 x
example : tests check_50d1ce11ad48_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2106932b6914_59 : Rule := ⟨"2106932b6914_59", .criminal, "构成犯罪的"⟩
theorem rule_2106932b6914_59 (x : Evidence) :
    review check_2106932b6914_59 x = .criminal ↔ supported check_2106932b6914_59 x :=
  supported_iff check_2106932b6914_59 x
example : tests check_2106932b6914_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2106932b6914_61 : Rule := ⟨"2106932b6914_61", .criminal, "构成犯罪的"⟩
theorem rule_2106932b6914_61 (x : Evidence) :
    review check_2106932b6914_61 x = .criminal ↔ supported check_2106932b6914_61 x :=
  supported_iff check_2106932b6914_61 x
example : tests check_2106932b6914_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f29068d5e79f_54 : Rule := ⟨"f29068d5e79f_54", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f29068d5e79f_54 (x : Evidence) :
    review check_f29068d5e79f_54 x = .follow ↔ supported check_f29068d5e79f_54 x :=
  supported_iff check_f29068d5e79f_54 x
example : tests check_f29068d5e79f_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff74d3ef57ae_48 : Rule := ⟨"ff74d3ef57ae_48", .criminal, "构成犯罪的"⟩
theorem rule_ff74d3ef57ae_48 (x : Evidence) :
    review check_ff74d3ef57ae_48 x = .criminal ↔ supported check_ff74d3ef57ae_48 x :=
  supported_iff check_ff74d3ef57ae_48 x
example : tests check_ff74d3ef57ae_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32273f68a95a_52 : Rule := ⟨"32273f68a95a_52", .criminal, "构成犯罪的"⟩
theorem rule_32273f68a95a_52 (x : Evidence) :
    review check_32273f68a95a_52 x = .criminal ↔ supported check_32273f68a95a_52 x :=
  supported_iff check_32273f68a95a_52 x
example : tests check_32273f68a95a_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32273f68a95a_64 : Rule := ⟨"32273f68a95a_64", .criminal, "构成犯罪的"⟩
theorem rule_32273f68a95a_64 (x : Evidence) :
    review check_32273f68a95a_64 x = .criminal ↔ supported check_32273f68a95a_64 x :=
  supported_iff check_32273f68a95a_64 x
example : tests check_32273f68a95a_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7fec29b3729d_49 : Rule := ⟨"7fec29b3729d_49", .criminal, "构成犯罪的"⟩
theorem rule_7fec29b3729d_49 (x : Evidence) :
    review check_7fec29b3729d_49 x = .criminal ↔ supported check_7fec29b3729d_49 x :=
  supported_iff check_7fec29b3729d_49 x
example : tests check_7fec29b3729d_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0bbd11e06a9_43 : Rule := ⟨"d0bbd11e06a9_43", .criminal, "构成犯罪的"⟩
theorem rule_d0bbd11e06a9_43 (x : Evidence) :
    review check_d0bbd11e06a9_43 x = .criminal ↔ supported check_d0bbd11e06a9_43 x :=
  supported_iff check_d0bbd11e06a9_43 x
example : tests check_d0bbd11e06a9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0bbd11e06a9_44 : Rule := ⟨"d0bbd11e06a9_44", .criminal, "构成犯罪的"⟩
theorem rule_d0bbd11e06a9_44 (x : Evidence) :
    review check_d0bbd11e06a9_44 x = .criminal ↔ supported check_d0bbd11e06a9_44 x :=
  supported_iff check_d0bbd11e06a9_44 x
example : tests check_d0bbd11e06a9_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ee6df81f37b6_39 : Rule := ⟨"ee6df81f37b6_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ee6df81f37b6_39 (x : Evidence) :
    review check_ee6df81f37b6_39 x = .follow ↔ supported check_ee6df81f37b6_39 x :=
  supported_iff check_ee6df81f37b6_39 x
example : tests check_ee6df81f37b6_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_832f856add25_28 : Rule := ⟨"832f856add25_28", .criminal, "构成犯罪的"⟩
theorem rule_832f856add25_28 (x : Evidence) :
    review check_832f856add25_28 x = .criminal ↔ supported check_832f856add25_28 x :=
  supported_iff check_832f856add25_28 x
example : tests check_832f856add25_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df9634484fae_72 : Rule := ⟨"df9634484fae_72", .criminal, "构成犯罪的"⟩
theorem rule_df9634484fae_72 (x : Evidence) :
    review check_df9634484fae_72 x = .criminal ↔ supported check_df9634484fae_72 x :=
  supported_iff check_df9634484fae_72 x
example : tests check_df9634484fae_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9814042bbfa_51 : Rule := ⟨"d9814042bbfa_51", .criminal, "构成犯罪的"⟩
theorem rule_d9814042bbfa_51 (x : Evidence) :
    review check_d9814042bbfa_51 x = .criminal ↔ supported check_d9814042bbfa_51 x :=
  supported_iff check_d9814042bbfa_51 x
example : tests check_d9814042bbfa_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_645e77e2a964_33 : Rule := ⟨"645e77e2a964_33", .criminal, "构成犯罪的"⟩
theorem rule_645e77e2a964_33 (x : Evidence) :
    review check_645e77e2a964_33 x = .criminal ↔ supported check_645e77e2a964_33 x :=
  supported_iff check_645e77e2a964_33 x
example : tests check_645e77e2a964_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d7238f19493_37 : Rule := ⟨"8d7238f19493_37", .criminal, "构成犯罪的"⟩
theorem rule_8d7238f19493_37 (x : Evidence) :
    review check_8d7238f19493_37 x = .criminal ↔ supported check_8d7238f19493_37 x :=
  supported_iff check_8d7238f19493_37 x
example : tests check_8d7238f19493_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_985123821291_22 : Rule := ⟨"985123821291_22", .judicial, "构成犯罪的"⟩
theorem rule_985123821291_22 (x : Evidence) :
    review check_985123821291_22 x = .judicial ↔ supported check_985123821291_22 x :=
  supported_iff check_985123821291_22 x
example : tests check_985123821291_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c76c2ac3b521_41 : Rule := ⟨"c76c2ac3b521_41", .criminal, "构成犯罪的"⟩
theorem rule_c76c2ac3b521_41 (x : Evidence) :
    review check_c76c2ac3b521_41 x = .criminal ↔ supported check_c76c2ac3b521_41 x :=
  supported_iff check_c76c2ac3b521_41 x
example : tests check_c76c2ac3b521_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d78dbc6c625a_28 : Rule := ⟨"d78dbc6c625a_28", .criminal, "构成犯罪的"⟩
theorem rule_d78dbc6c625a_28 (x : Evidence) :
    review check_d78dbc6c625a_28 x = .criminal ↔ supported check_d78dbc6c625a_28 x :=
  supported_iff check_d78dbc6c625a_28 x
example : tests check_d78dbc6c625a_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第二十五条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0620c51a80d2_25 : Rule := ⟨"0620c51a80d2_25", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_0620c51a80d2_25 (x : Evidence) :
    review check_0620c51a80d2_25 x = .criminal ↔ supported check_0620c51a80d2_25 x :=
  supported_iff check_0620c51a80d2_25 x
example : tests check_0620c51a80d2_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3973bc4a6843_33 : Rule := ⟨"3973bc4a6843_33", .criminal, "构成犯罪的"⟩
theorem rule_3973bc4a6843_33 (x : Evidence) :
    review check_3973bc4a6843_33 x = .criminal ↔ supported check_3973bc4a6843_33 x :=
  supported_iff check_3973bc4a6843_33 x
example : tests check_3973bc4a6843_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9bcf2b6665a_31 : Rule := ⟨"f9bcf2b6665a_31", .criminal, "构成犯罪的"⟩
theorem rule_f9bcf2b6665a_31 (x : Evidence) :
    review check_f9bcf2b6665a_31 x = .criminal ↔ supported check_f9bcf2b6665a_31 x :=
  supported_iff check_f9bcf2b6665a_31 x
example : tests check_f9bcf2b6665a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cae32e0732e_43 : Rule := ⟨"3cae32e0732e_43", .criminal, "构成犯罪的"⟩
theorem rule_3cae32e0732e_43 (x : Evidence) :
    review check_3cae32e0732e_43 x = .criminal ↔ supported check_3cae32e0732e_43 x :=
  supported_iff check_3cae32e0732e_43 x
example : tests check_3cae32e0732e_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cae32e0732e_44 : Rule := ⟨"3cae32e0732e_44", .criminal, "构成犯罪的"⟩
theorem rule_3cae32e0732e_44 (x : Evidence) :
    review check_3cae32e0732e_44 x = .criminal ↔ supported check_3cae32e0732e_44 x :=
  supported_iff check_3cae32e0732e_44 x
example : tests check_3cae32e0732e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ee3c60b51c1_39 : Rule := ⟨"3ee3c60b51c1_39", .criminal, "构成犯罪的"⟩
theorem rule_3ee3c60b51c1_39 (x : Evidence) :
    review check_3ee3c60b51c1_39 x = .criminal ↔ supported check_3ee3c60b51c1_39 x :=
  supported_iff check_3ee3c60b51c1_39 x
example : tests check_3ee3c60b51c1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_684860845023_37 : Rule := ⟨"684860845023_37", .criminal, "构成犯罪的"⟩
theorem rule_684860845023_37 (x : Evidence) :
    review check_684860845023_37 x = .criminal ↔ supported check_684860845023_37 x :=
  supported_iff check_684860845023_37 x
example : tests check_684860845023_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6189c2d16e07_28 : Rule := ⟨"6189c2d16e07_28", .criminal, "构成犯罪的"⟩
theorem rule_6189c2d16e07_28 (x : Evidence) :
    review check_6189c2d16e07_28 x = .criminal ↔ supported check_6189c2d16e07_28 x :=
  supported_iff check_6189c2d16e07_28 x
example : tests check_6189c2d16e07_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2acdb610d04e_36 : Rule := ⟨"2acdb610d04e_36", .criminal, "构成犯罪的"⟩
theorem rule_2acdb610d04e_36 (x : Evidence) :
    review check_2acdb610d04e_36 x = .criminal ↔ supported check_2acdb610d04e_36 x :=
  supported_iff check_2acdb610d04e_36 x
example : tests check_2acdb610d04e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60c958db5407_40 : Rule := ⟨"60c958db5407_40", .criminal, "构成犯罪的"⟩
theorem rule_60c958db5407_40 (x : Evidence) :
    review check_60c958db5407_40 x = .criminal ↔ supported check_60c958db5407_40 x :=
  supported_iff check_60c958db5407_40 x
example : tests check_60c958db5407_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37398e1d1bef_48 : Rule := ⟨"37398e1d1bef_48", .criminal, "构成犯罪的"⟩
theorem rule_37398e1d1bef_48 (x : Evidence) :
    review check_37398e1d1bef_48 x = .criminal ↔ supported check_37398e1d1bef_48 x :=
  supported_iff check_37398e1d1bef_48 x
example : tests check_37398e1d1bef_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e866cfd8a3b3_17 : Rule := ⟨"e866cfd8a3b3_17", .criminal, "构成犯罪的"⟩
theorem rule_e866cfd8a3b3_17 (x : Evidence) :
    review check_e866cfd8a3b3_17 x = .criminal ↔ supported check_e866cfd8a3b3_17 x :=
  supported_iff check_e866cfd8a3b3_17 x
example : tests check_e866cfd8a3b3_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1787aa1f89ec_47 : Rule := ⟨"1787aa1f89ec_47", .criminal, "构成犯罪的"⟩
theorem rule_1787aa1f89ec_47 (x : Evidence) :
    review check_1787aa1f89ec_47 x = .criminal ↔ supported check_1787aa1f89ec_47 x :=
  supported_iff check_1787aa1f89ec_47 x
example : tests check_1787aa1f89ec_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b3b24247644_22 : Rule := ⟨"9b3b24247644_22", .criminal, "构成犯罪的"⟩
theorem rule_9b3b24247644_22 (x : Evidence) :
    review check_9b3b24247644_22 x = .criminal ↔ supported check_9b3b24247644_22 x :=
  supported_iff check_9b3b24247644_22 x
example : tests check_9b3b24247644_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80df588a594a_38 : Rule := ⟨"80df588a594a_38", .criminal, "构成犯罪的"⟩
theorem rule_80df588a594a_38 (x : Evidence) :
    review check_80df588a594a_38 x = .criminal ↔ supported check_80df588a594a_38 x :=
  supported_iff check_80df588a594a_38 x
example : tests check_80df588a594a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a390109c28f6_19 : Rule := ⟨"a390109c28f6_19", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a390109c28f6_19 (x : Evidence) :
    review check_a390109c28f6_19 x = .follow ↔ supported check_a390109c28f6_19 x :=
  supported_iff check_a390109c28f6_19 x
example : tests check_a390109c28f6_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
