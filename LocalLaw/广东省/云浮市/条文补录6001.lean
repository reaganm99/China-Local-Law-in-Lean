import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第二十二条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益内容的，应当依法举行论证会、听证会或者以其他方式公开听取意见，并向制定机关作出书面说明。
同案两步履行核对
-/
def check_2a8025cadf57_22 : Rule :=
  ⟨"拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益内容的，应当", "依法举行论证会、听证会或者以其他方式公开听取意见", "并", "向制定机关作出书面说明", .must⟩
theorem rule_2a8025cadf57_22 (e : Evidence) :
    review check_2a8025cadf57_22 e = .met ↔ complete check_2a8025cadf57_22 e :=
  met_iff check_2a8025cadf57_22 e
example : tests check_2a8025cadf57_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第七条（节选）　一切单位和个人都应当尊重市容和环境卫生工作人员及其劳动，不得妨碍、阻扰市容和环境卫生工作人员履行职责。
同案履行及禁止核对
-/
def check_00aef399f7f7_7 : Rule :=
  ⟨"一切单位和个人都应当", "尊重市容和环境卫生工作人员及其劳动", "不得", "妨碍、阻扰市容和环境卫生工作人员履行职责", .mustNot⟩
theorem rule_00aef399f7f7_7 (e : Evidence) :
    review check_00aef399f7f7_7 e = .met ↔ complete check_00aef399f7f7_7 e :=
  met_iff check_00aef399f7f7_7 e
example : tests check_00aef399f7f7_7 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十条（节选）　排水户应当接受监测，如实提供有关资料。
并列行动分别核对
-/
def check_a17d194bf51c_30 : Rule :=
  ⟨"排水户应当", "接受监测", "", "如实提供有关资料", .must⟩
theorem rule_a17d194bf51c_30 (e : Evidence) :
    review check_a17d194bf51c_30 e = .met ↔ complete check_a17d194bf51c_30 e :=
  met_iff check_a17d194bf51c_30 e
example : tests check_a17d194bf51c_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第二十二条（节选）　运输石材废渣、灰浆等散装、流体物料的车辆应当采取密闭运输或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_4f588c050059_22 : Rule :=
  ⟨"运输石材废渣、灰浆等散装、流体物料的车辆应当", "采取密闭运输或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_4f588c050059_22 (e : Evidence) :
    review check_4f588c050059_22 e = .met ↔ complete check_4f588c050059_22 e :=
  met_iff check_4f588c050059_22 e
example : tests check_4f588c050059_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十五条（节选）　在磨刀山遗址的建设控制地带内进行建设工程，应当依法取得建设工程规划许可，不得破坏磨刀山遗址的历史风貌。
同案履行及禁止核对
-/
def check_ff5339fdfd24_15 : Rule :=
  ⟨"在磨刀山遗址的建设控制地带内进行建设工程，应当", "依法取得建设工程规划许可", "不得", "破坏磨刀山遗址的历史风貌", .mustNot⟩
theorem rule_ff5339fdfd24_15 (e : Evidence) :
    review check_ff5339fdfd24_15 e = .met ↔ complete check_ff5339fdfd24_15 e :=
  met_iff check_ff5339fdfd24_15 e
example : tests check_ff5339fdfd24_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
