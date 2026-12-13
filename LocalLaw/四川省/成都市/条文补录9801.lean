import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第二十四条（节选）　因特殊情况设置室内吸烟区的具体要求，由市人民政府作出规定。
办理事项与权限核对
-/
def check_c70095156d47_24 : Rule :=
  ⟨"因特殊情况设置室内吸烟区的具体要求，", "市人民政府", none, "作出规定", false⟩
theorem rule_c70095156d47_24 (e : Evidence) :
    review check_c70095156d47_24 e = seen check_c70095156d47_24 ↔
    e.scope check_c70095156d47_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c70095156d47_24.principal = .yes ∧ e.competent check_c70095156d47_24.principal check_c70095156d47_24.act = .yes ∧
    partnerStatus check_c70095156d47_24 e = .yes ∧ e.recorded check_c70095156d47_24.act = .yes :=
  seen_iff check_c70095156d47_24 e
example : tests check_c70095156d47_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十三条（节选）　历史建筑保护建议名录由市房产主管部门提交专家咨询委员会评议后报市人民政府批准、公布。
办理事项与权限核对
-/
def check_25e98c4a04dc_13 : Rule :=
  ⟨"历史建筑保护建议名录", "市房产主管部门", none, "提交专家咨询委员会评议后报市人民政府批准、公布", false⟩
theorem rule_25e98c4a04dc_13 (e : Evidence) :
    review check_25e98c4a04dc_13 e = seen check_25e98c4a04dc_13 ↔
    e.scope check_25e98c4a04dc_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_25e98c4a04dc_13.principal = .yes ∧ e.competent check_25e98c4a04dc_13.principal check_25e98c4a04dc_13.act = .yes ∧
    partnerStatus check_25e98c4a04dc_13 e = .yes ∧ e.recorded check_25e98c4a04dc_13.act = .yes :=
  seen_iff check_25e98c4a04dc_13 e
example : tests check_25e98c4a04dc_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十三条（节选）　宗教活动场所内的文物保护单位，由该场所的管理使用人负责依法对其进行修缮、保养和安全管理，并接受文物、民宗主管部门的监督检查。
办理事项与权限核对
-/
def check_188a14e6b874_23 : Rule :=
  ⟨"宗教活动场所内的文物保护单位，", "该场所的管理使用人", none, "负责依法对其进行修缮、保养和安全管理，并接受文物、民宗主管部门的监督检查", false⟩
theorem rule_188a14e6b874_23 (e : Evidence) :
    review check_188a14e6b874_23 e = seen check_188a14e6b874_23 ↔
    e.scope check_188a14e6b874_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_188a14e6b874_23.principal = .yes ∧ e.competent check_188a14e6b874_23.principal check_188a14e6b874_23.act = .yes ∧
    partnerStatus check_188a14e6b874_23 e = .yes ∧ e.recorded check_188a14e6b874_23.act = .yes :=
  seen_iff check_188a14e6b874_23 e
example : tests check_188a14e6b874_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第十八条（节选）　法律援助机构之间因法律援助事项受理发生争议的，由市法律援助机构决定受理或者依法指定受理。
办理事项与权限核对
-/
def check_05f22fa19209_18 : Rule :=
  ⟨"法律援助机构之间因法律援助事项受理发生争议的，", "市法律援助机构", none, "决定受理或者依法指定受理", false⟩
theorem rule_05f22fa19209_18 (e : Evidence) :
    review check_05f22fa19209_18 e = seen check_05f22fa19209_18 ↔
    e.scope check_05f22fa19209_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_05f22fa19209_18.principal = .yes ∧ e.competent check_05f22fa19209_18.principal check_05f22fa19209_18.act = .yes ∧
    partnerStatus check_05f22fa19209_18 e = .yes ∧ e.recorded check_05f22fa19209_18.act = .yes :=
  seen_iff check_05f22fa19209_18 e
example : tests check_05f22fa19209_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第二十二条（节选）　业主总人数在一百人以内且经全体业主一致同意不设立业主大会的，由业主共同履行业主大会、业主委员会职责。
办理事项与权限核对
-/
def check_82d30cd49249_22 : Rule :=
  ⟨"业主总人数在一百人以内且经全体业主一致同意不设立业主大会的，", "业主", none, "共同履行业主大会、业主委员会职责", false⟩
theorem rule_82d30cd49249_22 (e : Evidence) :
    review check_82d30cd49249_22 e = seen check_82d30cd49249_22 ↔
    e.scope check_82d30cd49249_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_82d30cd49249_22.principal = .yes ∧ e.competent check_82d30cd49249_22.principal check_82d30cd49249_22.act = .yes ∧
    partnerStatus check_82d30cd49249_22 e = .yes ∧ e.recorded check_82d30cd49249_22.act = .yes :=
  seen_iff check_82d30cd49249_22 e
example : tests check_82d30cd49249_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十四条（节选）　当事人逾期未自行拆除的，依法强制拆除，强制拆除费用由当事人承担。
办理事项与权限核对
-/
def check_e581c3678186_34 : Rule :=
  ⟨"当事人逾期未自行拆除的，依法强制拆除，强制拆除费用", "当事人", none, "承担", false⟩
theorem rule_e581c3678186_34 (e : Evidence) :
    review check_e581c3678186_34 e = seen check_e581c3678186_34 ↔
    e.scope check_e581c3678186_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e581c3678186_34.principal = .yes ∧ e.competent check_e581c3678186_34.principal check_e581c3678186_34.act = .yes ∧
    partnerStatus check_e581c3678186_34 e = .yes ∧ e.recorded check_e581c3678186_34.act = .yes :=
  seen_iff check_e581c3678186_34 e
example : tests check_e581c3678186_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
