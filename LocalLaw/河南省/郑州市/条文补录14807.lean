import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第六条（节选）　项目建议书经批准后，有关部门或者单位应当自行或者委托具有相应资质的单位进行项目的可行性研究，编制可行性研究报告。
指定事件之后的办理记录
-/
def check_e6eb2030c465_6 : Rule :=
  ⟨"项目建议书经批准", "有关部门或者单位应当自行或者委托具有相应资质的单位进行项目的可行性研究，编制可行性研究报告", .after⟩
theorem rule_e6eb2030c465_6 (e : Evidence) :
    recordedInPhase check_e6eb2030c465_6 e = true ↔ e.sameCase = true ∧
    e.context check_e6eb2030c465_6.anchor = .yes ∧ e.occurrence check_e6eb2030c465_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e6eb2030c465_6.mode e = true :=
  timing_iff check_e6eb2030c465_6 e
example : tests check_e6eb2030c465_6 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第七条（节选）　可行性研究报告编制完成后，有关部门或者单位应当报市投资主管部门审批。
指定事件之后的办理记录
-/
def check_e6eb2030c465_7 : Rule :=
  ⟨"可行性研究报告编制完成", "有关部门或者单位应当报市投资主管部门审批", .after⟩
theorem rule_e6eb2030c465_7 (e : Evidence) :
    recordedInPhase check_e6eb2030c465_7 e = true ↔ e.sameCase = true ∧
    e.context check_e6eb2030c465_7.anchor = .yes ∧ e.occurrence check_e6eb2030c465_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e6eb2030c465_7.mode e = true :=
  timing_iff check_e6eb2030c465_7 e
example : tests check_e6eb2030c465_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第九条（节选）　初步设计编制完成后，建设单位应当报市投资主管部门审批。
指定事件之后的办理记录
-/
def check_e6eb2030c465_9 : Rule :=
  ⟨"初步设计编制完成", "建设单位应当报市投资主管部门审批", .after⟩
theorem rule_e6eb2030c465_9 (e : Evidence) :
    recordedInPhase check_e6eb2030c465_9 e = true ↔ e.sameCase = true ∧
    e.context check_e6eb2030c465_9.anchor = .yes ∧ e.occurrence check_e6eb2030c465_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e6eb2030c465_9.mode e = true :=
  timing_iff check_e6eb2030c465_9 e
example : tests check_e6eb2030c465_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十条（节选）　政府投资项目计划经批准后，市投资主管部门应当及时向各建设单位下达投资计划。
指定事件之后的办理记录
-/
def check_e6eb2030c465_20 : Rule :=
  ⟨"政府投资项目计划经批准", "市投资主管部门应当及时向各建设单位下达投资计划", .after⟩
theorem rule_e6eb2030c465_20 (e : Evidence) :
    recordedInPhase check_e6eb2030c465_20 e = true ↔ e.sameCase = true ∧
    e.context check_e6eb2030c465_20.anchor = .yes ∧ e.occurrence check_e6eb2030c465_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e6eb2030c465_20.mode e = true :=
  timing_iff check_e6eb2030c465_20 e
example : tests check_e6eb2030c465_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十六条（节选）　政府投资项目竣工后，应当依据相关规定进行验收。
指定事件之后的办理记录
-/
def check_e6eb2030c465_26 : Rule :=
  ⟨"政府投资项目竣工", "应当依据相关规定进行验收", .after⟩
theorem rule_e6eb2030c465_26 (e : Evidence) :
    recordedInPhase check_e6eb2030c465_26 e = true ↔ e.sameCase = true ∧
    e.context check_e6eb2030c465_26.anchor = .yes ∧ e.occurrence check_e6eb2030c465_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e6eb2030c465_26.mode e = true :=
  timing_iff check_e6eb2030c465_26 e
example : tests check_e6eb2030c465_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十条（节选）　建设单位在办理商品房预售许可或者现房销售备案前，应当按照划定的物业服务区域，在区县（市）物业管理主管部门和街道办事处、乡镇人民政府的监督下，依法通过招投标或者协议方式选聘物业服务企业，签订前期物业服务合同，提供前期物业服务。
指定事件之前的办理记录
-/
def check_b41c2e8766ba_30 : Rule :=
  ⟨"建设单位在办理商品房预售许可或者现房销售备案", "应当按照划定的物业服务区域，在区县（市）物业管理主管部门和街道办事处、乡镇人民政府的监督下，依法通过招投标或者协议方式选聘物业服务企业，签订前期物业服务合同，提供前期物业服务", .before⟩
theorem rule_b41c2e8766ba_30 (e : Evidence) :
    recordedInPhase check_b41c2e8766ba_30 e = true ↔ e.sameCase = true ∧
    e.context check_b41c2e8766ba_30.anchor = .yes ∧ e.occurrence check_b41c2e8766ba_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b41c2e8766ba_30.mode e = true :=
  timing_iff check_b41c2e8766ba_30 e
example : tests check_b41c2e8766ba_30 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
