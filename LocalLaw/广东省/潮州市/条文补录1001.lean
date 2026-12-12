import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1244ccf90f3_24 : Rule := ⟨"c1244ccf90f3_24", .criminal, "构成犯罪的"⟩
theorem rule_c1244ccf90f3_24 (x : Evidence) :
    review check_c1244ccf90f3_24 x = .criminal ↔ supported check_c1244ccf90f3_24 x :=
  supported_iff check_c1244ccf90f3_24 x
example : tests check_c1244ccf90f3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33d3ab6c70fc_52 : Rule := ⟨"33d3ab6c70fc_52", .criminal, "构成犯罪的"⟩
theorem rule_33d3ab6c70fc_52 (x : Evidence) :
    review check_33d3ab6c70fc_52 x = .criminal ↔ supported check_33d3ab6c70fc_52 x :=
  supported_iff check_33d3ab6c70fc_52 x
example : tests check_33d3ab6c70fc_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_33d3ab6c70fc_54 : Rule := ⟨"33d3ab6c70fc_54", .administrative, "违反本条例规定的行为，法律、行政法规另有规定的"⟩
theorem rule_33d3ab6c70fc_54 (x : Evidence) :
    review check_33d3ab6c70fc_54 x = .follow ↔ supported check_33d3ab6c70fc_54 x :=
  supported_iff check_33d3ab6c70fc_54 x
example : tests check_33d3ab6c70fc_54 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6261a15caed8_25 : Rule := ⟨"6261a15caed8_25", .criminal, "构成犯罪的"⟩
theorem rule_6261a15caed8_25 (x : Evidence) :
    review check_6261a15caed8_25 x = .criminal ↔ supported check_6261a15caed8_25 x :=
  supported_iff check_6261a15caed8_25 x
example : tests check_6261a15caed8_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1958b54b07d0_25 : Rule := ⟨"1958b54b07d0_25", .criminal, "构成犯罪的"⟩
theorem rule_1958b54b07d0_25 (x : Evidence) :
    review check_1958b54b07d0_25 x = .criminal ↔ supported check_1958b54b07d0_25 x :=
  supported_iff check_1958b54b07d0_25 x
example : tests check_1958b54b07d0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6de722df97af_30 : Rule := ⟨"6de722df97af_30", .criminal, "构成犯罪的"⟩
theorem rule_6de722df97af_30 (x : Evidence) :
    review check_6de722df97af_30 x = .criminal ↔ supported check_6de722df97af_30 x :=
  supported_iff check_6de722df97af_30 x
example : tests check_6de722df97af_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_741c424fed92_33 : Rule := ⟨"741c424fed92_33", .criminal, "构成犯罪的"⟩
theorem rule_741c424fed92_33 (x : Evidence) :
    review check_741c424fed92_33 x = .criminal ↔ supported check_741c424fed92_33 x :=
  supported_iff check_741c424fed92_33 x
example : tests check_741c424fed92_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_741c424fed92_35 : Rule := ⟨"741c424fed92_35", .criminal, "构成犯罪的"⟩
theorem rule_741c424fed92_35 (x : Evidence) :
    review check_741c424fed92_35 x = .criminal ↔ supported check_741c424fed92_35 x :=
  supported_iff check_741c424fed92_35 x
example : tests check_741c424fed92_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_741c424fed92_37 : Rule := ⟨"741c424fed92_37", .criminal, "构成犯罪的"⟩
theorem rule_741c424fed92_37 (x : Evidence) :
    review check_741c424fed92_37 x = .criminal ↔ supported check_741c424fed92_37 x :=
  supported_iff check_741c424fed92_37 x
example : tests check_741c424fed92_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c27a8ab3f674_40 : Rule := ⟨"c27a8ab3f674_40", .criminal, "构成犯罪的"⟩
theorem rule_c27a8ab3f674_40 (x : Evidence) :
    review check_c27a8ab3f674_40 x = .criminal ↔ supported check_c27a8ab3f674_40 x :=
  supported_iff check_c27a8ab3f674_40 x
example : tests check_c27a8ab3f674_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c27a8ab3f674_41 : Rule := ⟨"c27a8ab3f674_41", .criminal, "构成犯罪的"⟩
theorem rule_c27a8ab3f674_41 (x : Evidence) :
    review check_c27a8ab3f674_41 x = .criminal ↔ supported check_c27a8ab3f674_41 x :=
  supported_iff check_c27a8ab3f674_41 x
example : tests check_c27a8ab3f674_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c27a8ab3f674_42 : Rule := ⟨"c27a8ab3f674_42", .criminal, "构成犯罪的"⟩
theorem rule_c27a8ab3f674_42 (x : Evidence) :
    review check_c27a8ab3f674_42 x = .criminal ↔ supported check_c27a8ab3f674_42 x :=
  supported_iff check_c27a8ab3f674_42 x
example : tests check_c27a8ab3f674_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
