import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二条（节选）　风景名胜区的具体界限依据国家批准的岳麓山风景名胜区总体规划确定。
明示办理依据和办理记录
-/
def check_b07c18552faf_2 : Rule :=
  ⟨"风景名胜区的具体界限", .standard, "依据国家批准的岳麓山风景名胜区总体规划", "确定"⟩
theorem rule_b07c18552faf_2 (e : Evidence) :
    review check_b07c18552faf_2 e = .recorded ↔ e.scope check_b07c18552faf_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b07c18552faf_2 e = .yes ∧ e.record check_b07c18552faf_2.action = .yes ∧
      e.follows check_b07c18552faf_2.basis check_b07c18552faf_2.action = .yes :=
  recorded_iff check_b07c18552faf_2 e
example : tests check_b07c18552faf_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第十二条（节选）　法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿。
所据情况和办理记录
-/
def check_d3f3ca786257_12 : Rule :=
  ⟨"法制委员会", .circumstance, "根据各代表团和有关的专门委员会的审议意见", "对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿"⟩
theorem rule_d3f3ca786257_12 (e : Evidence) :
    review check_d3f3ca786257_12 e = .recorded ↔ e.scope check_d3f3ca786257_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d3f3ca786257_12 e = .yes ∧ e.record check_d3f3ca786257_12.action = .yes ∧
      e.follows check_d3f3ca786257_12.basis check_d3f3ca786257_12.action = .yes :=
  recorded_iff check_d3f3ca786257_12 e
example : tests check_d3f3ca786257_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_d3f3ca786257_40 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_d3f3ca786257_40 (e : Evidence) :
    review check_d3f3ca786257_40 e = .recorded ↔ e.scope check_d3f3ca786257_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d3f3ca786257_40 e = .yes ∧ e.record check_d3f3ca786257_40.action = .yes ∧
      e.follows check_d3f3ca786257_40.basis check_d3f3ca786257_40.action = .yes :=
  recorded_iff check_d3f3ca786257_40 e
example : tests check_d3f3ca786257_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第七条（节选）　市水资源综合规划由市水行政主管部门会同有关行政主管部门和区、县（市）人民政府，根据江河流域规划和上一级水资源区域规划编制，报市人民政府批准，并依法报上一级水行政主管部门备案。
明示办理依据和办理记录
-/
def check_93c037c72ffe_7 : Rule :=
  ⟨"市水资源综合规划由市水行政主管部门会同有关行政主管部门和区、县（市）人民政府，", .standard, "根据江河流域规划和上一级水资源区域规划", "编制，报市人民政府批准，并依法报上一级水行政主管部门备案"⟩
theorem rule_93c037c72ffe_7 (e : Evidence) :
    review check_93c037c72ffe_7 e = .recorded ↔ e.scope check_93c037c72ffe_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_93c037c72ffe_7 e = .yes ∧ e.record check_93c037c72ffe_7.action = .yes ∧
      e.follows check_93c037c72ffe_7.basis check_93c037c72ffe_7.action = .yes :=
  recorded_iff check_93c037c72ffe_7 e
example : tests check_93c037c72ffe_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第六条（节选）　（五）发展改革、住建、财政、文旅广电等管理部门依照法定职责，做好湿地保护相关工作。
授权范围和办理记录
-/
def check_b8f0e46ee953_6 : Rule :=
  ⟨"（五）发展改革、住建、财政、文旅广电等管理部门", .authorization, "依照法定职责", "做好湿地保护相关工作"⟩
theorem rule_b8f0e46ee953_6 (e : Evidence) :
    review check_b8f0e46ee953_6 e = .recorded ↔ e.scope check_b8f0e46ee953_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b8f0e46ee953_6 e = .yes ∧ e.record check_b8f0e46ee953_6.action = .yes ∧
      e.follows check_b8f0e46ee953_6.basis check_b8f0e46ee953_6.action = .yes :=
  recorded_iff check_b8f0e46ee953_6 e
example : tests check_b8f0e46ee953_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
