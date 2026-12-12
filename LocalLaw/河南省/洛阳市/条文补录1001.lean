import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1bbd7e17e95_35 : Rule := ⟨"a1bbd7e17e95_35", .criminal, "构成犯罪的"⟩
theorem rule_a1bbd7e17e95_35 (x : Evidence) :
    review check_a1bbd7e17e95_35 x = .criminal ↔ supported check_a1bbd7e17e95_35 x :=
  supported_iff check_a1bbd7e17e95_35 x
example : tests check_a1bbd7e17e95_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86f0be16c33f_31 : Rule := ⟨"86f0be16c33f_31", .criminal, "构成犯罪的"⟩
theorem rule_86f0be16c33f_31 (x : Evidence) :
    review check_86f0be16c33f_31 x = .criminal ↔ supported check_86f0be16c33f_31 x :=
  supported_iff check_86f0be16c33f_31 x
example : tests check_86f0be16c33f_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86f0be16c33f_32 : Rule := ⟨"86f0be16c33f_32", .criminal, "构成犯罪的"⟩
theorem rule_86f0be16c33f_32 (x : Evidence) :
    review check_86f0be16c33f_32 x = .criminal ↔ supported check_86f0be16c33f_32 x :=
  supported_iff check_86f0be16c33f_32 x
example : tests check_86f0be16c33f_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86f0be16c33f_33 : Rule := ⟨"86f0be16c33f_33", .criminal, "构成犯罪的"⟩
theorem rule_86f0be16c33f_33 (x : Evidence) :
    review check_86f0be16c33f_33 x = .criminal ↔ supported check_86f0be16c33f_33 x :=
  supported_iff check_86f0be16c33f_33 x
example : tests check_86f0be16c33f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_025ef944d995_22 : Rule := ⟨"025ef944d995_22", .criminal, "构成犯罪的"⟩
theorem rule_025ef944d995_22 (x : Evidence) :
    review check_025ef944d995_22 x = .criminal ↔ supported check_025ef944d995_22 x :=
  supported_iff check_025ef944d995_22 x
example : tests check_025ef944d995_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_025ef944d995_23 : Rule := ⟨"025ef944d995_23", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_025ef944d995_23 (x : Evidence) :
    review check_025ef944d995_23 x = .follow ↔ supported check_025ef944d995_23 x :=
  supported_iff check_025ef944d995_23 x
example : tests check_025ef944d995_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_935c4c01bb83_40 : Rule := ⟨"935c4c01bb83_40", .criminal, "构成犯罪的"⟩
theorem rule_935c4c01bb83_40 (x : Evidence) :
    review check_935c4c01bb83_40 x = .criminal ↔ supported check_935c4c01bb83_40 x :=
  supported_iff check_935c4c01bb83_40 x
example : tests check_935c4c01bb83_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第五十六条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f5f9713e0230_56 : Rule := ⟨"f5f9713e0230_56", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_f5f9713e0230_56 (x : Evidence) :
    review check_f5f9713e0230_56 x = .follow ↔ supported check_f5f9713e0230_56 x :=
  supported_iff check_f5f9713e0230_56 x
example : tests check_f5f9713e0230_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5f9713e0230_61 : Rule := ⟨"f5f9713e0230_61", .criminal, "构成犯罪的"⟩
theorem rule_f5f9713e0230_61 (x : Evidence) :
    review check_f5f9713e0230_61 x = .criminal ↔ supported check_f5f9713e0230_61 x :=
  supported_iff check_f5f9713e0230_61 x
example : tests check_f5f9713e0230_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十八条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_baf0b35fe86c_38 : Rule := ⟨"baf0b35fe86c_38", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_baf0b35fe86c_38 (x : Evidence) :
    review check_baf0b35fe86c_38 x = .follow ↔ supported check_baf0b35fe86c_38 x :=
  supported_iff check_baf0b35fe86c_38 x
