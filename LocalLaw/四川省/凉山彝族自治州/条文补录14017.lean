import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第九条（节选）　自治州、县（市）人民政府建立健全乡镇（街道）便民服务中心。
指定主体实际经办的核对
-/
def check_d25c599932f0_9 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "建立健全乡镇（街道）便民服务中心", .routine⟩
theorem rule_d25c599932f0_9 (e : Evidence) :
    completed check_d25c599932f0_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_d25c599932f0_9.scope = .yes ∧
    e.identity check_d25c599932f0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d25c599932f0_9.office check_d25c599932f0_9.task = .yes ∧
    e.recorded check_d25c599932f0_9.office check_d25c599932f0_9.task = .yes ∧ routeCheck check_d25c599932f0_9.route e = .yes :=
  completed_iff check_d25c599932f0_9 e
example : tests check_d25c599932f0_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五条（节选）　自治州、县（市）人民政府统一领导本行政区域内城市市容和环境卫生工作。
指定主体实际经办的核对
-/
def check_5fbb5c80a713_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "统一领导本行政区域内城市市容和环境卫生工作", .routine⟩
theorem rule_5fbb5c80a713_5 (e : Evidence) :
    completed check_5fbb5c80a713_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fbb5c80a713_5.scope = .yes ∧
    e.identity check_5fbb5c80a713_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fbb5c80a713_5.office check_5fbb5c80a713_5.task = .yes ∧
    e.recorded check_5fbb5c80a713_5.office check_5fbb5c80a713_5.task = .yes ∧ routeCheck check_5fbb5c80a713_5.route e = .yes :=
  completed_iff check_5fbb5c80a713_5 e
example : tests check_5fbb5c80a713_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十条（节选）　自治州、县（市）人民政府对在城市市容和环境卫生工作中作出显著成绩的单位和个人按照国家和省有关规定给予表彰或者奖励。
指定主体实际经办的核对
-/
def check_5fbb5c80a713_10 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "对在城市市容和环境卫生工作中作出显著成绩的单位和个人按照国家和省有关规定给予表彰或者奖励", .routine⟩
theorem rule_5fbb5c80a713_10 (e : Evidence) :
    completed check_5fbb5c80a713_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fbb5c80a713_10.scope = .yes ∧
    e.identity check_5fbb5c80a713_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fbb5c80a713_10.office check_5fbb5c80a713_10.task = .yes ∧
    e.recorded check_5fbb5c80a713_10.office check_5fbb5c80a713_10.task = .yes ∧ routeCheck check_5fbb5c80a713_10.route e = .yes :=
  completed_iff check_5fbb5c80a713_10 e
example : tests check_5fbb5c80a713_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十九条（节选）　鼓励沿街单位向社会公众开放内部厕所。
指定主体实际经办的核对
-/
def check_5fbb5c80a713_39 : Rule :=
  ⟨"鼓励沿街单位", "鼓励沿街单位", "向社会公众开放内部厕所", .routine⟩
theorem rule_5fbb5c80a713_39 (e : Evidence) :
    completed check_5fbb5c80a713_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fbb5c80a713_39.scope = .yes ∧
    e.identity check_5fbb5c80a713_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fbb5c80a713_39.office check_5fbb5c80a713_39.task = .yes ∧
    e.recorded check_5fbb5c80a713_39.office check_5fbb5c80a713_39.task = .yes ∧ routeCheck check_5fbb5c80a713_39.route e = .yes :=
  completed_iff check_5fbb5c80a713_39 e
example : tests check_5fbb5c80a713_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十条（节选）　加快推行城市生活垃圾分类管理，具体办法由自治州人民政府另行制定。
指定主体实际经办的核对
-/
def check_5fbb5c80a713_40 : Rule :=
  ⟨"加快推行城市生活垃圾分类管理，具体办法由", "自治州人民政府", "另行制定", .routine⟩
theorem rule_5fbb5c80a713_40 (e : Evidence) :
    completed check_5fbb5c80a713_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fbb5c80a713_40.scope = .yes ∧
    e.identity check_5fbb5c80a713_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fbb5c80a713_40.office check_5fbb5c80a713_40.task = .yes ∧
    e.recorded check_5fbb5c80a713_40.office check_5fbb5c80a713_40.task = .yes ∧ routeCheck check_5fbb5c80a713_40.route e = .yes :=
  completed_iff check_5fbb5c80a713_40 e
example : tests check_5fbb5c80a713_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十一条（节选）　县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门对城市生活垃圾的收集、运输和处理实施监督管理。
指定主体实际经办的核对
-/
def check_5fbb5c80a713_41 : Rule :=
  ⟨"县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门", "县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门", "对城市生活垃圾的收集、运输和处理实施监督管理", .routine⟩
theorem rule_5fbb5c80a713_41 (e : Evidence) :
    completed check_5fbb5c80a713_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fbb5c80a713_41.scope = .yes ∧
    e.identity check_5fbb5c80a713_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fbb5c80a713_41.office check_5fbb5c80a713_41.task = .yes ∧
    e.recorded check_5fbb5c80a713_41.office check_5fbb5c80a713_41.task = .yes ∧ routeCheck check_5fbb5c80a713_41.route e = .yes :=
  completed_iff check_5fbb5c80a713_41 e
