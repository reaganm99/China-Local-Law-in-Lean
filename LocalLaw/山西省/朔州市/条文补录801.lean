import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四条（节选）　市、县（市、区）人民政府物业管理主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_038f39fadb8d_4 : Rule := ⟨.direct, "市、县（市、区）人民政府物业管理主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_038f39fadb8d_4 (x : Record) :
    assess check_038f39fadb8d_4 x = .missing ↔
      x.inScope check_038f39fadb8d_4.office check_038f39fadb8d_4.matter = .yes ∧
      allocation check_038f39fadb8d_4 x = .yes ∧ x.performed check_038f39fadb8d_4.office check_038f39fadb8d_4.matter = .no :=
  missing_iff _ _
example : tests check_038f39fadb8d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第四条（节选）　市、县（市、区）农业农村、规划和自然资源、住房和城乡建设等有关部门在各自职责范围内负责农村自建房建设有关活动的监督管理和服务工作。
职责分工事项
-/
def check_32cec86be6e9_4 : Rule := ⟨.allocated, "市、县（市、区）农业农村、规划和自然资源、住房和城乡建设等有关部门", "负责农村自建房建设有关活动的监督管理和服务工作"⟩
theorem rule_32cec86be6e9_4 (x : Record) :
    assess check_32cec86be6e9_4 x = .missing ↔
      x.inScope check_32cec86be6e9_4.office check_32cec86be6e9_4.matter = .yes ∧
      allocation check_32cec86be6e9_4 x = .yes ∧ x.performed check_32cec86be6e9_4.office check_32cec86be6e9_4.matter = .no :=
  missing_iff _ _
example : tests check_32cec86be6e9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十五条（节选）　常务委员会法制工作委员会负责立法项目库的日常管理工作。
直接负责事项
-/
def check_c616770fb9e7_15 : Rule := ⟨.direct, "常务委员会法制工作委员会", "立法项目库的日常管理工作"⟩
theorem rule_c616770fb9e7_15 (x : Record) :
    assess check_c616770fb9e7_15 x = .missing ↔
      x.inScope check_c616770fb9e7_15.office check_c616770fb9e7_15.matter = .yes ∧
      allocation check_c616770fb9e7_15 x = .yes ∧ x.performed check_c616770fb9e7_15.office check_c616770fb9e7_15.matter = .no :=
  missing_iff _ _
example : tests check_c616770fb9e7_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第五条（节选）　市、县（市、区）人民政府发展改革、教育、公安、财政、自然资源、交通、商务、市场监督管理等部门在各自职责范围内，做好城市垃圾管理的相关工作。
职责分工事项
-/
def check_266a91480f88_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府发展改革、教育、公安、财政、自然资源、交通、商务、市场监督管理等部门", "做好城市垃圾管理的相关工作"⟩
theorem rule_266a91480f88_5 (x : Record) :
    assess check_266a91480f88_5 x = .missing ↔
      x.inScope check_266a91480f88_5.office check_266a91480f88_5.matter = .yes ∧
      allocation check_266a91480f88_5 x = .yes ∧ x.performed check_266a91480f88_5.office check_266a91480f88_5.matter = .no :=
  missing_iff _ _
example : tests check_266a91480f88_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第五条（节选）　市、县（市、区）精神文明建设委员会负责统筹推进本行政区域内的文明行为促进工作。
直接负责事项
-/
def check_6584c37034c1_5 : Rule := ⟨.direct, "市、县（市、区）精神文明建设委员会", "统筹推进本行政区域内的文明行为促进工作"⟩
theorem rule_6584c37034c1_5 (x : Record) :
    assess check_6584c37034c1_5 x = .missing ↔
      x.inScope check_6584c37034c1_5.office check_6584c37034c1_5.matter = .yes ∧
      allocation check_6584c37034c1_5 x = .yes ∧ x.performed check_6584c37034c1_5.office check_6584c37034c1_5.matter = .no :=
  missing_iff _ _
