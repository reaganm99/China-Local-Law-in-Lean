import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十条（节选）　市、县（区）人民政府应当加强社会工作、金融、法治、自然资源、生态环境、文化艺术、应急管理、防灾减灾、知识产权等领域的人才培养开发。
加强工作
-/
def check_f33efc3ecf96_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "社会工作、金融、法治、自然资源、生态环境、文化艺术、应急管理、防灾减灾、知识产权等领域的人才培养开发"⟩
theorem rule_f33efc3ecf96_20 (e : Evidence) :
    review check_f33efc3ecf96_20 e = .missing ↔ gap check_f33efc3ecf96_20 e :=
  gap_iff check_f33efc3ecf96_20 e
example : tests check_f33efc3ecf96_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十七条（节选）　市、县（区）人民政府应当加强农村分布式可再生能源开发利用，
加强工作
-/
def check_efb98bcf45d6_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "农村分布式可再生能源开发利用"⟩
theorem rule_efb98bcf45d6_17 (e : Evidence) :
    review check_efb98bcf45d6_17 e = .missing ↔ gap check_efb98bcf45d6_17 e :=
  gap_iff check_efb98bcf45d6_17 e
example : tests check_efb98bcf45d6_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强领导、组织和协调，
加强工作
-/
def check_efb98bcf45d6_21 : Rule := ⟨"市、县（区）人民政府", .strengthen, "领导、组织和协调"⟩
theorem rule_efb98bcf45d6_21 (e : Evidence) :
    review check_efb98bcf45d6_21 e = .missing ↔ gap check_efb98bcf45d6_21 e :=
  gap_iff check_efb98bcf45d6_21 e
example : tests check_efb98bcf45d6_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第五条（节选）　市、县（区）人民政府应当加强对恐龙地质遗迹的保护，
加强工作
-/
def check_ba3344b437b2_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对恐龙地质遗迹的保护"⟩
theorem rule_ba3344b437b2_5 (e : Evidence) :
    review check_ba3344b437b2_5 e = .missing ↔ gap check_ba3344b437b2_5 e :=
  gap_iff check_ba3344b437b2_5 e
example : tests check_ba3344b437b2_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十三条（节选）　市、相关县（区）人民政府应当加强新丰江水库集水区域人工影响天气作业基础设施建设，
加强工作
-/
def check_55b6f8f85cc9_13 : Rule := ⟨"市、相关县（区）人民政府", .strengthen, "新丰江水库集水区域人工影响天气作业基础设施建设"⟩
theorem rule_55b6f8f85cc9_13 (e : Evidence) :
    review check_55b6f8f85cc9_13 e = .missing ↔ gap check_55b6f8f85cc9_13 e :=
  gap_iff check_55b6f8f85cc9_13 e
example : tests check_55b6f8f85cc9_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十二条（节选）　市、相关县（区）人民政府应当加强新丰江水库集水区域矿区生态修复的统筹和监督工作，
加强工作
-/
def check_55b6f8f85cc9_22 : Rule := ⟨"市、相关县（区）人民政府", .strengthen, "新丰江水库集水区域矿区生态修复的统筹和监督工作"⟩
theorem rule_55b6f8f85cc9_22 (e : Evidence) :
    review check_55b6f8f85cc9_22 e = .missing ↔ gap check_55b6f8f85cc9_22 e :=
  gap_iff check_55b6f8f85cc9_22 e
example : tests check_55b6f8f85cc9_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十二条（节选）　应急避难场所管理单位应当加强维护和管理，
加强工作
-/
def check_6d983bd94006_32 : Rule := ⟨"应急避难场所管理单位", .strengthen, "维护和管理"⟩
theorem rule_6d983bd94006_32 (e : Evidence) :
    review check_6d983bd94006_32 e = .missing ↔ gap check_6d983bd94006_32 e :=
  gap_iff check_6d983bd94006_32 e
example : tests check_6d983bd94006_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十三条（节选）　市、县（区）人民政府应当组织编制暴雨监测和预警设施规划，
组织活动
-/
def check_6d983bd94006_33 : Rule := ⟨"市、县（区）人民政府", .organize, "编制暴雨监测和预警设施规划"⟩
theorem rule_6d983bd94006_33 (e : Evidence) :
    review check_6d983bd94006_33 e = .missing ↔ gap check_6d983bd94006_33 e :=
  gap_iff check_6d983bd94006_33 e
example : tests check_6d983bd94006_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
