import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_44cd8f29d895_51 : Rule := ⟨"44cd8f29d895_51", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_44cd8f29d895_51 (x : Evidence) :
    review check_44cd8f29d895_51 x = .follow ↔ supported check_44cd8f29d895_51 x :=
  supported_iff check_44cd8f29d895_51 x
example : tests check_44cd8f29d895_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_be816bd445be_33 : Rule := ⟨"be816bd445be_33", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_be816bd445be_33 (x : Evidence) :
    review check_be816bd445be_33 x = .follow ↔ supported check_be816bd445be_33 x :=
  supported_iff check_be816bd445be_33 x
example : tests check_be816bd445be_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_7f17e2c29315_50 : Rule := ⟨"7f17e2c29315_50", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_7f17e2c29315_50 (x : Evidence) :
    review check_7f17e2c29315_50 x = .follow ↔ supported check_7f17e2c29315_50 x :=
  supported_iff check_7f17e2c29315_50 x
example : tests check_7f17e2c29315_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第二十二条（节选）　违反本办法规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ae4a7c487d4c_22 : Rule := ⟨"ae4a7c487d4c_22", .regulations, "违反本办法规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_ae4a7c487d4c_22 (x : Evidence) :
    review check_ae4a7c487d4c_22 x = .follow ↔ supported check_ae4a7c487d4c_22 x :=
  supported_iff check_ae4a7c487d4c_22 x
example : tests check_ae4a7c487d4c_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_1ee5a8e4eebe_43 : Rule := ⟨"1ee5a8e4eebe_43", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_1ee5a8e4eebe_43 (x : Evidence) :
    review check_1ee5a8e4eebe_43 x = .follow ↔ supported check_1ee5a8e4eebe_43 x :=
  supported_iff check_1ee5a8e4eebe_43 x
example : tests check_1ee5a8e4eebe_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4d130ce14541_36 : Rule := ⟨"4d130ce14541_36", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_4d130ce14541_36 (x : Evidence) :
    review check_4d130ce14541_36 x = .follow ↔ supported check_4d130ce14541_36 x :=
  supported_iff check_4d130ce14541_36 x
example : tests check_4d130ce14541_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_1c72648fcff6_59 : Rule := ⟨"1c72648fcff6_59", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_1c72648fcff6_59 (x : Evidence) :
    review check_1c72648fcff6_59 x = .follow ↔ supported check_1c72648fcff6_59 x :=
  supported_iff check_1c72648fcff6_59 x
example : tests check_1c72648fcff6_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_450d4ff73c7e_27 : Rule := ⟨"450d4ff73c7e_27", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_450d4ff73c7e_27 (x : Evidence) :
    review check_450d4ff73c7e_27 x = .follow ↔ supported check_450d4ff73c7e_27 x :=
  supported_iff check_450d4ff73c7e_27 x
example : tests check_450d4ff73c7e_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第二十二条（节选）　违反本规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_784c67c78cf2_22 : Rule := ⟨"784c67c78cf2_22", .regulations, "违反本规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_784c67c78cf2_22 (x : Evidence) :
    review check_784c67c78cf2_22 x = .follow ↔ supported check_784c67c78cf2_22 x :=
  supported_iff check_784c67c78cf2_22 x
example : tests check_784c67c78cf2_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a47651b214d0_39 : Rule := ⟨"a47651b214d0_39", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a47651b214d0_39 (x : Evidence) :
    review check_a47651b214d0_39 x = .follow ↔ supported check_a47651b214d0_39 x :=
  supported_iff check_a47651b214d0_39 x
example : tests check_a47651b214d0_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
