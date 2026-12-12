import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bd4a23a317b_55 : Rule := ⟨"0bd4a23a317b_55", .criminal, "构成犯罪的"⟩
theorem rule_0bd4a23a317b_55 (x : Evidence) :
    review check_0bd4a23a317b_55 x = .criminal ↔ supported check_0bd4a23a317b_55 x :=
  supported_iff check_0bd4a23a317b_55 x
example : tests check_0bd4a23a317b_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bd4a23a317b_56 : Rule := ⟨"0bd4a23a317b_56", .criminal, "构成犯罪的"⟩
theorem rule_0bd4a23a317b_56 (x : Evidence) :
    review check_0bd4a23a317b_56 x = .criminal ↔ supported check_0bd4a23a317b_56 x :=
  supported_iff check_0bd4a23a317b_56 x
example : tests check_0bd4a23a317b_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a91a1a6dd0d_51 : Rule := ⟨"4a91a1a6dd0d_51", .criminal, "构成犯罪的"⟩
theorem rule_4a91a1a6dd0d_51 (x : Evidence) :
    review check_4a91a1a6dd0d_51 x = .criminal ↔ supported check_4a91a1a6dd0d_51 x :=
  supported_iff check_4a91a1a6dd0d_51 x
example : tests check_4a91a1a6dd0d_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2664fadfd5f_55 : Rule := ⟨"b2664fadfd5f_55", .criminal, "构成犯罪的"⟩
theorem rule_b2664fadfd5f_55 (x : Evidence) :
    review check_b2664fadfd5f_55 x = .criminal ↔ supported check_b2664fadfd5f_55 x :=
  supported_iff check_b2664fadfd5f_55 x
example : tests check_b2664fadfd5f_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d281de1720f_50 : Rule := ⟨"3d281de1720f_50", .criminal, "构成犯罪的"⟩
theorem rule_3d281de1720f_50 (x : Evidence) :
    review check_3d281de1720f_50 x = .criminal ↔ supported check_3d281de1720f_50 x :=
  supported_iff check_3d281de1720f_50 x
example : tests check_3d281de1720f_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d281de1720f_51 : Rule := ⟨"3d281de1720f_51", .criminal, "构成犯罪的"⟩
theorem rule_3d281de1720f_51 (x : Evidence) :
    review check_3d281de1720f_51 x = .criminal ↔ supported check_3d281de1720f_51 x :=
  supported_iff check_3d281de1720f_51 x
example : tests check_3d281de1720f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第五十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68710c08cc61_51 : Rule := ⟨"68710c08cc61_51", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_68710c08cc61_51 (x : Evidence) :
    review check_68710c08cc61_51 x = .criminal ↔ supported check_68710c08cc61_51 x :=
  supported_iff check_68710c08cc61_51 x
example : tests check_68710c08cc61_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e77ecc27275b_44 : Rule := ⟨"e77ecc27275b_44", .criminal, "构成犯罪的"⟩
theorem rule_e77ecc27275b_44 (x : Evidence) :
    review check_e77ecc27275b_44 x = .criminal ↔ supported check_e77ecc27275b_44 x :=
  supported_iff check_e77ecc27275b_44 x
example : tests check_e77ecc27275b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e3bed6c48d0_51 : Rule := ⟨"2e3bed6c48d0_51", .criminal, "构成犯罪的"⟩
theorem rule_2e3bed6c48d0_51 (x : Evidence) :
    review check_2e3bed6c48d0_51 x = .criminal ↔ supported check_2e3bed6c48d0_51 x :=
  supported_iff check_2e3bed6c48d0_51 x
example : tests check_2e3bed6c48d0_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e3bed6c48d0_52 : Rule := ⟨"2e3bed6c48d0_52", .criminal, "构成犯罪的"⟩
theorem rule_2e3bed6c48d0_52 (x : Evidence) :
    review check_2e3bed6c48d0_52 x = .criminal ↔ supported check_2e3bed6c48d0_52 x :=
  supported_iff check_2e3bed6c48d0_52 x
example : tests check_2e3bed6c48d0_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1613ce2759a8_38 : Rule := ⟨"1613ce2759a8_38", .criminal, "构成犯罪的"⟩
theorem rule_1613ce2759a8_38 (x : Evidence) :
    review check_1613ce2759a8_38 x = .criminal ↔ supported check_1613ce2759a8_38 x :=
  supported_iff check_1613ce2759a8_38 x
example : tests check_1613ce2759a8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68bcc2768834_39 : Rule := ⟨"68bcc2768834_39", .criminal, "构成犯罪的"⟩
theorem rule_68bcc2768834_39 (x : Evidence) :
    review check_68bcc2768834_39 x = .criminal ↔ supported check_68bcc2768834_39 x :=
  supported_iff check_68bcc2768834_39 x
example : tests check_68bcc2768834_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_43baf589ed49_37 : Rule := ⟨"43baf589ed49_37", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_43baf589ed49_37 (x : Evidence) :
    review check_43baf589ed49_37 x = .follow ↔ supported check_43baf589ed49_37 x :=
  supported_iff check_43baf589ed49_37 x
example : tests check_43baf589ed49_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43baf589ed49_40 : Rule := ⟨"43baf589ed49_40", .criminal, "构成犯罪的"⟩
theorem rule_43baf589ed49_40 (x : Evidence) :
    review check_43baf589ed49_40 x = .criminal ↔ supported check_43baf589ed49_40 x :=
  supported_iff check_43baf589ed49_40 x
example : tests check_43baf589ed49_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cec95c5852a0_27 : Rule := ⟨"cec95c5852a0_27", .criminal, "构成犯罪的"⟩
theorem rule_cec95c5852a0_27 (x : Evidence) :
    review check_cec95c5852a0_27 x = .criminal ↔ supported check_cec95c5852a0_27 x :=
  supported_iff check_cec95c5852a0_27 x
example : tests check_cec95c5852a0_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cec95c5852a0_29 : Rule := ⟨"cec95c5852a0_29", .criminal, "构成犯罪的"⟩
theorem rule_cec95c5852a0_29 (x : Evidence) :
    review check_cec95c5852a0_29 x = .criminal ↔ supported check_cec95c5852a0_29 x :=
  supported_iff check_cec95c5852a0_29 x
example : tests check_cec95c5852a0_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5658314f30bb_59 : Rule := ⟨"5658314f30bb_59", .criminal, "构成犯罪的"⟩
theorem rule_5658314f30bb_59 (x : Evidence) :
    review check_5658314f30bb_59 x = .criminal ↔ supported check_5658314f30bb_59 x :=
  supported_iff check_5658314f30bb_59 x
example : tests check_5658314f30bb_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
