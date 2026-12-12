import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9aa399e23cf7_15 : Rule := ⟨"9aa399e23cf7_15", .criminal, "构成犯罪的"⟩
theorem rule_9aa399e23cf7_15 (x : Evidence) :
    review check_9aa399e23cf7_15 x = .criminal ↔ supported check_9aa399e23cf7_15 x :=
  supported_iff check_9aa399e23cf7_15 x
example : tests check_9aa399e23cf7_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_946653ca0774_35 : Rule := ⟨"946653ca0774_35", .criminal, "构成犯罪的"⟩
theorem rule_946653ca0774_35 (x : Evidence) :
    review check_946653ca0774_35 x = .criminal ↔ supported check_946653ca0774_35 x :=
  supported_iff check_946653ca0774_35 x
example : tests check_946653ca0774_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_946653ca0774_37 : Rule := ⟨"946653ca0774_37", .criminal, "构成犯罪的"⟩
theorem rule_946653ca0774_37 (x : Evidence) :
    review check_946653ca0774_37 x = .criminal ↔ supported check_946653ca0774_37 x :=
  supported_iff check_946653ca0774_37 x
example : tests check_946653ca0774_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4aadcdb051c4_45 : Rule := ⟨"4aadcdb051c4_45", .criminal, "构成犯罪的"⟩
theorem rule_4aadcdb051c4_45 (x : Evidence) :
    review check_4aadcdb051c4_45 x = .criminal ↔ supported check_4aadcdb051c4_45 x :=
  supported_iff check_4aadcdb051c4_45 x
example : tests check_4aadcdb051c4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14cdf8b422bc_22 : Rule := ⟨"14cdf8b422bc_22", .criminal, "构成犯罪的"⟩
theorem rule_14cdf8b422bc_22 (x : Evidence) :
    review check_14cdf8b422bc_22 x = .criminal ↔ supported check_14cdf8b422bc_22 x :=
  supported_iff check_14cdf8b422bc_22 x
example : tests check_14cdf8b422bc_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