example : tests check_baf0b35fe86c_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_baf0b35fe86c_44 : Rule := ⟨"baf0b35fe86c_44", .criminal, "构成犯罪的"⟩
theorem rule_baf0b35fe86c_44 (x : Evidence) :
    review check_baf0b35fe86c_44 x = .criminal ↔ supported check_baf0b35fe86c_44 x :=
  supported_iff check_baf0b35fe86c_44 x
example : tests check_baf0b35fe86c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9884e0b93c7b_32 : Rule := ⟨"9884e0b93c7b_32", .criminal, "构成犯罪的"⟩
theorem rule_9884e0b93c7b_32 (x : Evidence) :
    review check_9884e0b93c7b_32 x = .criminal ↔ supported check_9884e0b93c7b_32 x :=
  supported_iff check_9884e0b93c7b_32 x
example : tests check_9884e0b93c7b_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1fe0527a545_23 : Rule := ⟨"d1fe0527a545_23", .criminal, "构成犯罪的"⟩
theorem rule_d1fe0527a545_23 (x : Evidence) :
    review check_d1fe0527a545_23 x = .criminal ↔ supported check_d1fe0527a545_23 x :=
  supported_iff check_d1fe0527a545_23 x
example : tests check_d1fe0527a545_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第二十四条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d1fe0527a545_24 : Rule := ⟨"d1fe0527a545_24", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_d1fe0527a545_24 (x : Evidence) :
    review check_d1fe0527a545_24 x = .follow ↔ supported check_d1fe0527a545_24 x :=
  supported_iff check_d1fe0527a545_24 x
example : tests check_d1fe0527a545_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b3fd1a20095_24 : Rule := ⟨"9b3fd1a20095_24", .criminal, "构成犯罪的"⟩
theorem rule_9b3fd1a20095_24 (x : Evidence) :
    review check_9b3fd1a20095_24 x = .criminal ↔ supported check_9b3fd1a20095_24 x :=
  supported_iff check_9b3fd1a20095_24 x
example : tests check_9b3fd1a20095_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9b3fd1a20095_25 : Rule := ⟨"9b3fd1a20095_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9b3fd1a20095_25 (x : Evidence) :
    review check_9b3fd1a20095_25 x = .follow ↔ supported check_9b3fd1a20095_25 x :=
  supported_iff check_9b3fd1a20095_25 x
example : tests check_9b3fd1a20095_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1729a8f7a203_42 : Rule := ⟨"1729a8f7a203_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1729a8f7a203_42 (x : Evidence) :
    review check_1729a8f7a203_42 x = .follow ↔ supported check_1729a8f7a203_42 x :=
  supported_iff check_1729a8f7a203_42 x
example : tests check_1729a8f7a203_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1729a8f7a203_47 : Rule := ⟨"1729a8f7a203_47", .criminal, "构成犯罪的"⟩
theorem rule_1729a8f7a203_47 (x : Evidence) :
    review check_1729a8f7a203_47 x = .criminal ↔ supported check_1729a8f7a203_47 x :=
  supported_iff check_1729a8f7a203_47 x
example : tests check_1729a8f7a203_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e841f9f58b3b_26 : Rule := ⟨"e841f9f58b3b_26", .criminal, "构成犯罪的"⟩
theorem rule_e841f9f58b3b_26 (x : Evidence) :
    review check_e841f9f58b3b_26 x = .criminal ↔ supported check_e841f9f58b3b_26 x :=
  supported_iff check_e841f9f58b3b_26 x
example : tests check_e841f9f58b3b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3a759068a4b_57 : Rule := ⟨"a3a759068a4b_57", .criminal, "构成犯罪的"⟩
theorem rule_a3a759068a4b_57 (x : Evidence) :
    review check_a3a759068a4b_57 x = .criminal ↔ supported check_a3a759068a4b_57 x :=
  supported_iff check_a3a759068a4b_57 x
example : tests check_a3a759068a4b_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_093afb1bf54f_40 : Rule := ⟨"093afb1bf54f_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_093afb1bf54f_40 (x : Evidence) :
    review check_093afb1bf54f_40 x = .follow ↔ supported check_093afb1bf54f_40 x :=
  supported_iff check_093afb1bf54f_40 x
