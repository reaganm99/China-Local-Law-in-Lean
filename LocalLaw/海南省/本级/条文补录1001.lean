import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d858a1088755_7 : Rule := ⟨"d858a1088755_7", .regulations, "法律、法规另有规定的"⟩
theorem rule_d858a1088755_7 (x : Evidence) :
    review check_d858a1088755_7 x = .follow ↔ supported check_d858a1088755_7 x :=
  supported_iff check_d858a1088755_7 x
example : tests check_d858a1088755_7 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1b660aa61e4_21 : Rule := ⟨"a1b660aa61e4_21", .criminal, "构成犯罪的"⟩
theorem rule_a1b660aa61e4_21 (x : Evidence) :
    review check_a1b660aa61e4_21 x = .criminal ↔ supported check_a1b660aa61e4_21 x :=
  supported_iff check_a1b660aa61e4_21 x
example : tests check_a1b660aa61e4_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1b660aa61e4_22 : Rule := ⟨"a1b660aa61e4_22", .criminal, "构成犯罪的"⟩
theorem rule_a1b660aa61e4_22 (x : Evidence) :
    review check_a1b660aa61e4_22 x = .criminal ↔ supported check_a1b660aa61e4_22 x :=
  supported_iff check_a1b660aa61e4_22 x
example : tests check_a1b660aa61e4_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1b660aa61e4_23 : Rule := ⟨"a1b660aa61e4_23", .criminal, "构成犯罪的"⟩
theorem rule_a1b660aa61e4_23 (x : Evidence) :
    review check_a1b660aa61e4_23 x = .criminal ↔ supported check_a1b660aa61e4_23 x :=
  supported_iff check_a1b660aa61e4_23 x
example : tests check_a1b660aa61e4_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d9a3046d31d_44 : Rule := ⟨"3d9a3046d31d_44", .criminal, "构成犯罪的"⟩
theorem rule_3d9a3046d31d_44 (x : Evidence) :
    review check_3d9a3046d31d_44 x = .criminal ↔ supported check_3d9a3046d31d_44 x :=
  supported_iff check_3d9a3046d31d_44 x
example : tests check_3d9a3046d31d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70956bc8fbc7_7 : Rule := ⟨"70956bc8fbc7_7", .criminal, "构成犯罪的"⟩
theorem rule_70956bc8fbc7_7 (x : Evidence) :
    review check_70956bc8fbc7_7 x = .criminal ↔ supported check_70956bc8fbc7_7 x :=
  supported_iff check_70956bc8fbc7_7 x
example : tests check_70956bc8fbc7_7 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70956bc8fbc7_8 : Rule := ⟨"70956bc8fbc7_8", .criminal, "构成犯罪的"⟩
theorem rule_70956bc8fbc7_8 (x : Evidence) :
    review check_70956bc8fbc7_8 x = .criminal ↔ supported check_70956bc8fbc7_8 x :=
  supported_iff check_70956bc8fbc7_8 x
example : tests check_70956bc8fbc7_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70956bc8fbc7_12 : Rule := ⟨"70956bc8fbc7_12", .criminal, "构成犯罪的"⟩
theorem rule_70956bc8fbc7_12 (x : Evidence) :
    review check_70956bc8fbc7_12 x = .criminal ↔ supported check_70956bc8fbc7_12 x :=
  supported_iff check_70956bc8fbc7_12 x
example : tests check_70956bc8fbc7_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f63e24732fc_34 : Rule := ⟨"1f63e24732fc_34", .criminal, "构成犯罪的"⟩
theorem rule_1f63e24732fc_34 (x : Evidence) :
    review check_1f63e24732fc_34 x = .criminal ↔ supported check_1f63e24732fc_34 x :=
  supported_iff check_1f63e24732fc_34 x
example : tests check_1f63e24732fc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f63e24732fc_35 : Rule := ⟨"1f63e24732fc_35", .criminal, "构成犯罪的"⟩
theorem rule_1f63e24732fc_35 (x : Evidence) :
    review check_1f63e24732fc_35 x = .criminal ↔ supported check_1f63e24732fc_35 x :=
  supported_iff check_1f63e24732fc_35 x
example : tests check_1f63e24732fc_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f63e24732fc_36 : Rule := ⟨"1f63e24732fc_36", .criminal, "构成犯罪的"⟩
theorem rule_1f63e24732fc_36 (x : Evidence) :
    review check_1f63e24732fc_36 x = .criminal ↔ supported check_1f63e24732fc_36 x :=
  supported_iff check_1f63e24732fc_36 x
example : tests check_1f63e24732fc_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_d41770e9370c_53 : Rule := ⟨"d41770e9370c_53", .criminal, "构成犯罪的"⟩
theorem rule_d41770e9370c_53 (x : Evidence) :
    review check_d41770e9370c_53 x = .criminal ↔ supported check_d41770e9370c_53 x :=
  supported_iff check_d41770e9370c_53 x
