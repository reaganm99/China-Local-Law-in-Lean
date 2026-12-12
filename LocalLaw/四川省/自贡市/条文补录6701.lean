import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第九条（节选）　保护规划可以划定保护山体周边的建设控制区，
同一记录可选事项核对
-/
def check_4fb45ad8b517_9 : Rule :=
  ⟨"保护规划可以", true, .actDemarcate, "保护山体周边的建设控制区"⟩
theorem rule_4fb45ad8b517_9 (e : Evidence) :
    review check_4fb45ad8b517_9 e = .matched ↔ backed check_4fb45ad8b517_9 e :=
  matched_iff check_4fb45ad8b517_9 e
example : tests check_4fb45ad8b517_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第五十六条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_ae10cae5e257_56 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_ae10cae5e257_56 (e : Evidence) :
    review check_ae10cae5e257_56 e = .matched ↔ backed check_ae10cae5e257_56 e :=
  matched_iff check_ae10cae5e257_56 e
example : tests check_ae10cae5e257_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十五条（节选）　交通运输、商务、海关、税务等部门和单位应当完善跨境贸易便利化措施，
同一记录办理事项核对
-/
def check_998a481e4706_15 : Rule :=
  ⟨"交通运输、商务、海关、税务等部门和单位应当", false, .actImprove, "跨境贸易便利化措施"⟩
theorem rule_998a481e4706_15 (e : Evidence) :
    review check_998a481e4706_15 e = .matched ↔ backed check_998a481e4706_15 e :=
  matched_iff check_998a481e4706_15 e
example : tests check_998a481e4706_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第九条（节选）　建设单位直接发包的专业工程，专业承包单位应当接受总承包单位的现场管理，
同一记录办理事项核对
-/
def check_873902405857_9 : Rule :=
  ⟨"建设单位直接发包的专业工程，专业承包单位应当", false, .actUndergo, "总承包单位的现场管理"⟩
theorem rule_873902405857_9 (e : Evidence) :
    review check_873902405857_9 e = .matched ↔ backed check_873902405857_9 e :=
  matched_iff check_873902405857_9 e
example : tests check_873902405857_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第十八条（节选）　拆除工程施工单位应当采取降尘和安全措施，
同一记录办理事项核对
-/
def check_873902405857_18 : Rule :=
  ⟨"拆除工程施工单位应当", false, .actTake, "降尘和安全措施"⟩
theorem rule_873902405857_18 (e : Evidence) :
    review check_873902405857_18 e = .matched ↔ backed check_873902405857_18 e :=
  matched_iff check_873902405857_18 e
example : tests check_873902405857_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二十六条（节选）　市、区县人民政府应当组织生态环境等有关部门，
同一记录办理事项核对
-/
def check_82603b88909e_26 : Rule :=
  ⟨"市、区县人民政府应当", false, .actOrganize, "生态环境等有关部门"⟩
theorem rule_82603b88909e_26 (e : Evidence) :
    review check_82603b88909e_26 e = .matched ↔ backed check_82603b88909e_26 e :=
  matched_iff check_82603b88909e_26 e
example : tests check_82603b88909e_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
