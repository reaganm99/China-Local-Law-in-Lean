import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_47f443314003_18 : Rule := ⟨"47f443314003_18", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_47f443314003_18 (x : Evidence) :
    review check_47f443314003_18 x = .follow ↔ supported check_47f443314003_18 x :=
  supported_iff check_47f443314003_18 x
example : tests check_47f443314003_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae0edef0af31_24 : Rule := ⟨"ae0edef0af31_24", .criminal, "构成犯罪的"⟩
theorem rule_ae0edef0af31_24 (x : Evidence) :
    review check_ae0edef0af31_24 x = .criminal ↔ supported check_ae0edef0af31_24 x :=
  supported_iff check_ae0edef0af31_24 x
example : tests check_ae0edef0af31_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_824367abfa9d_23 : Rule := ⟨"824367abfa9d_23", .criminal, "构成犯罪的"⟩
theorem rule_824367abfa9d_23 (x : Evidence) :
    review check_824367abfa9d_23 x = .criminal ↔ supported check_824367abfa9d_23 x :=
  supported_iff check_824367abfa9d_23 x
example : tests check_824367abfa9d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
