import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43f60a68e5f4_47 : Rule := ⟨"43f60a68e5f4_47", .criminal, "构成犯罪的"⟩
theorem rule_43f60a68e5f4_47 (x : Evidence) :
    review check_43f60a68e5f4_47 x = .criminal ↔ supported check_43f60a68e5f4_47 x :=
  supported_iff check_43f60a68e5f4_47 x
example : tests check_43f60a68e5f4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_43f60a68e5f4_48 : Rule := ⟨"43f60a68e5f4_48", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_43f60a68e5f4_48 (x : Evidence) :
    review check_43f60a68e5f4_48 x = .follow ↔ supported check_43f60a68e5f4_48 x :=
  supported_iff check_43f60a68e5f4_48 x
example : tests check_43f60a68e5f4_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c03a27a1bde6_41 : Rule := ⟨"c03a27a1bde6_41", .criminal, "构成犯罪的"⟩
theorem rule_c03a27a1bde6_41 (x : Evidence) :
    review check_c03a27a1bde6_41 x = .criminal ↔ supported check_c03a27a1bde6_41 x :=
  supported_iff check_c03a27a1bde6_41 x
example : tests check_c03a27a1bde6_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c03a27a1bde6_44 : Rule := ⟨"c03a27a1bde6_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_c03a27a1bde6_44 (x : Evidence) :
    review check_c03a27a1bde6_44 x = .follow ↔ supported check_c03a27a1bde6_44 x :=
  supported_iff check_c03a27a1bde6_44 x
example : tests check_c03a27a1bde6_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08883c70dd4b_45 : Rule := ⟨"08883c70dd4b_45", .criminal, "构成犯罪的"⟩
theorem rule_08883c70dd4b_45 (x : Evidence) :
    review check_08883c70dd4b_45 x = .criminal ↔ supported check_08883c70dd4b_45 x :=
  supported_iff check_08883c70dd4b_45 x
example : tests check_08883c70dd4b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第五十二条（节选）　对违反本条例的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_08883c70dd4b_52 : Rule := ⟨"08883c70dd4b_52", .regulations, "对违反本条例的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_08883c70dd4b_52 (x : Evidence) :
    review check_08883c70dd4b_52 x = .follow ↔ supported check_08883c70dd4b_52 x :=
  supported_iff check_08883c70dd4b_52 x
example : tests check_08883c70dd4b_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9967c2792ecc_47 : Rule := ⟨"9967c2792ecc_47", .criminal, "构成犯罪的"⟩
theorem rule_9967c2792ecc_47 (x : Evidence) :
    review check_9967c2792ecc_47 x = .criminal ↔ supported check_9967c2792ecc_47 x :=
  supported_iff check_9967c2792ecc_47 x
example : tests check_9967c2792ecc_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eefe054f758_19 : Rule := ⟨"9eefe054f758_19", .criminal, "构成犯罪的"⟩
theorem rule_9eefe054f758_19 (x : Evidence) :
    review check_9eefe054f758_19 x = .criminal ↔ supported check_9eefe054f758_19 x :=
  supported_iff check_9eefe054f758_19 x
example : tests check_9eefe054f758_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第二十条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9eefe054f758_20 : Rule := ⟨"9eefe054f758_20", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9eefe054f758_20 (x : Evidence) :
    review check_9eefe054f758_20 x = .follow ↔ supported check_9eefe054f758_20 x :=
  supported_iff check_9eefe054f758_20 x
example : tests check_9eefe054f758_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcc82348d1ae_21 : Rule := ⟨"fcc82348d1ae_21", .criminal, "构成犯罪的"⟩
theorem rule_fcc82348d1ae_21 (x : Evidence) :
    review check_fcc82348d1ae_21 x = .criminal ↔ supported check_fcc82348d1ae_21 x :=
  supported_iff check_fcc82348d1ae_21 x
example : tests check_fcc82348d1ae_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fcc82348d1ae_27 : Rule := ⟨"fcc82348d1ae_27", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_fcc82348d1ae_27 (x : Evidence) :
    review check_fcc82348d1ae_27 x = .follow ↔ supported check_fcc82348d1ae_27 x :=
  supported_iff check_fcc82348d1ae_27 x
example : tests check_fcc82348d1ae_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a072fd6734b9_32 : Rule := ⟨"a072fd6734b9_32", .criminal, "构成犯罪的"⟩
theorem rule_a072fd6734b9_32 (x : Evidence) :
    review check_a072fd6734b9_32 x = .criminal ↔ supported check_a072fd6734b9_32 x :=
  supported_iff check_a072fd6734b9_32 x
example : tests check_a072fd6734b9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a072fd6734b9_34 : Rule := ⟨"a072fd6734b9_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a072fd6734b9_34 (x : Evidence) :
    review check_a072fd6734b9_34 x = .follow ↔ supported check_a072fd6734b9_34 x :=
  supported_iff check_a072fd6734b9_34 x
example : tests check_a072fd6734b9_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ccd1e62d2979_31 : Rule := ⟨"ccd1e62d2979_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ccd1e62d2979_31 (x : Evidence) :
    review check_ccd1e62d2979_31 x = .follow ↔ supported check_ccd1e62d2979_31 x :=
  supported_iff check_ccd1e62d2979_31 x
