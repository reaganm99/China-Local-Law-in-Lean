import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a828623c4362_63 : Rule := ⟨"a828623c4362_63", .criminal, "构成犯罪的"⟩
theorem rule_a828623c4362_63 (x : Evidence) :
    review check_a828623c4362_63 x = .criminal ↔ supported check_a828623c4362_63 x :=
  supported_iff check_a828623c4362_63 x
example : tests check_a828623c4362_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_897f0c3823e0_27 : Rule := ⟨"897f0c3823e0_27", .criminal, "构成犯罪的"⟩
theorem rule_897f0c3823e0_27 (x : Evidence) :
    review check_897f0c3823e0_27 x = .criminal ↔ supported check_897f0c3823e0_27 x :=
  supported_iff check_897f0c3823e0_27 x
example : tests check_897f0c3823e0_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b10c271d7b12_59 : Rule := ⟨"b10c271d7b12_59", .criminal, "构成犯罪的"⟩
theorem rule_b10c271d7b12_59 (x : Evidence) :
    review check_b10c271d7b12_59 x = .criminal ↔ supported check_b10c271d7b12_59 x :=
  supported_iff check_b10c271d7b12_59 x
example : tests check_b10c271d7b12_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b10c271d7b12_60 : Rule := ⟨"b10c271d7b12_60", .criminal, "构成犯罪的"⟩
theorem rule_b10c271d7b12_60 (x : Evidence) :
    review check_b10c271d7b12_60 x = .criminal ↔ supported check_b10c271d7b12_60 x :=
  supported_iff check_b10c271d7b12_60 x
example : tests check_b10c271d7b12_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b10c271d7b12_61 : Rule := ⟨"b10c271d7b12_61", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_b10c271d7b12_61 (x : Evidence) :
    review check_b10c271d7b12_61 x = .follow ↔ supported check_b10c271d7b12_61 x :=
  supported_iff check_b10c271d7b12_61 x
example : tests check_b10c271d7b12_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c1199979800_39 : Rule := ⟨"7c1199979800_39", .criminal, "构成犯罪的"⟩
theorem rule_7c1199979800_39 (x : Evidence) :
    review check_7c1199979800_39 x = .criminal ↔ supported check_7c1199979800_39 x :=
  supported_iff check_7c1199979800_39 x
example : tests check_7c1199979800_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7c1199979800_40 : Rule := ⟨"7c1199979800_40", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_7c1199979800_40 (x : Evidence) :
    review check_7c1199979800_40 x = .follow ↔ supported check_7c1199979800_40 x :=
  supported_iff check_7c1199979800_40 x
example : tests check_7c1199979800_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_669c880f94e6_34 : Rule := ⟨"669c880f94e6_34", .criminal, "构成犯罪的"⟩
theorem rule_669c880f94e6_34 (x : Evidence) :
    review check_669c880f94e6_34 x = .criminal ↔ supported check_669c880f94e6_34 x :=
  supported_iff check_669c880f94e6_34 x
example : tests check_669c880f94e6_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da13e6aa35ea_30 : Rule := ⟨"da13e6aa35ea_30", .criminal, "构成犯罪的"⟩
theorem rule_da13e6aa35ea_30 (x : Evidence) :
    review check_da13e6aa35ea_30 x = .criminal ↔ supported check_da13e6aa35ea_30 x :=
  supported_iff check_da13e6aa35ea_30 x
example : tests check_da13e6aa35ea_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_da13e6aa35ea_31 : Rule := ⟨"da13e6aa35ea_31", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_da13e6aa35ea_31 (x : Evidence) :
    review check_da13e6aa35ea_31 x = .follow ↔ supported check_da13e6aa35ea_31 x :=
  supported_iff check_da13e6aa35ea_31 x
example : tests check_da13e6aa35ea_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1ab598c05ba_12 : Rule := ⟨"d1ab598c05ba_12", .criminal, "构成犯罪的"⟩
theorem rule_d1ab598c05ba_12 (x : Evidence) :
    review check_d1ab598c05ba_12 x = .criminal ↔ supported check_d1ab598c05ba_12 x :=
  supported_iff check_d1ab598c05ba_12 x
example : tests check_d1ab598c05ba_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d1ab598c05ba_13 : Rule := ⟨"d1ab598c05ba_13", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d1ab598c05ba_13 (x : Evidence) :
    review check_d1ab598c05ba_13 x = .follow ↔ supported check_d1ab598c05ba_13 x :=
  supported_iff check_d1ab598c05ba_13 x
example : tests check_d1ab598c05ba_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85561b286fe0_38 : Rule := ⟨"85561b286fe0_38", .criminal, "构成犯罪的"⟩
theorem rule_85561b286fe0_38 (x : Evidence) :
    review check_85561b286fe0_38 x = .criminal ↔ supported check_85561b286fe0_38 x :=
  supported_iff check_85561b286fe0_38 x
example : tests check_85561b286fe0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_85561b286fe0_39 : Rule := ⟨"85561b286fe0_39", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_85561b286fe0_39 (x : Evidence) :
    review check_85561b286fe0_39 x = .follow ↔ supported check_85561b286fe0_39 x :=
  supported_iff check_85561b286fe0_39 x
