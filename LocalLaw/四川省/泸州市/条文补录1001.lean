import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1ad7fd2212c1_25 : Rule := ⟨"1ad7fd2212c1_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1ad7fd2212c1_25 (x : Evidence) :
    review check_1ad7fd2212c1_25 x = .follow ↔ supported check_1ad7fd2212c1_25 x :=
  supported_iff check_1ad7fd2212c1_25 x
example : tests check_1ad7fd2212c1_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ad7fd2212c1_32 : Rule := ⟨"1ad7fd2212c1_32", .criminal, "构成犯罪的"⟩
theorem rule_1ad7fd2212c1_32 (x : Evidence) :
    review check_1ad7fd2212c1_32 x = .criminal ↔ supported check_1ad7fd2212c1_32 x :=
  supported_iff check_1ad7fd2212c1_32 x
example : tests check_1ad7fd2212c1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_e4c724de63d9_48 : Rule := ⟨"e4c724de63d9_48", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_e4c724de63d9_48 (x : Evidence) :
    review check_e4c724de63d9_48 x = .follow ↔ supported check_e4c724de63d9_48 x :=
  supported_iff check_e4c724de63d9_48 x
example : tests check_e4c724de63d9_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23566d75acb0_29 : Rule := ⟨"23566d75acb0_29", .criminal, "构成犯罪的"⟩
theorem rule_23566d75acb0_29 (x : Evidence) :
    review check_23566d75acb0_29 x = .criminal ↔ supported check_23566d75acb0_29 x :=
  supported_iff check_23566d75acb0_29 x
example : tests check_23566d75acb0_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a28ed77b1bf1_35 : Rule := ⟨"a28ed77b1bf1_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a28ed77b1bf1_35 (x : Evidence) :
    review check_a28ed77b1bf1_35 x = .follow ↔ supported check_a28ed77b1bf1_35 x :=
  supported_iff check_a28ed77b1bf1_35 x
example : tests check_a28ed77b1bf1_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a28ed77b1bf1_39 : Rule := ⟨"a28ed77b1bf1_39", .criminal, "构成犯罪的"⟩
theorem rule_a28ed77b1bf1_39 (x : Evidence) :
    review check_a28ed77b1bf1_39 x = .criminal ↔ supported check_a28ed77b1bf1_39 x :=
  supported_iff check_a28ed77b1bf1_39 x
example : tests check_a28ed77b1bf1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ddc0d9a03f8_35 : Rule := ⟨"9ddc0d9a03f8_35", .criminal, "构成犯罪的"⟩
theorem rule_9ddc0d9a03f8_35 (x : Evidence) :
    review check_9ddc0d9a03f8_35 x = .criminal ↔ supported check_9ddc0d9a03f8_35 x :=
  supported_iff check_9ddc0d9a03f8_35 x
example : tests check_9ddc0d9a03f8_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_98c468a8704c_43 : Rule := ⟨"98c468a8704c_43", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_98c468a8704c_43 (x : Evidence) :
    review check_98c468a8704c_43 x = .follow ↔ supported check_98c468a8704c_43 x :=
  supported_iff check_98c468a8704c_43 x
example : tests check_98c468a8704c_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4236045c0ac9_41 : Rule := ⟨"4236045c0ac9_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4236045c0ac9_41 (x : Evidence) :
    review check_4236045c0ac9_41 x = .follow ↔ supported check_4236045c0ac9_41 x :=
  supported_iff check_4236045c0ac9_41 x
example : tests check_4236045c0ac9_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4236045c0ac9_44 : Rule := ⟨"4236045c0ac9_44", .criminal, "构成犯罪的"⟩
theorem rule_4236045c0ac9_44 (x : Evidence) :
    review check_4236045c0ac9_44 x = .criminal ↔ supported check_4236045c0ac9_44 x :=
  supported_iff check_4236045c0ac9_44 x
example : tests check_4236045c0ac9_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
