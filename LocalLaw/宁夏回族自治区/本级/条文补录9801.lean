import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十四条（节选）　住房困难标准和救助标准，由县级以上人民政府根据本行政区域经济社会发展水平、住房价格水平等因素确定、公布，并适时调整。
办理事项与权限核对
-/
def check_719fa6e5c2d3_34 : Rule :=
  ⟨"住房困难标准和救助标准，", "县级以上人民政府", none, "根据本行政区域经济社会发展水平、住房价格水平等因素确定、公布，并适时调整", false⟩
theorem rule_719fa6e5c2d3_34 (e : Evidence) :
    review check_719fa6e5c2d3_34 e = seen check_719fa6e5c2d3_34 ↔
    e.scope check_719fa6e5c2d3_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_719fa6e5c2d3_34.principal = .yes ∧ e.competent check_719fa6e5c2d3_34.principal check_719fa6e5c2d3_34.act = .yes ∧
    partnerStatus check_719fa6e5c2d3_34 e = .yes ∧ e.recorded check_719fa6e5c2d3_34.act = .yes :=
  seen_iff check_719fa6e5c2d3_34 e
example : tests check_719fa6e5c2d3_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十九条（节选）　对经受灾人员救助后基本生活仍然存在困难的受灾人员，由县级人民政府民政部门按照程序提供最低生活保障、临时救助等社会救助。
办理事项与权限核对
-/
def check_719fa6e5c2d3_49 : Rule :=
  ⟨"对经受灾人员救助后基本生活仍然存在困难的受灾人员，", "县级人民政府民政部门", none, "按照程序提供最低生活保障、临时救助等社会救助", false⟩
theorem rule_719fa6e5c2d3_49 (e : Evidence) :
    review check_719fa6e5c2d3_49 e = seen check_719fa6e5c2d3_49 ↔
    e.scope check_719fa6e5c2d3_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_719fa6e5c2d3_49.principal = .yes ∧ e.competent check_719fa6e5c2d3_49.principal check_719fa6e5c2d3_49.act = .yes ∧
    partnerStatus check_719fa6e5c2d3_49 e = .yes ∧ e.recorded check_719fa6e5c2d3_49.act = .yes :=
  seen_iff check_719fa6e5c2d3_49 e
example : tests check_719fa6e5c2d3_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第五十二条（节选）　临时救助标准由县级以上人民政府确定、公布，并适时调整。
办理事项与权限核对
-/
def check_719fa6e5c2d3_52 : Rule :=
  ⟨"临时救助标准", "县级以上人民政府", none, "确定、公布，并适时调整", false⟩
theorem rule_719fa6e5c2d3_52 (e : Evidence) :
    review check_719fa6e5c2d3_52 e = seen check_719fa6e5c2d3_52 ↔
    e.scope check_719fa6e5c2d3_52.context = .yes ∧ e.linked = .yes ∧
    e.actor check_719fa6e5c2d3_52.principal = .yes ∧ e.competent check_719fa6e5c2d3_52.principal check_719fa6e5c2d3_52.act = .yes ∧
    partnerStatus check_719fa6e5c2d3_52 e = .yes ∧ e.recorded check_719fa6e5c2d3_52.act = .yes :=
  seen_iff check_719fa6e5c2d3_52 e
example : tests check_719fa6e5c2d3_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第五十四条（节选）　对有重大生活困难、需要给予的临时救助金额超过规定标准的，由县级人民政府民政部门通过社会救助工作协调机制研究给予救助。
办理事项与权限核对
-/
def check_719fa6e5c2d3_54 : Rule :=
  ⟨"对有重大生活困难、需要给予的临时救助金额超过规定标准的，", "县级人民政府民政部门", none, "通过社会救助工作协调机制研究给予救助", false⟩
theorem rule_719fa6e5c2d3_54 (e : Evidence) :
    review check_719fa6e5c2d3_54 e = seen check_719fa6e5c2d3_54 ↔
    e.scope check_719fa6e5c2d3_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_719fa6e5c2d3_54.principal = .yes ∧ e.competent check_719fa6e5c2d3_54.principal check_719fa6e5c2d3_54.act = .yes ∧
    partnerStatus check_719fa6e5c2d3_54 e = .yes ∧ e.recorded check_719fa6e5c2d3_54.act = .yes :=
  seen_iff check_719fa6e5c2d3_54 e
example : tests check_719fa6e5c2d3_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
