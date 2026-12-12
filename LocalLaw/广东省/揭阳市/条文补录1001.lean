import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_be9b879c95b4_32 : Rule := ⟨"be9b879c95b4_32", .regulations, "法律、法规另有规定的"⟩
theorem rule_be9b879c95b4_32 (x : Evidence) :
    review check_be9b879c95b4_32 x = .follow ↔ supported check_be9b879c95b4_32 x :=
  supported_iff check_be9b879c95b4_32 x
example : tests check_be9b879c95b4_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0526a89e243_64 : Rule := ⟨"a0526a89e243_64", .criminal, "构成犯罪的"⟩
theorem rule_a0526a89e243_64 (x : Evidence) :
    review check_a0526a89e243_64 x = .criminal ↔ supported check_a0526a89e243_64 x :=
  supported_iff check_a0526a89e243_64 x
example : tests check_a0526a89e243_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_218ae6f58736_41 : Rule := ⟨"218ae6f58736_41", .criminal, "构成犯罪的"⟩
theorem rule_218ae6f58736_41 (x : Evidence) :
    review check_218ae6f58736_41 x = .criminal ↔ supported check_218ae6f58736_41 x :=
  supported_iff check_218ae6f58736_41 x
example : tests check_218ae6f58736_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83cae6f57241_32 : Rule := ⟨"83cae6f57241_32", .criminal, "构成犯罪的"⟩
theorem rule_83cae6f57241_32 (x : Evidence) :
    review check_83cae6f57241_32 x = .criminal ↔ supported check_83cae6f57241_32 x :=
  supported_iff check_83cae6f57241_32 x
example : tests check_83cae6f57241_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08d869833df1_32 : Rule := ⟨"08d869833df1_32", .criminal, "构成犯罪的"⟩
theorem rule_08d869833df1_32 (x : Evidence) :
    review check_08d869833df1_32 x = .criminal ↔ supported check_08d869833df1_32 x :=
  supported_iff check_08d869833df1_32 x
example : tests check_08d869833df1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_649e66a8f6c7_19 : Rule := ⟨"649e66a8f6c7_19", .criminal, "构成犯罪的"⟩
theorem rule_649e66a8f6c7_19 (x : Evidence) :
    review check_649e66a8f6c7_19 x = .criminal ↔ supported check_649e66a8f6c7_19 x :=
  supported_iff check_649e66a8f6c7_19 x
example : tests check_649e66a8f6c7_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f77949ce1559_46 : Rule := ⟨"f77949ce1559_46", .criminal, "构成犯罪的"⟩
theorem rule_f77949ce1559_46 (x : Evidence) :
    review check_f77949ce1559_46 x = .criminal ↔ supported check_f77949ce1559_46 x :=
  supported_iff check_f77949ce1559_46 x
example : tests check_f77949ce1559_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07b05795941d_29 : Rule := ⟨"07b05795941d_29", .criminal, "构成犯罪的"⟩
theorem rule_07b05795941d_29 (x : Evidence) :
    review check_07b05795941d_29 x = .criminal ↔ supported check_07b05795941d_29 x :=
  supported_iff check_07b05795941d_29 x
example : tests check_07b05795941d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
