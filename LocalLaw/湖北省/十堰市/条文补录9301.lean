import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十五条（节选）　山体保护规划按照以下程序编制和审批：（一）山体保护规划由市规划主管部门依照法律法规及技术规范组织编制；（二）山体保护规划经市规划委员会审议后，报市人民政府讨论通过；（三）讨论通过后的山体保护规划，由市人民政府提请市人民代表大会常务委员会审议批准；（四）批准后的山体保护规划，由市人民政府向社会公布并组织实施。
按项核对办理规定
-/
def check_7adbee12c46d_15 : Rule :=
  ⟨"山体保护规划按照以下程序编制和审批：", .standard, ["山体保护规划由市规划主管部门依照法律法规及技术规范组织编制", "山体保护规划经市规划委员会审议后，报市人民政府讨论通过", "讨论通过后的山体保护规划，由市人民政府提请市人民代表大会常务委员会审议批准", "批准后的山体保护规划，由市人民政府向社会公布并组织实施"]⟩
theorem rule_7adbee12c46d_15 (i : Nat) (e : Evidence) :
    review check_7adbee12c46d_15 i e = positive check_7adbee12c46d_15.mode ↔
    e.scope check_7adbee12c46d_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7adbee12c46d_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7adbee12c46d_15 i e
example : tests check_7adbee12c46d_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十二条（节选）　城市道路清扫保洁作业，应当科学合理设置清扫保洁的作业时间和方式，达到本市市容环境卫生作业质量标准，并采取下列措施：（一）除雨雪或者最低气温在摄氏2度以下的天气外，城市主干道机动车道按照相关规定洒水降尘或者冲洗、清扫；（二）城区主要道路实行机械化清扫冲刷方式，其他道路逐步推广机械化清扫冲刷方式；（三）人工方式清扫保洁作业的，应当采取洒水、喷淋等抑尘措施；（四）清扫过程中产生的泥浆、尘土，应当及时清运。
按项核对办理要求
-/
def check_9ac9a2dbc9d8_22 : Rule :=
  ⟨"城市道路清扫保洁作业，应当科学合理设置清扫保洁的作业时间和方式，达到本市市容环境卫生作业质量标准，并采取下列措施：", .duty, ["除雨雪或者最低气温在摄氏2度以下的天气外，城市主干道机动车道按照相关规定洒水降尘或者冲洗、清扫", "城区主要道路实行机械化清扫冲刷方式，其他道路逐步推广机械化清扫冲刷方式", "人工方式清扫保洁作业的，应当采取洒水、喷淋等抑尘措施", "清扫过程中产生的泥浆、尘土，应当及时清运"]⟩
theorem rule_9ac9a2dbc9d8_22 (i : Nat) (e : Evidence) :
    review check_9ac9a2dbc9d8_22 i e = positive check_9ac9a2dbc9d8_22.mode ↔
    e.scope check_9ac9a2dbc9d8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ac9a2dbc9d8_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9ac9a2dbc9d8_22 i e
example : tests check_9ac9a2dbc9d8_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
