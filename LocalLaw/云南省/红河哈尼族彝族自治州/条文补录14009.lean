import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第三条（节选）　与三海保护管理活动有关的单位和个人，应当遵守本条例。
主语或事项与履行记录
-/
def check_edd8197f25fa_3 : Rule :=
  ⟨"与三海保护管理活动有关的单位和个人，", .subject, "应当遵守本条例"⟩
theorem rule_edd8197f25fa_3 (e : Evidence) :
    review check_edd8197f25fa_3 e = .supports ↔ e.scope check_edd8197f25fa_3.lead = .yes ∧
      e.subject check_edd8197f25fa_3.lead = .yes ∧ frameMatches check_edd8197f25fa_3 e = .yes ∧ e.excepted = .no ∧
      found check_edd8197f25fa_3 e true = true ∧ found check_edd8197f25fa_3 e false = false :=
  support_iff check_edd8197f25fa_3 e
example : tests check_edd8197f25fa_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十一条（节选）　公共停车场、大中型商场、酒店餐饮、文化娱乐等场所应当将停车信息纳入城市管理综合信息系统。
主语或事项与履行记录
-/
def check_e574ee3bd24c_21 : Rule :=
  ⟨"公共停车场、大中型商场、酒店餐饮、文化娱乐等场所", .subject, "应当将停车信息纳入城市管理综合信息系统"⟩
theorem rule_e574ee3bd24c_21 (e : Evidence) :
    review check_e574ee3bd24c_21 e = .supports ↔ e.scope check_e574ee3bd24c_21.lead = .yes ∧
      e.subject check_e574ee3bd24c_21.lead = .yes ∧ frameMatches check_e574ee3bd24c_21 e = .yes ∧ e.excepted = .no ∧
      found check_e574ee3bd24c_21 e true = true ∧ found check_e574ee3bd24c_21 e false = false :=
  support_iff check_e574ee3bd24c_21 e
example : tests check_e574ee3bd24c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
