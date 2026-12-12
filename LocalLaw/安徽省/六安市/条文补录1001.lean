import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_82f56865cb01_30 : Rule := ⟨"82f56865cb01_30", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_82f56865cb01_30 (x : Evidence) :
    review check_82f56865cb01_30 x = .follow ↔ supported check_82f56865cb01_30 x :=
  supported_iff check_82f56865cb01_30 x
example : tests check_82f56865cb01_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_31e7b31fb763_39 : Rule := ⟨"31e7b31fb763_39", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_31e7b31fb763_39 (x : Evidence) :
    review check_31e7b31fb763_39 x = .follow ↔ supported check_31e7b31fb763_39 x :=
  supported_iff check_31e7b31fb763_39 x
example : tests check_31e7b31fb763_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第二十八条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_f5a665315370_28 : Rule := ⟨"f5a665315370_28", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_f5a665315370_28 (x : Evidence) :
    review check_f5a665315370_28 x = .follow ↔ supported check_f5a665315370_28 x :=
  supported_iff check_f5a665315370_28 x
example : tests check_f5a665315370_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_fd6373e643ed_25 : Rule := ⟨"fd6373e643ed_25", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_fd6373e643ed_25 (x : Evidence) :
    review check_fd6373e643ed_25 x = .follow ↔ supported check_fd6373e643ed_25 x :=
  supported_iff check_fd6373e643ed_25 x
example : tests check_fd6373e643ed_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_20a50979c7ae_19 : Rule := ⟨"20a50979c7ae_19", .criminal, "构成犯罪的"⟩
theorem rule_20a50979c7ae_19 (x : Evidence) :
    review check_20a50979c7ae_19 x = .criminal ↔ supported check_20a50979c7ae_19 x :=
  supported_iff check_20a50979c7ae_19 x
example : tests check_20a50979c7ae_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第二十一条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_20a50979c7ae_21 : Rule := ⟨"20a50979c7ae_21", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_20a50979c7ae_21 (x : Evidence) :
    review check_20a50979c7ae_21 x = .follow ↔ supported check_20a50979c7ae_21 x :=
  supported_iff check_20a50979c7ae_21 x
example : tests check_20a50979c7ae_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6db625576631_26 : Rule := ⟨"6db625576631_26", .criminal, "构成犯罪的"⟩
theorem rule_6db625576631_26 (x : Evidence) :
    review check_6db625576631_26 x = .criminal ↔ supported check_6db625576631_26 x :=
  supported_iff check_6db625576631_26 x
example : tests check_6db625576631_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
