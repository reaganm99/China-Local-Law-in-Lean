import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40258fe1ead0_25 : Rule := ⟨"40258fe1ead0_25", .criminal, "构成犯罪的"⟩
theorem rule_40258fe1ead0_25 (x : Evidence) :
    review check_40258fe1ead0_25 x = .criminal ↔ supported check_40258fe1ead0_25 x :=
  supported_iff check_40258fe1ead0_25 x
example : tests check_40258fe1ead0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09efb66b2d87_52 : Rule := ⟨"09efb66b2d87_52", .criminal, "构成犯罪的"⟩
theorem rule_09efb66b2d87_52 (x : Evidence) :
    review check_09efb66b2d87_52 x = .criminal ↔ supported check_09efb66b2d87_52 x :=
  supported_iff check_09efb66b2d87_52 x
example : tests check_09efb66b2d87_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36fb88c595ba_27 : Rule := ⟨"36fb88c595ba_27", .criminal, "构成犯罪的"⟩
theorem rule_36fb88c595ba_27 (x : Evidence) :
    review check_36fb88c595ba_27 x = .criminal ↔ supported check_36fb88c595ba_27 x :=
  supported_iff check_36fb88c595ba_27 x
example : tests check_36fb88c595ba_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f939f8f6d0f4_26 : Rule := ⟨"f939f8f6d0f4_26", .criminal, "构成犯罪的"⟩
theorem rule_f939f8f6d0f4_26 (x : Evidence) :
    review check_f939f8f6d0f4_26 x = .criminal ↔ supported check_f939f8f6d0f4_26 x :=
  supported_iff check_f939f8f6d0f4_26 x
example : tests check_f939f8f6d0f4_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_088866b86a31_44 : Rule := ⟨"088866b86a31_44", .criminal, "构成犯罪的"⟩
theorem rule_088866b86a31_44 (x : Evidence) :
    review check_088866b86a31_44 x = .criminal ↔ supported check_088866b86a31_44 x :=
  supported_iff check_088866b86a31_44 x
example : tests check_088866b86a31_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eac690d36ba_35 : Rule := ⟨"9eac690d36ba_35", .criminal, "构成犯罪的"⟩
theorem rule_9eac690d36ba_35 (x : Evidence) :
    review check_9eac690d36ba_35 x = .criminal ↔ supported check_9eac690d36ba_35 x :=
  supported_iff check_9eac690d36ba_35 x
example : tests check_9eac690d36ba_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七十四条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24cb41f81f3e_74 : Rule := ⟨"24cb41f81f3e_74", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_24cb41f81f3e_74 (x : Evidence) :
    review check_24cb41f81f3e_74 x = .criminal ↔ supported check_24cb41f81f3e_74 x :=
  supported_iff check_24cb41f81f3e_74 x
example : tests check_24cb41f81f3e_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c2c3829f3f39_22 : Rule := ⟨"c2c3829f3f39_22", .criminal, "构成犯罪的"⟩
theorem rule_c2c3829f3f39_22 (x : Evidence) :
    review check_c2c3829f3f39_22 x = .criminal ↔ supported check_c2c3829f3f39_22 x :=
  supported_iff check_c2c3829f3f39_22 x
example : tests check_c2c3829f3f39_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3d531296679_66 : Rule := ⟨"b3d531296679_66", .criminal, "构成犯罪的"⟩
theorem rule_b3d531296679_66 (x : Evidence) :
    review check_b3d531296679_66 x = .criminal ↔ supported check_b3d531296679_66 x :=
  supported_iff check_b3d531296679_66 x
example : tests check_b3d531296679_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_207b63113ee8_35 : Rule := ⟨"207b63113ee8_35", .criminal, "构成犯罪的"⟩
theorem rule_207b63113ee8_35 (x : Evidence) :
    review check_207b63113ee8_35 x = .criminal ↔ supported check_207b63113ee8_35 x :=
  supported_iff check_207b63113ee8_35 x
