import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十四条（节选）　市、县（市、区）人民政府及有关部门应当加强对原始凭证缺失无法正常注册登记车辆的监管和专项整治。
加强工作
-/
def check_76077ec60450_14 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "对原始凭证缺失无法正常注册登记车辆的监管和专项整治"⟩
theorem rule_76077ec60450_14 (e : Evidence) :
    review check_76077ec60450_14 e = .missing ↔ gap check_76077ec60450_14 e :=
  gap_iff check_76077ec60450_14 e
example : tests check_76077ec60450_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十五条（节选）　市、县（市、区）人民政府公安交管部门、农业农村部门应当组织开展农村二轮摩托车、三轮摩托车、电动车、拖拉机和联合收割机驾驶人员培训、考试、发证工作。
组织开展活动
-/
def check_76077ec60450_15 : Rule := ⟨"市、县（市、区）人民政府公安交管部门、农业农村部门", .organizeConduct, "农村二轮摩托车、三轮摩托车、电动车、拖拉机和联合收割机驾驶人员培训、考试、发证工作"⟩
theorem rule_76077ec60450_15 (e : Evidence) :
    review check_76077ec60450_15 e = .missing ↔ gap check_76077ec60450_15 e :=
  gap_iff check_76077ec60450_15 e
example : tests check_76077ec60450_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十六条（节选）　市、县（市、区）人民政府有关部门应当加强农机安全检测能力建设。
加强工作
-/
def check_76077ec60450_16 : Rule := ⟨"市、县（市、区）人民政府有关部门", .strengthen, "农机安全检测能力建设"⟩
theorem rule_76077ec60450_16 (e : Evidence) :
    review check_76077ec60450_16 e = .missing ↔ gap check_76077ec60450_16 e :=
  gap_iff check_76077ec60450_16 e
example : tests check_76077ec60450_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十九条（节选）　县（市、区）人民政府应当加强农村道路交通安全治理的车辆物资保障，
加强工作
-/
def check_76077ec60450_19 : Rule := ⟨"县（市、区）人民政府", .strengthen, "农村道路交通安全治理的车辆物资保障"⟩
theorem rule_76077ec60450_19 (e : Evidence) :
    review check_76077ec60450_19 e = .missing ↔ gap check_76077ec60450_19 e :=
  gap_iff check_76077ec60450_19 e
example : tests check_76077ec60450_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十二条（节选）　市、县（市、区）人民政府交通运输部门、公安交管部门应当加强对班线客车、旅游包车、危险货物运输车及重型普通货车的监督管理，
加强工作
-/
def check_76077ec60450_22 : Rule := ⟨"市、县（市、区）人民政府交通运输部门、公安交管部门", .strengthen, "对班线客车、旅游包车、危险货物运输车及重型普通货车的监督管理"⟩
theorem rule_76077ec60450_22 (e : Evidence) :
    review check_76077ec60450_22 e = .missing ↔ gap check_76077ec60450_22 e :=
  gap_iff check_76077ec60450_22 e
example : tests check_76077ec60450_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_3a41ff4b21d5_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_3a41ff4b21d5_4 (e : Evidence) :
    review check_3a41ff4b21d5_4 e = .missing ↔ gap check_3a41ff4b21d5_4 e :=
  gap_iff check_3a41ff4b21d5_4 e
example : tests check_3a41ff4b21d5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强养犬管理执法队伍建设，
加强工作
-/
def check_3a41ff4b21d5_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "养犬管理执法队伍建设"⟩
theorem rule_3a41ff4b21d5_28 (e : Evidence) :
    review check_3a41ff4b21d5_28 e = .missing ↔ gap check_3a41ff4b21d5_28 e :=
  gap_iff check_3a41ff4b21d5_28 e
example : tests check_3a41ff4b21d5_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十八条（节选）　街道办事处、乡镇人民政府、居民委员会、村民委员会应当开展乡风民风宣传教育，
开展活动
-/
def check_6158e2e1cca6_28 : Rule := ⟨"街道办事处、乡镇人民政府、居民委员会、村民委员会", .conduct, "乡风民风宣传教育"⟩
theorem rule_6158e2e1cca6_28 (e : Evidence) :
    review check_6158e2e1cca6_28 e = .missing ↔ gap check_6158e2e1cca6_28 e :=
  gap_iff check_6158e2e1cca6_28 e