example : tests check_ccd1e62d2979_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccd1e62d2979_34 : Rule := ⟨"ccd1e62d2979_34", .criminal, "构成犯罪的"⟩
theorem rule_ccd1e62d2979_34 (x : Evidence) :
    review check_ccd1e62d2979_34 x = .criminal ↔ supported check_ccd1e62d2979_34 x :=
  supported_iff check_ccd1e62d2979_34 x
example : tests check_ccd1e62d2979_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9f786702985_29 : Rule := ⟨"a9f786702985_29", .criminal, "构成犯罪的"⟩
theorem rule_a9f786702985_29 (x : Evidence) :
    review check_a9f786702985_29 x = .criminal ↔ supported check_a9f786702985_29 x :=
  supported_iff check_a9f786702985_29 x
example : tests check_a9f786702985_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a9f786702985_32 : Rule := ⟨"a9f786702985_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a9f786702985_32 (x : Evidence) :
    review check_a9f786702985_32 x = .follow ↔ supported check_a9f786702985_32 x :=
  supported_iff check_a9f786702985_32 x
example : tests check_a9f786702985_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2373aea15ba2_30 : Rule := ⟨"2373aea15ba2_30", .criminal, "构成犯罪的"⟩
theorem rule_2373aea15ba2_30 (x : Evidence) :
    review check_2373aea15ba2_30 x = .criminal ↔ supported check_2373aea15ba2_30 x :=
  supported_iff check_2373aea15ba2_30 x
example : tests check_2373aea15ba2_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2373aea15ba2_32 : Rule := ⟨"2373aea15ba2_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2373aea15ba2_32 (x : Evidence) :
    review check_2373aea15ba2_32 x = .follow ↔ supported check_2373aea15ba2_32 x :=
  supported_iff check_2373aea15ba2_32 x
example : tests check_2373aea15ba2_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56d1cfab6dd6_45 : Rule := ⟨"56d1cfab6dd6_45", .criminal, "构成犯罪的"⟩
theorem rule_56d1cfab6dd6_45 (x : Evidence) :
    review check_56d1cfab6dd6_45 x = .criminal ↔ supported check_56d1cfab6dd6_45 x :=
  supported_iff check_56d1cfab6dd6_45 x
example : tests check_56d1cfab6dd6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56d1cfab6dd6_63 : Rule := ⟨"56d1cfab6dd6_63", .criminal, "构成犯罪的"⟩
theorem rule_56d1cfab6dd6_63 (x : Evidence) :
    review check_56d1cfab6dd6_63 x = .criminal ↔ supported check_56d1cfab6dd6_63 x :=
  supported_iff check_56d1cfab6dd6_63 x
example : tests check_56d1cfab6dd6_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30e576357e9a_20 : Rule := ⟨"30e576357e9a_20", .criminal, "构成犯罪的"⟩
theorem rule_30e576357e9a_20 (x : Evidence) :
    review check_30e576357e9a_20 x = .criminal ↔ supported check_30e576357e9a_20 x :=
  supported_iff check_30e576357e9a_20 x
example : tests check_30e576357e9a_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c3275fb22f5_47 : Rule := ⟨"3c3275fb22f5_47", .criminal, "构成犯罪的"⟩
theorem rule_3c3275fb22f5_47 (x : Evidence) :
    review check_3c3275fb22f5_47 x = .criminal ↔ supported check_3c3275fb22f5_47 x :=
  supported_iff check_3c3275fb22f5_47 x
example : tests check_3c3275fb22f5_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c3275fb22f5_48 : Rule := ⟨"3c3275fb22f5_48", .criminal, "构成犯罪的"⟩
theorem rule_3c3275fb22f5_48 (x : Evidence) :
    review check_3c3275fb22f5_48 x = .criminal ↔ supported check_3c3275fb22f5_48 x :=
  supported_iff check_3c3275fb22f5_48 x
example : tests check_3c3275fb22f5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3c3275fb22f5_49 : Rule := ⟨"3c3275fb22f5_49", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3c3275fb22f5_49 (x : Evidence) :
    review check_3c3275fb22f5_49 x = .follow ↔ supported check_3c3275fb22f5_49 x :=
  supported_iff check_3c3275fb22f5_49 x
example : tests check_3c3275fb22f5_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c866d3e024b_45 : Rule := ⟨"3c866d3e024b_45", .criminal, "构成犯罪的"⟩
theorem rule_3c866d3e024b_45 (x : Evidence) :
    review check_3c866d3e024b_45 x = .criminal ↔ supported check_3c866d3e024b_45 x :=
  supported_iff check_3c866d3e024b_45 x
example : tests check_3c866d3e024b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21ca395ce06e_26 : Rule := ⟨"21ca395ce06e_26", .criminal, "构成犯罪的"⟩
theorem rule_21ca395ce06e_26 (x : Evidence) :
    review check_21ca395ce06e_26 x = .criminal ↔ supported check_21ca395ce06e_26 x :=
  supported_iff check_21ca395ce06e_26 x
example : tests check_21ca395ce06e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_21ca395ce06e_27 : Rule := ⟨"21ca395ce06e_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_21ca395ce06e_27 (x : Evidence) :
    review check_21ca395ce06e_27 x = .follow ↔ supported check_21ca395ce06e_27 x :=
  supported_iff check_21ca395ce06e_27 x
example : tests check_21ca395ce06e_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
