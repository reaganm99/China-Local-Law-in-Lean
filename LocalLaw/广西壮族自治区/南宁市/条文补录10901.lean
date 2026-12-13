import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第六条（节选）　开发区依法保护归侨、侨眷的合法权益，根据实际情况和特点对归侨、侨眷给予适当照顾。
所据情况和办理记录
-/
def check_da0d7566ae59_6 : Rule :=
  ⟨"开发区依法保护归侨、侨眷的合法权益，", .circumstance, "根据实际情况和特点", "对归侨、侨眷给予适当照顾"⟩
theorem rule_da0d7566ae59_6 (e : Evidence) :
    review check_da0d7566ae59_6 e = .recorded ↔ e.scope check_da0d7566ae59_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_da0d7566ae59_6 e = .yes ∧ e.record check_da0d7566ae59_6.action = .yes ∧
      e.follows check_da0d7566ae59_6.basis check_da0d7566ae59_6.action = .yes :=
  recorded_iff check_da0d7566ae59_6 e
example : tests check_da0d7566ae59_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第九条（节选）　管理委员会按照精简、高效的原则设立必要的职能机构，赋予其相应的管理职责。
明示办理依据和办理记录
-/
def check_da0d7566ae59_9 : Rule :=
  ⟨"管理委员会", .standard, "按照精简、高效的原则", "设立必要的职能机构，赋予其相应的管理职责"⟩
theorem rule_da0d7566ae59_9 (e : Evidence) :
    review check_da0d7566ae59_9 e = .recorded ↔ e.scope check_da0d7566ae59_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_da0d7566ae59_9 e = .yes ∧ e.record check_da0d7566ae59_9.action = .yes ∧
      e.follows check_da0d7566ae59_9.basis check_da0d7566ae59_9.action = .yes :=
  recorded_iff check_da0d7566ae59_9 e
example : tests check_da0d7566ae59_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十八条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_1cf7b48db569_58 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_1cf7b48db569_58 (e : Evidence) :
    review check_1cf7b48db569_58 e = .recorded ↔ e.scope check_1cf7b48db569_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1cf7b48db569_58 e = .yes ∧ e.record check_1cf7b48db569_58.action = .yes ∧
      e.follows check_1cf7b48db569_58.basis check_1cf7b48db569_58.action = .yes :=
  recorded_iff check_1cf7b48db569_58 e
example : tests check_1cf7b48db569_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十七条（节选）　常务委员会根据立法工作需要，建立立法专家顾问库，与教学科研单位、社会组织等合作建立立法咨询服务基地，通过邀请立法咨询服务基地和立法专家参加立法调研、论证、起草等多种形式，听取意见建议。
所据情况和办理记录
-/
def check_1cf7b48db569_67 : Rule :=
  ⟨"常务委员会", .circumstance, "根据立法工作需要", "建立立法专家顾问库，与教学科研单位、社会组织等合作建立立法咨询服务基地，通过邀请立法咨询服务基地和立法专家参加立法调研、论证、起草等多种形式，听取意见建议"⟩
theorem rule_1cf7b48db569_67 (e : Evidence) :
    review check_1cf7b48db569_67 e = .recorded ↔ e.scope check_1cf7b48db569_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1cf7b48db569_67 e = .yes ∧ e.record check_1cf7b48db569_67.action = .yes ∧
      e.follows check_1cf7b48db569_67.basis check_1cf7b48db569_67.action = .yes :=
  recorded_iff check_1cf7b48db569_67 e
example : tests check_1cf7b48db569_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第四十八条（节选）　本市防洪设施的管理，依照《南宁市邕江防洪大堤管理的若干规定》执行。
明示办理依据和办理记录
-/
def check_8307063fe04e_48 : Rule :=
  ⟨"本市防洪设施的管理，", .standard, "依照《南宁市邕江防洪大堤管理的若干规定》", "执行"⟩
theorem rule_8307063fe04e_48 (e : Evidence) :
    review check_8307063fe04e_48 e = .recorded ↔ e.scope check_8307063fe04e_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8307063fe04e_48 e = .yes ∧ e.record check_8307063fe04e_48.action = .yes ∧
      e.follows check_8307063fe04e_48.basis check_8307063fe04e_48.action = .yes :=
  recorded_iff check_8307063fe04e_48 e
example : tests check_8307063fe04e_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第八条（节选）　（三）按照经批准的水土保持方案采取水土流失预防和治理措施。
明示办理依据和办理记录
-/
def check_760497c8118b_8 : Rule :=
  ⟨"（三）", .standard, "按照经批准的水土保持方案", "采取水土流失预防和治理措施"⟩
theorem rule_760497c8118b_8 (e : Evidence) :
    review check_760497c8118b_8 e = .recorded ↔ e.scope check_760497c8118b_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_760497c8118b_8 e = .yes ∧ e.record check_760497c8118b_8.action = .yes ∧
      e.follows check_760497c8118b_8.basis check_760497c8118b_8.action = .yes :=
  recorded_iff check_760497c8118b_8 e
example : tests check_760497c8118b_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十七条（节选）　饮用水备用水源保护区按照饮用水水源保护区的标准和要求划定并实施管理。
明示办理依据和办理记录
-/
def check_0c6ee43ad832_17 : Rule :=
  ⟨"饮用水备用水源保护区", .standard, "按照饮用水水源保护区的标准和要求", "划定并实施管理"⟩
theorem rule_0c6ee43ad832_17 (e : Evidence) :
    review check_0c6ee43ad832_17 e = .recorded ↔ e.scope check_0c6ee43ad832_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c6ee43ad832_17 e = .yes ∧ e.record check_0c6ee43ad832_17.action = .yes ∧
      e.follows check_0c6ee43ad832_17.basis check_0c6ee43ad832_17.action = .yes :=
  recorded_iff check_0c6ee43ad832_17 e
example : tests check_0c6ee43ad832_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第七条（节选）　管理委员会根据需要设立必要的职能机构，行使其相应的行政管理职权。
所据情况和办理记录
-/
def check_be165f0c0486_7 : Rule :=
  ⟨"管理委员会", .circumstance, "根据需要", "设立必要的职能机构，行使其相应的行政管理职权"⟩
theorem rule_be165f0c0486_7 (e : Evidence) :
    review check_be165f0c0486_7 e = .recorded ↔ e.scope check_be165f0c0486_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_be165f0c0486_7 e = .yes ∧ e.record check_be165f0c0486_7.action = .yes ∧
      e.follows check_be165f0c0486_7.basis check_be165f0c0486_7.action = .yes :=
  recorded_iff check_be165f0c0486_7 e
example : tests check_be165f0c0486_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
