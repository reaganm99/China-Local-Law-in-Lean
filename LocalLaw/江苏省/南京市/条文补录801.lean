import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第六条（节选）　市发展和改革、财政、城市管理、应急管理、消防救援等部门和机构按照各自职责，做好南京历史文化名城保护相关工作。
职责分工事项
-/
def check_9c6f3c48c5e0_6 : Rule := ⟨.allocated, "市发展和改革、财政、城市管理、应急管理、消防救援等部门和机构", "做好南京历史文化名城保护相关工作"⟩
theorem rule_9c6f3c48c5e0_6 (x : Record) :
    assess check_9c6f3c48c5e0_6 x = .missing ↔
      x.inScope check_9c6f3c48c5e0_6.office check_9c6f3c48c5e0_6.matter = .yes ∧
      allocation check_9c6f3c48c5e0_6 x = .yes ∧ x.performed check_9c6f3c48c5e0_6.office check_9c6f3c48c5e0_6.matter = .no :=
  missing_iff _ _
example : tests check_9c6f3c48c5e0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第二十七条（节选）　规划行政主管部门负责城墙保护范围和建设控制地带规划管理。
直接负责事项
-/
def check_36ace71d0dac_27 : Rule := ⟨.direct, "规划行政主管部门", "城墙保护范围和建设控制地带规划管理"⟩
theorem rule_36ace71d0dac_27 (x : Record) :
    assess check_36ace71d0dac_27 x = .missing ↔
      x.inScope check_36ace71d0dac_27.office check_36ace71d0dac_27.matter = .yes ∧
      allocation check_36ace71d0dac_27 x = .yes ∧ x.performed check_36ace71d0dac_27.office check_36ace71d0dac_27.matter = .no :=
  missing_iff _ _
example : tests check_36ace71d0dac_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第三条（节选）　市人民政府负责计划和预算的编制、执行。
直接负责事项
-/
def check_553514854e2c_3 : Rule := ⟨.direct, "市人民政府", "计划和预算的编制、执行"⟩
theorem rule_553514854e2c_3 (x : Record) :
    assess check_553514854e2c_3 x = .missing ↔
      x.inScope check_553514854e2c_3.office check_553514854e2c_3.matter = .yes ∧
      allocation check_553514854e2c_3 x = .yes ∧ x.performed check_553514854e2c_3.office check_553514854e2c_3.matter = .no :=
  missing_iff _ _
example : tests check_553514854e2c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第五条（节选）　江宁区、浦口区、六合区、溧水区、高淳区和江北新区管理机构供节水行政主管部门负责辖区内的供节水监督管理工作。
直接负责事项
-/
def check_489c86034bc0_5 : Rule := ⟨.direct, "江宁区、浦口区、六合区、溧水区、高淳区和江北新区管理机构供节水行政主管部门", "辖区内的供节水监督管理工作"⟩
theorem rule_489c86034bc0_5 (x : Record) :
    assess check_489c86034bc0_5 x = .missing ↔
      x.inScope check_489c86034bc0_5.office check_489c86034bc0_5.matter = .yes ∧
      allocation check_489c86034bc0_5 x = .yes ∧ x.performed check_489c86034bc0_5.office check_489c86034bc0_5.matter = .no :=
  missing_iff _ _
example : tests check_489c86034bc0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第五条（节选）　中医药主管部门负责本行政区域内中医药管理工作。
直接负责事项
-/
def check_afaf7c9fd468_5 : Rule := ⟨.direct, "中医药主管部门", "本行政区域内中医药管理工作"⟩
theorem rule_afaf7c9fd468_5 (x : Record) :
    assess check_afaf7c9fd468_5 x = .missing ↔
      x.inScope check_afaf7c9fd468_5.office check_afaf7c9fd468_5.matter = .yes ∧
      allocation check_afaf7c9fd468_5 x = .yes ∧ x.performed check_afaf7c9fd468_5.office check_afaf7c9fd468_5.matter = .no :=
  missing_iff _ _
example : tests check_afaf7c9fd468_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五条（节选）　市、区科学技术行政部门负责本地区技术转移的促进、管理和协调服务工作。
直接负责事项
-/
def check_69fd8b4c0f87_5 : Rule := ⟨.direct, "市、区科学技术行政部门", "本地区技术转移的促进、管理和协调服务工作"⟩
theorem rule_69fd8b4c0f87_5 (x : Record) :
    assess check_69fd8b4c0f87_5 x = .missing ↔
      x.inScope check_69fd8b4c0f87_5.office check_69fd8b4c0f87_5.matter = .yes ∧
      allocation check_69fd8b4c0f87_5 x = .yes ∧ x.performed check_69fd8b4c0f87_5.office check_69fd8b4c0f87_5.matter = .no :=
  missing_iff _ _
