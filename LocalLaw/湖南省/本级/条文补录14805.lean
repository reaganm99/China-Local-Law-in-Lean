import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三十九条（节选）　被安排在公益性岗位工作的就业困难人员，按照规定享受岗位补贴和社会保险补贴。
明示办理依据和办理记录
-/
def check_af64e3cfc67c_39 : Rule :=
  ⟨"被安排在公益性岗位工作的就业困难人员，", .standard, "按照规定", "享受岗位补贴和社会保险补贴"⟩
theorem rule_af64e3cfc67c_39 (e : Evidence) :
    review check_af64e3cfc67c_39 e = .recorded ↔ e.scope check_af64e3cfc67c_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af64e3cfc67c_39 e = .yes ∧ e.record check_af64e3cfc67c_39.action = .yes ∧
      e.follows check_af64e3cfc67c_39.basis check_af64e3cfc67c_39.action = .yes :=
  recorded_iff check_af64e3cfc67c_39 e
example : tests check_af64e3cfc67c_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十八条（节选）　村民委员会的运转经费，由村民委员会在村集体经济上缴村民委员会的收益中解决，县级以上人民政府根据实际情况给予支持。
所据情况和办理记录
-/
def check_6e5d76538edc_18 : Rule :=
  ⟨"村民委员会的运转经费，由村民委员会在村集体经济上缴村民委员会的收益中解决，县级以上人民政府", .circumstance, "根据实际情况", "给予支持"⟩
theorem rule_6e5d76538edc_18 (e : Evidence) :
    review check_6e5d76538edc_18 e = .recorded ↔ e.scope check_6e5d76538edc_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e5d76538edc_18 e = .yes ∧ e.record check_6e5d76538edc_18.action = .yes ∧
      e.follows check_6e5d76538edc_18.basis check_6e5d76538edc_18.action = .yes :=
  recorded_iff check_6e5d76538edc_18 e
example : tests check_6e5d76538edc_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第五条（节选）　县级以上人民政府发展和改革、财政、市场监督行政管理部门按照各自的职责，负责组织本条例的实施。
授权范围和办理记录
-/
def check_0e36a742b807_5 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政、市场监督行政管理部门", .authorization, "按照各自的职责", "负责组织本条例的实施"⟩
theorem rule_0e36a742b807_5 (e : Evidence) :
    review check_0e36a742b807_5 e = .recorded ↔ e.scope check_0e36a742b807_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e36a742b807_5 e = .yes ∧ e.record check_0e36a742b807_5.action = .yes ∧
      e.follows check_0e36a742b807_5.basis check_0e36a742b807_5.action = .yes :=
  recorded_iff check_0e36a742b807_5 e
example : tests check_0e36a742b807_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
