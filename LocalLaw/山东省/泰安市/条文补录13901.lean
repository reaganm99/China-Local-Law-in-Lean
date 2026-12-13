import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十六条（节选）　用热分户计量装置或者入户端口以外的供热经营设施的维修、养护、更新和改造责任，由供热企业承担。
指定主体实际经办的核对
-/
def check_baf467034e26_36 : Rule :=
  ⟨"用热分户计量装置或者入户端口以外的供热经营设施的维修、养护、更新和改造责任，由", "供热企业", "承担", .routine⟩
theorem rule_baf467034e26_36 (e : Evidence) :
    completed check_baf467034e26_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_baf467034e26_36.scope = .yes ∧
    e.identity check_baf467034e26_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_baf467034e26_36.office check_baf467034e26_36.task = .yes ∧
    e.recorded check_baf467034e26_36.office check_baf467034e26_36.task = .yes ∧ routeCheck check_baf467034e26_36.route e = .yes :=
  completed_iff check_baf467034e26_36 e
example : tests check_baf467034e26_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十一条（节选）　市人民代表大会常务委员会设立地方立法服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务。
指定主体实际经办的核对
-/
def check_deea71102baa_51 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "设立地方立法服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务", .routine⟩
theorem rule_deea71102baa_51 (e : Evidence) :
    completed check_deea71102baa_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_deea71102baa_51.scope = .yes ∧
    e.identity check_deea71102baa_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_deea71102baa_51.office check_deea71102baa_51.task = .yes ∧
    e.recorded check_deea71102baa_51.office check_deea71102baa_51.task = .yes ∧ routeCheck check_deea71102baa_51.route e = .yes :=
  completed_iff check_deea71102baa_51 e
example : tests check_deea71102baa_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第六条（节选）　自然资源和规划部门负责对汶阳田开展年度国土变更调查，负责耕地用途管制等工作，防止耕地非农化，加强汶阳田耕地数量管控。
指定主体实际经办的核对
-/
def check_cc68abffa4dd_6 : Rule :=
  ⟨"自然资源和规划部门", "自然资源和规划部门", "负责对汶阳田开展年度国土变更调查，负责耕地用途管制等工作，防止耕地非农化，加强汶阳田耕地数量管控", .routine⟩
theorem rule_cc68abffa4dd_6 (e : Evidence) :
    completed check_cc68abffa4dd_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_cc68abffa4dd_6.scope = .yes ∧
    e.identity check_cc68abffa4dd_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cc68abffa4dd_6.office check_cc68abffa4dd_6.task = .yes ∧
    e.recorded check_cc68abffa4dd_6.office check_cc68abffa4dd_6.task = .yes ∧ routeCheck check_cc68abffa4dd_6.route e = .yes :=
  completed_iff check_cc68abffa4dd_6 e
example : tests check_cc68abffa4dd_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十一条（节选）　环境卫生主管部门对生活垃圾收集、运输、处理单位的作业水平、服务质量、安全生产等情况进行监督检查，建立生活垃圾分类管理信息系统，记录、统计生活垃圾分类投放、收集、运输、处置的类别、数量等信息。
指定主体实际经办的核对
-/
def check_0b36fc171dda_41 : Rule :=
  ⟨"环境卫生主管部门", "环境卫生主管部门", "对生活垃圾收集、运输、处理单位的作业水平、服务质量、安全生产等情况进行监督检查，建立生活垃圾分类管理信息系统，记录、统计生活垃圾分类投放、收集、运输、处置的类别、数量等信息", .routine⟩
theorem rule_0b36fc171dda_41 (e : Evidence) :
    completed check_0b36fc171dda_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b36fc171dda_41.scope = .yes ∧
    e.identity check_0b36fc171dda_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b36fc171dda_41.office check_0b36fc171dda_41.task = .yes ∧
    e.recorded check_0b36fc171dda_41.office check_0b36fc171dda_41.task = .yes ∧ routeCheck check_0b36fc171dda_41.route e = .yes :=
  completed_iff check_0b36fc171dda_41 e
example : tests check_0b36fc171dda_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