example : tests check_69fd8b4c0f87_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第三条（节选）　交通运输行政主管部门所属的运输管理机构负责公共客运的日常管理工作。
直接负责事项
-/
def check_ea838167428b_3 : Rule := ⟨.direct, "交通运输行政主管部门所属的运输管理机构", "公共客运的日常管理工作"⟩
theorem rule_ea838167428b_3 (x : Record) :
    assess check_ea838167428b_3 x = .missing ↔
      x.inScope check_ea838167428b_3.office check_ea838167428b_3.matter = .yes ∧
      allocation check_ea838167428b_3 x = .yes ∧ x.performed check_ea838167428b_3.office check_ea838167428b_3.matter = .no :=
  missing_iff _ _
example : tests check_ea838167428b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第二十二条（节选）　区、县交通运输行政主管部门负责起讫站和线路走向均在辖区内的公共汽车线路经营权证的授予；
直接负责事项
-/
def check_ea838167428b_22 : Rule := ⟨.direct, "区、县交通运输行政主管部门", "起讫站和线路走向均在辖区内的公共汽车线路经营权证的授予"⟩
theorem rule_ea838167428b_22 (x : Record) :
    assess check_ea838167428b_22 x = .missing ↔
      x.inScope check_ea838167428b_22.office check_ea838167428b_22.matter = .yes ∧
      allocation check_ea838167428b_22 x = .yes ∧ x.performed check_ea838167428b_22.office check_ea838167428b_22.matter = .no :=
  missing_iff _ _
example : tests check_ea838167428b_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第五十五条（节选）　住房和城乡建设行政主管部门负责对公共客运设施建设的监督管理。
直接负责事项
-/
def check_ea838167428b_55 : Rule := ⟨.direct, "住房和城乡建设行政主管部门", "对公共客运设施建设的监督管理"⟩
theorem rule_ea838167428b_55 (x : Record) :
    assess check_ea838167428b_55 x = .missing ↔
      x.inScope check_ea838167428b_55.office check_ea838167428b_55.matter = .yes ∧
      allocation check_ea838167428b_55 x = .yes ∧ x.performed check_ea838167428b_55.office check_ea838167428b_55.matter = .no :=
  missing_iff _ _
example : tests check_ea838167428b_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五条（节选）　民政行政主管部门负责养老服务工作的统筹组织、督促指导和监督管理。
直接负责事项
-/
def check_bec7f38206cb_5 : Rule := ⟨.direct, "民政行政主管部门", "养老服务工作的统筹组织、督促指导和监督管理"⟩
theorem rule_bec7f38206cb_5 (x : Record) :
    assess check_bec7f38206cb_5 x = .missing ↔
      x.inScope check_bec7f38206cb_5.office check_bec7f38206cb_5.matter = .yes ∧
      allocation check_bec7f38206cb_5 x = .yes ∧ x.performed check_bec7f38206cb_5.office check_bec7f38206cb_5.matter = .no :=
  missing_iff _ _
example : tests check_bec7f38206cb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第六条（节选）　市交通主管部门负责统筹协调、指导和监督本市农村公路的规划、建设、养护和管理工作。
直接负责事项
-/
def check_a7603b28a18e_6 : Rule := ⟨.direct, "市交通主管部门", "统筹协调、指导和监督本市农村公路的规划、建设、养护和管理工作"⟩
theorem rule_a7603b28a18e_6 (x : Record) :
    assess check_a7603b28a18e_6 x = .missing ↔
      x.inScope check_a7603b28a18e_6.office check_a7603b28a18e_6.matter = .yes ∧
      allocation check_a7603b28a18e_6 x = .yes ∧ x.performed check_a7603b28a18e_6.office check_a7603b28a18e_6.matter = .no :=
  missing_iff _ _
example : tests check_a7603b28a18e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十三条（节选）　县（区）公路管理机构负责辖区内农村公路的路政管理。
直接负责事项
-/
def check_a7603b28a18e_23 : Rule := ⟨.direct, "县（区）公路管理机构", "辖区内农村公路的路政管理"⟩
theorem rule_a7603b28a18e_23 (x : Record) :
    assess check_a7603b28a18e_23 x = .missing ↔
      x.inScope check_a7603b28a18e_23.office check_a7603b28a18e_23.matter = .yes ∧
      allocation check_a7603b28a18e_23 x = .yes ∧ x.performed check_a7603b28a18e_23.office check_a7603b28a18e_23.matter = .no :=
  missing_iff _ _
example : tests check_a7603b28a18e_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第五条（节选）　发展和改革、城乡建设、公安、财政、规划和自然资源、生态环境、农业农村等相关部门按照各自职责，做好农田水利相关工作。
职责分工事项
-/
def check_48671c1c494c_5 : Rule := ⟨.allocated, "发展和改革、城乡建设、公安、财政、规划和自然资源、生态环境、农业农村等相关部门", "做好农田水利相关工作"⟩
theorem rule_48671c1c494c_5 (x : Record) :
    assess check_48671c1c494c_5 x = .missing ↔
      x.inScope check_48671c1c494c_5.office check_48671c1c494c_5.matter = .yes ∧
      allocation check_48671c1c494c_5 x = .yes ∧ x.performed check_48671c1c494c_5.office check_48671c1c494c_5.matter = .no :=
  missing_iff _ _