example : tests check_093afb1bf54f_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb13cb02385b_33 : Rule := ⟨"cb13cb02385b_33", .criminal, "构成犯罪的"⟩
theorem rule_cb13cb02385b_33 (x : Evidence) :
    review check_cb13cb02385b_33 x = .criminal ↔ supported check_cb13cb02385b_33 x :=
  supported_iff check_cb13cb02385b_33 x
example : tests check_cb13cb02385b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c00ed16539d1_35 : Rule := ⟨"c00ed16539d1_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c00ed16539d1_35 (x : Evidence) :
    review check_c00ed16539d1_35 x = .follow ↔ supported check_c00ed16539d1_35 x :=
  supported_iff check_c00ed16539d1_35 x
example : tests check_c00ed16539d1_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbeff2c52096_63 : Rule := ⟨"cbeff2c52096_63", .criminal, "构成犯罪的"⟩
theorem rule_cbeff2c52096_63 (x : Evidence) :
    review check_cbeff2c52096_63 x = .criminal ↔ supported check_cbeff2c52096_63 x :=
  supported_iff check_cbeff2c52096_63 x
example : tests check_cbeff2c52096_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51c67d151935_21 : Rule := ⟨"51c67d151935_21", .criminal, "构成犯罪的"⟩
theorem rule_51c67d151935_21 (x : Evidence) :
    review check_51c67d151935_21 x = .criminal ↔ supported check_51c67d151935_21 x :=
  supported_iff check_51c67d151935_21 x
example : tests check_51c67d151935_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b15aa76890a7_29 : Rule := ⟨"b15aa76890a7_29", .criminal, "构成犯罪的"⟩
theorem rule_b15aa76890a7_29 (x : Evidence) :
    review check_b15aa76890a7_29 x = .criminal ↔ supported check_b15aa76890a7_29 x :=
  supported_iff check_b15aa76890a7_29 x
example : tests check_b15aa76890a7_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b15aa76890a7_30 : Rule := ⟨"b15aa76890a7_30", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_b15aa76890a7_30 (x : Evidence) :
    review check_b15aa76890a7_30 x = .follow ↔ supported check_b15aa76890a7_30 x :=
  supported_iff check_b15aa76890a7_30 x
example : tests check_b15aa76890a7_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9d4d3f23301_27 : Rule := ⟨"a9d4d3f23301_27", .criminal, "构成犯罪的"⟩
theorem rule_a9d4d3f23301_27 (x : Evidence) :
    review check_a9d4d3f23301_27 x = .criminal ↔ supported check_a9d4d3f23301_27 x :=
  supported_iff check_a9d4d3f23301_27 x
example : tests check_a9d4d3f23301_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2c8faa8e105d_36 : Rule := ⟨"2c8faa8e105d_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2c8faa8e105d_36 (x : Evidence) :
    review check_2c8faa8e105d_36 x = .follow ↔ supported check_2c8faa8e105d_36 x :=
  supported_iff check_2c8faa8e105d_36 x
example : tests check_2c8faa8e105d_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c8faa8e105d_38 : Rule := ⟨"2c8faa8e105d_38", .criminal, "构成犯罪的"⟩
theorem rule_2c8faa8e105d_38 (x : Evidence) :
    review check_2c8faa8e105d_38 x = .criminal ↔ supported check_2c8faa8e105d_38 x :=
  supported_iff check_2c8faa8e105d_38 x
example : tests check_2c8faa8e105d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5bb76533898f_34 : Rule := ⟨"5bb76533898f_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5bb76533898f_34 (x : Evidence) :
    review check_5bb76533898f_34 x = .follow ↔ supported check_5bb76533898f_34 x :=
  supported_iff check_5bb76533898f_34 x
example : tests check_5bb76533898f_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5bb76533898f_35 : Rule := ⟨"5bb76533898f_35", .criminal, "构成犯罪的"⟩
theorem rule_5bb76533898f_35 (x : Evidence) :
    review check_5bb76533898f_35 x = .criminal ↔ supported check_5bb76533898f_35 x :=
  supported_iff check_5bb76533898f_35 x
