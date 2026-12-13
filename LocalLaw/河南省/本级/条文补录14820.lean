import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十四条（节选）　地方铁路运输企业使用的旅客、货物运输票证，由省地方铁路管理机构统一印制。
指定主体实际经办的核对
-/
def check_0a94fb1f6351_24 : Rule :=
  ⟨"地方铁路运输企业使用的旅客、货物运输票证，由", "省地方铁路管理机构", "统一印制", .routine⟩
theorem rule_0a94fb1f6351_24 (e : Evidence) :
    completed check_0a94fb1f6351_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a94fb1f6351_24.scope = .yes ∧
    e.identity check_0a94fb1f6351_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a94fb1f6351_24.office check_0a94fb1f6351_24.task = .yes ∧
    e.recorded check_0a94fb1f6351_24.office check_0a94fb1f6351_24.task = .yes ∧ routeCheck check_0a94fb1f6351_24.route e = .yes :=
  completed_iff check_0a94fb1f6351_24 e
example : tests check_0a94fb1f6351_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十三条（节选）　基本建设和生产建设需要进行考古调查、勘探、发掘的，所需费用列入建设工程预算，由建设单位支付。
指定主体实际经办的核对
-/
def check_25ba3f7da0ea_33 : Rule :=
  ⟨"基本建设和生产建设需要进行考古调查、勘探、发掘的，所需费用列入建设工程预算，由", "建设单位", "支付", .routine⟩
theorem rule_25ba3f7da0ea_33 (e : Evidence) :
    completed check_25ba3f7da0ea_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_25ba3f7da0ea_33.scope = .yes ∧
    e.identity check_25ba3f7da0ea_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25ba3f7da0ea_33.office check_25ba3f7da0ea_33.task = .yes ∧
    e.recorded check_25ba3f7da0ea_33.office check_25ba3f7da0ea_33.task = .yes ∧ routeCheck check_25ba3f7da0ea_33.route e = .yes :=
  completed_iff check_25ba3f7da0ea_33 e
example : tests check_25ba3f7da0ea_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第十二条（节选）　县级以上人民政府水行政主管部门会同同级有关部门编制水土保持规划，报本级人民政府或者其授权的部门批准后，由水行政主管部门组织实施，并报上一级人民政府水行政主管部门备案。
指定主体实际经办的核对
-/
def check_2b68b592b27e_12 : Rule :=
  ⟨"县级以上人民政府水行政主管部门会同同级有关部门编制水土保持规划，报本级人民政府或者其授权的部门批准后，由", "水行政主管部门", "组织实施，并报上一级人民政府水行政主管部门备案", .routine⟩
theorem rule_2b68b592b27e_12 (e : Evidence) :
    completed check_2b68b592b27e_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b68b592b27e_12.scope = .yes ∧
    e.identity check_2b68b592b27e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b68b592b27e_12.office check_2b68b592b27e_12.task = .yes ∧
    e.recorded check_2b68b592b27e_12.office check_2b68b592b27e_12.task = .yes ∧ routeCheck check_2b68b592b27e_12.route e = .yes :=
  completed_iff check_2b68b592b27e_12 e
example : tests check_2b68b592b27e_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第五十二条（节选）　本条例的具体应用问题，由省民族事务主管部门负责解释。
指定主体实际经办的核对
-/
def check_07f843d22685_52 : Rule :=
  ⟨"本条例的具体应用问题，由", "省民族事务主管部门", "负责解释", .routine⟩
theorem rule_07f843d22685_52 (e : Evidence) :
    completed check_07f843d22685_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_07f843d22685_52.scope = .yes ∧
    e.identity check_07f843d22685_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07f843d22685_52.office check_07f843d22685_52.task = .yes ∧
    e.recorded check_07f843d22685_52.office check_07f843d22685_52.task = .yes ∧ routeCheck check_07f843d22685_52.route e = .yes :=
  completed_iff check_07f843d22685_52 e
example : tests check_07f843d22685_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第三十一条（节选）　本条例的具体应用问题，由省科学技术行政主管部门负责解释。
指定主体实际经办的核对
-/
def check_d08c58887238_31 : Rule :=
  ⟨"本条例的具体应用问题，由", "省科学技术行政主管部门", "负责解释", .routine⟩
theorem rule_d08c58887238_31 (e : Evidence) :
    completed check_d08c58887238_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_d08c58887238_31.scope = .yes ∧
    e.identity check_d08c58887238_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d08c58887238_31.office check_d08c58887238_31.task = .yes ∧
    e.recorded check_d08c58887238_31.office check_d08c58887238_31.task = .yes ∧ routeCheck check_d08c58887238_31.route e = .yes :=
  completed_iff check_d08c58887238_31 e
example : tests check_d08c58887238_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十五条（节选）　本条例的具体应用问题，由省科学技术行政部门负责解释。
指定主体实际经办的核对
-/
def check_5f8c0b41b568_55 : Rule :=
  ⟨"本条例的具体应用问题，由", "省科学技术行政部门", "负责解释", .routine⟩
theorem rule_5f8c0b41b568_55 (e : Evidence) :
    completed check_5f8c0b41b568_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f8c0b41b568_55.scope = .yes ∧
    e.identity check_5f8c0b41b568_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f8c0b41b568_55.office check_5f8c0b41b568_55.task = .yes ∧
    e.recorded check_5f8c0b41b568_55.office check_5f8c0b41b568_55.task = .yes ∧ routeCheck check_5f8c0b41b568_55.route e = .yes :=
  completed_iff check_5f8c0b41b568_55 e
example : tests check_5f8c0b41b568_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三十二条（节选）　建设单位对建设工程的抗震设计、施工的全过程负责。
指定主体实际经办的核对
-/
def check_8ce0bf711ffe_32 : Rule :=
  ⟨"建设单位", "建设单位", "对建设工程的抗震设计、施工的全过程负责", .routine⟩
theorem rule_8ce0bf711ffe_32 (e : Evidence) :
    completed check_8ce0bf711ffe_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ce0bf711ffe_32.scope = .yes ∧
    e.identity check_8ce0bf711ffe_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ce0bf711ffe_32.office check_8ce0bf711ffe_32.task = .yes ∧
    e.recorded check_8ce0bf711ffe_32.office check_8ce0bf711ffe_32.task = .yes ∧ routeCheck check_8ce0bf711ffe_32.route e = .yes :=
  completed_iff check_8ce0bf711ffe_32 e
example : tests check_8ce0bf711ffe_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
