import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二条（节选）　本市行政区域内城乡规划的制定、实施、修改、监督检查以及规划区内的建设活动，应当遵守本条例。
遵守执行核对
-/
def check_57c46b0142f8_2 : Rule := ⟨"本市行政区域内城乡规划的制定、实施、修改、监督检查以及规划区内的建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_57c46b0142f8_2 (e : Evidence) :
    review check_57c46b0142f8_2 e = .unmet ↔ gap check_57c46b0142f8_2 e :=
  gap_iff check_57c46b0142f8_2 e
example : tests check_57c46b0142f8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第三十五条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施或者公益事业以及农村村民住宅建设的，建设单位（个人）应当按照《省实施办法》的有关规定，申请办理乡村建设规划许可证。
依规办理核对
-/
def check_57c46b0142f8_35 : Rule := ⟨"在乡、村庄规划区内进行乡镇企业、乡村公共设施或者公益事业以及农村村民住宅建设的，建设单位（个人）", none, .applyRule, "《省实施办法》的有关规定",
    "《省实施办法》的有关规定", [], some "申请办理乡村建设规划许可证"⟩
theorem rule_57c46b0142f8_35 (e : Evidence) :
    review check_57c46b0142f8_35 e = .unmet ↔ gap check_57c46b0142f8_35 e :=
  gap_iff check_57c46b0142f8_35 e
example : tests check_57c46b0142f8_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二条（节选）　在鞍山市行政区域内的城市规划区和建制镇内，一切单位和个人必须遵守本条例。
遵守执行核对
-/
def check_04c0d6be4552_2 : Rule := ⟨"在鞍山市行政区域内的城市规划区和建制镇内，一切单位和个人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_04c0d6be4552_2 (e : Evidence) :
    review check_04c0d6be4552_2 e = .unmet ↔ gap check_04c0d6be4552_2 e :=
  gap_iff check_04c0d6be4552_2 e
example : tests check_04c0d6be4552_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第三条（节选）　城市道路挖掘管理应当坚持科学规划、统筹建设、计划管理、分级负责、挖掘与修复并重和全程监管的原则。
原则适用核对
-/
def check_b94fc1686d07_3 : Rule := ⟨"城市道路挖掘管理", none, .principle, "科学规划、统筹建设、计划管理、分级负责、挖掘与修复并重和全程监管的原则",
    "科学规划、统筹建设、计划管理、分级负责、挖掘与修复并重和全程监管的原则", [], none⟩
theorem rule_b94fc1686d07_3 (e : Evidence) :
    review check_b94fc1686d07_3 e = .unmet ↔ gap check_b94fc1686d07_3 e :=
  gap_iff check_b94fc1686d07_3 e
example : tests check_b94fc1686d07_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十条（节选）　新区建设、旧区改造和新建、改建、扩建道路等建设工程项目，应当按照燃气发展规划配套建设燃气设施或者预留燃气配套设施建设用地。
依规办理核对
-/
def check_8474f0cee302_10 : Rule := ⟨"新区建设、旧区改造和新建、改建、扩建道路等建设工程项目，", none, .applyRule, "燃气发展规划",
    "燃气发展规划", [], some "配套建设燃气设施或者预留燃气配套设施建设用地"⟩
theorem rule_8474f0cee302_10 (e : Evidence) :
    review check_8474f0cee302_10 e = .unmet ↔ gap check_8474f0cee302_10 e :=
  gap_iff check_8474f0cee302_10 e
example : tests check_8474f0cee302_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第四条（节选）　工业遗产的保护应当遵循保护优先、合理利用、政府引导、社会参与的原则。
原则适用核对
-/
def check_217b2e9e0490_4 : Rule := ⟨"工业遗产的保护", none, .principle, "保护优先、合理利用、政府引导、社会参与的原则",
    "保护优先、合理利用、政府引导、社会参与的原则", [], none⟩
theorem rule_217b2e9e0490_4 (e : Evidence) :
    review check_217b2e9e0490_4 e = .unmet ↔ gap check_217b2e9e0490_4 e :=
  gap_iff check_217b2e9e0490_4 e
example : tests check_217b2e9e0490_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十一条（节选）　市、县（市）区人民政府应当根据本条例和相关法律法规，完善检查监督、教育指导、诚信激励、失信惩戒、联合执法等文明行为促进工作机制。
办理依据核对
-/
def check_b1296230f444_41 : Rule := ⟨"市、县（市）区人民政府", none, .basedOn, "本条例和相关法律法规",
    "本条例和相关法律法规", [], some "完善检查监督、教育指导、诚信激励、失信惩戒、联合执法等文明行为促进工作机制"⟩
theorem rule_b1296230f444_41 (e : Evidence) :
    review check_b1296230f444_41 e = .unmet ↔ gap check_b1296230f444_41 e :=
  gap_iff check_b1296230f444_41 e
example : tests check_b1296230f444_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第二条（节选）　在我市行政区域内从事自然资源开发、生产建设等与水土保持有关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_bb56fd22be1f_2 : Rule := ⟨"在我市行政区域内从事自然资源开发、生产建设等与水土保持有关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bb56fd22be1f_2 (e : Evidence) :
    review check_bb56fd22be1f_2 e = .unmet ↔ gap check_bb56fd22be1f_2 e :=
  gap_iff check_bb56fd22be1f_2 e
example : tests check_bb56fd22be1f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二条（节选）　在本市行政区域内从事矿产资源规划、勘查、开发利用和矿山地质环境保护与土地复垦及监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_4e0bb8463de4_2 : Rule := ⟨"在本市行政区域内从事矿产资源规划、勘查、开发利用和矿山地质环境保护与土地复垦及监督管理等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4e0bb8463de4_2 (e : Evidence) :
    review check_4e0bb8463de4_2 e = .unmet ↔ gap check_4e0bb8463de4_2 e :=
  gap_iff check_4e0bb8463de4_2 e
example : tests check_4e0bb8463de4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第四条（节选）　市人民政府有关部门和驻风景区相关单位应当按照各自职责协同做好相关工作。
依规办理核对
-/
def check_f9b6e26766b2_4 : Rule := ⟨"市人民政府有关部门和驻风景区相关单位", none, .applyRule, "各自职责",
    "各自职责", [], some "协同做好相关工作"⟩
theorem rule_f9b6e26766b2_4 (e : Evidence) :
    review check_f9b6e26766b2_4 e = .unmet ↔ gap check_f9b6e26766b2_4 e :=
  gap_iff check_f9b6e26766b2_4 e
example : tests check_f9b6e26766b2_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十七条（节选）　管委会应当按照有关宗教法律、法规，依法保护风景区内正常的宗教活动。
依规办理核对
-/
def check_f9b6e26766b2_17 : Rule := ⟨"管委会", none, .applyRule, "有关宗教法律、法规",
    "有关宗教法律、法规", [], some "依法保护风景区内正常的宗教活动"⟩
theorem rule_f9b6e26766b2_17 (e : Evidence) :
    review check_f9b6e26766b2_17 e = .unmet ↔ gap check_f9b6e26766b2_17 e :=
  gap_iff check_f9b6e26766b2_17 e
example : tests check_f9b6e26766b2_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
