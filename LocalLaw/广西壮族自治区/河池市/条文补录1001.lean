import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_409349986b61_35 : Rule := ⟨"409349986b61_35", .regulations, "违反本条例规定的行为，法律、法规有法律责任规定的"⟩
theorem rule_409349986b61_35 (x : Evidence) :
    review check_409349986b61_35 x = .follow ↔ supported check_409349986b61_35 x :=
  supported_iff check_409349986b61_35 x
example : tests check_409349986b61_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_409349986b61_43 : Rule := ⟨"409349986b61_43", .criminal, "构成犯罪的"⟩
theorem rule_409349986b61_43 (x : Evidence) :
    review check_409349986b61_43 x = .criminal ↔ supported check_409349986b61_43 x :=
  supported_iff check_409349986b61_43 x
example : tests check_409349986b61_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74554da5cc20_22 : Rule := ⟨"74554da5cc20_22", .criminal, "构成犯罪的"⟩
theorem rule_74554da5cc20_22 (x : Evidence) :
    review check_74554da5cc20_22 x = .criminal ↔ supported check_74554da5cc20_22 x :=
  supported_iff check_74554da5cc20_22 x
example : tests check_74554da5cc20_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f16056c8603f_35 : Rule := ⟨"f16056c8603f_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f16056c8603f_35 (x : Evidence) :
    review check_f16056c8603f_35 x = .follow ↔ supported check_f16056c8603f_35 x :=
  supported_iff check_f16056c8603f_35 x
example : tests check_f16056c8603f_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f16056c8603f_41 : Rule := ⟨"f16056c8603f_41", .criminal, "构成犯罪的"⟩
theorem rule_f16056c8603f_41 (x : Evidence) :
    review check_f16056c8603f_41 x = .criminal ↔ supported check_f16056c8603f_41 x :=
  supported_iff check_f16056c8603f_41 x
example : tests check_f16056c8603f_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_53e49207fe77_18 : Rule := ⟨"53e49207fe77_18", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_53e49207fe77_18 (x : Evidence) :
    review check_53e49207fe77_18 x = .follow ↔ supported check_53e49207fe77_18 x :=
  supported_iff check_53e49207fe77_18 x
example : tests check_53e49207fe77_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53e49207fe77_19 : Rule := ⟨"53e49207fe77_19", .criminal, "构成犯罪的"⟩
theorem rule_53e49207fe77_19 (x : Evidence) :
    review check_53e49207fe77_19 x = .criminal ↔ supported check_53e49207fe77_19 x :=
  supported_iff check_53e49207fe77_19 x
example : tests check_53e49207fe77_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53e49207fe77_21 : Rule := ⟨"53e49207fe77_21", .criminal, "构成犯罪的"⟩
theorem rule_53e49207fe77_21 (x : Evidence) :
    review check_53e49207fe77_21 x = .criminal ↔ supported check_53e49207fe77_21 x :=
  supported_iff check_53e49207fe77_21 x
example : tests check_53e49207fe77_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1160d2022599_31 : Rule := ⟨"1160d2022599_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1160d2022599_31 (x : Evidence) :
    review check_1160d2022599_31 x = .follow ↔ supported check_1160d2022599_31 x :=
  supported_iff check_1160d2022599_31 x
example : tests check_1160d2022599_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1160d2022599_35 : Rule := ⟨"1160d2022599_35", .criminal, "构成犯罪的"⟩
theorem rule_1160d2022599_35 (x : Evidence) :
    review check_1160d2022599_35 x = .criminal ↔ supported check_1160d2022599_35 x :=
  supported_iff check_1160d2022599_35 x
example : tests check_1160d2022599_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7554250bfca3_24 : Rule := ⟨"7554250bfca3_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7554250bfca3_24 (x : Evidence) :
    review check_7554250bfca3_24 x = .follow ↔ supported check_7554250bfca3_24 x :=
  supported_iff check_7554250bfca3_24 x
example : tests check_7554250bfca3_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