example : tests check_5fbb5c80a713_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五条（节选）　自治州人民政府有关部门和安宁河流域县（市）人民政府负责落实安宁河流域保护的决策部署，做好相关工作。
指定主体实际经办的核对
-/
def check_25d18bb74d44_5 : Rule :=
  ⟨"自治州人民政府有关部门和安宁河流域县（市）人民政府", "自治州人民政府有关部门和安宁河流域县（市）人民政府", "负责落实安宁河流域保护的决策部署，做好相关工作", .routine⟩
theorem rule_25d18bb74d44_5 (e : Evidence) :
    completed check_25d18bb74d44_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_25d18bb74d44_5.scope = .yes ∧
    e.identity check_25d18bb74d44_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25d18bb74d44_5.office check_25d18bb74d44_5.task = .yes ∧
    e.recorded check_25d18bb74d44_5.office check_25d18bb74d44_5.task = .yes ∧ routeCheck check_25d18bb74d44_5.route e = .yes :=
  completed_iff check_25d18bb74d44_5 e
example : tests check_25d18bb74d44_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十七条（节选）　鼓励农用薄膜生产者、销售者、回收网点、废旧农用薄膜回收再利用企业或者其他组织开展合作，采取多种方式，建立健全农用薄膜回收利用体系，推动废旧农用薄膜回收、处理和再利用。
指定主体实际经办的核对
-/
def check_25d18bb74d44_27 : Rule :=
  ⟨"鼓励农用薄膜生产者、销售者、回收网点、废旧农用薄膜回收再利用企业或者其他组织", "鼓励农用薄膜生产者、销售者、回收网点、废旧农用薄膜回收再利用企业或者其他组织", "开展合作，采取多种方式，建立健全农用薄膜回收利用体系，推动废旧农用薄膜回收、处理和再利用", .routine⟩
theorem rule_25d18bb74d44_27 (e : Evidence) :
    completed check_25d18bb74d44_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_25d18bb74d44_27.scope = .yes ∧
    e.identity check_25d18bb74d44_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25d18bb74d44_27.office check_25d18bb74d44_27.task = .yes ∧
    e.recorded check_25d18bb74d44_27.office check_25d18bb74d44_27.task = .yes ∧ routeCheck check_25d18bb74d44_27.route e = .yes :=
  completed_iff check_25d18bb74d44_27 e
example : tests check_25d18bb74d44_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十一条（节选）　鼓励新建矿山企业编制绿色矿山建设方案，按照绿色矿山建设标准建设。
指定主体实际经办的核对
-/
def check_25d18bb74d44_51 : Rule :=
  ⟨"鼓励新建矿山企业", "鼓励新建矿山企业", "编制绿色矿山建设方案，按照绿色矿山建设标准建设", .routine⟩
theorem rule_25d18bb74d44_51 (e : Evidence) :
    completed check_25d18bb74d44_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_25d18bb74d44_51.scope = .yes ∧
    e.identity check_25d18bb74d44_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25d18bb74d44_51.office check_25d18bb74d44_51.task = .yes ∧
    e.recorded check_25d18bb74d44_51.office check_25d18bb74d44_51.task = .yes ∧ routeCheck check_25d18bb74d44_51.route e = .yes :=
  completed_iff check_25d18bb74d44_51 e
example : tests check_25d18bb74d44_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十二条（节选）　自治州、县（市）志愿服务工作指导机构建立志愿服务工作协调机制，自治州、县（市）民政部门依法负责本行政区域内志愿服务行政管理工作。
指定主体实际经办的核对
-/
def check_73fb3fb68f61_22 : Rule :=
  ⟨"自治州、县（市）志愿服务工作指导机构", "自治州、县（市）志愿服务工作指导机构", "建立志愿服务工作协调机制，自治州、县（市）民政部门依法负责本行政区域内志愿服务行政管理工作", .routine⟩
theorem rule_73fb3fb68f61_22 (e : Evidence) :
    completed check_73fb3fb68f61_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_73fb3fb68f61_22.scope = .yes ∧
    e.identity check_73fb3fb68f61_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73fb3fb68f61_22.office check_73fb3fb68f61_22.task = .yes ∧
    e.recorded check_73fb3fb68f61_22.office check_73fb3fb68f61_22.task = .yes ∧ routeCheck check_73fb3fb68f61_22.route e = .yes :=
  completed_iff check_73fb3fb68f61_22 e
example : tests check_73fb3fb68f61_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第四条（节选）　市场监督管理部门负责电动自行车以及相关产品生产、销售、维修产品质量的监督管理，会同有关部门督促属地网络配送平台依法落实电动自行车质量安全监督管理要求和企业主体责任，完善配送管理制度工作。
指定主体实际经办的核对
-/
def check_023a6a3a325c_4 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "负责电动自行车以及相关产品生产、销售、维修产品质量的监督管理，会同有关部门督促属地网络配送平台依法落实电动自行车质量安全监督管理要求和企业主体责任，完善配送管理制度工作", .routine⟩
theorem rule_023a6a3a325c_4 (e : Evidence) :
    completed check_023a6a3a325c_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_023a6a3a325c_4.scope = .yes ∧
    e.identity check_023a6a3a325c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_023a6a3a325c_4.office check_023a6a3a325c_4.task = .yes ∧
    e.recorded check_023a6a3a325c_4.office check_023a6a3a325c_4.task = .yes ∧ routeCheck check_023a6a3a325c_4.route e = .yes :=
  completed_iff check_023a6a3a325c_4 e
example : tests check_023a6a3a325c_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