example : tests check_6584c37034c1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第五条（节选）　市、县（市、区）人民政府水行政主管部门负责本行政区域内桑干河流域水资源以及相关生态修复与保护的统一管理和监督工作。
直接负责事项
-/
def check_adbd0f335c7d_5 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "本行政区域内桑干河流域水资源以及相关生态修复与保护的统一管理和监督工作"⟩
theorem rule_adbd0f335c7d_5 (x : Record) :
    assess check_adbd0f335c7d_5 x = .missing ↔
      x.inScope check_adbd0f335c7d_5.office check_adbd0f335c7d_5.matter = .yes ∧
      allocation check_adbd0f335c7d_5 x = .yes ∧ x.performed check_adbd0f335c7d_5.office check_adbd0f335c7d_5.matter = .no :=
  missing_iff _ _
example : tests check_adbd0f335c7d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第四条（节选）　发展和改革、公安、财政、规划和自然资源、生态环境、文化和旅游、应急管理、行政审批、消防救援等相关部门应当按照各自职责，做好森林资源保护发展相关工作。
职责分工事项
-/
def check_dc6d3b0dbf17_4 : Rule := ⟨.allocated, "发展和改革、公安、财政、规划和自然资源、生态环境、文化和旅游、应急管理、行政审批、消防救援等相关部门", "做好森林资源保护发展相关工作"⟩
theorem rule_dc6d3b0dbf17_4 (x : Record) :
    assess check_dc6d3b0dbf17_4 x = .missing ↔
      x.inScope check_dc6d3b0dbf17_4.office check_dc6d3b0dbf17_4.matter = .yes ∧
      allocation check_dc6d3b0dbf17_4 x = .yes ∧ x.performed check_dc6d3b0dbf17_4.office check_dc6d3b0dbf17_4.matter = .no :=
  missing_iff _ _
example : tests check_dc6d3b0dbf17_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第十八条（节选）　市、县（市、区）人民政府林业主管部门负责本行政区域内野生动植物及其栖息地或者生长环境的保护。
直接负责事项
-/
def check_dc6d3b0dbf17_18 : Rule := ⟨.direct, "市、县（市、区）人民政府林业主管部门", "本行政区域内野生动植物及其栖息地或者生长环境的保护"⟩
theorem rule_dc6d3b0dbf17_18 (x : Record) :
    assess check_dc6d3b0dbf17_18 x = .missing ↔
      x.inScope check_dc6d3b0dbf17_18.office check_dc6d3b0dbf17_18.matter = .yes ∧
      allocation check_dc6d3b0dbf17_18 x = .yes ∧ x.performed check_dc6d3b0dbf17_18.office check_dc6d3b0dbf17_18.matter = .no :=
  missing_iff _ _
example : tests check_dc6d3b0dbf17_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第五条（节选）　市、县（市、区）林业草原主管部门负责湿地公园的指导、监督和管理。
直接负责事项
-/
def check_e0fcf0415bfe_5 : Rule := ⟨.direct, "市、县（市、区）林业草原主管部门", "湿地公园的指导、监督和管理"⟩
theorem rule_e0fcf0415bfe_5 (x : Record) :
    assess check_e0fcf0415bfe_5 x = .missing ↔
      x.inScope check_e0fcf0415bfe_5.office check_e0fcf0415bfe_5.matter = .yes ∧
      allocation check_e0fcf0415bfe_5 x = .yes ∧ x.performed check_e0fcf0415bfe_5.office check_e0fcf0415bfe_5.matter = .no :=
  missing_iff _ _
example : tests check_e0fcf0415bfe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第五条（节选）　市、县（市、区）公安机关交通管理部门负责本行政区域内电动自行车的登记和安全通行管理工作。
直接负责事项
-/
def check_1ccf96265737_5 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "本行政区域内电动自行车的登记和安全通行管理工作"⟩
theorem rule_1ccf96265737_5 (x : Record) :
    assess check_1ccf96265737_5 x = .missing ↔
      x.inScope check_1ccf96265737_5.office check_1ccf96265737_5.matter = .yes ∧
      allocation check_1ccf96265737_5 x = .yes ∧ x.performed check_1ccf96265737_5.office check_1ccf96265737_5.matter = .no :=
  missing_iff _ _
