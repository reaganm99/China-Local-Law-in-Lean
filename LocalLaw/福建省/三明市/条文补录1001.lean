import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c289e5bf08d1_25 : Rule := ⟨"c289e5bf08d1_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c289e5bf08d1_25 (x : Evidence) :
    review check_c289e5bf08d1_25 x = .follow ↔ supported check_c289e5bf08d1_25 x :=
  supported_iff check_c289e5bf08d1_25 x
example : tests check_c289e5bf08d1_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff7e433215ed_27 : Rule := ⟨"ff7e433215ed_27", .criminal, "构成犯罪的"⟩
theorem rule_ff7e433215ed_27 (x : Evidence) :
    review check_ff7e433215ed_27 x = .criminal ↔ supported check_ff7e433215ed_27 x :=
  supported_iff check_ff7e433215ed_27 x
example : tests check_ff7e433215ed_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c728bf1fa98c_35 : Rule := ⟨"c728bf1fa98c_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c728bf1fa98c_35 (x : Evidence) :
    review check_c728bf1fa98c_35 x = .follow ↔ supported check_c728bf1fa98c_35 x :=
  supported_iff check_c728bf1fa98c_35 x
example : tests check_c728bf1fa98c_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第十六条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5ce5789478fa_16 : Rule := ⟨"5ce5789478fa_16", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5ce5789478fa_16 (x : Evidence) :
    review check_5ce5789478fa_16 x = .follow ↔ supported check_5ce5789478fa_16 x :=
  supported_iff check_5ce5789478fa_16 x
example : tests check_5ce5789478fa_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_44748d93c05a_32 : Rule := ⟨"44748d93c05a_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_44748d93c05a_32 (x : Evidence) :
    review check_44748d93c05a_32 x = .follow ↔ supported check_44748d93c05a_32 x :=
  supported_iff check_44748d93c05a_32 x
example : tests check_44748d93c05a_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_54cd20e80166_44 : Rule := ⟨"54cd20e80166_44", .criminal, "构成犯罪的"⟩
theorem rule_54cd20e80166_44 (x : Evidence) :
    review check_54cd20e80166_44 x = .criminal ↔ supported check_54cd20e80166_44 x :=
  supported_iff check_54cd20e80166_44 x
example : tests check_54cd20e80166_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54cd20e80166_45 : Rule := ⟨"54cd20e80166_45", .criminal, "构成犯罪的"⟩
theorem rule_54cd20e80166_45 (x : Evidence) :
    review check_54cd20e80166_45 x = .criminal ↔ supported check_54cd20e80166_45 x :=
  supported_iff check_54cd20e80166_45 x
example : tests check_54cd20e80166_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_51ba0741494a_32 : Rule := ⟨"51ba0741494a_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_51ba0741494a_32 (x : Evidence) :
    review check_51ba0741494a_32 x = .follow ↔ supported check_51ba0741494a_32 x :=
  supported_iff check_51ba0741494a_32 x
example : tests check_51ba0741494a_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f75aaeb10db0_37 : Rule := ⟨"f75aaeb10db0_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f75aaeb10db0_37 (x : Evidence) :
    review check_f75aaeb10db0_37 x = .follow ↔ supported check_f75aaeb10db0_37 x :=
  supported_iff check_f75aaeb10db0_37 x
example : tests check_f75aaeb10db0_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53a1c2d03c6e_27 : Rule := ⟨"53a1c2d03c6e_27", .criminal, "构成犯罪的"⟩
theorem rule_53a1c2d03c6e_27 (x : Evidence) :
    review check_53a1c2d03c6e_27 x = .criminal ↔ supported check_53a1c2d03c6e_27 x :=
  supported_iff check_53a1c2d03c6e_27 x
example : tests check_53a1c2d03c6e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