example : tests check_5bb76533898f_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5bb76533898f_36 : Rule := ⟨"5bb76533898f_36", .criminal, "构成犯罪的"⟩
theorem rule_5bb76533898f_36 (x : Evidence) :
    review check_5bb76533898f_36 x = .criminal ↔ supported check_5bb76533898f_36 x :=
  supported_iff check_5bb76533898f_36 x
example : tests check_5bb76533898f_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第四十五条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7028c42ba2d4_45 : Rule := ⟨"7028c42ba2d4_45", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_7028c42ba2d4_45 (x : Evidence) :
    review check_7028c42ba2d4_45 x = .follow ↔ supported check_7028c42ba2d4_45 x :=
  supported_iff check_7028c42ba2d4_45 x
example : tests check_7028c42ba2d4_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7028c42ba2d4_47 : Rule := ⟨"7028c42ba2d4_47", .criminal, "构成犯罪的"⟩
theorem rule_7028c42ba2d4_47 (x : Evidence) :
    review check_7028c42ba2d4_47 x = .criminal ↔ supported check_7028c42ba2d4_47 x :=
  supported_iff check_7028c42ba2d4_47 x
example : tests check_7028c42ba2d4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc61a6a7e48a_25 : Rule := ⟨"bc61a6a7e48a_25", .criminal, "构成犯罪的"⟩
theorem rule_bc61a6a7e48a_25 (x : Evidence) :
    review check_bc61a6a7e48a_25 x = .criminal ↔ supported check_bc61a6a7e48a_25 x :=
  supported_iff check_bc61a6a7e48a_25 x
example : tests check_bc61a6a7e48a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_9c37f08165b3_5 : Rule := ⟨"9c37f08165b3_5", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_9c37f08165b3_5 (x : Evidence) :
    review check_9c37f08165b3_5 x = .follow ↔ supported check_9c37f08165b3_5 x :=
  supported_iff check_9c37f08165b3_5 x
example : tests check_9c37f08165b3_5 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bd25fc7e989_42 : Rule := ⟨"9bd25fc7e989_42", .criminal, "构成犯罪的"⟩
theorem rule_9bd25fc7e989_42 (x : Evidence) :
    review check_9bd25fc7e989_42 x = .criminal ↔ supported check_9bd25fc7e989_42 x :=
  supported_iff check_9bd25fc7e989_42 x
example : tests check_9bd25fc7e989_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bd25fc7e989_45 : Rule := ⟨"9bd25fc7e989_45", .criminal, "构成犯罪的"⟩
theorem rule_9bd25fc7e989_45 (x : Evidence) :
    review check_9bd25fc7e989_45 x = .criminal ↔ supported check_9bd25fc7e989_45 x :=
  supported_iff check_9bd25fc7e989_45 x
example : tests check_9bd25fc7e989_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e0e9044255aa_41 : Rule := ⟨"e0e9044255aa_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e0e9044255aa_41 (x : Evidence) :
    review check_e0e9044255aa_41 x = .follow ↔ supported check_e0e9044255aa_41 x :=
  supported_iff check_e0e9044255aa_41 x
example : tests check_e0e9044255aa_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cf0aa85e823_28 : Rule := ⟨"3cf0aa85e823_28", .criminal, "构成犯罪的"⟩
theorem rule_3cf0aa85e823_28 (x : Evidence) :
    review check_3cf0aa85e823_28 x = .criminal ↔ supported check_3cf0aa85e823_28 x :=
  supported_iff check_3cf0aa85e823_28 x
example : tests check_3cf0aa85e823_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cf0aa85e823_29 : Rule := ⟨"3cf0aa85e823_29", .criminal, "构成犯罪的"⟩
theorem rule_3cf0aa85e823_29 (x : Evidence) :
    review check_3cf0aa85e823_29 x = .criminal ↔ supported check_3cf0aa85e823_29 x :=
  supported_iff check_3cf0aa85e823_29 x
example : tests check_3cf0aa85e823_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
