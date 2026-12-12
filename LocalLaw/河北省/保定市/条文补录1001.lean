import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06886133f445_38 : Rule := ⟨"06886133f445_38", .criminal, "构成犯罪的"⟩
theorem rule_06886133f445_38 (x : Evidence) :
    review check_06886133f445_38 x = .criminal ↔ supported check_06886133f445_38 x :=
  supported_iff check_06886133f445_38 x
example : tests check_06886133f445_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1191758c33a3_46 : Rule := ⟨"1191758c33a3_46", .criminal, "构成犯罪的"⟩
theorem rule_1191758c33a3_46 (x : Evidence) :
    review check_1191758c33a3_46 x = .criminal ↔ supported check_1191758c33a3_46 x :=
  supported_iff check_1191758c33a3_46 x
example : tests check_1191758c33a3_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1191758c33a3_47 : Rule := ⟨"1191758c33a3_47", .criminal, "构成犯罪的"⟩
theorem rule_1191758c33a3_47 (x : Evidence) :
    review check_1191758c33a3_47 x = .criminal ↔ supported check_1191758c33a3_47 x :=
  supported_iff check_1191758c33a3_47 x
example : tests check_1191758c33a3_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1191758c33a3_48 : Rule := ⟨"1191758c33a3_48", .criminal, "构成犯罪的"⟩
theorem rule_1191758c33a3_48 (x : Evidence) :
    review check_1191758c33a3_48 x = .criminal ↔ supported check_1191758c33a3_48 x :=
  supported_iff check_1191758c33a3_48 x
example : tests check_1191758c33a3_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_58cdca8ade8f_53 : Rule := ⟨"58cdca8ade8f_53", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_58cdca8ade8f_53 (x : Evidence) :
    review check_58cdca8ade8f_53 x = .follow ↔ supported check_58cdca8ade8f_53 x :=
  supported_iff check_58cdca8ade8f_53 x
example : tests check_58cdca8ade8f_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58cdca8ade8f_54 : Rule := ⟨"58cdca8ade8f_54", .criminal, "构成犯罪的"⟩
theorem rule_58cdca8ade8f_54 (x : Evidence) :
    review check_58cdca8ade8f_54 x = .criminal ↔ supported check_58cdca8ade8f_54 x :=
  supported_iff check_58cdca8ade8f_54 x
example : tests check_58cdca8ade8f_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d78b5f33c4b_62 : Rule := ⟨"5d78b5f33c4b_62", .criminal, "构成犯罪的"⟩
theorem rule_5d78b5f33c4b_62 (x : Evidence) :
    review check_5d78b5f33c4b_62 x = .criminal ↔ supported check_5d78b5f33c4b_62 x :=
  supported_iff check_5d78b5f33c4b_62 x
example : tests check_5d78b5f33c4b_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85481e54e05b_56 : Rule := ⟨"85481e54e05b_56", .criminal, "构成犯罪的"⟩
theorem rule_85481e54e05b_56 (x : Evidence) :
    review check_85481e54e05b_56 x = .criminal ↔ supported check_85481e54e05b_56 x :=
  supported_iff check_85481e54e05b_56 x
example : tests check_85481e54e05b_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_85481e54e05b_57 : Rule := ⟨"85481e54e05b_57", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_85481e54e05b_57 (x : Evidence) :
    review check_85481e54e05b_57 x = .follow ↔ supported check_85481e54e05b_57 x :=
  supported_iff check_85481e54e05b_57 x
example : tests check_85481e54e05b_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37a0abc9ece6_41 : Rule := ⟨"37a0abc9ece6_41", .criminal, "构成犯罪的"⟩
theorem rule_37a0abc9ece6_41 (x : Evidence) :
    review check_37a0abc9ece6_41 x = .criminal ↔ supported check_37a0abc9ece6_41 x :=
  supported_iff check_37a0abc9ece6_41 x
