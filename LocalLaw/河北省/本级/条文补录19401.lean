import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第二十一条（节选）　本条例所称人力资源服务机构，包括公共人力资源服务机构和经营性人力资源服务机构。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5e84e09d7002_21 : Rule := ⟨"人力资源服务机构", "公共人力资源服务机构和经营性人力资源服务机构"⟩
def included_5e84e09d7002_21 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5e84e09d7002_21.term = .yes ∧
  r.description check_5e84e09d7002_21.meaning = .yes
theorem rule_5e84e09d7002_21 (r : Review) (h : included_5e84e09d7002_21 r) :
    assess check_5e84e09d7002_21 r = .conflict ↔ r.usage check_5e84e09d7002_21.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5e84e09d7002_21 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5e84e09d7002_21 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第三条（节选）　本条例所称企业职工职业技能竞赛是指依据国家职业标准、行业规范或者特定职业（工种）技能要求，面向企业职工，立足生产岗位，解决实际问题，以技术操作、技术创新、技术创造为主要类型的竞赛活动。
条内完整释义与用语一致性
-/
def check_a2bb8f6914d8_3 : Rule :=
  ⟨"企业职工职业技能竞赛", "依据国家职业标准、行业规范或者特定职业（工种）技能要求，面向企业职工，立足生产岗位，解决实际问题，以技术操作、技术创新、技术创造为主要类型的竞赛活动"⟩
theorem rule_a2bb8f6914d8_3 (e : Review) :
    assess check_a2bb8f6914d8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a2bb8f6914d8_3.term = .yes ∧
      ((e.description check_a2bb8f6914d8_3.meaning = .yes ∧ e.usage check_a2bb8f6914d8_3.term = .no) ∨
       (e.description check_a2bb8f6914d8_3.meaning = .no ∧ e.usage check_a2bb8f6914d8_3.term = .yes)) :=
  conflict_iff check_a2bb8f6914d8_3 e
example : tests check_a2bb8f6914d8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第三条（节选）　残疾人是指在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人。
条内完整释义与用语一致性
-/
def check_cfdf99c13294_3 : Rule :=
  ⟨"残疾人", "在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人"⟩
theorem rule_cfdf99c13294_3 (e : Review) :
    assess check_cfdf99c13294_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cfdf99c13294_3.term = .yes ∧
      ((e.description check_cfdf99c13294_3.meaning = .yes ∧ e.usage check_cfdf99c13294_3.term = .no) ∨
       (e.description check_cfdf99c13294_3.meaning = .no ∧ e.usage check_cfdf99c13294_3.term = .yes)) :=
  conflict_iff check_cfdf99c13294_3 e
example : tests check_cfdf99c13294_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第三条（节选）　村务公开是指村民委员会按照法定程序、时间、形式，将涉及村民权益的重要事项如实公布于众。
条内完整释义与用语一致性
-/
def check_d9248bd9d7f8_3 : Rule :=
  ⟨"村务公开", "村民委员会按照法定程序、时间、形式，将涉及村民权益的重要事项如实公布于众"⟩
theorem rule_d9248bd9d7f8_3 (e : Review) :
    assess check_d9248bd9d7f8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d9248bd9d7f8_3.term = .yes ∧
      ((e.description check_d9248bd9d7f8_3.meaning = .yes ∧ e.usage check_d9248bd9d7f8_3.term = .no) ∨
       (e.description check_d9248bd9d7f8_3.meaning = .no ∧ e.usage check_d9248bd9d7f8_3.term = .yes)) :=
  conflict_iff check_d9248bd9d7f8_3 e
example : tests check_d9248bd9d7f8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
