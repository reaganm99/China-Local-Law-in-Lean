import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed78a2cbabdc_31 : Rule := ⟨"ed78a2cbabdc_31", .criminal, "构成犯罪的"⟩
theorem rule_ed78a2cbabdc_31 (x : Evidence) :
    review check_ed78a2cbabdc_31 x = .criminal ↔ supported check_ed78a2cbabdc_31 x :=
  supported_iff check_ed78a2cbabdc_31 x
example : tests check_ed78a2cbabdc_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e953b6735b21_38 : Rule := ⟨"e953b6735b21_38", .criminal, "构成犯罪的"⟩
theorem rule_e953b6735b21_38 (x : Evidence) :
    review check_e953b6735b21_38 x = .criminal ↔ supported check_e953b6735b21_38 x :=
  supported_iff check_e953b6735b21_38 x
example : tests check_e953b6735b21_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07c1cb5ad336_29 : Rule := ⟨"07c1cb5ad336_29", .criminal, "构成犯罪的"⟩
theorem rule_07c1cb5ad336_29 (x : Evidence) :
    review check_07c1cb5ad336_29 x = .criminal ↔ supported check_07c1cb5ad336_29 x :=
  supported_iff check_07c1cb5ad336_29 x
example : tests check_07c1cb5ad336_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abfb1bdaf2ed_36 : Rule := ⟨"abfb1bdaf2ed_36", .criminal, "构成犯罪的"⟩
theorem rule_abfb1bdaf2ed_36 (x : Evidence) :
    review check_abfb1bdaf2ed_36 x = .criminal ↔ supported check_abfb1bdaf2ed_36 x :=
  supported_iff check_abfb1bdaf2ed_36 x
example : tests check_abfb1bdaf2ed_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f56d63836b01_34 : Rule := ⟨"f56d63836b01_34", .criminal, "构成犯罪的"⟩
theorem rule_f56d63836b01_34 (x : Evidence) :
    review check_f56d63836b01_34 x = .criminal ↔ supported check_f56d63836b01_34 x :=
  supported_iff check_f56d63836b01_34 x
example : tests check_f56d63836b01_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_749cfb72197b_43 : Rule := ⟨"749cfb72197b_43", .criminal, "构成犯罪的"⟩
theorem rule_749cfb72197b_43 (x : Evidence) :
    review check_749cfb72197b_43 x = .criminal ↔ supported check_749cfb72197b_43 x :=
  supported_iff check_749cfb72197b_43 x
example : tests check_749cfb72197b_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_641d34ee6e63_28 : Rule := ⟨"641d34ee6e63_28", .criminal, "构成犯罪的"⟩
theorem rule_641d34ee6e63_28 (x : Evidence) :
    review check_641d34ee6e63_28 x = .criminal ↔ supported check_641d34ee6e63_28 x :=
  supported_iff check_641d34ee6e63_28 x
example : tests check_641d34ee6e63_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
