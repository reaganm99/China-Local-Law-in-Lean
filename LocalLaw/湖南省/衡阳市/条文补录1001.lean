import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0208da6facf8_15 : Rule := ⟨"0208da6facf8_15", .criminal, "构成犯罪的"⟩
theorem rule_0208da6facf8_15 (x : Evidence) :
    review check_0208da6facf8_15 x = .criminal ↔ supported check_0208da6facf8_15 x :=
  supported_iff check_0208da6facf8_15 x
example : tests check_0208da6facf8_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92fda7f46466_8 : Rule := ⟨"92fda7f46466_8", .criminal, "构成犯罪的"⟩
theorem rule_92fda7f46466_8 (x : Evidence) :
    review check_92fda7f46466_8 x = .criminal ↔ supported check_92fda7f46466_8 x :=
  supported_iff check_92fda7f46466_8 x
example : tests check_92fda7f46466_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92fda7f46466_11 : Rule := ⟨"92fda7f46466_11", .criminal, "构成犯罪的"⟩
theorem rule_92fda7f46466_11 (x : Evidence) :
    review check_92fda7f46466_11 x = .criminal ↔ supported check_92fda7f46466_11 x :=
  supported_iff check_92fda7f46466_11 x
example : tests check_92fda7f46466_11 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9b303518fd9_23 : Rule := ⟨"d9b303518fd9_23", .criminal, "构成犯罪的"⟩
theorem rule_d9b303518fd9_23 (x : Evidence) :
    review check_d9b303518fd9_23 x = .criminal ↔ supported check_d9b303518fd9_23 x :=
  supported_iff check_d9b303518fd9_23 x
example : tests check_d9b303518fd9_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_200235256754_22 : Rule := ⟨"200235256754_22", .criminal, "构成犯罪的"⟩
theorem rule_200235256754_22 (x : Evidence) :
    review check_200235256754_22 x = .criminal ↔ supported check_200235256754_22 x :=
  supported_iff check_200235256754_22 x
example : tests check_200235256754_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9713ae27cae4_32 : Rule := ⟨"9713ae27cae4_32", .criminal, "构成犯罪的"⟩
theorem rule_9713ae27cae4_32 (x : Evidence) :
    review check_9713ae27cae4_32 x = .criminal ↔ supported check_9713ae27cae4_32 x :=
  supported_iff check_9713ae27cae4_32 x
example : tests check_9713ae27cae4_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_691de0cbc7a1_26 : Rule := ⟨"691de0cbc7a1_26", .criminal, "构成犯罪的"⟩
theorem rule_691de0cbc7a1_26 (x : Evidence) :
    review check_691de0cbc7a1_26 x = .criminal ↔ supported check_691de0cbc7a1_26 x :=
  supported_iff check_691de0cbc7a1_26 x
example : tests check_691de0cbc7a1_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十七条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_691de0cbc7a1_27 : Rule := ⟨"691de0cbc7a1_27", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_691de0cbc7a1_27 (x : Evidence) :
    review check_691de0cbc7a1_27 x = .follow ↔ supported check_691de0cbc7a1_27 x :=
  supported_iff check_691de0cbc7a1_27 x
example : tests check_691de0cbc7a1_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0fa6217eeb6c_24 : Rule := ⟨"0fa6217eeb6c_24", .criminal, "构成犯罪的"⟩
theorem rule_0fa6217eeb6c_24 (x : Evidence) :
    review check_0fa6217eeb6c_24 x = .criminal ↔ supported check_0fa6217eeb6c_24 x :=
  supported_iff check_0fa6217eeb6c_24 x
example : tests check_0fa6217eeb6c_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c08062ae83b_32 : Rule := ⟨"5c08062ae83b_32", .criminal, "构成犯罪的"⟩
theorem rule_5c08062ae83b_32 (x : Evidence) :
    review check_5c08062ae83b_32 x = .criminal ↔ supported check_5c08062ae83b_32 x :=
  supported_iff check_5c08062ae83b_32 x
example : tests check_5c08062ae83b_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6354d1eb0403_35 : Rule := ⟨"6354d1eb0403_35", .criminal, "构成犯罪的"⟩
theorem rule_6354d1eb0403_35 (x : Evidence) :
    review check_6354d1eb0403_35 x = .criminal ↔ supported check_6354d1eb0403_35 x :=
  supported_iff check_6354d1eb0403_35 x
example : tests check_6354d1eb0403_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f325bef89f7_21 : Rule := ⟨"5f325bef89f7_21", .criminal, "构成犯罪的"⟩
theorem rule_5f325bef89f7_21 (x : Evidence) :
    review check_5f325bef89f7_21 x = .criminal ↔ supported check_5f325bef89f7_21 x :=
  supported_iff check_5f325bef89f7_21 x
example : tests check_5f325bef89f7_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb257f50462f_23 : Rule := ⟨"bb257f50462f_23", .criminal, "构成犯罪的"⟩
theorem rule_bb257f50462f_23 (x : Evidence) :
    review check_bb257f50462f_23 x = .criminal ↔ supported check_bb257f50462f_23 x :=
  supported_iff check_bb257f50462f_23 x
example : tests check_bb257f50462f_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
