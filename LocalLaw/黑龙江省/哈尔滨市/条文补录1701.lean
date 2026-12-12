import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第三条（节选）　市、区县（市）人民政府应当加强对东北抗联文化保护传承工作的组织领导，
加强工作
-/
def check_99afa30fb275_3 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对东北抗联文化保护传承工作的组织领导"⟩
theorem rule_99afa30fb275_3 (e : Evidence) :
    review check_99afa30fb275_3 e = .missing ↔ gap check_99afa30fb275_3 e :=
  gap_iff check_99afa30fb275_3 e
example : tests check_99afa30fb275_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十条（节选）　市、区县（市）人民政府应当组织开展形式多样的东北抗联文化主题宣传教育活动，
组织开展活动
-/
def check_99afa30fb275_10 : Rule := ⟨"市、区县（市）人民政府", .organizeConduct, "形式多样的东北抗联文化主题宣传教育活动"⟩
theorem rule_99afa30fb275_10 (e : Evidence) :
    review check_99afa30fb275_10 e = .missing ↔ gap check_99afa30fb275_10 e :=
  gap_iff check_99afa30fb275_10 e
example : tests check_99afa30fb275_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十九条（节选）　市、区县（市）人民政府应当加强东北抗联文化对外交流合作，
加强工作
-/
def check_99afa30fb275_19 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "东北抗联文化对外交流合作"⟩
theorem rule_99afa30fb275_19 (e : Evidence) :
    review check_99afa30fb275_19 e = .missing ↔ gap check_99afa30fb275_19 e :=
  gap_iff check_99afa30fb275_19 e
example : tests check_99afa30fb275_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第十条（节选）　市、区县（市）人民政府应当加强农村生活垃圾、建筑垃圾、污水、粪污、农业废弃物、屠宰废弃物、病死畜禽处理等农村环境卫生基础设施建设。
加强工作
-/
def check_88a5f9195744_10 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "农村生活垃圾、建筑垃圾、污水、粪污、农业废弃物、屠宰废弃物、病死畜禽处理等农村环境卫生基础设施建设"⟩
theorem rule_88a5f9195744_10 (e : Evidence) :
    review check_88a5f9195744_10 e = .missing ↔ gap check_88a5f9195744_10 e :=
  gap_iff check_88a5f9195744_10 e
example : tests check_88a5f9195744_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第二十五条（节选）　村民委员会应当开展农村环境卫生状况的日常巡查，
开展活动
-/
def check_88a5f9195744_25 : Rule := ⟨"村民委员会", .conduct, "农村环境卫生状况的日常巡查"⟩
theorem rule_88a5f9195744_25 (e : Evidence) :
    review check_88a5f9195744_25 e = .missing ↔ gap check_88a5f9195744_25 e :=
  gap_iff check_88a5f9195744_25 e
example : tests check_88a5f9195744_25 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第五条（节选）　市、区县（市）人民政府应当加强对冰雪运动及冰雪运动产业发展促进工作的组织和领导，
加强工作
-/
def check_f34730251f66_5 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对冰雪运动及冰雪运动产业发展促进工作的组织和领导"⟩
theorem rule_f34730251f66_5 (e : Evidence) :
    review check_f34730251f66_5 e = .missing ↔ gap check_f34730251f66_5 e :=
  gap_iff check_f34730251f66_5 e
example : tests check_f34730251f66_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十条（节选）　市、区县（市）人民政府应当组织具备条件的学校每年建设校园冰场等冰雪运动场地，
组织活动
-/
def check_f34730251f66_10 : Rule := ⟨"市、区县（市）人民政府", .organize, "具备条件的学校每年建设校园冰场等冰雪运动场地"⟩
theorem rule_f34730251f66_10 (e : Evidence) :
    review check_f34730251f66_10 e = .missing ↔ gap check_f34730251f66_10 e :=
  gap_iff check_f34730251f66_10 e
example : tests check_f34730251f66_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第八条（节选）　市、区、县（市）人民政府应当组织开展全民爱国卫生活动。
组织开展活动
-/
def check_3dc8d3147aba_8 : Rule := ⟨"市、区、县（市）人民政府", .organizeConduct, "全民爱国卫生活动"⟩
theorem rule_3dc8d3147aba_8 (e : Evidence) :
    review check_3dc8d3147aba_8 e = .missing ↔ gap check_3dc8d3147aba_8 e :=
  gap_iff check_3dc8d3147aba_8 e
