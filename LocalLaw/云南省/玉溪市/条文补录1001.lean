import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2d4b794c1475_45 : Rule := ⟨"2d4b794c1475_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2d4b794c1475_45 (x : Evidence) :
    review check_2d4b794c1475_45 x = .follow ↔ supported check_2d4b794c1475_45 x :=
  supported_iff check_2d4b794c1475_45 x
example : tests check_2d4b794c1475_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf961083adc0_39 : Rule := ⟨"bf961083adc0_39", .criminal, "构成犯罪的"⟩
theorem rule_bf961083adc0_39 (x : Evidence) :
    review check_bf961083adc0_39 x = .criminal ↔ supported check_bf961083adc0_39 x :=
  supported_iff check_bf961083adc0_39 x
example : tests check_bf961083adc0_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_841d63c6c2e1_30 : Rule := ⟨"841d63c6c2e1_30", .criminal, "构成犯罪的"⟩
theorem rule_841d63c6c2e1_30 (x : Evidence) :
    review check_841d63c6c2e1_30 x = .criminal ↔ supported check_841d63c6c2e1_30 x :=
  supported_iff check_841d63c6c2e1_30 x
example : tests check_841d63c6c2e1_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebc49b155cab_35 : Rule := ⟨"ebc49b155cab_35", .criminal, "构成犯罪的"⟩
theorem rule_ebc49b155cab_35 (x : Evidence) :
    review check_ebc49b155cab_35 x = .criminal ↔ supported check_ebc49b155cab_35 x :=
  supported_iff check_ebc49b155cab_35 x
example : tests check_ebc49b155cab_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebc49b155cab_36 : Rule := ⟨"ebc49b155cab_36", .criminal, "构成犯罪的"⟩
theorem rule_ebc49b155cab_36 (x : Evidence) :
    review check_ebc49b155cab_36 x = .criminal ↔ supported check_ebc49b155cab_36 x :=
  supported_iff check_ebc49b155cab_36 x
example : tests check_ebc49b155cab_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0fb1064fbee3_42 : Rule := ⟨"0fb1064fbee3_42", .criminal, "构成犯罪的"⟩
theorem rule_0fb1064fbee3_42 (x : Evidence) :
    review check_0fb1064fbee3_42 x = .criminal ↔ supported check_0fb1064fbee3_42 x :=
  supported_iff check_0fb1064fbee3_42 x
example : tests check_0fb1064fbee3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa6ea792ce09_16 : Rule := ⟨"aa6ea792ce09_16", .criminal, "构成犯罪的"⟩
theorem rule_aa6ea792ce09_16 (x : Evidence) :
    review check_aa6ea792ce09_16 x = .criminal ↔ supported check_aa6ea792ce09_16 x :=
  supported_iff check_aa6ea792ce09_16 x
example : tests check_aa6ea792ce09_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_aa6ea792ce09_18 : Rule := ⟨"aa6ea792ce09_18", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_aa6ea792ce09_18 (x : Evidence) :
    review check_aa6ea792ce09_18 x = .follow ↔ supported check_aa6ea792ce09_18 x :=
  supported_iff check_aa6ea792ce09_18 x
example : tests check_aa6ea792ce09_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6b0a80e7f27c_28 : Rule := ⟨"6b0a80e7f27c_28", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_6b0a80e7f27c_28 (x : Evidence) :
    review check_6b0a80e7f27c_28 x = .follow ↔ supported check_6b0a80e7f27c_28 x :=
  supported_iff check_6b0a80e7f27c_28 x
example : tests check_6b0a80e7f27c_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db6e3f0fe175_31 : Rule := ⟨"db6e3f0fe175_31", .criminal, "构成犯罪的"⟩
theorem rule_db6e3f0fe175_31 (x : Evidence) :
    review check_db6e3f0fe175_31 x = .criminal ↔ supported check_db6e3f0fe175_31 x :=
  supported_iff check_db6e3f0fe175_31 x
example : tests check_db6e3f0fe175_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5db6512e4cd0_38 : Rule := ⟨"5db6512e4cd0_38", .criminal, "构成犯罪的"⟩
theorem rule_5db6512e4cd0_38 (x : Evidence) :
    review check_5db6512e4cd0_38 x = .criminal ↔ supported check_5db6512e4cd0_38 x :=
  supported_iff check_5db6512e4cd0_38 x
example : tests check_5db6512e4cd0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5db6512e4cd0_39 : Rule := ⟨"5db6512e4cd0_39", .criminal, "构成犯罪的"⟩
theorem rule_5db6512e4cd0_39 (x : Evidence) :
    review check_5db6512e4cd0_39 x = .criminal ↔ supported check_5db6512e4cd0_39 x :=
  supported_iff check_5db6512e4cd0_39 x
example : tests check_5db6512e4cd0_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5db6512e4cd0_44 : Rule := ⟨"5db6512e4cd0_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_5db6512e4cd0_44 (x : Evidence) :
    review check_5db6512e4cd0_44 x = .follow ↔ supported check_5db6512e4cd0_44 x :=
  supported_iff check_5db6512e4cd0_44 x
example : tests check_5db6512e4cd0_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
