import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第三十九条（节选）　市、县（区）人民政府商务主管部门应当根据农贸市场建设专项规划和建设规范指导农贸市场建设和改造，
行动与明示依据核对
-/
def check_738bdd90df0a_39 : Rule := ⟨"市、县（区）人民政府商务主管部门", .reference, "根据农贸市场建设专项规划和建设规范", "指导农贸市场建设和改造"⟩
theorem rule_738bdd90df0a_39 (e : Evidence) :
    review check_738bdd90df0a_39 e = .met ↔ fulfilled check_738bdd90df0a_39 e :=
  met_iff check_738bdd90df0a_39 e
example : tests check_738bdd90df0a_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四十四条（节选）　从事犬只销售，开办犬只寄养、训练、美容等经营性机构，应当依法办理工商登记手续。
行动合法性核对
-/
def check_9646b249413f_44 : Rule := ⟨"从事犬只销售，开办犬只寄养、训练、美容等经营性机构，", .lawful, "依法", "办理工商登记手续"⟩
theorem rule_9646b249413f_44 (e : Evidence) :
    review check_9646b249413f_44 e = .met ↔ fulfilled check_9646b249413f_44 e :=
  met_iff check_9646b249413f_44 e
example : tests check_9646b249413f_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第十三条（节选）　军山湖保护范围内的建设项目，应当依法进行环境影响评价，
行动合法性核对
-/
def check_ec0337586ab5_13 : Rule := ⟨"军山湖保护范围内的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_ec0337586ab5_13 (e : Evidence) :
    review check_ec0337586ab5_13 e = .met ↔ fulfilled check_ec0337586ab5_13 e :=
  met_iff check_ec0337586ab5_13 e
example : tests check_ec0337586ab5_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第七条（节选）　出租人和承租人应当依法签订租赁合同。
行动合法性核对
-/
def check_b73e223be60e_7 : Rule := ⟨"出租人和承租人", .lawful, "依法", "签订租赁合同"⟩
theorem rule_b73e223be60e_7 (e : Evidence) :
    review check_b73e223be60e_7 e = .met ↔ fulfilled check_b73e223be60e_7 e :=
  met_iff check_b73e223be60e_7 e
example : tests check_b73e223be60e_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第六条（节选）　公民应当依法履行植树和其他绿化义务；
行动合法性核对
-/
def check_a6ecceefda9d_6 : Rule := ⟨"公民", .lawful, "依法", "履行植树和其他绿化义务"⟩
theorem rule_a6ecceefda9d_6 (e : Evidence) :
    review check_a6ecceefda9d_6 e = .met ↔ fulfilled check_a6ecceefda9d_6 e :=
  met_iff check_a6ecceefda9d_6 e
example : tests check_a6ecceefda9d_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十四条（节选）　建设单位必须按照批准的绿化工程设计方案进行施工；
行动与明示依据核对
-/
def check_a6ecceefda9d_14 : Rule := ⟨"建设单位", .reference, "按照批准的绿化工程设计方案", "进行施工"⟩
theorem rule_a6ecceefda9d_14 (e : Evidence) :
    review check_a6ecceefda9d_14 e = .met ↔ fulfilled check_a6ecceefda9d_14 e :=
  met_iff check_a6ecceefda9d_14 e
example : tests check_a6ecceefda9d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十二条（节选）　新建、改建、扩建城市道路，应当按照设计规范建设照明、排水、安全监控等附属设施。
行动与明示依据核对
-/
def check_40c423ded152_12 : Rule := ⟨"新建、改建、扩建城市道路，", .reference, "按照设计规范", "建设照明、排水、安全监控等附属设施"⟩
theorem rule_40c423ded152_12 (e : Evidence) :
    review check_40c423ded152_12 e = .met ↔ fulfilled check_40c423ded152_12 e :=
  met_iff check_40c423ded152_12 e
example : tests check_40c423ded152_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十八条（节选）　负责城市道路养护、维修的单位，应当严格执行城市道路养护、维修技术规范，
办理程度核对
-/
def check_40c423ded152_18 : Rule := ⟨"负责城市道路养护、维修的单位，", .quality, "严格", "执行城市道路养护、维修技术规范"⟩
theorem rule_40c423ded152_18 (e : Evidence) :
    review check_40c423ded152_18 e = .met ↔ fulfilled check_40c423ded152_18 e :=
  met_iff check_40c423ded152_18 e
