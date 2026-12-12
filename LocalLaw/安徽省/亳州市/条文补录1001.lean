import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_fc821af5943a_37 : Rule := ⟨"fc821af5943a_37", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_fc821af5943a_37 (x : Evidence) :
    review check_fc821af5943a_37 x = .follow ↔ supported check_fc821af5943a_37 x :=
  supported_iff check_fc821af5943a_37 x
example : tests check_fc821af5943a_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第十六条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_d66c86b18850_16 : Rule := ⟨"d66c86b18850_16", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_d66c86b18850_16 (x : Evidence) :
    review check_d66c86b18850_16 x = .follow ↔ supported check_d66c86b18850_16 x :=
  supported_iff check_d66c86b18850_16 x
example : tests check_d66c86b18850_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf94f0279985_32 : Rule := ⟨"cf94f0279985_32", .criminal, "构成犯罪的"⟩
theorem rule_cf94f0279985_32 (x : Evidence) :
    review check_cf94f0279985_32 x = .criminal ↔ supported check_cf94f0279985_32 x :=
  supported_iff check_cf94f0279985_32 x
example : tests check_cf94f0279985_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cec91aac5cfd_27 : Rule := ⟨"cec91aac5cfd_27", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cec91aac5cfd_27 (x : Evidence) :
    review check_cec91aac5cfd_27 x = .follow ↔ supported check_cec91aac5cfd_27 x :=
  supported_iff check_cec91aac5cfd_27 x
example : tests check_cec91aac5cfd_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6008dd937911_23 : Rule := ⟨"6008dd937911_23", .criminal, "构成犯罪的"⟩
theorem rule_6008dd937911_23 (x : Evidence) :
    review check_6008dd937911_23 x = .criminal ↔ supported check_6008dd937911_23 x :=
  supported_iff check_6008dd937911_23 x
example : tests check_6008dd937911_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6008dd937911_25 : Rule := ⟨"6008dd937911_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6008dd937911_25 (x : Evidence) :
    review check_6008dd937911_25 x = .follow ↔ supported check_6008dd937911_25 x :=
  supported_iff check_6008dd937911_25 x
example : tests check_6008dd937911_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3268dfc660fc_19 : Rule := ⟨"3268dfc660fc_19", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3268dfc660fc_19 (x : Evidence) :
    review check_3268dfc660fc_19 x = .follow ↔ supported check_3268dfc660fc_19 x :=
  supported_iff check_3268dfc660fc_19 x
example : tests check_3268dfc660fc_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_10f7a59474f3_18 : Rule := ⟨"10f7a59474f3_18", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_10f7a59474f3_18 (x : Evidence) :
    review check_10f7a59474f3_18 x = .follow ↔ supported check_10f7a59474f3_18 x :=
  supported_iff check_10f7a59474f3_18 x
example : tests check_10f7a59474f3_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f72969ad21d_12 : Rule := ⟨"4f72969ad21d_12", .criminal, "构成犯罪的"⟩
theorem rule_4f72969ad21d_12 (x : Evidence) :
    review check_4f72969ad21d_12 x = .criminal ↔ supported check_4f72969ad21d_12 x :=
  supported_iff check_4f72969ad21d_12 x
example : tests check_4f72969ad21d_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第十三条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4f72969ad21d_13 : Rule := ⟨"4f72969ad21d_13", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4f72969ad21d_13 (x : Evidence) :
    review check_4f72969ad21d_13 x = .follow ↔ supported check_4f72969ad21d_13 x :=
  supported_iff check_4f72969ad21d_13 x
example : tests check_4f72969ad21d_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