example : tests check_1ccf96265737_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第十三条（节选）　市公安机关交通管理部门负责对电动自行车号牌、行驶证的式样进行监制。
直接负责事项
-/
def check_1ccf96265737_13 : Rule := ⟨.direct, "市公安机关交通管理部门", "对电动自行车号牌、行驶证的式样进行监制"⟩
theorem rule_1ccf96265737_13 (x : Record) :
    assess check_1ccf96265737_13 x = .missing ↔
      x.inScope check_1ccf96265737_13.office check_1ccf96265737_13.matter = .yes ∧
      allocation check_1ccf96265737_13 x = .yes ∧ x.performed check_1ccf96265737_13.office check_1ccf96265737_13.matter = .no :=
  missing_iff _ _
example : tests check_1ccf96265737_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第五条（节选）　市人民政府水行政主管部门负责神头泉域水资源保护的管理和监督。
直接负责事项
-/
def check_06ea2ab4fc2d_5 : Rule := ⟨.direct, "市人民政府水行政主管部门", "神头泉域水资源保护的管理和监督"⟩
theorem rule_06ea2ab4fc2d_5 (x : Record) :
    assess check_06ea2ab4fc2d_5 x = .missing ↔
      x.inScope check_06ea2ab4fc2d_5.office check_06ea2ab4fc2d_5.matter = .yes ∧
      allocation check_06ea2ab4fc2d_5 x = .yes ∧ x.performed check_06ea2ab4fc2d_5.office check_06ea2ab4fc2d_5.matter = .no :=
  missing_iff _ _
example : tests check_06ea2ab4fc2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十二条（节选）　水行政主管部门、生态环境行政主管部门应当在各自职责范围内对泉域范围进行巡查。
职责分工事项
-/
def check_06ea2ab4fc2d_22 : Rule := ⟨.allocated, "水行政主管部门、生态环境行政主管部门", "对泉域范围进行巡查"⟩
theorem rule_06ea2ab4fc2d_22 (x : Record) :
    assess check_06ea2ab4fc2d_22 x = .missing ↔
      x.inScope check_06ea2ab4fc2d_22.office check_06ea2ab4fc2d_22.matter = .yes ∧
      allocation check_06ea2ab4fc2d_22 x = .yes ∧ x.performed check_06ea2ab4fc2d_22.office check_06ea2ab4fc2d_22.matter = .no :=
  missing_iff _ _
example : tests check_06ea2ab4fc2d_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的长城及古堡保护工作。
直接负责事项
-/
def check_daef48505913_4 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内的长城及古堡保护工作"⟩
theorem rule_daef48505913_4 (x : Record) :
    assess check_daef48505913_4 x = .missing ↔
      x.inScope check_daef48505913_4.office check_daef48505913_4.matter = .yes ∧
      allocation check_daef48505913_4 x = .yes ∧ x.performed check_daef48505913_4.office check_daef48505913_4.matter = .no :=
  missing_iff _ _
example : tests check_daef48505913_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第七条（节选）　生态环境主管部门负责本行政区域内饮用水水源保护区水污染防治的统一监督管理。
直接负责事项
-/
def check_98f323d8612d_7 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内饮用水水源保护区水污染防治的统一监督管理"⟩
theorem rule_98f323d8612d_7 (x : Record) :
    assess check_98f323d8612d_7 x = .missing ↔
      x.inScope check_98f323d8612d_7.office check_98f323d8612d_7.matter = .yes ∧
      allocation check_98f323d8612d_7 x = .yes ∧ x.performed check_98f323d8612d_7.office check_98f323d8612d_7.matter = .no :=
  missing_iff _ _
example : tests check_98f323d8612d_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十六条（节选）　规划和自然资源主管部门负责饮用水水源地的保护规划实施工作。
直接负责事项
-/
def check_98f323d8612d_26 : Rule := ⟨.direct, "规划和自然资源主管部门", "饮用水水源地的保护规划实施工作"⟩
theorem rule_98f323d8612d_26 (x : Record) :
    assess check_98f323d8612d_26 x = .missing ↔
      x.inScope check_98f323d8612d_26.office check_98f323d8612d_26.matter = .yes ∧
      allocation check_98f323d8612d_26 x = .yes ∧ x.performed check_98f323d8612d_26.office check_98f323d8612d_26.matter = .no :=
  missing_iff _ _
example : tests check_98f323d8612d_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
