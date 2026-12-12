import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十一条（节选）　水系配套工程、游园广场、园林绿化、桥梁道路、照明亮化、体育设施的管护单位应当加强日常管理和维护，
加强工作
-/
def check_235a1e614333_21 : Rule := ⟨"水系配套工程、游园广场、园林绿化、桥梁道路、照明亮化、体育设施的管护单位", .strengthen, "日常管理和维护"⟩
theorem rule_235a1e614333_21 (e : Evidence) :
    review check_235a1e614333_21 e = .missing ↔ gap check_235a1e614333_21 e :=
  gap_iff check_235a1e614333_21 e
example : tests check_235a1e614333_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当加强对属地投资项目引进的统筹协调，
加强工作
-/
def check_d487ee24f5d7_21 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对属地投资项目引进的统筹协调"⟩
theorem rule_d487ee24f5d7_21 (e : Evidence) :
    review check_d487ee24f5d7_21 e = .missing ↔ gap check_d487ee24f5d7_21 e :=
  gap_iff check_d487ee24f5d7_21 e
example : tests check_d487ee24f5d7_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十五条（节选）　市、县（区）人民政府应当加强执法队伍建设，
加强工作
-/
def check_f15b0f499e32_45 : Rule := ⟨"市、县（区）人民政府", .strengthen, "执法队伍建设"⟩
theorem rule_f15b0f499e32_45 (e : Evidence) :
    review check_f15b0f499e32_45 e = .missing ↔ gap check_f15b0f499e32_45 e :=
  gap_iff check_f15b0f499e32_45 e
example : tests check_f15b0f499e32_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十五条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构应当加强对委托起草工作的组织管理和监督。
加强工作
-/
def check_44fe35306cd6_15 : Rule := ⟨"市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构", .strengthen, "对委托起草工作的组织管理和监督"⟩
theorem rule_44fe35306cd6_15 (e : Evidence) :
    review check_44fe35306cd6_15 e = .missing ↔ gap check_44fe35306cd6_15 e :=
  gap_iff check_44fe35306cd6_15 e
example : tests check_44fe35306cd6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十六条（节选）　市人民代表大会常务委员会、市人民代表大会专门委员会应当加强对地方性法规实施情况的监督检查。
加强工作
-/
def check_44fe35306cd6_66 : Rule := ⟨"市人民代表大会常务委员会、市人民代表大会专门委员会", .strengthen, "对地方性法规实施情况的监督检查"⟩
theorem rule_44fe35306cd6_66 (e : Evidence) :
    review check_44fe35306cd6_66 e = .missing ↔ gap check_44fe35306cd6_66 e :=
  gap_iff check_44fe35306cd6_66 e
example : tests check_44fe35306cd6_66 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十六条（节选）　村（居）民委员会和村集体经济组织应当加强对古村落内村（居）民生产经营活动的指导和管理。
加强工作
-/
def check_726544264685_26 : Rule := ⟨"村（居）民委员会和村集体经济组织", .strengthen, "对古村落内村（居）民生产经营活动的指导和管理"⟩
theorem rule_726544264685_26 (e : Evidence) :
    review check_726544264685_26 e = .missing ↔ gap check_726544264685_26 e :=
  gap_iff check_726544264685_26 e
example : tests check_726544264685_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第六十二条（节选）　市、县（区）人民政府应当加强对下级人民政府和相关部门城乡规划工作的监督检查。
加强工作
-/
def check_e7117aa80d4e_62 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对下级人民政府和相关部门城乡规划工作的监督检查"⟩
theorem rule_e7117aa80d4e_62 (e : Evidence) :
    review check_e7117aa80d4e_62 e = .missing ↔ gap check_e7117aa80d4e_62 e :=
  gap_iff check_e7117aa80d4e_62 e
example : tests check_e7117aa80d4e_62 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强城市公共供水和应急备用水源建设，
加强工作
-/
def check_5dca7e863091_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市公共供水和应急备用水源建设"⟩
theorem rule_5dca7e863091_22 (e : Evidence) :
    review check_5dca7e863091_22 e = .missing ↔ gap check_5dca7e863091_22 e :=
  gap_iff check_5dca7e863091_22 e
example : tests check_5dca7e863091_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强公共图书馆、中小学图书馆、乡镇（街道）及社区(村)图书室、流动站点等全民阅读设施建设，
加强工作
-/
def check_4f8c9b50beff_29 : Rule := ⟨"市、县（区）人民政府", .strengthen, "公共图书馆、中小学图书馆、乡镇（街道）及社区(村)图书室、流动站点等全民阅读设施建设"⟩
theorem rule_4f8c9b50beff_29 (e : Evidence) :
    review check_4f8c9b50beff_29 e = .missing ↔ gap check_4f8c9b50beff_29 e :=
  gap_iff check_4f8c9b50beff_29 e