example : tests check_207b63113ee8_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc7e751185bc_34 : Rule := ⟨"fc7e751185bc_34", .criminal, "构成犯罪的"⟩
theorem rule_fc7e751185bc_34 (x : Evidence) :
    review check_fc7e751185bc_34 x = .criminal ↔ supported check_fc7e751185bc_34 x :=
  supported_iff check_fc7e751185bc_34 x
example : tests check_fc7e751185bc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b736f9ce5ff_27 : Rule := ⟨"8b736f9ce5ff_27", .criminal, "构成犯罪的"⟩
theorem rule_8b736f9ce5ff_27 (x : Evidence) :
    review check_8b736f9ce5ff_27 x = .criminal ↔ supported check_8b736f9ce5ff_27 x :=
  supported_iff check_8b736f9ce5ff_27 x
example : tests check_8b736f9ce5ff_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4c762e9c138_56 : Rule := ⟨"e4c762e9c138_56", .criminal, "构成犯罪的"⟩
theorem rule_e4c762e9c138_56 (x : Evidence) :
    review check_e4c762e9c138_56 x = .criminal ↔ supported check_e4c762e9c138_56 x :=
  supported_iff check_e4c762e9c138_56 x
example : tests check_e4c762e9c138_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27e40f54ab2c_41 : Rule := ⟨"27e40f54ab2c_41", .criminal, "构成犯罪的"⟩
theorem rule_27e40f54ab2c_41 (x : Evidence) :
    review check_27e40f54ab2c_41 x = .criminal ↔ supported check_27e40f54ab2c_41 x :=
  supported_iff check_27e40f54ab2c_41 x
example : tests check_27e40f54ab2c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_267bdf562330_31 : Rule := ⟨"267bdf562330_31", .criminal, "构成犯罪的"⟩
theorem rule_267bdf562330_31 (x : Evidence) :
    review check_267bdf562330_31 x = .criminal ↔ supported check_267bdf562330_31 x :=
  supported_iff check_267bdf562330_31 x
example : tests check_267bdf562330_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b867e2a67988_55 : Rule := ⟨"b867e2a67988_55", .criminal, "构成犯罪的"⟩
theorem rule_b867e2a67988_55 (x : Evidence) :
    review check_b867e2a67988_55 x = .criminal ↔ supported check_b867e2a67988_55 x :=
  supported_iff check_b867e2a67988_55 x
example : tests check_b867e2a67988_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec59706402f5_48 : Rule := ⟨"ec59706402f5_48", .criminal, "构成犯罪的"⟩
theorem rule_ec59706402f5_48 (x : Evidence) :
    review check_ec59706402f5_48 x = .criminal ↔ supported check_ec59706402f5_48 x :=
  supported_iff check_ec59706402f5_48 x
example : tests check_ec59706402f5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec59706402f5_49 : Rule := ⟨"ec59706402f5_49", .criminal, "构成犯罪的"⟩
theorem rule_ec59706402f5_49 (x : Evidence) :
    review check_ec59706402f5_49 x = .criminal ↔ supported check_ec59706402f5_49 x :=
  supported_iff check_ec59706402f5_49 x
example : tests check_ec59706402f5_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5da3b8f500b4_38 : Rule := ⟨"5da3b8f500b4_38", .criminal, "构成犯罪的"⟩
theorem rule_5da3b8f500b4_38 (x : Evidence) :
    review check_5da3b8f500b4_38 x = .criminal ↔ supported check_5da3b8f500b4_38 x :=
  supported_iff check_5da3b8f500b4_38 x
example : tests check_5da3b8f500b4_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5da3b8f500b4_39 : Rule := ⟨"5da3b8f500b4_39", .criminal, "构成犯罪的"⟩
theorem rule_5da3b8f500b4_39 (x : Evidence) :
    review check_5da3b8f500b4_39 x = .criminal ↔ supported check_5da3b8f500b4_39 x :=
  supported_iff check_5da3b8f500b4_39 x
