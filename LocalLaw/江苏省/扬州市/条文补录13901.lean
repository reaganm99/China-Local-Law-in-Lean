import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第六十一条（节选）　市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团依法对优化营商环境工作进行监督。
指定主体实际经办的核对
-/
def check_e58a39aaac9d_61 : Rule :=
  ⟨"市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团", "市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团", "依法对优化营商环境工作进行监督", .routine⟩
theorem rule_e58a39aaac9d_61 (e : Evidence) :
    completed check_e58a39aaac9d_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_e58a39aaac9d_61.scope = .yes ∧
    e.identity check_e58a39aaac9d_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e58a39aaac9d_61.office check_e58a39aaac9d_61.task = .yes ∧
    e.recorded check_e58a39aaac9d_61.office check_e58a39aaac9d_61.task = .yes ∧ routeCheck check_e58a39aaac9d_61.route e = .yes :=
  completed_iff check_e58a39aaac9d_61 e
example : tests check_e58a39aaac9d_61 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五条（节选）　支持物业服务行业协会依法实行自律管理，规范从业行为，促进诚信经营，调解行业纠纷，组织业务培训，推动行业健康有序发展。
指定主体实际经办的核对
-/
def check_e2d6534afc19_5 : Rule :=
  ⟨"支持物业服务行业协会", "支持物业服务行业协会", "依法实行自律管理，规范从业行为，促进诚信经营，调解行业纠纷，组织业务培训，推动行业健康有序发展", .routine⟩
theorem rule_e2d6534afc19_5 (e : Evidence) :
    completed check_e2d6534afc19_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2d6534afc19_5.scope = .yes ∧
    e.identity check_e2d6534afc19_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2d6534afc19_5.office check_e2d6534afc19_5.task = .yes ∧
    e.recorded check_e2d6534afc19_5.office check_e2d6534afc19_5.task = .yes ∧ routeCheck check_e2d6534afc19_5.route e = .yes :=
  completed_iff check_e2d6534afc19_5 e
example : tests check_e2d6534afc19_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第五十三条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会等各类功能区管理机构按照其职责，做好管理区域内的电梯安全监督管理工作。
指定主体实际经办的核对
-/
def check_a3a0b2eb69ac_53 : Rule :=
  ⟨"扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会等各类功能区管理机构", "扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会等各类功能区管理机构", "按照其职责，做好管理区域内的电梯安全监督管理工作", .routine⟩
theorem rule_a3a0b2eb69ac_53 (e : Evidence) :
    completed check_a3a0b2eb69ac_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3a0b2eb69ac_53.scope = .yes ∧
    e.identity check_a3a0b2eb69ac_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3a0b2eb69ac_53.office check_a3a0b2eb69ac_53.task = .yes ∧
    e.recorded check_a3a0b2eb69ac_53.office check_a3a0b2eb69ac_53.task = .yes ∧ routeCheck check_a3a0b2eb69ac_53.route e = .yes :=
  completed_iff check_a3a0b2eb69ac_53 e
example : tests check_a3a0b2eb69ac_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十八条（节选）　扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈—瘦西湖风景名胜区等功能区管理机构按照其职责，做好管理区域内的儿童友好城市建设工作。
指定主体实际经办的核对
-/
def check_f52c6c48e12c_28 : Rule :=
  ⟨"扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈—瘦西湖风景名胜区等功能区管理机构", "扬州经济技术开发区、扬州市生态科技新城、扬州市蜀冈—瘦西湖风景名胜区等功能区管理机构", "按照其职责，做好管理区域内的儿童友好城市建设工作", .routine⟩
theorem rule_f52c6c48e12c_28 (e : Evidence) :
    completed check_f52c6c48e12c_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_f52c6c48e12c_28.scope = .yes ∧
    e.identity check_f52c6c48e12c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f52c6c48e12c_28.office check_f52c6c48e12c_28.task = .yes ∧
    e.recorded check_f52c6c48e12c_28.office check_f52c6c48e12c_28.task = .yes ∧ routeCheck check_f52c6c48e12c_28.route e = .yes :=
  completed_iff check_f52c6c48e12c_28 e
example : tests check_f52c6c48e12c_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第八条（节选）　各相关部门按照分工履行职责，落实河长制有关工作。
指定主体实际经办的核对
-/
def check_dbd6dfd775c8_8 : Rule :=
  ⟨"各相关部门", "各相关部门", "按照分工履行职责，落实河长制有关工作", .routine⟩
theorem rule_dbd6dfd775c8_8 (e : Evidence) :
    completed check_dbd6dfd775c8_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbd6dfd775c8_8.scope = .yes ∧
    e.identity check_dbd6dfd775c8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbd6dfd775c8_8.office check_dbd6dfd775c8_8.task = .yes ∧
    e.recorded check_dbd6dfd775c8_8.office check_dbd6dfd775c8_8.task = .yes ∧ routeCheck check_dbd6dfd775c8_8.route e = .yes :=
  completed_iff check_dbd6dfd775c8_8 e
example : tests check_dbd6dfd775c8_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第九条（节选）　市、县（市、区）人民政府依照《中华人民共和国生态环境法典》的有关规定，按照产生者付费原则，建立健全生活垃圾处置收费制度。
指定主体实际经办的核对
-/
def check_de53272b50a8_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "依照《中华人民共和国生态环境法典》的有关规定，按照产生者付费原则，建立健全生活垃圾处置收费制度", .routine⟩
theorem rule_de53272b50a8_9 (e : Evidence) :
    completed check_de53272b50a8_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_de53272b50a8_9.scope = .yes ∧
    e.identity check_de53272b50a8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_de53272b50a8_9.office check_de53272b50a8_9.task = .yes ∧
    e.recorded check_de53272b50a8_9.office check_de53272b50a8_9.task = .yes ∧ routeCheck check_de53272b50a8_9.route e = .yes :=
  completed_iff check_de53272b50a8_9 e
example : tests check_de53272b50a8_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第五条（节选）　民政部门负责拟订老年人优待政策、标准，统筹推进、督促指导、监督管理老年人优待工作。
指定主体实际经办的核对
-/
def check_cf29c02bb1a5_5 : Rule :=
  ⟨"民政部门", "民政部门", "负责拟订老年人优待政策、标准，统筹推进、督促指导、监督管理老年人优待工作", .routine⟩
theorem rule_cf29c02bb1a5_5 (e : Evidence) :
    completed check_cf29c02bb1a5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf29c02bb1a5_5.scope = .yes ∧
    e.identity check_cf29c02bb1a5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf29c02bb1a5_5.office check_cf29c02bb1a5_5.task = .yes ∧
    e.recorded check_cf29c02bb1a5_5.office check_cf29c02bb1a5_5.task = .yes ∧ routeCheck check_cf29c02bb1a5_5.route e = .yes :=
  completed_iff check_cf29c02bb1a5_5 e
example : tests check_cf29c02bb1a5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
