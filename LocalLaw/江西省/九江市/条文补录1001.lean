import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《九江市城区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b46401139f2b_15 : Rule := ⟨"b46401139f2b_15", .criminal, "构成犯罪的"⟩
theorem rule_b46401139f2b_15 (x : Evidence) :
    review check_b46401139f2b_15 x = .criminal ↔ supported check_b46401139f2b_15 x :=
  supported_iff check_b46401139f2b_15 x
example : tests check_b46401139f2b_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61f000019b6e_65 : Rule := ⟨"61f000019b6e_65", .criminal, "构成犯罪的"⟩
theorem rule_61f000019b6e_65 (x : Evidence) :
    review check_61f000019b6e_65 x = .criminal ↔ supported check_61f000019b6e_65 x :=
  supported_iff check_61f000019b6e_65 x
example : tests check_61f000019b6e_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a29c84314523_29 : Rule := ⟨"a29c84314523_29", .criminal, "构成犯罪的"⟩
theorem rule_a29c84314523_29 (x : Evidence) :
    review check_a29c84314523_29 x = .criminal ↔ supported check_a29c84314523_29 x :=
  supported_iff check_a29c84314523_29 x
example : tests check_a29c84314523_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8255bb92e67_46 : Rule := ⟨"b8255bb92e67_46", .criminal, "构成犯罪的"⟩
theorem rule_b8255bb92e67_46 (x : Evidence) :
    review check_b8255bb92e67_46 x = .criminal ↔ supported check_b8255bb92e67_46 x :=
  supported_iff check_b8255bb92e67_46 x
example : tests check_b8255bb92e67_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8255bb92e67_51 : Rule := ⟨"b8255bb92e67_51", .criminal, "构成犯罪的"⟩
theorem rule_b8255bb92e67_51 (x : Evidence) :
    review check_b8255bb92e67_51 x = .criminal ↔ supported check_b8255bb92e67_51 x :=
  supported_iff check_b8255bb92e67_51 x
example : tests check_b8255bb92e67_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3719e2a9378_43 : Rule := ⟨"d3719e2a9378_43", .criminal, "构成犯罪的"⟩
theorem rule_d3719e2a9378_43 (x : Evidence) :
    review check_d3719e2a9378_43 x = .criminal ↔ supported check_d3719e2a9378_43 x :=
  supported_iff check_d3719e2a9378_43 x
example : tests check_d3719e2a9378_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_100dfc0d8cc8_29 : Rule := ⟨"100dfc0d8cc8_29", .regulations, "违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_100dfc0d8cc8_29 (x : Evidence) :
    review check_100dfc0d8cc8_29 x = .follow ↔ supported check_100dfc0d8cc8_29 x :=
  supported_iff check_100dfc0d8cc8_29 x
example : tests check_100dfc0d8cc8_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5bcb7bb5ae93_51 : Rule := ⟨"5bcb7bb5ae93_51", .criminal, "构成犯罪的"⟩
theorem rule_5bcb7bb5ae93_51 (x : Evidence) :
    review check_5bcb7bb5ae93_51 x = .criminal ↔ supported check_5bcb7bb5ae93_51 x :=
  supported_iff check_5bcb7bb5ae93_51 x
example : tests check_5bcb7bb5ae93_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