example : tests check_5da3b8f500b4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8804e5c6d0ff_50 : Rule := ⟨"8804e5c6d0ff_50", .criminal, "构成犯罪的"⟩
theorem rule_8804e5c6d0ff_50 (x : Evidence) :
    review check_8804e5c6d0ff_50 x = .criminal ↔ supported check_8804e5c6d0ff_50 x :=
  supported_iff check_8804e5c6d0ff_50 x
example : tests check_8804e5c6d0ff_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8804e5c6d0ff_53 : Rule := ⟨"8804e5c6d0ff_53", .criminal, "构成犯罪的"⟩
theorem rule_8804e5c6d0ff_53 (x : Evidence) :
    review check_8804e5c6d0ff_53 x = .criminal ↔ supported check_8804e5c6d0ff_53 x :=
  supported_iff check_8804e5c6d0ff_53 x
example : tests check_8804e5c6d0ff_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b71e1d3bd4a_28 : Rule := ⟨"0b71e1d3bd4a_28", .criminal, "构成犯罪的"⟩
theorem rule_0b71e1d3bd4a_28 (x : Evidence) :
    review check_0b71e1d3bd4a_28 x = .criminal ↔ supported check_0b71e1d3bd4a_28 x :=
  supported_iff check_0b71e1d3bd4a_28 x
example : tests check_0b71e1d3bd4a_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_254c8a2a0995_50 : Rule := ⟨"254c8a2a0995_50", .criminal, "构成犯罪的"⟩
theorem rule_254c8a2a0995_50 (x : Evidence) :
    review check_254c8a2a0995_50 x = .criminal ↔ supported check_254c8a2a0995_50 x :=
  supported_iff check_254c8a2a0995_50 x
example : tests check_254c8a2a0995_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca3361116b48_32 : Rule := ⟨"ca3361116b48_32", .criminal, "构成犯罪的"⟩
theorem rule_ca3361116b48_32 (x : Evidence) :
    review check_ca3361116b48_32 x = .criminal ↔ supported check_ca3361116b48_32 x :=
  supported_iff check_ca3361116b48_32 x
example : tests check_ca3361116b48_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73999f8dd6fe_23 : Rule := ⟨"73999f8dd6fe_23", .criminal, "构成犯罪的"⟩
theorem rule_73999f8dd6fe_23 (x : Evidence) :
    review check_73999f8dd6fe_23 x = .criminal ↔ supported check_73999f8dd6fe_23 x :=
  supported_iff check_73999f8dd6fe_23 x
example : tests check_73999f8dd6fe_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f589ed6a6f43_30 : Rule := ⟨"f589ed6a6f43_30", .criminal, "构成犯罪的"⟩
theorem rule_f589ed6a6f43_30 (x : Evidence) :
    review check_f589ed6a6f43_30 x = .criminal ↔ supported check_f589ed6a6f43_30 x :=
  supported_iff check_f589ed6a6f43_30 x
example : tests check_f589ed6a6f43_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e636eba15350_29 : Rule := ⟨"e636eba15350_29", .criminal, "构成犯罪的"⟩
theorem rule_e636eba15350_29 (x : Evidence) :
    review check_e636eba15350_29 x = .criminal ↔ supported check_e636eba15350_29 x :=
  supported_iff check_e636eba15350_29 x
example : tests check_e636eba15350_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd4f3347fa18_29 : Rule := ⟨"fd4f3347fa18_29", .criminal, "构成犯罪的"⟩
theorem rule_fd4f3347fa18_29 (x : Evidence) :
    review check_fd4f3347fa18_29 x = .criminal ↔ supported check_fd4f3347fa18_29 x :=
  supported_iff check_fd4f3347fa18_29 x
example : tests check_fd4f3347fa18_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_926fa9078f70_61 : Rule := ⟨"926fa9078f70_61", .criminal, "构成犯罪的"⟩
theorem rule_926fa9078f70_61 (x : Evidence) :
    review check_926fa9078f70_61 x = .criminal ↔ supported check_926fa9078f70_61 x :=
  supported_iff check_926fa9078f70_61 x