example : tests check_3dc8d3147aba_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十五条（节选）　市市容环卫部门应当加强对区、县（市）市容环卫部门，
加强工作
-/
def check_3dc8d3147aba_75 : Rule := ⟨"市市容环卫部门", .strengthen, "对区、县（市）市容环卫部门"⟩
theorem rule_3dc8d3147aba_75 (e : Evidence) :
    review check_3dc8d3147aba_75 e = .missing ↔ gap check_3dc8d3147aba_75 e :=
  gap_iff check_3dc8d3147aba_75 e
example : tests check_3dc8d3147aba_75 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十六条（节选）　市、县（市）人民政府应当加强对本级政府所属规划、国土资源等部门和下级政府实施有关城乡规划的监督检查。
加强工作
-/
def check_74a9f6ad62ef_56 : Rule := ⟨"市、县（市）人民政府", .strengthen, "对本级政府所属规划、国土资源等部门和下级政府实施有关城乡规划的监督检查"⟩
theorem rule_74a9f6ad62ef_56 (e : Evidence) :
    review check_74a9f6ad62ef_56 e = .missing ↔ gap check_74a9f6ad62ef_56 e :=
  gap_iff check_74a9f6ad62ef_56 e
example : tests check_74a9f6ad62ef_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十八条（节选）　城乡规划主管部门应当加强对本辖区内城乡规划的实施情况和城乡规划编制单位、建设工程设计单位实施与城乡规划相关活动的监督检查，
加强工作
-/
def check_74a9f6ad62ef_58 : Rule := ⟨"城乡规划主管部门", .strengthen, "对本辖区内城乡规划的实施情况和城乡规划编制单位、建设工程设计单位实施与城乡规划相关活动的监督检查"⟩
theorem rule_74a9f6ad62ef_58 (e : Evidence) :
    review check_74a9f6ad62ef_58 e = .missing ↔ gap check_74a9f6ad62ef_58 e :=
  gap_iff check_74a9f6ad62ef_58 e
example : tests check_74a9f6ad62ef_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十条（节选）　市、区县（市）人民政府应当加强城市公共供水水源和应急备用水源建设，
加强工作
-/
def check_5631913bfe46_30 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "城市公共供水水源和应急备用水源建设"⟩
theorem rule_5631913bfe46_30 (e : Evidence) :
    review check_5631913bfe46_30 e = .missing ↔ gap check_5631913bfe46_30 e :=
  gap_iff check_5631913bfe46_30 e
example : tests check_5631913bfe46_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十三条（节选）　环卫部门、环卫作业单位应当加强环卫作业健康的宣传教育，
加强工作
-/
def check_9f4c47e96ee3_13 : Rule := ⟨"环卫部门、环卫作业单位", .strengthen, "环卫作业健康的宣传教育"⟩
theorem rule_9f4c47e96ee3_13 (e : Evidence) :
    review check_9f4c47e96ee3_13 e = .missing ↔ gap check_9f4c47e96ee3_13 e :=
  gap_iff check_9f4c47e96ee3_13 e
example : tests check_9f4c47e96ee3_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十四条（节选）　城市轨道交通经营单位应当加强对广告设施、商业网点的安全检查。
加强工作
-/
def check_8bb90a4ad258_34 : Rule := ⟨"城市轨道交通经营单位", .strengthen, "对广告设施、商业网点的安全检查"⟩
theorem rule_8bb90a4ad258_34 (e : Evidence) :
    review check_8bb90a4ad258_34 e = .missing ↔ gap check_8bb90a4ad258_34 e :=
  gap_iff check_8bb90a4ad258_34 e
example : tests check_8bb90a4ad258_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对改造后老旧住宅小区物业管理工作的领导，
加强工作
-/
def check_335e4d9a679b_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对改造后老旧住宅小区物业管理工作的领导"⟩
theorem rule_335e4d9a679b_3 (e : Evidence) :
    review check_335e4d9a679b_3 e = .missing ↔ gap check_335e4d9a679b_3 e :=
  gap_iff check_335e4d9a679b_3 e
example : tests check_335e4d9a679b_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十九条（节选）　街道办事处、乡镇人民政府、居民委员会、村民委员会应当开展乡风民风宣传教育，
开展活动
-/
def check_0f638236db51_29 : Rule := ⟨"街道办事处、乡镇人民政府、居民委员会、村民委员会", .conduct, "乡风民风宣传教育"⟩
theorem rule_0f638236db51_29 (e : Evidence) :
    review check_0f638236db51_29 e = .missing ↔ gap check_0f638236db51_29 e :=
  gap_iff check_0f638236db51_29 e
