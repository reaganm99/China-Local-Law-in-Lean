import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8dd29563165c_35 : Rule := ⟨"8dd29563165c_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8dd29563165c_35 (x : Evidence) :
    review check_8dd29563165c_35 x = .follow ↔ supported check_8dd29563165c_35 x :=
  supported_iff check_8dd29563165c_35 x
example : tests check_8dd29563165c_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第二十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_28c996611771_22 : Rule := ⟨"28c996611771_22", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_28c996611771_22 (x : Evidence) :
    review check_28c996611771_22 x = .follow ↔ supported check_28c996611771_22 x :=
  supported_iff check_28c996611771_22 x
example : tests check_28c996611771_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28c996611771_25 : Rule := ⟨"28c996611771_25", .criminal, "构成犯罪的"⟩
theorem rule_28c996611771_25 (x : Evidence) :
    review check_28c996611771_25 x = .criminal ↔ supported check_28c996611771_25 x :=
  supported_iff check_28c996611771_25 x
example : tests check_28c996611771_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3a2a65458642_25 : Rule := ⟨"3a2a65458642_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3a2a65458642_25 (x : Evidence) :
    review check_3a2a65458642_25 x = .follow ↔ supported check_3a2a65458642_25 x :=
  supported_iff check_3a2a65458642_25 x
example : tests check_3a2a65458642_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5df02355e17d_28 : Rule := ⟨"5df02355e17d_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5df02355e17d_28 (x : Evidence) :
    review check_5df02355e17d_28 x = .follow ↔ supported check_5df02355e17d_28 x :=
  supported_iff check_5df02355e17d_28 x
example : tests check_5df02355e17d_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d0bb90d4f38e_29 : Rule := ⟨"d0bb90d4f38e_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d0bb90d4f38e_29 (x : Evidence) :
    review check_d0bb90d4f38e_29 x = .follow ↔ supported check_d0bb90d4f38e_29 x :=
  supported_iff check_d0bb90d4f38e_29 x
example : tests check_d0bb90d4f38e_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6023f0a55c06_25 : Rule := ⟨"6023f0a55c06_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6023f0a55c06_25 (x : Evidence) :
    review check_6023f0a55c06_25 x = .follow ↔ supported check_6023f0a55c06_25 x :=
  supported_iff check_6023f0a55c06_25 x
example : tests check_6023f0a55c06_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ba3efecb2ba9_25 : Rule := ⟨"ba3efecb2ba9_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ba3efecb2ba9_25 (x : Evidence) :
    review check_ba3efecb2ba9_25 x = .follow ↔ supported check_ba3efecb2ba9_25 x :=
  supported_iff check_ba3efecb2ba9_25 x
example : tests check_ba3efecb2ba9_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
