import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5958eb69a7e1_53 : Rule := ⟨"5958eb69a7e1_53", .criminal, "构成犯罪的"⟩
theorem rule_5958eb69a7e1_53 (x : Evidence) :
    review check_5958eb69a7e1_53 x = .criminal ↔ supported check_5958eb69a7e1_53 x :=
  supported_iff check_5958eb69a7e1_53 x
example : tests check_5958eb69a7e1_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2494185dbe1c_25 : Rule := ⟨"2494185dbe1c_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2494185dbe1c_25 (x : Evidence) :
    review check_2494185dbe1c_25 x = .follow ↔ supported check_2494185dbe1c_25 x :=
  supported_iff check_2494185dbe1c_25 x
example : tests check_2494185dbe1c_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2494185dbe1c_30 : Rule := ⟨"2494185dbe1c_30", .criminal, "构成犯罪的"⟩
theorem rule_2494185dbe1c_30 (x : Evidence) :
    review check_2494185dbe1c_30 x = .criminal ↔ supported check_2494185dbe1c_30 x :=
  supported_iff check_2494185dbe1c_30 x
example : tests check_2494185dbe1c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a77aa2fed82_45 : Rule := ⟨"1a77aa2fed82_45", .criminal, "构成犯罪的"⟩
theorem rule_1a77aa2fed82_45 (x : Evidence) :
    review check_1a77aa2fed82_45 x = .criminal ↔ supported check_1a77aa2fed82_45 x :=
  supported_iff check_1a77aa2fed82_45 x
example : tests check_1a77aa2fed82_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b0dd09056fd_29 : Rule := ⟨"0b0dd09056fd_29", .criminal, "构成犯罪的"⟩
theorem rule_0b0dd09056fd_29 (x : Evidence) :
    review check_0b0dd09056fd_29 x = .criminal ↔ supported check_0b0dd09056fd_29 x :=
  supported_iff check_0b0dd09056fd_29 x
example : tests check_0b0dd09056fd_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b0dd09056fd_30 : Rule := ⟨"0b0dd09056fd_30", .criminal, "构成犯罪的"⟩
theorem rule_0b0dd09056fd_30 (x : Evidence) :
    review check_0b0dd09056fd_30 x = .criminal ↔ supported check_0b0dd09056fd_30 x :=
  supported_iff check_0b0dd09056fd_30 x
example : tests check_0b0dd09056fd_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b0dd09056fd_31 : Rule := ⟨"0b0dd09056fd_31", .criminal, "构成犯罪的"⟩
theorem rule_0b0dd09056fd_31 (x : Evidence) :
    review check_0b0dd09056fd_31 x = .criminal ↔ supported check_0b0dd09056fd_31 x :=
  supported_iff check_0b0dd09056fd_31 x
example : tests check_0b0dd09056fd_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3d3bfb6d609e_23 : Rule := ⟨"3d3bfb6d609e_23", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3d3bfb6d609e_23 (x : Evidence) :
    review check_3d3bfb6d609e_23 x = .follow ↔ supported check_3d3bfb6d609e_23 x :=
  supported_iff check_3d3bfb6d609e_23 x
example : tests check_3d3bfb6d609e_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d3bfb6d609e_25 : Rule := ⟨"3d3bfb6d609e_25", .criminal, "构成犯罪的"⟩
theorem rule_3d3bfb6d609e_25 (x : Evidence) :
    review check_3d3bfb6d609e_25 x = .criminal ↔ supported check_3d3bfb6d609e_25 x :=
  supported_iff check_3d3bfb6d609e_25 x
example : tests check_3d3bfb6d609e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9e157b928472_30 : Rule := ⟨"9e157b928472_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9e157b928472_30 (x : Evidence) :
    review check_9e157b928472_30 x = .follow ↔ supported check_9e157b928472_30 x :=
  supported_iff check_9e157b928472_30 x
example : tests check_9e157b928472_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9cf6eaa915d_29 : Rule := ⟨"f9cf6eaa915d_29", .criminal, "构成犯罪的"⟩
theorem rule_f9cf6eaa915d_29 (x : Evidence) :
    review check_f9cf6eaa915d_29 x = .criminal ↔ supported check_f9cf6eaa915d_29 x :=
  supported_iff check_f9cf6eaa915d_29 x
example : tests check_f9cf6eaa915d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d82162787d4_18 : Rule := ⟨"5d82162787d4_18", .criminal, "构成犯罪的"⟩
theorem rule_5d82162787d4_18 (x : Evidence) :
    review check_5d82162787d4_18 x = .criminal ↔ supported check_5d82162787d4_18 x :=
  supported_iff check_5d82162787d4_18 x
example : tests check_5d82162787d4_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d82162787d4_19 : Rule := ⟨"5d82162787d4_19", .criminal, "构成犯罪的"⟩
theorem rule_5d82162787d4_19 (x : Evidence) :
    review check_5d82162787d4_19 x = .criminal ↔ supported check_5d82162787d4_19 x :=
  supported_iff check_5d82162787d4_19 x
example : tests check_5d82162787d4_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