example : tests check_0f638236db51_29 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第六条（节选）　市人民政府及其生态环境等有关部门和道里区、双城区、五常市人民政府应当开展松花江新发饮用水水源保护宣传，
开展活动
-/
def check_56d712278cb2_6 : Rule := ⟨"市人民政府及其生态环境等有关部门和道里区、双城区、五常市人民政府", .conduct, "松花江新发饮用水水源保护宣传"⟩
theorem rule_56d712278cb2_6 (e : Evidence) :
    review check_56d712278cb2_6 e = .missing ↔ gap check_56d712278cb2_6 e :=
  gap_iff check_56d712278cb2_6 e
example : tests check_56d712278cb2_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十四条（节选）　道里区、双城区人民政府应当组织开展松花江新发饮用水水源环境卫生治理，
组织开展活动
-/
def check_56d712278cb2_14 : Rule := ⟨"道里区、双城区人民政府", .organizeConduct, "松花江新发饮用水水源环境卫生治理"⟩
theorem rule_56d712278cb2_14 (e : Evidence) :
    review check_56d712278cb2_14 e = .missing ↔ gap check_56d712278cb2_14 e :=
  gap_iff check_56d712278cb2_14 e
example : tests check_56d712278cb2_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十七条（节选）　市人民政府和道里区、双城区、五常市人民政府应当加强松花江新发饮用水水源保护生态建设，
加强工作
-/
def check_56d712278cb2_17 : Rule := ⟨"市人民政府和道里区、双城区、五常市人民政府", .strengthen, "松花江新发饮用水水源保护生态建设"⟩
theorem rule_56d712278cb2_17 (e : Evidence) :
    review check_56d712278cb2_17 e = .missing ↔ gap check_56d712278cb2_17 e :=
  gap_iff check_56d712278cb2_17 e
example : tests check_56d712278cb2_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十条（节选）　市人民政府和沿江区、县人民政府应当加强松花江历史文化研究，
加强工作
-/
def check_f97717d27600_10 : Rule := ⟨"市人民政府和沿江区、县人民政府", .strengthen, "松花江历史文化研究"⟩
theorem rule_f97717d27600_10 (e : Evidence) :
    review check_f97717d27600_10 e = .missing ↔ gap check_f97717d27600_10 e :=
  gap_iff check_f97717d27600_10 e
example : tests check_f97717d27600_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十三条（节选）　市人民政府和沿江区、县人民政府应当加强松花江沿江旅游宣传，
加强工作
-/
def check_f97717d27600_23 : Rule := ⟨"市人民政府和沿江区、县人民政府", .strengthen, "松花江沿江旅游宣传"⟩
theorem rule_f97717d27600_23 (e : Evidence) :
    review check_f97717d27600_23 e = .missing ↔ gap check_f97717d27600_23 e :=
  gap_iff check_f97717d27600_23 e
example : tests check_f97717d27600_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十条（节选）　市人民政府和沿江区、县人民政府应当加强旅游停车设施建设，
加强工作
-/
def check_f97717d27600_30 : Rule := ⟨"市人民政府和沿江区、县人民政府", .strengthen, "旅游停车设施建设"⟩
theorem rule_f97717d27600_30 (e : Evidence) :
    review check_f97717d27600_30 e = .missing ↔ gap check_f97717d27600_30 e :=
  gap_iff check_f97717d27600_30 e
example : tests check_f97717d27600_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十八条（节选）　市人民政府和沿江区、县人民政府旅游主管部门应当加强导游队伍的培训，
加强工作
-/
def check_f97717d27600_38 : Rule := ⟨"市人民政府和沿江区、县人民政府旅游主管部门", .strengthen, "导游队伍的培训"⟩
theorem rule_f97717d27600_38 (e : Evidence) :
    review check_f97717d27600_38 e = .missing ↔ gap check_f97717d27600_38 e :=
  gap_iff check_f97717d27600_38 e
example : tests check_f97717d27600_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第五条（节选）　市有关部门应当加强对区县（市）相应部门校车安全管理工作的指导和监督。
加强工作
-/
def check_ed2472ebe6fb_5 : Rule := ⟨"市有关部门", .strengthen, "对区县（市）相应部门校车安全管理工作的指导和监督"⟩
theorem rule_ed2472ebe6fb_5 (e : Evidence) :
    review check_ed2472ebe6fb_5 e = .missing ↔ gap check_ed2472ebe6fb_5 e :=
  gap_iff check_ed2472ebe6fb_5 e
