import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第五十条（节选）　物业服务企业未按照法律、法规规定、合同约定和技术标准、专业技术规范等提供日常物业服务的，应当录入物业服务企业信用档案。
触发事实下的义务记录
-/
def check_0d36b2fd5de1_50 : Rule :=
  ⟨"物业服务企业未按照法律、法规规定、合同约定和技术标准、专业技术规范等提供日常物业服务的", "", "录入物业服务企业信用档案", .condition, .duty⟩
theorem rule_0d36b2fd5de1_50 (e : Evidence) :
    review check_0d36b2fd5de1_50 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0d36b2fd5de1_50.condition = .yes ∧
      e.sameSubject check_0d36b2fd5de1_50.subject = .yes ∧ stageFact check_0d36b2fd5de1_50 e = .yes ∧
      e.occurrence check_0d36b2fd5de1_50.action = .yes :=
  positive_iff check_0d36b2fd5de1_50 e
example : tests check_0d36b2fd5de1_50 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第四条（节选）　房屋所有权人与使用人、管理人不一致的，使用人、管理人应当合理使用房屋，并依法承担房屋使用安全责任。
触发事实下的义务记录
-/
def check_6d2f56e34b06_4 : Rule :=
  ⟨"房屋所有权人与使用人、管理人不一致的", "使用人、管理人", "合理使用房屋，并依法承担房屋使用安全责任", .condition, .duty⟩
theorem rule_6d2f56e34b06_4 (e : Evidence) :
    review check_6d2f56e34b06_4 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6d2f56e34b06_4.condition = .yes ∧
      e.sameSubject check_6d2f56e34b06_4.subject = .yes ∧ stageFact check_6d2f56e34b06_4 e = .yes ∧
      e.occurrence check_6d2f56e34b06_4.action = .yes :=
  positive_iff check_6d2f56e34b06_4 e
example : tests check_6d2f56e34b06_4 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第二十三条（节选）　未成年子女要求探望祖父母、外祖父母的，父母任何一方应当提供帮助。
触发事实下的义务记录
-/
def check_5e2eff7eb2ce_23 : Rule :=
  ⟨"未成年子女要求探望祖父母、外祖父母的", "父母任何一方", "提供帮助", .condition, .duty⟩
theorem rule_5e2eff7eb2ce_23 (e : Evidence) :
    review check_5e2eff7eb2ce_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5e2eff7eb2ce_23.condition = .yes ∧
      e.sameSubject check_5e2eff7eb2ce_23.subject = .yes ∧ stageFact check_5e2eff7eb2ce_23 e = .yes ∧
      e.occurrence check_5e2eff7eb2ce_23.action = .yes :=
  positive_iff check_5e2eff7eb2ce_23 e
example : tests check_5e2eff7eb2ce_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十七条（节选）　职务科技成果归科学技术研究开发机构、高等学校所有的，可以按照国家有关规定赋予成果完成人（团队）所有权或者长期使用权。
触发事实下的可选路径记录
-/
def check_3287e27298cb_17 : Rule :=
  ⟨"职务科技成果归科学技术研究开发机构、高等学校所有的", "", "按照国家有关规定赋予成果完成人（团队）所有权或者长期使用权", .condition, .option⟩
theorem rule_3287e27298cb_17 (e : Evidence) :
    review check_3287e27298cb_17 e = .selected ↔ e.scope = .yes ∧ e.facts check_3287e27298cb_17.condition = .yes ∧
      e.sameSubject check_3287e27298cb_17.subject = .yes ∧ stageFact check_3287e27298cb_17 e = .yes ∧
      e.occurrence check_3287e27298cb_17.action = .yes :=
  positive_iff check_3287e27298cb_17 e
example : tests check_3287e27298cb_17 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
