import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59eb8441898c_35 : Rule := ⟨"59eb8441898c_35", .criminal, "构成犯罪的"⟩
theorem rule_59eb8441898c_35 (x : Evidence) :
    review check_59eb8441898c_35 x = .criminal ↔ supported check_59eb8441898c_35 x :=
  supported_iff check_59eb8441898c_35 x
example : tests check_59eb8441898c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59eb8441898c_36 : Rule := ⟨"59eb8441898c_36", .criminal, "构成犯罪的"⟩
theorem rule_59eb8441898c_36 (x : Evidence) :
    review check_59eb8441898c_36 x = .criminal ↔ supported check_59eb8441898c_36 x :=
  supported_iff check_59eb8441898c_36 x
example : tests check_59eb8441898c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59eb8441898c_37 : Rule := ⟨"59eb8441898c_37", .criminal, "构成犯罪的"⟩
theorem rule_59eb8441898c_37 (x : Evidence) :
    review check_59eb8441898c_37 x = .criminal ↔ supported check_59eb8441898c_37 x :=
  supported_iff check_59eb8441898c_37 x
example : tests check_59eb8441898c_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5861900f2674_38 : Rule := ⟨"5861900f2674_38", .criminal, "构成犯罪的"⟩
theorem rule_5861900f2674_38 (x : Evidence) :
    review check_5861900f2674_38 x = .criminal ↔ supported check_5861900f2674_38 x :=
  supported_iff check_5861900f2674_38 x
example : tests check_5861900f2674_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc198767c740_36 : Rule := ⟨"bc198767c740_36", .criminal, "构成犯罪的"⟩
theorem rule_bc198767c740_36 (x : Evidence) :
    review check_bc198767c740_36 x = .criminal ↔ supported check_bc198767c740_36 x :=
  supported_iff check_bc198767c740_36 x
example : tests check_bc198767c740_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc198767c740_37 : Rule := ⟨"bc198767c740_37", .criminal, "构成犯罪的"⟩
theorem rule_bc198767c740_37 (x : Evidence) :
    review check_bc198767c740_37 x = .criminal ↔ supported check_bc198767c740_37 x :=
  supported_iff check_bc198767c740_37 x
example : tests check_bc198767c740_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32044757cabb_33 : Rule := ⟨"32044757cabb_33", .criminal, "构成犯罪的"⟩
theorem rule_32044757cabb_33 (x : Evidence) :
    review check_32044757cabb_33 x = .criminal ↔ supported check_32044757cabb_33 x :=
  supported_iff check_32044757cabb_33 x
example : tests check_32044757cabb_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_32044757cabb_34 : Rule := ⟨"32044757cabb_34", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_32044757cabb_34 (x : Evidence) :
    review check_32044757cabb_34 x = .follow ↔ supported check_32044757cabb_34 x :=
  supported_iff check_32044757cabb_34 x
example : tests check_32044757cabb_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c455d5cc0af8_24 : Rule := ⟨"c455d5cc0af8_24", .criminal, "构成犯罪的"⟩
theorem rule_c455d5cc0af8_24 (x : Evidence) :
    review check_c455d5cc0af8_24 x = .criminal ↔ supported check_c455d5cc0af8_24 x :=
  supported_iff check_c455d5cc0af8_24 x
example : tests check_c455d5cc0af8_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第二十五条（节选）　违反本规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c455d5cc0af8_25 : Rule := ⟨"c455d5cc0af8_25", .regulations, "违反本规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c455d5cc0af8_25 (x : Evidence) :
    review check_c455d5cc0af8_25 x = .follow ↔ supported check_c455d5cc0af8_25 x :=
  supported_iff check_c455d5cc0af8_25 x
example : tests check_c455d5cc0af8_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9aef9bf942a0_44 : Rule := ⟨"9aef9bf942a0_44", .criminal, "构成犯罪的"⟩
theorem rule_9aef9bf942a0_44 (x : Evidence) :
    review check_9aef9bf942a0_44 x = .criminal ↔ supported check_9aef9bf942a0_44 x :=
  supported_iff check_9aef9bf942a0_44 x
example : tests check_9aef9bf942a0_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bed1bcc9ebe_39 : Rule := ⟨"8bed1bcc9ebe_39", .criminal, "构成犯罪的"⟩
theorem rule_8bed1bcc9ebe_39 (x : Evidence) :
    review check_8bed1bcc9ebe_39 x = .criminal ↔ supported check_8bed1bcc9ebe_39 x :=
  supported_iff check_8bed1bcc9ebe_39 x
