import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第五条（节选）　市、区人民政府是山体保护的责任主体，应当将山体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4fb45ad8b517_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府是山体保护的责任主体，", "山体保护工作"⟩
theorem rule_4fb45ad8b517_5 (e : Evidence) :
    review check_4fb45ad8b517_5 e = .missing ↔ gap check_4fb45ad8b517_5 e :=
  gap_iff check_4fb45ad8b517_5 e
example : tests check_4fb45ad8b517_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当健全知识产权保护机制，
健全或完善事项
-/
def check_998a481e4706_17 : Rule := ⟨.improve, "市、县（区）人民政府及其有关部门", "知识产权保护机制"⟩
theorem rule_998a481e4706_17 (e : Evidence) :
    review check_998a481e4706_17 e = .missing ↔ gap check_998a481e4706_17 e :=
  gap_iff check_998a481e4706_17 e
example : tests check_998a481e4706_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门制定涉及市场主体经济活动的政策措施，应当完善市场主体参与协商机制，
健全或完善事项
-/
def check_998a481e4706_22 : Rule := ⟨.improve, "市、县（区）人民政府及其有关部门制定涉及市场主体经济活动的政策措施，", "市场主体参与协商机制"⟩
theorem rule_998a481e4706_22 (e : Evidence) :
    review check_998a481e4706_22 e = .missing ↔ gap check_998a481e4706_22 e :=
  gap_iff check_998a481e4706_22 e
example : tests check_998a481e4706_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十二条（节选）　市、县级人民政府应当建立彩灯人才培养体系，
建立或设立事项
-/
def check_0c4a4018ba94_22 : Rule := ⟨.establish, "市、县级人民政府", "彩灯人才培养体系"⟩
theorem rule_0c4a4018ba94_22 (e : Evidence) :
    review check_0c4a4018ba94_22 e = .missing ↔ gap check_0c4a4018ba94_22 e :=
  gap_iff check_0c4a4018ba94_22 e
example : tests check_0c4a4018ba94_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第四条（节选）　市、县级人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_268e43b731d9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "文明行为促进工作"⟩
theorem rule_268e43b731d9_4 (e : Evidence) :
    review check_268e43b731d9_4 e = .missing ↔ gap check_268e43b731d9_4 e :=
  gap_iff check_268e43b731d9_4 e
example : tests check_268e43b731d9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十一条（节选）　市、县级精神文明建设指导机构应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_268e43b731d9_21 : Rule := ⟨.establish, "市、县级精神文明建设指导机构", "文明行为促进工作联席会议制度"⟩
theorem rule_268e43b731d9_21 (e : Evidence) :
    review check_268e43b731d9_21 e = .missing ↔ gap check_268e43b731d9_21 e :=
  gap_iff check_268e43b731d9_21 e
example : tests check_268e43b731d9_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十五条（节选）　市、县级人民政府应当建立文明行为激励约束机制。
建立或设立事项
-/
def check_268e43b731d9_25 : Rule := ⟨.establish, "市、县级人民政府", "文明行为激励约束机制"⟩
theorem rule_268e43b731d9_25 (e : Evidence) :
    review check_268e43b731d9_25 e = .missing ↔ gap check_268e43b731d9_25 e :=
  gap_iff check_268e43b731d9_25 e
example : tests check_268e43b731d9_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十三条（节选）　对配套设施设备不全的老旧住宅小区，市、县级人民政府应当制定老旧住宅小区综合改造和管理的中长期规划和年度计划，
制定文件
-/
def check_7e556fc8ed1b_43 : Rule := ⟨.formulate, "对配套设施设备不全的老旧住宅小区，市、县级人民政府", "老旧住宅小区综合改造和管理的中长期规划和年度计划"⟩
theorem rule_7e556fc8ed1b_43 (e : Evidence) :
    review check_7e556fc8ed1b_43 e = .missing ↔ gap check_7e556fc8ed1b_43 e :=
  gap_iff check_7e556fc8ed1b_43 e
example : tests check_7e556fc8ed1b_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第四条（节选）　市、区县人民政府负责本行政区域内集中式饮用水水源地的保护、治理和管理，应当将集中式饮用水水源地保护纳入本级国民经济和社会发展规划等综合规划，
纳入或列入事项
-/
def check_82603b88909e_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划等综合规划", "市、区县人民政府负责本行政区域内集中式饮用水水源地的保护、治理和管理，", "集中式饮用水水源地保护"⟩
theorem rule_82603b88909e_4 (e : Evidence) :
    review check_82603b88909e_4 e = .missing ↔ gap check_82603b88909e_4 e :=
  gap_iff check_82603b88909e_4 e
example : tests check_82603b88909e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
