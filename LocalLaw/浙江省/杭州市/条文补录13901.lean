import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十二条（节选）　民间纠纷由纠纷当事人所在地（所在单位）或者纠纷发生地的人民调解委员会受理调解。
指定主体实际经办的核对
-/
def check_dffff1f9936f_22 : Rule :=
  ⟨"民间纠纷由", "纠纷当事人所在地（所在单位）或者纠纷发生地的人民调解委员会", "受理调解", .routine⟩
theorem rule_dffff1f9936f_22 (e : Evidence) :
    completed check_dffff1f9936f_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_dffff1f9936f_22.scope = .yes ∧
    e.identity check_dffff1f9936f_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dffff1f9936f_22.office check_dffff1f9936f_22.task = .yes ∧
    e.recorded check_dffff1f9936f_22.office check_dffff1f9936f_22.task = .yes ∧ routeCheck check_dffff1f9936f_22.route e = .yes :=
  completed_iff check_dffff1f9936f_22 e
example : tests check_dffff1f9936f_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第二十三条（节选）　市人民政府根据本市实际，确定有关部门的控制吸烟职责范围，并向社会公布。
指定主体实际经办的核对
-/
def check_7fbaf7880c02_23 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据本市实际，确定有关部门的控制吸烟职责范围，并向社会公布", .routine⟩
theorem rule_7fbaf7880c02_23 (e : Evidence) :
    completed check_7fbaf7880c02_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_7fbaf7880c02_23.scope = .yes ∧
    e.identity check_7fbaf7880c02_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7fbaf7880c02_23.office check_7fbaf7880c02_23.task = .yes ∧
    e.recorded check_7fbaf7880c02_23.office check_7fbaf7880c02_23.task = .yes ∧ routeCheck check_7fbaf7880c02_23.route e = .yes :=
  completed_iff check_7fbaf7880c02_23 e
example : tests check_7fbaf7880c02_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十八条（节选）　本市公共汽车客运线路需要延伸至毗邻城市的，由本市人民政府和毗邻城市人民政府协商确定。
指定主体实际经办的核对
-/
def check_817154cf3755_28 : Rule :=
  ⟨"本市公共汽车客运线路需要延伸至毗邻城市的，由", "本市人民政府和毗邻城市人民政府", "协商确定", .routine⟩
theorem rule_817154cf3755_28 (e : Evidence) :
    completed check_817154cf3755_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_817154cf3755_28.scope = .yes ∧
    e.identity check_817154cf3755_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_817154cf3755_28.office check_817154cf3755_28.task = .yes ∧
    e.recorded check_817154cf3755_28.office check_817154cf3755_28.task = .yes ∧ routeCheck check_817154cf3755_28.route e = .yes :=
  completed_iff check_817154cf3755_28 e
example : tests check_817154cf3755_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第六条（节选）　各级人民政府及有关部门主要负责人对本行政区域、本部门安全生产工作负全面领导责任。
指定主体实际经办的核对
-/
def check_818fff0eb814_6 : Rule :=
  ⟨"各级人民政府及有关部门主要负责人", "各级人民政府及有关部门主要负责人", "对本行政区域、本部门安全生产工作负全面领导责任", .routine⟩
theorem rule_818fff0eb814_6 (e : Evidence) :
    completed check_818fff0eb814_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_818fff0eb814_6.scope = .yes ∧
    e.identity check_818fff0eb814_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_818fff0eb814_6.office check_818fff0eb814_6.task = .yes ∧
    e.recorded check_818fff0eb814_6.office check_818fff0eb814_6.task = .yes ∧ routeCheck check_818fff0eb814_6.route e = .yes :=
  completed_iff check_818fff0eb814_6 e
example : tests check_818fff0eb814_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十一条（节选）　具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_c8036594617d_31 : Rule :=
  ⟨"具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_c8036594617d_31 (e : Evidence) :
    completed check_c8036594617d_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8036594617d_31.scope = .yes ∧
    e.identity check_c8036594617d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8036594617d_31.office check_c8036594617d_31.task = .yes ∧
    e.recorded check_c8036594617d_31.office check_c8036594617d_31.task = .yes ∧ routeCheck check_c8036594617d_31.route e = .yes :=
  completed_iff check_c8036594617d_31 e
