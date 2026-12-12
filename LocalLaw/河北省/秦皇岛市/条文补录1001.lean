import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a606ca755fe_41 : Rule := ⟨"3a606ca755fe_41", .criminal, "构成犯罪的"⟩
theorem rule_3a606ca755fe_41 (x : Evidence) :
    review check_3a606ca755fe_41 x = .criminal ↔ supported check_3a606ca755fe_41 x :=
  supported_iff check_3a606ca755fe_41 x
example : tests check_3a606ca755fe_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81b68c1c9d14_35 : Rule := ⟨"81b68c1c9d14_35", .criminal, "构成犯罪的"⟩
theorem rule_81b68c1c9d14_35 (x : Evidence) :
    review check_81b68c1c9d14_35 x = .criminal ↔ supported check_81b68c1c9d14_35 x :=
  supported_iff check_81b68c1c9d14_35 x
example : tests check_81b68c1c9d14_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fad214dbd945_41 : Rule := ⟨"fad214dbd945_41", .criminal, "构成犯罪的"⟩
theorem rule_fad214dbd945_41 (x : Evidence) :
    review check_fad214dbd945_41 x = .criminal ↔ supported check_fad214dbd945_41 x :=
  supported_iff check_fad214dbd945_41 x
example : tests check_fad214dbd945_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第三十四条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0dc296fb761a_34 : Rule := ⟨"0dc296fb761a_34", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_0dc296fb761a_34 (x : Evidence) :
    review check_0dc296fb761a_34 x = .criminal ↔ supported check_0dc296fb761a_34 x :=
  supported_iff check_0dc296fb761a_34 x
example : tests check_0dc296fb761a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8187ee855d7d_56 : Rule := ⟨"8187ee855d7d_56", .criminal, "构成犯罪的"⟩
theorem rule_8187ee855d7d_56 (x : Evidence) :
    review check_8187ee855d7d_56 x = .criminal ↔ supported check_8187ee855d7d_56 x :=
  supported_iff check_8187ee855d7d_56 x
example : tests check_8187ee855d7d_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c340d8a07de7_40 : Rule := ⟨"c340d8a07de7_40", .criminal, "构成犯罪的"⟩
theorem rule_c340d8a07de7_40 (x : Evidence) :
    review check_c340d8a07de7_40 x = .criminal ↔ supported check_c340d8a07de7_40 x :=
  supported_iff check_c340d8a07de7_40 x
example : tests check_c340d8a07de7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六十六条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c815a808ddc9_66 : Rule := ⟨"c815a808ddc9_66", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_c815a808ddc9_66 (x : Evidence) :
    review check_c815a808ddc9_66 x = .criminal ↔ supported check_c815a808ddc9_66 x :=
  supported_iff check_c815a808ddc9_66 x
example : tests check_c815a808ddc9_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第三十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca4279ab4aa8_38 : Rule := ⟨"ca4279ab4aa8_38", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_ca4279ab4aa8_38 (x : Evidence) :
    review check_ca4279ab4aa8_38 x = .criminal ↔ supported check_ca4279ab4aa8_38 x :=
  supported_iff check_ca4279ab4aa8_38 x
example : tests check_ca4279ab4aa8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第四十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89e5066661fc_40 : Rule := ⟨"89e5066661fc_40", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_89e5066661fc_40 (x : Evidence) :
    review check_89e5066661fc_40 x = .criminal ↔ supported check_89e5066661fc_40 x :=
  supported_iff check_89e5066661fc_40 x
example : tests check_89e5066661fc_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b9e448314bf_26 : Rule := ⟨"0b9e448314bf_26", .criminal, "构成犯罪的"⟩
theorem rule_0b9e448314bf_26 (x : Evidence) :
    review check_0b9e448314bf_26 x = .criminal ↔ supported check_0b9e448314bf_26 x :=
  supported_iff check_0b9e448314bf_26 x
example : tests check_0b9e448314bf_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56ab34e53f30_34 : Rule := ⟨"56ab34e53f30_34", .criminal, "构成犯罪的"⟩
theorem rule_56ab34e53f30_34 (x : Evidence) :
    review check_56ab34e53f30_34 x = .criminal ↔ supported check_56ab34e53f30_34 x :=
  supported_iff check_56ab34e53f30_34 x
example : tests check_56ab34e53f30_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_a896823fe225_54 : Rule := ⟨"a896823fe225_54", .regulations, "法律、法规另有规定的"⟩
theorem rule_a896823fe225_54 (x : Evidence) :
    review check_a896823fe225_54 x = .follow ↔ supported check_a896823fe225_54 x :=
  supported_iff check_a896823fe225_54 x
example : tests check_a896823fe225_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c52397c7c526_33 : Rule := ⟨"c52397c7c526_33", .criminal, "构成犯罪的"⟩
theorem rule_c52397c7c526_33 (x : Evidence) :
    review check_c52397c7c526_33 x = .criminal ↔ supported check_c52397c7c526_33 x :=
  supported_iff check_c52397c7c526_33 x
example : tests check_c52397c7c526_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c52397c7c526_34 : Rule := ⟨"c52397c7c526_34", .criminal, "构成犯罪的"⟩
theorem rule_c52397c7c526_34 (x : Evidence) :
    review check_c52397c7c526_34 x = .criminal ↔ supported check_c52397c7c526_34 x :=
  supported_iff check_c52397c7c526_34 x
example : tests check_c52397c7c526_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0eaa9326ff2_25 : Rule := ⟨"f0eaa9326ff2_25", .criminal, "构成犯罪的"⟩
theorem rule_f0eaa9326ff2_25 (x : Evidence) :
    review check_f0eaa9326ff2_25 x = .criminal ↔ supported check_f0eaa9326ff2_25 x :=
  supported_iff check_f0eaa9326ff2_25 x
example : tests check_f0eaa9326ff2_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9e49466a76d_28 : Rule := ⟨"c9e49466a76d_28", .criminal, "构成犯罪的"⟩
theorem rule_c9e49466a76d_28 (x : Evidence) :
    review check_c9e49466a76d_28 x = .criminal ↔ supported check_c9e49466a76d_28 x :=
  supported_iff check_c9e49466a76d_28 x
example : tests check_c9e49466a76d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20ee58507ca0_32 : Rule := ⟨"20ee58507ca0_32", .criminal, "构成犯罪的"⟩
theorem rule_20ee58507ca0_32 (x : Evidence) :
    review check_20ee58507ca0_32 x = .criminal ↔ supported check_20ee58507ca0_32 x :=
  supported_iff check_20ee58507ca0_32 x
example : tests check_20ee58507ca0_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
