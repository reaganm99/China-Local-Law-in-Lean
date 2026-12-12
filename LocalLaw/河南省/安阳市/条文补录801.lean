import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第五条（节选）　市人民政府和林州市、龙安区人民政府发展改革、公安、财政、交通运输、文化和旅游、卫生健康等部门按照各自职责，共同做好南海泉域水资源保护工作。
职责分工事项
-/
def check_fb2c2dd231f7_5 : Rule := ⟨.allocated, "市人民政府和林州市、龙安区人民政府发展改革、公安、财政、交通运输、文化和旅游、卫生健康等部门", "共同做好南海泉域水资源保护工作"⟩
theorem rule_fb2c2dd231f7_5 (x : Record) :
    assess check_fb2c2dd231f7_5 x = .missing ↔
      x.inScope check_fb2c2dd231f7_5.office check_fb2c2dd231f7_5.matter = .yes ∧
      allocation check_fb2c2dd231f7_5 x = .yes ∧ x.performed check_fb2c2dd231f7_5.office check_fb2c2dd231f7_5.matter = .no :=
  missing_iff _ _
example : tests check_fb2c2dd231f7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第五条（节选）　生态环境主管部门负责卫河水生态环境监督管理工作。
直接负责事项
-/
def check_47cf90c40795_5 : Rule := ⟨.direct, "生态环境主管部门", "卫河水生态环境监督管理工作"⟩
theorem rule_47cf90c40795_5 (x : Record) :
    assess check_47cf90c40795_5 x = .missing ↔
      x.inScope check_47cf90c40795_5.office check_47cf90c40795_5.matter = .yes ∧
      allocation check_47cf90c40795_5 x = .yes ∧ x.performed check_47cf90c40795_5.office check_47cf90c40795_5.matter = .no :=
  missing_iff _ _
example : tests check_47cf90c40795_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第五条（节选）　市、县（市）、区城市市容和环境卫生主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_9c84fe52b9f0_5 : Rule := ⟨.direct, "市、县（市）、区城市市容和环境卫生主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_9c84fe52b9f0_5 (x : Record) :
    assess check_9c84fe52b9f0_5 x = .missing ↔
      x.inScope check_9c84fe52b9f0_5.office check_9c84fe52b9f0_5.matter = .yes ∧
      allocation check_9c84fe52b9f0_5 x = .yes ∧ x.performed check_9c84fe52b9f0_5.office check_9c84fe52b9f0_5.matter = .no :=
  missing_iff _ _
example : tests check_9c84fe52b9f0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第五条（节选）　市住房城乡建设部门负责全市城市更新工作的综合协调和监督指导。
直接负责事项
-/
def check_5c2b80da91fe_5 : Rule := ⟨.direct, "市住房城乡建设部门", "全市城市更新工作的综合协调和监督指导"⟩
theorem rule_5c2b80da91fe_5 (x : Record) :
    assess check_5c2b80da91fe_5 x = .missing ↔
      x.inScope check_5c2b80da91fe_5.office check_5c2b80da91fe_5.matter = .yes ∧
      allocation check_5c2b80da91fe_5 x = .yes ∧ x.performed check_5c2b80da91fe_5.office check_5c2b80da91fe_5.matter = .no :=
  missing_iff _ _
example : tests check_5c2b80da91fe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第十三条（节选）　县（市、区）城管执法部门负责本辖区内违法行为的查处。
直接负责事项
-/
def check_075d1a84ec31_13 : Rule := ⟨.direct, "县（市、区）城管执法部门", "本辖区内违法行为的查处"⟩
theorem rule_075d1a84ec31_13 (x : Record) :
    assess check_075d1a84ec31_13 x = .missing ↔
      x.inScope check_075d1a84ec31_13.office check_075d1a84ec31_13.matter = .yes ∧
      allocation check_075d1a84ec31_13 x = .yes ∧ x.performed check_075d1a84ec31_13.office check_075d1a84ec31_13.matter = .no :=
  missing_iff _ _
