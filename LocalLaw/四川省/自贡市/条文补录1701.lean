import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第八条（节选）　市、县级人民政府应当加强对历史文化名城保护工作的监督检查，
加强工作
-/
def check_336cf44b95eb_8 : Rule := ⟨"市、县级人民政府", .strengthen, "对历史文化名城保护工作的监督检查"⟩
theorem rule_336cf44b95eb_8 (e : Evidence) :
    review check_336cf44b95eb_8 e = .missing ↔ gap check_336cf44b95eb_8 e :=
  gap_iff check_336cf44b95eb_8 e
example : tests check_336cf44b95eb_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当开展常态化营商环境宣传工作，
开展活动
-/
def check_998a481e4706_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", .conduct, "常态化营商环境宣传工作"⟩
theorem rule_998a481e4706_25 (e : Evidence) :
    review check_998a481e4706_25 e = .missing ↔ gap check_998a481e4706_25 e :=
  gap_iff check_998a481e4706_25 e
example : tests check_998a481e4706_25 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十一条（节选）　建设单位、工程监理单位应当加强施工现场日常检查并监督施工单位落实消防安全措施。
加强工作
-/
def check_873902405857_31 : Rule := ⟨"建设单位、工程监理单位", .strengthen, "施工现场日常检查并监督施工单位落实消防安全措施"⟩
theorem rule_873902405857_31 (e : Evidence) :
    review check_873902405857_31 e = .missing ↔ gap check_873902405857_31 e :=
  gap_iff check_873902405857_31 e
example : tests check_873902405857_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十四条（节选）　市、县级人民政府及其有关单位应当组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等各类群众性文明创建活动。
组织开展活动
-/
def check_268e43b731d9_24 : Rule := ⟨"市、县级人民政府及其有关单位", .organizeConduct, "文明城市、文明村镇、文明单位、文明家庭、文明校园等各类群众性文明创建活动"⟩
theorem rule_268e43b731d9_24 (e : Evidence) :
    review check_268e43b731d9_24 e = .missing ↔ gap check_268e43b731d9_24 e :=
  gap_iff check_268e43b731d9_24 e
example : tests check_268e43b731d9_24 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十六条（节选）　工会、共青团、妇联、残联等群团组织应当组织开展关爱困难家庭、空巢老人、留守儿童、残疾人等社会公益活动。
组织开展活动
-/
def check_268e43b731d9_26 : Rule := ⟨"工会、共青团、妇联、残联等群团组织", .organizeConduct, "关爱困难家庭、空巢老人、留守儿童、残疾人等社会公益活动"⟩
theorem rule_268e43b731d9_26 (e : Evidence) :
    review check_268e43b731d9_26 e = .missing ↔ gap check_268e43b731d9_26 e :=
  gap_iff check_268e43b731d9_26 e
example : tests check_268e43b731d9_26 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四条（节选）　市、县级人民政府应当加强对物业管理活动及其监督管理工作的领导，
加强工作
-/
def check_7e556fc8ed1b_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对物业管理活动及其监督管理工作的领导"⟩
theorem rule_7e556fc8ed1b_4 (e : Evidence) :
    review check_7e556fc8ed1b_4 e = .missing ↔ gap check_7e556fc8ed1b_4 e :=
  gap_iff check_7e556fc8ed1b_4 e
example : tests check_7e556fc8ed1b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
