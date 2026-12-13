import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二十八条（节选）　本条例所称地下水，是指蕴藏于地表以下的水体（含地热水、矿泉水）。
本法规术语与完整定义的双向比对
-/
def check_dbaa281283b3_28 : Rule :=
  ⟨"地下水", "蕴藏于地表以下的水体（含地热水、矿泉水）"⟩
theorem rule_dbaa281283b3_28 (e : Review) :
    assess check_dbaa281283b3_28 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dbaa281283b3_28.term = .yes ∧
      ((e.description check_dbaa281283b3_28.meaning = .yes ∧ e.usage check_dbaa281283b3_28.term = .no) ∨
       (e.description check_dbaa281283b3_28.meaning = .no ∧ e.usage check_dbaa281283b3_28.term = .yes)) :=
  conflict_iff check_dbaa281283b3_28 e
example : tests check_dbaa281283b3_28 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第三条（节选）　本条例所称的电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能，符合国家安全技术标准的两轮自行车。
本法规术语与完整定义的双向比对
-/
def check_9360361b7127_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能，符合国家安全技术标准的两轮自行车"⟩
theorem rule_9360361b7127_3 (e : Review) :
    assess check_9360361b7127_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9360361b7127_3.term = .yes ∧
      ((e.description check_9360361b7127_3.meaning = .yes ∧ e.usage check_9360361b7127_3.term = .no) ∨
       (e.description check_9360361b7127_3.meaning = .no ∧ e.usage check_9360361b7127_3.term = .yes)) :=
  conflict_iff check_9360361b7127_3 e
example : tests check_9360361b7127_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
