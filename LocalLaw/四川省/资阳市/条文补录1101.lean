import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第七条（节选）　市、区人民政府应当建立山体保护工作联席会议制度，研究处理山体保护工作中的重大问题。
并列两项任务
-/
def check_a770aac2e55d_7 : Rule := ⟨"市、区人民政府", "建立山体保护工作联席会议制度", "研究处理山体保护工作中的重大问题", []⟩
theorem rule_a770aac2e55d_7 (x : Record) :
    review check_a770aac2e55d_7 x = .missing ↔ gap check_a770aac2e55d_7 x :=
  missing_iff check_a770aac2e55d_7 x
example : tests check_a770aac2e55d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十一条（节选）　山体修复治理责任人应当编制山体修复治理方案，报送自然资源和规划主管部门。
并列两项任务
-/
def check_a770aac2e55d_21 : Rule := ⟨"山体修复治理责任人", "编制山体修复治理方案", "报送自然资源和规划主管部门", []⟩
theorem rule_a770aac2e55d_21 (x : Record) :
    review check_a770aac2e55d_21 x = .missing ↔ gap check_a770aac2e55d_21 x :=
  missing_iff check_a770aac2e55d_21 x
example : tests check_a770aac2e55d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十二条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_463c8cd5aa99_12 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_463c8cd5aa99_12 (x : Record) :
    review check_463c8cd5aa99_12 x = .missing ↔ gap check_463c8cd5aa99_12 x :=
  missing_iff check_463c8cd5aa99_12 x
example : tests check_463c8cd5aa99_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十九条（节选）　市、县（区）人民政府及其有关部门应当完善人力资源管理服务机制，加强人才引进、流动、评价、培养、激励、保障等服务，优化人力资源流动配置，保障市场主体用工稳定，构建统一开放、竞争有序的人力资源市场体系。
并列五项任务
-/
def check_e2b28ad575cd_39 : Rule := ⟨"市、县（区）人民政府及其有关部门", "完善人力资源管理服务机制", "加强人才引进、流动、评价、培养、激励、保障等服务", ["优化人力资源流动配置", "保障市场主体用工稳定", "构建统一开放、竞争有序的人力资源市场体系"]⟩
theorem rule_e2b28ad575cd_39 (x : Record) :
    review check_e2b28ad575cd_39 x = .missing ↔ gap check_e2b28ad575cd_39 x :=
  missing_iff check_e2b28ad575cd_39 x
example : tests check_e2b28ad575cd_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十四条（节选）　有关行政执法部门应当加强执法协作，明确联动程序，创新联动方式，提高跨部门、跨领域联合执法效能。
并列四项任务
-/
def check_e2b28ad575cd_44 : Rule := ⟨"有关行政执法部门", "加强执法协作", "明确联动程序", ["创新联动方式", "提高跨部门、跨领域联合执法效能"]⟩
theorem rule_e2b28ad575cd_44 (x : Record) :
    review check_e2b28ad575cd_44 x = .missing ↔ gap check_e2b28ad575cd_44 x :=
  missing_iff check_e2b28ad575cd_44 x
example : tests check_e2b28ad575cd_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十七条（节选）　市、县（区）人民政府应当加强对临时摊点、流动摊贩的监督管理，制定措施鼓励、引导商贩进入农贸市场和其他集中交易市场、店铺等固定场所经营。
并列两项任务
-/
def check_7783ed141a44_17 : Rule := ⟨"市、县（区）人民政府", "加强对临时摊点、流动摊贩的监督管理", "制定措施鼓励、引导商贩进入农贸市场和其他集中交易市场、店铺等固定场所经营", []⟩
theorem rule_7783ed141a44_17 (x : Record) :
    review check_7783ed141a44_17 x = .missing ↔ gap check_7783ed141a44_17 x :=
  missing_iff check_7783ed141a44_17 x
example : tests check_7783ed141a44_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第八条（节选）　市、县（区）人民政府应当加大公共交通投入，倡导绿色出行。
并列两项任务
-/
def check_be2d2b58c510_8 : Rule := ⟨"市、县（区）人民政府", "加大公共交通投入", "倡导绿色出行", []⟩
theorem rule_be2d2b58c510_8 (x : Record) :
    review check_be2d2b58c510_8 x = .missing ↔ gap check_be2d2b58c510_8 x :=
  missing_iff check_be2d2b58c510_8 x
example : tests check_be2d2b58c510_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第十九条（节选）　市、县人民政府应当加强安岳石刻文化价值挖掘，整合安岳石刻资源，加强旅游公共服务和旅游形象包装和推广，促进文化旅游产业发展。
并列四项任务
-/
def check_6ddd552e21a3_19 : Rule := ⟨"市、县人民政府", "加强安岳石刻文化价值挖掘", "整合安岳石刻资源", ["加强旅游公共服务和旅游形象包装和推广", "促进文化旅游产业发展"]⟩
theorem rule_6ddd552e21a3_19 (x : Record) :
    review check_6ddd552e21a3_19 x = .missing ↔ gap check_6ddd552e21a3_19 x :=
  missing_iff check_6ddd552e21a3_19 x
example : tests check_6ddd552e21a3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十二条（节选）　市、县（区）人民政府及有关部门应当健全文明行为表彰奖励制度，开展道德模范、身边好人、优秀志愿者等评选表扬活动。
并列两项任务
-/
def check_8467c397cbfe_22 : Rule := ⟨"市、县（区）人民政府及有关部门", "健全文明行为表彰奖励制度", "开展道德模范、身边好人、优秀志愿者等评选表扬活动", []⟩
theorem rule_8467c397cbfe_22 (x : Record) :
    review check_8467c397cbfe_22 x = .missing ↔ gap check_8467c397cbfe_22 x :=
  missing_iff check_8467c397cbfe_22 x
example : tests check_8467c397cbfe_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十四条（节选）　教育主管部门和教育机构应当加强师德建设，组织和引导教师模范遵守职业道德规范；
并列两项任务
-/
def check_8467c397cbfe_24 : Rule := ⟨"教育主管部门和教育机构", "加强师德建设", "组织和引导教师模范遵守职业道德规范", []⟩
theorem rule_8467c397cbfe_24 (x : Record) :
    review check_8467c397cbfe_24 x = .missing ↔ gap check_8467c397cbfe_24 x :=
  missing_iff check_8467c397cbfe_24 x
example : tests check_8467c397cbfe_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十五条（节选）　卫生健康主管部门和医疗卫生机构应当加强医护人员职业道德建设，教育、引导医护人员模范遵守职业道德规范；
并列两项任务
-/
def check_8467c397cbfe_25 : Rule := ⟨"卫生健康主管部门和医疗卫生机构", "加强医护人员职业道德建设", "教育、引导医护人员模范遵守职业道德规范", []⟩
theorem rule_8467c397cbfe_25 (x : Record) :
    review check_8467c397cbfe_25 x = .missing ↔ gap check_8467c397cbfe_25 x :=
  missing_iff check_8467c397cbfe_25 x
example : tests check_8467c397cbfe_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第七条（节选）　物业管理行业协会应当加强行业自律管理，推进行业标准化建设，规范物业服务行为；
并列三项任务
-/
def check_8a1feecfd901_7 : Rule := ⟨"物业管理行业协会", "加强行业自律管理", "推进行业标准化建设", ["规范物业服务行为"]⟩
theorem rule_8a1feecfd901_7 (x : Record) :
    review check_8a1feecfd901_7 x = .missing ↔ gap check_8a1feecfd901_7 x :=
  missing_iff check_8a1feecfd901_7 x
example : tests check_8a1feecfd901_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