example : tests check_075d1a84ec31_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第十四条（节选）　市城管执法部门负责跨区域及市区范围内重大、复杂违法案件的查处。
直接负责事项
-/
def check_075d1a84ec31_14 : Rule := ⟨.direct, "市城管执法部门", "跨区域及市区范围内重大、复杂违法案件的查处"⟩
theorem rule_075d1a84ec31_14 (x : Record) :
    assess check_075d1a84ec31_14 x = .missing ↔
      x.inScope check_075d1a84ec31_14.office check_075d1a84ec31_14.matter = .yes ∧
      allocation check_075d1a84ec31_14 x = .yes ∧ x.performed check_075d1a84ec31_14.office check_075d1a84ec31_14.matter = .no :=
  missing_iff _ _
example : tests check_075d1a84ec31_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第五条（节选）　市园林绿化行政主管部门负责本市城市园林绿化工作。
直接负责事项
-/
def check_8fc54c951ed8_5 : Rule := ⟨.direct, "市园林绿化行政主管部门", "本市城市园林绿化工作"⟩
theorem rule_8fc54c951ed8_5 (x : Record) :
    assess check_8fc54c951ed8_5 x = .missing ↔
      x.inScope check_8fc54c951ed8_5.office check_8fc54c951ed8_5.matter = .yes ∧
      allocation check_8fc54c951ed8_5 x = .yes ∧ x.performed check_8fc54c951ed8_5.office check_8fc54c951ed8_5.matter = .no :=
  missing_iff _ _
example : tests check_8fc54c951ed8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第六条（节选）　市、县（市、区）政务服务管理部门负责统筹、协调、指导和监督本行政区域的政务服务工作。
直接负责事项
-/
def check_d835a1b409e5_6 : Rule := ⟨.direct, "市、县（市、区）政务服务管理部门", "统筹、协调、指导和监督本行政区域的政务服务工作"⟩
theorem rule_d835a1b409e5_6 (x : Record) :
    assess check_d835a1b409e5_6 x = .missing ↔
      x.inScope check_d835a1b409e5_6.office check_d835a1b409e5_6.matter = .yes ∧
      allocation check_d835a1b409e5_6 x = .yes ∧ x.performed check_d835a1b409e5_6.office check_d835a1b409e5_6.matter = .no :=
  missing_iff _ _
example : tests check_d835a1b409e5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第六条（节选）　市、县（市、区）人民政府有关部门按照各自职责做好文明行为促进相关工作。
职责分工事项
-/
def check_72fe52c6eb0c_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好文明行为促进相关工作"⟩
theorem rule_72fe52c6eb0c_6 (x : Record) :
    assess check_72fe52c6eb0c_6 x = .missing ↔
      x.inScope check_72fe52c6eb0c_6.office check_72fe52c6eb0c_6.matter = .yes ∧
      allocation check_72fe52c6eb0c_6 x = .yes ∧ x.performed check_72fe52c6eb0c_6.office check_72fe52c6eb0c_6.matter = .no :=
  missing_iff _ _
example : tests check_72fe52c6eb0c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第八条（节选）　红旗渠保护管理机构负责红旗渠保护管理的具体工作。
直接负责事项
-/
def check_b7491f1d1ecf_8 : Rule := ⟨.direct, "红旗渠保护管理机构", "红旗渠保护管理的具体工作"⟩
theorem rule_b7491f1d1ecf_8 (x : Record) :
    assess check_b7491f1d1ecf_8 x = .missing ↔
      x.inScope check_b7491f1d1ecf_8.office check_b7491f1d1ecf_8.matter = .yes ∧
      allocation check_b7491f1d1ecf_8 x = .yes ∧ x.performed check_b7491f1d1ecf_8.office check_b7491f1d1ecf_8.matter = .no :=
  missing_iff _ _
