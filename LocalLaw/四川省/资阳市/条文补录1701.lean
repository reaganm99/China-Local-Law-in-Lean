import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五条（节选）　市、县（区）人民政府应当加强对本行政区域内优化营商环境工作的组织领导，
加强工作
-/
def check_e2b28ad575cd_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内优化营商环境工作的组织领导"⟩
theorem rule_e2b28ad575cd_5 (e : Evidence) :
    review check_e2b28ad575cd_5 e = .missing ↔ gap check_e2b28ad575cd_5 e :=
  gap_iff check_e2b28ad575cd_5 e
example : tests check_e2b28ad575cd_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十九条（节选）　市、县（区）人民政府及其有关部门应当加强信息共享，
加强工作
-/
def check_e2b28ad575cd_49 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "信息共享"⟩
theorem rule_e2b28ad575cd_49 (e : Evidence) :
    review check_e2b28ad575cd_49 e = .missing ↔ gap check_e2b28ad575cd_49 e :=
  gap_iff check_e2b28ad575cd_49 e
example : tests check_e2b28ad575cd_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十条（节选）　市、县（区）人民政府及其有关部门应当加强组织领导，
加强工作
-/
def check_e2b28ad575cd_50 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "组织领导"⟩
theorem rule_e2b28ad575cd_50 (e : Evidence) :
    review check_e2b28ad575cd_50 e = .missing ↔ gap check_e2b28ad575cd_50 e :=
  gap_iff check_e2b28ad575cd_50 e
example : tests check_e2b28ad575cd_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十三条（节选）　住房和城乡建设部门应当加强对施工及房屋拆除工地现场、市政园林建筑垃圾排放和物业服务人装饰装修垃圾运输的指导和监督管理。
加强工作
-/
def check_5652cb56fbaf_23 : Rule := ⟨"住房和城乡建设部门", .strengthen, "对施工及房屋拆除工地现场、市政园林建筑垃圾排放和物业服务人装饰装修垃圾运输的指导和监督管理"⟩
theorem rule_5652cb56fbaf_23 (e : Evidence) :
    review check_5652cb56fbaf_23 e = .missing ↔ gap check_5652cb56fbaf_23 e :=
  gap_iff check_5652cb56fbaf_23 e
example : tests check_5652cb56fbaf_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十四条（节选）　市场监管部门应当加强餐饮服务业的证照管理工作。
加强工作
-/
def check_575e05332953_14 : Rule := ⟨"市场监管部门", .strengthen, "餐饮服务业的证照管理工作"⟩
theorem rule_575e05332953_14 (e : Evidence) :
    review check_575e05332953_14 e = .missing ↔ gap check_575e05332953_14 e :=
  gap_iff check_575e05332953_14 e
example : tests check_575e05332953_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十五条（节选）　行业管理部门应当加强本行业非道路移动机械排放备案登记、标志管理、进出场和燃油使用台账管理的监督检查。
加强工作
-/
def check_575e05332953_25 : Rule := ⟨"行业管理部门", .strengthen, "本行业非道路移动机械排放备案登记、标志管理、进出场和燃油使用台账管理的监督检查"⟩
theorem rule_575e05332953_25 (e : Evidence) :
    review check_575e05332953_25 e = .missing ↔ gap check_575e05332953_25 e :=
  gap_iff check_575e05332953_25 e
example : tests check_575e05332953_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十七条（节选）　公安、城市管理、交通、市场监管、卫生健康等行政执法部门应当加强对不文明行为的日常检查，
加强工作
-/
def check_8467c397cbfe_17 : Rule := ⟨"公安、城市管理、交通、市场监管、卫生健康等行政执法部门", .strengthen, "对不文明行为的日常检查"⟩
theorem rule_8467c397cbfe_17 (e : Evidence) :
    review check_8467c397cbfe_17 e = .missing ↔ gap check_8467c397cbfe_17 e :=
  gap_iff check_8467c397cbfe_17 e
example : tests check_8467c397cbfe_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
