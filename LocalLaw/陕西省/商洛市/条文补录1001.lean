import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c9f7054c36e_33 : Rule := ⟨"2c9f7054c36e_33", .criminal, "构成犯罪的"⟩
theorem rule_2c9f7054c36e_33 (x : Evidence) :
    review check_2c9f7054c36e_33 x = .criminal ↔ supported check_2c9f7054c36e_33 x :=
  supported_iff check_2c9f7054c36e_33 x
example : tests check_2c9f7054c36e_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa45f9e20bd7_45 : Rule := ⟨"fa45f9e20bd7_45", .criminal, "构成犯罪的"⟩
theorem rule_fa45f9e20bd7_45 (x : Evidence) :
    review check_fa45f9e20bd7_45 x = .criminal ↔ supported check_fa45f9e20bd7_45 x :=
  supported_iff check_fa45f9e20bd7_45 x
example : tests check_fa45f9e20bd7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fa45f9e20bd7_46 : Rule := ⟨"fa45f9e20bd7_46", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_fa45f9e20bd7_46 (x : Evidence) :
    review check_fa45f9e20bd7_46 x = .follow ↔ supported check_fa45f9e20bd7_46 x :=
  supported_iff check_fa45f9e20bd7_46 x
example : tests check_fa45f9e20bd7_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25738959af5e_31 : Rule := ⟨"25738959af5e_31", .criminal, "构成犯罪的"⟩
theorem rule_25738959af5e_31 (x : Evidence) :
    review check_25738959af5e_31 x = .criminal ↔ supported check_25738959af5e_31 x :=
  supported_iff check_25738959af5e_31 x
example : tests check_25738959af5e_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_25738959af5e_32 : Rule := ⟨"25738959af5e_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_25738959af5e_32 (x : Evidence) :
    review check_25738959af5e_32 x = .follow ↔ supported check_25738959af5e_32 x :=
  supported_iff check_25738959af5e_32 x
example : tests check_25738959af5e_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_230b6b215b5e_38 : Rule := ⟨"230b6b215b5e_38", .criminal, "构成犯罪的"⟩
theorem rule_230b6b215b5e_38 (x : Evidence) :
    review check_230b6b215b5e_38 x = .criminal ↔ supported check_230b6b215b5e_38 x :=
  supported_iff check_230b6b215b5e_38 x
example : tests check_230b6b215b5e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b6df95c55ff_31 : Rule := ⟨"1b6df95c55ff_31", .criminal, "构成犯罪的"⟩
theorem rule_1b6df95c55ff_31 (x : Evidence) :
    review check_1b6df95c55ff_31 x = .criminal ↔ supported check_1b6df95c55ff_31 x :=
  supported_iff check_1b6df95c55ff_31 x
example : tests check_1b6df95c55ff_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第二十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_9c05a0e62d30_21 : Rule := ⟨"9c05a0e62d30_21", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_9c05a0e62d30_21 (x : Evidence) :
    review check_9c05a0e62d30_21 x = .follow ↔ supported check_9c05a0e62d30_21 x :=
  supported_iff check_9c05a0e62d30_21 x
example : tests check_9c05a0e62d30_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5ce8fb7e257_24 : Rule := ⟨"b5ce8fb7e257_24", .criminal, "构成犯罪的"⟩
theorem rule_b5ce8fb7e257_24 (x : Evidence) :
    review check_b5ce8fb7e257_24 x = .criminal ↔ supported check_b5ce8fb7e257_24 x :=
  supported_iff check_b5ce8fb7e257_24 x
example : tests check_b5ce8fb7e257_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5ce8fb7e257_25 : Rule := ⟨"b5ce8fb7e257_25", .criminal, "构成犯罪的"⟩
theorem rule_b5ce8fb7e257_25 (x : Evidence) :
    review check_b5ce8fb7e257_25 x = .criminal ↔ supported check_b5ce8fb7e257_25 x :=
  supported_iff check_b5ce8fb7e257_25 x
example : tests check_b5ce8fb7e257_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a9cfdb4771e_26 : Rule := ⟨"3a9cfdb4771e_26", .criminal, "构成犯罪的"⟩
theorem rule_3a9cfdb4771e_26 (x : Evidence) :
    review check_3a9cfdb4771e_26 x = .criminal ↔ supported check_3a9cfdb4771e_26 x :=
  supported_iff check_3a9cfdb4771e_26 x
example : tests check_3a9cfdb4771e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
