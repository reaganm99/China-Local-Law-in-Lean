import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二十一条　筹备组应当自成立之日起六十日内，组织召开首次业主大会会议。
筹备组履行职责的期限，应当到首次业主大会会议选举产生业主委员会之日终止。
期限余量 · 「自成立之日起六十日内」
-/
def left_ff80818190735063019102dbc3d15caa := remaining .day 60
theorem rule_ff80818190735063019102dbc3d15caa (used : Nat) :
    (∃ r : Int, left_ff80818190735063019102dbc3d15caa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818190735063019102dbc3d15caa .day 59, left_ff80818190735063019102dbc3d15caa .day 60, left_ff80818190735063019102dbc3d15caa .day 61, left_ff80818190735063019102dbc3d15caa .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文
第三十六条　违反本条例第二十五条规定，未经批准擅自迁移历史建筑的，由县级人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处十万元以上二十万元以下罚款，对个人并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_2c90e5bb6a291f86016ab58421200d1a := inBand 2000000 10000000
theorem rule_2c90e5bb6a291f86016ab58421200d1a (fen : Nat) :
    fine_2c90e5bb6a291f86016ab58421200d1a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5bb6a291f86016ab58421200d1a 1999999, fine_2c90e5bb6a291f86016ab58421200d1a 2000000, fine_2c90e5bb6a291f86016ab58421200d1a 10000000, fine_2c90e5bb6a291f86016ab58421200d1a 10000001) =
    (false, true, true, false) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文
第二十九条　违反本条例规定，在噪声敏感建筑物集中区域从事经营性的产生噪声污染的切割作业的，由生态环境主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081818f9594d6018fa9ab540613e7 := inBand 5000000 20000000
theorem rule_ff8081818f9594d6018fa9ab540613e7 (fen : Nat) :
    fine_ff8081818f9594d6018fa9ab540613e7 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081818f9594d6018fa9ab540613e7 4999999, fine_ff8081818f9594d6018fa9ab540613e7 5000000, fine_ff8081818f9594d6018fa9ab540613e7 20000000, fine_ff8081818f9594d6018fa9ab540613e7 20000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第三十五条　禁止擅自在城市道路施划停车泊位。
城市道路范围内，在不影响行人、车辆通行的情况下，城市管理主管部门会同公安机关交通管理部门可以依法施划停车泊位。禁止占用停车泊位从事经营或者其他活动。
县级以上人民政府城市管理主管部门应当建立公共停车数字化信息系统，并向社会发布停车信息。公共停车场经营者应当自经营之日起五个工作日内将停车信息纳入公共停车数字化信息系统。
期限余量 · 「自经营之日起五个工作日内」
-/
def left_4028abcc612777930161282ca2ed6fc3 := remaining .workday 5
theorem rule_4028abcc612777930161282ca2ed6fc3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ca2ed6fc3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161282ca2ed6fc3 .workday 4, left_4028abcc612777930161282ca2ed6fc3 .workday 5, left_4028abcc612777930161282ca2ed6fc3 .workday 6, left_4028abcc612777930161282ca2ed6fc3 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第十五条　燃气设施建设工程应当符合燃气发展规划，配套建设燃气安全设施，对燃气设施建设项目范围内涉及安全生产的危险、有害因素等进行安全评价。
在燃气发展规划确定的燃气管网覆盖范围内进行新区建设、旧区改造，应当配套建设燃气管道设施，与房屋和道路等主体工程同时设计、同时施工、同时竣工验收、同时移交建设档案资料，并自竣工验收合格之日起15日内，将竣工验收情况报市、县（市、区）人民政府住房和城乡建设主管部门备案，同时向市、县（市、区）人民政府城市管理部门报告。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_ff8081818a1cb546018a2c18375542d9 := remaining .day 15
theorem rule_ff8081818a1cb546018a2c18375542d9 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a2c18375542d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb546018a2c18375542d9 .day 14, left_ff8081818a1cb546018a2c18375542d9 .day 15, left_ff8081818a1cb546018a2c18375542d9 .day 16, left_ff8081818a1cb546018a2c18375542d9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文
第十八条　违反本条例第九条规定，采矿权人未制定矿区生态修复年度计划的，由市、县（市、区）人民政府自然资源主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818199e72aa4019a0b454dfa1582 := inBand 2000000 10000000
theorem rule_ff80818199e72aa4019a0b454dfa1582 (fen : Nat) :
    fine_ff80818199e72aa4019a0b454dfa1582 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818199e72aa4019a0b454dfa1582 1999999, fine_ff80818199e72aa4019a0b454dfa1582 2000000, fine_ff80818199e72aa4019a0b454dfa1582 10000000, fine_ff80818199e72aa4019a0b454dfa1582 10000001) =
    (false, true, true, false) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第三十六条　机动车所有人或者驾驶人应当自接到公安机关交通管理部门发出的道路交通安全违法行为处理通知或者记录通知之日起三十日内接受处理。
执行职务的交通警察发现机动车在本市道路交通违法行为记录累积达到十起以上，道路交通违法行为人无正当理由未在规定期限内接受处理的，公安机关交通管理部门可以扣留机动车行驶证或者机动车。接受处理后，公安机关交通管理部门应当立即返还机动车行驶证或者机动车。
期限余量 · 「自接到公安机关交通管理部门发出的道路交通安全违法行为处理通知或者记录通知之日起三十日内」
-/
def left_ff8081817ddb134a017ddc249574033c := remaining .day 30
theorem rule_ff8081817ddb134a017ddc249574033c (used : Nat) :
    (∃ r : Int, left_ff8081817ddb134a017ddc249574033c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ddb134a017ddc249574033c .day 29, left_ff8081817ddb134a017ddc249574033c .day 30, left_ff8081817ddb134a017ddc249574033c .day 31, left_ff8081817ddb134a017ddc249574033c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
