import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63739f6a5d7f_61 : Rule := ⟨"63739f6a5d7f_61", .criminal, "构成犯罪的"⟩
theorem rule_63739f6a5d7f_61 (x : Evidence) :
    review check_63739f6a5d7f_61 x = .criminal ↔ supported check_63739f6a5d7f_61 x :=
  supported_iff check_63739f6a5d7f_61 x
example : tests check_63739f6a5d7f_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f22978287496_43 : Rule := ⟨"f22978287496_43", .criminal, "构成犯罪的"⟩
theorem rule_f22978287496_43 (x : Evidence) :
    review check_f22978287496_43 x = .criminal ↔ supported check_f22978287496_43 x :=
  supported_iff check_f22978287496_43 x
example : tests check_f22978287496_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5800c291cb21_52 : Rule := ⟨"5800c291cb21_52", .criminal, "构成犯罪的"⟩
theorem rule_5800c291cb21_52 (x : Evidence) :
    review check_5800c291cb21_52 x = .criminal ↔ supported check_5800c291cb21_52 x :=
  supported_iff check_5800c291cb21_52 x
example : tests check_5800c291cb21_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d6f0502d85c_41 : Rule := ⟨"2d6f0502d85c_41", .criminal, "构成犯罪的"⟩
theorem rule_2d6f0502d85c_41 (x : Evidence) :
    review check_2d6f0502d85c_41 x = .criminal ↔ supported check_2d6f0502d85c_41 x :=
  supported_iff check_2d6f0502d85c_41 x
example : tests check_2d6f0502d85c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第三十二条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4a6dbf91c731_32 : Rule := ⟨"4a6dbf91c731_32", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_4a6dbf91c731_32 (x : Evidence) :
    review check_4a6dbf91c731_32 x = .follow ↔ supported check_4a6dbf91c731_32 x :=
  supported_iff check_4a6dbf91c731_32 x
example : tests check_4a6dbf91c731_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第三十九条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_4a6dbf91c731_39 : Rule := ⟨"4a6dbf91c731_39", .criminal, "构成犯罪的"⟩
theorem rule_4a6dbf91c731_39 (x : Evidence) :
    review check_4a6dbf91c731_39 x = .criminal ↔ supported check_4a6dbf91c731_39 x :=
  supported_iff check_4a6dbf91c731_39 x
example : tests check_4a6dbf91c731_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第二十二条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ac4325271650_22 : Rule := ⟨"ac4325271650_22", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_ac4325271650_22 (x : Evidence) :
    review check_ac4325271650_22 x = .follow ↔ supported check_ac4325271650_22 x :=
  supported_iff check_ac4325271650_22 x
example : tests check_ac4325271650_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac4325271650_26 : Rule := ⟨"ac4325271650_26", .criminal, "构成犯罪的"⟩
theorem rule_ac4325271650_26 (x : Evidence) :
    review check_ac4325271650_26 x = .criminal ↔ supported check_ac4325271650_26 x :=
  supported_iff check_ac4325271650_26 x
example : tests check_ac4325271650_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9391715c42a3_25 : Rule := ⟨"9391715c42a3_25", .criminal, "构成犯罪的"⟩
theorem rule_9391715c42a3_25 (x : Evidence) :
    review check_9391715c42a3_25 x = .criminal ↔ supported check_9391715c42a3_25 x :=
  supported_iff check_9391715c42a3_25 x
example : tests check_9391715c42a3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e810d1c5a589_30 : Rule := ⟨"e810d1c5a589_30", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_e810d1c5a589_30 (x : Evidence) :
    review check_e810d1c5a589_30 x = .follow ↔ supported check_e810d1c5a589_30 x :=
  supported_iff check_e810d1c5a589_30 x
example : tests check_e810d1c5a589_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e810d1c5a589_34 : Rule := ⟨"e810d1c5a589_34", .criminal, "构成犯罪的"⟩
theorem rule_e810d1c5a589_34 (x : Evidence) :
    review check_e810d1c5a589_34 x = .criminal ↔ supported check_e810d1c5a589_34 x :=
  supported_iff check_e810d1c5a589_34 x
