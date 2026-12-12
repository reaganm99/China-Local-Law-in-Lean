import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7678dc79ca7b_38 : Rule := ⟨"7678dc79ca7b_38", .criminal, "构成犯罪的"⟩
theorem rule_7678dc79ca7b_38 (x : Evidence) :
    review check_7678dc79ca7b_38 x = .criminal ↔ supported check_7678dc79ca7b_38 x :=
  supported_iff check_7678dc79ca7b_38 x
example : tests check_7678dc79ca7b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd3283d9c163_31 : Rule := ⟨"cd3283d9c163_31", .criminal, "构成犯罪的"⟩
theorem rule_cd3283d9c163_31 (x : Evidence) :
    review check_cd3283d9c163_31 x = .criminal ↔ supported check_cd3283d9c163_31 x :=
  supported_iff check_cd3283d9c163_31 x
example : tests check_cd3283d9c163_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abb49b143a3f_24 : Rule := ⟨"abb49b143a3f_24", .criminal, "构成犯罪的"⟩
theorem rule_abb49b143a3f_24 (x : Evidence) :
    review check_abb49b143a3f_24 x = .criminal ↔ supported check_abb49b143a3f_24 x :=
  supported_iff check_abb49b143a3f_24 x
example : tests check_abb49b143a3f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf4631e12b72_28 : Rule := ⟨"cf4631e12b72_28", .criminal, "构成犯罪的"⟩
theorem rule_cf4631e12b72_28 (x : Evidence) :
    review check_cf4631e12b72_28 x = .criminal ↔ supported check_cf4631e12b72_28 x :=
  supported_iff check_cf4631e12b72_28 x
example : tests check_cf4631e12b72_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cf4631e12b72_29 : Rule := ⟨"cf4631e12b72_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cf4631e12b72_29 (x : Evidence) :
    review check_cf4631e12b72_29 x = .follow ↔ supported check_cf4631e12b72_29 x :=
  supported_iff check_cf4631e12b72_29 x
example : tests check_cf4631e12b72_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5a84f254ab96_29 : Rule := ⟨"5a84f254ab96_29", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_5a84f254ab96_29 (x : Evidence) :
    review check_5a84f254ab96_29 x = .follow ↔ supported check_5a84f254ab96_29 x :=
  supported_iff check_5a84f254ab96_29 x
example : tests check_5a84f254ab96_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d52a1278cf9_33 : Rule := ⟨"5d52a1278cf9_33", .criminal, "构成犯罪的"⟩
theorem rule_5d52a1278cf9_33 (x : Evidence) :
    review check_5d52a1278cf9_33 x = .criminal ↔ supported check_5d52a1278cf9_33 x :=
  supported_iff check_5d52a1278cf9_33 x
example : tests check_5d52a1278cf9_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第四十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_049b5ff1637b_45 : Rule := ⟨"049b5ff1637b_45", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_049b5ff1637b_45 (x : Evidence) :
    review check_049b5ff1637b_45 x = .follow ↔ supported check_049b5ff1637b_45 x :=
  supported_iff check_049b5ff1637b_45 x
example : tests check_049b5ff1637b_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_049b5ff1637b_50 : Rule := ⟨"049b5ff1637b_50", .criminal, "构成犯罪的"⟩
theorem rule_049b5ff1637b_50 (x : Evidence) :
    review check_049b5ff1637b_50 x = .criminal ↔ supported check_049b5ff1637b_50 x :=
  supported_iff check_049b5ff1637b_50 x
example : tests check_049b5ff1637b_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_049b5ff1637b_51 : Rule := ⟨"049b5ff1637b_51", .criminal, "构成犯罪的"⟩
theorem rule_049b5ff1637b_51 (x : Evidence) :
    review check_049b5ff1637b_51 x = .criminal ↔ supported check_049b5ff1637b_51 x :=
  supported_iff check_049b5ff1637b_51 x
example : tests check_049b5ff1637b_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c60ebdb02dd1_10 : Rule := ⟨"c60ebdb02dd1_10", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c60ebdb02dd1_10 (x : Evidence) :
    review check_c60ebdb02dd1_10 x = .follow ↔ supported check_c60ebdb02dd1_10 x :=
  supported_iff check_c60ebdb02dd1_10 x
example : tests check_c60ebdb02dd1_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01a1ca8ec1fb_19 : Rule := ⟨"01a1ca8ec1fb_19", .criminal, "构成犯罪的"⟩
theorem rule_01a1ca8ec1fb_19 (x : Evidence) :
    review check_01a1ca8ec1fb_19 x = .criminal ↔ supported check_01a1ca8ec1fb_19 x :=
  supported_iff check_01a1ca8ec1fb_19 x
example : tests check_01a1ca8ec1fb_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e18d872fbe8c_56 : Rule := ⟨"e18d872fbe8c_56", .criminal, "构成犯罪的"⟩
theorem rule_e18d872fbe8c_56 (x : Evidence) :
    review check_e18d872fbe8c_56 x = .criminal ↔ supported check_e18d872fbe8c_56 x :=
  supported_iff check_e18d872fbe8c_56 x
example : tests check_e18d872fbe8c_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee218804171f_33 : Rule := ⟨"ee218804171f_33", .criminal, "构成犯罪的"⟩
theorem rule_ee218804171f_33 (x : Evidence) :
    review check_ee218804171f_33 x = .criminal ↔ supported check_ee218804171f_33 x :=
  supported_iff check_ee218804171f_33 x
example : tests check_ee218804171f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee218804171f_35 : Rule := ⟨"ee218804171f_35", .criminal, "构成犯罪的"⟩
theorem rule_ee218804171f_35 (x : Evidence) :
    review check_ee218804171f_35 x = .criminal ↔ supported check_ee218804171f_35 x :=
  supported_iff check_ee218804171f_35 x
example : tests check_ee218804171f_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
