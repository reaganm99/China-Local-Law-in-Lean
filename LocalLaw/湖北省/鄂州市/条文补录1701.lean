import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十五条（节选）　公安机关应当加强对犬类留检场所的指导和监管，
加强工作
-/
def check_ed78a2cbabdc_25 : Rule := ⟨"公安机关", .strengthen, "对犬类留检场所的指导和监管"⟩
theorem rule_ed78a2cbabdc_25 (e : Evidence) :
    review check_ed78a2cbabdc_25 e = .missing ↔ gap check_ed78a2cbabdc_25 e :=
  gap_iff check_ed78a2cbabdc_25 e
example : tests check_ed78a2cbabdc_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第二十四条（节选）　公安交通管理、交通运输管理等行政主管部门应当加强道路视频监控系统建设，
加强工作
-/
def check_abfb1bdaf2ed_24 : Rule := ⟨"公安交通管理、交通运输管理等行政主管部门", .strengthen, "道路视频监控系统建设"⟩
theorem rule_abfb1bdaf2ed_24 (e : Evidence) :
    review check_abfb1bdaf2ed_24 e = .missing ↔ gap check_abfb1bdaf2ed_24 e :=
  gap_iff check_abfb1bdaf2ed_24 e
example : tests check_abfb1bdaf2ed_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第二十八条（节选）　市、区人民政府应当加强湖岸保护，
加强工作
-/
def check_2def3514f422_28 : Rule := ⟨"市、区人民政府", .strengthen, "湖岸保护"⟩
theorem rule_2def3514f422_28 (e : Evidence) :
    review check_2def3514f422_28 e = .missing ↔ gap check_2def3514f422_28 e :=
  gap_iff check_2def3514f422_28 e
example : tests check_2def3514f422_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第四十四条（节选）　社区、村（居）民委员会应当组织村（居）民积极参与湖泊保护工作，
组织活动
-/
def check_2def3514f422_44 : Rule := ⟨"社区、村（居）民委员会", .organize, "村（居）民积极参与湖泊保护工作"⟩
theorem rule_2def3514f422_44 (e : Evidence) :
    review check_2def3514f422_44 e = .missing ↔ gap check_2def3514f422_44 e :=
  gap_iff check_2def3514f422_44 e
example : tests check_2def3514f422_44 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十五条（节选）　市、区人民政府应当加强航空物流产业生态圈培育，
加强工作
-/
def check_f56d63836b01_15 : Rule := ⟨"市、区人民政府", .strengthen, "航空物流产业生态圈培育"⟩
theorem rule_f56d63836b01_15 (e : Evidence) :
    review check_f56d63836b01_15 e = .missing ↔ gap check_f56d63836b01_15 e :=
  gap_iff check_f56d63836b01_15 e
example : tests check_f56d63836b01_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第七条（节选）　市、区人民政府应当组织开展长港河保护的宣传教育活动，
组织开展活动
-/
def check_749cfb72197b_7 : Rule := ⟨"市、区人民政府", .organizeConduct, "长港河保护的宣传教育活动"⟩
theorem rule_749cfb72197b_7 (e : Evidence) :
    review check_749cfb72197b_7 e = .missing ↔ gap check_749cfb72197b_7 e :=
  gap_iff check_749cfb72197b_7 e
example : tests check_749cfb72197b_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十二条（节选）　市、区人民政府应当组织相关主管部门做好本行政区域内河道水系、水域状况、开发利用等基础情况调查工作。
组织活动
-/
def check_749cfb72197b_32 : Rule := ⟨"市、区人民政府", .organize, "相关主管部门做好本行政区域内河道水系、水域状况、开发利用等基础情况调查工作"⟩
theorem rule_749cfb72197b_32 (e : Evidence) :
    review check_749cfb72197b_32 e = .missing ↔ gap check_749cfb72197b_32 e :=
  gap_iff check_749cfb72197b_32 e
example : tests check_749cfb72197b_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
