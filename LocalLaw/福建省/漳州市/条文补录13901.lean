import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文节选
第五条（节选）　乡镇人民政府、街道办事处按照各自职责做好辖区内“漳州110”发展促进工作。
指定主体实际经办的核对
-/
def check_9710be20c4a0_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "按照各自职责做好辖区内“漳州110”发展促进工作", .routine⟩
theorem rule_9710be20c4a0_5 (e : Evidence) :
    completed check_9710be20c4a0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9710be20c4a0_5.scope = .yes ∧
    e.identity check_9710be20c4a0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9710be20c4a0_5.office check_9710be20c4a0_5.task = .yes ∧
    e.recorded check_9710be20c4a0_5.office check_9710be20c4a0_5.task = .yes ∧ routeCheck check_9710be20c4a0_5.route e = .yes :=
  completed_iff check_9710be20c4a0_5 e
example : tests check_9710be20c4a0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第五条（节选）　街道办事处、镇人民政府负责本辖区内市容和环境卫生“门前三包”责任区管理的具体实施和日常监督工作。
指定主体实际经办的核对
-/
def check_9f76b7a09ac8_5 : Rule :=
  ⟨"街道办事处、镇人民政府", "街道办事处、镇人民政府", "负责本辖区内市容和环境卫生“门前三包”责任区管理的具体实施和日常监督工作", .routine⟩
theorem rule_9f76b7a09ac8_5 (e : Evidence) :
    completed check_9f76b7a09ac8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f76b7a09ac8_5.scope = .yes ∧
    e.identity check_9f76b7a09ac8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f76b7a09ac8_5.office check_9f76b7a09ac8_5.task = .yes ∧
    e.recorded check_9f76b7a09ac8_5.office check_9f76b7a09ac8_5.task = .yes ∧ routeCheck check_9f76b7a09ac8_5.route e = .yes :=
  completed_iff check_9f76b7a09ac8_5 e
example : tests check_9f76b7a09ac8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第七条（节选）　责任人存在争议的，由县（区）人民政府确定的城市管理主管部门会同街道办事处、镇人民政府按照“谁使用、谁负责”的原则共同确定并书面告知责任人。
指定主体实际经办的核对
-/
def check_9f76b7a09ac8_7 : Rule :=
  ⟨"责任人存在争议的，由", "县（区）人民政府", "确定的城市管理主管部门会同街道办事处、镇人民政府按照“谁使用、谁负责”的原则共同确定并书面告知责任人", .routine⟩
theorem rule_9f76b7a09ac8_7 (e : Evidence) :
    completed check_9f76b7a09ac8_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f76b7a09ac8_7.scope = .yes ∧
    e.identity check_9f76b7a09ac8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f76b7a09ac8_7.office check_9f76b7a09ac8_7.task = .yes ∧
    e.recorded check_9f76b7a09ac8_7.office check_9f76b7a09ac8_7.task = .yes ∧ routeCheck check_9f76b7a09ac8_7.route e = .yes :=
  completed_iff check_9f76b7a09ac8_7 e
example : tests check_9f76b7a09ac8_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第二条（节选）　城市建成区以及实行城市化管理的区域的具体范围由市、县级人民政府确定，并向社会公布。
指定主体实际经办的核对
-/
def check_06ea1a0f2454_2 : Rule :=
  ⟨"城市建成区以及实行城市化管理的区域的具体范围由", "市、县级人民政府", "确定，并向社会公布", .routine⟩
theorem rule_06ea1a0f2454_2 (e : Evidence) :
    completed check_06ea1a0f2454_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_06ea1a0f2454_2.scope = .yes ∧
    e.identity check_06ea1a0f2454_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06ea1a0f2454_2.office check_06ea1a0f2454_2.task = .yes ∧
    e.recorded check_06ea1a0f2454_2.office check_06ea1a0f2454_2.task = .yes ∧ routeCheck check_06ea1a0f2454_2.route e = .yes :=
  completed_iff check_06ea1a0f2454_2 e
example : tests check_06ea1a0f2454_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第十一条（节选）　动迁地块拆除工程完成、垃圾清运完毕，经城市管理主管部门验收后，由动迁地块业主单位负责后续环境卫生管理工作。
指定主体实际经办的核对
-/
def check_06ea1a0f2454_11 : Rule :=
  ⟨"动迁地块拆除工程完成、垃圾清运完毕，经城市管理主管部门验收后，由", "动迁地块业主单位", "负责后续环境卫生管理工作", .routine⟩
theorem rule_06ea1a0f2454_11 (e : Evidence) :
    completed check_06ea1a0f2454_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_06ea1a0f2454_11.scope = .yes ∧
    e.identity check_06ea1a0f2454_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06ea1a0f2454_11.office check_06ea1a0f2454_11.task = .yes ∧
    e.recorded check_06ea1a0f2454_11.office check_06ea1a0f2454_11.task = .yes ∧ routeCheck check_06ea1a0f2454_11.route e = .yes :=
  completed_iff check_06ea1a0f2454_11 e
example : tests check_06ea1a0f2454_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第二十六条（节选）　市人民政府住房和城乡建设主管部门会同城市管理、交通运输、市场监督、生态环境等主管部门，制定推广使用建筑垃圾综合利用产品办法，逐步提高建筑垃圾综合利用产品在建设工程项目中的使用比例。
指定主体共同办理的核对
-/
def check_06ea1a0f2454_26 : Rule :=
  ⟨"市人民政府住房和城乡建设主管部门", "市人民政府住房和城乡建设主管部门", "会同城市管理、交通运输、市场监督、生态环境等主管部门，制定推广使用建筑垃圾综合利用产品办法，逐步提高建筑垃圾综合利用产品在建设工程项目中的使用比例", .coordination⟩
theorem rule_06ea1a0f2454_26 (e : Evidence) :
    completed check_06ea1a0f2454_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_06ea1a0f2454_26.scope = .yes ∧
    e.identity check_06ea1a0f2454_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06ea1a0f2454_26.office check_06ea1a0f2454_26.task = .yes ∧
    e.recorded check_06ea1a0f2454_26.office check_06ea1a0f2454_26.task = .yes ∧ routeCheck check_06ea1a0f2454_26.route e = .yes :=
  completed_iff check_06ea1a0f2454_26 e
example : tests check_06ea1a0f2454_26 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第四条（节选）　饮用水水源保护工作实行政府统一领导、分级管理、属地负责和部门依法监管相结合的管理体制。
指定主体实际经办的核对
-/
def check_2b80cc9487a2_4 : Rule :=
  ⟨"饮用水水源保护工作实行政府", "饮用水水源保护工作实行政府", "统一领导、分级管理、属地负责和部门依法监管相结合的管理体制", .routine⟩
theorem rule_2b80cc9487a2_4 (e : Evidence) :
    completed check_2b80cc9487a2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b80cc9487a2_4.scope = .yes ∧
    e.identity check_2b80cc9487a2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b80cc9487a2_4.office check_2b80cc9487a2_4.task = .yes ∧
    e.recorded check_2b80cc9487a2_4.office check_2b80cc9487a2_4.task = .yes ∧ routeCheck check_2b80cc9487a2_4.route e = .yes :=
  completed_iff check_2b80cc9487a2_4 e
example : tests check_2b80cc9487a2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