example : tests check_d41770e9370c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_0d894aa28dd8_13 : Rule := ⟨"0d894aa28dd8_13", .regulations, "法律、法规另有规定的"⟩
theorem rule_0d894aa28dd8_13 (x : Evidence) :
    review check_0d894aa28dd8_13 x = .follow ↔ supported check_0d894aa28dd8_13 x :=
  supported_iff check_0d894aa28dd8_13 x
example : tests check_0d894aa28dd8_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d894aa28dd8_42 : Rule := ⟨"0d894aa28dd8_42", .criminal, "构成犯罪的"⟩
theorem rule_0d894aa28dd8_42 (x : Evidence) :
    review check_0d894aa28dd8_42 x = .criminal ↔ supported check_0d894aa28dd8_42 x :=
  supported_iff check_0d894aa28dd8_42 x
example : tests check_0d894aa28dd8_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd9f468901c0_26 : Rule := ⟨"cd9f468901c0_26", .criminal, "构成犯罪的"⟩
theorem rule_cd9f468901c0_26 (x : Evidence) :
    review check_cd9f468901c0_26 x = .criminal ↔ supported check_cd9f468901c0_26 x :=
  supported_iff check_cd9f468901c0_26 x
example : tests check_cd9f468901c0_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd9f468901c0_27 : Rule := ⟨"cd9f468901c0_27", .criminal, "构成犯罪的"⟩
theorem rule_cd9f468901c0_27 (x : Evidence) :
    review check_cd9f468901c0_27 x = .criminal ↔ supported check_cd9f468901c0_27 x :=
  supported_iff check_cd9f468901c0_27 x
example : tests check_cd9f468901c0_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6023e6f6b01e_28 : Rule := ⟨"6023e6f6b01e_28", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_6023e6f6b01e_28 (x : Evidence) :
    review check_6023e6f6b01e_28 x = .follow ↔ supported check_6023e6f6b01e_28 x :=
  supported_iff check_6023e6f6b01e_28 x
example : tests check_6023e6f6b01e_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_615757c8efba_37 : Rule := ⟨"615757c8efba_37", .criminal, "构成犯罪的"⟩
theorem rule_615757c8efba_37 (x : Evidence) :
    review check_615757c8efba_37 x = .criminal ↔ supported check_615757c8efba_37 x :=
  supported_iff check_615757c8efba_37 x
example : tests check_615757c8efba_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_615757c8efba_38 : Rule := ⟨"615757c8efba_38", .criminal, "构成犯罪的"⟩
theorem rule_615757c8efba_38 (x : Evidence) :
    review check_615757c8efba_38 x = .criminal ↔ supported check_615757c8efba_38 x :=
  supported_iff check_615757c8efba_38 x
example : tests check_615757c8efba_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3becb9c2f46d_34 : Rule := ⟨"3becb9c2f46d_34", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_3becb9c2f46d_34 (x : Evidence) :
    review check_3becb9c2f46d_34 x = .follow ↔ supported check_3becb9c2f46d_34 x :=
  supported_iff check_3becb9c2f46d_34 x
example : tests check_3becb9c2f46d_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第二十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_40bead4a1e9c_21 : Rule := ⟨"40bead4a1e9c_21", .judicial, "构成犯罪的"⟩
theorem rule_40bead4a1e9c_21 (x : Evidence) :
    review check_40bead4a1e9c_21 x = .judicial ↔ supported check_40bead4a1e9c_21 x :=
  supported_iff check_40bead4a1e9c_21 x
example : tests check_40bead4a1e9c_21 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21ef2179a007_49 : Rule := ⟨"21ef2179a007_49", .criminal, "构成犯罪的"⟩
theorem rule_21ef2179a007_49 (x : Evidence) :
    review check_21ef2179a007_49 x = .criminal ↔ supported check_21ef2179a007_49 x :=
  supported_iff check_21ef2179a007_49 x
example : tests check_21ef2179a007_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21ef2179a007_50 : Rule := ⟨"21ef2179a007_50", .criminal, "构成犯罪的"⟩
theorem rule_21ef2179a007_50 (x : Evidence) :
    review check_21ef2179a007_50 x = .criminal ↔ supported check_21ef2179a007_50 x :=
  supported_iff check_21ef2179a007_50 x
example : tests check_21ef2179a007_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21ef2179a007_52 : Rule := ⟨"21ef2179a007_52", .criminal, "构成犯罪的"⟩
theorem rule_21ef2179a007_52 (x : Evidence) :
    review check_21ef2179a007_52 x = .criminal ↔ supported check_21ef2179a007_52 x :=
  supported_iff check_21ef2179a007_52 x
example : tests check_21ef2179a007_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第三十六条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f50b929bac03_36 : Rule := ⟨"f50b929bac03_36", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_f50b929bac03_36 (x : Evidence) :
    review check_f50b929bac03_36 x = .criminal ↔ supported check_f50b929bac03_36 x :=
  supported_iff check_f50b929bac03_36 x
