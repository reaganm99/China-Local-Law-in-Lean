import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第二十五条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b63c04058019_25 : Rule := ⟨"b63c04058019_25", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b63c04058019_25 (x : Evidence) :
    review check_b63c04058019_25 x = .follow ↔ supported check_b63c04058019_25 x :=
  supported_iff check_b63c04058019_25 x
example : tests check_b63c04058019_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c131f019448e_26 : Rule := ⟨"c131f019448e_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c131f019448e_26 (x : Evidence) :
    review check_c131f019448e_26 x = .follow ↔ supported check_c131f019448e_26 x :=
  supported_iff check_c131f019448e_26 x
example : tests check_c131f019448e_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c131f019448e_27 : Rule := ⟨"c131f019448e_27", .criminal, "构成犯罪的"⟩
theorem rule_c131f019448e_27 (x : Evidence) :
    review check_c131f019448e_27 x = .criminal ↔ supported check_c131f019448e_27 x :=
  supported_iff check_c131f019448e_27 x
example : tests check_c131f019448e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d6264079e64_33 : Rule := ⟨"7d6264079e64_33", .criminal, "构成犯罪的"⟩
theorem rule_7d6264079e64_33 (x : Evidence) :
    review check_7d6264079e64_33 x = .criminal ↔ supported check_7d6264079e64_33 x :=
  supported_iff check_7d6264079e64_33 x
example : tests check_7d6264079e64_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d6264079e64_34 : Rule := ⟨"7d6264079e64_34", .criminal, "构成犯罪的"⟩
theorem rule_7d6264079e64_34 (x : Evidence) :
    review check_7d6264079e64_34 x = .criminal ↔ supported check_7d6264079e64_34 x :=
  supported_iff check_7d6264079e64_34 x
example : tests check_7d6264079e64_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十七条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bfeb50896226_67 : Rule := ⟨"bfeb50896226_67", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_bfeb50896226_67 (x : Evidence) :
    review check_bfeb50896226_67 x = .follow ↔ supported check_bfeb50896226_67 x :=
  supported_iff check_bfeb50896226_67 x
example : tests check_bfeb50896226_67 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_541bb13ef9fa_40 : Rule := ⟨"541bb13ef9fa_40", .criminal, "构成犯罪的"⟩
theorem rule_541bb13ef9fa_40 (x : Evidence) :
    review check_541bb13ef9fa_40 x = .criminal ↔ supported check_541bb13ef9fa_40 x :=
  supported_iff check_541bb13ef9fa_40 x
example : tests check_541bb13ef9fa_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
