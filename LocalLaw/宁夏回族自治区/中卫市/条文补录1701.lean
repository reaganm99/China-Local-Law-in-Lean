import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第五条（节选）　市、县（区）人民政府应当加强对停车场管理工作的组织领导，
加强工作
-/
def check_be880f346a46_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对停车场管理工作的组织领导"⟩
theorem rule_be880f346a46_5 (e : Evidence) :
    review check_be880f346a46_5 e = .missing ↔ gap check_be880f346a46_5 e :=
  gap_iff check_be880f346a46_5 e
example : tests check_be880f346a46_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第三十四条（节选）　城市管理、公安交管部门应当加强对停车场的日常监督管理，
加强工作
-/
def check_be880f346a46_34 : Rule := ⟨"城市管理、公安交管部门", .strengthen, "对停车场的日常监督管理"⟩
theorem rule_be880f346a46_34 (e : Evidence) :
    review check_be880f346a46_34 e = .missing ↔ gap check_be880f346a46_34 e :=
  gap_iff check_be880f346a46_34 e
example : tests check_be880f346a46_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第二十六条（节选）　卫生健康行政主管部门应当加强对二次供水水质的卫生安全监督，
加强工作
-/
def check_c4b1c1c3b9c8_26 : Rule := ⟨"卫生健康行政主管部门", .strengthen, "对二次供水水质的卫生安全监督"⟩
theorem rule_c4b1c1c3b9c8_26 (e : Evidence) :
    review check_c4b1c1c3b9c8_26 e = .missing ↔ gap check_c4b1c1c3b9c8_26 e :=
  gap_iff check_c4b1c1c3b9c8_26 e
example : tests check_c4b1c1c3b9c8_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第五条（节选）　市、县（区）人民政府应当加强对清水河流域保护管理的组织领导，
加强工作
-/
def check_0c516cd0c8c6_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对清水河流域保护管理的组织领导"⟩
theorem rule_0c516cd0c8c6_5 (e : Evidence) :
    review check_0c516cd0c8c6_5 e = .missing ↔ gap check_0c516cd0c8c6_5 e :=
  gap_iff check_0c516cd0c8c6_5 e
example : tests check_0c516cd0c8c6_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十二条（节选）　市、县（区）人民政府应当加强清水河生态用水保障，
加强工作
-/
def check_0c516cd0c8c6_12 : Rule := ⟨"市、县（区）人民政府", .strengthen, "清水河生态用水保障"⟩
theorem rule_0c516cd0c8c6_12 (e : Evidence) :
    review check_0c516cd0c8c6_12 e = .missing ↔ gap check_0c516cd0c8c6_12 e :=
  gap_iff check_0c516cd0c8c6_12 e
example : tests check_0c516cd0c8c6_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当加强农业面源污染防治，
加强工作
-/
def check_0c516cd0c8c6_15 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "农业面源污染防治"⟩
theorem rule_0c516cd0c8c6_15 (e : Evidence) :
    review check_0c516cd0c8c6_15 e = .missing ↔ gap check_0c516cd0c8c6_15 e :=
  gap_iff check_0c516cd0c8c6_15 e
example : tests check_0c516cd0c8c6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十七条（节选）　市、县（区）人民政府应当加强城乡污水集中处理设施、固体废物处置设施的建设和运行维护，
加强工作
-/
def check_0c516cd0c8c6_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城乡污水集中处理设施、固体废物处置设施的建设和运行维护"⟩
theorem rule_0c516cd0c8c6_17 (e : Evidence) :
    review check_0c516cd0c8c6_17 e = .missing ↔ gap check_0c516cd0c8c6_17 e :=
  gap_iff check_0c516cd0c8c6_17 e
example : tests check_0c516cd0c8c6_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十八条（节选）　市、县（区）人民政府应当加强湿地野生动植物保护宣传教育，
加强工作
-/
def check_cbccb66906a4_18 : Rule := ⟨"市、县（区）人民政府", .strengthen, "湿地野生动植物保护宣传教育"⟩
theorem rule_cbccb66906a4_18 (e : Evidence) :
    review check_cbccb66906a4_18 e = .missing ↔ gap check_cbccb66906a4_18 e :=
  gap_iff check_cbccb66906a4_18 e
example : tests check_cbccb66906a4_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十条（节选）　市、县（区）人民政府应当加强黄河中卫段湿地保护与修复、入黄排水沟综合治理、湿地动植物资源保护。
加强工作
-/
def check_cbccb66906a4_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "黄河中卫段湿地保护与修复、入黄排水沟综合治理、湿地动植物资源保护"⟩
theorem rule_cbccb66906a4_20 (e : Evidence) :
    review check_cbccb66906a4_20 e = .missing ↔ gap check_cbccb66906a4_20 e :=
  gap_iff check_cbccb66906a4_20 e
example : tests check_cbccb66906a4_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十四条（节选）　自然资源主管部门应当加强对湿地管护责任单位的监督管理。
加强工作
-/
def check_cbccb66906a4_24 : Rule := ⟨"自然资源主管部门", .strengthen, "对湿地管护责任单位的监督管理"⟩
theorem rule_cbccb66906a4_24 (e : Evidence) :
    review check_cbccb66906a4_24 e = .missing ↔ gap check_cbccb66906a4_24 e :=
  gap_iff check_cbccb66906a4_24 e
example : tests check_cbccb66906a4_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