example : tests check_f50b929bac03_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_062b51c15ee9_23 : Rule := ⟨"062b51c15ee9_23", .criminal, "构成犯罪的"⟩
theorem rule_062b51c15ee9_23 (x : Evidence) :
    review check_062b51c15ee9_23 x = .criminal ↔ supported check_062b51c15ee9_23 x :=
  supported_iff check_062b51c15ee9_23 x
example : tests check_062b51c15ee9_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_062b51c15ee9_58 : Rule := ⟨"062b51c15ee9_58", .criminal, "构成犯罪的"⟩
theorem rule_062b51c15ee9_58 (x : Evidence) :
    review check_062b51c15ee9_58 x = .criminal ↔ supported check_062b51c15ee9_58 x :=
  supported_iff check_062b51c15ee9_58 x
example : tests check_062b51c15ee9_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_814bb514de71_49 : Rule := ⟨"814bb514de71_49", .criminal, "构成犯罪的"⟩
theorem rule_814bb514de71_49 (x : Evidence) :
    review check_814bb514de71_49 x = .criminal ↔ supported check_814bb514de71_49 x :=
  supported_iff check_814bb514de71_49 x
example : tests check_814bb514de71_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_814bb514de71_52 : Rule := ⟨"814bb514de71_52", .criminal, "构成犯罪的"⟩
theorem rule_814bb514de71_52 (x : Evidence) :
    review check_814bb514de71_52 x = .criminal ↔ supported check_814bb514de71_52 x :=
  supported_iff check_814bb514de71_52 x
example : tests check_814bb514de71_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_efdd6ec6e3bf_48 : Rule := ⟨"efdd6ec6e3bf_48", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_efdd6ec6e3bf_48 (x : Evidence) :
    review check_efdd6ec6e3bf_48 x = .follow ↔ supported check_efdd6ec6e3bf_48 x :=
  supported_iff check_efdd6ec6e3bf_48 x
example : tests check_efdd6ec6e3bf_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9693e8ff41f2_52 : Rule := ⟨"9693e8ff41f2_52", .criminal, "构成犯罪的"⟩
theorem rule_9693e8ff41f2_52 (x : Evidence) :
    review check_9693e8ff41f2_52 x = .criminal ↔ supported check_9693e8ff41f2_52 x :=
  supported_iff check_9693e8ff41f2_52 x
example : tests check_9693e8ff41f2_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2d7c3fc23df0_49 : Rule := ⟨"2d7c3fc23df0_49", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2d7c3fc23df0_49 (x : Evidence) :
    review check_2d7c3fc23df0_49 x = .follow ↔ supported check_2d7c3fc23df0_49 x :=
  supported_iff check_2d7c3fc23df0_49 x
example : tests check_2d7c3fc23df0_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca28d14acef3_30 : Rule := ⟨"ca28d14acef3_30", .criminal, "构成犯罪的"⟩
theorem rule_ca28d14acef3_30 (x : Evidence) :
    review check_ca28d14acef3_30 x = .criminal ↔ supported check_ca28d14acef3_30 x :=
  supported_iff check_ca28d14acef3_30 x
example : tests check_ca28d14acef3_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca28d14acef3_33 : Rule := ⟨"ca28d14acef3_33", .criminal, "构成犯罪的"⟩
theorem rule_ca28d14acef3_33 (x : Evidence) :
    review check_ca28d14acef3_33 x = .criminal ↔ supported check_ca28d14acef3_33 x :=
  supported_iff check_ca28d14acef3_33 x
example : tests check_ca28d14acef3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad1ec645f7f7_54 : Rule := ⟨"ad1ec645f7f7_54", .criminal, "构成犯罪的"⟩
theorem rule_ad1ec645f7f7_54 (x : Evidence) :
    review check_ad1ec645f7f7_54 x = .criminal ↔ supported check_ad1ec645f7f7_54 x :=
  supported_iff check_ad1ec645f7f7_54 x
example : tests check_ad1ec645f7f7_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a51a2802384c_34 : Rule := ⟨"a51a2802384c_34", .criminal, "构成犯罪的"⟩
theorem rule_a51a2802384c_34 (x : Evidence) :
    review check_a51a2802384c_34 x = .criminal ↔ supported check_a51a2802384c_34 x :=
  supported_iff check_a51a2802384c_34 x
example : tests check_a51a2802384c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12f4262db827_40 : Rule := ⟨"12f4262db827_40", .criminal, "构成犯罪的"⟩
theorem rule_12f4262db827_40 (x : Evidence) :
    review check_12f4262db827_40 x = .criminal ↔ supported check_12f4262db827_40 x :=
  supported_iff check_12f4262db827_40 x
example : tests check_12f4262db827_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7f397a13336_29 : Rule := ⟨"e7f397a13336_29", .criminal, "构成犯罪的"⟩
theorem rule_e7f397a13336_29 (x : Evidence) :
    review check_e7f397a13336_29 x = .criminal ↔ supported check_e7f397a13336_29 x :=
  supported_iff check_e7f397a13336_29 x