example : tests check_85561b286fe0_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d63706766b0d_25 : Rule := ⟨"d63706766b0d_25", .criminal, "构成犯罪的"⟩
theorem rule_d63706766b0d_25 (x : Evidence) :
    review check_d63706766b0d_25 x = .criminal ↔ supported check_d63706766b0d_25 x :=
  supported_iff check_d63706766b0d_25 x
example : tests check_d63706766b0d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d63706766b0d_26 : Rule := ⟨"d63706766b0d_26", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d63706766b0d_26 (x : Evidence) :
    review check_d63706766b0d_26 x = .follow ↔ supported check_d63706766b0d_26 x :=
  supported_iff check_d63706766b0d_26 x
example : tests check_d63706766b0d_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0db1a9cfba58_34 : Rule := ⟨"0db1a9cfba58_34", .criminal, "构成犯罪的"⟩
theorem rule_0db1a9cfba58_34 (x : Evidence) :
    review check_0db1a9cfba58_34 x = .criminal ↔ supported check_0db1a9cfba58_34 x :=
  supported_iff check_0db1a9cfba58_34 x
example : tests check_0db1a9cfba58_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0db1a9cfba58_35 : Rule := ⟨"0db1a9cfba58_35", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_0db1a9cfba58_35 (x : Evidence) :
    review check_0db1a9cfba58_35 x = .follow ↔ supported check_0db1a9cfba58_35 x :=
  supported_iff check_0db1a9cfba58_35 x
example : tests check_0db1a9cfba58_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dca7a61bd553_39 : Rule := ⟨"dca7a61bd553_39", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_dca7a61bd553_39 (x : Evidence) :
    review check_dca7a61bd553_39 x = .follow ↔ supported check_dca7a61bd553_39 x :=
  supported_iff check_dca7a61bd553_39 x
example : tests check_dca7a61bd553_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f0334e0b49b_19 : Rule := ⟨"3f0334e0b49b_19", .criminal, "构成犯罪的"⟩
theorem rule_3f0334e0b49b_19 (x : Evidence) :
    review check_3f0334e0b49b_19 x = .criminal ↔ supported check_3f0334e0b49b_19 x :=
  supported_iff check_3f0334e0b49b_19 x
example : tests check_3f0334e0b49b_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3f0334e0b49b_20 : Rule := ⟨"3f0334e0b49b_20", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_3f0334e0b49b_20 (x : Evidence) :
    review check_3f0334e0b49b_20 x = .follow ↔ supported check_3f0334e0b49b_20 x :=
  supported_iff check_3f0334e0b49b_20 x
example : tests check_3f0334e0b49b_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4a578a5cf8b0_40 : Rule := ⟨"4a578a5cf8b0_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4a578a5cf8b0_40 (x : Evidence) :
    review check_4a578a5cf8b0_40 x = .follow ↔ supported check_4a578a5cf8b0_40 x :=
  supported_iff check_4a578a5cf8b0_40 x
example : tests check_4a578a5cf8b0_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba19949f90c4_19 : Rule := ⟨"ba19949f90c4_19", .criminal, "构成犯罪的"⟩
theorem rule_ba19949f90c4_19 (x : Evidence) :
    review check_ba19949f90c4_19 x = .criminal ↔ supported check_ba19949f90c4_19 x :=
  supported_iff check_ba19949f90c4_19 x
example : tests check_ba19949f90c4_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76d96d07e4de_22 : Rule := ⟨"76d96d07e4de_22", .criminal, "构成犯罪的"⟩
theorem rule_76d96d07e4de_22 (x : Evidence) :
    review check_76d96d07e4de_22 x = .criminal ↔ supported check_76d96d07e4de_22 x :=
  supported_iff check_76d96d07e4de_22 x
example : tests check_76d96d07e4de_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_76d96d07e4de_23 : Rule := ⟨"76d96d07e4de_23", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_76d96d07e4de_23 (x : Evidence) :
    review check_76d96d07e4de_23 x = .follow ↔ supported check_76d96d07e4de_23 x :=
  supported_iff check_76d96d07e4de_23 x
example : tests check_76d96d07e4de_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eef22d6a95b2_17 : Rule := ⟨"eef22d6a95b2_17", .criminal, "构成犯罪的"⟩
theorem rule_eef22d6a95b2_17 (x : Evidence) :
    review check_eef22d6a95b2_17 x = .criminal ↔ supported check_eef22d6a95b2_17 x :=
  supported_iff check_eef22d6a95b2_17 x
example : tests check_eef22d6a95b2_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_eef22d6a95b2_18 : Rule := ⟨"eef22d6a95b2_18", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_eef22d6a95b2_18 (x : Evidence) :
    review check_eef22d6a95b2_18 x = .follow ↔ supported check_eef22d6a95b2_18 x :=
  supported_iff check_eef22d6a95b2_18 x
example : tests check_eef22d6a95b2_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