example : tests check_c8036594617d_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十八条（节选）　市人民代表大会常务委员会依法对政府投资年度计划、政府重大投资项目的执行情况进行监督。
指定主体实际经办的核对
-/
def check_97a4c46834ed_38 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "依法对政府投资年度计划、政府重大投资项目的执行情况进行监督", .routine⟩
theorem rule_97a4c46834ed_38 (e : Evidence) :
    completed check_97a4c46834ed_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_97a4c46834ed_38.scope = .yes ∧
    e.identity check_97a4c46834ed_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97a4c46834ed_38.office check_97a4c46834ed_38.task = .yes ∧
    e.recorded check_97a4c46834ed_38.office check_97a4c46834ed_38.task = .yes ∧ routeCheck check_97a4c46834ed_38.route e = .yes :=
  completed_iff check_97a4c46834ed_38 e
example : tests check_97a4c46834ed_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第八条（节选）　本市依法保护自然人、法人和非法人组织在数据流通交易活动中享有的数据持有、使用、经营等合法权益。
指定主体实际经办的核对
-/
def check_920313a43a78_8 : Rule :=
  ⟨"本市依法保护自然人、法人和非法人组织", "本市依法保护自然人、法人和非法人组织", "在数据流通交易活动中享有的数据持有、使用、经营等合法权益", .routine⟩
theorem rule_920313a43a78_8 (e : Evidence) :
    completed check_920313a43a78_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_920313a43a78_8.scope = .yes ∧
    e.identity check_920313a43a78_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_920313a43a78_8.office check_920313a43a78_8.task = .yes ∧
    e.recorded check_920313a43a78_8.office check_920313a43a78_8.task = .yes ∧ routeCheck check_920313a43a78_8.route e = .yes :=
  completed_iff check_920313a43a78_8 e
example : tests check_920313a43a78_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第二条（节选）　市文物行政管理部门主管全市文物保护管理工作。
指定主体实际经办的核对
-/
def check_a32a112b6f94_2 : Rule :=
  ⟨"市文物行政管理部门", "市文物行政管理部门", "主管全市文物保护管理工作", .routine⟩
theorem rule_a32a112b6f94_2 (e : Evidence) :
    completed check_a32a112b6f94_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_a32a112b6f94_2.scope = .yes ∧
    e.identity check_a32a112b6f94_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a32a112b6f94_2.office check_a32a112b6f94_2.task = .yes ∧
    e.recorded check_a32a112b6f94_2.office check_a32a112b6f94_2.task = .yes ∧ routeCheck check_a32a112b6f94_2.route e = .yes :=
  completed_iff check_a32a112b6f94_2 e
example : tests check_a32a112b6f94_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十六条（节选）　居住证申领实施细则由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_d2bfdacd0b66_16 : Rule :=
  ⟨"居住证申领实施细则由", "市人民政府", "另行制定", .routine⟩
theorem rule_d2bfdacd0b66_16 (e : Evidence) :
    completed check_d2bfdacd0b66_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2bfdacd0b66_16.scope = .yes ∧
    e.identity check_d2bfdacd0b66_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2bfdacd0b66_16.office check_d2bfdacd0b66_16.task = .yes ∧
    e.recorded check_d2bfdacd0b66_16.office check_d2bfdacd0b66_16.task = .yes ∧ routeCheck check_d2bfdacd0b66_16.route e = .yes :=
  completed_iff check_d2bfdacd0b66_16 e
example : tests check_d2bfdacd0b66_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第五条（节选）　市生态环境主管部门对本行政区域内的噪声污染防治实施统一监督管理，组织城市区域的声环境质量监测，督促有关部门落实噪声污染防治监督管理工作。
指定主体实际经办的核对
-/
def check_3c3f403e91cb_5 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对本行政区域内的噪声污染防治实施统一监督管理，组织城市区域的声环境质量监测，督促有关部门落实噪声污染防治监督管理工作", .routine⟩
theorem rule_3c3f403e91cb_5 (e : Evidence) :
    completed check_3c3f403e91cb_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c3f403e91cb_5.scope = .yes ∧
    e.identity check_3c3f403e91cb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c3f403e91cb_5.office check_3c3f403e91cb_5.task = .yes ∧
    e.recorded check_3c3f403e91cb_5.office check_3c3f403e91cb_5.task = .yes ∧ routeCheck check_3c3f403e91cb_5.route e = .yes :=
  completed_iff check_3c3f403e91cb_5 e
example : tests check_3c3f403e91cb_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