example : tests check_e7f397a13336_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b63f335a2243_35 : Rule := ⟨"b63f335a2243_35", .criminal, "构成犯罪的"⟩
theorem rule_b63f335a2243_35 (x : Evidence) :
    review check_b63f335a2243_35 x = .criminal ↔ supported check_b63f335a2243_35 x :=
  supported_iff check_b63f335a2243_35 x
example : tests check_b63f335a2243_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b30070b3e33a_36 : Rule := ⟨"b30070b3e33a_36", .criminal, "构成犯罪的"⟩
theorem rule_b30070b3e33a_36 (x : Evidence) :
    review check_b30070b3e33a_36 x = .criminal ↔ supported check_b30070b3e33a_36 x :=
  supported_iff check_b30070b3e33a_36 x
example : tests check_b30070b3e33a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b30070b3e33a_37 : Rule := ⟨"b30070b3e33a_37", .criminal, "构成犯罪的"⟩
theorem rule_b30070b3e33a_37 (x : Evidence) :
    review check_b30070b3e33a_37 x = .criminal ↔ supported check_b30070b3e33a_37 x :=
  supported_iff check_b30070b3e33a_37 x
example : tests check_b30070b3e33a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc78baa2e6bb_29 : Rule := ⟨"bc78baa2e6bb_29", .criminal, "构成犯罪的"⟩
theorem rule_bc78baa2e6bb_29 (x : Evidence) :
    review check_bc78baa2e6bb_29 x = .criminal ↔ supported check_bc78baa2e6bb_29 x :=
  supported_iff check_bc78baa2e6bb_29 x
example : tests check_bc78baa2e6bb_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc78baa2e6bb_31 : Rule := ⟨"bc78baa2e6bb_31", .criminal, "构成犯罪的"⟩
theorem rule_bc78baa2e6bb_31 (x : Evidence) :
    review check_bc78baa2e6bb_31 x = .criminal ↔ supported check_bc78baa2e6bb_31 x :=
  supported_iff check_bc78baa2e6bb_31 x
example : tests check_bc78baa2e6bb_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc78baa2e6bb_32 : Rule := ⟨"bc78baa2e6bb_32", .criminal, "构成犯罪的"⟩
theorem rule_bc78baa2e6bb_32 (x : Evidence) :
    review check_bc78baa2e6bb_32 x = .criminal ↔ supported check_bc78baa2e6bb_32 x :=
  supported_iff check_bc78baa2e6bb_32 x
example : tests check_bc78baa2e6bb_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8cd26a304bbc_24 : Rule := ⟨"8cd26a304bbc_24", .regulations, "法律、法规另有规定的"⟩
theorem rule_8cd26a304bbc_24 (x : Evidence) :
    review check_8cd26a304bbc_24 x = .follow ↔ supported check_8cd26a304bbc_24 x :=
  supported_iff check_8cd26a304bbc_24 x
example : tests check_8cd26a304bbc_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cd26a304bbc_34 : Rule := ⟨"8cd26a304bbc_34", .criminal, "构成犯罪的"⟩
theorem rule_8cd26a304bbc_34 (x : Evidence) :
    review check_8cd26a304bbc_34 x = .criminal ↔ supported check_8cd26a304bbc_34 x :=
  supported_iff check_8cd26a304bbc_34 x
example : tests check_8cd26a304bbc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f748abf5ed92_36 : Rule := ⟨"f748abf5ed92_36", .judicial, "构成犯罪的"⟩
theorem rule_f748abf5ed92_36 (x : Evidence) :
    review check_f748abf5ed92_36 x = .judicial ↔ supported check_f748abf5ed92_36 x :=
  supported_iff check_f748abf5ed92_36 x
example : tests check_f748abf5ed92_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e1f08581592_37 : Rule := ⟨"0e1f08581592_37", .criminal, "构成犯罪的"⟩
theorem rule_0e1f08581592_37 (x : Evidence) :
    review check_0e1f08581592_37 x = .criminal ↔ supported check_0e1f08581592_37 x :=
  supported_iff check_0e1f08581592_37 x
example : tests check_0e1f08581592_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e83476478a4d_68 : Rule := ⟨"e83476478a4d_68", .criminal, "构成犯罪的"⟩
theorem rule_e83476478a4d_68 (x : Evidence) :
    review check_e83476478a4d_68 x = .criminal ↔ supported check_e83476478a4d_68 x :=
  supported_iff check_e83476478a4d_68 x
example : tests check_e83476478a4d_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e83476478a4d_75 : Rule := ⟨"e83476478a4d_75", .criminal, "构成犯罪的"⟩
theorem rule_e83476478a4d_75 (x : Evidence) :
    review check_e83476478a4d_75 x = .criminal ↔ supported check_e83476478a4d_75 x :=
  supported_iff check_e83476478a4d_75 x
example : tests check_e83476478a4d_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e83476478a4d_80 : Rule := ⟨"e83476478a4d_80", .criminal, "构成犯罪的"⟩
theorem rule_e83476478a4d_80 (x : Evidence) :
    review check_e83476478a4d_80 x = .criminal ↔ supported check_e83476478a4d_80 x :=
  supported_iff check_e83476478a4d_80 x
