import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6181c52bb955_35 : Rule := ⟨"6181c52bb955_35", .criminal, "构成犯罪的"⟩
theorem rule_6181c52bb955_35 (x : Evidence) :
    review check_6181c52bb955_35 x = .criminal ↔ supported check_6181c52bb955_35 x :=
  supported_iff check_6181c52bb955_35 x
example : tests check_6181c52bb955_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6181c52bb955_37 : Rule := ⟨"6181c52bb955_37", .criminal, "构成犯罪的"⟩
theorem rule_6181c52bb955_37 (x : Evidence) :
    review check_6181c52bb955_37 x = .criminal ↔ supported check_6181c52bb955_37 x :=
  supported_iff check_6181c52bb955_37 x
example : tests check_6181c52bb955_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a64400ca802b_45 : Rule := ⟨"a64400ca802b_45", .criminal, "构成犯罪的"⟩
theorem rule_a64400ca802b_45 (x : Evidence) :
    review check_a64400ca802b_45 x = .criminal ↔ supported check_a64400ca802b_45 x :=
  supported_iff check_a64400ca802b_45 x
example : tests check_a64400ca802b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df932d460ccb_37 : Rule := ⟨"df932d460ccb_37", .criminal, "构成犯罪的"⟩
theorem rule_df932d460ccb_37 (x : Evidence) :
    review check_df932d460ccb_37 x = .criminal ↔ supported check_df932d460ccb_37 x :=
  supported_iff check_df932d460ccb_37 x
example : tests check_df932d460ccb_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0eab1c420efe_42 : Rule := ⟨"0eab1c420efe_42", .criminal, "构成犯罪的"⟩
theorem rule_0eab1c420efe_42 (x : Evidence) :
    review check_0eab1c420efe_42 x = .criminal ↔ supported check_0eab1c420efe_42 x :=
  supported_iff check_0eab1c420efe_42 x
example : tests check_0eab1c420efe_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2147d27e730c_22 : Rule := ⟨"2147d27e730c_22", .criminal, "构成犯罪的"⟩
theorem rule_2147d27e730c_22 (x : Evidence) :
    review check_2147d27e730c_22 x = .criminal ↔ supported check_2147d27e730c_22 x :=
  supported_iff check_2147d27e730c_22 x
example : tests check_2147d27e730c_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c74d41aef51_46 : Rule := ⟨"7c74d41aef51_46", .criminal, "构成犯罪的"⟩
theorem rule_7c74d41aef51_46 (x : Evidence) :
    review check_7c74d41aef51_46 x = .criminal ↔ supported check_7c74d41aef51_46 x :=
  supported_iff check_7c74d41aef51_46 x
example : tests check_7c74d41aef51_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c74d41aef51_49 : Rule := ⟨"7c74d41aef51_49", .criminal, "构成犯罪的"⟩
theorem rule_7c74d41aef51_49 (x : Evidence) :
    review check_7c74d41aef51_49 x = .criminal ↔ supported check_7c74d41aef51_49 x :=
  supported_iff check_7c74d41aef51_49 x
example : tests check_7c74d41aef51_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83f1837a87aa_38 : Rule := ⟨"83f1837a87aa_38", .criminal, "构成犯罪的"⟩
theorem rule_83f1837a87aa_38 (x : Evidence) :
    review check_83f1837a87aa_38 x = .criminal ↔ supported check_83f1837a87aa_38 x :=
  supported_iff check_83f1837a87aa_38 x
example : tests check_83f1837a87aa_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