example : tests check_48671c1c494c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第六条（节选）　规划和自然资源主管部门负责南朝陵墓石刻保护范围和建设控制地带的规划资源管理工作。
直接负责事项
-/
def check_d871679cdd1c_6 : Rule := ⟨.direct, "规划和自然资源主管部门", "南朝陵墓石刻保护范围和建设控制地带的规划资源管理工作"⟩
theorem rule_d871679cdd1c_6 (x : Record) :
    assess check_d871679cdd1c_6 x = .missing ↔
      x.inScope check_d871679cdd1c_6.office check_d871679cdd1c_6.matter = .yes ∧
      allocation check_d871679cdd1c_6 x = .yes ∧ x.performed check_d871679cdd1c_6.office check_d871679cdd1c_6.matter = .no :=
  missing_iff _ _
example : tests check_d871679cdd1c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第五条（节选）　市场监管行政主管部门负责市场食品安全、交易行为等的监督管理。
直接负责事项
-/
def check_6b0c94a089c5_5 : Rule := ⟨.direct, "市场监管行政主管部门", "市场食品安全、交易行为等的监督管理"⟩
theorem rule_6b0c94a089c5_5 (x : Record) :
    assess check_6b0c94a089c5_5 x = .missing ↔
      x.inScope check_6b0c94a089c5_5.office check_6b0c94a089c5_5.matter = .yes ∧
      allocation check_6b0c94a089c5_5 x = .yes ∧ x.performed check_6b0c94a089c5_5.office check_6b0c94a089c5_5.matter = .no :=
  missing_iff _ _
example : tests check_6b0c94a089c5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十五条（节选）　商务行政主管部门负责废弃电器电子产品回收的监督管理。
直接负责事项
-/
def check_121b064c85d5_35 : Rule := ⟨.direct, "商务行政主管部门", "废弃电器电子产品回收的监督管理"⟩
theorem rule_121b064c85d5_35 (x : Record) :
    assess check_121b064c85d5_35 x = .missing ↔
      x.inScope check_121b064c85d5_35.office check_121b064c85d5_35.matter = .yes ∧
      allocation check_121b064c85d5_35 x = .yes ∧ x.performed check_121b064c85d5_35.office check_121b064c85d5_35.matter = .no :=
  missing_iff _ _
example : tests check_121b064c85d5_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第四十条（节选）　绿化园林行政主管部门负责园林绿化养护过程中产生的园林绿化废弃物污染环境防治的监督管理。
直接负责事项
-/
def check_121b064c85d5_40 : Rule := ⟨.direct, "绿化园林行政主管部门", "园林绿化养护过程中产生的园林绿化废弃物污染环境防治的监督管理"⟩
theorem rule_121b064c85d5_40 (x : Record) :
    assess check_121b064c85d5_40 x = .missing ↔
      x.inScope check_121b064c85d5_40.office check_121b064c85d5_40.matter = .yes ∧
      allocation check_121b064c85d5_40 x = .yes ∧ x.performed check_121b064c85d5_40.office check_121b064c85d5_40.matter = .no :=
  missing_iff _ _
example : tests check_121b064c85d5_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第六条（节选）　发展和改革、生态环境、城乡建设、住房保障和房产、交通运输、水务、城市管理、绿化园林、农业农村、文化和旅游、人民防空等行政主管部门应当按照各自职责，共同做好国土空间规划管理有关工作。
职责分工事项
-/
def check_569a40208a01_6 : Rule := ⟨.allocated, "发展和改革、生态环境、城乡建设、住房保障和房产、交通运输、水务、城市管理、绿化园林、农业农村、文化和旅游、人民防空等行政主管部门", "共同做好国土空间规划管理有关工作"⟩
theorem rule_569a40208a01_6 (x : Record) :
    assess check_569a40208a01_6 x = .missing ↔
      x.inScope check_569a40208a01_6.office check_569a40208a01_6.matter = .yes ∧
      allocation check_569a40208a01_6 x = .yes ∧ x.performed check_569a40208a01_6.office check_569a40208a01_6.matter = .no :=
  missing_iff _ _
example : tests check_569a40208a01_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第五条（节选）　财政、劳动和社会保障、统计、物价、审计等部门在各自职责范围内负责最低生活保障的有关工作。
职责分工事项
-/
def check_70a9780dd790_5 : Rule := ⟨.allocated, "财政、劳动和社会保障、统计、物价、审计等部门", "负责最低生活保障的有关工作"⟩
theorem rule_70a9780dd790_5 (x : Record) :
    assess check_70a9780dd790_5 x = .missing ↔
      x.inScope check_70a9780dd790_5.office check_70a9780dd790_5.matter = .yes ∧
      allocation check_70a9780dd790_5 x = .yes ∧ x.performed check_70a9780dd790_5.office check_70a9780dd790_5.matter = .no :=
  missing_iff _ _
