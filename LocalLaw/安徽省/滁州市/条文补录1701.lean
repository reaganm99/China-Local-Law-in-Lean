import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织编制乡村旅游发展专项规划，
组织活动
-/
def check_6aea984817b4_8 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制乡村旅游发展专项规划"⟩
theorem rule_6aea984817b4_8 (e : Evidence) :
    review check_6aea984817b4_8 e = .missing ↔ gap check_6aea984817b4_8 e :=
  gap_iff check_6aea984817b4_8 e
example : tests check_6aea984817b4_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对促进光伏产业发展工作的组织领导，
加强工作
-/
def check_b70f48f99b83_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对促进光伏产业发展工作的组织领导"⟩
theorem rule_b70f48f99b83_4 (e : Evidence) :
    review check_b70f48f99b83_4 e = .missing ↔ gap check_b70f48f99b83_4 e :=
  gap_iff check_b70f48f99b83_4 e
example : tests check_b70f48f99b83_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强光伏产业发展要素保障，
加强工作
-/
def check_b70f48f99b83_25 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "光伏产业发展要素保障"⟩
theorem rule_b70f48f99b83_25 (e : Evidence) :
    review check_b70f48f99b83_25 e = .missing ↔ gap check_b70f48f99b83_25 e :=
  gap_iff check_b70f48f99b83_25 e
example : tests check_b70f48f99b83_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第十九条（节选）　市、县、区人民政府建设和城市管理部门应当加强饮用水水源保护区内污水、垃圾处理设施的建设、管理、维护以及垃圾的收集、清运和无害化处理的管理。
加强工作
-/
def check_ce9b5e1b2b82_19 : Rule := ⟨"市、县、区人民政府建设和城市管理部门", .strengthen, "饮用水水源保护区内污水、垃圾处理设施的建设、管理、维护以及垃圾的收集、清运和无害化处理的管理"⟩
theorem rule_ce9b5e1b2b82_19 (e : Evidence) :
    review check_ce9b5e1b2b82_19 e = .missing ↔ gap check_ce9b5e1b2b82_19 e :=
  gap_iff check_ce9b5e1b2b82_19 e
example : tests check_ce9b5e1b2b82_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十一条（节选）　市、县、区人民政府农业部门应当加强对饮用水水源保护区内种植业和畜禽养殖业的监督管理；
加强工作
-/
def check_ce9b5e1b2b82_21 : Rule := ⟨"市、县、区人民政府农业部门", .strengthen, "对饮用水水源保护区内种植业和畜禽养殖业的监督管理"⟩
theorem rule_ce9b5e1b2b82_21 (e : Evidence) :
    review check_ce9b5e1b2b82_21 e = .missing ↔ gap check_ce9b5e1b2b82_21 e :=
  gap_iff check_ce9b5e1b2b82_21 e
example : tests check_ce9b5e1b2b82_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十四条（节选）　供水单位应当加强饮用水水源取水口的监测和管理，
加强工作
-/
def check_ce9b5e1b2b82_24 : Rule := ⟨"供水单位", .strengthen, "饮用水水源取水口的监测和管理"⟩
theorem rule_ce9b5e1b2b82_24 (e : Evidence) :
    review check_ce9b5e1b2b82_24 e = .missing ↔ gap check_ce9b5e1b2b82_24 e :=
  gap_iff check_ce9b5e1b2b82_24 e
example : tests check_ce9b5e1b2b82_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第十四条（节选）　市、县级人民政府应当加强对过街设施、停车场所、农（集）贸市场、公共厕所、垃圾分类、户外宣传栏、盲道、坡道、电梯等与文明行为促进工作有关的基础设施规划、建设和管理，
加强工作
-/
def check_1b32cbeff3d9_14 : Rule := ⟨"市、县级人民政府", .strengthen, "对过街设施、停车场所、农（集）贸市场、公共厕所、垃圾分类、户外宣传栏、盲道、坡道、电梯等与文明行为促进工作有关的基础设施规划、建设和管理"⟩
theorem rule_1b32cbeff3d9_14 (e : Evidence) :
    review check_1b32cbeff3d9_14 e = .missing ↔ gap check_1b32cbeff3d9_14 e :=
  gap_iff check_1b32cbeff3d9_14 e
example : tests check_1b32cbeff3d9_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第十五条（节选）　市、县级精神文明建设工作机构应当组织开展社会主义核心价值观教育和公民道德教育，
组织开展活动
-/
def check_1b32cbeff3d9_15 : Rule := ⟨"市、县级精神文明建设工作机构", .organizeConduct, "社会主义核心价值观教育和公民道德教育"⟩
theorem rule_1b32cbeff3d9_15 (e : Evidence) :
    review check_1b32cbeff3d9_15 e = .missing ↔ gap check_1b32cbeff3d9_15 e :=
  gap_iff check_1b32cbeff3d9_15 e
example : tests check_1b32cbeff3d9_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对非物质文化遗产保护工作的领导，
加强工作
-/
def check_a13211c19c37_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对非物质文化遗产保护工作的领导"⟩
theorem rule_a13211c19c37_5 (e : Evidence) :
    review check_a13211c19c37_5 e = .missing ↔ gap check_a13211c19c37_5 e :=
  gap_iff check_a13211c19c37_5 e
example : tests check_a13211c19c37_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强餐厨垃圾管理工作的领导，
加强工作
-/
def check_c34574dd3030_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "餐厨垃圾管理工作的领导"⟩
theorem rule_c34574dd3030_3 (e : Evidence) :
    review check_c34574dd3030_3 e = .missing ↔ gap check_c34574dd3030_3 e :=
  gap_iff check_c34574dd3030_3 e
example : tests check_c34574dd3030_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第七条（节选）　县（市、区）人民政府农业农村主管部门应当组织编制高标准农田建设项目初步设计，
组织活动
-/
def check_3e5cfa2a25a7_7 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", .organize, "编制高标准农田建设项目初步设计"⟩
theorem rule_3e5cfa2a25a7_7 (e : Evidence) :
    review check_3e5cfa2a25a7_7 e = .missing ↔ gap check_3e5cfa2a25a7_7 e :=
  gap_iff check_3e5cfa2a25a7_7 e
example : tests check_3e5cfa2a25a7_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十七条（节选）　市、县（市、区）人民政府农业农村主管部门应当加强高标准农田项目管理信息系统应用，
加强工作
-/
def check_3e5cfa2a25a7_17 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", .strengthen, "高标准农田项目管理信息系统应用"⟩
theorem rule_3e5cfa2a25a7_17 (e : Evidence) :
    review check_3e5cfa2a25a7_17 e = .missing ↔ gap check_3e5cfa2a25a7_17 e :=
  gap_iff check_3e5cfa2a25a7_17 e
example : tests check_3e5cfa2a25a7_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
