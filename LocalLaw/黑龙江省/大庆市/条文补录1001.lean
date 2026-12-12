import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第二十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_b7eb3b047e78_22 : Rule := ⟨"b7eb3b047e78_22", .regulations, "法律、法规另有规定的"⟩
theorem rule_b7eb3b047e78_22 (x : Evidence) :
    review check_b7eb3b047e78_22 x = .follow ↔ supported check_b7eb3b047e78_22 x :=
  supported_iff check_b7eb3b047e78_22 x
example : tests check_b7eb3b047e78_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_b7eb3b047e78_40 : Rule := ⟨"b7eb3b047e78_40", .regulations, "法律、法规另有规定的"⟩
theorem rule_b7eb3b047e78_40 (x : Evidence) :
    review check_b7eb3b047e78_40 x = .follow ↔ supported check_b7eb3b047e78_40 x :=
  supported_iff check_b7eb3b047e78_40 x
example : tests check_b7eb3b047e78_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ca3aba27e2bb_41 : Rule := ⟨"ca3aba27e2bb_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ca3aba27e2bb_41 (x : Evidence) :
    review check_ca3aba27e2bb_41 x = .follow ↔ supported check_ca3aba27e2bb_41 x :=
  supported_iff check_ca3aba27e2bb_41 x
example : tests check_ca3aba27e2bb_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4df25df5a7c3_31 : Rule := ⟨"4df25df5a7c3_31", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4df25df5a7c3_31 (x : Evidence) :
    review check_4df25df5a7c3_31 x = .follow ↔ supported check_4df25df5a7c3_31 x :=
  supported_iff check_4df25df5a7c3_31 x
example : tests check_4df25df5a7c3_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bf5663d9e07e_32 : Rule := ⟨"bf5663d9e07e_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bf5663d9e07e_32 (x : Evidence) :
    review check_bf5663d9e07e_32 x = .follow ↔ supported check_bf5663d9e07e_32 x :=
  supported_iff check_bf5663d9e07e_32 x
example : tests check_bf5663d9e07e_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbae8a51b995_74 : Rule := ⟨"cbae8a51b995_74", .criminal, "构成犯罪的"⟩
theorem rule_cbae8a51b995_74 (x : Evidence) :
    review check_cbae8a51b995_74 x = .criminal ↔ supported check_cbae8a51b995_74 x :=
  supported_iff check_cbae8a51b995_74 x
example : tests check_cbae8a51b995_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