example : tests check_6158e2e1cca6_28 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强饮用水水源保护和治理，
加强工作
-/
def check_a3af22f897c6_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "饮用水水源保护和治理"⟩
theorem rule_a3af22f897c6_22 (e : Evidence) :
    review check_a3af22f897c6_22 e = .missing ↔ gap check_a3af22f897c6_22 e :=
  gap_iff check_a3af22f897c6_22 e
example : tests check_a3af22f897c6_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十五条（节选）　旅游景区、景点管理机构应当加强对景区、景点公共卫生设施的规划和建设工作，
加强工作
-/
def check_a3af22f897c6_25 : Rule := ⟨"旅游景区、景点管理机构", .strengthen, "对景区、景点公共卫生设施的规划和建设工作"⟩
theorem rule_a3af22f897c6_25 (e : Evidence) :
    review check_a3af22f897c6_25 e = .missing ↔ gap check_a3af22f897c6_25 e :=
  gap_iff check_a3af22f897c6_25 e
example : tests check_a3af22f897c6_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对生活垃圾分类管理工作的统一领导，
加强工作
-/
def check_ce6447a3e0bb_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对生活垃圾分类管理工作的统一领导"⟩
theorem rule_ce6447a3e0bb_4 (e : Evidence) :
    review check_ce6447a3e0bb_4 e = .missing ↔ gap check_ce6447a3e0bb_4 e :=
  gap_iff check_ce6447a3e0bb_4 e
example : tests check_ce6447a3e0bb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织编制本行政区域饮用水水源保护规划。
组织活动
-/
def check_b01c60b5529a_10 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制本行政区域饮用水水源保护规划"⟩
theorem rule_b01c60b5529a_10 (e : Evidence) :
    review check_b01c60b5529a_10 e = .missing ↔ gap check_b01c60b5529a_10 e :=
  gap_iff check_b01c60b5529a_10 e
example : tests check_b01c60b5529a_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十三条（节选）　市、县（市、区）人民政府环境保护行政主管部门应当组织开展集中式饮用水水源水质状况监测，
组织开展活动
-/
def check_b01c60b5529a_33 : Rule := ⟨"市、县（市、区）人民政府环境保护行政主管部门", .organizeConduct, "集中式饮用水水源水质状况监测"⟩
theorem rule_b01c60b5529a_33 (e : Evidence) :
    review check_b01c60b5529a_33 e = .missing ↔ gap check_b01c60b5529a_33 e :=
  gap_iff check_b01c60b5529a_33 e
example : tests check_b01c60b5529a_33 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十七条（节选）　市、县（市、区）人民政府农业行政主管部门应当加强对饮用水水源保护区内种植、养殖业的监督管理。
加强工作
-/
def check_b01c60b5529a_37 : Rule := ⟨"市、县（市、区）人民政府农业行政主管部门", .strengthen, "对饮用水水源保护区内种植、养殖业的监督管理"⟩
theorem rule_b01c60b5529a_37 (e : Evidence) :
    review check_b01c60b5529a_37 e = .missing ↔ gap check_b01c60b5529a_37 e :=
  gap_iff check_b01c60b5529a_37 e
example : tests check_b01c60b5529a_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十八条（节选）　市、县（市、区）人民政府交通运输行政主管部门应当加强对饮用水水源保护区内通航水域船舶污染的监督管理。
加强工作
-/
def check_b01c60b5529a_38 : Rule := ⟨"市、县（市、区）人民政府交通运输行政主管部门", .strengthen, "对饮用水水源保护区内通航水域船舶污染的监督管理"⟩
theorem rule_b01c60b5529a_38 (e : Evidence) :
    review check_b01c60b5529a_38 e = .missing ↔ gap check_b01c60b5529a_38 e :=
  gap_iff check_b01c60b5529a_38 e
example : tests check_b01c60b5529a_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
