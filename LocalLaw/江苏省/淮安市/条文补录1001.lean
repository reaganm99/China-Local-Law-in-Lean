import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第二十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_97295f9ae7d5_23 : Rule := ⟨"97295f9ae7d5_23", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_97295f9ae7d5_23 (x : Evidence) :
    review check_97295f9ae7d5_23 x = .follow ↔ supported check_97295f9ae7d5_23 x :=
  supported_iff check_97295f9ae7d5_23 x
example : tests check_97295f9ae7d5_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97295f9ae7d5_24 : Rule := ⟨"97295f9ae7d5_24", .criminal, "构成犯罪的"⟩
theorem rule_97295f9ae7d5_24 (x : Evidence) :
    review check_97295f9ae7d5_24 x = .criminal ↔ supported check_97295f9ae7d5_24 x :=
  supported_iff check_97295f9ae7d5_24 x
example : tests check_97295f9ae7d5_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cea68238e033_31 : Rule := ⟨"cea68238e033_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cea68238e033_31 (x : Evidence) :
    review check_cea68238e033_31 x = .follow ↔ supported check_cea68238e033_31 x :=
  supported_iff check_cea68238e033_31 x
example : tests check_cea68238e033_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cea68238e033_33 : Rule := ⟨"cea68238e033_33", .criminal, "构成犯罪的"⟩
theorem rule_cea68238e033_33 (x : Evidence) :
    review check_cea68238e033_33 x = .criminal ↔ supported check_cea68238e033_33 x :=
  supported_iff check_cea68238e033_33 x
example : tests check_cea68238e033_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第八十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_103ab5ba880e_89 : Rule := ⟨"103ab5ba880e_89", .criminal, "构成犯罪的"⟩
theorem rule_103ab5ba880e_89 (x : Evidence) :
    review check_103ab5ba880e_89 x = .criminal ↔ supported check_103ab5ba880e_89 x :=
  supported_iff check_103ab5ba880e_89 x
example : tests check_103ab5ba880e_89 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第九十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_103ab5ba880e_90 : Rule := ⟨"103ab5ba880e_90", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_103ab5ba880e_90 (x : Evidence) :
    review check_103ab5ba880e_90 x = .follow ↔ supported check_103ab5ba880e_90 x :=
  supported_iff check_103ab5ba880e_90 x
example : tests check_103ab5ba880e_90 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ff2e9311b668_34 : Rule := ⟨"ff2e9311b668_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ff2e9311b668_34 (x : Evidence) :
    review check_ff2e9311b668_34 x = .follow ↔ supported check_ff2e9311b668_34 x :=
  supported_iff check_ff2e9311b668_34 x
example : tests check_ff2e9311b668_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff2e9311b668_43 : Rule := ⟨"ff2e9311b668_43", .criminal, "构成犯罪的"⟩
theorem rule_ff2e9311b668_43 (x : Evidence) :
    review check_ff2e9311b668_43 x = .criminal ↔ supported check_ff2e9311b668_43 x :=
  supported_iff check_ff2e9311b668_43 x
example : tests check_ff2e9311b668_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abb0fd635a27_38 : Rule := ⟨"abb0fd635a27_38", .criminal, "构成犯罪的"⟩
theorem rule_abb0fd635a27_38 (x : Evidence) :
    review check_abb0fd635a27_38 x = .criminal ↔ supported check_abb0fd635a27_38 x :=
  supported_iff check_abb0fd635a27_38 x
example : tests check_abb0fd635a27_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_325438a1a8eb_31 : Rule := ⟨"325438a1a8eb_31", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_325438a1a8eb_31 (x : Evidence) :
    review check_325438a1a8eb_31 x = .follow ↔ supported check_325438a1a8eb_31 x :=
  supported_iff check_325438a1a8eb_31 x
example : tests check_325438a1a8eb_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_325438a1a8eb_38 : Rule := ⟨"325438a1a8eb_38", .criminal, "构成犯罪的"⟩
theorem rule_325438a1a8eb_38 (x : Evidence) :
    review check_325438a1a8eb_38 x = .criminal ↔ supported check_325438a1a8eb_38 x :=
  supported_iff check_325438a1a8eb_38 x
example : tests check_325438a1a8eb_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be9b66173cfc_24 : Rule := ⟨"be9b66173cfc_24", .criminal, "构成犯罪的"⟩
theorem rule_be9b66173cfc_24 (x : Evidence) :
    review check_be9b66173cfc_24 x = .criminal ↔ supported check_be9b66173cfc_24 x :=
  supported_iff check_be9b66173cfc_24 x
example : tests check_be9b66173cfc_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第二十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_be9b66173cfc_25 : Rule := ⟨"be9b66173cfc_25", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_be9b66173cfc_25 (x : Evidence) :
    review check_be9b66173cfc_25 x = .follow ↔ supported check_be9b66173cfc_25 x :=
  supported_iff check_be9b66173cfc_25 x
example : tests check_be9b66173cfc_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第七条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_979ba8366144_7 : Rule := ⟨"979ba8366144_7", .statutes, "法律另有规定的"⟩
theorem rule_979ba8366144_7 (x : Evidence) :
    review check_979ba8366144_7 x = .follow ↔ supported check_979ba8366144_7 x :=
  supported_iff check_979ba8366144_7 x
example : tests check_979ba8366144_7 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_886a0c835495_36 : Rule := ⟨"886a0c835495_36", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_886a0c835495_36 (x : Evidence) :
    review check_886a0c835495_36 x = .follow ↔ supported check_886a0c835495_36 x :=
  supported_iff check_886a0c835495_36 x