example : tests check_70a9780dd790_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三条（节选）　规划、住房和城乡建设、国土资源、城市管理、林业、交通运输等行政主管部门应当按照各自职责，协同做好城市绿化工作。
职责分工事项
-/
def check_6b6011b9f5ed_3 : Rule := ⟨.allocated, "规划、住房和城乡建设、国土资源、城市管理、林业、交通运输等行政主管部门", "协同做好城市绿化工作"⟩
theorem rule_6b6011b9f5ed_3 (x : Record) :
    assess check_6b6011b9f5ed_3 x = .missing ↔
      x.inScope check_6b6011b9f5ed_3.office check_6b6011b9f5ed_3.matter = .yes ∧
      allocation check_6b6011b9f5ed_3 x = .yes ∧ x.performed check_6b6011b9f5ed_3.office check_6b6011b9f5ed_3.matter = .no :=
  missing_iff _ _
example : tests check_6b6011b9f5ed_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第三条（节选）　建设、规划、公安、工商行政、园林、土地、市容等部门应当在各自的职责范围内，协同主管部门做好城市道路设施的管理工作。
职责分工事项
-/
def check_bb4c8abab332_3 : Rule := ⟨.allocated, "建设、规划、公安、工商行政、园林、土地、市容等部门", "协同主管部门做好城市道路设施的管理工作"⟩
theorem rule_bb4c8abab332_3 (x : Record) :
    assess check_bb4c8abab332_3 x = .missing ↔
      x.inScope check_bb4c8abab332_3.office check_bb4c8abab332_3.matter = .yes ∧
      allocation check_bb4c8abab332_3 x = .yes ∧ x.performed check_bb4c8abab332_3.office check_bb4c8abab332_3.matter = .no :=
  missing_iff _ _
example : tests check_bb4c8abab332_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第五条（节选）　发展和改革、工业和信息化、规划和自然资源、城乡建设、城市管理、交通运输、市场监管、公安、农业农村、水务、绿化园林、气象等部门在各自职责范围内负责大气污染防治的监督管理工作。
职责分工事项
-/
def check_7be9f2a3a457_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、规划和自然资源、城乡建设、城市管理、交通运输、市场监管、公安、农业农村、水务、绿化园林、气象等部门", "负责大气污染防治的监督管理工作"⟩
theorem rule_7be9f2a3a457_5 (x : Record) :
    assess check_7be9f2a3a457_5 x = .missing ↔
      x.inScope check_7be9f2a3a457_5.office check_7be9f2a3a457_5.matter = .yes ∧
      allocation check_7be9f2a3a457_5 x = .yes ∧ x.performed check_7be9f2a3a457_5.office check_7be9f2a3a457_5.matter = .no :=
  missing_iff _ _
example : tests check_7be9f2a3a457_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第六条（节选）　发展和改革、财政、城乡建设、水务、税务等行政主管部门应当按照各自职责，共同做好风景名胜区保护和管理的相关工作。
职责分工事项
-/
def check_76c6519fcf02_6 : Rule := ⟨.allocated, "发展和改革、财政、城乡建设、水务、税务等行政主管部门", "共同做好风景名胜区保护和管理的相关工作"⟩
theorem rule_76c6519fcf02_6 (x : Record) :
    assess check_76c6519fcf02_6 x = .missing ↔
      x.inScope check_76c6519fcf02_6.office check_76c6519fcf02_6.matter = .yes ∧
      allocation check_76c6519fcf02_6 x = .yes ∧ x.performed check_76c6519fcf02_6.office check_76c6519fcf02_6.matter = .no :=
  missing_iff _ _
example : tests check_76c6519fcf02_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三条（节选）　发展和改革、教育、公安、民政、司法行政、人力资源和社会保障、农业农村、卫生健康等部门应当在各自职责范围内做好妇女权益保障工作。
职责分工事项
-/
def check_b4f23f7b5c93_3 : Rule := ⟨.allocated, "发展和改革、教育、公安、民政、司法行政、人力资源和社会保障、农业农村、卫生健康等部门", "做好妇女权益保障工作"⟩
theorem rule_b4f23f7b5c93_3 (x : Record) :
    assess check_b4f23f7b5c93_3 x = .missing ↔
      x.inScope check_b4f23f7b5c93_3.office check_b4f23f7b5c93_3.matter = .yes ∧
      allocation check_b4f23f7b5c93_3 x = .yes ∧ x.performed check_b4f23f7b5c93_3.office check_b4f23f7b5c93_3.matter = .no :=
  missing_iff _ _
example : tests check_b4f23f7b5c93_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第七条（节选）　区房屋安全行政主管部门负责辖区内房屋使用安全工作的指导和监督管理。
直接负责事项
-/
def check_6d2f56e34b06_7 : Rule := ⟨.direct, "区房屋安全行政主管部门", "辖区内房屋使用安全工作的指导和监督管理"⟩
theorem rule_6d2f56e34b06_7 (x : Record) :
    assess check_6d2f56e34b06_7 x = .missing ↔
      x.inScope check_6d2f56e34b06_7.office check_6d2f56e34b06_7.matter = .yes ∧
      allocation check_6d2f56e34b06_7 x = .yes ∧ x.performed check_6d2f56e34b06_7.office check_6d2f56e34b06_7.matter = .no :=
  missing_iff _ _