example : tests check_4f8c9b50beff_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十一条（节选）　市、县（区）人民政府应当加强铸牢中华民族共同体意识研究，
加强工作
-/
def check_aab9b8466081_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "铸牢中华民族共同体意识研究"⟩
theorem rule_aab9b8466081_11 (e : Evidence) :
    review check_aab9b8466081_11 e = .missing ↔ gap check_aab9b8466081_11 e :=
  gap_iff check_aab9b8466081_11 e
example : tests check_aab9b8466081_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十二条（节选）　市、县（区）人民政府应当开展民族团结进步创建工作，
开展活动
-/
def check_aab9b8466081_12 : Rule := ⟨"市、县（区）人民政府", .conduct, "民族团结进步创建工作"⟩
theorem rule_aab9b8466081_12 (e : Evidence) :
    review check_aab9b8466081_12 e = .missing ↔ gap check_aab9b8466081_12 e :=
  gap_iff check_aab9b8466081_12 e
example : tests check_aab9b8466081_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第十五条（节选）　市、县（区）人民政府应当开展民族团结进步宣传教育，
开展活动
-/
def check_aab9b8466081_15 : Rule := ⟨"市、县（区）人民政府", .conduct, "民族团结进步宣传教育"⟩
theorem rule_aab9b8466081_15 (e : Evidence) :
    review check_aab9b8466081_15 e = .missing ↔ gap check_aab9b8466081_15 e :=
  gap_iff check_aab9b8466081_15 e
example : tests check_aab9b8466081_15 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强生态文明建设，
加强工作
-/
def check_aab9b8466081_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "生态文明建设"⟩
theorem rule_aab9b8466081_22 (e : Evidence) :
    review check_aab9b8466081_22 e = .missing ↔ gap check_aab9b8466081_22 e :=
  gap_iff check_aab9b8466081_22 e
example : tests check_aab9b8466081_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第四条（节选）　市、县（区）人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_89b5bd1e1f8d_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_89b5bd1e1f8d_4 (e : Evidence) :
    review check_89b5bd1e1f8d_4 e = .missing ↔ gap check_89b5bd1e1f8d_4 e :=
  gap_iff check_89b5bd1e1f8d_4 e
example : tests check_89b5bd1e1f8d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十二条（节选）　市、县（区）人民政府应当加强对老旧小区、城中村、城乡结合部、背街小巷、旅游景区景点、车站、校园周边等重点区域和场所的环境卫生管理，
加强工作
-/
def check_89b5bd1e1f8d_12 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对老旧小区、城中村、城乡结合部、背街小巷、旅游景区景点、车站、校园周边等重点区域和场所的环境卫生管理"⟩
theorem rule_89b5bd1e1f8d_12 (e : Evidence) :
    review check_89b5bd1e1f8d_12 e = .missing ↔ gap check_89b5bd1e1f8d_12 e :=
  gap_iff check_89b5bd1e1f8d_12 e
example : tests check_89b5bd1e1f8d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十三条（节选）　市、县（区）人民政府应当加强城镇污水处理设施建设，
加强工作
-/
def check_89b5bd1e1f8d_13 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城镇污水处理设施建设"⟩
theorem rule_89b5bd1e1f8d_13 (e : Evidence) :
    review check_89b5bd1e1f8d_13 e = .missing ↔ gap check_89b5bd1e1f8d_13 e :=
  gap_iff check_89b5bd1e1f8d_13 e
example : tests check_89b5bd1e1f8d_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十一条（节选）　市、县（区）人民政府应当组织林业和草原、自然资源等部门编制乡村绿化规划，
组织活动
-/
def check_e4e2300e5ea0_21 : Rule := ⟨"市、县（区）人民政府", .organize, "林业和草原、自然资源等部门编制乡村绿化规划"⟩
theorem rule_e4e2300e5ea0_21 (e : Evidence) :
    review check_e4e2300e5ea0_21 e = .missing ↔ gap check_e4e2300e5ea0_21 e :=
  gap_iff check_e4e2300e5ea0_21 e
example : tests check_e4e2300e5ea0_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当加强天然林保护修复和防护林体系建设。
加强工作
-/
def check_e4e2300e5ea0_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "天然林保护修复和防护林体系建设"⟩
theorem rule_e4e2300e5ea0_25 (e : Evidence) :
    review check_e4e2300e5ea0_25 e = .missing ↔ gap check_e4e2300e5ea0_25 e :=
  gap_iff check_e4e2300e5ea0_25 e
example : tests check_e4e2300e5ea0_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
