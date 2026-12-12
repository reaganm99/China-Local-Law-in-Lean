import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_190ef75e96d2_35 : Rule := ⟨"190ef75e96d2_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_190ef75e96d2_35 (x : Evidence) :
    review check_190ef75e96d2_35 x = .follow ↔ supported check_190ef75e96d2_35 x :=
  supported_iff check_190ef75e96d2_35 x
example : tests check_190ef75e96d2_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2f170ec8502_15 : Rule := ⟨"e2f170ec8502_15", .criminal, "构成犯罪的"⟩
theorem rule_e2f170ec8502_15 (x : Evidence) :
    review check_e2f170ec8502_15 x = .criminal ↔ supported check_e2f170ec8502_15 x :=
  supported_iff check_e2f170ec8502_15 x
example : tests check_e2f170ec8502_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_17ce3eecf48b_44 : Rule := ⟨"17ce3eecf48b_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_17ce3eecf48b_44 (x : Evidence) :
    review check_17ce3eecf48b_44 x = .follow ↔ supported check_17ce3eecf48b_44 x :=
  supported_iff check_17ce3eecf48b_44 x
example : tests check_17ce3eecf48b_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17ce3eecf48b_45 : Rule := ⟨"17ce3eecf48b_45", .criminal, "构成犯罪的"⟩
theorem rule_17ce3eecf48b_45 (x : Evidence) :
    review check_17ce3eecf48b_45 x = .criminal ↔ supported check_17ce3eecf48b_45 x :=
  supported_iff check_17ce3eecf48b_45 x
example : tests check_17ce3eecf48b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_076b07001083_30 : Rule := ⟨"076b07001083_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_076b07001083_30 (x : Evidence) :
    review check_076b07001083_30 x = .follow ↔ supported check_076b07001083_30 x :=
  supported_iff check_076b07001083_30 x
example : tests check_076b07001083_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_076b07001083_35 : Rule := ⟨"076b07001083_35", .criminal, "构成犯罪的"⟩
theorem rule_076b07001083_35 (x : Evidence) :
    review check_076b07001083_35 x = .criminal ↔ supported check_076b07001083_35 x :=
  supported_iff check_076b07001083_35 x
example : tests check_076b07001083_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3e99cd823179_35 : Rule := ⟨"3e99cd823179_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3e99cd823179_35 (x : Evidence) :
    review check_3e99cd823179_35 x = .follow ↔ supported check_3e99cd823179_35 x :=
  supported_iff check_3e99cd823179_35 x
example : tests check_3e99cd823179_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_3e99cd823179_47 : Rule := ⟨"3e99cd823179_47", .criminal, "构成犯罪的"⟩
theorem rule_3e99cd823179_47 (x : Evidence) :
    review check_3e99cd823179_47 x = .criminal ↔ supported check_3e99cd823179_47 x :=
  supported_iff check_3e99cd823179_47 x
example : tests check_3e99cd823179_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e99cd823179_48 : Rule := ⟨"3e99cd823179_48", .criminal, "构成犯罪的"⟩
theorem rule_3e99cd823179_48 (x : Evidence) :
    review check_3e99cd823179_48 x = .criminal ↔ supported check_3e99cd823179_48 x :=
  supported_iff check_3e99cd823179_48 x
example : tests check_3e99cd823179_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c1549533e0f_45 : Rule := ⟨"3c1549533e0f_45", .criminal, "构成犯罪的"⟩
theorem rule_3c1549533e0f_45 (x : Evidence) :
    review check_3c1549533e0f_45 x = .criminal ↔ supported check_3c1549533e0f_45 x :=
  supported_iff check_3c1549533e0f_45 x
example : tests check_3c1549533e0f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8770546c87ce_22 : Rule := ⟨"8770546c87ce_22", .criminal, "构成犯罪的"⟩
theorem rule_8770546c87ce_22 (x : Evidence) :
    review check_8770546c87ce_22 x = .criminal ↔ supported check_8770546c87ce_22 x :=
  supported_iff check_8770546c87ce_22 x
