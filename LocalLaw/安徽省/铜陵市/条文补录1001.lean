import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_4863eca0bb04_34 : Rule := ⟨"4863eca0bb04_34", .criminal, "构成犯罪的"⟩
theorem rule_4863eca0bb04_34 (x : Evidence) :
    review check_4863eca0bb04_34 x = .criminal ↔ supported check_4863eca0bb04_34 x :=
  supported_iff check_4863eca0bb04_34 x
example : tests check_4863eca0bb04_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_50f446337642_37 : Rule := ⟨"50f446337642_37", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_50f446337642_37 (x : Evidence) :
    review check_50f446337642_37 x = .follow ↔ supported check_50f446337642_37 x :=
  supported_iff check_50f446337642_37 x
example : tests check_50f446337642_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aac4e6e41bc1_24 : Rule := ⟨"aac4e6e41bc1_24", .criminal, "构成犯罪的"⟩
theorem rule_aac4e6e41bc1_24 (x : Evidence) :
    review check_aac4e6e41bc1_24 x = .criminal ↔ supported check_aac4e6e41bc1_24 x :=
  supported_iff check_aac4e6e41bc1_24 x
example : tests check_aac4e6e41bc1_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ab94f3eed60_27 : Rule := ⟨"0ab94f3eed60_27", .criminal, "构成犯罪的"⟩
theorem rule_0ab94f3eed60_27 (x : Evidence) :
    review check_0ab94f3eed60_27 x = .criminal ↔ supported check_0ab94f3eed60_27 x :=
  supported_iff check_0ab94f3eed60_27 x
example : tests check_0ab94f3eed60_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_0ab94f3eed60_28 : Rule := ⟨"0ab94f3eed60_28", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_0ab94f3eed60_28 (x : Evidence) :
    review check_0ab94f3eed60_28 x = .follow ↔ supported check_0ab94f3eed60_28 x :=
  supported_iff check_0ab94f3eed60_28 x
example : tests check_0ab94f3eed60_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6215f8bd69db_35 : Rule := ⟨"6215f8bd69db_35", .criminal, "构成犯罪的"⟩
theorem rule_6215f8bd69db_35 (x : Evidence) :
    review check_6215f8bd69db_35 x = .criminal ↔ supported check_6215f8bd69db_35 x :=
  supported_iff check_6215f8bd69db_35 x
example : tests check_6215f8bd69db_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第三十六条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_94eb813a40e6_36 : Rule := ⟨"94eb813a40e6_36", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_94eb813a40e6_36 (x : Evidence) :
    review check_94eb813a40e6_36 x = .follow ↔ supported check_94eb813a40e6_36 x :=
  supported_iff check_94eb813a40e6_36 x
example : tests check_94eb813a40e6_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96e99a09e514_37 : Rule := ⟨"96e99a09e514_37", .criminal, "构成犯罪的"⟩
theorem rule_96e99a09e514_37 (x : Evidence) :
    review check_96e99a09e514_37 x = .criminal ↔ supported check_96e99a09e514_37 x :=
  supported_iff check_96e99a09e514_37 x
example : tests check_96e99a09e514_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_96e99a09e514_39 : Rule := ⟨"96e99a09e514_39", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_96e99a09e514_39 (x : Evidence) :
    review check_96e99a09e514_39 x = .follow ↔ supported check_96e99a09e514_39 x :=
  supported_iff check_96e99a09e514_39 x
example : tests check_96e99a09e514_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39a349172ede_27 : Rule := ⟨"39a349172ede_27", .criminal, "构成犯罪的"⟩
theorem rule_39a349172ede_27 (x : Evidence) :
    review check_39a349172ede_27 x = .criminal ↔ supported check_39a349172ede_27 x :=
  supported_iff check_39a349172ede_27 x
example : tests check_39a349172ede_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_39a349172ede_28 : Rule := ⟨"39a349172ede_28", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_39a349172ede_28 (x : Evidence) :
    review check_39a349172ede_28 x = .follow ↔ supported check_39a349172ede_28 x :=
  supported_iff check_39a349172ede_28 x
example : tests check_39a349172ede_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9ed3b481b33_27 : Rule := ⟨"d9ed3b481b33_27", .criminal, "构成犯罪的"⟩
theorem rule_d9ed3b481b33_27 (x : Evidence) :
    review check_d9ed3b481b33_27 x = .criminal ↔ supported check_d9ed3b481b33_27 x :=
  supported_iff check_d9ed3b481b33_27 x
example : tests check_d9ed3b481b33_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d9ed3b481b33_28 : Rule := ⟨"d9ed3b481b33_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d9ed3b481b33_28 (x : Evidence) :
    review check_d9ed3b481b33_28 x = .follow ↔ supported check_d9ed3b481b33_28 x :=
  supported_iff check_d9ed3b481b33_28 x
example : tests check_d9ed3b481b33_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_474061609a1e_21 : Rule := ⟨"474061609a1e_21", .criminal, "构成犯罪的"⟩
theorem rule_474061609a1e_21 (x : Evidence) :
    review check_474061609a1e_21 x = .criminal ↔ supported check_474061609a1e_21 x :=
  supported_iff check_474061609a1e_21 x
example : tests check_474061609a1e_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_474061609a1e_22 : Rule := ⟨"474061609a1e_22", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_474061609a1e_22 (x : Evidence) :
    review check_474061609a1e_22 x = .follow ↔ supported check_474061609a1e_22 x :=
  supported_iff check_474061609a1e_22 x
example : tests check_474061609a1e_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_0a50ec50996c_20 : Rule := ⟨"0a50ec50996c_20", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_0a50ec50996c_20 (x : Evidence) :
    review check_0a50ec50996c_20 x = .follow ↔ supported check_0a50ec50996c_20 x :=
  supported_iff check_0a50ec50996c_20 x
example : tests check_0a50ec50996c_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
