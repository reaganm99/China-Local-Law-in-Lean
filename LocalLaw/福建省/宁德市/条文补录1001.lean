import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a22f20a4fa58_34 : Rule := ⟨"a22f20a4fa58_34", .criminal, "构成犯罪的"⟩
theorem rule_a22f20a4fa58_34 (x : Evidence) :
    review check_a22f20a4fa58_34 x = .criminal ↔ supported check_a22f20a4fa58_34 x :=
  supported_iff check_a22f20a4fa58_34 x
example : tests check_a22f20a4fa58_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b1ed619d3fc4_29 : Rule := ⟨"b1ed619d3fc4_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b1ed619d3fc4_29 (x : Evidence) :
    review check_b1ed619d3fc4_29 x = .follow ↔ supported check_b1ed619d3fc4_29 x :=
  supported_iff check_b1ed619d3fc4_29 x
example : tests check_b1ed619d3fc4_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1afae8ff2aa6_56 : Rule := ⟨"1afae8ff2aa6_56", .criminal, "构成犯罪的"⟩
theorem rule_1afae8ff2aa6_56 (x : Evidence) :
    review check_1afae8ff2aa6_56 x = .criminal ↔ supported check_1afae8ff2aa6_56 x :=
  supported_iff check_1afae8ff2aa6_56 x
example : tests check_1afae8ff2aa6_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1afae8ff2aa6_57 : Rule := ⟨"1afae8ff2aa6_57", .criminal, "构成犯罪的"⟩
theorem rule_1afae8ff2aa6_57 (x : Evidence) :
    review check_1afae8ff2aa6_57 x = .criminal ↔ supported check_1afae8ff2aa6_57 x :=
  supported_iff check_1afae8ff2aa6_57 x
example : tests check_1afae8ff2aa6_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_aa29410bbfca_24 : Rule := ⟨"aa29410bbfca_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_aa29410bbfca_24 (x : Evidence) :
    review check_aa29410bbfca_24 x = .follow ↔ supported check_aa29410bbfca_24 x :=
  supported_iff check_aa29410bbfca_24 x
example : tests check_aa29410bbfca_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8469af3207e6_39 : Rule := ⟨"8469af3207e6_39", .criminal, "构成犯罪的"⟩
theorem rule_8469af3207e6_39 (x : Evidence) :
    review check_8469af3207e6_39 x = .criminal ↔ supported check_8469af3207e6_39 x :=
  supported_iff check_8469af3207e6_39 x
example : tests check_8469af3207e6_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1f7454a102f4_24 : Rule := ⟨"1f7454a102f4_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1f7454a102f4_24 (x : Evidence) :
    review check_1f7454a102f4_24 x = .follow ↔ supported check_1f7454a102f4_24 x :=
  supported_iff check_1f7454a102f4_24 x
example : tests check_1f7454a102f4_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1663955cf742_22 : Rule := ⟨"1663955cf742_22", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1663955cf742_22 (x : Evidence) :
    review check_1663955cf742_22 x = .follow ↔ supported check_1663955cf742_22 x :=
  supported_iff check_1663955cf742_22 x
example : tests check_1663955cf742_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1663955cf742_27 : Rule := ⟨"1663955cf742_27", .criminal, "构成犯罪的"⟩
theorem rule_1663955cf742_27 (x : Evidence) :
    review check_1663955cf742_27 x = .criminal ↔ supported check_1663955cf742_27 x :=
  supported_iff check_1663955cf742_27 x
example : tests check_1663955cf742_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_d8a11a7b0d59_26 : Rule := ⟨"d8a11a7b0d59_26", .criminal, "构成犯罪的"⟩
theorem rule_d8a11a7b0d59_26 (x : Evidence) :
    review check_d8a11a7b0d59_26 x = .criminal ↔ supported check_d8a11a7b0d59_26 x :=
  supported_iff check_d8a11a7b0d59_26 x
example : tests check_d8a11a7b0d59_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ba834c66766_28 : Rule := ⟨"1ba834c66766_28", .criminal, "构成犯罪的"⟩
theorem rule_1ba834c66766_28 (x : Evidence) :
    review check_1ba834c66766_28 x = .criminal ↔ supported check_1ba834c66766_28 x :=
  supported_iff check_1ba834c66766_28 x
example : tests check_1ba834c66766_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7d4f54d272e5_32 : Rule := ⟨"7d4f54d272e5_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7d4f54d272e5_32 (x : Evidence) :
    review check_7d4f54d272e5_32 x = .follow ↔ supported check_7d4f54d272e5_32 x :=
  supported_iff check_7d4f54d272e5_32 x
example : tests check_7d4f54d272e5_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_d7fa16089cf9_25 : Rule := ⟨"d7fa16089cf9_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d7fa16089cf9_25 (x : Evidence) :
    review check_d7fa16089cf9_25 x = .follow ↔ supported check_d7fa16089cf9_25 x :=
  supported_iff check_d7fa16089cf9_25 x
example : tests check_d7fa16089cf9_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