example : tests check_8bed1bcc9ebe_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b9186209e1a_43 : Rule := ⟨"7b9186209e1a_43", .criminal, "构成犯罪的"⟩
theorem rule_7b9186209e1a_43 (x : Evidence) :
    review check_7b9186209e1a_43 x = .criminal ↔ supported check_7b9186209e1a_43 x :=
  supported_iff check_7b9186209e1a_43 x
example : tests check_7b9186209e1a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b9186209e1a_45 : Rule := ⟨"7b9186209e1a_45", .criminal, "构成犯罪的"⟩
theorem rule_7b9186209e1a_45 (x : Evidence) :
    review check_7b9186209e1a_45 x = .criminal ↔ supported check_7b9186209e1a_45 x :=
  supported_iff check_7b9186209e1a_45 x
example : tests check_7b9186209e1a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_551502af1f56_28 : Rule := ⟨"551502af1f56_28", .criminal, "构成犯罪的"⟩
theorem rule_551502af1f56_28 (x : Evidence) :
    review check_551502af1f56_28 x = .criminal ↔ supported check_551502af1f56_28 x :=
  supported_iff check_551502af1f56_28 x
example : tests check_551502af1f56_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_551502af1f56_29 : Rule := ⟨"551502af1f56_29", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_551502af1f56_29 (x : Evidence) :
    review check_551502af1f56_29 x = .follow ↔ supported check_551502af1f56_29 x :=
  supported_iff check_551502af1f56_29 x
example : tests check_551502af1f56_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a08ed858e78d_37 : Rule := ⟨"a08ed858e78d_37", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a08ed858e78d_37 (x : Evidence) :
    review check_a08ed858e78d_37 x = .follow ↔ supported check_a08ed858e78d_37 x :=
  supported_iff check_a08ed858e78d_37 x
example : tests check_a08ed858e78d_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a08ed858e78d_38 : Rule := ⟨"a08ed858e78d_38", .criminal, "构成犯罪的"⟩
theorem rule_a08ed858e78d_38 (x : Evidence) :
    review check_a08ed858e78d_38 x = .criminal ↔ supported check_a08ed858e78d_38 x :=
  supported_iff check_a08ed858e78d_38 x
example : tests check_a08ed858e78d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a08ed858e78d_39 : Rule := ⟨"a08ed858e78d_39", .criminal, "构成犯罪的"⟩
theorem rule_a08ed858e78d_39 (x : Evidence) :
    review check_a08ed858e78d_39 x = .criminal ↔ supported check_a08ed858e78d_39 x :=
  supported_iff check_a08ed858e78d_39 x
example : tests check_a08ed858e78d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第二十二条（节选）　违反本规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4936727d4114_22 : Rule := ⟨"4936727d4114_22", .regulations, "违反本规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4936727d4114_22 (x : Evidence) :
    review check_4936727d4114_22 x = .follow ↔ supported check_4936727d4114_22 x :=
  supported_iff check_4936727d4114_22 x
example : tests check_4936727d4114_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70263bde4585_49 : Rule := ⟨"70263bde4585_49", .criminal, "构成犯罪的"⟩
theorem rule_70263bde4585_49 (x : Evidence) :
    review check_70263bde4585_49 x = .criminal ↔ supported check_70263bde4585_49 x :=
  supported_iff check_70263bde4585_49 x
example : tests check_70263bde4585_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd8b0bce80e4_52 : Rule := ⟨"cd8b0bce80e4_52", .criminal, "构成犯罪的"⟩
theorem rule_cd8b0bce80e4_52 (x : Evidence) :
    review check_cd8b0bce80e4_52 x = .criminal ↔ supported check_cd8b0bce80e4_52 x :=
  supported_iff check_cd8b0bce80e4_52 x
example : tests check_cd8b0bce80e4_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b9ac36e4944_17 : Rule := ⟨"5b9ac36e4944_17", .criminal, "构成犯罪的"⟩
theorem rule_5b9ac36e4944_17 (x : Evidence) :
    review check_5b9ac36e4944_17 x = .criminal ↔ supported check_5b9ac36e4944_17 x :=
  supported_iff check_5b9ac36e4944_17 x
example : tests check_5b9ac36e4944_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b9ac36e4944_18 : Rule := ⟨"5b9ac36e4944_18", .criminal, "构成犯罪的"⟩
theorem rule_5b9ac36e4944_18 (x : Evidence) :
    review check_5b9ac36e4944_18 x = .criminal ↔ supported check_5b9ac36e4944_18 x :=
  supported_iff check_5b9ac36e4944_18 x
example : tests check_5b9ac36e4944_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5b9ac36e4944_19 : Rule := ⟨"5b9ac36e4944_19", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_5b9ac36e4944_19 (x : Evidence) :
    review check_5b9ac36e4944_19 x = .follow ↔ supported check_5b9ac36e4944_19 x :=
  supported_iff check_5b9ac36e4944_19 x
