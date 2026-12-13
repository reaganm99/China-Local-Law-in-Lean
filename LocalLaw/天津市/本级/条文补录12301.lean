import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第三十二条（节选）　按照年度综合整修和保护利用计划需要腾迁历史风貌建筑的，历史风貌建筑整理机构应当按照与历史风貌建筑所有权人、使用人协商一致的标准提供货币安置或者异地房屋安置。
触发事实下的义务记录
-/
def check_69180cb24895_32 : Rule :=
  ⟨"按照年度综合整修和保护利用计划需要腾迁历史风貌建筑的", "历史风貌建筑整理机构", "按照与历史风貌建筑所有权人、使用人协商一致的标准提供货币安置或者异地房屋安置", .condition, .duty⟩
theorem rule_69180cb24895_32 (e : Evidence) :
    review check_69180cb24895_32 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_69180cb24895_32.condition = .yes ∧
      e.sameSubject check_69180cb24895_32.subject = .yes ∧ stageFact check_69180cb24895_32 e = .yes ∧
      e.occurrence check_69180cb24895_32.action = .yes :=
  positive_iff check_69180cb24895_32 e
example : tests check_69180cb24895_32 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第三十七条（节选）　开启式桥梁开启时，各种船只、车辆应当在距桥梁五十米以外的地方停泊或者停驶，待许可通行的信号发出后方可通过。
办理场合下的义务记录
-/
def check_8bb03f697d33_37 : Rule :=
  ⟨"开启式桥梁开启时", "各种船只、车辆", "在距桥梁五十米以外的地方停泊或者停驶，待许可通行的信号发出后方可通过", .during, .duty⟩
theorem rule_8bb03f697d33_37 (e : Evidence) :
    review check_8bb03f697d33_37 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8bb03f697d33_37.condition = .yes ∧
      e.sameSubject check_8bb03f697d33_37.subject = .yes ∧ stageFact check_8bb03f697d33_37 e = .yes ∧
      e.occurrence check_8bb03f697d33_37.action = .yes :=
  positive_iff check_8bb03f697d33_37 e
example : tests check_8bb03f697d33_37 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三十三条（节选）　客运出租汽车经营者与客运出租汽车驾驶员对客运出租汽车运营车辆所有权发生争议的，可以向人民法院起诉申请确权。
触发事实下的可选路径记录
-/
def check_1dfc1a041c05_33 : Rule :=
  ⟨"客运出租汽车经营者与客运出租汽车驾驶员对客运出租汽车运营车辆所有权发生争议的", "", "向人民法院起诉申请确权", .condition, .option⟩
theorem rule_1dfc1a041c05_33 (e : Evidence) :
    review check_1dfc1a041c05_33 e = .selected ↔ e.scope = .yes ∧ e.facts check_1dfc1a041c05_33.condition = .yes ∧
      e.sameSubject check_1dfc1a041c05_33.subject = .yes ∧ stageFact check_1dfc1a041c05_33 e = .yes ∧
      e.occurrence check_1dfc1a041c05_33.action = .yes :=
  positive_iff check_1dfc1a041c05_33 e
example : tests check_1dfc1a041c05_33 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十五条（节选）　未成年人住所地的居民委员会、村民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及学校、幼儿园等有关密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的，应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
触发事实下的义务记录
-/
def check_c3fd5a83cc88_45 : Rule :=
  ⟨"未成年人住所地的居民委员会、村民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及学校、幼儿园等有关密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的", "", "予以批评教育、劝诫制止，必要时督促其接受家庭教育指导", .condition, .duty⟩
theorem rule_c3fd5a83cc88_45 (e : Evidence) :
    review check_c3fd5a83cc88_45 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_c3fd5a83cc88_45.condition = .yes ∧
      e.sameSubject check_c3fd5a83cc88_45.subject = .yes ∧ stageFact check_c3fd5a83cc88_45 e = .yes ∧
      e.occurrence check_c3fd5a83cc88_45.action = .yes :=
  positive_iff check_c3fd5a83cc88_45 e
example : tests check_c3fd5a83cc88_45 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十八条（节选）　未成年人的父母离婚时，应当妥善处理未成年子女的抚养、教育、探望、财产等事宜，听取有表达意愿能力未成年人的意见。
办理场合下的义务记录
-/
def check_e3984df81cb9_18 : Rule :=
  ⟨"未成年人的父母离婚时", "", "妥善处理未成年子女的抚养、教育、探望、财产等事宜，听取有表达意愿能力未成年人的意见", .during, .duty⟩
theorem rule_e3984df81cb9_18 (e : Evidence) :
    review check_e3984df81cb9_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_e3984df81cb9_18.condition = .yes ∧
      e.sameSubject check_e3984df81cb9_18.subject = .yes ∧ stageFact check_e3984df81cb9_18 e = .yes ∧
      e.occurrence check_e3984df81cb9_18.action = .yes :=
  positive_iff check_e3984df81cb9_18 e
example : tests check_e3984df81cb9_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第四十二条（节选）　（二）在道路停车泊位内停放时，车身不得超出停车泊位。
办理场合下的禁令记录
-/
def check_a97898b6f428_42 : Rule :=
  ⟨"（二）在道路停车泊位内停放时", "车身", "超出停车泊位", .during, .ban⟩
theorem rule_a97898b6f428_42 (e : Evidence) :
    review check_a97898b6f428_42 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_a97898b6f428_42.condition = .yes ∧
      e.sameSubject check_a97898b6f428_42.subject = .yes ∧ stageFact check_a97898b6f428_42 e = .yes ∧
      e.occurrence check_a97898b6f428_42.action = .yes :=
  positive_iff check_a97898b6f428_42 e
example : tests check_a97898b6f428_42 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

end LocalLaw.Supplement
