import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_de5ed7ab6582_26 : Rule := ⟨"de5ed7ab6582_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_de5ed7ab6582_26 (x : Evidence) :
    review check_de5ed7ab6582_26 x = .follow ↔ supported check_de5ed7ab6582_26 x :=
  supported_iff check_de5ed7ab6582_26 x
example : tests check_de5ed7ab6582_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9e69ad47517e_23 : Rule := ⟨"9e69ad47517e_23", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_9e69ad47517e_23 (x : Evidence) :
    review check_9e69ad47517e_23 x = .follow ↔ supported check_9e69ad47517e_23 x :=
  supported_iff check_9e69ad47517e_23 x
example : tests check_9e69ad47517e_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c797a636dfcc_22 : Rule := ⟨"c797a636dfcc_22", .criminal, "构成犯罪的"⟩
theorem rule_c797a636dfcc_22 (x : Evidence) :
    review check_c797a636dfcc_22 x = .criminal ↔ supported check_c797a636dfcc_22 x :=
  supported_iff check_c797a636dfcc_22 x
example : tests check_c797a636dfcc_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c797a636dfcc_23 : Rule := ⟨"c797a636dfcc_23", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_c797a636dfcc_23 (x : Evidence) :
    review check_c797a636dfcc_23 x = .follow ↔ supported check_c797a636dfcc_23 x :=
  supported_iff check_c797a636dfcc_23 x
example : tests check_c797a636dfcc_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fc9e81568cf3_37 : Rule := ⟨"fc9e81568cf3_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fc9e81568cf3_37 (x : Evidence) :
    review check_fc9e81568cf3_37 x = .follow ↔ supported check_fc9e81568cf3_37 x :=
  supported_iff check_fc9e81568cf3_37 x
example : tests check_fc9e81568cf3_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第四十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc9e81568cf3_42 : Rule := ⟨"fc9e81568cf3_42", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_fc9e81568cf3_42 (x : Evidence) :
    review check_fc9e81568cf3_42 x = .criminal ↔ supported check_fc9e81568cf3_42 x :=
  supported_iff check_fc9e81568cf3_42 x
example : tests check_fc9e81568cf3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93cc26c20709_27 : Rule := ⟨"93cc26c20709_27", .criminal, "构成犯罪的"⟩
theorem rule_93cc26c20709_27 (x : Evidence) :
    review check_93cc26c20709_27 x = .criminal ↔ supported check_93cc26c20709_27 x :=
  supported_iff check_93cc26c20709_27 x
example : tests check_93cc26c20709_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_93cc26c20709_28 : Rule := ⟨"93cc26c20709_28", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_93cc26c20709_28 (x : Evidence) :
    review check_93cc26c20709_28 x = .follow ↔ supported check_93cc26c20709_28 x :=
  supported_iff check_93cc26c20709_28 x
example : tests check_93cc26c20709_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_010104d99d63_42 : Rule := ⟨"010104d99d63_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_010104d99d63_42 (x : Evidence) :
    review check_010104d99d63_42 x = .follow ↔ supported check_010104d99d63_42 x :=
  supported_iff check_010104d99d63_42 x
example : tests check_010104d99d63_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_010104d99d63_46 : Rule := ⟨"010104d99d63_46", .criminal, "构成犯罪的"⟩
theorem rule_010104d99d63_46 (x : Evidence) :
    review check_010104d99d63_46 x = .criminal ↔ supported check_010104d99d63_46 x :=
  supported_iff check_010104d99d63_46 x
example : tests check_010104d99d63_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f98936faa82b_55 : Rule := ⟨"f98936faa82b_55", .criminal, "构成犯罪的"⟩
theorem rule_f98936faa82b_55 (x : Evidence) :
    review check_f98936faa82b_55 x = .criminal ↔ supported check_f98936faa82b_55 x :=
  supported_iff check_f98936faa82b_55 x
example : tests check_f98936faa82b_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_64d87ce544c6_38 : Rule := ⟨"64d87ce544c6_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_64d87ce544c6_38 (x : Evidence) :
    review check_64d87ce544c6_38 x = .follow ↔ supported check_64d87ce544c6_38 x :=
  supported_iff check_64d87ce544c6_38 x
