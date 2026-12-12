import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第五条（节选）　市、县（市、区）人民政府发展改革、科技、民政、财政、自然资源、住房和城乡建设、农业农村等部门应当按照各自职责，共同做好全民阅读促进相关工作。
职责分工事项
-/
def check_e2026add92f2_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府发展改革、科技、民政、财政、自然资源、住房和城乡建设、农业农村等部门", "共同做好全民阅读促进相关工作"⟩
theorem rule_e2026add92f2_5 (x : Record) :
    assess check_e2026add92f2_5 x = .missing ↔
      x.inScope check_e2026add92f2_5.office check_e2026add92f2_5.matter = .yes ∧
      allocation check_e2026add92f2_5 x = .yes ∧ x.performed check_e2026add92f2_5.office check_e2026add92f2_5.matter = .no :=
  missing_iff _ _
example : tests check_e2026add92f2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会和常务委员会有关工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_2a8025cadf57_19 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会和常务委员会有关工作机构", "组织实施"⟩
theorem rule_2a8025cadf57_19 (x : Record) :
    assess check_2a8025cadf57_19 x = .missing ↔
      x.inScope check_2a8025cadf57_19.office check_2a8025cadf57_19.matter = .yes ∧
      allocation check_2a8025cadf57_19 x = .yes ∧ x.performed check_2a8025cadf57_19.office check_2a8025cadf57_19.matter = .no :=
  missing_iff _ _
example : tests check_2a8025cadf57_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第四条（节选）　市人民政府住房城乡建设主管部门负责本行政区域内市容和环境卫生管理工作的组织、协调、指导和监督。
直接负责事项
-/
def check_00aef399f7f7_4 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "本行政区域内市容和环境卫生管理工作的组织、协调、指导和监督"⟩
theorem rule_00aef399f7f7_4 (x : Record) :
    assess check_00aef399f7f7_4 x = .missing ↔
      x.inScope check_00aef399f7f7_4.office check_00aef399f7f7_4.matter = .yes ∧
      allocation check_00aef399f7f7_4 x = .yes ∧ x.performed check_00aef399f7f7_4.office check_00aef399f7f7_4.matter = .no :=
  missing_iff _ _
example : tests check_00aef399f7f7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第四条（节选）　发展改革、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、应急管理、林业等部门按照各自职责，做好工业园区的相关工作。
职责分工事项
-/
def check_116f64bd05ae_4 : Rule := ⟨.allocated, "发展改革、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、应急管理、林业等部门", "做好工业园区的相关工作"⟩
theorem rule_116f64bd05ae_4 (x : Record) :
    assess check_116f64bd05ae_4 x = .missing ↔
      x.inScope check_116f64bd05ae_4.office check_116f64bd05ae_4.matter = .yes ∧
      allocation check_116f64bd05ae_4 x = .yes ∧ x.performed check_116f64bd05ae_4.office check_116f64bd05ae_4.matter = .no :=
  missing_iff _ _
example : tests check_116f64bd05ae_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四条（节选）　市、县（市、区）人民政府其他有关部门在各自的职责范围内负责排水与污水处理监督管理的相关工作。
职责分工事项
-/
def check_a17d194bf51c_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "负责排水与污水处理监督管理的相关工作"⟩
theorem rule_a17d194bf51c_4 (x : Record) :
    assess check_a17d194bf51c_4 x = .missing ↔
      x.inScope check_a17d194bf51c_4.office check_a17d194bf51c_4.matter = .yes ∧
      allocation check_a17d194bf51c_4 x = .yes ∧ x.performed check_a17d194bf51c_4.office check_a17d194bf51c_4.matter = .no :=
  missing_iff _ _
example : tests check_a17d194bf51c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五条（节选）　自然资源主管部门负责本行政区域内村庄规划管理工作。
直接负责事项
-/
def check_598401ebae92_5 : Rule := ⟨.direct, "自然资源主管部门", "本行政区域内村庄规划管理工作"⟩
theorem rule_598401ebae92_5 (x : Record) :
    assess check_598401ebae92_5 x = .missing ↔
      x.inScope check_598401ebae92_5.office check_598401ebae92_5.matter = .yes ∧
      allocation check_598401ebae92_5 x = .yes ∧ x.performed check_598401ebae92_5.office check_598401ebae92_5.matter = .no :=
  missing_iff _ _