example : tests check_6d2f56e34b06_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第五条（节选）　发展和改革、城乡建设、财政、国土资源、环境保护、规划、城市管理、房产、交通运输等行政主管部门按照各自职责，做好排水管理相关工作。
职责分工事项
-/
def check_6c0d80ebec7c_5 : Rule := ⟨.allocated, "发展和改革、城乡建设、财政、国土资源、环境保护、规划、城市管理、房产、交通运输等行政主管部门", "做好排水管理相关工作"⟩
theorem rule_6c0d80ebec7c_5 (x : Record) :
    assess check_6c0d80ebec7c_5 x = .missing ↔
      x.inScope check_6c0d80ebec7c_5.office check_6c0d80ebec7c_5.matter = .yes ∧
      allocation check_6c0d80ebec7c_5 x = .yes ∧ x.performed check_6c0d80ebec7c_5.office check_6c0d80ebec7c_5.matter = .no :=
  missing_iff _ _
example : tests check_6c0d80ebec7c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第三条（节选）　区、县旅游管理部门负责辖区内旅游市场的监督管理。
直接负责事项
-/
def check_8467310cf4b0_3 : Rule := ⟨.direct, "区、县旅游管理部门", "辖区内旅游市场的监督管理"⟩
theorem rule_8467310cf4b0_3 (x : Record) :
    assess check_8467310cf4b0_3 x = .missing ↔
      x.inScope check_8467310cf4b0_3.office check_8467310cf4b0_3.matter = .yes ∧
      allocation check_8467310cf4b0_3 x = .yes ∧ x.performed check_8467310cf4b0_3.office check_8467310cf4b0_3.matter = .no :=
  missing_iff _ _
example : tests check_8467310cf4b0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第五条（节选）　市、区旅游行政主管部门负责本行政区域内旅游业的指导协调、公共服务、宣传推广和监督管理工作。
直接负责事项
-/
def check_f4392cc579cb_5 : Rule := ⟨.direct, "市、区旅游行政主管部门", "本行政区域内旅游业的指导协调、公共服务、宣传推广和监督管理工作"⟩
theorem rule_f4392cc579cb_5 (x : Record) :
    assess check_f4392cc579cb_5 x = .missing ↔
      x.inScope check_f4392cc579cb_5.office check_f4392cc579cb_5.matter = .yes ∧
      allocation check_f4392cc579cb_5 x = .yes ∧ x.performed check_f4392cc579cb_5.office check_f4392cc579cb_5.matter = .no :=
  missing_iff _ _
example : tests check_f4392cc579cb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三条（节选）　区城乡建设行政主管部门负责本辖区内民用建筑节能的监督管理工作。
直接负责事项
-/
def check_4ac63fd6c002_3 : Rule := ⟨.direct, "区城乡建设行政主管部门", "本辖区内民用建筑节能的监督管理工作"⟩
theorem rule_4ac63fd6c002_3 (x : Record) :
    assess check_4ac63fd6c002_3 x = .missing ↔
      x.inScope check_4ac63fd6c002_3.office check_4ac63fd6c002_3.matter = .yes ∧
      allocation check_4ac63fd6c002_3 x = .yes ∧ x.performed check_4ac63fd6c002_3.office check_4ac63fd6c002_3.matter = .no :=
  missing_iff _ _
example : tests check_4ac63fd6c002_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第五条（节选）　水行政主管部门负责本行政区域内水库的建设维护、安全运行、开发利用和水资源保护等监督管理工作。
直接负责事项
-/
def check_92795730f937_5 : Rule := ⟨.direct, "水行政主管部门", "本行政区域内水库的建设维护、安全运行、开发利用和水资源保护等监督管理工作"⟩
theorem rule_92795730f937_5 (x : Record) :
    assess check_92795730f937_5 x = .missing ↔
      x.inScope check_92795730f937_5.office check_92795730f937_5.matter = .yes ∧
      allocation check_92795730f937_5 x = .yes ∧ x.performed check_92795730f937_5.office check_92795730f937_5.matter = .no :=
  missing_iff _ _
example : tests check_92795730f937_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第五条（节选）　生态环境主管部门负责辖区内水环境保护工作的统一监督管理。
直接负责事项
-/
def check_ef787242ea2c_5 : Rule := ⟨.direct, "生态环境主管部门", "辖区内水环境保护工作的统一监督管理"⟩
theorem rule_ef787242ea2c_5 (x : Record) :
    assess check_ef787242ea2c_5 x = .missing ↔
      x.inScope check_ef787242ea2c_5.office check_ef787242ea2c_5.matter = .yes ∧
      allocation check_ef787242ea2c_5 x = .yes ∧ x.performed check_ef787242ea2c_5.office check_ef787242ea2c_5.matter = .no :=
  missing_iff _ _
