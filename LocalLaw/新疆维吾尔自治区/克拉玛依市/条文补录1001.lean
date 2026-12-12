import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04aa9fbc68e8_30 : Rule := ⟨"04aa9fbc68e8_30", .criminal, "构成犯罪的"⟩
theorem rule_04aa9fbc68e8_30 (x : Evidence) :
    review check_04aa9fbc68e8_30 x = .criminal ↔ supported check_04aa9fbc68e8_30 x :=
  supported_iff check_04aa9fbc68e8_30 x
example : tests check_04aa9fbc68e8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2056ca709d1_19 : Rule := ⟨"a2056ca709d1_19", .criminal, "构成犯罪的"⟩
theorem rule_a2056ca709d1_19 (x : Evidence) :
    review check_a2056ca709d1_19 x = .criminal ↔ supported check_a2056ca709d1_19 x :=
  supported_iff check_a2056ca709d1_19 x
example : tests check_a2056ca709d1_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_a2056ca709d1_20 : Rule := ⟨"a2056ca709d1_20", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_a2056ca709d1_20 (x : Evidence) :
    review check_a2056ca709d1_20 x = .follow ↔ supported check_a2056ca709d1_20 x :=
  supported_iff check_a2056ca709d1_20 x
example : tests check_a2056ca709d1_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19c1c03c1a7a_37 : Rule := ⟨"19c1c03c1a7a_37", .criminal, "构成犯罪的"⟩
theorem rule_19c1c03c1a7a_37 (x : Evidence) :
    review check_19c1c03c1a7a_37 x = .criminal ↔ supported check_19c1c03c1a7a_37 x :=
  supported_iff check_19c1c03c1a7a_37 x
example : tests check_19c1c03c1a7a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1ef173631a3d_19 : Rule := ⟨"1ef173631a3d_19", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1ef173631a3d_19 (x : Evidence) :
    review check_1ef173631a3d_19 x = .follow ↔ supported check_1ef173631a3d_19 x :=
  supported_iff check_1ef173631a3d_19 x
example : tests check_1ef173631a3d_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_d722b24661b9_27 : Rule := ⟨"d722b24661b9_27", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_d722b24661b9_27 (x : Evidence) :
    review check_d722b24661b9_27 x = .follow ↔ supported check_d722b24661b9_27 x :=
  supported_iff check_d722b24661b9_27 x
example : tests check_d722b24661b9_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3d6930a6fa9_31 : Rule := ⟨"d3d6930a6fa9_31", .criminal, "构成犯罪的"⟩
theorem rule_d3d6930a6fa9_31 (x : Evidence) :
    review check_d3d6930a6fa9_31 x = .criminal ↔ supported check_d3d6930a6fa9_31 x :=
  supported_iff check_d3d6930a6fa9_31 x
example : tests check_d3d6930a6fa9_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4bd6b296c9f_26 : Rule := ⟨"f4bd6b296c9f_26", .criminal, "构成犯罪的"⟩
theorem rule_f4bd6b296c9f_26 (x : Evidence) :
    review check_f4bd6b296c9f_26 x = .criminal ↔ supported check_f4bd6b296c9f_26 x :=
  supported_iff check_f4bd6b296c9f_26 x
example : tests check_f4bd6b296c9f_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c48229f8231_34 : Rule := ⟨"5c48229f8231_34", .criminal, "构成犯罪的"⟩
theorem rule_5c48229f8231_34 (x : Evidence) :
    review check_5c48229f8231_34 x = .criminal ↔ supported check_5c48229f8231_34 x :=
  supported_iff check_5c48229f8231_34 x
example : tests check_5c48229f8231_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14f25fe57614_31 : Rule := ⟨"14f25fe57614_31", .criminal, "构成犯罪的"⟩
theorem rule_14f25fe57614_31 (x : Evidence) :
    review check_14f25fe57614_31 x = .criminal ↔ supported check_14f25fe57614_31 x :=
  supported_iff check_14f25fe57614_31 x
example : tests check_14f25fe57614_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d8aeb5944ad_37 : Rule := ⟨"7d8aeb5944ad_37", .criminal, "构成犯罪的"⟩
theorem rule_7d8aeb5944ad_37 (x : Evidence) :
    review check_7d8aeb5944ad_37 x = .criminal ↔ supported check_7d8aeb5944ad_37 x :=
  supported_iff check_7d8aeb5944ad_37 x
example : tests check_7d8aeb5944ad_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
