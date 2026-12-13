import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第十五条（节选）　因更换物业服务企业或者物业服务企业擅自终止服务导致居民住宅小区电梯使用管理单位缺失的，电梯所在地街道办事处、乡镇人民政府应当督促房屋所有权人选聘新的物业服务企业。
触发事实下的义务记录
-/
def check_7772e4cc1411_15 : Rule :=
  ⟨"因更换物业服务企业或者物业服务企业擅自终止服务导致居民住宅小区电梯使用管理单位缺失的", "电梯所在地街道办事处、乡镇人民政府", "督促房屋所有权人选聘新的物业服务企业", .condition, .duty⟩
theorem rule_7772e4cc1411_15 (e : Evidence) :
    review check_7772e4cc1411_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_7772e4cc1411_15.condition = .yes ∧
      e.sameSubject check_7772e4cc1411_15.subject = .yes ∧ stageFact check_7772e4cc1411_15 e = .yes ∧
      e.occurrence check_7772e4cc1411_15.action = .yes :=
  positive_iff check_7772e4cc1411_15 e
example : tests check_7772e4cc1411_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十二条（节选）　严重失信社会信用主体按照要求纠正失信行为、消除不良影响，严重失信行为的认定依据被依法撤销，或者具有其他法定情形，符合法定条件的，有关单位应当按照相关规定及时将其移出严重失信名单。
触发事实下的义务记录
-/
def check_94544702489d_32 : Rule :=
  ⟨"严重失信社会信用主体按照要求纠正失信行为、消除不良影响，严重失信行为的认定依据被依法撤销，或者具有其他法定情形，符合法定条件的", "有关单位", "按照相关规定及时将其移出严重失信名单", .condition, .duty⟩
theorem rule_94544702489d_32 (e : Evidence) :
    review check_94544702489d_32 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_94544702489d_32.condition = .yes ∧
      e.sameSubject check_94544702489d_32.subject = .yes ∧ stageFact check_94544702489d_32 e = .yes ∧
      e.occurrence check_94544702489d_32.action = .yes :=
  positive_iff check_94544702489d_32 e
example : tests check_94544702489d_32 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