example : tests check_ef787242ea2c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第七条（节选）　公安机关负责流动人口的居住登记、居住变更登记和居住证管理以及流动人口协管员队伍建设。
直接负责事项
-/
def check_7554387f4172_7 : Rule := ⟨.direct, "公安机关", "流动人口的居住登记、居住变更登记和居住证管理以及流动人口协管员队伍建设"⟩
theorem rule_7554387f4172_7 (x : Record) :
    assess check_7554387f4172_7 x = .missing ↔
      x.inScope check_7554387f4172_7.office check_7554387f4172_7.matter = .yes ∧
      allocation check_7554387f4172_7 x = .yes ∧ x.performed check_7554387f4172_7.office check_7554387f4172_7.matter = .no :=
  missing_iff _ _
example : tests check_7554387f4172_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第三十条（节选）　生态环境行政主管部门负责涉渔工程环境影响评价报告的审批和渔业水体污染的监控。
直接负责事项
-/
def check_1e05d82c6c55_30 : Rule := ⟨.direct, "生态环境行政主管部门", "涉渔工程环境影响评价报告的审批和渔业水体污染的监控"⟩
theorem rule_1e05d82c6c55_30 (x : Record) :
    assess check_1e05d82c6c55_30 x = .missing ↔
      x.inScope check_1e05d82c6c55_30.office check_1e05d82c6c55_30.matter = .yes ∧
      allocation check_1e05d82c6c55_30 x = .yes ∧ x.performed check_1e05d82c6c55_30.office check_1e05d82c6c55_30.matter = .no :=
  missing_iff _ _
example : tests check_1e05d82c6c55_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第五条（节选）　规划和自然资源主管部门负责本区域内湿地资源确权登记等工作。
直接负责事项
-/
def check_917950f65257_5 : Rule := ⟨.direct, "规划和自然资源主管部门", "本区域内湿地资源确权登记等工作"⟩
theorem rule_917950f65257_5 (x : Record) :
    assess check_917950f65257_5 x = .missing ↔
      x.inScope check_917950f65257_5.office check_917950f65257_5.matter = .yes ∧
      allocation check_917950f65257_5 x = .yes ∧ x.performed check_917950f65257_5.office check_917950f65257_5.matter = .no :=
  missing_iff _ _
example : tests check_917950f65257_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第四十条（节选）　区城乡建设行政主管部门负责本辖区内燃气管理工作。
直接负责事项
-/
def check_13a148e8e314_40 : Rule := ⟨.direct, "区城乡建设行政主管部门", "本辖区内燃气管理工作"⟩
theorem rule_13a148e8e314_40 (x : Record) :
    assess check_13a148e8e314_40 x = .missing ↔
      x.inScope check_13a148e8e314_40.office check_13a148e8e314_40.matter = .yes ∧
      allocation check_13a148e8e314_40 x = .yes ∧ x.performed check_13a148e8e314_40.office check_13a148e8e314_40.matter = .no :=
  missing_iff _ _
example : tests check_13a148e8e314_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第四十二条（节选）　物业管理行政主管部门负责指导、督促物业服务人落实其在燃气管理方面的职责。
直接负责事项
-/
def check_13a148e8e314_42 : Rule := ⟨.direct, "物业管理行政主管部门", "指导、督促物业服务人落实其在燃气管理方面的职责"⟩
theorem rule_13a148e8e314_42 (x : Record) :
    assess check_13a148e8e314_42 x = .missing ↔
      x.inScope check_13a148e8e314_42.office check_13a148e8e314_42.matter = .yes ∧
      allocation check_13a148e8e314_42 x = .yes ∧ x.performed check_13a148e8e314_42.office check_13a148e8e314_42.matter = .no :=
  missing_iff _ _
example : tests check_13a148e8e314_42 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第十条（节选）　城市管理行政主管部门负责支持户外献血公益广告设置；
直接负责事项
-/
def check_64ce80d6b047_10 : Rule := ⟨.direct, "城市管理行政主管部门", "支持户外献血公益广告设置"⟩
theorem rule_64ce80d6b047_10 (x : Record) :
    assess check_64ce80d6b047_10 x = .missing ↔
      x.inScope check_64ce80d6b047_10.office check_64ce80d6b047_10.matter = .yes ∧
      allocation check_64ce80d6b047_10 x = .yes ∧ x.performed check_64ce80d6b047_10.office check_64ce80d6b047_10.matter = .no :=
  missing_iff _ _
example : tests check_64ce80d6b047_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第五条（节选）　市、区有关行政主管部门应当按照各自职责，协同做好景区的保护和管理工作。
职责分工事项
-/
def check_9cf3b30dee67_5 : Rule := ⟨.allocated, "市、区有关行政主管部门", "协同做好景区的保护和管理工作"⟩
theorem rule_9cf3b30dee67_5 (x : Record) :
    assess check_9cf3b30dee67_5 x = .missing ↔
      x.inScope check_9cf3b30dee67_5.office check_9cf3b30dee67_5.matter = .yes ∧
      allocation check_9cf3b30dee67_5 x = .yes ∧ x.performed check_9cf3b30dee67_5.office check_9cf3b30dee67_5.matter = .no :=
  missing_iff _ _
