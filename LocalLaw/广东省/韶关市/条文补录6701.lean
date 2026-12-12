import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十条（节选）　城镇集中建设区外城镇开发边界内的村庄，尚未编制详细规划的，可以编制村庄规划。
同一记录可选事项核对
-/
def check_3b9c2e28eaf3_10 : Rule :=
  ⟨"城镇集中建设区外城镇开发边界内的村庄，尚未编制详细规划的，可以", true, .actPrepare, "村庄规划"⟩
theorem rule_3b9c2e28eaf3_10 (e : Evidence) :
    review check_3b9c2e28eaf3_10 e = .matched ↔ backed check_3b9c2e28eaf3_10 e :=
  matched_iff check_3b9c2e28eaf3_10 e
example : tests check_3b9c2e28eaf3_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第二十条（节选）　举办农村民俗活动、文艺演出等大型群众性活动，应当落实消防安全措施。
同一记录办理事项核对
-/
def check_61f57272cf02_20 : Rule :=
  ⟨"举办农村民俗活动、文艺演出等大型群众性活动，应当", false, .actImplement, "消防安全措施"⟩
theorem rule_61f57272cf02_20 (e : Evidence) :
    review check_61f57272cf02_20 e = .matched ↔ backed check_61f57272cf02_20 e :=
  matched_iff check_61f57272cf02_20 e
example : tests check_61f57272cf02_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十三条（节选）　有关的专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_a8ca1805338b_43 : Rule :=
  ⟨"有关的专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_a8ca1805338b_43 (e : Evidence) :
    review check_a8ca1805338b_43 e = .matched ↔ backed check_a8ca1805338b_43 e :=
  matched_iff check_a8ca1805338b_43 e
example : tests check_a8ca1805338b_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十二条（节选）　南雄市人民政府应当设置珠玑古巷历史文化资源保护对象的保护标识，
同一记录办理事项核对
-/
def check_53ddcadd0308_22 : Rule :=
  ⟨"南雄市人民政府应当", false, .actSetUp, "珠玑古巷历史文化资源保护对象的保护标识"⟩
theorem rule_53ddcadd0308_22 (e : Evidence) :
    review check_53ddcadd0308_22 e = .matched ↔ backed check_53ddcadd0308_22 e :=
  matched_iff check_53ddcadd0308_22 e
example : tests check_53ddcadd0308_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立红色资源保护联席会议制度，
同一记录办理事项核对
-/
def check_6ed8869a1378_5 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actBuild, "红色资源保护联席会议制度"⟩
theorem rule_6ed8869a1378_5 (e : Evidence) :
    review check_6ed8869a1378_5 e = .matched ↔ backed check_6ed8869a1378_5 e :=
  matched_iff check_6ed8869a1378_5 e
example : tests check_6ed8869a1378_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
