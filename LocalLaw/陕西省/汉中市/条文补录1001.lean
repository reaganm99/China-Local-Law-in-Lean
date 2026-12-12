import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_433b3eab09f7_26 : Rule := ⟨"433b3eab09f7_26", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_433b3eab09f7_26 (x : Evidence) :
    review check_433b3eab09f7_26 x = .follow ↔ supported check_433b3eab09f7_26 x :=
  supported_iff check_433b3eab09f7_26 x
example : tests check_433b3eab09f7_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30ee02ec2b22_36 : Rule := ⟨"30ee02ec2b22_36", .criminal, "构成犯罪的"⟩
theorem rule_30ee02ec2b22_36 (x : Evidence) :
    review check_30ee02ec2b22_36 x = .criminal ↔ supported check_30ee02ec2b22_36 x :=
  supported_iff check_30ee02ec2b22_36 x
example : tests check_30ee02ec2b22_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_30ee02ec2b22_37 : Rule := ⟨"30ee02ec2b22_37", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_30ee02ec2b22_37 (x : Evidence) :
    review check_30ee02ec2b22_37 x = .follow ↔ supported check_30ee02ec2b22_37 x :=
  supported_iff check_30ee02ec2b22_37 x
example : tests check_30ee02ec2b22_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cdf153830a86_28 : Rule := ⟨"cdf153830a86_28", .criminal, "构成犯罪的"⟩
theorem rule_cdf153830a86_28 (x : Evidence) :
    review check_cdf153830a86_28 x = .criminal ↔ supported check_cdf153830a86_28 x :=
  supported_iff check_cdf153830a86_28 x
example : tests check_cdf153830a86_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_119ab8d99c60_52 : Rule := ⟨"119ab8d99c60_52", .criminal, "构成犯罪的"⟩
theorem rule_119ab8d99c60_52 (x : Evidence) :
    review check_119ab8d99c60_52 x = .criminal ↔ supported check_119ab8d99c60_52 x :=
  supported_iff check_119ab8d99c60_52 x
example : tests check_119ab8d99c60_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d6f774e93e3_24 : Rule := ⟨"9d6f774e93e3_24", .criminal, "构成犯罪的"⟩
theorem rule_9d6f774e93e3_24 (x : Evidence) :
    review check_9d6f774e93e3_24 x = .criminal ↔ supported check_9d6f774e93e3_24 x :=
  supported_iff check_9d6f774e93e3_24 x
example : tests check_9d6f774e93e3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d6f774e93e3_25 : Rule := ⟨"9d6f774e93e3_25", .criminal, "构成犯罪的"⟩
theorem rule_9d6f774e93e3_25 (x : Evidence) :
    review check_9d6f774e93e3_25 x = .criminal ↔ supported check_9d6f774e93e3_25 x :=
  supported_iff check_9d6f774e93e3_25 x
example : tests check_9d6f774e93e3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b990a0f55b61_29 : Rule := ⟨"b990a0f55b61_29", .criminal, "构成犯罪的"⟩
theorem rule_b990a0f55b61_29 (x : Evidence) :
    review check_b990a0f55b61_29 x = .criminal ↔ supported check_b990a0f55b61_29 x :=
  supported_iff check_b990a0f55b61_29 x
example : tests check_b990a0f55b61_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b990a0f55b61_30 : Rule := ⟨"b990a0f55b61_30", .criminal, "构成犯罪的"⟩
theorem rule_b990a0f55b61_30 (x : Evidence) :
    review check_b990a0f55b61_30 x = .criminal ↔ supported check_b990a0f55b61_30 x :=
  supported_iff check_b990a0f55b61_30 x
example : tests check_b990a0f55b61_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
