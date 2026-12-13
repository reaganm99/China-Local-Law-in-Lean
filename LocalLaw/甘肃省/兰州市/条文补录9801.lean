import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十二条（节选）　热费由供热单位向热用户收取。
办理事项与权限核对
-/
def check_196f303b1151_32 : Rule :=
  ⟨"热费", "供热单位", none, "向热用户收取", false⟩
theorem rule_196f303b1151_32 (e : Evidence) :
    review check_196f303b1151_32 e = seen check_196f303b1151_32 ↔
    e.scope check_196f303b1151_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_196f303b1151_32.principal = .yes ∧ e.competent check_196f303b1151_32.principal check_196f303b1151_32.act = .yes ∧
    partnerStatus check_196f303b1151_32 e = .yes ∧ e.recorded check_196f303b1151_32.act = .yes :=
  seen_iff check_196f303b1151_32 e
example : tests check_196f303b1151_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十四条（节选）　义务栽植的树木，由林权所有单位按照有关法律、法规和规章负责管护。
办理事项与权限核对
-/
def check_dfee331216e8_14 : Rule :=
  ⟨"义务栽植的树木，", "林权所有单位", none, "按照有关法律、法规和规章负责管护", false⟩
theorem rule_dfee331216e8_14 (e : Evidence) :
    review check_dfee331216e8_14 e = seen check_dfee331216e8_14 ↔
    e.scope check_dfee331216e8_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dfee331216e8_14.principal = .yes ∧ e.competent check_dfee331216e8_14.principal check_dfee331216e8_14.act = .yes ∧
    partnerStatus check_dfee331216e8_14 e = .yes ∧ e.recorded check_dfee331216e8_14.act = .yes :=
  seen_iff check_dfee331216e8_14 e
example : tests check_dfee331216e8_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十条（节选）　经一次常务委员会会议审议即交付表决的法规案，在全体会议上听取提案人的说明和法制委员会的审议结果报告，由分组会议进行审议。
办理事项与权限核对
-/
def check_e40e3e9871ba_40 : Rule :=
  ⟨"经一次常务委员会会议审议即交付表决的法规案，在全体会议上听取提案人的说明和法制委员会的审议结果报告，", "分组会议", none, "进行审议", false⟩
theorem rule_e40e3e9871ba_40 (e : Evidence) :
    review check_e40e3e9871ba_40 e = seen check_e40e3e9871ba_40 ↔
    e.scope check_e40e3e9871ba_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e40e3e9871ba_40.principal = .yes ∧ e.competent check_e40e3e9871ba_40.principal check_e40e3e9871ba_40.act = .yes ∧
    partnerStatus check_e40e3e9871ba_40 e = .yes ∧ e.recorded check_e40e3e9871ba_40.act = .yes :=
  seen_iff check_e40e3e9871ba_40 e
example : tests check_e40e3e9871ba_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第五条（节选）　具体审查程序、批准权限和核发办法，由市人民政府规定。
办理事项与权限核对
-/
def check_b7995debe37b_5 : Rule :=
  ⟨"具体审查程序、批准权限和核发办法，", "市人民政府", none, "规定", false⟩
theorem rule_b7995debe37b_5 (e : Evidence) :
    review check_b7995debe37b_5 e = seen check_b7995debe37b_5 ↔
    e.scope check_b7995debe37b_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b7995debe37b_5.principal = .yes ∧ e.competent check_b7995debe37b_5.principal check_b7995debe37b_5.act = .yes ∧
    partnerStatus check_b7995debe37b_5 e = .yes ∧ e.recorded check_b7995debe37b_5.act = .yes :=
  seen_iff check_b7995debe37b_5 e
example : tests check_b7995debe37b_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第九条（节选）　航道和港口的建设及各类设施的设置由市交通运输主管部门按照规划统一审批和管理。
办理事项与权限核对
-/
def check_4f5ac9f18c67_9 : Rule :=
  ⟨"航道和港口的建设及各类设施的设置", "市交通运输主管部门", none, "按照规划统一审批和管理", false⟩
theorem rule_4f5ac9f18c67_9 (e : Evidence) :
    review check_4f5ac9f18c67_9 e = seen check_4f5ac9f18c67_9 ↔
    e.scope check_4f5ac9f18c67_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4f5ac9f18c67_9.principal = .yes ∧ e.competent check_4f5ac9f18c67_9.principal check_4f5ac9f18c67_9.act = .yes ∧
    partnerStatus check_4f5ac9f18c67_9 e = .yes ∧ e.recorded check_4f5ac9f18c67_9.act = .yes :=
  seen_iff check_4f5ac9f18c67_9 e
example : tests check_4f5ac9f18c67_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第三条（节选）　高新区是指以发展高新技术产业为目的，由市人民政府根据国务院批复和城市总体规划设立的园区。
办理事项与权限核对
-/
def check_946244cafcce_3 : Rule :=
  ⟨"高新区是指以发展高新技术产业为目的，", "市人民政府", none, "根据国务院批复和城市总体规划设立的园区", false⟩
theorem rule_946244cafcce_3 (e : Evidence) :
    review check_946244cafcce_3 e = seen check_946244cafcce_3 ↔
    e.scope check_946244cafcce_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_946244cafcce_3.principal = .yes ∧ e.competent check_946244cafcce_3.principal check_946244cafcce_3.act = .yes ∧
    partnerStatus check_946244cafcce_3 e = .yes ∧ e.recorded check_946244cafcce_3.act = .yes :=
  seen_iff check_946244cafcce_3 e
example : tests check_946244cafcce_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
