import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_01e2342ef382_29 : Rule := ⟨"01e2342ef382_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_01e2342ef382_29 (x : Evidence) :
    review check_01e2342ef382_29 x = .follow ↔ supported check_01e2342ef382_29 x :=
  supported_iff check_01e2342ef382_29 x
example : tests check_01e2342ef382_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_745aa61d92a0_38 : Rule := ⟨"745aa61d92a0_38", .criminal, "构成犯罪的"⟩
theorem rule_745aa61d92a0_38 (x : Evidence) :
    review check_745aa61d92a0_38 x = .criminal ↔ supported check_745aa61d92a0_38 x :=
  supported_iff check_745aa61d92a0_38 x
example : tests check_745aa61d92a0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_21f5f5333ce7_36 : Rule := ⟨"21f5f5333ce7_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_21f5f5333ce7_36 (x : Evidence) :
    review check_21f5f5333ce7_36 x = .follow ↔ supported check_21f5f5333ce7_36 x :=
  supported_iff check_21f5f5333ce7_36 x
example : tests check_21f5f5333ce7_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第二十三条（节选）　违反本条例规定，法律、法规已经有法律责任规定的，从其规定。
法律法规转致
-/
def check_8c644459e7ab_23 : Rule := ⟨"8c644459e7ab_23", .regulations, "违反本条例规定，法律、法规已经有法律责任规定的"⟩
theorem rule_8c644459e7ab_23 (x : Evidence) :
    review check_8c644459e7ab_23 x = .follow ↔ supported check_8c644459e7ab_23 x :=
  supported_iff check_8c644459e7ab_23 x
example : tests check_8c644459e7ab_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c644459e7ab_32 : Rule := ⟨"8c644459e7ab_32", .criminal, "构成犯罪的"⟩
theorem rule_8c644459e7ab_32 (x : Evidence) :
    review check_8c644459e7ab_32 x = .criminal ↔ supported check_8c644459e7ab_32 x :=
  supported_iff check_8c644459e7ab_32 x
example : tests check_8c644459e7ab_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第九条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_72284afa040c_9 : Rule := ⟨"72284afa040c_9", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_72284afa040c_9 (x : Evidence) :
    review check_72284afa040c_9 x = .follow ↔ supported check_72284afa040c_9 x :=
  supported_iff check_72284afa040c_9 x
example : tests check_72284afa040c_9 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fdd725fcc9f1_25 : Rule := ⟨"fdd725fcc9f1_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fdd725fcc9f1_25 (x : Evidence) :
    review check_fdd725fcc9f1_25 x = .follow ↔ supported check_fdd725fcc9f1_25 x :=
  supported_iff check_fdd725fcc9f1_25 x
example : tests check_fdd725fcc9f1_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d08e748f54f_38 : Rule := ⟨"7d08e748f54f_38", .criminal, "构成犯罪的"⟩
theorem rule_7d08e748f54f_38 (x : Evidence) :
    review check_7d08e748f54f_38 x = .criminal ↔ supported check_7d08e748f54f_38 x :=
  supported_iff check_7d08e748f54f_38 x
example : tests check_7d08e748f54f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e38b0e07293_7 : Rule := ⟨"0e38b0e07293_7", .criminal, "构成犯罪的"⟩
theorem rule_0e38b0e07293_7 (x : Evidence) :
    review check_0e38b0e07293_7 x = .criminal ↔ supported check_0e38b0e07293_7 x :=
  supported_iff check_0e38b0e07293_7 x
example : tests check_0e38b0e07293_7 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc4a1faa0598_19 : Rule := ⟨"dc4a1faa0598_19", .criminal, "构成犯罪的"⟩
theorem rule_dc4a1faa0598_19 (x : Evidence) :
    review check_dc4a1faa0598_19 x = .criminal ↔ supported check_dc4a1faa0598_19 x :=
  supported_iff check_dc4a1faa0598_19 x
example : tests check_dc4a1faa0598_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a10ba7c18188_15 : Rule := ⟨"a10ba7c18188_15", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a10ba7c18188_15 (x : Evidence) :
    review check_a10ba7c18188_15 x = .follow ↔ supported check_a10ba7c18188_15 x :=
  supported_iff check_a10ba7c18188_15 x
example : tests check_a10ba7c18188_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a10ba7c18188_20 : Rule := ⟨"a10ba7c18188_20", .criminal, "构成犯罪的"⟩
theorem rule_a10ba7c18188_20 (x : Evidence) :
    review check_a10ba7c18188_20 x = .criminal ↔ supported check_a10ba7c18188_20 x :=
  supported_iff check_a10ba7c18188_20 x
example : tests check_a10ba7c18188_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
