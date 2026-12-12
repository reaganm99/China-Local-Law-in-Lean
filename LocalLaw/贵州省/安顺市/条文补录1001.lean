import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_561d2a8daa56_42 : Rule := ⟨"561d2a8daa56_42", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_561d2a8daa56_42 (x : Evidence) :
    review check_561d2a8daa56_42 x = .follow ↔ supported check_561d2a8daa56_42 x :=
  supported_iff check_561d2a8daa56_42 x
example : tests check_561d2a8daa56_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_6a007f76af87_34 : Rule := ⟨"6a007f76af87_34", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_6a007f76af87_34 (x : Evidence) :
    review check_6a007f76af87_34 x = .follow ↔ supported check_6a007f76af87_34 x :=
  supported_iff check_6a007f76af87_34 x
example : tests check_6a007f76af87_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_f5f96acfdd47_48 : Rule := ⟨"f5f96acfdd47_48", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_f5f96acfdd47_48 (x : Evidence) :
    review check_f5f96acfdd47_48 x = .follow ↔ supported check_f5f96acfdd47_48 x :=
  supported_iff check_f5f96acfdd47_48 x
example : tests check_f5f96acfdd47_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_edc6d03ca419_40 : Rule := ⟨"edc6d03ca419_40", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_edc6d03ca419_40 (x : Evidence) :
    review check_edc6d03ca419_40 x = .follow ↔ supported check_edc6d03ca419_40 x :=
  supported_iff check_edc6d03ca419_40 x
example : tests check_edc6d03ca419_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8aa33b648334_28 : Rule := ⟨"8aa33b648334_28", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8aa33b648334_28 (x : Evidence) :
    review check_8aa33b648334_28 x = .follow ↔ supported check_8aa33b648334_28 x :=
  supported_iff check_8aa33b648334_28 x
example : tests check_8aa33b648334_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e20c5a812fd7_42 : Rule := ⟨"e20c5a812fd7_42", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e20c5a812fd7_42 (x : Evidence) :
    review check_e20c5a812fd7_42 x = .follow ↔ supported check_e20c5a812fd7_42 x :=
  supported_iff check_e20c5a812fd7_42 x
example : tests check_e20c5a812fd7_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_71817b51683f_34 : Rule := ⟨"71817b51683f_34", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_71817b51683f_34 (x : Evidence) :
    review check_71817b51683f_34 x = .follow ↔ supported check_71817b51683f_34 x :=
  supported_iff check_71817b51683f_34 x
example : tests check_71817b51683f_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5948e66cd92b_30 : Rule := ⟨"5948e66cd92b_30", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5948e66cd92b_30 (x : Evidence) :
    review check_5948e66cd92b_30 x = .follow ↔ supported check_5948e66cd92b_30 x :=
  supported_iff check_5948e66cd92b_30 x
example : tests check_5948e66cd92b_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
