import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第十六条（节选）　市、县级人民政府应当对建设或者配备乡村清洁设施设备给予经费保障。
层级履行核对
-/
def check_d3b3ec594ca7_16 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对建设或者配备乡村清洁设施设备给予经费保障"⟩
theorem rule_d3b3ec594ca7_16 (e : Evidence) :
    review check_d3b3ec594ca7_16 e = .differentLevel ↔
    (e check_d3b3ec594ca7_16).area = .yes ∧ ∃ k, (e check_d3b3ec594ca7_16).category = some k ∧
      k ∉ check_d3b3ec594ca7_16.named := other_level_iff check_d3b3ec594ca7_16 e
example : tests check_d3b3ec594ca7_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二十条（节选）　市、县（区）人民政府应当对既有的拖欠企业的账款开展清理和审计，制定清偿计划，建立对拖欠企业账款行为的约束惩戒机制。
层级履行核对
-/
def check_d43d648e1cc1_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对既有的拖欠企业的账款开展清理和审计，制定清偿计划，建立对拖欠企业账款行为的约束惩戒机制"⟩
theorem rule_d43d648e1cc1_20 (e : Evidence) :
    review check_d43d648e1cc1_20 e = .differentLevel ↔
    (e check_d43d648e1cc1_20).area = .yes ∧ ∃ k, (e check_d43d648e1cc1_20).category = some k ∧
      k ∉ check_d43d648e1cc1_20.named := other_level_iff check_d43d648e1cc1_20 e
example : tests check_d43d648e1cc1_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第四十条（节选）　县级人民政府生态环境主管部门应当对农村污水集中处理设施出水水质进行抽测，抽测结果作为设施运行维护年度考核的重要依据。
层级履行核对
-/
def check_fde7b61664bb_40 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "生态环境主管部门"), false, .duty, "对农村污水集中处理设施出水水质进行抽测，抽测结果作为设施运行维护年度考核的重要依据"⟩
theorem rule_fde7b61664bb_40 (e : Evidence) :
    review check_fde7b61664bb_40 e = .differentLevel ↔
    (e check_fde7b61664bb_40).area = .yes ∧ ∃ k, (e check_fde7b61664bb_40).category = some k ∧
      k ∉ check_fde7b61664bb_40.named := other_level_iff check_fde7b61664bb_40 e
example : tests check_fde7b61664bb_40 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第九条（节选）　市、县级人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，遵循优先保障生活用水的原则，将水质良好、水量稳定的重要河段、水库等确定为城市饮用水水源地。
层级履行核对
-/
def check_c5f5dd99b720_9 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本行政区域经济社会发展需要和水资源开发利用现状，遵循优先保障生活用水的原则，将水质良好、水量稳定的重要河段、水库等确定为城市饮用水水源地"⟩
theorem rule_c5f5dd99b720_9 (e : Evidence) :
    review check_c5f5dd99b720_9 e = .differentLevel ↔
    (e check_c5f5dd99b720_9).area = .yes ∧ ∃ k, (e check_c5f5dd99b720_9).category = some k ∧
      k ∉ check_c5f5dd99b720_9.named := other_level_iff check_c5f5dd99b720_9 e
example : tests check_c5f5dd99b720_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第十六条（节选）　市、县级人民政府应当规划、建设河库联网工程，发挥汛期、枯水期蓄水和水资源调度功能，保障城市饮用水安全。
层级履行核对
-/
def check_c5f5dd99b720_16 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划、建设河库联网工程，发挥汛期、枯水期蓄水和水资源调度功能，保障城市饮用水安全"⟩
theorem rule_c5f5dd99b720_16 (e : Evidence) :
    review check_c5f5dd99b720_16 e = .differentLevel ↔
    (e check_c5f5dd99b720_16).area = .yes ∧ ∃ k, (e check_c5f5dd99b720_16).category = some k ∧
      k ∉ check_c5f5dd99b720_16.named := other_level_iff check_c5f5dd99b720_16 e
