import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e446fce4b36b_16 : Rule := ⟨"e446fce4b36b_16", .criminal, "构成犯罪的"⟩
theorem rule_e446fce4b36b_16 (x : Evidence) :
    review check_e446fce4b36b_16 x = .criminal ↔ supported check_e446fce4b36b_16 x :=
  supported_iff check_e446fce4b36b_16 x
example : tests check_e446fce4b36b_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_148dcd7dba67_15 : Rule := ⟨"148dcd7dba67_15", .criminal, "构成犯罪的"⟩
theorem rule_148dcd7dba67_15 (x : Evidence) :
    review check_148dcd7dba67_15 x = .criminal ↔ supported check_148dcd7dba67_15 x :=
  supported_iff check_148dcd7dba67_15 x
example : tests check_148dcd7dba67_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b196dc35cd1_27 : Rule := ⟨"4b196dc35cd1_27", .criminal, "构成犯罪的"⟩
theorem rule_4b196dc35cd1_27 (x : Evidence) :
    review check_4b196dc35cd1_27 x = .criminal ↔ supported check_4b196dc35cd1_27 x :=
  supported_iff check_4b196dc35cd1_27 x
example : tests check_4b196dc35cd1_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b81ffa0b4bf9_40 : Rule := ⟨"b81ffa0b4bf9_40", .criminal, "构成犯罪的"⟩
theorem rule_b81ffa0b4bf9_40 (x : Evidence) :
    review check_b81ffa0b4bf9_40 x = .criminal ↔ supported check_b81ffa0b4bf9_40 x :=
  supported_iff check_b81ffa0b4bf9_40 x
example : tests check_b81ffa0b4bf9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6cce980cd24_21 : Rule := ⟨"d6cce980cd24_21", .criminal, "构成犯罪的"⟩
theorem rule_d6cce980cd24_21 (x : Evidence) :
    review check_d6cce980cd24_21 x = .criminal ↔ supported check_d6cce980cd24_21 x :=
  supported_iff check_d6cce980cd24_21 x
example : tests check_d6cce980cd24_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85a8039595e2_26 : Rule := ⟨"85a8039595e2_26", .criminal, "构成犯罪的"⟩
theorem rule_85a8039595e2_26 (x : Evidence) :
    review check_85a8039595e2_26 x = .criminal ↔ supported check_85a8039595e2_26 x :=
  supported_iff check_85a8039595e2_26 x
example : tests check_85a8039595e2_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文节选
第十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca1e47de9c90_11 : Rule := ⟨"ca1e47de9c90_11", .criminal, "构成犯罪的"⟩
theorem rule_ca1e47de9c90_11 (x : Evidence) :
    review check_ca1e47de9c90_11 x = .criminal ↔ supported check_ca1e47de9c90_11 x :=
  supported_iff check_ca1e47de9c90_11 x
example : tests check_ca1e47de9c90_11 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aaaf00b61ab1_21 : Rule := ⟨"aaaf00b61ab1_21", .criminal, "构成犯罪的"⟩
theorem rule_aaaf00b61ab1_21 (x : Evidence) :
    review check_aaaf00b61ab1_21 x = .criminal ↔ supported check_aaaf00b61ab1_21 x :=
  supported_iff check_aaaf00b61ab1_21 x
example : tests check_aaaf00b61ab1_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aaaf00b61ab1_22 : Rule := ⟨"aaaf00b61ab1_22", .criminal, "构成犯罪的"⟩
theorem rule_aaaf00b61ab1_22 (x : Evidence) :
    review check_aaaf00b61ab1_22 x = .criminal ↔ supported check_aaaf00b61ab1_22 x :=
  supported_iff check_aaaf00b61ab1_22 x
example : tests check_aaaf00b61ab1_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de3ca5baed3b_24 : Rule := ⟨"de3ca5baed3b_24", .criminal, "构成犯罪的"⟩
theorem rule_de3ca5baed3b_24 (x : Evidence) :
    review check_de3ca5baed3b_24 x = .criminal ↔ supported check_de3ca5baed3b_24 x :=
  supported_iff check_de3ca5baed3b_24 x
example : tests check_de3ca5baed3b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fc27101db85_20 : Rule := ⟨"9fc27101db85_20", .criminal, "构成犯罪的"⟩
theorem rule_9fc27101db85_20 (x : Evidence) :
    review check_9fc27101db85_20 x = .criminal ↔ supported check_9fc27101db85_20 x :=
  supported_iff check_9fc27101db85_20 x
example : tests check_9fc27101db85_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fc27101db85_21 : Rule := ⟨"9fc27101db85_21", .criminal, "构成犯罪的"⟩
theorem rule_9fc27101db85_21 (x : Evidence) :
    review check_9fc27101db85_21 x = .criminal ↔ supported check_9fc27101db85_21 x :=
  supported_iff check_9fc27101db85_21 x
example : tests check_9fc27101db85_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c2dd2b2e6f6_19 : Rule := ⟨"0c2dd2b2e6f6_19", .criminal, "构成犯罪的"⟩
theorem rule_0c2dd2b2e6f6_19 (x : Evidence) :
    review check_0c2dd2b2e6f6_19 x = .criminal ↔ supported check_0c2dd2b2e6f6_19 x :=
  supported_iff check_0c2dd2b2e6f6_19 x
example : tests check_0c2dd2b2e6f6_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66e3dd7090ab_20 : Rule := ⟨"66e3dd7090ab_20", .criminal, "构成犯罪的"⟩
theorem rule_66e3dd7090ab_20 (x : Evidence) :
    review check_66e3dd7090ab_20 x = .criminal ↔ supported check_66e3dd7090ab_20 x :=
  supported_iff check_66e3dd7090ab_20 x
example : tests check_66e3dd7090ab_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66e3dd7090ab_21 : Rule := ⟨"66e3dd7090ab_21", .criminal, "构成犯罪的"⟩
theorem rule_66e3dd7090ab_21 (x : Evidence) :
    review check_66e3dd7090ab_21 x = .criminal ↔ supported check_66e3dd7090ab_21 x :=
  supported_iff check_66e3dd7090ab_21 x
example : tests check_66e3dd7090ab_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18d7ca693cf3_16 : Rule := ⟨"18d7ca693cf3_16", .criminal, "构成犯罪的"⟩
theorem rule_18d7ca693cf3_16 (x : Evidence) :
    review check_18d7ca693cf3_16 x = .criminal ↔ supported check_18d7ca693cf3_16 x :=
  supported_iff check_18d7ca693cf3_16 x
example : tests check_18d7ca693cf3_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93acefba464f_16 : Rule := ⟨"93acefba464f_16", .criminal, "构成犯罪的"⟩
theorem rule_93acefba464f_16 (x : Evidence) :
    review check_93acefba464f_16 x = .criminal ↔ supported check_93acefba464f_16 x :=
  supported_iff check_93acefba464f_16 x
example : tests check_93acefba464f_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
