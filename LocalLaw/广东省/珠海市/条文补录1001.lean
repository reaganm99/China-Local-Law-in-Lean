import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_4bf95396d49a_5 : Rule := ⟨"4bf95396d49a_5", .statutes, "法律另有规定的"⟩
theorem rule_4bf95396d49a_5 (x : Evidence) :
    review check_4bf95396d49a_5 x = .follow ↔ supported check_4bf95396d49a_5 x :=
  supported_iff check_4bf95396d49a_5 x
example : tests check_4bf95396d49a_5 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_301cf70e3713_37 : Rule := ⟨"301cf70e3713_37", .criminal, "构成犯罪的"⟩
theorem rule_301cf70e3713_37 (x : Evidence) :
    review check_301cf70e3713_37 x = .criminal ↔ supported check_301cf70e3713_37 x :=
  supported_iff check_301cf70e3713_37 x
example : tests check_301cf70e3713_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0a529df17ad_30 : Rule := ⟨"c0a529df17ad_30", .criminal, "构成犯罪的"⟩
theorem rule_c0a529df17ad_30 (x : Evidence) :
    review check_c0a529df17ad_30 x = .criminal ↔ supported check_c0a529df17ad_30 x :=
  supported_iff check_c0a529df17ad_30 x
example : tests check_c0a529df17ad_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13467acd212a_31 : Rule := ⟨"13467acd212a_31", .criminal, "构成犯罪的"⟩
theorem rule_13467acd212a_31 (x : Evidence) :
    review check_13467acd212a_31 x = .criminal ↔ supported check_13467acd212a_31 x :=
  supported_iff check_13467acd212a_31 x
example : tests check_13467acd212a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_020f70037f84_31 : Rule := ⟨"020f70037f84_31", .criminal, "构成犯罪的"⟩
theorem rule_020f70037f84_31 (x : Evidence) :
    review check_020f70037f84_31 x = .criminal ↔ supported check_020f70037f84_31 x :=
  supported_iff check_020f70037f84_31 x
example : tests check_020f70037f84_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7368e6db50d_43 : Rule := ⟨"a7368e6db50d_43", .criminal, "构成犯罪的"⟩
theorem rule_a7368e6db50d_43 (x : Evidence) :
    review check_a7368e6db50d_43 x = .criminal ↔ supported check_a7368e6db50d_43 x :=
  supported_iff check_a7368e6db50d_43 x
example : tests check_a7368e6db50d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7368e6db50d_45 : Rule := ⟨"a7368e6db50d_45", .criminal, "构成犯罪的"⟩
theorem rule_a7368e6db50d_45 (x : Evidence) :
    review check_a7368e6db50d_45 x = .criminal ↔ supported check_a7368e6db50d_45 x :=
  supported_iff check_a7368e6db50d_45 x
example : tests check_a7368e6db50d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fe909cd165b_28 : Rule := ⟨"6fe909cd165b_28", .criminal, "构成犯罪的"⟩
theorem rule_6fe909cd165b_28 (x : Evidence) :
    review check_6fe909cd165b_28 x = .criminal ↔ supported check_6fe909cd165b_28 x :=
  supported_iff check_6fe909cd165b_28 x
example : tests check_6fe909cd165b_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fe909cd165b_29 : Rule := ⟨"6fe909cd165b_29", .criminal, "构成犯罪的"⟩
theorem rule_6fe909cd165b_29 (x : Evidence) :
    review check_6fe909cd165b_29 x = .criminal ↔ supported check_6fe909cd165b_29 x :=
  supported_iff check_6fe909cd165b_29 x
example : tests check_6fe909cd165b_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dca747e4086d_23 : Rule := ⟨"dca747e4086d_23", .criminal, "构成犯罪的"⟩
theorem rule_dca747e4086d_23 (x : Evidence) :
    review check_dca747e4086d_23 x = .criminal ↔ supported check_dca747e4086d_23 x :=
  supported_iff check_dca747e4086d_23 x
example : tests check_dca747e4086d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dca747e4086d_24 : Rule := ⟨"dca747e4086d_24", .criminal, "构成犯罪的"⟩
theorem rule_dca747e4086d_24 (x : Evidence) :
    review check_dca747e4086d_24 x = .criminal ↔ supported check_dca747e4086d_24 x :=
  supported_iff check_dca747e4086d_24 x
example : tests check_dca747e4086d_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0624062ffdf0_52 : Rule := ⟨"0624062ffdf0_52", .criminal, "构成犯罪的"⟩
theorem rule_0624062ffdf0_52 (x : Evidence) :
    review check_0624062ffdf0_52 x = .criminal ↔ supported check_0624062ffdf0_52 x :=
  supported_iff check_0624062ffdf0_52 x
example : tests check_0624062ffdf0_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
