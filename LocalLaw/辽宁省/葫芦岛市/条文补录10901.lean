import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_5d22049e413e_68 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_5d22049e413e_68 (e : Evidence) :
    review check_5d22049e413e_68 e = .recorded ↔ e.scope check_5d22049e413e_68.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5d22049e413e_68 e = .yes ∧ e.record check_5d22049e413e_68.action = .yes ∧
      e.follows check_5d22049e413e_68.basis check_5d22049e413e_68.action = .yes :=
  recorded_iff check_5d22049e413e_68 e
example : tests check_5d22049e413e_68 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七十八条（节选）　市人民政府制定的规章的备案审查，按照相关法律法规和《葫芦岛市人民代表大会常务委员会规范性文件备案审查规定》执行。
明示办理依据和办理记录
-/
def check_5d22049e413e_78 : Rule :=
  ⟨"市人民政府制定的规章的备案审查，", .standard, "按照相关法律法规和《葫芦岛市人民代表大会常务委员会规范性文件备案审查规定》", "执行"⟩
theorem rule_5d22049e413e_78 (e : Evidence) :
    review check_5d22049e413e_78 e = .recorded ↔ e.scope check_5d22049e413e_78.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5d22049e413e_78 e = .yes ∧ e.record check_5d22049e413e_78.action = .yes ∧
      e.follows check_5d22049e413e_78.basis check_5d22049e413e_78.action = .yes :=
  recorded_iff check_5d22049e413e_78 e
example : tests check_5d22049e413e_78 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第八十条（节选）　常务委员会根据实际需要设立基层立法联系点，加强对基层立法联系点的工作联系与指导，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_5d22049e413e_80 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强对基层立法联系点的工作联系与指导，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_5d22049e413e_80 (e : Evidence) :
    review check_5d22049e413e_80 e = .recorded ↔ e.scope check_5d22049e413e_80.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5d22049e413e_80 e = .yes ∧ e.record check_5d22049e413e_80.action = .yes ∧
      e.follows check_5d22049e413e_80.basis check_5d22049e413e_80.action = .yes :=
  recorded_iff check_5d22049e413e_80 e
example : tests check_5d22049e413e_80 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第七条（节选）　殡葬行业协会按照章程开展活动，维护行业、会员的合法权益，发挥行业自律作用，提高殡葬行业服务水平，促进殡葬事业健康发展。
明示办理依据和办理记录
-/
def check_2973d5493536_7 : Rule :=
  ⟨"殡葬行业协会", .standard, "按照章程", "开展活动，维护行业、会员的合法权益，发挥行业自律作用，提高殡葬行业服务水平，促进殡葬事业健康发展"⟩
theorem rule_2973d5493536_7 (e : Evidence) :
    review check_2973d5493536_7 e = .recorded ↔ e.scope check_2973d5493536_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2973d5493536_7 e = .yes ∧ e.record check_2973d5493536_7.action = .yes ∧
      e.follows check_2973d5493536_7.basis check_2973d5493536_7.action = .yes :=
  recorded_iff check_2973d5493536_7 e
example : tests check_2973d5493536_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