example : tests check_37a0abc9ece6_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_269d24d62c1c_33 : Rule := ⟨"269d24d62c1c_33", .criminal, "构成犯罪的"⟩
theorem rule_269d24d62c1c_33 (x : Evidence) :
    review check_269d24d62c1c_33 x = .criminal ↔ supported check_269d24d62c1c_33 x :=
  supported_iff check_269d24d62c1c_33 x
example : tests check_269d24d62c1c_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_269d24d62c1c_34 : Rule := ⟨"269d24d62c1c_34", .criminal, "构成犯罪的"⟩
theorem rule_269d24d62c1c_34 (x : Evidence) :
    review check_269d24d62c1c_34 x = .criminal ↔ supported check_269d24d62c1c_34 x :=
  supported_iff check_269d24d62c1c_34 x
example : tests check_269d24d62c1c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ef4e43f5313_40 : Rule := ⟨"4ef4e43f5313_40", .criminal, "构成犯罪的"⟩
theorem rule_4ef4e43f5313_40 (x : Evidence) :
    review check_4ef4e43f5313_40 x = .criminal ↔ supported check_4ef4e43f5313_40 x :=
  supported_iff check_4ef4e43f5313_40 x
example : tests check_4ef4e43f5313_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d968b67fcb9_38 : Rule := ⟨"2d968b67fcb9_38", .criminal, "构成犯罪的"⟩
theorem rule_2d968b67fcb9_38 (x : Evidence) :
    review check_2d968b67fcb9_38 x = .criminal ↔ supported check_2d968b67fcb9_38 x :=
  supported_iff check_2d968b67fcb9_38 x
example : tests check_2d968b67fcb9_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75e68386fdae_43 : Rule := ⟨"75e68386fdae_43", .criminal, "构成犯罪的"⟩
theorem rule_75e68386fdae_43 (x : Evidence) :
    review check_75e68386fdae_43 x = .criminal ↔ supported check_75e68386fdae_43 x :=
  supported_iff check_75e68386fdae_43 x
example : tests check_75e68386fdae_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4166e0b9b397_24 : Rule := ⟨"4166e0b9b397_24", .criminal, "构成犯罪的"⟩
theorem rule_4166e0b9b397_24 (x : Evidence) :
    review check_4166e0b9b397_24 x = .criminal ↔ supported check_4166e0b9b397_24 x :=
  supported_iff check_4166e0b9b397_24 x
example : tests check_4166e0b9b397_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第四十七条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78435a9a53f3_47 : Rule := ⟨"78435a9a53f3_47", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_78435a9a53f3_47 (x : Evidence) :
    review check_78435a9a53f3_47 x = .criminal ↔ supported check_78435a9a53f3_47 x :=
  supported_iff check_78435a9a53f3_47 x
example : tests check_78435a9a53f3_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6b513582776_23 : Rule := ⟨"c6b513582776_23", .criminal, "构成犯罪的"⟩
theorem rule_c6b513582776_23 (x : Evidence) :
    review check_c6b513582776_23 x = .criminal ↔ supported check_c6b513582776_23 x :=
  supported_iff check_c6b513582776_23 x
example : tests check_c6b513582776_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6b513582776_24 : Rule := ⟨"c6b513582776_24", .criminal, "构成犯罪的"⟩
theorem rule_c6b513582776_24 (x : Evidence) :
    review check_c6b513582776_24 x = .criminal ↔ supported check_c6b513582776_24 x :=
  supported_iff check_c6b513582776_24 x
example : tests check_c6b513582776_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47a37fefe171_31 : Rule := ⟨"47a37fefe171_31", .criminal, "构成犯罪的"⟩
theorem rule_47a37fefe171_31 (x : Evidence) :
    review check_47a37fefe171_31 x = .criminal ↔ supported check_47a37fefe171_31 x :=
  supported_iff check_47a37fefe171_31 x
example : tests check_47a37fefe171_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
