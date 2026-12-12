import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第十二条（节选）　市人民政府可以根据举办大型活动的需要，临时划定禁止吸烟的室外区域。
层级权限核对
-/
def check_f76cb9b8cb10_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据举办大型活动的需要，临时划定禁止吸烟的室外区域"⟩
theorem rule_f76cb9b8cb10_12 (e : Evidence) :
    review check_f76cb9b8cb10_12 e = .differentLevel ↔
    (e check_f76cb9b8cb10_12).area = .yes ∧ ∃ k, (e check_f76cb9b8cb10_12).category = some k ∧
      k ∉ check_f76cb9b8cb10_12.named := other_level_iff check_f76cb9b8cb10_12 e
example : tests check_f76cb9b8cb10_12 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十九条（节选）　市、县级人民政府水行政主管部门应当会同自然资源和规划、生态环境等部门，布设地下水监测站网，逐步实现对地下水在线监测。
层级履行核对
-/
def check_cbef9b900c60_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "会同自然资源和规划、生态环境等部门，布设地下水监测站网，逐步实现对地下水在线监测"⟩
theorem rule_cbef9b900c60_19 (e : Evidence) :
    review check_cbef9b900c60_19 e = .differentLevel ↔
    (e check_cbef9b900c60_19).area = .yes ∧ ∃ k, (e check_cbef9b900c60_19).category = some k ∧
      k ∉ check_cbef9b900c60_19.named := other_level_iff check_cbef9b900c60_19 e
example : tests check_cbef9b900c60_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十条（节选）　市、县级人民政府应当实行永久性绿地制度，按年度报本级人民代表大会常务委员会备案，并向社会公布。
层级履行核对
-/
def check_61063d1d4b35_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "实行永久性绿地制度，按年度报本级人民代表大会常务委员会备案，并向社会公布"⟩
theorem rule_61063d1d4b35_10 (e : Evidence) :
    review check_61063d1d4b35_10 e = .differentLevel ↔
    (e check_61063d1d4b35_10).area = .yes ∧ ∃ k, (e check_61063d1d4b35_10).category = some k ∧
      k ∉ check_61063d1d4b35_10.named := other_level_iff check_61063d1d4b35_10 e
example : tests check_61063d1d4b35_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十六条（节选）　市、县级人民政府应当利用山体、水系、城市绿地等资源，建设连接公园、街头绿地、风景名胜地、历史古迹的绿色廊道。
层级履行核对
-/
def check_61063d1d4b35_16 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用山体、水系、城市绿地等资源，建设连接公园、街头绿地、风景名胜地、历史古迹的绿色廊道"⟩
theorem rule_61063d1d4b35_16 (e : Evidence) :
    review check_61063d1d4b35_16 e = .differentLevel ↔
    (e check_61063d1d4b35_16).area = .yes ∧ ∃ k, (e check_61063d1d4b35_16).category = some k ∧
      k ∉ check_61063d1d4b35_16.named := other_level_iff check_61063d1d4b35_16 e
example : tests check_61063d1d4b35_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十九条（节选）　市、县级人民政府应当充分发掘本地气候资源优势，采取扶持政策，推动冰雪产业、大数据产业、可再生能源产业发展；
层级履行核对
-/
def check_cdee6ecf3ff7_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "充分发掘本地气候资源优势，采取扶持政策，推动冰雪产业、大数据产业、可再生能源产业发展"⟩
theorem rule_cdee6ecf3ff7_19 (e : Evidence) :
    review check_cdee6ecf3ff7_19 e = .differentLevel ↔
    (e check_cdee6ecf3ff7_19).area = .yes ∧ ∃ k, (e check_cdee6ecf3ff7_19).category = some k ∧
      k ∉ check_cdee6ecf3ff7_19.named := other_level_iff check_cdee6ecf3ff7_19 e
example : tests check_cdee6ecf3ff7_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十九条（节选）　市、县级人民政府应当依托河道和水库现有工程设施，构建以永定河（洋河、桑干河）为主线，外调水为补充的水网体系，优化配置水资源，增强抵御旱涝灾害和调蓄水资源的能力。
层级履行核对
-/
def check_2d43a677dec4_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托河道和水库现有工程设施，构建以永定河（洋河、桑干河）为主线，外调水为补充的水网体系，优化配置水资源，增强抵御旱涝灾害和调蓄水资源的能力"⟩
theorem rule_2d43a677dec4_19 (e : Evidence) :
    review check_2d43a677dec4_19 e = .differentLevel ↔
    (e check_2d43a677dec4_19).area = .yes ∧ ∃ k, (e check_2d43a677dec4_19).category = some k ∧
      k ∉ check_2d43a677dec4_19.named := other_level_iff check_2d43a677dec4_19 e
example : tests check_2d43a677dec4_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第三十一条（节选）　市、县级人民政府教育主管部门应当将生活垃圾源头减量、分类、回收利用和无害化处理等知识，纳入各级各类学校教育内容，组织开展生活垃圾分类教育和实践等活动。
层级履行核对
-/
def check_1f51a4a674b7_31 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "教育主管部门"), false, .duty, "将生活垃圾源头减量、分类、回收利用和无害化处理等知识，纳入各级各类学校教育内容，组织开展生活垃圾分类教育和实践等活动"⟩
theorem rule_1f51a4a674b7_31 (e : Evidence) :
    review check_1f51a4a674b7_31 e = .differentLevel ↔
    (e check_1f51a4a674b7_31).area = .yes ∧ ∃ k, (e check_1f51a4a674b7_31).category = some k ∧
      k ∉ check_1f51a4a674b7_31.named := other_level_iff check_1f51a4a674b7_31 e
example : tests check_1f51a4a674b7_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
