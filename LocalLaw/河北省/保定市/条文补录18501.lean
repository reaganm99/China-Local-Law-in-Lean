import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四十四条（节选）　未经批准，擅自经营高危险性体育项目的，或者高危险性体育项目经营者取得许可证后，不再符合有关规定条件仍经营该体育项目的，由市、县级人民政府体育行政部门按照管理权限责令改正，并依法给予处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_1191758c33a3_44 : Rule :=
  ⟨"未经批准，擅自经营高危险性体育项目的，或者高危险性体育项目经营者取得许可证后，不再符合有关规定条件仍经营该体育项目的", "由市、县级人民政府体育行政部门按照管理权限责令改正，并依法给予处罚", .assignment⟩
theorem rule_1191758c33a3_44 (e : Evidence) :
    applyRule check_1191758c33a3_44 e = result check_1191758c33a3_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1191758c33a3_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1191758c33a3_44.response = .yes :=
  triggered_iff check_1191758c33a3_44 e
example : tests check_1191758c33a3_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十八条（节选）　本条例规定的行政处罚，按照城市管理综合执法规定应当由其他执法主体实施的，依照相关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_58cdca8ade8f_58 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理综合执法规定应当由其他执法主体实施的", "依照相关规定执行", .referral⟩
theorem rule_58cdca8ade8f_58 (e : Evidence) :
    applyRule check_58cdca8ade8f_58 e = result check_58cdca8ade8f_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58cdca8ade8f_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58cdca8ade8f_58.response = .yes :=
  triggered_iff check_58cdca8ade8f_58 e
example : tests check_58cdca8ade8f_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五十条（节选）　违反本条例规定，有下列情形之一的，由邮政管理部门责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_21a3c99fbc5d_50 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的", "由邮政管理部门责令限期改正", .assignment⟩
theorem rule_21a3c99fbc5d_50 (e : Evidence) :
    applyRule check_21a3c99fbc5d_50 e = result check_21a3c99fbc5d_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21a3c99fbc5d_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21a3c99fbc5d_50.response = .yes :=
  triggered_iff check_21a3c99fbc5d_50 e
example : tests check_21a3c99fbc5d_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第三十七条（节选）　违反本条例规定，在河道管理范围内弃置或者倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物的以及堆放阻碍行洪、影响堤防安全的物料的，由市、县级人民政府水行政主管部门责令其纠正违法行为，恢复原状，废弃物、堆放物在一立方米以内的，可以并处五百元罚款；
按条内指引核对完整前件与可选分支
-/
def check_75e68386fdae_37 : Rule :=
  ⟨"违反本条例规定，在河道管理范围内弃置或者倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物的以及堆放阻碍行洪、影响堤防安全的物料的，由市、县级人民政府水行政主管部门责令其纠正违法行为，恢复原状，废弃物、堆放物在一立方米以内的", "可以并处五百元罚款", .option⟩
theorem rule_75e68386fdae_37 (e : Evidence) :
    applyRule check_75e68386fdae_37 e = result check_75e68386fdae_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75e68386fdae_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75e68386fdae_37.response = .yes :=
  triggered_iff check_75e68386fdae_37 e
example : tests check_75e68386fdae_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