example : tests check_ed2472ebe6fb_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第四条（节选）　市、区县（市）人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_1f3345a79058_4 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_1f3345a79058_4 (e : Evidence) :
    review check_1f3345a79058_4 e = .missing ↔ gap check_1f3345a79058_4 e :=
  gap_iff check_1f3345a79058_4 e
example : tests check_1f3345a79058_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第八条（节选）　市、区县（市）人民政府应当加强爱国卫生信息化建设，
加强工作
-/
def check_1f3345a79058_8 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "爱国卫生信息化建设"⟩
theorem rule_1f3345a79058_8 (e : Evidence) :
    review check_1f3345a79058_8 e = .missing ↔ gap check_1f3345a79058_8 e :=
  gap_iff check_1f3345a79058_8 e
example : tests check_1f3345a79058_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十八条（节选）　市、区县（市）人民政府应当加强健康步道、健康广场、健康主题公园等全民健身设施建设。
加强工作
-/
def check_1f3345a79058_28 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "健康步道、健康广场、健康主题公园等全民健身设施建设"⟩
theorem rule_1f3345a79058_28 (e : Evidence) :
    review check_1f3345a79058_28 e = .missing ↔ gap check_1f3345a79058_28 e :=
  gap_iff check_1f3345a79058_28 e
example : tests check_1f3345a79058_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第五条（节选）　市、区、县（市）人民政府应当加强对电梯安全工作的领导，
加强工作
-/
def check_7772e4cc1411_5 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_7772e4cc1411_5 (e : Evidence) :
    review check_7772e4cc1411_5 e = .missing ↔ gap check_7772e4cc1411_5 e :=
  gap_iff check_7772e4cc1411_5 e
example : tests check_7772e4cc1411_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十六条（节选）　市、区县（市）人民政府应当加强食品药品、生态环境、工程质量、安全生产、养老托幼、城市运行安全等领域的信用监管，
加强工作
-/
def check_94544702489d_16 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "食品药品、生态环境、工程质量、安全生产、养老托幼、城市运行安全等领域的信用监管"⟩
theorem rule_94544702489d_16 (e : Evidence) :
    review check_94544702489d_16 e = .missing ↔ gap check_94544702489d_16 e :=
  gap_iff check_94544702489d_16 e
example : tests check_94544702489d_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第八条（节选）　市和区、县（市）人民政府及防控查处机关、街道办事处、居（村）民委员会应当组织开展城乡规划和违法建设查处的法律、法规宣传教育工作。
组织开展活动
-/
def check_348b32b5451e_8 : Rule := ⟨"市和区、县（市）人民政府及防控查处机关、街道办事处、居（村）民委员会", .organizeConduct, "城乡规划和违法建设查处的法律、法规宣传教育工作"⟩
theorem rule_348b32b5451e_8 (e : Evidence) :
    review check_348b32b5451e_8 e = .missing ↔ gap check_348b32b5451e_8 e :=
  gap_iff check_348b32b5451e_8 e
example : tests check_348b32b5451e_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十一条（节选）　区人民政府应当组织编制遗址保护规划，
组织活动
-/
def check_0413cc6581f6_11 : Rule := ⟨"区人民政府", .organize, "编制遗址保护规划"⟩
theorem rule_0413cc6581f6_11 (e : Evidence) :
    review check_0413cc6581f6_11 e = .missing ↔ gap check_0413cc6581f6_11 e :=
  gap_iff check_0413cc6581f6_11 e
example : tests check_0413cc6581f6_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十五条（节选）　市、县级卫生健康主管部门应当加强院前医疗急救接报调度能力建设，
加强工作
-/
def check_f83d7fcb1036_15 : Rule := ⟨"市、县级卫生健康主管部门", .strengthen, "院前医疗急救接报调度能力建设"⟩
theorem rule_f83d7fcb1036_15 (e : Evidence) :
    review check_f83d7fcb1036_15 e = .missing ↔ gap check_f83d7fcb1036_15 e :=
  gap_iff check_f83d7fcb1036_15 e
example : tests check_f83d7fcb1036_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第四条（节选）　市、区县（市）人民政府应当加强开放促进工作的组织领导，
加强工作
-/
def check_d11c90ac11e8_4 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "开放促进工作的组织领导"⟩
theorem rule_d11c90ac11e8_4 (e : Evidence) :
    review check_d11c90ac11e8_4 e = .missing ↔ gap check_d11c90ac11e8_4 e :=
  gap_iff check_d11c90ac11e8_4 e
example : tests check_d11c90ac11e8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
