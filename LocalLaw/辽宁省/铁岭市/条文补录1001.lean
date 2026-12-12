import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_833ce8ac83b0_6 : Rule := ⟨"833ce8ac83b0_6", .regulations, "法律、法规另有规定的"⟩
theorem rule_833ce8ac83b0_6 (x : Evidence) :
    review check_833ce8ac83b0_6 x = .follow ↔ supported check_833ce8ac83b0_6 x :=
  supported_iff check_833ce8ac83b0_6 x
example : tests check_833ce8ac83b0_6 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_833ce8ac83b0_38 : Rule := ⟨"833ce8ac83b0_38", .criminal, "构成犯罪的"⟩
theorem rule_833ce8ac83b0_38 (x : Evidence) :
    review check_833ce8ac83b0_38 x = .criminal ↔ supported check_833ce8ac83b0_38 x :=
  supported_iff check_833ce8ac83b0_38 x
example : tests check_833ce8ac83b0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_833ce8ac83b0_39 : Rule := ⟨"833ce8ac83b0_39", .criminal, "构成犯罪的"⟩
theorem rule_833ce8ac83b0_39 (x : Evidence) :
    review check_833ce8ac83b0_39 x = .criminal ↔ supported check_833ce8ac83b0_39 x :=
  supported_iff check_833ce8ac83b0_39 x
example : tests check_833ce8ac83b0_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_b2fa615ae99b_30 : Rule := ⟨"b2fa615ae99b_30", .criminal, "构成犯罪的"⟩
theorem rule_b2fa615ae99b_30 (x : Evidence) :
    review check_b2fa615ae99b_30 x = .criminal ↔ supported check_b2fa615ae99b_30 x :=
  supported_iff check_b2fa615ae99b_30 x
example : tests check_b2fa615ae99b_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b2fa615ae99b_31 : Rule := ⟨"b2fa615ae99b_31", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b2fa615ae99b_31 (x : Evidence) :
    review check_b2fa615ae99b_31 x = .follow ↔ supported check_b2fa615ae99b_31 x :=
  supported_iff check_b2fa615ae99b_31 x
example : tests check_b2fa615ae99b_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e609d94b809c_31 : Rule := ⟨"e609d94b809c_31", .criminal, "构成犯罪的"⟩
theorem rule_e609d94b809c_31 (x : Evidence) :
    review check_e609d94b809c_31 x = .criminal ↔ supported check_e609d94b809c_31 x :=
  supported_iff check_e609d94b809c_31 x
example : tests check_e609d94b809c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4799a4c8793f_38 : Rule := ⟨"4799a4c8793f_38", .criminal, "构成犯罪的"⟩
theorem rule_4799a4c8793f_38 (x : Evidence) :
    review check_4799a4c8793f_38 x = .criminal ↔ supported check_4799a4c8793f_38 x :=
  supported_iff check_4799a4c8793f_38 x
example : tests check_4799a4c8793f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4799a4c8793f_39 : Rule := ⟨"4799a4c8793f_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4799a4c8793f_39 (x : Evidence) :
    review check_4799a4c8793f_39 x = .follow ↔ supported check_4799a4c8793f_39 x :=
  supported_iff check_4799a4c8793f_39 x
example : tests check_4799a4c8793f_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_834934156f6d_81 : Rule := ⟨"834934156f6d_81", .criminal, "构成犯罪的"⟩
theorem rule_834934156f6d_81 (x : Evidence) :
    review check_834934156f6d_81 x = .criminal ↔ supported check_834934156f6d_81 x :=
  supported_iff check_834934156f6d_81 x
example : tests check_834934156f6d_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第八十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_834934156f6d_82 : Rule := ⟨"834934156f6d_82", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_834934156f6d_82 (x : Evidence) :
    review check_834934156f6d_82 x = .follow ↔ supported check_834934156f6d_82 x :=
  supported_iff check_834934156f6d_82 x
example : tests check_834934156f6d_82 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eb4f95aee79_28 : Rule := ⟨"9eb4f95aee79_28", .criminal, "构成犯罪的"⟩
theorem rule_9eb4f95aee79_28 (x : Evidence) :
    review check_9eb4f95aee79_28 x = .criminal ↔ supported check_9eb4f95aee79_28 x :=
  supported_iff check_9eb4f95aee79_28 x
example : tests check_9eb4f95aee79_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_94e0c61a0ba0_17 : Rule := ⟨"94e0c61a0ba0_17", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_94e0c61a0ba0_17 (x : Evidence) :
    review check_94e0c61a0ba0_17 x = .follow ↔ supported check_94e0c61a0ba0_17 x :=
  supported_iff check_94e0c61a0ba0_17 x
example : tests check_94e0c61a0ba0_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09a088c37066_21 : Rule := ⟨"09a088c37066_21", .criminal, "构成犯罪的"⟩
theorem rule_09a088c37066_21 (x : Evidence) :
    review check_09a088c37066_21 x = .criminal ↔ supported check_09a088c37066_21 x :=
  supported_iff check_09a088c37066_21 x
example : tests check_09a088c37066_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
