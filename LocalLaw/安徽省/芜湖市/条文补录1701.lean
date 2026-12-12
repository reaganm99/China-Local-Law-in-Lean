import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第七条（节选）　市、县（市）区人民政府及有关部门应当加强优化营商环境宣传，
加强工作
-/
def check_8ab36ce845a7_7 : Rule := ⟨"市、县（市）区人民政府及有关部门", .strengthen, "优化营商环境宣传"⟩
theorem rule_8ab36ce845a7_7 (e : Evidence) :
    review check_8ab36ce845a7_7 e = .missing ↔ gap check_8ab36ce845a7_7 e :=
  gap_iff check_8ab36ce845a7_7 e
example : tests check_8ab36ce845a7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_4442d830991b_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_4442d830991b_4 (e : Evidence) :
    review check_4442d830991b_4 e = .missing ↔ gap check_4442d830991b_4 e :=
  gap_iff check_4442d830991b_4 e
example : tests check_4442d830991b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第九条（节选）　市、县（市）区人民政府及其有关部门应当加强城市地下综合管廊的监督管理。
加强工作
-/
def check_f4b7ae0af577_9 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "城市地下综合管廊的监督管理"⟩
theorem rule_f4b7ae0af577_9 (e : Evidence) :
    review check_f4b7ae0af577_9 e = .missing ↔ gap check_f4b7ae0af577_9 e :=
  gap_iff check_f4b7ae0af577_9 e
example : tests check_f4b7ae0af577_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第十七条（节选）　市、县（市）区人民政府及相关行政管理部门应当开展违法建设的源头治理，
开展活动
-/
def check_f4b7ae0af577_17 : Rule := ⟨"市、县（市）区人民政府及相关行政管理部门", .conduct, "违法建设的源头治理"⟩
theorem rule_f4b7ae0af577_17 (e : Evidence) :
    review check_f4b7ae0af577_17 e = .missing ↔ gap check_f4b7ae0af577_17 e :=
  gap_iff check_f4b7ae0af577_17 e
example : tests check_f4b7ae0af577_17 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十二条（节选）　公安机关交通管理、城市管理等部门应当加强支路、街巷和临街建筑后退红线区域内的停车管理，
加强工作
-/
def check_f4b7ae0af577_22 : Rule := ⟨"公安机关交通管理、城市管理等部门", .strengthen, "支路、街巷和临街建筑后退红线区域内的停车管理"⟩
theorem rule_f4b7ae0af577_22 (e : Evidence) :
    review check_f4b7ae0af577_22 e = .missing ↔ gap check_f4b7ae0af577_22 e :=
  gap_iff check_f4b7ae0af577_22 e
example : tests check_f4b7ae0af577_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十二条（节选）　市、县（市）区人民政府及有关部门应当加强行人过街设施、公共停车场、公共厕所等基础设施的规划、建设和管理，
加强工作
-/
def check_aa450d498e0e_22 : Rule := ⟨"市、县（市）区人民政府及有关部门", .strengthen, "行人过街设施、公共停车场、公共厕所等基础设施的规划、建设和管理"⟩
theorem rule_aa450d498e0e_22 (e : Evidence) :
    review check_aa450d498e0e_22 e = .missing ↔ gap check_aa450d498e0e_22 e :=
  gap_iff check_aa450d498e0e_22 e
example : tests check_aa450d498e0e_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对河道管理工作的领导，
加强工作
-/
def check_f9994dfa1545_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对河道管理工作的领导"⟩
theorem rule_f9994dfa1545_4 (e : Evidence) :
    review check_f9994dfa1545_4 e = .missing ↔ gap check_f9994dfa1545_4 e :=
  gap_iff check_f9994dfa1545_4 e
example : tests check_f9994dfa1545_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十九条（节选）　市、县（市）区人民政府应当加强对具有重要历史文化价值河道的保护，
加强工作
-/
def check_f9994dfa1545_19 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对具有重要历史文化价值河道的保护"⟩
theorem rule_f9994dfa1545_19 (e : Evidence) :
    review check_f9994dfa1545_19 e = .missing ↔ gap check_f9994dfa1545_19 e :=
  gap_iff check_f9994dfa1545_19 e
example : tests check_f9994dfa1545_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对海绵城市建设管理工作的领导，
加强工作
-/
def check_20a3838f59d5_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对海绵城市建设管理工作的领导"⟩
theorem rule_20a3838f59d5_4 (e : Evidence) :
    review check_20a3838f59d5_4 e = .missing ↔ gap check_20a3838f59d5_4 e :=
  gap_iff check_20a3838f59d5_4 e
example : tests check_20a3838f59d5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第八条（节选）　市、县（市）住房和城乡建设部门应当组织编制海绵城市专项规划，
组织活动
-/
def check_20a3838f59d5_8 : Rule := ⟨"市、县（市）住房和城乡建设部门", .organize, "编制海绵城市专项规划"⟩
theorem rule_20a3838f59d5_8 (e : Evidence) :
    review check_20a3838f59d5_8 e = .missing ↔ gap check_20a3838f59d5_8 e :=
  gap_iff check_20a3838f59d5_8 e
example : tests check_20a3838f59d5_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第十一条（节选）　心理健康服务机构和精神卫生医疗机构应当加强心理健康科普宣传和精神卫生教育，
加强工作
-/
def check_01d12d6e9bbe_11 : Rule := ⟨"心理健康服务机构和精神卫生医疗机构", .strengthen, "心理健康科普宣传和精神卫生教育"⟩
theorem rule_01d12d6e9bbe_11 (e : Evidence) :
    review check_01d12d6e9bbe_11 e = .missing ↔ gap check_01d12d6e9bbe_11 e :=
  gap_iff check_01d12d6e9bbe_11 e
example : tests check_01d12d6e9bbe_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内电梯安全工作的领导，
加强工作
-/
def check_6ff06faa899d_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内电梯安全工作的领导"⟩
theorem rule_6ff06faa899d_4 (e : Evidence) :
    review check_6ff06faa899d_4 e = .missing ↔ gap check_6ff06faa899d_4 e :=
  gap_iff check_6ff06faa899d_4 e
example : tests check_6ff06faa899d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