example : tests check_e810d1c5a589_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e810d1c5a589_35 : Rule := ⟨"e810d1c5a589_35", .criminal, "构成犯罪的"⟩
theorem rule_e810d1c5a589_35 (x : Evidence) :
    review check_e810d1c5a589_35 x = .criminal ↔ supported check_e810d1c5a589_35 x :=
  supported_iff check_e810d1c5a589_35 x
example : tests check_e810d1c5a589_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75f9b2eea2da_45 : Rule := ⟨"75f9b2eea2da_45", .criminal, "构成犯罪的"⟩
theorem rule_75f9b2eea2da_45 (x : Evidence) :
    review check_75f9b2eea2da_45 x = .criminal ↔ supported check_75f9b2eea2da_45 x :=
  supported_iff check_75f9b2eea2da_45 x
example : tests check_75f9b2eea2da_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1fafba5e8d3_39 : Rule := ⟨"f1fafba5e8d3_39", .criminal, "构成犯罪的"⟩
theorem rule_f1fafba5e8d3_39 (x : Evidence) :
    review check_f1fafba5e8d3_39 x = .criminal ↔ supported check_f1fafba5e8d3_39 x :=
  supported_iff check_f1fafba5e8d3_39 x
example : tests check_f1fafba5e8d3_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_597826c4111f_52 : Rule := ⟨"597826c4111f_52", .criminal, "构成犯罪的"⟩
theorem rule_597826c4111f_52 (x : Evidence) :
    review check_597826c4111f_52 x = .criminal ↔ supported check_597826c4111f_52 x :=
  supported_iff check_597826c4111f_52 x
example : tests check_597826c4111f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_018d9e7c0ba6_27 : Rule := ⟨"018d9e7c0ba6_27", .criminal, "构成犯罪的"⟩
theorem rule_018d9e7c0ba6_27 (x : Evidence) :
    review check_018d9e7c0ba6_27 x = .criminal ↔ supported check_018d9e7c0ba6_27 x :=
  supported_iff check_018d9e7c0ba6_27 x
example : tests check_018d9e7c0ba6_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b42f313ba9f_25 : Rule := ⟨"2b42f313ba9f_25", .criminal, "构成犯罪的"⟩
theorem rule_2b42f313ba9f_25 (x : Evidence) :
    review check_2b42f313ba9f_25 x = .criminal ↔ supported check_2b42f313ba9f_25 x :=
  supported_iff check_2b42f313ba9f_25 x
example : tests check_2b42f313ba9f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1de956f4ed7_60 : Rule := ⟨"c1de956f4ed7_60", .criminal, "构成犯罪的"⟩
theorem rule_c1de956f4ed7_60 (x : Evidence) :
    review check_c1de956f4ed7_60 x = .criminal ↔ supported check_c1de956f4ed7_60 x :=
  supported_iff check_c1de956f4ed7_60 x
example : tests check_c1de956f4ed7_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9da8cd4ec11_57 : Rule := ⟨"f9da8cd4ec11_57", .criminal, "构成犯罪的"⟩
theorem rule_f9da8cd4ec11_57 (x : Evidence) :
    review check_f9da8cd4ec11_57 x = .criminal ↔ supported check_f9da8cd4ec11_57 x :=
  supported_iff check_f9da8cd4ec11_57 x
example : tests check_f9da8cd4ec11_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_148d9875ddd9_48 : Rule := ⟨"148d9875ddd9_48", .criminal, "构成犯罪的"⟩
theorem rule_148d9875ddd9_48 (x : Evidence) :
    review check_148d9875ddd9_48 x = .criminal ↔ supported check_148d9875ddd9_48 x :=
  supported_iff check_148d9875ddd9_48 x
example : tests check_148d9875ddd9_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_902c95b2f951_41 : Rule := ⟨"902c95b2f951_41", .criminal, "构成犯罪的"⟩
theorem rule_902c95b2f951_41 (x : Evidence) :
    review check_902c95b2f951_41 x = .criminal ↔ supported check_902c95b2f951_41 x :=
  supported_iff check_902c95b2f951_41 x
example : tests check_902c95b2f951_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
