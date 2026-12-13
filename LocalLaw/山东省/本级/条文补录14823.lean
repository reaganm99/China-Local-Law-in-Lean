import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十六条（节选）　城乡规划主管部门在作出建设项目规划许可决定前，应当在规划展示场所和部门网站或者建设工程现场，对拟作出的规划许可有关内容进行公告。
指定事件之前的办理记录
-/
def check_7633544400d9_36 : Rule :=
  ⟨"城乡规划主管部门在作出建设项目规划许可决定", "应当在规划展示场所和部门网站或者建设工程现场，对拟作出的规划许可有关内容进行公告", .before⟩
theorem rule_7633544400d9_36 (e : Evidence) :
    recordedInPhase check_7633544400d9_36 e = true ↔ e.sameCase = true ∧
    e.context check_7633544400d9_36.anchor = .yes ∧ e.occurrence check_7633544400d9_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7633544400d9_36.mode e = true :=
  timing_iff check_7633544400d9_36 e
example : tests check_7633544400d9_36 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第十二条（节选）　划定的基本农田保护区，经验收确认后，由县级人民政府设置保护标志，并在基本农田所在地的乡(镇)、村予以公告。
指定事件之后的办理记录
-/
def check_8b9c7bb76098_12 : Rule :=
  ⟨"划定的基本农田保护区，经验收确认", "由县级人民政府设置保护标志，并在基本农田所在地的乡(镇)、村予以公告", .after⟩
theorem rule_8b9c7bb76098_12 (e : Evidence) :
    recordedInPhase check_8b9c7bb76098_12 e = true ↔ e.sameCase = true ∧
    e.context check_8b9c7bb76098_12.anchor = .yes ∧ e.occurrence check_8b9c7bb76098_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8b9c7bb76098_12.mode e = true :=
  timing_iff check_8b9c7bb76098_12 e
example : tests check_8b9c7bb76098_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第七条（节选）　全省港口布局规划，由省人民政府交通港口管理部门征求省有关部门、单位和设区的市人民政府的意见编制，经省人民政府同意，并按规定征求国务院交通运输主管部门意见后，由省人民政府公布实施。
指定事件之后的办理记录
-/
def check_4d5da570eeed_7 : Rule :=
  ⟨"全省港口布局规划，由省人民政府交通港口管理部门征求省有关部门、单位和设区的市人民政府的意见编制，经省人民政府同意，并按规定征求国务院交通运输主管部门意见", "由省人民政府公布实施", .after⟩
theorem rule_4d5da570eeed_7 (e : Evidence) :
    recordedInPhase check_4d5da570eeed_7 e = true ↔ e.sameCase = true ∧
    e.context check_4d5da570eeed_7.anchor = .yes ∧ e.occurrence check_4d5da570eeed_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4d5da570eeed_7.mode e = true :=
  timing_iff check_4d5da570eeed_7 e
example : tests check_4d5da570eeed_7 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十二条（节选）　港口建设项目竣工后，应当及时清除港区内的废弃物。
指定事件之后的办理记录
-/
def check_4d5da570eeed_22 : Rule :=
  ⟨"港口建设项目竣工", "应当及时清除港区内的废弃物", .after⟩
theorem rule_4d5da570eeed_22 (e : Evidence) :
    recordedInPhase check_4d5da570eeed_22 e = true ↔ e.sameCase = true ∧
    e.context check_4d5da570eeed_22.anchor = .yes ∧ e.occurrence check_4d5da570eeed_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4d5da570eeed_22.mode e = true :=
  timing_iff check_4d5da570eeed_22 e
example : tests check_4d5da570eeed_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十五条（节选）　海事管理机构接到报告后，应当及时通报交通港口管理部门。
指定事件之后的办理记录
-/
def check_4d5da570eeed_45 : Rule :=
  ⟨"海事管理机构接到报告", "应当及时通报交通港口管理部门", .after⟩
theorem rule_4d5da570eeed_45 (e : Evidence) :
    recordedInPhase check_4d5da570eeed_45 e = true ↔ e.sameCase = true ∧
    e.context check_4d5da570eeed_45.anchor = .yes ∧ e.occurrence check_4d5da570eeed_45.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4d5da570eeed_45.mode e = true :=
  timing_iff check_4d5da570eeed_45 e
example : tests check_4d5da570eeed_45 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十一条（节选）　邮政企业根据用户的要求签定协议后，可以为用户提供邮件延伸、专递、超远投递等特殊服务，并按照国家有关规定收取服务费。
指定事件之后的办理记录
-/
def check_e6384622f691_21 : Rule :=
  ⟨"邮政企业根据用户的要求签定协议", "可以为用户提供邮件延伸、专递、超远投递等特殊服务，并按照国家有关规定收取服务费", .after⟩
theorem rule_e6384622f691_21 (e : Evidence) :
    recordedInPhase check_e6384622f691_21 e = true ↔ e.sameCase = true ∧
    e.context check_e6384622f691_21.anchor = .yes ∧ e.occurrence check_e6384622f691_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e6384622f691_21.mode e = true :=
  timing_iff check_e6384622f691_21 e
example : tests check_e6384622f691_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
