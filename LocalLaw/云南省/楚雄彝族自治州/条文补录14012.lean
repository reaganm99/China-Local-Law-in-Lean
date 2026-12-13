import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十条（节选）　市的城市总体规划应当经州人民政府审查后，报省人民政府审批。
指定事件之后的办理记录
-/
def check_64ed5c446ae3_10 : Rule :=
  ⟨"市的城市总体规划应当经州人民政府审查", "报省人民政府审批", .after⟩
theorem rule_64ed5c446ae3_10 (e : Evidence) :
    recordedInPhase check_64ed5c446ae3_10 e = true ↔ e.sameCase = true ∧
    e.context check_64ed5c446ae3_10.anchor = .yes ∧ e.occurrence check_64ed5c446ae3_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_64ed5c446ae3_10.mode e = true :=
  timing_iff check_64ed5c446ae3_10 e
example : tests check_64ed5c446ae3_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十条（节选）　建设项目竣工后，园林绿化行政管理部门应当参与验收。
指定事件之后的办理记录
-/
def check_64ed5c446ae3_30 : Rule :=
  ⟨"建设项目竣工", "园林绿化行政管理部门应当参与验收", .after⟩
theorem rule_64ed5c446ae3_30 (e : Evidence) :
    recordedInPhase check_64ed5c446ae3_30 e = true ↔ e.sameCase = true ∧
    e.context check_64ed5c446ae3_30.anchor = .yes ∧ e.occurrence check_64ed5c446ae3_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_64ed5c446ae3_30.mode e = true :=
  timing_iff check_64ed5c446ae3_30 e
example : tests check_64ed5c446ae3_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第八条（节选）　州、县（市）人民政府在批准河湖岸线保护规划前，应当提请同级人民代表大会常务委员会审议。
指定事件之前的办理记录
-/
def check_bb2e60a752e5_8 : Rule :=
  ⟨"州、县（市）人民政府在批准河湖岸线保护规划", "应当提请同级人民代表大会常务委员会审议", .before⟩
theorem rule_bb2e60a752e5_8 (e : Evidence) :
    recordedInPhase check_bb2e60a752e5_8 e = true ↔ e.sameCase = true ∧
    e.context check_bb2e60a752e5_8.anchor = .yes ∧ e.occurrence check_bb2e60a752e5_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bb2e60a752e5_8.mode e = true :=
  timing_iff check_bb2e60a752e5_8 e
example : tests check_bb2e60a752e5_8 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
