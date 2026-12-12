import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be880f346a46_39 : Rule := ⟨"be880f346a46_39", .criminal, "构成犯罪的"⟩
theorem rule_be880f346a46_39 (x : Evidence) :
    review check_be880f346a46_39 x = .criminal ↔ supported check_be880f346a46_39 x :=
  supported_iff check_be880f346a46_39 x
example : tests check_be880f346a46_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8e19ce71264_32 : Rule := ⟨"b8e19ce71264_32", .criminal, "构成犯罪的"⟩
theorem rule_b8e19ce71264_32 (x : Evidence) :
    review check_b8e19ce71264_32 x = .criminal ↔ supported check_b8e19ce71264_32 x :=
  supported_iff check_b8e19ce71264_32 x
example : tests check_b8e19ce71264_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b8e19ce71264_33 : Rule := ⟨"b8e19ce71264_33", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_b8e19ce71264_33 (x : Evidence) :
    review check_b8e19ce71264_33 x = .follow ↔ supported check_b8e19ce71264_33 x :=
  supported_iff check_b8e19ce71264_33 x
example : tests check_b8e19ce71264_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c4b1c1c3b9c8_36 : Rule := ⟨"c4b1c1c3b9c8_36", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c4b1c1c3b9c8_36 (x : Evidence) :
    review check_c4b1c1c3b9c8_36 x = .follow ↔ supported check_c4b1c1c3b9c8_36 x :=
  supported_iff check_c4b1c1c3b9c8_36 x
example : tests check_c4b1c1c3b9c8_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4b1c1c3b9c8_39 : Rule := ⟨"c4b1c1c3b9c8_39", .criminal, "构成犯罪的"⟩
theorem rule_c4b1c1c3b9c8_39 (x : Evidence) :
    review check_c4b1c1c3b9c8_39 x = .criminal ↔ supported check_c4b1c1c3b9c8_39 x :=
  supported_iff check_c4b1c1c3b9c8_39 x
example : tests check_c4b1c1c3b9c8_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f5cbf1f075b_46 : Rule := ⟨"3f5cbf1f075b_46", .criminal, "构成犯罪的"⟩
theorem rule_3f5cbf1f075b_46 (x : Evidence) :
    review check_3f5cbf1f075b_46 x = .criminal ↔ supported check_3f5cbf1f075b_46 x :=
  supported_iff check_3f5cbf1f075b_46 x
example : tests check_3f5cbf1f075b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第二十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0c516cd0c8c6_24 : Rule := ⟨"0c516cd0c8c6_24", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_0c516cd0c8c6_24 (x : Evidence) :
    review check_0c516cd0c8c6_24 x = .follow ↔ supported check_0c516cd0c8c6_24 x :=
  supported_iff check_0c516cd0c8c6_24 x
example : tests check_0c516cd0c8c6_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第三十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_cbccb66906a4_31 : Rule := ⟨"cbccb66906a4_31", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_cbccb66906a4_31 (x : Evidence) :
    review check_cbccb66906a4_31 x = .follow ↔ supported check_cbccb66906a4_31 x :=
  supported_iff check_cbccb66906a4_31 x
example : tests check_cbccb66906a4_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
