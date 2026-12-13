import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十一条（节选）　在会员大会或者会员代表大会闭会期间，负责日常工作。
活动期间的办理记录
-/
def check_a5e0560f81e7_11 : Rule :=
  ⟨"在会员大会或者会员代表大会闭会", "负责日常工作", .within⟩
theorem rule_a5e0560f81e7_11 (e : Evidence) :
    recordedInPhase check_a5e0560f81e7_11 e = true ↔ e.sameCase = true ∧
    e.context check_a5e0560f81e7_11.anchor = .yes ∧ e.occurrence check_a5e0560f81e7_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a5e0560f81e7_11.mode e = true :=
  timing_iff check_a5e0560f81e7_11 e
example : tests check_a5e0560f81e7_11 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第八条（节选）　县乡两级人民代表大会代表换届选举期间，设立选举委员会，主持本级人民代表大会代表的选举。
活动期间的办理记录
-/
def check_1baae04b3e56_8 : Rule :=
  ⟨"县乡两级人民代表大会代表换届选举", "设立选举委员会，主持本级人民代表大会代表的选举", .within⟩
theorem rule_1baae04b3e56_8 (e : Evidence) :
    recordedInPhase check_1baae04b3e56_8 e = true ↔ e.sameCase = true ∧
    e.context check_1baae04b3e56_8.anchor = .yes ∧ e.occurrence check_1baae04b3e56_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1baae04b3e56_8.mode e = true :=
  timing_iff check_1baae04b3e56_8 e
example : tests check_1baae04b3e56_8 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十二条（节选）　选举工作结束后，选举机构自行终止。
指定事件之后的办理记录
-/
def check_1baae04b3e56_12 : Rule :=
  ⟨"选举工作结束", "选举机构自行终止", .after⟩
theorem rule_1baae04b3e56_12 (e : Evidence) :
    recordedInPhase check_1baae04b3e56_12 e = true ↔ e.sameCase = true ∧
    e.context check_1baae04b3e56_12.anchor = .yes ∧ e.occurrence check_1baae04b3e56_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1baae04b3e56_12.mode e = true :=
  timing_iff check_1baae04b3e56_12 e
example : tests check_1baae04b3e56_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十八条（节选）　在公共场所悬挂、报刊刊登、影视播放、书刊插附、网上登载的未经公开出版标有国界线的示意性地图、本省行政区域范围内各类示意性地图，必须事先经当地测绘行政主管部门备案后，报省测绘行政主管部门审核。
指定事件之后的办理记录
-/
def check_ee0d4604dfa3_28 : Rule :=
  ⟨"在公共场所悬挂、报刊刊登、影视播放、书刊插附、网上登载的未经公开出版标有国界线的示意性地图、本省行政区域范围内各类示意性地图，必须事先经当地测绘行政主管部门备案", "报省测绘行政主管部门审核", .after⟩
theorem rule_ee0d4604dfa3_28 (e : Evidence) :
    recordedInPhase check_ee0d4604dfa3_28 e = true ↔ e.sameCase = true ∧
    e.context check_ee0d4604dfa3_28.anchor = .yes ∧ e.occurrence check_ee0d4604dfa3_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ee0d4604dfa3_28.mode e = true :=
  timing_iff check_ee0d4604dfa3_28 e
example : tests check_ee0d4604dfa3_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第二十四条（节选）　新建绿色建筑投入使用前，建设单位应当向建筑所有权人、使用权人或者运行管理单位提供绿色建筑等级、关键技术指标，以及相关设施设备、材料的品牌、型号及维护、保修等信息。
指定事件之前的办理记录
-/
def check_eae75f59858a_24 : Rule :=
  ⟨"新建绿色建筑投入使用", "建设单位应当向建筑所有权人、使用权人或者运行管理单位提供绿色建筑等级、关键技术指标，以及相关设施设备、材料的品牌、型号及维护、保修等信息", .before⟩
theorem rule_eae75f59858a_24 (e : Evidence) :
    recordedInPhase check_eae75f59858a_24 e = true ↔ e.sameCase = true ∧
    e.context check_eae75f59858a_24.anchor = .yes ∧ e.occurrence check_eae75f59858a_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eae75f59858a_24.mode e = true :=
  timing_iff check_eae75f59858a_24 e
example : tests check_eae75f59858a_24 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
