import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第四条（节选）　发展改革、工业和信息化、财政、自然资源和规划、生态环境、住房城乡建设、行政审批服务、市场监督管理、大数据等部门和气象主管机构按照职责分工，做好相关供热用热管理工作。
授权范围和办理记录
-/
def check_4e48627bf47d_4 : Rule :=
  ⟨"发展改革、工业和信息化、财政、自然资源和规划、生态环境、住房城乡建设、行政审批服务、市场监督管理、大数据等部门和气象主管机构", .authorization, "按照职责分工", "做好相关供热用热管理工作"⟩
theorem rule_4e48627bf47d_4 (e : Evidence) :
    review check_4e48627bf47d_4 e = .recorded ↔ e.scope check_4e48627bf47d_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4e48627bf47d_4 e = .yes ∧ e.record check_4e48627bf47d_4.action = .yes ∧
      e.follows check_4e48627bf47d_4.basis check_4e48627bf47d_4.action = .yes :=
  recorded_iff check_4e48627bf47d_4 e
example : tests check_4e48627bf47d_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十五条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_8cc1596624e5_45 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_8cc1596624e5_45 (e : Evidence) :
    review check_8cc1596624e5_45 e = .recorded ↔ e.scope check_8cc1596624e5_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8cc1596624e5_45 e = .yes ∧ e.record check_8cc1596624e5_45.action = .yes ∧
      e.follows check_8cc1596624e5_45.basis check_8cc1596624e5_45.action = .yes :=
  recorded_iff check_8cc1596624e5_45 e
example : tests check_8cc1596624e5_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第五条（节选）　（四）发展改革、财政、人力资源和社会保障、自然资源和规划、住房城乡建设、城市管理（综合行政执法）、科学技术、教育体育、市场监督管理等部门按照各自职责，做好失能老年人照护服务相关工作。
授权范围和办理记录
-/
def check_ce119d5a9910_5 : Rule :=
  ⟨"（四）发展改革、财政、人力资源和社会保障、自然资源和规划、住房城乡建设、城市管理（综合行政执法）、科学技术、教育体育、市场监督管理等部门", .authorization, "按照各自职责", "做好失能老年人照护服务相关工作"⟩
theorem rule_ce119d5a9910_5 (e : Evidence) :
    review check_ce119d5a9910_5 e = .recorded ↔ e.scope check_ce119d5a9910_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce119d5a9910_5 e = .yes ∧ e.record check_ce119d5a9910_5.action = .yes ∧
      e.follows check_ce119d5a9910_5.basis check_ce119d5a9910_5.action = .yes :=
  recorded_iff check_ce119d5a9910_5 e
example : tests check_ce119d5a9910_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