example : tests check_64d87ce544c6_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_64d87ce544c6_39 : Rule := ⟨"64d87ce544c6_39", .regulations, "法律、法规另有规定的"⟩
theorem rule_64d87ce544c6_39 (x : Evidence) :
    review check_64d87ce544c6_39 x = .follow ↔ supported check_64d87ce544c6_39 x :=
  supported_iff check_64d87ce544c6_39 x
example : tests check_64d87ce544c6_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64d87ce544c6_45 : Rule := ⟨"64d87ce544c6_45", .criminal, "构成犯罪的"⟩
theorem rule_64d87ce544c6_45 (x : Evidence) :
    review check_64d87ce544c6_45 x = .criminal ↔ supported check_64d87ce544c6_45 x :=
  supported_iff check_64d87ce544c6_45 x
example : tests check_64d87ce544c6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9665922ead78_29 : Rule := ⟨"9665922ead78_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9665922ead78_29 (x : Evidence) :
    review check_9665922ead78_29 x = .follow ↔ supported check_9665922ead78_29 x :=
  supported_iff check_9665922ead78_29 x
example : tests check_9665922ead78_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9665922ead78_33 : Rule := ⟨"9665922ead78_33", .criminal, "构成犯罪的"⟩
theorem rule_9665922ead78_33 (x : Evidence) :
    review check_9665922ead78_33 x = .criminal ↔ supported check_9665922ead78_33 x :=
  supported_iff check_9665922ead78_33 x
example : tests check_9665922ead78_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a44181cdb2bd_24 : Rule := ⟨"a44181cdb2bd_24", .criminal, "构成犯罪的"⟩
theorem rule_a44181cdb2bd_24 (x : Evidence) :
    review check_a44181cdb2bd_24 x = .criminal ↔ supported check_a44181cdb2bd_24 x :=
  supported_iff check_a44181cdb2bd_24 x
example : tests check_a44181cdb2bd_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a44181cdb2bd_25 : Rule := ⟨"a44181cdb2bd_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a44181cdb2bd_25 (x : Evidence) :
    review check_a44181cdb2bd_25 x = .follow ↔ supported check_a44181cdb2bd_25 x :=
  supported_iff check_a44181cdb2bd_25 x
example : tests check_a44181cdb2bd_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_050614f793e3_38 : Rule := ⟨"050614f793e3_38", .criminal, "构成犯罪的"⟩
theorem rule_050614f793e3_38 (x : Evidence) :
    review check_050614f793e3_38 x = .criminal ↔ supported check_050614f793e3_38 x :=
  supported_iff check_050614f793e3_38 x
example : tests check_050614f793e3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_501c16c9925d_36 : Rule := ⟨"501c16c9925d_36", .criminal, "构成犯罪的"⟩
theorem rule_501c16c9925d_36 (x : Evidence) :
    review check_501c16c9925d_36 x = .criminal ↔ supported check_501c16c9925d_36 x :=
  supported_iff check_501c16c9925d_36 x
example : tests check_501c16c9925d_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_64c74ade5b74_35 : Rule := ⟨"64c74ade5b74_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_64c74ade5b74_35 (x : Evidence) :
    review check_64c74ade5b74_35 x = .follow ↔ supported check_64c74ade5b74_35 x :=
  supported_iff check_64c74ade5b74_35 x
example : tests check_64c74ade5b74_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64c74ade5b74_42 : Rule := ⟨"64c74ade5b74_42", .criminal, "构成犯罪的"⟩
theorem rule_64c74ade5b74_42 (x : Evidence) :
    review check_64c74ade5b74_42 x = .criminal ↔ supported check_64c74ade5b74_42 x :=
  supported_iff check_64c74ade5b74_42 x
example : tests check_64c74ade5b74_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e66fd5f03f7b_33 : Rule := ⟨"e66fd5f03f7b_33", .criminal, "构成犯罪的"⟩
theorem rule_e66fd5f03f7b_33 (x : Evidence) :
    review check_e66fd5f03f7b_33 x = .criminal ↔ supported check_e66fd5f03f7b_33 x :=
  supported_iff check_e66fd5f03f7b_33 x
example : tests check_e66fd5f03f7b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
