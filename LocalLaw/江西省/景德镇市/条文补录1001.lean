import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efecfacbb795_25 : Rule := ⟨"efecfacbb795_25", .criminal, "构成犯罪的"⟩
theorem rule_efecfacbb795_25 (x : Evidence) :
    review check_efecfacbb795_25 x = .criminal ↔ supported check_efecfacbb795_25 x :=
  supported_iff check_efecfacbb795_25 x
example : tests check_efecfacbb795_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01a0ac92ed24_25 : Rule := ⟨"01a0ac92ed24_25", .criminal, "构成犯罪的"⟩
theorem rule_01a0ac92ed24_25 (x : Evidence) :
    review check_01a0ac92ed24_25 x = .criminal ↔ supported check_01a0ac92ed24_25 x :=
  supported_iff check_01a0ac92ed24_25 x
example : tests check_01a0ac92ed24_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b059d200837b_55 : Rule := ⟨"b059d200837b_55", .criminal, "构成犯罪的"⟩
theorem rule_b059d200837b_55 (x : Evidence) :
    review check_b059d200837b_55 x = .criminal ↔ supported check_b059d200837b_55 x :=
  supported_iff check_b059d200837b_55 x
example : tests check_b059d200837b_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b059d200837b_56 : Rule := ⟨"b059d200837b_56", .criminal, "构成犯罪的"⟩
theorem rule_b059d200837b_56 (x : Evidence) :
    review check_b059d200837b_56 x = .criminal ↔ supported check_b059d200837b_56 x :=
  supported_iff check_b059d200837b_56 x
example : tests check_b059d200837b_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e12f0863989_31 : Rule := ⟨"8e12f0863989_31", .criminal, "构成犯罪的"⟩
theorem rule_8e12f0863989_31 (x : Evidence) :
    review check_8e12f0863989_31 x = .criminal ↔ supported check_8e12f0863989_31 x :=
  supported_iff check_8e12f0863989_31 x
example : tests check_8e12f0863989_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a007cf594d0_28 : Rule := ⟨"1a007cf594d0_28", .criminal, "构成犯罪的"⟩
theorem rule_1a007cf594d0_28 (x : Evidence) :
    review check_1a007cf594d0_28 x = .criminal ↔ supported check_1a007cf594d0_28 x :=
  supported_iff check_1a007cf594d0_28 x
example : tests check_1a007cf594d0_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c6e73124e11_16 : Rule := ⟨"6c6e73124e11_16", .criminal, "构成犯罪的"⟩
theorem rule_6c6e73124e11_16 (x : Evidence) :
    review check_6c6e73124e11_16 x = .criminal ↔ supported check_6c6e73124e11_16 x :=
  supported_iff check_6c6e73124e11_16 x
example : tests check_6c6e73124e11_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aead137d30ba_20 : Rule := ⟨"aead137d30ba_20", .criminal, "构成犯罪的"⟩
theorem rule_aead137d30ba_20 (x : Evidence) :
    review check_aead137d30ba_20 x = .criminal ↔ supported check_aead137d30ba_20 x :=
  supported_iff check_aead137d30ba_20 x
example : tests check_aead137d30ba_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
