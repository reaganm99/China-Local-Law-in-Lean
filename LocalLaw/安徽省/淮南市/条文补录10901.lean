import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第四十条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_d12bfe2853d5_40 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_d12bfe2853d5_40 (e : Evidence) :
    review check_d12bfe2853d5_40 e = .recorded ↔ e.scope check_d12bfe2853d5_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d12bfe2853d5_40 e = .yes ∧ e.record check_d12bfe2853d5_40.action = .yes ∧
      e.follows check_d12bfe2853d5_40.basis check_d12bfe2853d5_40.action = .yes :=
  recorded_iff check_d12bfe2853d5_40 e
example : tests check_d12bfe2853d5_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十一条（节选）　供水、供电、供气、供热、邮政、通信、公共交通和物业服务等单位，在各自经营服务范围内按照服务合同约定提供公共服务，承担设施维修养护责任，配合做好城市管理工作。
明示办理依据和办理记录
-/
def check_46977e581c83_11 : Rule :=
  ⟨"供水、供电、供气、供热、邮政、通信、公共交通和物业服务等单位，在各自经营服务范围内", .standard, "按照服务合同约定", "提供公共服务，承担设施维修养护责任，配合做好城市管理工作"⟩
theorem rule_46977e581c83_11 (e : Evidence) :
    review check_46977e581c83_11 e = .recorded ↔ e.scope check_46977e581c83_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_46977e581c83_11 e = .yes ∧ e.record check_46977e581c83_11.action = .yes ∧
      e.follows check_46977e581c83_11.basis check_46977e581c83_11.action = .yes :=
  recorded_iff check_46977e581c83_11 e
example : tests check_46977e581c83_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第四十条（节选）　市城市管理委员会按照标准划定网格区域，明确城市管理的责任单位。
明示办理依据和办理记录
-/
def check_46977e581c83_40 : Rule :=
  ⟨"市城市管理委员会", .standard, "按照标准", "划定网格区域，明确城市管理的责任单位"⟩
theorem rule_46977e581c83_40 (e : Evidence) :
    review check_46977e581c83_40 e = .recorded ↔ e.scope check_46977e581c83_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_46977e581c83_40 e = .yes ∧ e.record check_46977e581c83_40.action = .yes ∧
      e.follows check_46977e581c83_40.basis check_46977e581c83_40.action = .yes :=
  recorded_iff check_46977e581c83_40 e
example : tests check_46977e581c83_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十条（节选）　寿县人民政府根据《寿县历史文化名城保护规划》公布核心保护范围、建设控制地带和环境风貌协调区的具体区域。
明示办理依据和办理记录
-/
def check_946d9b13395d_10 : Rule :=
  ⟨"寿县人民政府", .standard, "根据《寿县历史文化名城保护规划》", "公布核心保护范围、建设控制地带和环境风貌协调区的具体区域"⟩
theorem rule_946d9b13395d_10 (e : Evidence) :
    review check_946d9b13395d_10 e = .recorded ↔ e.scope check_946d9b13395d_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_946d9b13395d_10 e = .yes ∧ e.record check_946d9b13395d_10.action = .yes ∧
      e.follows check_946d9b13395d_10.basis check_946d9b13395d_10.action = .yes :=
  recorded_iff check_946d9b13395d_10 e
example : tests check_946d9b13395d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
