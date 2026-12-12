import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c7da169b3a0_25 : Rule := ⟨"5c7da169b3a0_25", .criminal, "构成犯罪的"⟩
theorem rule_5c7da169b3a0_25 (x : Evidence) :
    review check_5c7da169b3a0_25 x = .criminal ↔ supported check_5c7da169b3a0_25 x :=
  supported_iff check_5c7da169b3a0_25 x
example : tests check_5c7da169b3a0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e89975e9bbcb_32 : Rule := ⟨"e89975e9bbcb_32", .criminal, "构成犯罪的"⟩
theorem rule_e89975e9bbcb_32 (x : Evidence) :
    review check_e89975e9bbcb_32 x = .criminal ↔ supported check_e89975e9bbcb_32 x :=
  supported_iff check_e89975e9bbcb_32 x
example : tests check_e89975e9bbcb_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6a3b6533ec8_39 : Rule := ⟨"b6a3b6533ec8_39", .criminal, "构成犯罪的"⟩
theorem rule_b6a3b6533ec8_39 (x : Evidence) :
    review check_b6a3b6533ec8_39 x = .criminal ↔ supported check_b6a3b6533ec8_39 x :=
  supported_iff check_b6a3b6533ec8_39 x
example : tests check_b6a3b6533ec8_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5414b83900be_38 : Rule := ⟨"5414b83900be_38", .criminal, "构成犯罪的"⟩
theorem rule_5414b83900be_38 (x : Evidence) :
    review check_5414b83900be_38 x = .criminal ↔ supported check_5414b83900be_38 x :=
  supported_iff check_5414b83900be_38 x
example : tests check_5414b83900be_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e854c666f069_32 : Rule := ⟨"e854c666f069_32", .criminal, "构成犯罪的"⟩
theorem rule_e854c666f069_32 (x : Evidence) :
    review check_e854c666f069_32 x = .criminal ↔ supported check_e854c666f069_32 x :=
  supported_iff check_e854c666f069_32 x
example : tests check_e854c666f069_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e0923b58264_30 : Rule := ⟨"9e0923b58264_30", .criminal, "构成犯罪的"⟩
theorem rule_9e0923b58264_30 (x : Evidence) :
    review check_9e0923b58264_30 x = .criminal ↔ supported check_9e0923b58264_30 x :=
  supported_iff check_9e0923b58264_30 x
example : tests check_9e0923b58264_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8b097fe53623_30 : Rule := ⟨"8b097fe53623_30", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_8b097fe53623_30 (x : Evidence) :
    review check_8b097fe53623_30 x = .follow ↔ supported check_8b097fe53623_30 x :=
  supported_iff check_8b097fe53623_30 x
example : tests check_8b097fe53623_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b097fe53623_31 : Rule := ⟨"8b097fe53623_31", .criminal, "构成犯罪的"⟩
theorem rule_8b097fe53623_31 (x : Evidence) :
    review check_8b097fe53623_31 x = .criminal ↔ supported check_8b097fe53623_31 x :=
  supported_iff check_8b097fe53623_31 x
example : tests check_8b097fe53623_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
