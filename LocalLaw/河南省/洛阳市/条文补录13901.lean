import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十三条（节选）　县、区市容环境卫生行政主管部门、街道办事处、乡（镇）人民政府组织实施市容环境卫生责任区制度，落实市容环境卫生工作，负责市容环境卫生的监督检查。
指定主体实际经办的核对
-/
def check_093afb1bf54f_13 : Rule :=
  ⟨"县、区市容环境卫生行政主管部门、街道办事处、乡（镇）人民政府", "县、区市容环境卫生行政主管部门、街道办事处、乡（镇）人民政府", "组织实施市容环境卫生责任区制度，落实市容环境卫生工作，负责市容环境卫生的监督检查", .routine⟩
theorem rule_093afb1bf54f_13 (e : Evidence) :
    completed check_093afb1bf54f_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_093afb1bf54f_13.scope = .yes ∧
    e.identity check_093afb1bf54f_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_093afb1bf54f_13.office check_093afb1bf54f_13.task = .yes ∧
    e.recorded check_093afb1bf54f_13.office check_093afb1bf54f_13.task = .yes ∧ routeCheck check_093afb1bf54f_13.route e = .yes :=
  completed_iff check_093afb1bf54f_13 e
example : tests check_093afb1bf54f_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第四十四条（节选）　城市轨道交通经营单位依法承担城市轨道交通建设、运营安全生产责任，设置专门安全生产管理机构，建立健全安全生产管理制度，确保城市轨道交通建设和运营安全。
指定主体实际经办的核对
-/
def check_cbeff2c52096_44 : Rule :=
  ⟨"城市轨道交通经营单位", "城市轨道交通经营单位", "依法承担城市轨道交通建设、运营安全生产责任，设置专门安全生产管理机构，建立健全安全生产管理制度，确保城市轨道交通建设和运营安全", .routine⟩
theorem rule_cbeff2c52096_44 (e : Evidence) :
    completed check_cbeff2c52096_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_cbeff2c52096_44.scope = .yes ∧
    e.identity check_cbeff2c52096_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cbeff2c52096_44.office check_cbeff2c52096_44.task = .yes ∧
    e.recorded check_cbeff2c52096_44.office check_cbeff2c52096_44.task = .yes ∧ routeCheck check_cbeff2c52096_44.route e = .yes :=
  completed_iff check_cbeff2c52096_44 e
example : tests check_cbeff2c52096_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第三条（节选）　市、县（市、区）人民政府农业行政主管部门主管本行政区域内夏玉米制种工作。
指定主体实际经办的核对
-/
def check_0fd3b75f2297_3 : Rule :=
  ⟨"市、县（市、区）人民政府农业行政主管部门", "市、县（市、区）人民政府农业行政主管部门", "主管本行政区域内夏玉米制种工作", .routine⟩
theorem rule_0fd3b75f2297_3 (e : Evidence) :
    completed check_0fd3b75f2297_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_0fd3b75f2297_3.scope = .yes ∧
    e.identity check_0fd3b75f2297_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0fd3b75f2297_3.office check_0fd3b75f2297_3.task = .yes ∧
    e.recorded check_0fd3b75f2297_3.office check_0fd3b75f2297_3.task = .yes ∧ routeCheck check_0fd3b75f2297_3.route e = .yes :=
  completed_iff check_0fd3b75f2297_3 e
example : tests check_0fd3b75f2297_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_93b9ec6be6c3_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内的大气污染防治实施统一监督管理", .routine⟩
theorem rule_93b9ec6be6c3_5 (e : Evidence) :
    completed check_93b9ec6be6c3_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_93b9ec6be6c3_5.scope = .yes ∧
    e.identity check_93b9ec6be6c3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_93b9ec6be6c3_5.office check_93b9ec6be6c3_5.task = .yes ∧
    e.recorded check_93b9ec6be6c3_5.office check_93b9ec6be6c3_5.task = .yes ∧ routeCheck check_93b9ec6be6c3_5.route e = .yes :=
  completed_iff check_93b9ec6be6c3_5 e
example : tests check_93b9ec6be6c3_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十六条（节选）　市财政部门根据批准的预算、投资计划、政府采购结果以及工程建设进度等，及时拨付建设资金。
指定主体实际经办的核对
-/
def check_7af87f512e5e_16 : Rule :=
  ⟨"市财政部门", "市财政部门", "根据批准的预算、投资计划、政府采购结果以及工程建设进度等，及时拨付建设资金", .routine⟩
theorem rule_7af87f512e5e_16 (e : Evidence) :
    completed check_7af87f512e5e_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_7af87f512e5e_16.scope = .yes ∧
    e.identity check_7af87f512e5e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7af87f512e5e_16.office check_7af87f512e5e_16.task = .yes ∧
    e.recorded check_7af87f512e5e_16.office check_7af87f512e5e_16.task = .yes ∧ routeCheck check_7af87f512e5e_16.route e = .yes :=
  completed_iff check_7af87f512e5e_16 e
example : tests check_7af87f512e5e_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四条（节选）　市人民政府领导全市科学技术进步工作，将科学技术进步纳入国民经济和社会发展规划，贯彻落实国家、省科学技术进步的法律、法规和政策，完善促进科学技术进步的制度和机制。
指定主体实际经办的核对
-/
def check_9bd25fc7e989_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "领导全市科学技术进步工作，将科学技术进步纳入国民经济和社会发展规划，贯彻落实国家、省科学技术进步的法律、法规和政策，完善促进科学技术进步的制度和机制", .routine⟩
theorem rule_9bd25fc7e989_4 (e : Evidence) :
    completed check_9bd25fc7e989_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_9bd25fc7e989_4.scope = .yes ∧
    e.identity check_9bd25fc7e989_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9bd25fc7e989_4.office check_9bd25fc7e989_4.task = .yes ∧
    e.recorded check_9bd25fc7e989_4.office check_9bd25fc7e989_4.task = .yes ∧ routeCheck check_9bd25fc7e989_4.route e = .yes :=
  completed_iff check_9bd25fc7e989_4 e
example : tests check_9bd25fc7e989_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