example : tests check_5b9ac36e4944_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f31e7a2909a0_34 : Rule := ⟨"f31e7a2909a0_34", .criminal, "构成犯罪的"⟩
theorem rule_f31e7a2909a0_34 (x : Evidence) :
    review check_f31e7a2909a0_34 x = .criminal ↔ supported check_f31e7a2909a0_34 x :=
  supported_iff check_f31e7a2909a0_34 x
example : tests check_f31e7a2909a0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f31e7a2909a0_36 : Rule := ⟨"f31e7a2909a0_36", .criminal, "构成犯罪的"⟩
theorem rule_f31e7a2909a0_36 (x : Evidence) :
    review check_f31e7a2909a0_36 x = .criminal ↔ supported check_f31e7a2909a0_36 x :=
  supported_iff check_f31e7a2909a0_36 x
example : tests check_f31e7a2909a0_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37668a2b39dc_37 : Rule := ⟨"37668a2b39dc_37", .criminal, "构成犯罪的"⟩
theorem rule_37668a2b39dc_37 (x : Evidence) :
    review check_37668a2b39dc_37 x = .criminal ↔ supported check_37668a2b39dc_37 x :=
  supported_iff check_37668a2b39dc_37 x
example : tests check_37668a2b39dc_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第九十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_653562bb8a03_93 : Rule := ⟨"653562bb8a03_93", .criminal, "构成犯罪的"⟩
theorem rule_653562bb8a03_93 (x : Evidence) :
    review check_653562bb8a03_93 x = .criminal ↔ supported check_653562bb8a03_93 x :=
  supported_iff check_653562bb8a03_93 x
example : tests check_653562bb8a03_93 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第九十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_653562bb8a03_94 : Rule := ⟨"653562bb8a03_94", .criminal, "构成犯罪的"⟩
theorem rule_653562bb8a03_94 (x : Evidence) :
    review check_653562bb8a03_94 x = .criminal ↔ supported check_653562bb8a03_94 x :=
  supported_iff check_653562bb8a03_94 x
example : tests check_653562bb8a03_94 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第九十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_653562bb8a03_95 : Rule := ⟨"653562bb8a03_95", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_653562bb8a03_95 (x : Evidence) :
    review check_653562bb8a03_95 x = .follow ↔ supported check_653562bb8a03_95 x :=
  supported_iff check_653562bb8a03_95 x
example : tests check_653562bb8a03_95 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4bfbf97d6eb8_37 : Rule := ⟨"4bfbf97d6eb8_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4bfbf97d6eb8_37 (x : Evidence) :
    review check_4bfbf97d6eb8_37 x = .follow ↔ supported check_4bfbf97d6eb8_37 x :=
  supported_iff check_4bfbf97d6eb8_37 x
example : tests check_4bfbf97d6eb8_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb192b0190a6_28 : Rule := ⟨"cb192b0190a6_28", .criminal, "构成犯罪的"⟩
theorem rule_cb192b0190a6_28 (x : Evidence) :
    review check_cb192b0190a6_28 x = .criminal ↔ supported check_cb192b0190a6_28 x :=
  supported_iff check_cb192b0190a6_28 x
example : tests check_cb192b0190a6_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_279066df337a_34 : Rule := ⟨"279066df337a_34", .criminal, "构成犯罪的"⟩
theorem rule_279066df337a_34 (x : Evidence) :
    review check_279066df337a_34 x = .criminal ↔ supported check_279066df337a_34 x :=
  supported_iff check_279066df337a_34 x
example : tests check_279066df337a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_279066df337a_35 : Rule := ⟨"279066df337a_35", .criminal, "构成犯罪的"⟩
theorem rule_279066df337a_35 (x : Evidence) :
    review check_279066df337a_35 x = .criminal ↔ supported check_279066df337a_35 x :=
  supported_iff check_279066df337a_35 x
example : tests check_279066df337a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_335dc8225a58_24 : Rule := ⟨"335dc8225a58_24", .criminal, "构成犯罪的"⟩
theorem rule_335dc8225a58_24 (x : Evidence) :
    review check_335dc8225a58_24 x = .criminal ↔ supported check_335dc8225a58_24 x :=
  supported_iff check_335dc8225a58_24 x
example : tests check_335dc8225a58_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_335dc8225a58_25 : Rule := ⟨"335dc8225a58_25", .criminal, "构成犯罪的"⟩
theorem rule_335dc8225a58_25 (x : Evidence) :
    review check_335dc8225a58_25 x = .criminal ↔ supported check_335dc8225a58_25 x :=
  supported_iff check_335dc8225a58_25 x
example : tests check_335dc8225a58_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
