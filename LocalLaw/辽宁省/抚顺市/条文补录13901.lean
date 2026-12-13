import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第六条（节选）　技术交易当事人依法获得的技术交易收入属于合法所得，受法律保护。
指定主体实际经办的核对
-/
def check_c890c1d4b3fe_6 : Rule :=
  ⟨"技术交易当事人", "技术交易当事人", "依法获得的技术交易收入属于合法所得，受法律保护", .routine⟩
theorem rule_c890c1d4b3fe_6 (e : Evidence) :
    completed check_c890c1d4b3fe_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c890c1d4b3fe_6.scope = .yes ∧
    e.identity check_c890c1d4b3fe_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c890c1d4b3fe_6.office check_c890c1d4b3fe_6.task = .yes ∧
    e.recorded check_c890c1d4b3fe_6.office check_c890c1d4b3fe_6.task = .yes ∧ routeCheck check_c890c1d4b3fe_6.route e = .yes :=
  completed_iff check_c890c1d4b3fe_6 e
example : tests check_c890c1d4b3fe_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第七条（节选）　本市政务数据资源共享平台和开放平台由市人民政府统一建设，用于汇聚、存储、共享、开放本市政务数据资源。
指定主体实际经办的核对
-/
def check_8ba5de0378f8_7 : Rule :=
  ⟨"本市政务数据资源共享平台和开放平台由", "市人民政府", "统一建设，用于汇聚、存储、共享、开放本市政务数据资源", .routine⟩
theorem rule_8ba5de0378f8_7 (e : Evidence) :
    completed check_8ba5de0378f8_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ba5de0378f8_7.scope = .yes ∧
    e.identity check_8ba5de0378f8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ba5de0378f8_7.office check_8ba5de0378f8_7.task = .yes ∧
    e.recorded check_8ba5de0378f8_7.office check_8ba5de0378f8_7.task = .yes ∧ routeCheck check_8ba5de0378f8_7.route e = .yes :=
  completed_iff check_8ba5de0378f8_7 e
example : tests check_8ba5de0378f8_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第三十二条（节选）　停车场行业协会在市、县住房和城乡建设主管部门指导下，制定行业自律规范，开展行业服务质量评价和培训工作，协助有关行政主管部门做好城市机动车停车的相关服务工作。
指定主体实际经办的核对
-/
def check_6ed75a1ca7b4_32 : Rule :=
  ⟨"停车场行业协会", "停车场行业协会", "在市、县住房和城乡建设主管部门指导下，制定行业自律规范，开展行业服务质量评价和培训工作，协助有关行政主管部门做好城市机动车停车的相关服务工作", .routine⟩
theorem rule_6ed75a1ca7b4_32 (e : Evidence) :
    completed check_6ed75a1ca7b4_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ed75a1ca7b4_32.scope = .yes ∧
    e.identity check_6ed75a1ca7b4_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ed75a1ca7b4_32.office check_6ed75a1ca7b4_32.task = .yes ∧
    e.recorded check_6ed75a1ca7b4_32.office check_6ed75a1ca7b4_32.task = .yes ∧ routeCheck check_6ed75a1ca7b4_32.route e = .yes :=
  completed_iff check_6ed75a1ca7b4_32 e
example : tests check_6ed75a1ca7b4_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十三条（节选）　丧葬用品实行明码标价，由市和县、区民政部门会同物价部门定价，并予以监督。
指定主体共同办理的核对
-/
def check_7540a8dd8169_23 : Rule :=
  ⟨"丧葬用品实行明码标价，由", "市和县、区民政部门", "会同物价部门定价，并予以监督", .coordination⟩
theorem rule_7540a8dd8169_23 (e : Evidence) :
    completed check_7540a8dd8169_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_7540a8dd8169_23.scope = .yes ∧
    e.identity check_7540a8dd8169_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7540a8dd8169_23.office check_7540a8dd8169_23.task = .yes ∧
    e.recorded check_7540a8dd8169_23.office check_7540a8dd8169_23.task = .yes ∧ routeCheck check_7540a8dd8169_23.route e = .yes :=
  completed_iff check_7540a8dd8169_23 e
example : tests check_7540a8dd8169_23 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文节选
第三条（节选）　安全生产监督管理、城市管理、工商管理、房产管理、质量技术监督、环境保护等部门和供销合作社在各自职责范围内做好相关工作。
指定主体实际经办的核对
-/
def check_228142670d22_3 : Rule :=
  ⟨"安全生产监督管理、城市管理、工商管理、房产管理、质量技术监督、环境保护等部门和供销合作社", "安全生产监督管理、城市管理、工商管理、房产管理、质量技术监督、环境保护等部门和供销合作社", "在各自职责范围内做好相关工作", .routine⟩
theorem rule_228142670d22_3 (e : Evidence) :
    completed check_228142670d22_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_228142670d22_3.scope = .yes ∧
    e.identity check_228142670d22_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_228142670d22_3.office check_228142670d22_3.task = .yes ∧
    e.recorded check_228142670d22_3.office check_228142670d22_3.task = .yes ∧ routeCheck check_228142670d22_3.route e = .yes :=
  completed_iff check_228142670d22_3 e
example : tests check_228142670d22_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第七条（节选）　物业管理区域由物业所在地县（区）物业管理主管部门会同街道办事处、乡镇人民政府以土地使用权证或者不动产登记证确定的用地范围为基础，并考虑物业的共用设施设备、建筑物规模、业主人数、自然界限、社区布局建设、利于自治管理等因素划分。
指定主体共同办理的核对
-/
def check_59f22f234ef8_7 : Rule :=
  ⟨"物业管理区域由", "物业所在地县（区）物业管理主管部门", "会同街道办事处、乡镇人民政府以土地使用权证或者不动产登记证确定的用地范围为基础，并考虑物业的共用设施设备、建筑物规模、业主人数、自然界限、社区布局建设、利于自治管理等因素划分", .coordination⟩
theorem rule_59f22f234ef8_7 (e : Evidence) :
    completed check_59f22f234ef8_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_59f22f234ef8_7.scope = .yes ∧
    e.identity check_59f22f234ef8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_59f22f234ef8_7.office check_59f22f234ef8_7.task = .yes ∧
    e.recorded check_59f22f234ef8_7.office check_59f22f234ef8_7.task = .yes ∧ routeCheck check_59f22f234ef8_7.route e = .yes :=
  completed_iff check_59f22f234ef8_7 e
example : tests check_59f22f234ef8_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