example : tests check_e83476478a4d_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1ad6430e66b_62 : Rule := ⟨"c1ad6430e66b_62", .criminal, "构成犯罪的"⟩
theorem rule_c1ad6430e66b_62 (x : Evidence) :
    review check_c1ad6430e66b_62 x = .criminal ↔ supported check_c1ad6430e66b_62 x :=
  supported_iff check_c1ad6430e66b_62 x
example : tests check_c1ad6430e66b_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a301548b3d4d_32 : Rule := ⟨"a301548b3d4d_32", .criminal, "构成犯罪的"⟩
theorem rule_a301548b3d4d_32 (x : Evidence) :
    review check_a301548b3d4d_32 x = .criminal ↔ supported check_a301548b3d4d_32 x :=
  supported_iff check_a301548b3d4d_32 x
example : tests check_a301548b3d4d_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a301548b3d4d_34 : Rule := ⟨"a301548b3d4d_34", .criminal, "构成犯罪的"⟩
theorem rule_a301548b3d4d_34 (x : Evidence) :
    review check_a301548b3d4d_34 x = .criminal ↔ supported check_a301548b3d4d_34 x :=
  supported_iff check_a301548b3d4d_34 x
example : tests check_a301548b3d4d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f1dcee04ca7_31 : Rule := ⟨"6f1dcee04ca7_31", .criminal, "构成犯罪的"⟩
theorem rule_6f1dcee04ca7_31 (x : Evidence) :
    review check_6f1dcee04ca7_31 x = .criminal ↔ supported check_6f1dcee04ca7_31 x :=
  supported_iff check_6f1dcee04ca7_31 x
example : tests check_6f1dcee04ca7_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c926f0b3f59_35 : Rule := ⟨"0c926f0b3f59_35", .criminal, "构成犯罪的"⟩
theorem rule_0c926f0b3f59_35 (x : Evidence) :
    review check_0c926f0b3f59_35 x = .criminal ↔ supported check_0c926f0b3f59_35 x :=
  supported_iff check_0c926f0b3f59_35 x
example : tests check_0c926f0b3f59_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3922394558f4_21 : Rule := ⟨"3922394558f4_21", .criminal, "构成犯罪的"⟩
theorem rule_3922394558f4_21 (x : Evidence) :
    review check_3922394558f4_21 x = .criminal ↔ supported check_3922394558f4_21 x :=
  supported_iff check_3922394558f4_21 x
example : tests check_3922394558f4_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3922394558f4_22 : Rule := ⟨"3922394558f4_22", .criminal, "构成犯罪的"⟩
theorem rule_3922394558f4_22 (x : Evidence) :
    review check_3922394558f4_22 x = .criminal ↔ supported check_3922394558f4_22 x :=
  supported_iff check_3922394558f4_22 x
example : tests check_3922394558f4_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b2cdf90fd3b_47 : Rule := ⟨"1b2cdf90fd3b_47", .criminal, "构成犯罪的"⟩
theorem rule_1b2cdf90fd3b_47 (x : Evidence) :
    review check_1b2cdf90fd3b_47 x = .criminal ↔ supported check_1b2cdf90fd3b_47 x :=
  supported_iff check_1b2cdf90fd3b_47 x
example : tests check_1b2cdf90fd3b_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_211c1696d7b9_40 : Rule := ⟨"211c1696d7b9_40", .criminal, "构成犯罪的"⟩
theorem rule_211c1696d7b9_40 (x : Evidence) :
    review check_211c1696d7b9_40 x = .criminal ↔ supported check_211c1696d7b9_40 x :=
  supported_iff check_211c1696d7b9_40 x
example : tests check_211c1696d7b9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_211c1696d7b9_41 : Rule := ⟨"211c1696d7b9_41", .criminal, "构成犯罪的"⟩
theorem rule_211c1696d7b9_41 (x : Evidence) :
    review check_211c1696d7b9_41 x = .criminal ↔ supported check_211c1696d7b9_41 x :=
  supported_iff check_211c1696d7b9_41 x
example : tests check_211c1696d7b9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第二十三条（节选）　违反本规定规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_020c32d3a2f5_23 : Rule := ⟨"020c32d3a2f5_23", .regulations, "违反本规定规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_020c32d3a2f5_23 (x : Evidence) :
    review check_020c32d3a2f5_23 x = .follow ↔ supported check_020c32d3a2f5_23 x :=
  supported_iff check_020c32d3a2f5_23 x
example : tests check_020c32d3a2f5_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_112288aac7f6_42 : Rule := ⟨"112288aac7f6_42", .criminal, "构成犯罪的"⟩
theorem rule_112288aac7f6_42 (x : Evidence) :
    review check_112288aac7f6_42 x = .criminal ↔ supported check_112288aac7f6_42 x :=
  supported_iff check_112288aac7f6_42 x
