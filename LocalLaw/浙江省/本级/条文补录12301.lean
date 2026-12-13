import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第三十二条（节选）　劳动人事争议仲裁案件审理期间，作为当事人的自然人死亡，没有权利义务承受人的，或者仲裁庭逾期未作出裁决，当事人已就该争议事项向人民法院提起诉讼，人民法院已经受理的，应当终结审理。
触发事实下的义务记录
-/
def check_ab03911eb670_32 : Rule :=
  ⟨"劳动人事争议仲裁案件审理期间，作为当事人的自然人死亡，没有权利义务承受人的，或者仲裁庭逾期未作出裁决，当事人已就该争议事项向人民法院提起诉讼，人民法院已经受理的", "", "终结审理", .condition, .duty⟩
theorem rule_ab03911eb670_32 (e : Evidence) :
    review check_ab03911eb670_32 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ab03911eb670_32.condition = .yes ∧
      e.sameSubject check_ab03911eb670_32.subject = .yes ∧ stageFact check_ab03911eb670_32 e = .yes ∧
      e.occurrence check_ab03911eb670_32.action = .yes :=
  positive_iff check_ab03911eb670_32 e
example : tests check_ab03911eb670_32 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十二条（节选）　在历史文化街区、名镇、名村保护范围内，因实施保护规划需要依法征收房屋，以及依法批准设置的项目和设施需要停业、转产、关闭或者拆除，导致所有权人或者经营者的合法权益损害的，实施保护规划的人民政府应当依法予以补偿。
触发事实下的义务记录
-/
def check_40b7dda35bc5_32 : Rule :=
  ⟨"在历史文化街区、名镇、名村保护范围内，因实施保护规划需要依法征收房屋，以及依法批准设置的项目和设施需要停业、转产、关闭或者拆除，导致所有权人或者经营者的合法权益损害的", "实施保护规划的人民政府", "依法予以补偿", .condition, .duty⟩
theorem rule_40b7dda35bc5_32 (e : Evidence) :
    review check_40b7dda35bc5_32 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_40b7dda35bc5_32.condition = .yes ∧
      e.sameSubject check_40b7dda35bc5_32.subject = .yes ∧ stageFact check_40b7dda35bc5_32 e = .yes ∧
      e.occurrence check_40b7dda35bc5_32.action = .yes :=
  positive_iff check_40b7dda35bc5_32 e
example : tests check_40b7dda35bc5_32 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十七条（节选）　已签订征地补偿安置协议的被征收土地所有权人、使用权人未按照协议约定履行腾退土地和房屋的义务，经催告后仍不履行的，签订协议的行政机关或者设区的市、县（市、区）人民政府可以作出要求履行协议的书面决定。
触发事实下的可选路径记录
-/
def check_e17812b3f9ad_47 : Rule :=
  ⟨"已签订征地补偿安置协议的被征收土地所有权人、使用权人未按照协议约定履行腾退土地和房屋的义务，经催告后仍不履行的", "签订协议的行政机关或者设区的市、县（市、区）人民政府", "作出要求履行协议的书面决定", .condition, .option⟩
theorem rule_e17812b3f9ad_47 (e : Evidence) :
    review check_e17812b3f9ad_47 e = .selected ↔ e.scope = .yes ∧ e.facts check_e17812b3f9ad_47.condition = .yes ∧
      e.sameSubject check_e17812b3f9ad_47.subject = .yes ∧ stageFact check_e17812b3f9ad_47 e = .yes ∧
      e.occurrence check_e17812b3f9ad_47.action = .yes :=
  positive_iff check_e17812b3f9ad_47 e
example : tests check_e17812b3f9ad_47 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第七条（节选）　单位或者个人需要设置、使用无线电台（站）的，应当依照《中华人民共和国无线电管理条例》规定的条件和程序，向国家或者省无线电管理机构申请取得无线电台执照。
触发事实下的义务记录
-/
def check_733d5bc98035_7 : Rule :=
  ⟨"单位或者个人需要设置、使用无线电台（站）的", "", "依照《中华人民共和国无线电管理条例》规定的条件和程序，向国家或者省无线电管理机构申请取得无线电台执照", .condition, .duty⟩
theorem rule_733d5bc98035_7 (e : Evidence) :
    review check_733d5bc98035_7 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_733d5bc98035_7.condition = .yes ∧
      e.sameSubject check_733d5bc98035_7.subject = .yes ∧ stageFact check_733d5bc98035_7 e = .yes ∧
      e.occurrence check_733d5bc98035_7.action = .yes :=
  positive_iff check_733d5bc98035_7 e
example : tests check_733d5bc98035_7 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
