import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二条（节选）　具体范围由市、县（区）人民政府根据人民群众生产生活需要和城镇化进程确定，并向社会公布。
指定主体实际经办的核对
-/
def check_0159163edfa0_2 : Rule :=
  ⟨"具体范围由", "市、县（区）人民政府", "根据人民群众生产生活需要和城镇化进程确定，并向社会公布", .routine⟩
theorem rule_0159163edfa0_2 (e : Evidence) :
    completed check_0159163edfa0_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_0159163edfa0_2.scope = .yes ∧
    e.identity check_0159163edfa0_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0159163edfa0_2.office check_0159163edfa0_2.task = .yes ∧
    e.recorded check_0159163edfa0_2.office check_0159163edfa0_2.task = .yes ∧ routeCheck check_0159163edfa0_2.route e = .yes :=
  completed_iff check_0159163edfa0_2 e
example : tests check_0159163edfa0_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十二条（节选）　市人民政府与临沂市人民政府协调沟通，共同推进新沭河、青口河等跨流域、上下游相关县（区）人民政府之间建立联合河长制，开展石梁河水库、小塔山水库水环境保护跨行政区域合作。
指定主体实际经办的核对
-/
def check_57a5cf561ff8_32 : Rule :=
  ⟨"市人民政府与临沂市人民政府", "市人民政府与临沂市人民政府", "协调沟通，共同推进新沭河、青口河等跨流域、上下游相关县（区）人民政府之间建立联合河长制，开展石梁河水库、小塔山水库水环境保护跨行政区域合作", .routine⟩
theorem rule_57a5cf561ff8_32 (e : Evidence) :
    completed check_57a5cf561ff8_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_57a5cf561ff8_32.scope = .yes ∧
    e.identity check_57a5cf561ff8_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57a5cf561ff8_32.office check_57a5cf561ff8_32.task = .yes ∧
    e.recorded check_57a5cf561ff8_32.office check_57a5cf561ff8_32.task = .yes ∧ routeCheck check_57a5cf561ff8_32.route e = .yes :=
  completed_iff check_57a5cf561ff8_32 e
example : tests check_57a5cf561ff8_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十条（节选）　安全管控方案由徐圩新区管理机构制定。
指定主体实际经办的核对
-/
def check_b1fcfe8310a3_20 : Rule :=
  ⟨"安全管控方案由", "徐圩新区管理机构", "制定", .routine⟩
theorem rule_b1fcfe8310a3_20 (e : Evidence) :
    completed check_b1fcfe8310a3_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_b1fcfe8310a3_20.scope = .yes ∧
    e.identity check_b1fcfe8310a3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b1fcfe8310a3_20.office check_b1fcfe8310a3_20.task = .yes ∧
    e.recorded check_b1fcfe8310a3_20.office check_b1fcfe8310a3_20.task = .yes ∧ routeCheck check_b1fcfe8310a3_20.route e = .yes :=
  completed_iff check_b1fcfe8310a3_20 e
example : tests check_b1fcfe8310a3_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
