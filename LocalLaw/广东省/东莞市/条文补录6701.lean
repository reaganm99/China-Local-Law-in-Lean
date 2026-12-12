import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十一条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_77da23ff9927_21 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_77da23ff9927_21 (e : Evidence) :
    review check_77da23ff9927_21 e = .matched ↔ backed check_77da23ff9927_21 e :=
  matched_iff check_77da23ff9927_21 e
example : tests check_77da23ff9927_21 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第二十二条（节选）　车辆运输散体、流体物品的，应当采取密闭、包扎、覆盖等有效防护措施，
同一记录办理事项核对
-/
def check_fa0e74f8f417_22 : Rule :=
  ⟨"车辆运输散体、流体物品的，应当", false, .actTake, "密闭、包扎、覆盖等有效防护措施"⟩
theorem rule_fa0e74f8f417_22 (e : Evidence) :
    review check_fa0e74f8f417_22 e = .matched ↔ backed check_fa0e74f8f417_22 e :=
  matched_iff check_fa0e74f8f417_22 e
example : tests check_fa0e74f8f417_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第八条（节选）　在西部、北部滨河（海）平原水质维护和人居环境改善区，应当实施城市水土保持工程建设，
同一记录办理事项核对
-/
def check_de37a1221e66_8 : Rule :=
  ⟨"在西部、北部滨河（海）平原水质维护和人居环境改善区，应当", false, .actApply, "城市水土保持工程建设"⟩
theorem rule_de37a1221e66_8 (e : Evidence) :
    review check_de37a1221e66_8 e = .matched ↔ backed check_de37a1221e66_8 e :=
  matched_iff check_de37a1221e66_8 e
example : tests check_de37a1221e66_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第九条（节选）　在东部、南部低山丘陵台地水源涵养和生态保护区，应当实施矿山水土保持功能恢复治理，
同一记录办理事项核对
-/
def check_de37a1221e66_9 : Rule :=
  ⟨"在东部、南部低山丘陵台地水源涵养和生态保护区，应当", false, .actApply, "矿山水土保持功能恢复治理"⟩
theorem rule_de37a1221e66_9 (e : Evidence) :
    review check_de37a1221e66_9 e = .matched ↔ backed check_de37a1221e66_9 e :=
  matched_iff check_de37a1221e66_9 e
example : tests check_de37a1221e66_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十七条（节选）　依法应当编制水土保持方案的生产建设项目中的水土保持设施，
同一记录办理事项核对
-/
def check_de37a1221e66_17 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目中的水土保持设施"⟩
theorem rule_de37a1221e66_17 (e : Evidence) :
    review check_de37a1221e66_17 e = .matched ↔ backed check_de37a1221e66_17 e :=
  matched_iff check_de37a1221e66_17 e
example : tests check_de37a1221e66_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第十九条（节选）　零散工业废水处理单位应当检查维护运输专用车辆，
同一记录办理事项核对
-/
def check_5075cc15ef91_19 : Rule :=
  ⟨"零散工业废水处理单位应当", false, .actInspect, "维护运输专用车辆"⟩
theorem rule_5075cc15ef91_19 (e : Evidence) :
    review check_5075cc15ef91_19 e = .matched ↔ backed check_5075cc15ef91_19 e :=
  matched_iff check_5075cc15ef91_19 e
example : tests check_5075cc15ef91_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第三十八条（节选）　市生态环境部门在江库联网工程中水库、湖泊的周围应当设置截污设施，
同一记录办理事项核对
-/
def check_9e981f3d65a4_38 : Rule :=
  ⟨"市生态环境部门在江库联网工程中水库、湖泊的周围应当", false, .actSetUp, "截污设施"⟩
theorem rule_9e981f3d65a4_38 (e : Evidence) :
    review check_9e981f3d65a4_38 e = .matched ↔ backed check_9e981f3d65a4_38 e :=
  matched_iff check_9e981f3d65a4_38 e
example : tests check_9e981f3d65a4_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