example : tests check_886a0c835495_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_886a0c835495_39 : Rule := ⟨"886a0c835495_39", .criminal, "构成犯罪的"⟩
theorem rule_886a0c835495_39 (x : Evidence) :
    review check_886a0c835495_39 x = .criminal ↔ supported check_886a0c835495_39 x :=
  supported_iff check_886a0c835495_39 x
example : tests check_886a0c835495_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82a6b1e7246f_37 : Rule := ⟨"82a6b1e7246f_37", .criminal, "构成犯罪的"⟩
theorem rule_82a6b1e7246f_37 (x : Evidence) :
    review check_82a6b1e7246f_37 x = .criminal ↔ supported check_82a6b1e7246f_37 x :=
  supported_iff check_82a6b1e7246f_37 x
example : tests check_82a6b1e7246f_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十八条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_82a6b1e7246f_38 : Rule := ⟨"82a6b1e7246f_38", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_82a6b1e7246f_38 (x : Evidence) :
    review check_82a6b1e7246f_38 x = .follow ↔ supported check_82a6b1e7246f_38 x :=
  supported_iff check_82a6b1e7246f_38 x
example : tests check_82a6b1e7246f_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_519bd1f33e7f_45 : Rule := ⟨"519bd1f33e7f_45", .criminal, "构成犯罪的"⟩
theorem rule_519bd1f33e7f_45 (x : Evidence) :
    review check_519bd1f33e7f_45 x = .criminal ↔ supported check_519bd1f33e7f_45 x :=
  supported_iff check_519bd1f33e7f_45 x
example : tests check_519bd1f33e7f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d9eb4f7537e_36 : Rule := ⟨"6d9eb4f7537e_36", .criminal, "构成犯罪的"⟩
theorem rule_6d9eb4f7537e_36 (x : Evidence) :
    review check_6d9eb4f7537e_36 x = .criminal ↔ supported check_6d9eb4f7537e_36 x :=
  supported_iff check_6d9eb4f7537e_36 x
example : tests check_6d9eb4f7537e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6d9eb4f7537e_37 : Rule := ⟨"6d9eb4f7537e_37", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6d9eb4f7537e_37 (x : Evidence) :
    review check_6d9eb4f7537e_37 x = .follow ↔ supported check_6d9eb4f7537e_37 x :=
  supported_iff check_6d9eb4f7537e_37 x
example : tests check_6d9eb4f7537e_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3abed9de5f4e_51 : Rule := ⟨"3abed9de5f4e_51", .criminal, "构成犯罪的"⟩
theorem rule_3abed9de5f4e_51 (x : Evidence) :
    review check_3abed9de5f4e_51 x = .criminal ↔ supported check_3abed9de5f4e_51 x :=
  supported_iff check_3abed9de5f4e_51 x
example : tests check_3abed9de5f4e_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3abed9de5f4e_52 : Rule := ⟨"3abed9de5f4e_52", .criminal, "构成犯罪的"⟩
theorem rule_3abed9de5f4e_52 (x : Evidence) :
    review check_3abed9de5f4e_52 x = .criminal ↔ supported check_3abed9de5f4e_52 x :=
  supported_iff check_3abed9de5f4e_52 x
example : tests check_3abed9de5f4e_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第二十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_34dc7f8cd778_29 : Rule := ⟨"34dc7f8cd778_29", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_34dc7f8cd778_29 (x : Evidence) :
    review check_34dc7f8cd778_29 x = .follow ↔ supported check_34dc7f8cd778_29 x :=
  supported_iff check_34dc7f8cd778_29 x
example : tests check_34dc7f8cd778_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34dc7f8cd778_32 : Rule := ⟨"34dc7f8cd778_32", .criminal, "构成犯罪的"⟩
theorem rule_34dc7f8cd778_32 (x : Evidence) :
    review check_34dc7f8cd778_32 x = .criminal ↔ supported check_34dc7f8cd778_32 x :=
  supported_iff check_34dc7f8cd778_32 x
example : tests check_34dc7f8cd778_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cf3cf18efbb_51 : Rule := ⟨"0cf3cf18efbb_51", .criminal, "构成犯罪的"⟩
theorem rule_0cf3cf18efbb_51 (x : Evidence) :
    review check_0cf3cf18efbb_51 x = .criminal ↔ supported check_0cf3cf18efbb_51 x :=
  supported_iff check_0cf3cf18efbb_51 x
example : tests check_0cf3cf18efbb_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fdb08eda5ed_27 : Rule := ⟨"9fdb08eda5ed_27", .criminal, "构成犯罪的"⟩
theorem rule_9fdb08eda5ed_27 (x : Evidence) :
    review check_9fdb08eda5ed_27 x = .criminal ↔ supported check_9fdb08eda5ed_27 x :=
  supported_iff check_9fdb08eda5ed_27 x
example : tests check_9fdb08eda5ed_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bfc91567ae57_33 : Rule := ⟨"bfc91567ae57_33", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_bfc91567ae57_33 (x : Evidence) :
    review check_bfc91567ae57_33 x = .follow ↔ supported check_bfc91567ae57_33 x :=
  supported_iff check_bfc91567ae57_33 x
example : tests check_bfc91567ae57_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_bfc91567ae57_35 : Rule := ⟨"bfc91567ae57_35", .criminal, "构成犯罪的"⟩
theorem rule_bfc91567ae57_35 (x : Evidence) :
    review check_bfc91567ae57_35 x = .criminal ↔ supported check_bfc91567ae57_35 x :=
  supported_iff check_bfc91567ae57_35 x
example : tests check_bfc91567ae57_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第二十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_98ee892d7c26_20 : Rule := ⟨"98ee892d7c26_20", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_98ee892d7c26_20 (x : Evidence) :
    review check_98ee892d7c26_20 x = .follow ↔ supported check_98ee892d7c26_20 x :=
  supported_iff check_98ee892d7c26_20 x
example : tests check_98ee892d7c26_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
