import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91534527b6ac_42 : Rule := ⟨"91534527b6ac_42", .criminal, "构成犯罪的"⟩
theorem rule_91534527b6ac_42 (x : Evidence) :
    review check_91534527b6ac_42 x = .criminal ↔ supported check_91534527b6ac_42 x :=
  supported_iff check_91534527b6ac_42 x
example : tests check_91534527b6ac_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第四十四条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_91534527b6ac_44 : Rule := ⟨"91534527b6ac_44", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_91534527b6ac_44 (x : Evidence) :
    review check_91534527b6ac_44 x = .follow ↔ supported check_91534527b6ac_44 x :=
  supported_iff check_91534527b6ac_44 x
example : tests check_91534527b6ac_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23b6aaa64ac6_42 : Rule := ⟨"23b6aaa64ac6_42", .criminal, "构成犯罪的"⟩
theorem rule_23b6aaa64ac6_42 (x : Evidence) :
    review check_23b6aaa64ac6_42 x = .criminal ↔ supported check_23b6aaa64ac6_42 x :=
  supported_iff check_23b6aaa64ac6_42 x
example : tests check_23b6aaa64ac6_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2973d5493536_35 : Rule := ⟨"2973d5493536_35", .criminal, "构成犯罪的"⟩
theorem rule_2973d5493536_35 (x : Evidence) :
    review check_2973d5493536_35 x = .criminal ↔ supported check_2973d5493536_35 x :=
  supported_iff check_2973d5493536_35 x
example : tests check_2973d5493536_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2973d5493536_36 : Rule := ⟨"2973d5493536_36", .criminal, "构成犯罪的"⟩
theorem rule_2973d5493536_36 (x : Evidence) :
    review check_2973d5493536_36 x = .criminal ↔ supported check_2973d5493536_36 x :=
  supported_iff check_2973d5493536_36 x
example : tests check_2973d5493536_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十七条（节选）　违反本条例的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_2973d5493536_37 : Rule := ⟨"2973d5493536_37", .regulations, "违反本条例的行为，法律、法规另有规定的"⟩
theorem rule_2973d5493536_37 (x : Evidence) :
    review check_2973d5493536_37 x = .follow ↔ supported check_2973d5493536_37 x :=
  supported_iff check_2973d5493536_37 x
example : tests check_2973d5493536_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第二十七条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a7647e004743_27 : Rule := ⟨"a7647e004743_27", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_a7647e004743_27 (x : Evidence) :
    review check_a7647e004743_27 x = .follow ↔ supported check_a7647e004743_27 x :=
  supported_iff check_a7647e004743_27 x
example : tests check_a7647e004743_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7647e004743_28 : Rule := ⟨"a7647e004743_28", .criminal, "构成犯罪的"⟩
theorem rule_a7647e004743_28 (x : Evidence) :
    review check_a7647e004743_28 x = .criminal ↔ supported check_a7647e004743_28 x :=
  supported_iff check_a7647e004743_28 x
example : tests check_a7647e004743_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7647e004743_30 : Rule := ⟨"a7647e004743_30", .criminal, "构成犯罪的"⟩
theorem rule_a7647e004743_30 (x : Evidence) :
    review check_a7647e004743_30 x = .criminal ↔ supported check_a7647e004743_30 x :=
  supported_iff check_a7647e004743_30 x
example : tests check_a7647e004743_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a5e490a7b2b_34 : Rule := ⟨"2a5e490a7b2b_34", .criminal, "构成犯罪的"⟩
theorem rule_2a5e490a7b2b_34 (x : Evidence) :
    review check_2a5e490a7b2b_34 x = .criminal ↔ supported check_2a5e490a7b2b_34 x :=
  supported_iff check_2a5e490a7b2b_34 x
example : tests check_2a5e490a7b2b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9309fe406a6e_45 : Rule := ⟨"9309fe406a6e_45", .criminal, "构成犯罪的"⟩
theorem rule_9309fe406a6e_45 (x : Evidence) :
    review check_9309fe406a6e_45 x = .criminal ↔ supported check_9309fe406a6e_45 x :=
  supported_iff check_9309fe406a6e_45 x
example : tests check_9309fe406a6e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9309fe406a6e_46 : Rule := ⟨"9309fe406a6e_46", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_9309fe406a6e_46 (x : Evidence) :
    review check_9309fe406a6e_46 x = .follow ↔ supported check_9309fe406a6e_46 x :=
  supported_iff check_9309fe406a6e_46 x
example : tests check_9309fe406a6e_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e10219e9434_44 : Rule := ⟨"0e10219e9434_44", .criminal, "构成犯罪的"⟩
theorem rule_0e10219e9434_44 (x : Evidence) :
    review check_0e10219e9434_44 x = .criminal ↔ supported check_0e10219e9434_44 x :=
  supported_iff check_0e10219e9434_44 x
example : tests check_0e10219e9434_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52fbd9d273eb_30 : Rule := ⟨"52fbd9d273eb_30", .criminal, "构成犯罪的"⟩
theorem rule_52fbd9d273eb_30 (x : Evidence) :
    review check_52fbd9d273eb_30 x = .criminal ↔ supported check_52fbd9d273eb_30 x :=
  supported_iff check_52fbd9d273eb_30 x
example : tests check_52fbd9d273eb_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第十二条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b237cb2ebe48_12 : Rule := ⟨"b237cb2ebe48_12", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_b237cb2ebe48_12 (x : Evidence) :
    review check_b237cb2ebe48_12 x = .follow ↔ supported check_b237cb2ebe48_12 x :=
  supported_iff check_b237cb2ebe48_12 x
example : tests check_b237cb2ebe48_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