example : tests check_b7491f1d1ecf_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、水利、生态环境、城市管理、交通运输、文物、应急、气象等部门按照各自职责共同做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_91f45789c93e_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、水利、生态环境、城市管理、交通运输、文物、应急、气象等部门", "共同做好海绵城市建设管理相关工作"⟩
theorem rule_91f45789c93e_5 (x : Record) :
    assess check_91f45789c93e_5 x = .missing ↔
      x.inScope check_91f45789c93e_5.office check_91f45789c93e_5.matter = .yes ∧
      allocation check_91f45789c93e_5 x = .yes ∧ x.performed check_91f45789c93e_5.office check_91f45789c93e_5.matter = .no :=
  missing_iff _ _
example : tests check_91f45789c93e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十六条（节选）　住房城乡建设、水利、市场监管等部门应当按照各自职责，加强对海绵城市建设工程施工图设计、原材料、工艺、施工质量、工程验收等方面的监督管理。
职责分工事项
-/
def check_91f45789c93e_16 : Rule := ⟨.allocated, "住房城乡建设、水利、市场监管等部门", "加强对海绵城市建设工程施工图设计、原材料、工艺、施工质量、工程验收等方面的监督管理"⟩
theorem rule_91f45789c93e_16 (x : Record) :
    assess check_91f45789c93e_16 x = .missing ↔
      x.inScope check_91f45789c93e_16.office check_91f45789c93e_16.matter = .yes ∧
      allocation check_91f45789c93e_16 x = .yes ∧ x.performed check_91f45789c93e_16.office check_91f45789c93e_16.matter = .no :=
  missing_iff _ _
example : tests check_91f45789c93e_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第五条（节选）　市、县（市）、区人民政府住房城乡建设部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_d80167cab51c_5 : Rule := ⟨.direct, "市、县（市）、区人民政府住房城乡建设部门", "本行政区域内的燃气管理工作"⟩
theorem rule_d80167cab51c_5 (x : Record) :
    assess check_d80167cab51c_5 x = .missing ↔
      x.inScope check_d80167cab51c_5.office check_d80167cab51c_5.matter = .yes ∧
      allocation check_d80167cab51c_5 x = .yes ∧ x.performed check_d80167cab51c_5.office check_d80167cab51c_5.matter = .no :=
  missing_iff _ _
example : tests check_d80167cab51c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十二条（节选）　发展改革、卫生健康、商务等部门应当按照各自职责，负责储备重要物资和基本生活物资。
职责分工事项
-/
def check_04113739a785_22 : Rule := ⟨.allocated, "发展改革、卫生健康、商务等部门", "负责储备重要物资和基本生活物资"⟩
theorem rule_04113739a785_22 (x : Record) :
    assess check_04113739a785_22 x = .missing ↔
      x.inScope check_04113739a785_22.office check_04113739a785_22.matter = .yes ∧
      allocation check_04113739a785_22 x = .yes ∧ x.performed check_04113739a785_22.office check_04113739a785_22.matter = .no :=
  missing_iff _ _
example : tests check_04113739a785_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第六条（节选）　市场监督管理部门负责依法查处以餐厨垃圾为原料生产、经营食品的违法行为。
直接负责事项
-/
def check_e2ec6d5a174b_6 : Rule := ⟨.direct, "市场监督管理部门", "依法查处以餐厨垃圾为原料生产、经营食品的违法行为"⟩
theorem rule_e2ec6d5a174b_6 (x : Record) :
    assess check_e2ec6d5a174b_6 x = .missing ↔
      x.inScope check_e2ec6d5a174b_6.office check_e2ec6d5a174b_6.matter = .yes ∧
      allocation check_e2ec6d5a174b_6 x = .yes ∧ x.performed check_e2ec6d5a174b_6.office check_e2ec6d5a174b_6.matter = .no :=
  missing_iff _ _
example : tests check_e2ec6d5a174b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
