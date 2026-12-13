import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十六条（节选）　市人民政府对有重大贡献的各类人才按照规定授予荣誉，并给予奖励。
指定主体实际经办的核对
-/
def check_dc288d5eb02b_36 : Rule :=
  ⟨"市人民政府", "市人民政府", "对有重大贡献的各类人才按照规定授予荣誉，并给予奖励", .routine⟩
theorem rule_dc288d5eb02b_36 (e : Evidence) :
    completed check_dc288d5eb02b_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc288d5eb02b_36.scope = .yes ∧
    e.identity check_dc288d5eb02b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc288d5eb02b_36.office check_dc288d5eb02b_36.task = .yes ∧
    e.recorded check_dc288d5eb02b_36.office check_dc288d5eb02b_36.task = .yes ∧ routeCheck check_dc288d5eb02b_36.route e = .yes :=
  completed_iff check_dc288d5eb02b_36 e
example : tests check_dc288d5eb02b_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第六条（节选）　市、县级旅游主管部门负责全域旅游指导协调、公共服务、宣传推广等工作，按照职责对旅游市场实施监督管理。
指定主体实际经办的核对
-/
def check_b5ae21e98051_6 : Rule :=
  ⟨"市、县级旅游主管部门", "市、县级旅游主管部门", "负责全域旅游指导协调、公共服务、宣传推广等工作，按照职责对旅游市场实施监督管理", .routine⟩
theorem rule_b5ae21e98051_6 (e : Evidence) :
    completed check_b5ae21e98051_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b5ae21e98051_6.scope = .yes ∧
    e.identity check_b5ae21e98051_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b5ae21e98051_6.office check_b5ae21e98051_6.task = .yes ∧
    e.recorded check_b5ae21e98051_6.office check_b5ae21e98051_6.task = .yes ∧ routeCheck check_b5ae21e98051_6.route e = .yes :=
  completed_iff check_b5ae21e98051_6 e
example : tests check_b5ae21e98051_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第五条（节选）　有关部门在风景区的派驻机构同时接受风景区管理机构的统一管理。
指定主体实际经办的核对
-/
def check_a3db6795d574_5 : Rule :=
  ⟨"有关部门", "有关部门", "在风景区的派驻机构同时接受风景区管理机构的统一管理", .routine⟩
theorem rule_a3db6795d574_5 (e : Evidence) :
    completed check_a3db6795d574_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3db6795d574_5.scope = .yes ∧
    e.identity check_a3db6795d574_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3db6795d574_5.office check_a3db6795d574_5.task = .yes ∧
    e.recorded check_a3db6795d574_5.office check_a3db6795d574_5.task = .yes ∧ routeCheck check_a3db6795d574_5.route e = .yes :=
  completed_iff check_a3db6795d574_5 e
example : tests check_a3db6795d574_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第三十三条（节选）　游览船舶在濠河航行的航线和停靠的码头，由风景区管理机构会同有关行政主管部门划定。
指定主体共同办理的核对
-/
def check_a3db6795d574_33 : Rule :=
  ⟨"游览船舶在濠河航行的航线和停靠的码头，由", "风景区管理机构", "会同有关行政主管部门划定", .coordination⟩
theorem rule_a3db6795d574_33 (e : Evidence) :
    completed check_a3db6795d574_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3db6795d574_33.scope = .yes ∧
    e.identity check_a3db6795d574_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3db6795d574_33.office check_a3db6795d574_33.task = .yes ∧
    e.recorded check_a3db6795d574_33.office check_a3db6795d574_33.task = .yes ∧ routeCheck check_a3db6795d574_33.route e = .yes :=
  completed_iff check_a3db6795d574_33 e
example : tests check_a3db6795d574_33 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第六条（节选）　市、县（市、区）科学技术协会按照章程在学术交流合作、科学普及和科普设施建设、科研人员自律管理、维护科研人员合法权益等方面，积极发挥作用。
指定主体实际经办的核对
-/
def check_84f95c50e780_6 : Rule :=
  ⟨"市、县（市、区）科学技术协会", "市、县（市、区）科学技术协会", "按照章程在学术交流合作、科学普及和科普设施建设、科研人员自律管理、维护科研人员合法权益等方面，积极发挥作用", .routine⟩
theorem rule_84f95c50e780_6 (e : Evidence) :
    completed check_84f95c50e780_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_84f95c50e780_6.scope = .yes ∧
    e.identity check_84f95c50e780_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84f95c50e780_6.office check_84f95c50e780_6.task = .yes ∧
    e.recorded check_84f95c50e780_6.office check_84f95c50e780_6.task = .yes ∧ routeCheck check_84f95c50e780_6.route e = .yes :=
  completed_iff check_84f95c50e780_6 e
example : tests check_84f95c50e780_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
