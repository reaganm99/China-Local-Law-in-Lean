import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d3b3ec594ca7_36 : Rule := ⟨"d3b3ec594ca7_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d3b3ec594ca7_36 (x : Evidence) :
    review check_d3b3ec594ca7_36 x = .follow ↔ supported check_d3b3ec594ca7_36 x :=
  supported_iff check_d3b3ec594ca7_36 x
example : tests check_d3b3ec594ca7_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fde7b61664bb_43 : Rule := ⟨"fde7b61664bb_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fde7b61664bb_43 (x : Evidence) :
    review check_fde7b61664bb_43 x = .follow ↔ supported check_fde7b61664bb_43 x :=
  supported_iff check_fde7b61664bb_43 x
example : tests check_fde7b61664bb_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c5f5dd99b720_37 : Rule := ⟨"c5f5dd99b720_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c5f5dd99b720_37 (x : Evidence) :
    review check_c5f5dd99b720_37 x = .follow ↔ supported check_c5f5dd99b720_37 x :=
  supported_iff check_c5f5dd99b720_37 x
example : tests check_c5f5dd99b720_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8e7a61b3b04c_34 : Rule := ⟨"8e7a61b3b04c_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8e7a61b3b04c_34 (x : Evidence) :
    review check_8e7a61b3b04c_34 x = .follow ↔ supported check_8e7a61b3b04c_34 x :=
  supported_iff check_8e7a61b3b04c_34 x
example : tests check_8e7a61b3b04c_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e7a61b3b04c_35 : Rule := ⟨"8e7a61b3b04c_35", .criminal, "构成犯罪的"⟩
theorem rule_8e7a61b3b04c_35 (x : Evidence) :
    review check_8e7a61b3b04c_35 x = .criminal ↔ supported check_8e7a61b3b04c_35 x :=
  supported_iff check_8e7a61b3b04c_35 x
example : tests check_8e7a61b3b04c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7226f18ca2a7_17 : Rule := ⟨"7226f18ca2a7_17", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7226f18ca2a7_17 (x : Evidence) :
    review check_7226f18ca2a7_17 x = .follow ↔ supported check_7226f18ca2a7_17 x :=
  supported_iff check_7226f18ca2a7_17 x
example : tests check_7226f18ca2a7_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