example : tests check_112288aac7f6_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_112288aac7f6_43 : Rule := ⟨"112288aac7f6_43", .criminal, "构成犯罪的"⟩
theorem rule_112288aac7f6_43 (x : Evidence) :
    review check_112288aac7f6_43 x = .criminal ↔ supported check_112288aac7f6_43 x :=
  supported_iff check_112288aac7f6_43 x
example : tests check_112288aac7f6_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d3e15d1f6f2_19 : Rule := ⟨"6d3e15d1f6f2_19", .criminal, "构成犯罪的"⟩
theorem rule_6d3e15d1f6f2_19 (x : Evidence) :
    review check_6d3e15d1f6f2_19 x = .criminal ↔ supported check_6d3e15d1f6f2_19 x :=
  supported_iff check_6d3e15d1f6f2_19 x
example : tests check_6d3e15d1f6f2_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d3e15d1f6f2_21 : Rule := ⟨"6d3e15d1f6f2_21", .criminal, "构成犯罪的"⟩
theorem rule_6d3e15d1f6f2_21 (x : Evidence) :
    review check_6d3e15d1f6f2_21 x = .criminal ↔ supported check_6d3e15d1f6f2_21 x :=
  supported_iff check_6d3e15d1f6f2_21 x
example : tests check_6d3e15d1f6f2_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第六十七条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92329498e39f_67 : Rule := ⟨"92329498e39f_67", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_92329498e39f_67 (x : Evidence) :
    review check_92329498e39f_67 x = .criminal ↔ supported check_92329498e39f_67 x :=
  supported_iff check_92329498e39f_67 x
example : tests check_92329498e39f_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64607af8c7d6_33 : Rule := ⟨"64607af8c7d6_33", .criminal, "构成犯罪的"⟩
theorem rule_64607af8c7d6_33 (x : Evidence) :
    review check_64607af8c7d6_33 x = .criminal ↔ supported check_64607af8c7d6_33 x :=
  supported_iff check_64607af8c7d6_33 x
example : tests check_64607af8c7d6_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b021d08ccdaf_29 : Rule := ⟨"b021d08ccdaf_29", .criminal, "构成犯罪的"⟩
theorem rule_b021d08ccdaf_29 (x : Evidence) :
    review check_b021d08ccdaf_29 x = .criminal ↔ supported check_b021d08ccdaf_29 x :=
  supported_iff check_b021d08ccdaf_29 x
example : tests check_b021d08ccdaf_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_6ac0902661c9_2 : Rule := ⟨"6ac0902661c9_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_6ac0902661c9_2 (x : Evidence) :
    review check_6ac0902661c9_2 x = .follow ↔ supported check_6ac0902661c9_2 x :=
  supported_iff check_6ac0902661c9_2 x
example : tests check_6ac0902661c9_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e65e8c1b75f_28 : Rule := ⟨"8e65e8c1b75f_28", .criminal, "构成犯罪的"⟩
theorem rule_8e65e8c1b75f_28 (x : Evidence) :
    review check_8e65e8c1b75f_28 x = .criminal ↔ supported check_8e65e8c1b75f_28 x :=
  supported_iff check_8e65e8c1b75f_28 x
example : tests check_8e65e8c1b75f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f1c1849c1ef_23 : Rule := ⟨"5f1c1849c1ef_23", .criminal, "构成犯罪的"⟩
theorem rule_5f1c1849c1ef_23 (x : Evidence) :
    review check_5f1c1849c1ef_23 x = .criminal ↔ supported check_5f1c1849c1ef_23 x :=
  supported_iff check_5f1c1849c1ef_23 x
example : tests check_5f1c1849c1ef_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_259d9aa9d1dc_8 : Rule := ⟨"259d9aa9d1dc_8", .regulations, "法律、法规另有规定的"⟩
theorem rule_259d9aa9d1dc_8 (x : Evidence) :
    review check_259d9aa9d1dc_8 x = .follow ↔ supported check_259d9aa9d1dc_8 x :=
  supported_iff check_259d9aa9d1dc_8 x
example : tests check_259d9aa9d1dc_8 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_259d9aa9d1dc_34 : Rule := ⟨"259d9aa9d1dc_34", .criminal, "构成犯罪的"⟩
theorem rule_259d9aa9d1dc_34 (x : Evidence) :
    review check_259d9aa9d1dc_34 x = .criminal ↔ supported check_259d9aa9d1dc_34 x :=
  supported_iff check_259d9aa9d1dc_34 x
example : tests check_259d9aa9d1dc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40a5c8f5e54a_43 : Rule := ⟨"40a5c8f5e54a_43", .criminal, "构成犯罪的"⟩
theorem rule_40a5c8f5e54a_43 (x : Evidence) :
    review check_40a5c8f5e54a_43 x = .criminal ↔ supported check_40a5c8f5e54a_43 x :=
  supported_iff check_40a5c8f5e54a_43 x