example : tests check_926fa9078f70_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adc4bb2b4d44_29 : Rule := ⟨"adc4bb2b4d44_29", .criminal, "构成犯罪的"⟩
theorem rule_adc4bb2b4d44_29 (x : Evidence) :
    review check_adc4bb2b4d44_29 x = .criminal ↔ supported check_adc4bb2b4d44_29 x :=
  supported_iff check_adc4bb2b4d44_29 x
example : tests check_adc4bb2b4d44_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adc4bb2b4d44_30 : Rule := ⟨"adc4bb2b4d44_30", .criminal, "构成犯罪的"⟩
theorem rule_adc4bb2b4d44_30 (x : Evidence) :
    review check_adc4bb2b4d44_30 x = .criminal ↔ supported check_adc4bb2b4d44_30 x :=
  supported_iff check_adc4bb2b4d44_30 x
example : tests check_adc4bb2b4d44_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_fd355c1b82ca_22 : Rule := ⟨"fd355c1b82ca_22", .criminal, "构成犯罪的"⟩
theorem rule_fd355c1b82ca_22 (x : Evidence) :
    review check_fd355c1b82ca_22 x = .criminal ↔ supported check_fd355c1b82ca_22 x :=
  supported_iff check_fd355c1b82ca_22 x
example : tests check_fd355c1b82ca_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd355c1b82ca_25 : Rule := ⟨"fd355c1b82ca_25", .criminal, "构成犯罪的"⟩
theorem rule_fd355c1b82ca_25 (x : Evidence) :
    review check_fd355c1b82ca_25 x = .criminal ↔ supported check_fd355c1b82ca_25 x :=
  supported_iff check_fd355c1b82ca_25 x
example : tests check_fd355c1b82ca_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_869544b9b7d2_27 : Rule := ⟨"869544b9b7d2_27", .criminal, "构成犯罪的"⟩
theorem rule_869544b9b7d2_27 (x : Evidence) :
    review check_869544b9b7d2_27 x = .criminal ↔ supported check_869544b9b7d2_27 x :=
  supported_iff check_869544b9b7d2_27 x
example : tests check_869544b9b7d2_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f1a076bad943_38 : Rule := ⟨"f1a076bad943_38", .criminal, "构成犯罪的"⟩
theorem rule_f1a076bad943_38 (x : Evidence) :
    review check_f1a076bad943_38 x = .criminal ↔ supported check_f1a076bad943_38 x :=
  supported_iff check_f1a076bad943_38 x
example : tests check_f1a076bad943_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81a747b44da5_27 : Rule := ⟨"81a747b44da5_27", .criminal, "构成犯罪的"⟩
theorem rule_81a747b44da5_27 (x : Evidence) :
    review check_81a747b44da5_27 x = .criminal ↔ supported check_81a747b44da5_27 x :=
  supported_iff check_81a747b44da5_27 x
example : tests check_81a747b44da5_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3a324e72b22_31 : Rule := ⟨"c3a324e72b22_31", .criminal, "构成犯罪的"⟩
theorem rule_c3a324e72b22_31 (x : Evidence) :
    review check_c3a324e72b22_31 x = .criminal ↔ supported check_c3a324e72b22_31 x :=
  supported_iff check_c3a324e72b22_31 x
example : tests check_c3a324e72b22_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46212efc5109_39 : Rule := ⟨"46212efc5109_39", .criminal, "构成犯罪的"⟩
theorem rule_46212efc5109_39 (x : Evidence) :
    review check_46212efc5109_39 x = .criminal ↔ supported check_46212efc5109_39 x :=
  supported_iff check_46212efc5109_39 x
example : tests check_46212efc5109_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cf026b22bab_47 : Rule := ⟨"0cf026b22bab_47", .criminal, "构成犯罪的"⟩
theorem rule_0cf026b22bab_47 (x : Evidence) :
    review check_0cf026b22bab_47 x = .criminal ↔ supported check_0cf026b22bab_47 x :=
  supported_iff check_0cf026b22bab_47 x
example : tests check_0cf026b22bab_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
