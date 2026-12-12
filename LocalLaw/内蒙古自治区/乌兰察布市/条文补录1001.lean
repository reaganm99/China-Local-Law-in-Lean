import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_011a6b502191_19 : Rule := ⟨"011a6b502191_19", .criminal, "构成犯罪的"⟩
theorem rule_011a6b502191_19 (x : Evidence) :
    review check_011a6b502191_19 x = .criminal ↔ supported check_011a6b502191_19 x :=
  supported_iff check_011a6b502191_19 x
example : tests check_011a6b502191_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_233a3a071395_31 : Rule := ⟨"233a3a071395_31", .criminal, "构成犯罪的"⟩
theorem rule_233a3a071395_31 (x : Evidence) :
    review check_233a3a071395_31 x = .criminal ↔ supported check_233a3a071395_31 x :=
  supported_iff check_233a3a071395_31 x
example : tests check_233a3a071395_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2eef9ef52d6b_33 : Rule := ⟨"2eef9ef52d6b_33", .criminal, "构成犯罪的"⟩
theorem rule_2eef9ef52d6b_33 (x : Evidence) :
    review check_2eef9ef52d6b_33 x = .criminal ↔ supported check_2eef9ef52d6b_33 x :=
  supported_iff check_2eef9ef52d6b_33 x
example : tests check_2eef9ef52d6b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2eef9ef52d6b_37 : Rule := ⟨"2eef9ef52d6b_37", .criminal, "构成犯罪的"⟩
theorem rule_2eef9ef52d6b_37 (x : Evidence) :
    review check_2eef9ef52d6b_37 x = .criminal ↔ supported check_2eef9ef52d6b_37 x :=
  supported_iff check_2eef9ef52d6b_37 x
example : tests check_2eef9ef52d6b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdf1d6c99213_26 : Rule := ⟨"bdf1d6c99213_26", .criminal, "构成犯罪的"⟩
theorem rule_bdf1d6c99213_26 (x : Evidence) :
    review check_bdf1d6c99213_26 x = .criminal ↔ supported check_bdf1d6c99213_26 x :=
  supported_iff check_bdf1d6c99213_26 x
example : tests check_bdf1d6c99213_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdf1d6c99213_27 : Rule := ⟨"bdf1d6c99213_27", .criminal, "构成犯罪的"⟩
theorem rule_bdf1d6c99213_27 (x : Evidence) :
    review check_bdf1d6c99213_27 x = .criminal ↔ supported check_bdf1d6c99213_27 x :=
  supported_iff check_bdf1d6c99213_27 x
example : tests check_bdf1d6c99213_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0caaa235db99_34 : Rule := ⟨"0caaa235db99_34", .criminal, "构成犯罪的"⟩
theorem rule_0caaa235db99_34 (x : Evidence) :
    review check_0caaa235db99_34 x = .criminal ↔ supported check_0caaa235db99_34 x :=
  supported_iff check_0caaa235db99_34 x
example : tests check_0caaa235db99_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9905b1f4c055_24 : Rule := ⟨"9905b1f4c055_24", .criminal, "构成犯罪的"⟩
theorem rule_9905b1f4c055_24 (x : Evidence) :
    review check_9905b1f4c055_24 x = .criminal ↔ supported check_9905b1f4c055_24 x :=
  supported_iff check_9905b1f4c055_24 x
example : tests check_9905b1f4c055_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9905b1f4c055_25 : Rule := ⟨"9905b1f4c055_25", .criminal, "构成犯罪的"⟩
theorem rule_9905b1f4c055_25 (x : Evidence) :
    review check_9905b1f4c055_25 x = .criminal ↔ supported check_9905b1f4c055_25 x :=
  supported_iff check_9905b1f4c055_25 x
example : tests check_9905b1f4c055_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9905b1f4c055_26 : Rule := ⟨"9905b1f4c055_26", .criminal, "构成犯罪的"⟩
theorem rule_9905b1f4c055_26 (x : Evidence) :
    review check_9905b1f4c055_26 x = .criminal ↔ supported check_9905b1f4c055_26 x :=
  supported_iff check_9905b1f4c055_26 x
example : tests check_9905b1f4c055_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
