import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十六条（节选）　专门委员会根据工作需要设立相应的处、室作为办事机构，在专门委员会领导下工作。
所据情况和办理记录
-/
def check_64dc60b689b6_26 : Rule :=
  ⟨"专门委员会", .circumstance, "根据工作需要", "设立相应的处、室作为办事机构，在专门委员会领导下工作"⟩
theorem rule_64dc60b689b6_26 (e : Evidence) :
    review check_64dc60b689b6_26 e = .recorded ↔ e.scope check_64dc60b689b6_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_64dc60b689b6_26 e = .yes ∧ e.record check_64dc60b689b6_26.action = .yes ∧
      e.follows check_64dc60b689b6_26.basis check_64dc60b689b6_26.action = .yes :=
  recorded_iff check_64dc60b689b6_26 e
example : tests check_64dc60b689b6_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十二条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_e18200e5f990_52 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_e18200e5f990_52 (e : Evidence) :
    review check_e18200e5f990_52 e = .recorded ↔ e.scope check_e18200e5f990_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e18200e5f990_52 e = .yes ∧ e.record check_e18200e5f990_52.action = .yes ∧
      e.follows check_e18200e5f990_52.basis check_e18200e5f990_52.action = .yes :=
  recorded_iff check_e18200e5f990_52 e
example : tests check_e18200e5f990_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第十条（节选）　房屋的设计、施工、监理等单位按照与建设单位签订的合同及相关法律、法规的规定承担房屋安全责任。
明示办理依据和办理记录
-/
def check_2b4bde82e44b_10 : Rule :=
  ⟨"房屋的设计、施工、监理等单位", .standard, "按照与建设单位签订的合同及相关法律、法规的规定", "承担房屋安全责任"⟩
theorem rule_2b4bde82e44b_10 (e : Evidence) :
    review check_2b4bde82e44b_10 e = .recorded ↔ e.scope check_2b4bde82e44b_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b4bde82e44b_10 e = .yes ∧ e.record check_2b4bde82e44b_10.action = .yes ∧
      e.follows check_2b4bde82e44b_10.basis check_2b4bde82e44b_10.action = .yes :=
  recorded_iff check_2b4bde82e44b_10 e
example : tests check_2b4bde82e44b_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十条（节选）　集体林采伐按照编制的森林经营方案执行。
明示办理依据和办理记录
-/
def check_ccb04b3dc651_20 : Rule :=
  ⟨"集体林采伐", .standard, "按照编制的森林经营方案", "执行"⟩
theorem rule_ccb04b3dc651_20 (e : Evidence) :
    review check_ccb04b3dc651_20 e = .recorded ↔ e.scope check_ccb04b3dc651_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ccb04b3dc651_20 e = .yes ∧ e.record check_ccb04b3dc651_20.action = .yes ∧
      e.follows check_ccb04b3dc651_20.basis check_ccb04b3dc651_20.action = .yes :=
  recorded_iff check_ccb04b3dc651_20 e
example : tests check_ccb04b3dc651_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第六条（节选）　县级以上林业和草原主管部门、城市绿化主管部门依据各自的职责，分别主管农村和城市绿化工作。
授权范围和办理记录
-/
def check_97a3e3e7b107_6 : Rule :=
  ⟨"县级以上林业和草原主管部门、城市绿化主管部门", .authorization, "依据各自的职责", "分别主管农村和城市绿化工作"⟩
theorem rule_97a3e3e7b107_6 (e : Evidence) :
    review check_97a3e3e7b107_6 e = .recorded ↔ e.scope check_97a3e3e7b107_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97a3e3e7b107_6 e = .yes ∧ e.record check_97a3e3e7b107_6.action = .yes ∧
      e.follows check_97a3e3e7b107_6.basis check_97a3e3e7b107_6.action = .yes :=
  recorded_iff check_97a3e3e7b107_6 e
example : tests check_97a3e3e7b107_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
