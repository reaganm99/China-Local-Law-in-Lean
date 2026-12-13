import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第七条（节选）　市、县（区）人民政府应当明确数据共享责任清单，采取措施消除数据壁垒，推动政务数据共享。
主语或事项与履行记录
-/
def check_998a481e4706_7 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当明确数据共享责任清单，采取措施消除数据壁垒，推动政务数据共享"⟩
theorem rule_998a481e4706_7 (e : Evidence) :
    review check_998a481e4706_7 e = .supports ↔ e.scope check_998a481e4706_7.lead = .yes ∧
      e.subject check_998a481e4706_7.lead = .yes ∧ frameMatches check_998a481e4706_7 e = .yes ∧ e.excepted = .no ∧
      found check_998a481e4706_7 e true = true ∧ found check_998a481e4706_7 e false = false :=
  support_iff check_998a481e4706_7 e
example : tests check_998a481e4706_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第六条（节选）　建设施工应当节约能源和保护环境，在安全施工、污染防治等方面推广采用先进技术、先进设备、先进工艺、新型建筑材料和现代管理方式。
主语或事项与履行记录
-/
def check_873902405857_6 : Rule :=
  ⟨"建设施工", .subject, "应当节约能源和保护环境，在安全施工、污染防治等方面推广采用先进技术、先进设备、先进工艺、新型建筑材料和现代管理方式"⟩
theorem rule_873902405857_6 (e : Evidence) :
    review check_873902405857_6 e = .supports ↔ e.scope check_873902405857_6.lead = .yes ∧
      e.subject check_873902405857_6.lead = .yes ∧ frameMatches check_873902405857_6 e = .yes ∧ e.excepted = .no ∧
      found check_873902405857_6 e true = true ∧ found check_873902405857_6 e false = false :=
  support_iff check_873902405857_6 e
example : tests check_873902405857_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三十二条（节选）　广播、电视、报刊、网络等媒体应当以论坛、专题以及公益广告等形式广泛宣传文明行为促进工作，弘扬文明风尚，宣传褒扬文明行为先进事例，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_268e43b731d9_32 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .subject, "应当以论坛、专题以及公益广告等形式广泛宣传文明行为促进工作，弘扬文明风尚，宣传褒扬文明行为先进事例，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_268e43b731d9_32 (e : Evidence) :
    review check_268e43b731d9_32 e = .supports ↔ e.scope check_268e43b731d9_32.lead = .yes ∧
      e.subject check_268e43b731d9_32.lead = .yes ∧ frameMatches check_268e43b731d9_32 e = .yes ∧ e.excepted = .no ∧
      found check_268e43b731d9_32 e true = true ∧ found check_268e43b731d9_32 e false = false :=
  support_iff check_268e43b731d9_32 e
example : tests check_268e43b731d9_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第九条（节选）　集中式饮用水水源地应当编制专项保护规划。
主语或事项与履行记录
-/
def check_82603b88909e_9 : Rule :=
  ⟨"集中式饮用水水源地", .subject, "应当编制专项保护规划"⟩
theorem rule_82603b88909e_9 (e : Evidence) :
    review check_82603b88909e_9 e = .supports ↔ e.scope check_82603b88909e_9.lead = .yes ∧
      e.subject check_82603b88909e_9.lead = .yes ∧ frameMatches check_82603b88909e_9 e = .yes ∧ e.excepted = .no ∧
      found check_82603b88909e_9 e true = true ∧ found check_82603b88909e_9 e false = false :=
  support_iff check_82603b88909e_9 e
example : tests check_82603b88909e_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