example : tests check_9cf3b30dee67_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第六条（节选）　城乡建设行政主管部门负责政府投资生活垃圾转运和集中处置设施建设项目的统筹协调、竣工验收备案和移交工作。
直接负责事项
-/
def check_ed9d801dc2e4_6 : Rule := ⟨.direct, "城乡建设行政主管部门", "政府投资生活垃圾转运和集中处置设施建设项目的统筹协调、竣工验收备案和移交工作"⟩
theorem rule_ed9d801dc2e4_6 (x : Record) :
    assess check_ed9d801dc2e4_6 x = .missing ↔
      x.inScope check_ed9d801dc2e4_6.office check_ed9d801dc2e4_6.matter = .yes ∧
      allocation check_ed9d801dc2e4_6 x = .yes ∧ x.performed check_ed9d801dc2e4_6.office check_ed9d801dc2e4_6.matter = .no :=
  missing_iff _ _
example : tests check_ed9d801dc2e4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五条（节选）　市场监管行政主管部门负责电梯安全的监督管理。
直接负责事项
-/
def check_f55a0c3ff2b0_5 : Rule := ⟨.direct, "市场监管行政主管部门", "电梯安全的监督管理"⟩
theorem rule_f55a0c3ff2b0_5 (x : Record) :
    assess check_f55a0c3ff2b0_5 x = .missing ↔
      x.inScope check_f55a0c3ff2b0_5.office check_f55a0c3ff2b0_5.matter = .yes ∧
      allocation check_f55a0c3ff2b0_5 x = .yes ∧ x.performed check_f55a0c3ff2b0_5.office check_f55a0c3ff2b0_5.matter = .no :=
  missing_iff _ _
example : tests check_f55a0c3ff2b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第四十四条（节选）　教育行政主管部门负责组织对幼儿和学生的电梯安全教育。
直接负责事项
-/
def check_f55a0c3ff2b0_44 : Rule := ⟨.direct, "教育行政主管部门", "组织对幼儿和学生的电梯安全教育"⟩
theorem rule_f55a0c3ff2b0_44 (x : Record) :
    assess check_f55a0c3ff2b0_44 x = .missing ↔
      x.inScope check_f55a0c3ff2b0_44.office check_f55a0c3ff2b0_44.matter = .yes ∧
      allocation check_f55a0c3ff2b0_44 x = .yes ∧ x.performed check_f55a0c3ff2b0_44.office check_f55a0c3ff2b0_44.matter = .no :=
  missing_iff _ _
example : tests check_f55a0c3ff2b0_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六条（节选）　社会信用行政主管部门负责社会信用体系综合协调和监督管理工作。
直接负责事项
-/
def check_515e0fb155dc_6 : Rule := ⟨.direct, "社会信用行政主管部门", "社会信用体系综合协调和监督管理工作"⟩
theorem rule_515e0fb155dc_6 (x : Record) :
    assess check_515e0fb155dc_6 x = .missing ↔
      x.inScope check_515e0fb155dc_6.office check_515e0fb155dc_6.matter = .yes ∧
      allocation check_515e0fb155dc_6 x = .yes ∧ x.performed check_515e0fb155dc_6.office check_515e0fb155dc_6.matter = .no :=
  missing_iff _ _
example : tests check_515e0fb155dc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六条（节选）　各级人民政府、江北新区管理机构负责辖区内社会治理工作。
直接负责事项
-/
def check_5567adcc145b_6 : Rule := ⟨.direct, "各级人民政府、江北新区管理机构", "辖区内社会治理工作"⟩
theorem rule_5567adcc145b_6 (x : Record) :
    assess check_5567adcc145b_6 x = .missing ↔
      x.inScope check_5567adcc145b_6.office check_5567adcc145b_6.matter = .yes ∧
      allocation check_5567adcc145b_6 x = .yes ∧ x.performed check_5567adcc145b_6.office check_5567adcc145b_6.matter = .no :=
  missing_iff _ _
example : tests check_5567adcc145b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第五条（节选）　交通运输行政主管部门负责管线工程占用、挖掘道路的监督管理。
直接负责事项
-/
def check_6713cf1183f8_5 : Rule := ⟨.direct, "交通运输行政主管部门", "管线工程占用、挖掘道路的监督管理"⟩
theorem rule_6713cf1183f8_5 (x : Record) :
    assess check_6713cf1183f8_5 x = .missing ↔
      x.inScope check_6713cf1183f8_5.office check_6713cf1183f8_5.matter = .yes ∧
      allocation check_6713cf1183f8_5 x = .yes ∧ x.performed check_6713cf1183f8_5.office check_6713cf1183f8_5.matter = .no :=
  missing_iff _ _
example : tests check_6713cf1183f8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第六条（节选）　文化和旅游行政主管部门负责组织红色文化资源调查认定、标识管理、保护责任人制度落实、红色旅游产业发展等工作。
直接负责事项
-/
def check_95c5d8b0a110_6 : Rule := ⟨.direct, "文化和旅游行政主管部门", "组织红色文化资源调查认定、标识管理、保护责任人制度落实、红色旅游产业发展等工作"⟩
theorem rule_95c5d8b0a110_6 (x : Record) :
    assess check_95c5d8b0a110_6 x = .missing ↔
      x.inScope check_95c5d8b0a110_6.office check_95c5d8b0a110_6.matter = .yes ∧
      allocation check_95c5d8b0a110_6 x = .yes ∧ x.performed check_95c5d8b0a110_6.office check_95c5d8b0a110_6.matter = .no :=
  missing_iff _ _
