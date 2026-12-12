import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第五条（节选）　市、区人民政府应当加强对停车场建设和管理工作的组织领导，
加强工作
-/
def check_eda5b6702c72_5 : Rule := ⟨"市、区人民政府", .strengthen, "对停车场建设和管理工作的组织领导"⟩
theorem rule_eda5b6702c72_5 (e : Evidence) :
    review check_eda5b6702c72_5 e = .missing ↔ gap check_eda5b6702c72_5 e :=
  gap_iff check_eda5b6702c72_5 e
example : tests check_eda5b6702c72_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府应当开展农村公路法律、法规和爱路护路宣传教育。
开展活动
-/
def check_755d4a1cd18f_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府", .conduct, "农村公路法律、法规和爱路护路宣传教育"⟩
theorem rule_755d4a1cd18f_6 (e : Evidence) :
    review check_755d4a1cd18f_6 e = .missing ↔ gap check_755d4a1cd18f_6 e :=
  gap_iff check_755d4a1cd18f_6 e
example : tests check_755d4a1cd18f_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当组织对本行政区域内府澴河流域水质不达标的河段和湖泊进行治理和生态修复。
组织活动
-/
def check_8876d6ab3c17_33 : Rule := ⟨"市、县（市、区）人民政府", .organize, "对本行政区域内府澴河流域水质不达标的河段和湖泊进行治理和生态修复"⟩
theorem rule_8876d6ab3c17_33 (e : Evidence) :
    review check_8876d6ab3c17_33 e = .missing ↔ gap check_8876d6ab3c17_33 e :=
  gap_iff check_8876d6ab3c17_33 e
example : tests check_8876d6ab3c17_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加强对府澴河流域湿地的保护和管理，
加强工作
-/
def check_8876d6ab3c17_36 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对府澴河流域湿地的保护和管理"⟩
theorem rule_8876d6ab3c17_36 (e : Evidence) :
    review check_8876d6ab3c17_36 e = .missing ↔ gap check_8876d6ab3c17_36 e :=
  gap_iff check_8876d6ab3c17_36 e
example : tests check_8876d6ab3c17_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第十六条（节选）　城市道路管理部门应当加强非机动车道的巡查和养护，
加强工作
-/
def check_7637e0731276_16 : Rule := ⟨"城市道路管理部门", .strengthen, "非机动车道的巡查和养护"⟩
theorem rule_7637e0731276_16 (e : Evidence) :
    review check_7637e0731276_16 e = .missing ↔ gap check_7637e0731276_16 e :=
  gap_iff check_7637e0731276_16 e
example : tests check_7637e0731276_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