example : tests check_8770546c87ce_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第二十三条（节选）　违反本规定规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8770546c87ce_23 : Rule := ⟨"8770546c87ce_23", .regulations, "违反本规定规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_8770546c87ce_23 (x : Evidence) :
    review check_8770546c87ce_23 x = .follow ↔ supported check_8770546c87ce_23 x :=
  supported_iff check_8770546c87ce_23 x
example : tests check_8770546c87ce_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_70fb1203820c_38 : Rule := ⟨"70fb1203820c_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_70fb1203820c_38 (x : Evidence) :
    review check_70fb1203820c_38 x = .follow ↔ supported check_70fb1203820c_38 x :=
  supported_iff check_70fb1203820c_38 x
example : tests check_70fb1203820c_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70fb1203820c_40 : Rule := ⟨"70fb1203820c_40", .criminal, "构成犯罪的"⟩
theorem rule_70fb1203820c_40 (x : Evidence) :
    review check_70fb1203820c_40 x = .criminal ↔ supported check_70fb1203820c_40 x :=
  supported_iff check_70fb1203820c_40 x
example : tests check_70fb1203820c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f3d0a0a6e65_42 : Rule := ⟨"8f3d0a0a6e65_42", .criminal, "构成犯罪的"⟩
theorem rule_8f3d0a0a6e65_42 (x : Evidence) :
    review check_8f3d0a0a6e65_42 x = .criminal ↔ supported check_8f3d0a0a6e65_42 x :=
  supported_iff check_8f3d0a0a6e65_42 x
example : tests check_8f3d0a0a6e65_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c1b4f83ac9bc_26 : Rule := ⟨"c1b4f83ac9bc_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c1b4f83ac9bc_26 (x : Evidence) :
    review check_c1b4f83ac9bc_26 x = .follow ↔ supported check_c1b4f83ac9bc_26 x :=
  supported_iff check_c1b4f83ac9bc_26 x
example : tests check_c1b4f83ac9bc_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_16e515d3cf45_30 : Rule := ⟨"16e515d3cf45_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_16e515d3cf45_30 (x : Evidence) :
    review check_16e515d3cf45_30 x = .follow ↔ supported check_16e515d3cf45_30 x :=
  supported_iff check_16e515d3cf45_30 x
example : tests check_16e515d3cf45_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16e515d3cf45_31 : Rule := ⟨"16e515d3cf45_31", .criminal, "构成犯罪的"⟩
theorem rule_16e515d3cf45_31 (x : Evidence) :
    review check_16e515d3cf45_31 x = .criminal ↔ supported check_16e515d3cf45_31 x :=
  supported_iff check_16e515d3cf45_31 x
example : tests check_16e515d3cf45_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3ecf2e2ebba4_31 : Rule := ⟨"3ecf2e2ebba4_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3ecf2e2ebba4_31 (x : Evidence) :
    review check_3ecf2e2ebba4_31 x = .follow ↔ supported check_3ecf2e2ebba4_31 x :=
  supported_iff check_3ecf2e2ebba4_31 x
example : tests check_3ecf2e2ebba4_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ecf2e2ebba4_34 : Rule := ⟨"3ecf2e2ebba4_34", .criminal, "构成犯罪的"⟩
theorem rule_3ecf2e2ebba4_34 (x : Evidence) :
    review check_3ecf2e2ebba4_34 x = .criminal ↔ supported check_3ecf2e2ebba4_34 x :=
  supported_iff check_3ecf2e2ebba4_34 x
example : tests check_3ecf2e2ebba4_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21708708c562_39 : Rule := ⟨"21708708c562_39", .criminal, "构成犯罪的"⟩
theorem rule_21708708c562_39 (x : Evidence) :
    review check_21708708c562_39 x = .criminal ↔ supported check_21708708c562_39 x :=
  supported_iff check_21708708c562_39 x
example : tests check_21708708c562_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_041fa2996583_36 : Rule := ⟨"041fa2996583_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_041fa2996583_36 (x : Evidence) :
    review check_041fa2996583_36 x = .follow ↔ supported check_041fa2996583_36 x :=
  supported_iff check_041fa2996583_36 x
example : tests check_041fa2996583_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
