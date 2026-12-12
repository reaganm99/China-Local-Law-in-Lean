import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第九条（节选）　各级人民政府应当设置垃圾分类回收装置，
同一记录办理事项核对
-/
def check_e06515dc428c_9 : Rule :=
  ⟨"各级人民政府应当", false, .actSetUp, "垃圾分类回收装置"⟩
theorem rule_e06515dc428c_9 (e : Evidence) :
    review check_e06515dc428c_9 e = .matched ↔ backed check_e06515dc428c_9 e :=
  matched_iff check_e06515dc428c_9 e
example : tests check_e06515dc428c_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第三十八条（节选）　对历史建筑进行外部修缮、装饰、添加设施以及改变历史建筑结构的，应当编制修缮方案，
同一记录办理事项核对
-/
def check_7677cf8e5ebb_38 : Rule :=
  ⟨"对历史建筑进行外部修缮、装饰、添加设施以及改变历史建筑结构的，应当", false, .actPrepare, "修缮方案"⟩
theorem rule_7677cf8e5ebb_38 (e : Evidence) :
    review check_7677cf8e5ebb_38 e = .matched ↔ backed check_7677cf8e5ebb_38 e :=
  matched_iff check_7677cf8e5ebb_38 e
example : tests check_7677cf8e5ebb_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三十一条（节选）　挖掘城市道路施工现场应当设置封闭的挡护设施、安全警示灯和公告牌。
同一记录办理事项核对
-/
def check_a8236ae3b22d_31 : Rule :=
  ⟨"挖掘城市道路施工现场应当", false, .actSetUp, "封闭的挡护设施、安全警示灯和公告牌"⟩
theorem rule_a8236ae3b22d_31 (e : Evidence) :
    review check_a8236ae3b22d_31 e = .matched ↔ backed check_a8236ae3b22d_31 e :=
  matched_iff check_a8236ae3b22d_31 e
example : tests check_a8236ae3b22d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第六条（节选）　公民应当遵守社会公德，
同一记录办理事项核对
-/
def check_5234542de907_6 : Rule :=
  ⟨"公民应当", false, .actObserve, "社会公德"⟩
theorem rule_5234542de907_6 (e : Evidence) :
    review check_5234542de907_6 e = .matched ↔ backed check_5234542de907_6 e :=
  matched_iff check_5234542de907_6 e
example : tests check_5234542de907_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第二十条（节选）　旅游者应当遵守有关法律、法规和社会公德，
同一记录办理事项核对
-/
def check_ce9593fa4c29_20 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "有关法律、法规和社会公德"⟩
theorem rule_ce9593fa4c29_20 (e : Evidence) :
    review check_ce9593fa4c29_20 e = .matched ↔ backed check_ce9593fa4c29_20 e :=
  matched_iff check_ce9593fa4c29_20 e
example : tests check_ce9593fa4c29_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第二十九条（节选）　市、县（市）区公共图书馆应当设立盲人有声读物阅览室，
同一记录办理事项核对
-/
def check_c2108b97db0c_29 : Rule :=
  ⟨"市、县（市）区公共图书馆应当", false, .actCreate, "盲人有声读物阅览室"⟩
theorem rule_c2108b97db0c_29 (e : Evidence) :
    review check_c2108b97db0c_29 e = .matched ↔ backed check_c2108b97db0c_29 e :=
  matched_iff check_c2108b97db0c_29 e
example : tests check_c2108b97db0c_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第十七条（节选）　当事人在限期内自行改正或拆除违法建设有困难的，可以申请违法建设治理机关代为改正或拆除，
同一记录可选事项核对
-/
def check_8245e507c89a_17 : Rule :=
  ⟨"当事人在限期内自行改正或拆除违法建设有困难的，可以", true, .actApplyFor, "违法建设治理机关代为改正或拆除"⟩
theorem rule_8245e507c89a_17 (e : Evidence) :
    review check_8245e507c89a_17 e = .matched ↔ backed check_8245e507c89a_17 e :=
  matched_iff check_8245e507c89a_17 e
example : tests check_8245e507c89a_17 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
