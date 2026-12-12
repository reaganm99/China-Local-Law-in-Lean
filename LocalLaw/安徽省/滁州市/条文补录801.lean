import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第七条（节选）　市、县人民政府文物行政部门负责对明中都城和明皇陵遗址保护工作实施监督管理。
直接负责事项
-/
def check_71b5291fa827_7 : Rule := ⟨.direct, "市、县人民政府文物行政部门", "对明中都城和明皇陵遗址保护工作实施监督管理"⟩
theorem rule_71b5291fa827_7 (x : Record) :
    assess check_71b5291fa827_7 x = .missing ↔
      x.inScope check_71b5291fa827_7.office check_71b5291fa827_7.matter = .yes ∧
      allocation check_71b5291fa827_7 x = .yes ∧ x.performed check_71b5291fa827_7.office check_71b5291fa827_7.matter = .no :=
  missing_iff _ _
example : tests check_71b5291fa827_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第五条（节选）　文化和旅游部门负责本行政区域内乡村旅游发展的统筹协调和旅游监督管理工作。
直接负责事项
-/
def check_6aea984817b4_5 : Rule := ⟨.direct, "文化和旅游部门", "本行政区域内乡村旅游发展的统筹协调和旅游监督管理工作"⟩
theorem rule_6aea984817b4_5 (x : Record) :
    assess check_6aea984817b4_5 x = .missing ↔
      x.inScope check_6aea984817b4_5.office check_6aea984817b4_5.matter = .yes ∧
      allocation check_6aea984817b4_5 x = .yes ∧ x.performed check_6aea984817b4_5.office check_6aea984817b4_5.matter = .no :=
  missing_iff _ _
example : tests check_6aea984817b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第六条（节选）　财政、司法行政、经济和信息化、民政等部门按照各自职责，做好相关监督管理工作。
职责分工事项
-/
def check_a25b383dc692_6 : Rule := ⟨.allocated, "财政、司法行政、经济和信息化、民政等部门", "做好相关监督管理工作"⟩
theorem rule_a25b383dc692_6 (x : Record) :
    assess check_a25b383dc692_6 x = .missing ↔
      x.inScope check_a25b383dc692_6.office check_a25b383dc692_6.matter = .yes ∧
      allocation check_a25b383dc692_6 x = .yes ∧ x.performed check_a25b383dc692_6.office check_a25b383dc692_6.matter = .no :=
  missing_iff _ _
example : tests check_a25b383dc692_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第五条（节选）　科技、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、市场监督管理等部门按照各自职责，做好促进光伏产业发展的相关工作。
职责分工事项
-/
def check_b70f48f99b83_5 : Rule := ⟨.allocated, "科技、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、市场监督管理等部门", "做好促进光伏产业发展的相关工作"⟩
theorem rule_b70f48f99b83_5 (x : Record) :
    assess check_b70f48f99b83_5 x = .missing ↔
      x.inScope check_b70f48f99b83_5.office check_b70f48f99b83_5.matter = .yes ∧
      allocation check_b70f48f99b83_5 x = .yes ∧ x.performed check_b70f48f99b83_5.office check_b70f48f99b83_5.matter = .no :=
  missing_iff _ _
example : tests check_b70f48f99b83_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第五条（节选）　卫生健康部门负责推进医养结合和老年人健康卫生工作。
直接负责事项
-/
def check_0b0baaf00115_5 : Rule := ⟨.direct, "卫生健康部门", "推进医养结合和老年人健康卫生工作"⟩
theorem rule_0b0baaf00115_5 (x : Record) :
    assess check_0b0baaf00115_5 x = .missing ↔
      x.inScope check_0b0baaf00115_5.office check_0b0baaf00115_5.matter = .yes ∧
      allocation check_0b0baaf00115_5 x = .yes ∧ x.performed check_0b0baaf00115_5.office check_0b0baaf00115_5.matter = .no :=
  missing_iff _ _
