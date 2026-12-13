import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第六十条（节选）　充分发挥人民政协、民主党派、工商联、人民团体监督以及新闻媒体、社会公众监督的作用，多渠道加强对营商环境的监督。
指定主体实际经办的核对
-/
def check_cc0a9c3d7703_60 : Rule :=
  ⟨"充分发挥人民政协、民主党派、工商联、人民团体", "充分发挥人民政协、民主党派、工商联、人民团体", "监督以及新闻媒体、社会公众监督的作用，多渠道加强对营商环境的监督", .routine⟩
theorem rule_cc0a9c3d7703_60 (e : Evidence) :
    completed check_cc0a9c3d7703_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_cc0a9c3d7703_60.scope = .yes ∧
    e.identity check_cc0a9c3d7703_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cc0a9c3d7703_60.office check_cc0a9c3d7703_60.task = .yes ∧
    e.recorded check_cc0a9c3d7703_60.office check_cc0a9c3d7703_60.task = .yes ∧ routeCheck check_cc0a9c3d7703_60.route e = .yes :=
  completed_iff check_cc0a9c3d7703_60 e
example : tests check_cc0a9c3d7703_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四条（节选）　市、县级人民政府对本行政区域大气环境质量负总责。
指定主体实际经办的核对
-/
def check_685506ab50f3_4 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "对本行政区域大气环境质量负总责", .routine⟩
theorem rule_685506ab50f3_4 (e : Evidence) :
    completed check_685506ab50f3_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_685506ab50f3_4.scope = .yes ∧
    e.identity check_685506ab50f3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_685506ab50f3_4.office check_685506ab50f3_4.task = .yes ∧
    e.recorded check_685506ab50f3_4.office check_685506ab50f3_4.task = .yes ∧ routeCheck check_685506ab50f3_4.route e = .yes :=
  completed_iff check_685506ab50f3_4 e
example : tests check_685506ab50f3_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第七条（节选）　市人民政府生态环境主管部门对两库饮用水水源的污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_4af2a121340d_7 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对两库饮用水水源的污染防治工作实施统一监督管理", .routine⟩
theorem rule_4af2a121340d_7 (e : Evidence) :
    completed check_4af2a121340d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_4af2a121340d_7.scope = .yes ∧
    e.identity check_4af2a121340d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4af2a121340d_7.office check_4af2a121340d_7.task = .yes ∧
    e.recorded check_4af2a121340d_7.office check_4af2a121340d_7.task = .yes ∧ routeCheck check_4af2a121340d_7.route e = .yes :=
  completed_iff check_4af2a121340d_7 e
example : tests check_4af2a121340d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第五条（节选）　每年四月为本市爱国卫生月,集中宣传和普及爱国卫生知识,组织开展爱国卫生活动。
指定主体实际经办的核对
-/
def check_b79d3df4ead1_5 : Rule :=
  ⟨"每年四月为本市爱国卫生月,集中宣传和普及爱国卫生知识,组织", "每年四月为本市爱国卫生月,集中宣传和普及爱国卫生知识,组织", "开展爱国卫生活动", .routine⟩
theorem rule_b79d3df4ead1_5 (e : Evidence) :
    completed check_b79d3df4ead1_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b79d3df4ead1_5.scope = .yes ∧
    e.identity check_b79d3df4ead1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b79d3df4ead1_5.office check_b79d3df4ead1_5.task = .yes ∧
    e.recorded check_b79d3df4ead1_5.office check_b79d3df4ead1_5.task = .yes ∧ routeCheck check_b79d3df4ead1_5.route e = .yes :=
  completed_iff check_b79d3df4ead1_5 e
example : tests check_b79d3df4ead1_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第六条（节选）　市人民政府依法确定的轨道交通经营单位具体负责轨道交通建设、运营管理工作。
指定主体实际经办的核对
-/
def check_a4c2352d23d0_6 : Rule :=
  ⟨"市人民政府", "市人民政府", "依法确定的轨道交通经营单位具体负责轨道交通建设、运营管理工作", .routine⟩
theorem rule_a4c2352d23d0_6 (e : Evidence) :
    completed check_a4c2352d23d0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4c2352d23d0_6.scope = .yes ∧
    e.identity check_a4c2352d23d0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4c2352d23d0_6.office check_a4c2352d23d0_6.task = .yes ∧
    e.recorded check_a4c2352d23d0_6.office check_a4c2352d23d0_6.task = .yes ∧ routeCheck check_a4c2352d23d0_6.route e = .yes :=
  completed_iff check_a4c2352d23d0_6 e
example : tests check_a4c2352d23d0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