example : tests check_40a5c8f5e54a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86af813c2d78_15 : Rule := ⟨"86af813c2d78_15", .criminal, "构成犯罪的"⟩
theorem rule_86af813c2d78_15 (x : Evidence) :
    review check_86af813c2d78_15 x = .criminal ↔ supported check_86af813c2d78_15 x :=
  supported_iff check_86af813c2d78_15 x
example : tests check_86af813c2d78_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf28889c0d39_39 : Rule := ⟨"cf28889c0d39_39", .criminal, "构成犯罪的"⟩
theorem rule_cf28889c0d39_39 (x : Evidence) :
    review check_cf28889c0d39_39 x = .criminal ↔ supported check_cf28889c0d39_39 x :=
  supported_iff check_cf28889c0d39_39 x
example : tests check_cf28889c0d39_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e8dbf9f5a46_40 : Rule := ⟨"1e8dbf9f5a46_40", .criminal, "构成犯罪的"⟩
theorem rule_1e8dbf9f5a46_40 (x : Evidence) :
    review check_1e8dbf9f5a46_40 x = .criminal ↔ supported check_1e8dbf9f5a46_40 x :=
  supported_iff check_1e8dbf9f5a46_40 x
example : tests check_1e8dbf9f5a46_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6b24cae87af_26 : Rule := ⟨"d6b24cae87af_26", .criminal, "构成犯罪的"⟩
theorem rule_d6b24cae87af_26 (x : Evidence) :
    review check_d6b24cae87af_26 x = .criminal ↔ supported check_d6b24cae87af_26 x :=
  supported_iff check_d6b24cae87af_26 x
example : tests check_d6b24cae87af_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b94af03ea2b_26 : Rule := ⟨"5b94af03ea2b_26", .criminal, "构成犯罪的"⟩
theorem rule_5b94af03ea2b_26 (x : Evidence) :
    review check_5b94af03ea2b_26 x = .criminal ↔ supported check_5b94af03ea2b_26 x :=
  supported_iff check_5b94af03ea2b_26 x
example : tests check_5b94af03ea2b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edc8d98f497f_24 : Rule := ⟨"edc8d98f497f_24", .criminal, "构成犯罪的"⟩
theorem rule_edc8d98f497f_24 (x : Evidence) :
    review check_edc8d98f497f_24 x = .criminal ↔ supported check_edc8d98f497f_24 x :=
  supported_iff check_edc8d98f497f_24 x
example : tests check_edc8d98f497f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edc8d98f497f_25 : Rule := ⟨"edc8d98f497f_25", .criminal, "构成犯罪的"⟩
theorem rule_edc8d98f497f_25 (x : Evidence) :
    review check_edc8d98f497f_25 x = .criminal ↔ supported check_edc8d98f497f_25 x :=
  supported_iff check_edc8d98f497f_25 x
example : tests check_edc8d98f497f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cae984094d0_37 : Rule := ⟨"9cae984094d0_37", .criminal, "构成犯罪的"⟩
theorem rule_9cae984094d0_37 (x : Evidence) :
    review check_9cae984094d0_37 x = .criminal ↔ supported check_9cae984094d0_37 x :=
  supported_iff check_9cae984094d0_37 x
example : tests check_9cae984094d0_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06c0be1e6aae_81 : Rule := ⟨"06c0be1e6aae_81", .criminal, "构成犯罪的"⟩
theorem rule_06c0be1e6aae_81 (x : Evidence) :
    review check_06c0be1e6aae_81 x = .criminal ↔ supported check_06c0be1e6aae_81 x :=
  supported_iff check_06c0be1e6aae_81 x
example : tests check_06c0be1e6aae_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ad3129aa173_24 : Rule := ⟨"6ad3129aa173_24", .criminal, "构成犯罪的"⟩
theorem rule_6ad3129aa173_24 (x : Evidence) :
    review check_6ad3129aa173_24 x = .criminal ↔ supported check_6ad3129aa173_24 x :=
  supported_iff check_6ad3129aa173_24 x
example : tests check_6ad3129aa173_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ad3129aa173_25 : Rule := ⟨"6ad3129aa173_25", .criminal, "构成犯罪的"⟩
theorem rule_6ad3129aa173_25 (x : Evidence) :
    review check_6ad3129aa173_25 x = .criminal ↔ supported check_6ad3129aa173_25 x :=
  supported_iff check_6ad3129aa173_25 x
example : tests check_6ad3129aa173_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4aad6caace83_33 : Rule := ⟨"4aad6caace83_33", .criminal, "构成犯罪的"⟩
theorem rule_4aad6caace83_33 (x : Evidence) :
    review check_4aad6caace83_33 x = .criminal ↔ supported check_4aad6caace83_33 x :=
  supported_iff check_4aad6caace83_33 x
example : tests check_4aad6caace83_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4aad6caace83_34 : Rule := ⟨"4aad6caace83_34", .criminal, "构成犯罪的"⟩
theorem rule_4aad6caace83_34 (x : Evidence) :
    review check_4aad6caace83_34 x = .criminal ↔ supported check_4aad6caace83_34 x :=
  supported_iff check_4aad6caace83_34 x