example : tests check_40c423ded152_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第三条（节选）　公民依法举行的集会、游行、示威，本市各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_372f3d8903c5_3 : Rule := ⟨"公民依法举行的集会、游行、示威，本市各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_372f3d8903c5_3 (e : Evidence) :
    review check_372f3d8903c5_3 e = .met ↔ fulfilled check_372f3d8903c5_3 e :=
  met_iff check_372f3d8903c5_3 e
example : tests check_372f3d8903c5_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十条（节选）　老年人的子女以及其他依法负有赡养、扶养义务的人，应当依法履行对老年人的赡养、扶养义务。
行动合法性核对
-/
def check_4883b5fc2504_10 : Rule := ⟨"老年人的子女以及其他依法负有赡养、扶养义务的人，", .lawful, "依法", "履行对老年人的赡养、扶养义务"⟩
theorem rule_4883b5fc2504_10 (e : Evidence) :
    review check_4883b5fc2504_10 e = .met ↔ fulfilled check_4883b5fc2504_10 e :=
  met_iff check_4883b5fc2504_10 e
example : tests check_4883b5fc2504_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十二条（节选）　县（区）人民政府应当按照规定设置居家养老服务政府公益性岗位。
行动与明示依据核对
-/
def check_4883b5fc2504_32 : Rule := ⟨"县（区）人民政府", .reference, "按照规定", "设置居家养老服务政府公益性岗位"⟩
theorem rule_4883b5fc2504_32 (e : Evidence) :
    review check_4883b5fc2504_32 e = .met ↔ fulfilled check_4883b5fc2504_32 e :=
  met_iff check_4883b5fc2504_32 e
example : tests check_4883b5fc2504_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十三条（节选）　质量检测机构应当严格执行国家和地方有关标准，
办理程度核对
-/
def check_dd59a274bea0_23 : Rule := ⟨"质量检测机构", .quality, "严格", "执行国家和地方有关标准"⟩
theorem rule_dd59a274bea0_23 (e : Evidence) :
    review check_dd59a274bea0_23 e = .met ↔ fulfilled check_dd59a274bea0_23 e :=
  met_iff check_dd59a274bea0_23 e
example : tests check_dd59a274bea0_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十四条（节选）　市、县（区）人民政府相关部门应当按照职责分工制定完善政策措施，
行动与明示依据核对
-/
def check_807617607413_64 : Rule := ⟨"市、县（区）人民政府相关部门", .reference, "按照职责分工", "制定完善政策措施"⟩
theorem rule_807617607413_64 (e : Evidence) :
    review check_807617607413_64 e = .met ↔ fulfilled check_807617607413_64 e :=
  met_iff check_807617607413_64 e
example : tests check_807617607413_64 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十三条（节选）　电动自行车及其蓄电池的生产者、销售者应当依法提供电动自行车废旧蓄电池回收服务，
行动合法性核对
-/
def check_fc47150c1b83_13 : Rule := ⟨"电动自行车及其蓄电池的生产者、销售者", .lawful, "依法", "提供电动自行车废旧蓄电池回收服务"⟩
theorem rule_fc47150c1b83_13 (e : Evidence) :
    review check_fc47150c1b83_13 e = .met ↔ fulfilled check_fc47150c1b83_13 e :=
  met_iff check_fc47150c1b83_13 e
example : tests check_fc47150c1b83_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十三条（节选）　职业学校和职业培训机构的学生应当按照教学计划参加理论学习、技能实训、上岗实习和其他教育教学活动。
行动与明示依据核对
-/
def check_d4e08f31507b_23 : Rule := ⟨"职业学校和职业培训机构的学生", .reference, "按照教学计划", "参加理论学习、技能实训、上岗实习和其他教育教学活动"⟩
theorem rule_d4e08f31507b_23 (e : Evidence) :
    review check_d4e08f31507b_23 e = .met ↔ fulfilled check_d4e08f31507b_23 e :=
  met_iff check_d4e08f31507b_23 e
example : tests check_d4e08f31507b_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第二十六条（节选）　市、县（区）人民政府应当合理安排饮用水水源保护区和上游地区的产业布局，
办理程度核对
-/
def check_acf80030145a_26 : Rule := ⟨"市、县（区）人民政府", .quality, "合理", "安排饮用水水源保护区和上游地区的产业布局"⟩
theorem rule_acf80030145a_26 (e : Evidence) :
    review check_acf80030145a_26 e = .met ↔ fulfilled check_acf80030145a_26 e :=
  met_iff check_acf80030145a_26 e
example : tests check_acf80030145a_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
