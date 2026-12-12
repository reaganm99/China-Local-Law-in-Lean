import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f4a28452e50_59 : Rule := ⟨"5f4a28452e50_59", .criminal, "构成犯罪的"⟩
theorem rule_5f4a28452e50_59 (x : Evidence) :
    review check_5f4a28452e50_59 x = .criminal ↔ supported check_5f4a28452e50_59 x :=
  supported_iff check_5f4a28452e50_59 x
example : tests check_5f4a28452e50_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91177504fb57_38 : Rule := ⟨"91177504fb57_38", .criminal, "构成犯罪的"⟩
theorem rule_91177504fb57_38 (x : Evidence) :
    review check_91177504fb57_38 x = .criminal ↔ supported check_91177504fb57_38 x :=
  supported_iff check_91177504fb57_38 x
example : tests check_91177504fb57_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b3dcc4daedd_39 : Rule := ⟨"8b3dcc4daedd_39", .criminal, "构成犯罪的"⟩
theorem rule_8b3dcc4daedd_39 (x : Evidence) :
    review check_8b3dcc4daedd_39 x = .criminal ↔ supported check_8b3dcc4daedd_39 x :=
  supported_iff check_8b3dcc4daedd_39 x
example : tests check_8b3dcc4daedd_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b3dcc4daedd_41 : Rule := ⟨"8b3dcc4daedd_41", .criminal, "构成犯罪的"⟩
theorem rule_8b3dcc4daedd_41 (x : Evidence) :
    review check_8b3dcc4daedd_41 x = .criminal ↔ supported check_8b3dcc4daedd_41 x :=
  supported_iff check_8b3dcc4daedd_41 x
example : tests check_8b3dcc4daedd_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第三十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6192db53dcf2_32 : Rule := ⟨"6192db53dcf2_32", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_6192db53dcf2_32 (x : Evidence) :
    review check_6192db53dcf2_32 x = .criminal ↔ supported check_6192db53dcf2_32 x :=
  supported_iff check_6192db53dcf2_32 x
example : tests check_6192db53dcf2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8a1bde6f8be_24 : Rule := ⟨"c8a1bde6f8be_24", .criminal, "构成犯罪的"⟩
theorem rule_c8a1bde6f8be_24 (x : Evidence) :
    review check_c8a1bde6f8be_24 x = .criminal ↔ supported check_c8a1bde6f8be_24 x :=
  supported_iff check_c8a1bde6f8be_24 x
example : tests check_c8a1bde6f8be_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
