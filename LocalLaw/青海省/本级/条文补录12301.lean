import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第二十三条（节选）　县级以上人民政府出版行政主管部门和其他有关部门依法履行出版物发行管理职责时，应当共享信息、配合协作，查处出版物发行违法行为。
办理场合下的义务记录
-/
def check_4a241f85d914_23 : Rule :=
  ⟨"县级以上人民政府出版行政主管部门和其他有关部门依法履行出版物发行管理职责时", "", "共享信息、配合协作，查处出版物发行违法行为", .during, .duty⟩
theorem rule_4a241f85d914_23 (e : Evidence) :
    review check_4a241f85d914_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_4a241f85d914_23.condition = .yes ∧
      e.sameSubject check_4a241f85d914_23.subject = .yes ∧ stageFact check_4a241f85d914_23 e = .yes ∧
      e.occurrence check_4a241f85d914_23.action = .yes :=
  positive_iff check_4a241f85d914_23 e
example : tests check_4a241f85d914_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十七条（节选）　土地征收经依法批准并实施补偿安置后，已签订征地补偿安置协议的被征收土地所有权人、使用权人，未按照协议约定时间履行腾退土地、房屋的义务，经催告后仍不履行的，设区的市、县级人民政府可以作出要求履行协议的书面决定。
触发事实下的可选路径记录
-/
def check_97e01ac587f5_37 : Rule :=
  ⟨"土地征收经依法批准并实施补偿安置后，已签订征地补偿安置协议的被征收土地所有权人、使用权人，未按照协议约定时间履行腾退土地、房屋的义务，经催告后仍不履行的", "设区的市、县级人民政府", "作出要求履行协议的书面决定", .condition, .option⟩
theorem rule_97e01ac587f5_37 (e : Evidence) :
    review check_97e01ac587f5_37 e = .selected ↔ e.scope = .yes ∧ e.facts check_97e01ac587f5_37.condition = .yes ∧
      e.sameSubject check_97e01ac587f5_37.subject = .yes ∧ stageFact check_97e01ac587f5_37 e = .yes ∧
      e.occurrence check_97e01ac587f5_37.action = .yes :=
  positive_iff check_97e01ac587f5_37 e
example : tests check_97e01ac587f5_37 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十三条（节选）　房屋所有权人以营利为目的，将以划拨方式取得使用权的国有土地上建成的房屋出租的，应当将租金中所含土地收益按照规定比例上缴国家。
触发事实下的义务记录
-/
def check_fbe7b8f32a14_23 : Rule :=
  ⟨"房屋所有权人以营利为目的，将以划拨方式取得使用权的国有土地上建成的房屋出租的", "", "将租金中所含土地收益按照规定比例上缴国家", .condition, .duty⟩
theorem rule_fbe7b8f32a14_23 (e : Evidence) :
    review check_fbe7b8f32a14_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_fbe7b8f32a14_23.condition = .yes ∧
      e.sameSubject check_fbe7b8f32a14_23.subject = .yes ∧ stageFact check_fbe7b8f32a14_23 e = .yes ∧
      e.occurrence check_fbe7b8f32a14_23.action = .yes :=
  positive_iff check_fbe7b8f32a14_23 e
example : tests check_fbe7b8f32a14_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第七条（节选）　村集体经济组织或者村（牧）民委员会发包的，不得改变村内各集体经济组织农牧民集体所有的土地的所有权。
触发事实下的禁令记录
-/
def check_3f743455ffc4_7 : Rule :=
  ⟨"村集体经济组织或者村（牧）民委员会发包的", "", "改变村内各集体经济组织农牧民集体所有的土地的所有权", .condition, .ban⟩
theorem rule_3f743455ffc4_7 (e : Evidence) :
    review check_3f743455ffc4_7 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_3f743455ffc4_7.condition = .yes ∧
      e.sameSubject check_3f743455ffc4_7.subject = .yes ∧ stageFact check_3f743455ffc4_7 e = .yes ∧
      e.occurrence check_3f743455ffc4_7.action = .yes :=
  positive_iff check_3f743455ffc4_7 e
example : tests check_3f743455ffc4_7 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三十三条（节选）　土地承包经营权流转时，承包方或者受让方要求发包方提供协助的，发包方应当提供协助。
触发事实下的义务记录
-/
def check_3f743455ffc4_33 : Rule :=
  ⟨"土地承包经营权流转时，承包方或者受让方要求发包方提供协助的", "发包方", "提供协助", .condition, .duty⟩
theorem rule_3f743455ffc4_33 (e : Evidence) :
    review check_3f743455ffc4_33 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3f743455ffc4_33.condition = .yes ∧
      e.sameSubject check_3f743455ffc4_33.subject = .yes ∧ stageFact check_3f743455ffc4_33 e = .yes ∧
      e.occurrence check_3f743455ffc4_33.action = .yes :=
  positive_iff check_3f743455ffc4_33 e
example : tests check_3f743455ffc4_33 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十七条（节选）　任何单位和个人有权对河湖管理和保护中存在的问题以及相关的违法行为向河长湖长、河长制湖长制办公室或者相关部门进行投诉举报，接到投诉举报后，应当依法依规办理，并将办理结果及时答复投诉举报人。
后续时点下的义务记录
-/
def check_64ca5f05315d_27 : Rule :=
  ⟨"任何单位和个人有权对河湖管理和保护中存在的问题以及相关的违法行为向河长湖长、河长制湖长制办公室或者相关部门进行投诉举报，接到投诉举报后", "", "依法依规办理，并将办理结果及时答复投诉举报人", .after, .duty⟩
theorem rule_64ca5f05315d_27 (e : Evidence) :
    review check_64ca5f05315d_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_64ca5f05315d_27.condition = .yes ∧
      e.sameSubject check_64ca5f05315d_27.subject = .yes ∧ stageFact check_64ca5f05315d_27 e = .yes ∧
      e.occurrence check_64ca5f05315d_27.action = .yes :=
  positive_iff check_64ca5f05315d_27 e
example : tests check_64ca5f05315d_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十六条（节选）　在公共场所设立科普画廊、橱窗及开展科普宣传，经县级以上人民政府科学技术行政部门确认后，有关部门应当免予收费。
后续时点下的义务记录
-/
def check_1c0ae4883950_26 : Rule :=
  ⟨"在公共场所设立科普画廊、橱窗及开展科普宣传，经县级以上人民政府科学技术行政部门确认后", "有关部门", "免予收费", .after, .duty⟩
theorem rule_1c0ae4883950_26 (e : Evidence) :
    review check_1c0ae4883950_26 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1c0ae4883950_26.condition = .yes ∧
      e.sameSubject check_1c0ae4883950_26.subject = .yes ∧ stageFact check_1c0ae4883950_26 e = .yes ∧
      e.occurrence check_1c0ae4883950_26.action = .yes :=
  positive_iff check_1c0ae4883950_26 e
example : tests check_1c0ae4883950_26 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

end LocalLaw.Supplement