example : tests check_4aad6caace83_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71b23470f524_27 : Rule := ⟨"71b23470f524_27", .criminal, "构成犯罪的"⟩
theorem rule_71b23470f524_27 (x : Evidence) :
    review check_71b23470f524_27 x = .criminal ↔ supported check_71b23470f524_27 x :=
  supported_iff check_71b23470f524_27 x
example : tests check_71b23470f524_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60bfad2c2212_14 : Rule := ⟨"60bfad2c2212_14", .criminal, "构成犯罪的"⟩
theorem rule_60bfad2c2212_14 (x : Evidence) :
    review check_60bfad2c2212_14 x = .criminal ↔ supported check_60bfad2c2212_14 x :=
  supported_iff check_60bfad2c2212_14 x
example : tests check_60bfad2c2212_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第二十一条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_60bfad2c2212_21 : Rule := ⟨"60bfad2c2212_21", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_60bfad2c2212_21 (x : Evidence) :
    review check_60bfad2c2212_21 x = .follow ↔ supported check_60bfad2c2212_21 x :=
  supported_iff check_60bfad2c2212_21 x
example : tests check_60bfad2c2212_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91fccf5c65b4_51 : Rule := ⟨"91fccf5c65b4_51", .criminal, "构成犯罪的"⟩
theorem rule_91fccf5c65b4_51 (x : Evidence) :
    review check_91fccf5c65b4_51 x = .criminal ↔ supported check_91fccf5c65b4_51 x :=
  supported_iff check_91fccf5c65b4_51 x
example : tests check_91fccf5c65b4_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十四条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_80853f44d315_34 : Rule := ⟨"80853f44d315_34", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_80853f44d315_34 (x : Evidence) :
    review check_80853f44d315_34 x = .follow ↔ supported check_80853f44d315_34 x :=
  supported_iff check_80853f44d315_34 x
example : tests check_80853f44d315_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80853f44d315_35 : Rule := ⟨"80853f44d315_35", .criminal, "构成犯罪的"⟩
theorem rule_80853f44d315_35 (x : Evidence) :
    review check_80853f44d315_35 x = .criminal ↔ supported check_80853f44d315_35 x :=
  supported_iff check_80853f44d315_35 x
example : tests check_80853f44d315_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_80853f44d315_38 : Rule := ⟨"80853f44d315_38", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_80853f44d315_38 (x : Evidence) :
    review check_80853f44d315_38 x = .follow ↔ supported check_80853f44d315_38 x :=
  supported_iff check_80853f44d315_38 x
example : tests check_80853f44d315_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54f7ec134c97_57 : Rule := ⟨"54f7ec134c97_57", .criminal, "构成犯罪的"⟩
theorem rule_54f7ec134c97_57 (x : Evidence) :
    review check_54f7ec134c97_57 x = .criminal ↔ supported check_54f7ec134c97_57 x :=
  supported_iff check_54f7ec134c97_57 x
example : tests check_54f7ec134c97_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54f7ec134c97_63 : Rule := ⟨"54f7ec134c97_63", .criminal, "构成犯罪的"⟩
theorem rule_54f7ec134c97_63 (x : Evidence) :
    review check_54f7ec134c97_63 x = .criminal ↔ supported check_54f7ec134c97_63 x :=
  supported_iff check_54f7ec134c97_63 x
example : tests check_54f7ec134c97_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十九条（节选）　违反本规定的行为，法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_bdadb3aadfc6_29 : Rule := ⟨"bdadb3aadfc6_29", .administrative, "违反本规定的行为，法律、行政法规另有规定的"⟩
theorem rule_bdadb3aadfc6_29 (x : Evidence) :
    review check_bdadb3aadfc6_29 x = .follow ↔ supported check_bdadb3aadfc6_29 x :=
  supported_iff check_bdadb3aadfc6_29 x
example : tests check_bdadb3aadfc6_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4ae13643224_50 : Rule := ⟨"c4ae13643224_50", .criminal, "构成犯罪的"⟩
theorem rule_c4ae13643224_50 (x : Evidence) :
    review check_c4ae13643224_50 x = .criminal ↔ supported check_c4ae13643224_50 x :=
  supported_iff check_c4ae13643224_50 x
example : tests check_c4ae13643224_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4ae13643224_51 : Rule := ⟨"c4ae13643224_51", .criminal, "构成犯罪的"⟩
theorem rule_c4ae13643224_51 (x : Evidence) :
    review check_c4ae13643224_51 x = .criminal ↔ supported check_c4ae13643224_51 x :=
  supported_iff check_c4ae13643224_51 x
example : tests check_c4ae13643224_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4a055744cc3_47 : Rule := ⟨"b4a055744cc3_47", .criminal, "构成犯罪的"⟩
theorem rule_b4a055744cc3_47 (x : Evidence) :
    review check_b4a055744cc3_47 x = .criminal ↔ supported check_b4a055744cc3_47 x :=
  supported_iff check_b4a055744cc3_47 x
example : tests check_b4a055744cc3_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
