import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二十四条（节选）　河道堤防防汛、岁修、修建、维护、管理等经费，按照分级管理的原则，分别列入市和区（市）县本级年度财政预算。
明示办理依据和办理记录
-/
def check_69225fb6b000_24 : Rule :=
  ⟨"河道堤防防汛、岁修、修建、维护、管理等经费，", .standard, "按照分级管理的原则", "分别列入市和区（市）县本级年度财政预算"⟩
theorem rule_69225fb6b000_24 (e : Evidence) :
    review check_69225fb6b000_24 e = .recorded ↔ e.scope check_69225fb6b000_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_69225fb6b000_24 e = .yes ∧ e.record check_69225fb6b000_24.action = .yes ∧
      e.follows check_69225fb6b000_24.basis check_69225fb6b000_24.action = .yes :=
  recorded_iff check_69225fb6b000_24 e
example : tests check_69225fb6b000_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第十三条（节选）　承租人按照相关规定，依法享受基本公共服务和便利。
明示办理依据和办理记录
-/
def check_5fd4f1b8ea7f_13 : Rule :=
  ⟨"承租人", .standard, "按照相关规定", "依法享受基本公共服务和便利"⟩
theorem rule_5fd4f1b8ea7f_13 (e : Evidence) :
    review check_5fd4f1b8ea7f_13 e = .recorded ↔ e.scope check_5fd4f1b8ea7f_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5fd4f1b8ea7f_13 e = .yes ∧ e.record check_5fd4f1b8ea7f_13.action = .yes ∧
      e.follows check_5fd4f1b8ea7f_13.basis check_5fd4f1b8ea7f_13.action = .yes :=
  recorded_iff check_5fd4f1b8ea7f_13 e
example : tests check_5fd4f1b8ea7f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十一条（节选）　环城生态区土地利用专项规划由市土地行政主管部门会同市人民政府其他相关部门和有关区县人民政府，根据环城生态区总体规划和土地利用总体规划编制，报市人民政府批准。
明示办理依据和办理记录
-/
def check_ab30fc61aa5b_11 : Rule :=
  ⟨"环城生态区土地利用专项规划由市土地行政主管部门会同市人民政府其他相关部门和有关区县人民政府，", .standard, "根据环城生态区总体规划和土地利用总体规划", "编制，报市人民政府批准"⟩
theorem rule_ab30fc61aa5b_11 (e : Evidence) :
    review check_ab30fc61aa5b_11 e = .recorded ↔ e.scope check_ab30fc61aa5b_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ab30fc61aa5b_11 e = .yes ∧ e.record check_ab30fc61aa5b_11.action = .yes ∧
      e.follows check_ab30fc61aa5b_11.basis check_ab30fc61aa5b_11.action = .yes :=
  recorded_iff check_ab30fc61aa5b_11 e
example : tests check_ab30fc61aa5b_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十二条（节选）　环城生态区控制性详细规划由市城乡规划主管部门会同有关区县人民政府根据环城生态区总体规划编制，报市人民政府批准。
明示办理依据和办理记录
-/
def check_ab30fc61aa5b_12 : Rule :=
  ⟨"环城生态区控制性详细规划由市城乡规划主管部门会同有关区县人民政府", .standard, "根据环城生态区总体规划", "编制，报市人民政府批准"⟩
theorem rule_ab30fc61aa5b_12 (e : Evidence) :
    review check_ab30fc61aa5b_12 e = .recorded ↔ e.scope check_ab30fc61aa5b_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ab30fc61aa5b_12 e = .yes ∧ e.record check_ab30fc61aa5b_12.action = .yes ∧
      e.follows check_ab30fc61aa5b_12.basis check_ab30fc61aa5b_12.action = .yes :=
  recorded_iff check_ab30fc61aa5b_12 e
example : tests check_ab30fc61aa5b_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第四条（节选）　市和区（市）县人民代表大会及其常务委员会根据有关法律、法规和本条例的规定，对本级人民政府实行行政执法责任制的情况进行监督。
明示办理依据和办理记录
-/
def check_007131cf00a5_4 : Rule :=
  ⟨"市和区（市）县人民代表大会及其常务委员会", .standard, "根据有关法律、法规和本条例的规定", "对本级人民政府实行行政执法责任制的情况进行监督"⟩
theorem rule_007131cf00a5_4 (e : Evidence) :
    review check_007131cf00a5_4 e = .recorded ↔ e.scope check_007131cf00a5_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_007131cf00a5_4 e = .yes ∧ e.record check_007131cf00a5_4.action = .yes ∧
      e.follows check_007131cf00a5_4.basis check_007131cf00a5_4.action = .yes :=
  recorded_iff check_007131cf00a5_4 e
example : tests check_007131cf00a5_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
