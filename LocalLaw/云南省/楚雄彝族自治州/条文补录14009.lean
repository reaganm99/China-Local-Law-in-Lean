import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十四条（节选）　考古遗址公园规划范围内的建设工程、生产生活设施的风格、形式、高度、体量、色调等，应当与元谋人遗址的历史风貌和周边自然环境相协调。
主语或事项与履行记录
-/
def check_faceed255dce_14 : Rule :=
  ⟨"考古遗址公园规划范围内的建设工程、生产生活设施的风格、形式、高度、体量、色调等，", .subject, "应当与元谋人遗址的历史风貌和周边自然环境相协调"⟩
theorem rule_faceed255dce_14 (e : Evidence) :
    review check_faceed255dce_14 e = .supports ↔ e.scope check_faceed255dce_14.lead = .yes ∧
      e.subject check_faceed255dce_14.lead = .yes ∧ frameMatches check_faceed255dce_14 e = .yes ∧ e.excepted = .no ∧
      found check_faceed255dce_14 e true = true ∧ found check_faceed255dce_14 e false = false :=
  support_iff check_faceed255dce_14 e
example : tests check_faceed255dce_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十一条（节选）　划定跨行政区域的河流、湖泊（水库）的岸线范围，应当加强与相邻地区同级人民政府沟通和协商，保障岸线保护管理的协调统一。
主语或事项与履行记录
-/
def check_bb2e60a752e5_11 : Rule :=
  ⟨"划定跨行政区域的河流、湖泊（水库）的岸线范围，", .subject, "应当加强与相邻地区同级人民政府沟通和协商，保障岸线保护管理的协调统一"⟩
theorem rule_bb2e60a752e5_11 (e : Evidence) :
    review check_bb2e60a752e5_11 e = .supports ↔ e.scope check_bb2e60a752e5_11.lead = .yes ∧
      e.subject check_bb2e60a752e5_11.lead = .yes ∧ frameMatches check_bb2e60a752e5_11 e = .yes ∧ e.excepted = .no ∧
      found check_bb2e60a752e5_11 e true = true ∧ found check_bb2e60a752e5_11 e false = false :=
  support_iff check_bb2e60a752e5_11 e
example : tests check_bb2e60a752e5_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十五条（节选）　河湖岸线的利用，应当树立在保护中合理利用、在利用中促进保护的理念。
主语或事项与履行记录
-/
def check_bb2e60a752e5_25 : Rule :=
  ⟨"河湖岸线的利用，", .subject, "应当树立在保护中合理利用、在利用中促进保护的理念"⟩
theorem rule_bb2e60a752e5_25 (e : Evidence) :
    review check_bb2e60a752e5_25 e = .supports ↔ e.scope check_bb2e60a752e5_25.lead = .yes ∧
      e.subject check_bb2e60a752e5_25.lead = .yes ∧ frameMatches check_bb2e60a752e5_25 e = .yes ∧ e.excepted = .no ∧
      found check_bb2e60a752e5_25 e true = true ∧ found check_bb2e60a752e5_25 e false = false :=
  support_iff check_bb2e60a752e5_25 e
example : tests check_bb2e60a752e5_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
