import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39234059e347_29 : Rule := ⟨"39234059e347_29", .criminal, "构成犯罪的"⟩
theorem rule_39234059e347_29 (x : Evidence) :
    review check_39234059e347_29 x = .criminal ↔ supported check_39234059e347_29 x :=
  supported_iff check_39234059e347_29 x
example : tests check_39234059e347_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e46446fe4ad_29 : Rule := ⟨"2e46446fe4ad_29", .criminal, "构成犯罪的"⟩
theorem rule_2e46446fe4ad_29 (x : Evidence) :
    review check_2e46446fe4ad_29 x = .criminal ↔ supported check_2e46446fe4ad_29 x :=
  supported_iff check_2e46446fe4ad_29 x
example : tests check_2e46446fe4ad_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bcbf1f710e4_29 : Rule := ⟨"6bcbf1f710e4_29", .criminal, "构成犯罪的"⟩
theorem rule_6bcbf1f710e4_29 (x : Evidence) :
    review check_6bcbf1f710e4_29 x = .criminal ↔ supported check_6bcbf1f710e4_29 x :=
  supported_iff check_6bcbf1f710e4_29 x
example : tests check_6bcbf1f710e4_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ff37d4643af_36 : Rule := ⟨"7ff37d4643af_36", .criminal, "构成犯罪的"⟩
theorem rule_7ff37d4643af_36 (x : Evidence) :
    review check_7ff37d4643af_36 x = .criminal ↔ supported check_7ff37d4643af_36 x :=
  supported_iff check_7ff37d4643af_36 x
example : tests check_7ff37d4643af_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ff37d4643af_38 : Rule := ⟨"7ff37d4643af_38", .criminal, "构成犯罪的"⟩
theorem rule_7ff37d4643af_38 (x : Evidence) :
    review check_7ff37d4643af_38 x = .criminal ↔ supported check_7ff37d4643af_38 x :=
  supported_iff check_7ff37d4643af_38 x
example : tests check_7ff37d4643af_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1635d5953e7_29 : Rule := ⟨"d1635d5953e7_29", .criminal, "构成犯罪的"⟩
theorem rule_d1635d5953e7_29 (x : Evidence) :
    review check_d1635d5953e7_29 x = .criminal ↔ supported check_d1635d5953e7_29 x :=
  supported_iff check_d1635d5953e7_29 x
example : tests check_d1635d5953e7_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1635d5953e7_30 : Rule := ⟨"d1635d5953e7_30", .criminal, "构成犯罪的"⟩
theorem rule_d1635d5953e7_30 (x : Evidence) :
    review check_d1635d5953e7_30 x = .criminal ↔ supported check_d1635d5953e7_30 x :=
  supported_iff check_d1635d5953e7_30 x
example : tests check_d1635d5953e7_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91b5f1221b2f_35 : Rule := ⟨"91b5f1221b2f_35", .criminal, "构成犯罪的"⟩
theorem rule_91b5f1221b2f_35 (x : Evidence) :
    review check_91b5f1221b2f_35 x = .criminal ↔ supported check_91b5f1221b2f_35 x :=
  supported_iff check_91b5f1221b2f_35 x
example : tests check_91b5f1221b2f_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_6e496d53be81_12 : Rule := ⟨"6e496d53be81_12", .regulations, "法律、法规另有规定的"⟩
theorem rule_6e496d53be81_12 (x : Evidence) :
    review check_6e496d53be81_12 x = .follow ↔ supported check_6e496d53be81_12 x :=
  supported_iff check_6e496d53be81_12 x
example : tests check_6e496d53be81_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e496d53be81_28 : Rule := ⟨"6e496d53be81_28", .criminal, "构成犯罪的"⟩
theorem rule_6e496d53be81_28 (x : Evidence) :
    review check_6e496d53be81_28 x = .criminal ↔ supported check_6e496d53be81_28 x :=
  supported_iff check_6e496d53be81_28 x
example : tests check_6e496d53be81_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a0db946e73b_47 : Rule := ⟨"0a0db946e73b_47", .criminal, "构成犯罪的"⟩
theorem rule_0a0db946e73b_47 (x : Evidence) :
    review check_0a0db946e73b_47 x = .criminal ↔ supported check_0a0db946e73b_47 x :=
  supported_iff check_0a0db946e73b_47 x
example : tests check_0a0db946e73b_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cb46f0e8a75_37 : Rule := ⟨"9cb46f0e8a75_37", .criminal, "构成犯罪的"⟩
theorem rule_9cb46f0e8a75_37 (x : Evidence) :
    review check_9cb46f0e8a75_37 x = .criminal ↔ supported check_9cb46f0e8a75_37 x :=
  supported_iff check_9cb46f0e8a75_37 x
example : tests check_9cb46f0e8a75_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af3e5da15d36_32 : Rule := ⟨"af3e5da15d36_32", .criminal, "构成犯罪的"⟩
theorem rule_af3e5da15d36_32 (x : Evidence) :
    review check_af3e5da15d36_32 x = .criminal ↔ supported check_af3e5da15d36_32 x :=
  supported_iff check_af3e5da15d36_32 x
example : tests check_af3e5da15d36_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af3e5da15d36_35 : Rule := ⟨"af3e5da15d36_35", .criminal, "构成犯罪的"⟩
theorem rule_af3e5da15d36_35 (x : Evidence) :
    review check_af3e5da15d36_35 x = .criminal ↔ supported check_af3e5da15d36_35 x :=
  supported_iff check_af3e5da15d36_35 x
example : tests check_af3e5da15d36_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
