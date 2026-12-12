import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_916ea3522b27_9 : Rule := ⟨"916ea3522b27_9", .criminal, "构成犯罪的"⟩
theorem rule_916ea3522b27_9 (x : Evidence) :
    review check_916ea3522b27_9 x = .criminal ↔ supported check_916ea3522b27_9 x :=
  supported_iff check_916ea3522b27_9 x
example : tests check_916ea3522b27_9 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_d0707bcd21d7_28 : Rule := ⟨"d0707bcd21d7_28", .criminal, "构成犯罪的"⟩
theorem rule_d0707bcd21d7_28 (x : Evidence) :
    review check_d0707bcd21d7_28 x = .criminal ↔ supported check_d0707bcd21d7_28 x :=
  supported_iff check_d0707bcd21d7_28 x
example : tests check_d0707bcd21d7_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a45f5beba1f6_34 : Rule := ⟨"a45f5beba1f6_34", .criminal, "构成犯罪的"⟩
theorem rule_a45f5beba1f6_34 (x : Evidence) :
    review check_a45f5beba1f6_34 x = .criminal ↔ supported check_a45f5beba1f6_34 x :=
  supported_iff check_a45f5beba1f6_34 x
example : tests check_a45f5beba1f6_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73df2149e8f0_24 : Rule := ⟨"73df2149e8f0_24", .criminal, "构成犯罪的"⟩
theorem rule_73df2149e8f0_24 (x : Evidence) :
    review check_73df2149e8f0_24 x = .criminal ↔ supported check_73df2149e8f0_24 x :=
  supported_iff check_73df2149e8f0_24 x
example : tests check_73df2149e8f0_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第二十九条（节选）　对违反本条例规定的行为，法律、法规另有处罚规定的，从其规定；
法律法规转致
-/
def check_24c5a6cae68f_29 : Rule := ⟨"24c5a6cae68f_29", .regulations, "对违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_24c5a6cae68f_29 (x : Evidence) :
    review check_24c5a6cae68f_29 x = .follow ↔ supported check_24c5a6cae68f_29 x :=
  supported_iff check_24c5a6cae68f_29 x
example : tests check_24c5a6cae68f_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_4d364b380e72_40 : Rule := ⟨"4d364b380e72_40", .criminal, "构成犯罪的"⟩
theorem rule_4d364b380e72_40 (x : Evidence) :
    review check_4d364b380e72_40 x = .criminal ↔ supported check_4d364b380e72_40 x :=
  supported_iff check_4d364b380e72_40 x
example : tests check_4d364b380e72_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ac8cd2d41a5_35 : Rule := ⟨"3ac8cd2d41a5_35", .criminal, "构成犯罪的"⟩
theorem rule_3ac8cd2d41a5_35 (x : Evidence) :
    review check_3ac8cd2d41a5_35 x = .criminal ↔ supported check_3ac8cd2d41a5_35 x :=
  supported_iff check_3ac8cd2d41a5_35 x
example : tests check_3ac8cd2d41a5_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ac8cd2d41a5_39 : Rule := ⟨"3ac8cd2d41a5_39", .criminal, "构成犯罪的"⟩
theorem rule_3ac8cd2d41a5_39 (x : Evidence) :
    review check_3ac8cd2d41a5_39 x = .criminal ↔ supported check_3ac8cd2d41a5_39 x :=
  supported_iff check_3ac8cd2d41a5_39 x
example : tests check_3ac8cd2d41a5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5618af11904_31 : Rule := ⟨"e5618af11904_31", .criminal, "构成犯罪的"⟩
theorem rule_e5618af11904_31 (x : Evidence) :
    review check_e5618af11904_31 x = .criminal ↔ supported check_e5618af11904_31 x :=
  supported_iff check_e5618af11904_31 x
example : tests check_e5618af11904_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eac6d953b157_11 : Rule := ⟨"eac6d953b157_11", .criminal, "构成犯罪的"⟩
theorem rule_eac6d953b157_11 (x : Evidence) :
    review check_eac6d953b157_11 x = .criminal ↔ supported check_eac6d953b157_11 x :=
  supported_iff check_eac6d953b157_11 x
example : tests check_eac6d953b157_11 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第十二条（节选）　违反本规定的行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_eac6d953b157_12 : Rule := ⟨"eac6d953b157_12", .regulations, "违反本规定的行为，法律、法规有法律责任规定的"⟩
theorem rule_eac6d953b157_12 (x : Evidence) :
    review check_eac6d953b157_12 x = .follow ↔ supported check_eac6d953b157_12 x :=
  supported_iff check_eac6d953b157_12 x
example : tests check_eac6d953b157_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c2142efe1a9_13 : Rule := ⟨"0c2142efe1a9_13", .criminal, "构成犯罪的"⟩
theorem rule_0c2142efe1a9_13 (x : Evidence) :
    review check_0c2142efe1a9_13 x = .criminal ↔ supported check_0c2142efe1a9_13 x :=
  supported_iff check_0c2142efe1a9_13 x
example : tests check_0c2142efe1a9_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c2142efe1a9_14 : Rule := ⟨"0c2142efe1a9_14", .criminal, "构成犯罪的"⟩
theorem rule_0c2142efe1a9_14 (x : Evidence) :
    review check_0c2142efe1a9_14 x = .criminal ↔ supported check_0c2142efe1a9_14 x :=
  supported_iff check_0c2142efe1a9_14 x
example : tests check_0c2142efe1a9_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
