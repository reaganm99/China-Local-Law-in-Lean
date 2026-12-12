import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e272a4ac54cd_38 : Rule := ⟨"e272a4ac54cd_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e272a4ac54cd_38 (x : Evidence) :
    review check_e272a4ac54cd_38 x = .follow ↔ supported check_e272a4ac54cd_38 x :=
  supported_iff check_e272a4ac54cd_38 x
example : tests check_e272a4ac54cd_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e272a4ac54cd_45 : Rule := ⟨"e272a4ac54cd_45", .criminal, "构成犯罪的"⟩
theorem rule_e272a4ac54cd_45 (x : Evidence) :
    review check_e272a4ac54cd_45 x = .criminal ↔ supported check_e272a4ac54cd_45 x :=
  supported_iff check_e272a4ac54cd_45 x
example : tests check_e272a4ac54cd_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_95eacf9f6f5d_24 : Rule := ⟨"95eacf9f6f5d_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_95eacf9f6f5d_24 (x : Evidence) :
    review check_95eacf9f6f5d_24 x = .follow ↔ supported check_95eacf9f6f5d_24 x :=
  supported_iff check_95eacf9f6f5d_24 x
example : tests check_95eacf9f6f5d_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_114f15131365_28 : Rule := ⟨"114f15131365_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_114f15131365_28 (x : Evidence) :
    review check_114f15131365_28 x = .follow ↔ supported check_114f15131365_28 x :=
  supported_iff check_114f15131365_28 x
example : tests check_114f15131365_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_657404751534_42 : Rule := ⟨"657404751534_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_657404751534_42 (x : Evidence) :
    review check_657404751534_42 x = .follow ↔ supported check_657404751534_42 x :=
  supported_iff check_657404751534_42 x
example : tests check_657404751534_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e378c312b932_24 : Rule := ⟨"e378c312b932_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e378c312b932_24 (x : Evidence) :
    review check_e378c312b932_24 x = .follow ↔ supported check_e378c312b932_24 x :=
  supported_iff check_e378c312b932_24 x
example : tests check_e378c312b932_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e378c312b932_29 : Rule := ⟨"e378c312b932_29", .criminal, "构成犯罪的"⟩
theorem rule_e378c312b932_29 (x : Evidence) :
    review check_e378c312b932_29 x = .criminal ↔ supported check_e378c312b932_29 x :=
  supported_iff check_e378c312b932_29 x
example : tests check_e378c312b932_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d6eb366b492e_35 : Rule := ⟨"d6eb366b492e_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d6eb366b492e_35 (x : Evidence) :
    review check_d6eb366b492e_35 x = .follow ↔ supported check_d6eb366b492e_35 x :=
  supported_iff check_d6eb366b492e_35 x
example : tests check_d6eb366b492e_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc5b01ca839c_34 : Rule := ⟨"cc5b01ca839c_34", .criminal, "构成犯罪的"⟩
theorem rule_cc5b01ca839c_34 (x : Evidence) :
    review check_cc5b01ca839c_34 x = .criminal ↔ supported check_cc5b01ca839c_34 x :=
  supported_iff check_cc5b01ca839c_34 x
example : tests check_cc5b01ca839c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_414f7201db68_28 : Rule := ⟨"414f7201db68_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_414f7201db68_28 (x : Evidence) :
    review check_414f7201db68_28 x = .follow ↔ supported check_414f7201db68_28 x :=
  supported_iff check_414f7201db68_28 x
example : tests check_414f7201db68_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_414f7201db68_29 : Rule := ⟨"414f7201db68_29", .criminal, "构成犯罪的"⟩
theorem rule_414f7201db68_29 (x : Evidence) :
    review check_414f7201db68_29 x = .criminal ↔ supported check_414f7201db68_29 x :=
  supported_iff check_414f7201db68_29 x
example : tests check_414f7201db68_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