example : tests check_598401ebae92_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第六条（节选）　镇人民政府负责本区域内村庄规划的组织编制、实施和村庄建设的监督管理等工作。
直接负责事项
-/
def check_598401ebae92_6 : Rule := ⟨.direct, "镇人民政府", "本区域内村庄规划的组织编制、实施和村庄建设的监督管理等工作"⟩
theorem rule_598401ebae92_6 (x : Record) :
    assess check_598401ebae92_6 x = .missing ↔
      x.inScope check_598401ebae92_6.office check_598401ebae92_6.matter = .yes ∧
      allocation check_598401ebae92_6 x = .yes ∧ x.performed check_598401ebae92_6.office check_598401ebae92_6.matter = .no :=
  missing_iff _ _
example : tests check_598401ebae92_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第四条（节选）　农业农村主管部门负责指导本行政区域内农村生活垃圾分类工作和村庄保洁长效机制建设。
直接负责事项
-/
def check_00da94801d25_4 : Rule := ⟨.direct, "农业农村主管部门", "指导本行政区域内农村生活垃圾分类工作和村庄保洁长效机制建设"⟩
theorem rule_00da94801d25_4 (x : Record) :
    assess check_00da94801d25_4 x = .missing ↔
      x.inScope check_00da94801d25_4.office check_00da94801d25_4.matter = .yes ∧
      allocation check_00da94801d25_4 x = .yes ∧ x.performed check_00da94801d25_4.office check_00da94801d25_4.matter = .no :=
  missing_iff _ _
example : tests check_00da94801d25_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第二十五条（节选）　市、县（市、区）人民政府负责对农村生活垃圾管理的经费保障。
直接负责事项
-/
def check_00da94801d25_25 : Rule := ⟨.direct, "市、县（市、区）人民政府", "对农村生活垃圾管理的经费保障"⟩
theorem rule_00da94801d25_25 (x : Record) :
    assess check_00da94801d25_25 x = .missing ↔
      x.inScope check_00da94801d25_25.office check_00da94801d25_25.matter = .yes ∧
      allocation check_00da94801d25_25 x = .yes ∧ x.performed check_00da94801d25_25.office check_00da94801d25_25.matter = .no :=
  missing_iff _ _
example : tests check_00da94801d25_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第五条（节选）　市、县（市、区）人民政府生态环境主管部门负责畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_212ff0d5ddb7_5 : Rule := ⟨.direct, "市、县（市、区）人民政府生态环境主管部门", "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_212ff0d5ddb7_5 (x : Record) :
    assess check_212ff0d5ddb7_5 x = .missing ↔
      x.inScope check_212ff0d5ddb7_5.office check_212ff0d5ddb7_5.matter = .yes ∧
      allocation check_212ff0d5ddb7_5 x = .yes ∧ x.performed check_212ff0d5ddb7_5.office check_212ff0d5ddb7_5.matter = .no :=
  missing_iff _ _
example : tests check_212ff0d5ddb7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第五条（节选）　发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、林业、应急管理等有关部门应当按照各自职责做好磨刀山遗址保护相关工作。
职责分工事项
-/
def check_ff5339fdfd24_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、林业、应急管理等有关部门", "做好磨刀山遗址保护相关工作"⟩
theorem rule_ff5339fdfd24_5 (x : Record) :
    assess check_ff5339fdfd24_5 x = .missing ↔
      x.inScope check_ff5339fdfd24_5.office check_ff5339fdfd24_5.matter = .yes ∧
      allocation check_ff5339fdfd24_5 x = .yes ∧ x.performed check_ff5339fdfd24_5.office check_ff5339fdfd24_5.matter = .no :=
  missing_iff _ _
example : tests check_ff5339fdfd24_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第三十一条（节选）　市、郁南县人民政府农业农村、市场监督管理等部门按照各自职责负责郁南无核黄皮质量安全的监督管理工作。
职责分工事项
-/
def check_1f38f23d24cc_31 : Rule := ⟨.allocated, "市、郁南县人民政府农业农村、市场监督管理等部门", "负责郁南无核黄皮质量安全的监督管理工作"⟩
theorem rule_1f38f23d24cc_31 (x : Record) :
    assess check_1f38f23d24cc_31 x = .missing ↔
      x.inScope check_1f38f23d24cc_31.office check_1f38f23d24cc_31.matter = .yes ∧
      allocation check_1f38f23d24cc_31 x = .yes ∧ x.performed check_1f38f23d24cc_31.office check_1f38f23d24cc_31.matter = .no :=
  missing_iff _ _
example : tests check_1f38f23d24cc_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
