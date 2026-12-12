import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7431e7d7edf4_50 : Rule := ⟨"7431e7d7edf4_50", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7431e7d7edf4_50 (x : Evidence) :
    review check_7431e7d7edf4_50 x = .follow ↔ supported check_7431e7d7edf4_50 x :=
  supported_iff check_7431e7d7edf4_50 x
example : tests check_7431e7d7edf4_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_7431e7d7edf4_56 : Rule := ⟨"7431e7d7edf4_56", .criminal, "构成犯罪的"⟩
theorem rule_7431e7d7edf4_56 (x : Evidence) :
    review check_7431e7d7edf4_56 x = .criminal ↔ supported check_7431e7d7edf4_56 x :=
  supported_iff check_7431e7d7edf4_56 x
example : tests check_7431e7d7edf4_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_31bcd5be220a_22 : Rule := ⟨"31bcd5be220a_22", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_31bcd5be220a_22 (x : Evidence) :
    review check_31bcd5be220a_22 x = .follow ↔ supported check_31bcd5be220a_22 x :=
  supported_iff check_31bcd5be220a_22 x
example : tests check_31bcd5be220a_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cd7a6bbd4b11_46 : Rule := ⟨"cd7a6bbd4b11_46", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cd7a6bbd4b11_46 (x : Evidence) :
    review check_cd7a6bbd4b11_46 x = .follow ↔ supported check_cd7a6bbd4b11_46 x :=
  supported_iff check_cd7a6bbd4b11_46 x
example : tests check_cd7a6bbd4b11_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd7a6bbd4b11_53 : Rule := ⟨"cd7a6bbd4b11_53", .criminal, "构成犯罪的"⟩
theorem rule_cd7a6bbd4b11_53 (x : Evidence) :
    review check_cd7a6bbd4b11_53 x = .criminal ↔ supported check_cd7a6bbd4b11_53 x :=
  supported_iff check_cd7a6bbd4b11_53 x
example : tests check_cd7a6bbd4b11_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8dc7d9afe504_34 : Rule := ⟨"8dc7d9afe504_34", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_8dc7d9afe504_34 (x : Evidence) :
    review check_8dc7d9afe504_34 x = .follow ↔ supported check_8dc7d9afe504_34 x :=
  supported_iff check_8dc7d9afe504_34 x
example : tests check_8dc7d9afe504_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94ed7415319b_37 : Rule := ⟨"94ed7415319b_37", .criminal, "构成犯罪的"⟩
theorem rule_94ed7415319b_37 (x : Evidence) :
    review check_94ed7415319b_37 x = .criminal ↔ supported check_94ed7415319b_37 x :=
  supported_iff check_94ed7415319b_37 x
example : tests check_94ed7415319b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第二十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0fe9c2265cb7_21 : Rule := ⟨"0fe9c2265cb7_21", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_0fe9c2265cb7_21 (x : Evidence) :
    review check_0fe9c2265cb7_21 x = .follow ↔ supported check_0fe9c2265cb7_21 x :=
  supported_iff check_0fe9c2265cb7_21 x
example : tests check_0fe9c2265cb7_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_0fe9c2265cb7_24 : Rule := ⟨"0fe9c2265cb7_24", .criminal, "构成犯罪的"⟩
theorem rule_0fe9c2265cb7_24 (x : Evidence) :
    review check_0fe9c2265cb7_24 x = .criminal ↔ supported check_0fe9c2265cb7_24 x :=
  supported_iff check_0fe9c2265cb7_24 x
example : tests check_0fe9c2265cb7_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5cacc39e9402_29 : Rule := ⟨"5cacc39e9402_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5cacc39e9402_29 (x : Evidence) :
    review check_5cacc39e9402_29 x = .follow ↔ supported check_5cacc39e9402_29 x :=
  supported_iff check_5cacc39e9402_29 x
example : tests check_5cacc39e9402_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a568b347129_13 : Rule := ⟨"6a568b347129_13", .criminal, "构成犯罪的"⟩
theorem rule_6a568b347129_13 (x : Evidence) :
    review check_6a568b347129_13 x = .criminal ↔ supported check_6a568b347129_13 x :=
  supported_iff check_6a568b347129_13 x
example : tests check_6a568b347129_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_7ec2117abf3f_36 : Rule := ⟨"7ec2117abf3f_36", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_7ec2117abf3f_36 (x : Evidence) :
    review check_7ec2117abf3f_36 x = .follow ↔ supported check_7ec2117abf3f_36 x :=
  supported_iff check_7ec2117abf3f_36 x
example : tests check_7ec2117abf3f_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ec2117abf3f_39 : Rule := ⟨"7ec2117abf3f_39", .criminal, "构成犯罪的"⟩
theorem rule_7ec2117abf3f_39 (x : Evidence) :
    review check_7ec2117abf3f_39 x = .criminal ↔ supported check_7ec2117abf3f_39 x :=
  supported_iff check_7ec2117abf3f_39 x
example : tests check_7ec2117abf3f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_89320eefb500_40 : Rule := ⟨"89320eefb500_40", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_89320eefb500_40 (x : Evidence) :
    review check_89320eefb500_40 x = .follow ↔ supported check_89320eefb500_40 x :=
  supported_iff check_89320eefb500_40 x
example : tests check_89320eefb500_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