example : tests check_c5f5dd99b720_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十四条（节选）　市人民政府应当将全市饮用水水源生态保护补偿统筹纳入重点流域生态补偿机制，保护和改善水源保护区的生态环境，保障水源水质，促进水源保护地区和其他地区的协调发展。
层级履行核对
-/
def check_c5f5dd99b720_24 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将全市饮用水水源生态保护补偿统筹纳入重点流域生态补偿机制，保护和改善水源保护区的生态环境，保障水源水质，促进水源保护地区和其他地区的协调发展"⟩
theorem rule_c5f5dd99b720_24 (e : Evidence) :
    review check_c5f5dd99b720_24 e = .differentLevel ↔
    (e check_c5f5dd99b720_24).area = .yes ∧ ∃ k, (e check_c5f5dd99b720_24).category = some k ∧
      k ∉ check_c5f5dd99b720_24.named := other_level_iff check_c5f5dd99b720_24 e
example : tests check_c5f5dd99b720_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三十条（节选）　市、县级人民政府应当建设专用的建筑垃圾处置消纳场所，规范处置行为，防治扬尘污染，推进资源化利用。
层级履行核对
-/
def check_8e7a61b3b04c_30 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设专用的建筑垃圾处置消纳场所，规范处置行为，防治扬尘污染，推进资源化利用"⟩
theorem rule_8e7a61b3b04c_30 (e : Evidence) :
    review check_8e7a61b3b04c_30 e = .differentLevel ↔
    (e check_8e7a61b3b04c_30).area = .yes ∧ ∃ k, (e check_8e7a61b3b04c_30).category = some k ∧
      k ∉ check_8e7a61b3b04c_30.named := other_level_iff check_8e7a61b3b04c_30 e
example : tests check_8e7a61b3b04c_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第十四条（节选）　市、县级人民政府应当划定红军文物保护单位的保护范围，并作出标志说明，建立记录档案，设置专门机构或者指定专人负责管理。
层级履行核对
-/
def check_05d6aa0fa83f_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定红军文物保护单位的保护范围，并作出标志说明，建立记录档案，设置专门机构或者指定专人负责管理"⟩
theorem rule_05d6aa0fa83f_14 (e : Evidence) :
    review check_05d6aa0fa83f_14 e = .differentLevel ↔
    (e check_05d6aa0fa83f_14).area = .yes ∧ ∃ k, (e check_05d6aa0fa83f_14).category = some k ∧
      k ∉ check_05d6aa0fa83f_14.named := other_level_iff check_05d6aa0fa83f_14 e
example : tests check_05d6aa0fa83f_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十五条（节选）　市、县级人民政府地理测绘行政主管部门应当在地理信息公共服务平台中明确标注红军文物保护单位的位置、保护范围和建设控制地带等信息。
层级履行核对
-/
def check_05d6aa0fa83f_35 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "地理测绘行政主管部门"), false, .duty, "在地理信息公共服务平台中明确标注红军文物保护单位的位置、保护范围和建设控制地带等信息"⟩
theorem rule_05d6aa0fa83f_35 (e : Evidence) :
    review check_05d6aa0fa83f_35 e = .differentLevel ↔
    (e check_05d6aa0fa83f_35).area = .yes ∧ ∃ k, (e check_05d6aa0fa83f_35).category = some k ∧
      k ∉ check_05d6aa0fa83f_35.named := other_level_iff check_05d6aa0fa83f_35 e
example : tests check_05d6aa0fa83f_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十五条（节选）　市、县级人民政府旅游行政主管部门应当会同其他相关行政部门规范景区景点、公园对红军文物的讲解、导游活动。
层级履行核对
-/
def check_05d6aa0fa83f_45 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "旅游行政主管部门"), false, .duty, "会同其他相关行政部门规范景区景点、公园对红军文物的讲解、导游活动"⟩
theorem rule_05d6aa0fa83f_45 (e : Evidence) :
    review check_05d6aa0fa83f_45 e = .differentLevel ↔
    (e check_05d6aa0fa83f_45).area = .yes ∧ ∃ k, (e check_05d6aa0fa83f_45).category = some k ∧
      k ∉ check_05d6aa0fa83f_45.named := other_level_iff check_05d6aa0fa83f_45 e
example : tests check_05d6aa0fa83f_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
