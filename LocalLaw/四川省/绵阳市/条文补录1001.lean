import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6b618fdf92f3_50 : Rule := ⟨"6b618fdf92f3_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6b618fdf92f3_50 (x : Evidence) :
    review check_6b618fdf92f3_50 x = .follow ↔ supported check_6b618fdf92f3_50 x :=
  supported_iff check_6b618fdf92f3_50 x
example : tests check_6b618fdf92f3_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b618fdf92f3_52 : Rule := ⟨"6b618fdf92f3_52", .criminal, "构成犯罪的"⟩
theorem rule_6b618fdf92f3_52 (x : Evidence) :
    review check_6b618fdf92f3_52 x = .criminal ↔ supported check_6b618fdf92f3_52 x :=
  supported_iff check_6b618fdf92f3_52 x
example : tests check_6b618fdf92f3_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_08d775fd3901_41 : Rule := ⟨"08d775fd3901_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_08d775fd3901_41 (x : Evidence) :
    review check_08d775fd3901_41 x = .follow ↔ supported check_08d775fd3901_41 x :=
  supported_iff check_08d775fd3901_41 x
example : tests check_08d775fd3901_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c2bddb678f07_30 : Rule := ⟨"c2bddb678f07_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c2bddb678f07_30 (x : Evidence) :
    review check_c2bddb678f07_30 x = .follow ↔ supported check_c2bddb678f07_30 x :=
  supported_iff check_c2bddb678f07_30 x
example : tests check_c2bddb678f07_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2bddb678f07_32 : Rule := ⟨"c2bddb678f07_32", .criminal, "构成犯罪的"⟩
theorem rule_c2bddb678f07_32 (x : Evidence) :
    review check_c2bddb678f07_32 x = .criminal ↔ supported check_c2bddb678f07_32 x :=
  supported_iff check_c2bddb678f07_32 x
example : tests check_c2bddb678f07_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cf3157517ad5_34 : Rule := ⟨"cf3157517ad5_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cf3157517ad5_34 (x : Evidence) :
    review check_cf3157517ad5_34 x = .follow ↔ supported check_cf3157517ad5_34 x :=
  supported_iff check_cf3157517ad5_34 x
example : tests check_cf3157517ad5_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf3157517ad5_38 : Rule := ⟨"cf3157517ad5_38", .criminal, "构成犯罪的"⟩
theorem rule_cf3157517ad5_38 (x : Evidence) :
    review check_cf3157517ad5_38 x = .criminal ↔ supported check_cf3157517ad5_38 x :=
  supported_iff check_cf3157517ad5_38 x
example : tests check_cf3157517ad5_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76429ab315e3_68 : Rule := ⟨"76429ab315e3_68", .criminal, "构成犯罪的"⟩
theorem rule_76429ab315e3_68 (x : Evidence) :
    review check_76429ab315e3_68 x = .criminal ↔ supported check_76429ab315e3_68 x :=
  supported_iff check_76429ab315e3_68 x
example : tests check_76429ab315e3_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b44bda08991f_43 : Rule := ⟨"b44bda08991f_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b44bda08991f_43 (x : Evidence) :
    review check_b44bda08991f_43 x = .follow ↔ supported check_b44bda08991f_43 x :=
  supported_iff check_b44bda08991f_43 x
example : tests check_b44bda08991f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_958467b713fd_47 : Rule := ⟨"958467b713fd_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_958467b713fd_47 (x : Evidence) :
    review check_958467b713fd_47 x = .follow ↔ supported check_958467b713fd_47 x :=
  supported_iff check_958467b713fd_47 x
example : tests check_958467b713fd_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_958467b713fd_50 : Rule := ⟨"958467b713fd_50", .criminal, "构成犯罪的"⟩
theorem rule_958467b713fd_50 (x : Evidence) :
    review check_958467b713fd_50 x = .criminal ↔ supported check_958467b713fd_50 x :=
  supported_iff check_958467b713fd_50 x
example : tests check_958467b713fd_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_660871b695af_31 : Rule := ⟨"660871b695af_31", .criminal, "构成犯罪的"⟩
theorem rule_660871b695af_31 (x : Evidence) :
    review check_660871b695af_31 x = .criminal ↔ supported check_660871b695af_31 x :=
  supported_iff check_660871b695af_31 x
example : tests check_660871b695af_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f64256987074_45 : Rule := ⟨"f64256987074_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f64256987074_45 (x : Evidence) :
    review check_f64256987074_45 x = .follow ↔ supported check_f64256987074_45 x :=
  supported_iff check_f64256987074_45 x
example : tests check_f64256987074_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f64256987074_46 : Rule := ⟨"f64256987074_46", .criminal, "构成犯罪的"⟩
theorem rule_f64256987074_46 (x : Evidence) :
    review check_f64256987074_46 x = .criminal ↔ supported check_f64256987074_46 x :=
  supported_iff check_f64256987074_46 x
example : tests check_f64256987074_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e431ec3760cc_27 : Rule := ⟨"e431ec3760cc_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e431ec3760cc_27 (x : Evidence) :
    review check_e431ec3760cc_27 x = .follow ↔ supported check_e431ec3760cc_27 x :=
  supported_iff check_e431ec3760cc_27 x
example : tests check_e431ec3760cc_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
