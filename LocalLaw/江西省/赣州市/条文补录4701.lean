import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当对赣南脐橙生产经营项目用地依法予以保障，支持果园建设中的水、电、路、网等公共基础设施建设。
层级履行核对
-/
def check_b5b0f644db03_32 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对赣南脐橙生产经营项目用地依法予以保障，支持果园建设中的水、电、路、网等公共基础设施建设"⟩
theorem rule_b5b0f644db03_32 (e : Evidence) :
    review check_b5b0f644db03_32 e = .differentLevel ↔
    (e check_b5b0f644db03_32).area = .yes ∧ ∃ k, (e check_b5b0f644db03_32).category = some k ∧
      k ∉ check_b5b0f644db03_32.named := other_level_iff check_b5b0f644db03_32 e
example : tests check_b5b0f644db03_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内农村住房建设的统筹管理和政策制定，建立农村住房建设管理工作协调机制，保障农村住房建设管理工作所需的人员配备和经费预算。
层级职责核对
-/
def check_714b3f54f059_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内农村住房建设的统筹管理和政策制定，建立农村住房建设管理工作协调机制，保障农村住房建设管理工作所需的人员配备和经费预算"⟩
theorem rule_714b3f54f059_4 (e : Evidence) :
    review check_714b3f54f059_4 e = .differentLevel ↔
    (e check_714b3f54f059_4).area = .yes ∧ ∃ k, (e check_714b3f54f059_4).category = some k ∧
      k ∉ check_714b3f54f059_4.named := other_level_iff check_714b3f54f059_4 e
example : tests check_714b3f54f059_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十条（节选）　县级以上人民政府城市管理主管部门负责本行政区域内的城市市政公用设施、市容环境卫生、园林绿化等方面的管理工作，依法集中行使城市管理领域行政处罚权。
层级职责核对
-/
def check_cbe634df6daf_10 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "城市管理主管部门"), false, .assignment, "本行政区域内的城市市政公用设施、市容环境卫生、园林绿化等方面的管理工作，依法集中行使城市管理领域行政处罚权"⟩
theorem rule_cbe634df6daf_10 (e : Evidence) :
    review check_cbe634df6daf_10 e = .differentLevel ↔
    (e check_cbe634df6daf_10).area = .yes ∧ ∃ k, (e check_cbe634df6daf_10).category = some k ∧
      k ∉ check_cbe634df6daf_10.named := other_level_iff check_cbe634df6daf_10 e
example : tests check_cbe634df6daf_10 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第五条（节选）　县级以上人民政府及相关部门应当按照公交优先的原则科学规划城市公共交通，综合道路功能定位、交通流量、客流需求等因素，合理布局公交线网；
层级履行核对
-/
def check_ea365291c51e_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "相关部门"), true, .duty, "按照公交优先的原则科学规划城市公共交通，综合道路功能定位、交通流量、客流需求等因素，合理布局公交线网"⟩
theorem rule_ea365291c51e_5 (e : Evidence) :
    review check_ea365291c51e_5 e = .differentLevel ↔
    (e check_ea365291c51e_5).area = .yes ∧ ∃ k, (e check_ea365291c51e_5).category = some k ∧
      k ∉ check_ea365291c51e_5.named := other_level_iff check_ea365291c51e_5 e
example : tests check_ea365291c51e_5 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的扬尘污染防治工作，将扬尘污染防治工作纳入大气污染防治年度目标综合考评，建立健全扬尘污染防治机制，统筹协调扬尘污染防治工作，督促有关部门依法履行监督管理职责。
层级职责核对
-/
def check_7c48223a669e_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的扬尘污染防治工作，将扬尘污染防治工作纳入大气污染防治年度目标综合考评，建立健全扬尘污染防治机制，统筹协调扬尘污染防治工作，督促有关部门依法履行监督管理职责"⟩
theorem rule_7c48223a669e_4 (e : Evidence) :
    review check_7c48223a669e_4 e = .differentLevel ↔
    (e check_7c48223a669e_4).area = .yes ∧ ∃ k, (e check_7c48223a669e_4).category = some k ∧
      k ∉ check_7c48223a669e_4.named := other_level_iff check_7c48223a669e_4 e
example : tests check_7c48223a669e_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十四条（节选）　市、县级人民政府水行政主管部门应当根据批准的水量分配方案和年度预测来水量，制定年度水量分配方案和调度计划，实施水量统一调度；
层级履行核对
-/
def check_a65a7667c67c_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "根据批准的水量分配方案和年度预测来水量，制定年度水量分配方案和调度计划，实施水量统一调度"⟩
theorem rule_a65a7667c67c_24 (e : Evidence) :
    review check_a65a7667c67c_24 e = .differentLevel ↔
    (e check_a65a7667c67c_24).area = .yes ∧ ∃ k, (e check_a65a7667c67c_24).category = some k ∧
      k ∉ check_a65a7667c67c_24.named := other_level_iff check_a65a7667c67c_24 e
example : tests check_a65a7667c67c_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
