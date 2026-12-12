import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当加强公共卫生信息平台建设，
加强工作
-/
def check_e6dcb20bf463_43 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "公共卫生信息平台建设"⟩
theorem rule_e6dcb20bf463_43 (e : Evidence) :
    review check_e6dcb20bf463_43 e = .missing ↔ gap check_e6dcb20bf463_43 e :=
  gap_iff check_e6dcb20bf463_43 e
example : tests check_e6dcb20bf463_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第三十二条（节选）　民政部门应当加强对养老机构服务和运营的监督检查，
加强工作
-/
def check_33cafc872240_32 : Rule := ⟨"民政部门", .strengthen, "对养老机构服务和运营的监督检查"⟩
theorem rule_33cafc872240_32 (e : Evidence) :
    review check_33cafc872240_32 e = .missing ↔ gap check_33cafc872240_32 e :=
  gap_iff check_33cafc872240_32 e
example : tests check_33cafc872240_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强大气污染防治信息化建设，
加强工作
-/
def check_e3cf3aa6b199_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "大气污染防治信息化建设"⟩
theorem rule_e3cf3aa6b199_6 (e : Evidence) :
    review check_e3cf3aa6b199_6 e = .missing ↔ gap check_e3cf3aa6b199_6 e :=
  gap_iff check_e3cf3aa6b199_6 e
example : tests check_e3cf3aa6b199_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对国土绿化工作的领导，
加强工作
-/
def check_ed712c418b8c_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对国土绿化工作的领导"⟩
theorem rule_ed712c418b8c_4 (e : Evidence) :
    review check_ed712c418b8c_4 e = .missing ↔ gap check_ed712c418b8c_4 e :=
  gap_iff check_ed712c418b8c_4 e
example : tests check_ed712c418b8c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强森林公园、森林康养（养生）等森林旅游业态建设，
加强工作
-/
def check_ed712c418b8c_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "森林公园、森林康养（养生）等森林旅游业态建设"⟩
theorem rule_ed712c418b8c_19 (e : Evidence) :
    review check_ed712c418b8c_19 e = .missing ↔ gap check_ed712c418b8c_19 e :=
  gap_iff check_ed712c418b8c_19 e
example : tests check_ed712c418b8c_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二十一条（节选）　市、县级人民政府应当组织教育行政、发展改革、公安、自然资源和规划、住房城乡建设、统计、公共数据等部门，
组织活动
-/
def check_e347f538f52d_21 : Rule := ⟨"市、县级人民政府", .organize, "教育行政、发展改革、公安、自然资源和规划、住房城乡建设、统计、公共数据等部门"⟩
theorem rule_e347f538f52d_21 (e : Evidence) :
    review check_e347f538f52d_21 e = .missing ↔ gap check_e347f538f52d_21 e :=
  gap_iff check_e347f538f52d_21 e
example : tests check_e347f538f52d_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第十九条（节选）　市、县（市、区）人民政府应当组织开展文明城市（县城）、文明村镇（社区）、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
组织开展活动
-/
def check_f0b9aacd1562_19 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "文明城市（县城）、文明村镇（社区）、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_f0b9aacd1562_19 (e : Evidence) :
    review check_f0b9aacd1562_19 e = .missing ↔ gap check_f0b9aacd1562_19 e :=
  gap_iff check_f0b9aacd1562_19 e
example : tests check_f0b9aacd1562_19 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对院前医疗急救工作的领导，
加强工作
-/
def check_47fff0524dc5_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对院前医疗急救工作的领导"⟩
theorem rule_47fff0524dc5_5 (e : Evidence) :
    review check_47fff0524dc5_5 e = .missing ↔ gap check_47fff0524dc5_5 e :=
  gap_iff check_47fff0524dc5_5 e
example : tests check_47fff0524dc5_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织发展和改革、卫生健康、自然资源和规划等相关部门，
组织活动
-/
def check_47fff0524dc5_8 : Rule := ⟨"市、县（市、区）人民政府", .organize, "发展和改革、卫生健康、自然资源和规划等相关部门"⟩
theorem rule_47fff0524dc5_8 (e : Evidence) :
    review check_47fff0524dc5_8 e = .missing ↔ gap check_47fff0524dc5_8 e :=
  gap_iff check_47fff0524dc5_8 e
example : tests check_47fff0524dc5_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
