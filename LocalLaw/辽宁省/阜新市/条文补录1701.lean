import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十二条（节选）　市、县、乡镇人民政府应当加强农村垃圾治理基础设施、场所建设，
加强工作
-/
def check_d37c537ce573_12 : Rule := ⟨"市、县、乡镇人民政府", .strengthen, "农村垃圾治理基础设施、场所建设"⟩
theorem rule_d37c537ce573_12 (e : Evidence) :
    review check_d37c537ce573_12 e = .missing ↔ gap check_d37c537ce573_12 e :=
  gap_iff check_d37c537ce573_12 e
example : tests check_d37c537ce573_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十八条（节选）　市、县人民政府及有关部门应当加强对河道、水库、堤防、闸坝、泵站等防洪设施建设，
加强工作
-/
def check_8191661c3847_18 : Rule := ⟨"市、县人民政府及有关部门", .strengthen, "对河道、水库、堤防、闸坝、泵站等防洪设施建设"⟩
theorem rule_8191661c3847_18 (e : Evidence) :
    review check_8191661c3847_18 e = .missing ↔ gap check_8191661c3847_18 e :=
  gap_iff check_8191661c3847_18 e
example : tests check_8191661c3847_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第九条（节选）　温泉水资源保护区所在地的县、区人民政府应当加强污水集中处理设施和配套管网建设。
加强工作
-/
def check_690f2cf3bbcb_9 : Rule := ⟨"温泉水资源保护区所在地的县、区人民政府", .strengthen, "污水集中处理设施和配套管网建设"⟩
theorem rule_690f2cf3bbcb_9 (e : Evidence) :
    review check_690f2cf3bbcb_9 e = .missing ↔ gap check_690f2cf3bbcb_9 e :=
  gap_iff check_690f2cf3bbcb_9 e
example : tests check_690f2cf3bbcb_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十八条（节选）　市、细河流域县人民政府应当加强细河流域河道岸线管理与保护，
加强工作
-/
def check_99b2301e1739_28 : Rule := ⟨"市、细河流域县人民政府", .strengthen, "细河流域河道岸线管理与保护"⟩
theorem rule_99b2301e1739_28 (e : Evidence) :
    review check_99b2301e1739_28 e = .missing ↔ gap check_99b2301e1739_28 e :=
  gap_iff check_99b2301e1739_28 e
example : tests check_99b2301e1739_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