example : tests check_0b0baaf00115_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第五条（节选）　市城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_49cd2bc0ffd3_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_49cd2bc0ffd3_5 (x : Record) :
    assess check_49cd2bc0ffd3_5 x = .missing ↔
      x.inScope check_49cd2bc0ffd3_5.office check_49cd2bc0ffd3_5.matter = .yes ∧
      allocation check_49cd2bc0ffd3_5 x = .yes ∧ x.performed check_49cd2bc0ffd3_5.office check_49cd2bc0ffd3_5.matter = .no :=
  missing_iff _ _
example : tests check_49cd2bc0ffd3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第五条（节选）　市、县人民政府环境保护主管部门负责饮用水水源保护的统一监督管理。
直接负责事项
-/
def check_ce9b5e1b2b82_5 : Rule := ⟨.direct, "市、县人民政府环境保护主管部门", "饮用水水源保护的统一监督管理"⟩
theorem rule_ce9b5e1b2b82_5 (x : Record) :
    assess check_ce9b5e1b2b82_5 x = .missing ↔
      x.inScope check_ce9b5e1b2b82_5.office check_ce9b5e1b2b82_5.matter = .yes ∧
      allocation check_ce9b5e1b2b82_5 x = .yes ∧ x.performed check_ce9b5e1b2b82_5.office check_ce9b5e1b2b82_5.matter = .no :=
  missing_iff _ _
example : tests check_ce9b5e1b2b82_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第八条（节选）　城市管理部门负责城市建筑垃圾、生活垃圾以及工程渣土处置、违法建（构）筑物拆除、市政基础设施工程施工、园林绿化施工和绿化养护、城市道路清扫保洁、城市规划区内砂石等物料露天堆场、露天货运机动车停车场等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_ad7f44e6dc70_8 : Rule := ⟨.direct, "城市管理部门", "城市建筑垃圾、生活垃圾以及工程渣土处置、违法建（构）筑物拆除、市政基础设施工程施工、园林绿化施工和绿化养护、城市道路清扫保洁、城市规划区内砂石等物料露天堆场、露天货运机动车停车场等扬尘污染防治的监督管理工作"⟩
theorem rule_ad7f44e6dc70_8 (x : Record) :
    assess check_ad7f44e6dc70_8 x = .missing ↔
      x.inScope check_ad7f44e6dc70_8.office check_ad7f44e6dc70_8.matter = .yes ∧
      allocation check_ad7f44e6dc70_8 x = .yes ∧ x.performed check_ad7f44e6dc70_8.office check_ad7f44e6dc70_8.matter = .no :=
  missing_iff _ _
example : tests check_ad7f44e6dc70_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第四条（节选）　市、县级人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_1b32cbeff3d9_4 : Rule := ⟨.allocated, "市、县级人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_1b32cbeff3d9_4 (x : Record) :
    assess check_1b32cbeff3d9_4 x = .missing ↔
      x.inScope check_1b32cbeff3d9_4.office check_1b32cbeff3d9_4.matter = .yes ∧
      allocation check_1b32cbeff3d9_4 x = .yes ∧ x.performed check_1b32cbeff3d9_4.office check_1b32cbeff3d9_4.matter = .no :=
  missing_iff _ _
example : tests check_1b32cbeff3d9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第五条（节选）　市、县级精神文明建设工作机构负责本行政区域内文明行为促进工作的规划实施、指导协调、检查考核、评估通报。
直接负责事项
-/
def check_1b32cbeff3d9_5 : Rule := ⟨.direct, "市、县级精神文明建设工作机构", "本行政区域内文明行为促进工作的规划实施、指导协调、检查考核、评估通报"⟩
theorem rule_1b32cbeff3d9_5 (x : Record) :
    assess check_1b32cbeff3d9_5 x = .missing ↔
      x.inScope check_1b32cbeff3d9_5.office check_1b32cbeff3d9_5.matter = .yes ∧
      allocation check_1b32cbeff3d9_5 x = .yes ∧ x.performed check_1b32cbeff3d9_5.office check_1b32cbeff3d9_5.matter = .no :=
  missing_iff _ _
