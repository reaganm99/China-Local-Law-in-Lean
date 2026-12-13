import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第十七条（节选）　沿街建（构）筑物的所有者、使用者应当维护和保持建（构）筑物外立面的外观清洁、安全牢固。
主语或事项与履行记录
-/
def check_574d7433afa3_17 : Rule :=
  ⟨"沿街建（构）筑物的所有者、使用者", .subject, "应当维护和保持建（构）筑物外立面的外观清洁、安全牢固"⟩
theorem rule_574d7433afa3_17 (e : Evidence) :
    review check_574d7433afa3_17 e = .supports ↔ e.scope check_574d7433afa3_17.lead = .yes ∧
      e.subject check_574d7433afa3_17.lead = .yes ∧ frameMatches check_574d7433afa3_17 e = .yes ∧ e.excepted = .no ∧
      found check_574d7433afa3_17 e true = true ∧ found check_574d7433afa3_17 e false = false :=
  support_iff check_574d7433afa3_17 e
example : tests check_574d7433afa3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第三十四条（节选）　城市管理行政执法工作所需经费应当列入本级财政预算。
主语或事项与履行记录
-/
def check_574d7433afa3_34 : Rule :=
  ⟨"城市管理行政执法工作所需经费", .subject, "应当列入本级财政预算"⟩
theorem rule_574d7433afa3_34 (e : Evidence) :
    review check_574d7433afa3_34 e = .supports ↔ e.scope check_574d7433afa3_34.lead = .yes ∧
      e.subject check_574d7433afa3_34.lead = .yes ∧ frameMatches check_574d7433afa3_34 e = .yes ∧ e.excepted = .no ∧
      found check_574d7433afa3_34 e true = true ∧ found check_574d7433afa3_34 e false = false :=
  support_iff check_574d7433afa3_34 e
example : tests check_574d7433afa3_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十八条（节选）　在风景名胜区内设置店面招牌、标识标牌、电子显示屏，安装太阳能、遮阳棚、遮雨棚、空调外机、油烟机、排气扇（管），张贴宣传品等，应当符合管理机构的统一规范。
主语或事项与履行记录
-/
def check_1477b432ceba_28 : Rule :=
  ⟨"在风景名胜区内设置店面招牌、标识标牌、电子显示屏，安装太阳能、遮阳棚、遮雨棚、空调外机、油烟机、排气扇（管），张贴宣传品等，", .subject, "应当符合管理机构的统一规范"⟩
theorem rule_1477b432ceba_28 (e : Evidence) :
    review check_1477b432ceba_28 e = .supports ↔ e.scope check_1477b432ceba_28.lead = .yes ∧
      e.subject check_1477b432ceba_28.lead = .yes ∧ frameMatches check_1477b432ceba_28 e = .yes ∧ e.excepted = .no ∧
      found check_1477b432ceba_28 e true = true ∧ found check_1477b432ceba_28 e false = false :=
  support_iff check_1477b432ceba_28 e
example : tests check_1477b432ceba_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第二十三条（节选）　在风景区内设置店面招牌、标识标牌、电子显示屏，安装太阳能、遮阳棚、遮雨棚、空调外机、油烟机、排气扇（管），张贴宣传品等，应当符合风景区管理机构的统一规范。
主语或事项与履行记录
-/
def check_d08131d3167d_23 : Rule :=
  ⟨"在风景区内设置店面招牌、标识标牌、电子显示屏，安装太阳能、遮阳棚、遮雨棚、空调外机、油烟机、排气扇（管），张贴宣传品等，", .subject, "应当符合风景区管理机构的统一规范"⟩
theorem rule_d08131d3167d_23 (e : Evidence) :
    review check_d08131d3167d_23 e = .supports ↔ e.scope check_d08131d3167d_23.lead = .yes ∧
      e.subject check_d08131d3167d_23.lead = .yes ∧ frameMatches check_d08131d3167d_23 e = .yes ∧ e.excepted = .no ∧
      found check_d08131d3167d_23 e true = true ∧ found check_d08131d3167d_23 e false = false :=
  support_iff check_d08131d3167d_23 e
example : tests check_d08131d3167d_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第三十条（节选）　风景区内的交通、服务等项目，应当由风景区管理机构依照有关法律、法规和风景区规划，采用招标等公平竞争的方式确定经营者。
主语或事项与履行记录
-/
def check_d08131d3167d_30 : Rule :=
  ⟨"风景区内的交通、服务等项目，", .subject, "应当由风景区管理机构依照有关法律、法规和风景区规划，采用招标等公平竞争的方式确定经营者"⟩
theorem rule_d08131d3167d_30 (e : Evidence) :
    review check_d08131d3167d_30 e = .supports ↔ e.scope check_d08131d3167d_30.lead = .yes ∧
      e.subject check_d08131d3167d_30.lead = .yes ∧ frameMatches check_d08131d3167d_30 e = .yes ∧ e.excepted = .no ∧
      found check_d08131d3167d_30 e true = true ∧ found check_d08131d3167d_30 e false = false :=
  support_iff check_d08131d3167d_30 e
example : tests check_d08131d3167d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
