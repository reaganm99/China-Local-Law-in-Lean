import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0ee6a018fa7_40 : Rule := ⟨"a0ee6a018fa7_40", .criminal, "构成犯罪的"⟩
theorem rule_a0ee6a018fa7_40 (x : Evidence) :
    review check_a0ee6a018fa7_40 x = .criminal ↔ supported check_a0ee6a018fa7_40 x :=
  supported_iff check_a0ee6a018fa7_40 x
example : tests check_a0ee6a018fa7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e13c6e9a5fe4_28 : Rule := ⟨"e13c6e9a5fe4_28", .criminal, "构成犯罪的"⟩
theorem rule_e13c6e9a5fe4_28 (x : Evidence) :
    review check_e13c6e9a5fe4_28 x = .criminal ↔ supported check_e13c6e9a5fe4_28 x :=
  supported_iff check_e13c6e9a5fe4_28 x
example : tests check_e13c6e9a5fe4_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第二十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_bd3a2edd12a5_24 : Rule := ⟨"bd3a2edd12a5_24", .regulations, "法律、法规另有规定的"⟩
theorem rule_bd3a2edd12a5_24 (x : Evidence) :
    review check_bd3a2edd12a5_24 x = .follow ↔ supported check_bd3a2edd12a5_24 x :=
  supported_iff check_bd3a2edd12a5_24 x
example : tests check_bd3a2edd12a5_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd3a2edd12a5_35 : Rule := ⟨"bd3a2edd12a5_35", .criminal, "构成犯罪的"⟩
theorem rule_bd3a2edd12a5_35 (x : Evidence) :
    review check_bd3a2edd12a5_35 x = .criminal ↔ supported check_bd3a2edd12a5_35 x :=
  supported_iff check_bd3a2edd12a5_35 x
example : tests check_bd3a2edd12a5_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd3a2edd12a5_38 : Rule := ⟨"bd3a2edd12a5_38", .criminal, "构成犯罪的"⟩
theorem rule_bd3a2edd12a5_38 (x : Evidence) :
    review check_bd3a2edd12a5_38 x = .criminal ↔ supported check_bd3a2edd12a5_38 x :=
  supported_iff check_bd3a2edd12a5_38 x
example : tests check_bd3a2edd12a5_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd3a2edd12a5_39 : Rule := ⟨"bd3a2edd12a5_39", .criminal, "构成犯罪的"⟩
theorem rule_bd3a2edd12a5_39 (x : Evidence) :
    review check_bd3a2edd12a5_39 x = .criminal ↔ supported check_bd3a2edd12a5_39 x :=
  supported_iff check_bd3a2edd12a5_39 x
example : tests check_bd3a2edd12a5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b82deb6ddfb_33 : Rule := ⟨"7b82deb6ddfb_33", .criminal, "构成犯罪的"⟩
theorem rule_7b82deb6ddfb_33 (x : Evidence) :
    review check_7b82deb6ddfb_33 x = .criminal ↔ supported check_7b82deb6ddfb_33 x :=
  supported_iff check_7b82deb6ddfb_33 x
example : tests check_7b82deb6ddfb_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd769864939c_46 : Rule := ⟨"dd769864939c_46", .criminal, "构成犯罪的"⟩
theorem rule_dd769864939c_46 (x : Evidence) :
    review check_dd769864939c_46 x = .criminal ↔ supported check_dd769864939c_46 x :=
  supported_iff check_dd769864939c_46 x
example : tests check_dd769864939c_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