example : tests check_1b32cbeff3d9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文节选
第十二条（节选）　城管执法部门负责依法查处燃放烟花爆竹影响市容环境卫生的行为。
直接负责事项
-/
def check_6d8230d008d2_12 : Rule := ⟨.direct, "城管执法部门", "依法查处燃放烟花爆竹影响市容环境卫生的行为"⟩
theorem rule_6d8230d008d2_12 (x : Record) :
    assess check_6d8230d008d2_12 x = .missing ↔
      x.inScope check_6d8230d008d2_12.office check_6d8230d008d2_12.matter = .yes ∧
      allocation check_6d8230d008d2_12 x = .yes ∧ x.performed check_6d8230d008d2_12.office check_6d8230d008d2_12.matter = .no :=
  missing_iff _ _
example : tests check_6d8230d008d2_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第八条（节选）　市、区人民政府有关部门应当按照各自职责，共同做好风景名胜区的保护、管理和监督工作。
职责分工事项
-/
def check_a247c38206bb_8 : Rule := ⟨.allocated, "市、区人民政府有关部门", "共同做好风景名胜区的保护、管理和监督工作"⟩
theorem rule_a247c38206bb_8 (x : Record) :
    assess check_a247c38206bb_8 x = .missing ↔
      x.inScope check_a247c38206bb_8.office check_a247c38206bb_8.matter = .yes ∧
      allocation check_a247c38206bb_8 x = .yes ∧ x.performed check_a247c38206bb_8.office check_a247c38206bb_8.matter = .no :=
  missing_iff _ _
example : tests check_a247c38206bb_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第四条（节选）　市场监管部门负责查处以餐厨垃圾为原料生产、加工食品的违法行为。
直接负责事项
-/
def check_c34574dd3030_4 : Rule := ⟨.direct, "市场监管部门", "查处以餐厨垃圾为原料生产、加工食品的违法行为"⟩
theorem rule_c34574dd3030_4 (x : Record) :
    assess check_c34574dd3030_4 x = .missing ↔
      x.inScope check_c34574dd3030_4.office check_c34574dd3030_4.matter = .yes ∧
      allocation check_c34574dd3030_4 x = .yes ∧ x.performed check_c34574dd3030_4.office check_c34574dd3030_4.matter = .no :=
  missing_iff _ _
example : tests check_c34574dd3030_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第四条（节选）　市、县（市、区）人民政府农业农村主管部门负责本行政区域内高标准农田建设和保护的统筹指导、协调推进、监督管理等工作。
直接负责事项
-/
def check_3e5cfa2a25a7_4 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "本行政区域内高标准农田建设和保护的统筹指导、协调推进、监督管理等工作"⟩
theorem rule_3e5cfa2a25a7_4 (x : Record) :
    assess check_3e5cfa2a25a7_4 x = .missing ↔
      x.inScope check_3e5cfa2a25a7_4.office check_3e5cfa2a25a7_4.matter = .yes ∧
      allocation check_3e5cfa2a25a7_4 x = .yes ∧ x.performed check_3e5cfa2a25a7_4.office check_3e5cfa2a25a7_4.matter = .no :=
  missing_iff _ _
example : tests check_3e5cfa2a25a7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十四条（节选）　市、县（市、区）人民政府农业农村、财政、审计等部门应当按照各自职责，对高标准农田建设资金进行管理监督。
职责分工事项
-/
def check_3e5cfa2a25a7_14 : Rule := ⟨.allocated, "市、县（市、区）人民政府农业农村、财政、审计等部门", "对高标准农田建设资金进行管理监督"⟩
theorem rule_3e5cfa2a25a7_14 (x : Record) :
    assess check_3e5cfa2a25a7_14 x = .missing ↔
      x.inScope check_3e5cfa2a25a7_14.office check_3e5cfa2a25a7_14.matter = .yes ∧
      allocation check_3e5cfa2a25a7_14 x = .yes ∧ x.performed check_3e5cfa2a25a7_14.office check_3e5cfa2a25a7_14.matter = .no :=
  missing_iff _ _
example : tests check_3e5cfa2a25a7_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