example : tests check_95c5d8b0a110_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三条（节选）　交通运输行政主管部门所属的航道管理机构负责日常管理工作。
直接负责事项
-/
def check_24d951f38b16_3 : Rule := ⟨.direct, "交通运输行政主管部门所属的航道管理机构", "日常管理工作"⟩
theorem rule_24d951f38b16_3 (x : Record) :
    assess check_24d951f38b16_3 x = .missing ↔
      x.inScope check_24d951f38b16_3.office check_24d951f38b16_3.matter = .yes ∧
      allocation check_24d951f38b16_3 x = .yes ∧ x.performed check_24d951f38b16_3.office check_24d951f38b16_3.matter = .no :=
  missing_iff _ _
example : tests check_24d951f38b16_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六条（节选）　公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_e3b6f3942ad4_6 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_e3b6f3942ad4_6 (x : Record) :
    assess check_e3b6f3942ad4_6 x = .missing ↔
      x.inScope check_e3b6f3942ad4_6.office check_e3b6f3942ad4_6.matter = .yes ∧
      allocation check_e3b6f3942ad4_6 x = .yes ∧ x.performed check_e3b6f3942ad4_6.office check_e3b6f3942ad4_6.matter = .no :=
  missing_iff _ _
example : tests check_e3b6f3942ad4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第六条（节选）　市、区卫生计生行政主管部门负责本市遗体和器官捐献相关工作的监督管理。
直接负责事项
-/
def check_54df3155a453_6 : Rule := ⟨.direct, "市、区卫生计生行政主管部门", "本市遗体和器官捐献相关工作的监督管理"⟩
theorem rule_54df3155a453_6 (x : Record) :
    assess check_54df3155a453_6 x = .missing ↔
      x.inScope check_54df3155a453_6.office check_54df3155a453_6.matter = .yes ∧
      allocation check_54df3155a453_6 x = .yes ∧ x.performed check_54df3155a453_6.office check_54df3155a453_6.matter = .no :=
  missing_iff _ _
example : tests check_54df3155a453_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第六条（节选）　发展和改革、公安、财政、规划和自然资源、生态环境、城乡建设、水务、城市管理、文化和旅游、应急管理等行政主管部门按照各自职责，做好长江桥梁隧道建设和管理的相关工作。
职责分工事项
-/
def check_0bd80b8b2bd0_6 : Rule := ⟨.allocated, "发展和改革、公安、财政、规划和自然资源、生态环境、城乡建设、水务、城市管理、文化和旅游、应急管理等行政主管部门", "做好长江桥梁隧道建设和管理的相关工作"⟩
theorem rule_0bd80b8b2bd0_6 (x : Record) :
    assess check_0bd80b8b2bd0_6 x = .missing ↔
      x.inScope check_0bd80b8b2bd0_6.office check_0bd80b8b2bd0_6.matter = .yes ∧
      allocation check_0bd80b8b2bd0_6 x = .yes ∧ x.performed check_0bd80b8b2bd0_6.office check_0bd80b8b2bd0_6.matter = .no :=
  missing_iff _ _
example : tests check_0bd80b8b2bd0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第六条（节选）　文化和旅游行政主管部门负责雨花台烈士陵园红色文化资源名录管理和红色旅游产业发展等工作。
直接负责事项
-/
def check_3cadbf8f573a_6 : Rule := ⟨.direct, "文化和旅游行政主管部门", "雨花台烈士陵园红色文化资源名录管理和红色旅游产业发展等工作"⟩
theorem rule_3cadbf8f573a_6 (x : Record) :
    assess check_3cadbf8f573a_6 x = .missing ↔
      x.inScope check_3cadbf8f573a_6.office check_3cadbf8f573a_6.matter = .yes ∧
      allocation check_3cadbf8f573a_6 x = .yes ∧ x.performed check_3cadbf8f573a_6.office check_3cadbf8f573a_6.matter = .no :=
  missing_iff _ _
example : tests check_3cadbf8f573a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十二条（节选）　市人民政府台湾事务管理部门负责受理台湾同胞投资者、台湾同胞投资企业、台湾同胞投资企业协会所反映的有关侵害合法权益的问题。
直接负责事项
-/
def check_d2c817345546_32 : Rule := ⟨.direct, "市人民政府台湾事务管理部门", "受理台湾同胞投资者、台湾同胞投资企业、台湾同胞投资企业协会所反映的有关侵害合法权益的问题"⟩
theorem rule_d2c817345546_32 (x : Record) :
    assess check_d2c817345546_32 x = .missing ↔
      x.inScope check_d2c817345546_32.office check_d2c817345546_32.matter = .yes ∧
      allocation check_d2c817345546_32 x = .yes ∧ x.performed check_d2c817345546_32.office check_d2c817345546_32.matter = .no :=
  missing_iff _ _
example : tests check_d2c817345546_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
