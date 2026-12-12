import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第五条（节选）　市人民政府负责扬州古城保护工作，将扬州古城保护纳入全市国民经济和社会发展规划、城乡规划。
层级职责核对
-/
def check_234192e19514_5 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "扬州古城保护工作，将扬州古城保护纳入全市国民经济和社会发展规划、城乡规划"⟩
theorem rule_234192e19514_5 (e : Evidence) :
    review check_234192e19514_5 e = .differentLevel ↔
    (e check_234192e19514_5).area = .yes ∧ ∃ k, (e check_234192e19514_5).category = some k ∧
      k ∉ check_234192e19514_5.named := other_level_iff check_234192e19514_5 e
example : tests check_234192e19514_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第九条（节选）　市、县（市、区）人民政府应当采用政府首购、订购或者政府购买服务等方式，支持首台（套）重大技术装备、首批次新材料、首版次软件推广应用，促进科技创新产品的规模化应用。
层级履行核对
-/
def check_a3dfeb309317_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采用政府首购、订购或者政府购买服务等方式，支持首台（套）重大技术装备、首批次新材料、首版次软件推广应用，促进科技创新产品的规模化应用"⟩
theorem rule_a3dfeb309317_9 (e : Evidence) :
    review check_a3dfeb309317_9 e = .differentLevel ↔
    (e check_a3dfeb309317_9).area = .yes ∧ ∃ k, (e check_a3dfeb309317_9).category = some k ∧
      k ∉ check_a3dfeb309317_9.named := other_level_iff check_a3dfeb309317_9 e
example : tests check_a3dfeb309317_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当培育发展投资主体多元化、运行机制市场化、管理制度现代化、用人机制灵活化的新型研发机构等新型创新主体，在科技计划项目资助、科研设备进口采购等方面给予新型创新主体支持，引导新型创新主体聚焦科学研究、技术创新和研发服务。
层级履行核对
-/
def check_a3dfeb309317_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "培育发展投资主体多元化、运行机制市场化、管理制度现代化、用人机制灵活化的新型研发机构等新型创新主体，在科技计划项目资助、科研设备进口采购等方面给予新型创新主体支持，引导新型创新主体聚焦科学研究、技术创新和研发服务"⟩
theorem rule_a3dfeb309317_25 (e : Evidence) :
    review check_a3dfeb309317_25 e = .differentLevel ↔
    (e check_a3dfeb309317_25).area = .yes ∧ ∃ k, (e check_a3dfeb309317_25).category = some k ∧
      k ∉ check_a3dfeb309317_25.named := other_level_iff check_a3dfeb309317_25 e
example : tests check_a3dfeb309317_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第六条（节选）　市、县（市、区）人民政府应当对大运河文化遗产保护、传承和利用给予财政支持和保障。
层级履行核对
-/
def check_cf5176a3d232_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对大运河文化遗产保护、传承和利用给予财政支持和保障"⟩
theorem rule_cf5176a3d232_6 (e : Evidence) :
    review check_cf5176a3d232_6 e = .differentLevel ↔
    (e check_cf5176a3d232_6).area = .yes ∧ ∃ k, (e check_cf5176a3d232_6).category = some k ∧
      k ∉ check_cf5176a3d232_6.named := other_level_iff check_cf5176a3d232_6 e
example : tests check_cf5176a3d232_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当按照扬州市大运河文化遗产保护规划确定的保护范围和建设控制地带，分级分类制定大运河文化遗产的专项规划，明确保护措施和控制要求。
层级履行核对
-/
def check_cf5176a3d232_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照扬州市大运河文化遗产保护规划确定的保护范围和建设控制地带，分级分类制定大运河文化遗产的专项规划，明确保护措施和控制要求"⟩
theorem rule_cf5176a3d232_12 (e : Evidence) :
    review check_cf5176a3d232_12 e = .differentLevel ↔
    (e check_cf5176a3d232_12).area = .yes ∧ ∃ k, (e check_cf5176a3d232_12).category = some k ∧
      k ∉ check_cf5176a3d232_12.named := other_level_iff check_cf5176a3d232_12 e
example : tests check_cf5176a3d232_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照全省统一的大运河文化遗产保护和展示标识系统，规范设立大运河文化遗产的保护标识标志和界桩界标。
层级履行核对
-/
def check_cf5176a3d232_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照全省统一的大运河文化遗产保护和展示标识系统，规范设立大运河文化遗产的保护标识标志和界桩界标"⟩
theorem rule_cf5176a3d232_13 (e : Evidence) :
    review check_cf5176a3d232_13 e = .differentLevel ↔
    (e check_cf5176a3d232_13).area = .yes ∧ ∃ k, (e check_cf5176a3d232_13).category = some k ∧
      k ∉ check_cf5176a3d232_13.named := other_level_iff check_cf5176a3d232_13 e
example : tests check_cf5176a3d232_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强与大运河相关的地名文化遗产的保护，将反映大运河历史变化的地名、传说、风俗等按照规定列入保护名录。
层级履行核对
-/
def check_cf5176a3d232_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强与大运河相关的地名文化遗产的保护，将反映大运河历史变化的地名、传说、风俗等按照规定列入保护名录"⟩
theorem rule_cf5176a3d232_21 (e : Evidence) :
    review check_cf5176a3d232_21 e = .differentLevel ↔
    (e check_cf5176a3d232_21).area = .yes ∧ ∃ k, (e check_cf5176a3d232_21).category = some k ∧
      k ∉ check_cf5176a3d232_21.named := other_level_iff check_cf5176a3d232_21 e
example : tests check_cf5176a3d232_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当加强与大运河沿线城市的交流合作、协同发展；
层级履行核对
-/
def check_cf5176a3d232_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加强与大运河沿线城市的交流合作、协同发展"⟩
theorem rule_cf5176a3d232_30 (e : Evidence) :
    review check_cf5176a3d232_30 e = .differentLevel ↔
    (e check_cf5176a3d232_30).area = .yes ∧ ∃ k, (e check_cf5176a3d232_30).category = some k ∧
      k ∉ check_cf5176a3d232_30.named := other_level_iff check_cf5176a3d232_30 e
example : tests check_cf5176a3d232_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当加强与大运河相关的非物质文化遗产的发掘、整理和研究，建设非物质文化遗产展示场馆和设施，为代表性项目的保存、研究、宣传、展示、交流提供场所。
层级履行核对
-/
def check_cf5176a3d232_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强与大运河相关的非物质文化遗产的发掘、整理和研究，建设非物质文化遗产展示场馆和设施，为代表性项目的保存、研究、宣传、展示、交流提供场所"⟩
theorem rule_cf5176a3d232_34 (e : Evidence) :
    review check_cf5176a3d232_34 e = .differentLevel ↔
    (e check_cf5176a3d232_34).area = .yes ∧ ∃ k, (e check_cf5176a3d232_34).category = some k ∧
      k ∉ check_cf5176a3d232_34.named := other_level_iff check_cf5176a3d232_34 e
example : tests check_cf5176a3d232_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内的扬尘污染防治工作，建立统筹协调、信息共享、资金投入保障和考核评价机制，督促有关主管部门对扬尘污染防治实施监督管理工作。
层级职责核对
-/
def check_6a78c034ec17_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的扬尘污染防治工作，建立统筹协调、信息共享、资金投入保障和考核评价机制，督促有关主管部门对扬尘污染防治实施监督管理工作"⟩
theorem rule_6a78c034ec17_5 (e : Evidence) :
    review check_6a78c034ec17_5 e = .differentLevel ↔
    (e check_6a78c034ec17_5).area = .yes ∧ ∃ k, (e check_6a78c034ec17_5).category = some k ∧
      k ∉ check_6a78c034ec17_5.named := other_level_iff check_6a78c034ec17_5 e
example : tests check_6a78c034ec17_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强与长三角区域旅游合作，加强旅游资源开发、旅游线路设计、市场联合推广等交流，融入长三角地区一体化。
层级履行核对
-/
def check_b96a6069c042_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强与长三角区域旅游合作，加强旅游资源开发、旅游线路设计、市场联合推广等交流，融入长三角地区一体化"⟩
theorem rule_b96a6069c042_26 (e : Evidence) :
    review check_b96a6069c042_26 e = .differentLevel ↔
    (e check_b96a6069c042_26).area = .yes ∧ ∃ k, (e check_b96a6069c042_26).category = some k ∧
      k ∉ check_b96a6069c042_26.named := other_level_iff check_b96a6069c042_26 e
example : tests check_b96a6069c042_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十三条（节选）　市、县（市、区）人民政府负责本行政区内旅游安全工作，建立健全旅游安全工作责任制；
层级职责核对
-/
def check_b96a6069c042_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区内旅游安全工作，建立健全旅游安全工作责任制"⟩
theorem rule_b96a6069c042_33 (e : Evidence) :
    review check_b96a6069c042_33 e = .differentLevel ↔
    (e check_b96a6069c042_33).area = .yes ∧ ∃ k, (e check_b96a6069c042_33).category = some k ∧
      k ∉ check_b96a6069c042_33.named := other_level_iff check_b96a6069c042_33 e
example : tests check_b96a6069c042_33 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当运用大数据、物联网等技术，逐步提升海绵城市建设管理信息化、智能化水平。
层级履行核对
-/
def check_1085ac98ba93_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "运用大数据、物联网等技术，逐步提升海绵城市建设管理信息化、智能化水平"⟩
theorem rule_1085ac98ba93_19 (e : Evidence) :
    review check_1085ac98ba93_19 e = .differentLevel ↔
    (e check_1085ac98ba93_19).area = .yes ∧ ∃ k, (e check_1085ac98ba93_19).category = some k ∧
      k ∉ check_1085ac98ba93_19.named := other_level_iff check_1085ac98ba93_19 e
example : tests check_1085ac98ba93_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十二条（节选）　市人民政府应当按照《瘦西湖及扬州历史城区周边区域建设高度控制规划》的要求，对风景名胜区及其周边的视觉保护区进行系统性管控。
层级履行核对
-/
def check_d20a6d265fb1_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "按照《瘦西湖及扬州历史城区周边区域建设高度控制规划》的要求，对风景名胜区及其周边的视觉保护区进行系统性管控"⟩
theorem rule_d20a6d265fb1_12 (e : Evidence) :
    review check_d20a6d265fb1_12 e = .differentLevel ↔
    (e check_d20a6d265fb1_12).area = .yes ∧ ∃ k, (e check_d20a6d265fb1_12).category = some k ∧
      k ∉ check_d20a6d265fb1_12.named := other_level_iff check_d20a6d265fb1_12 e
example : tests check_d20a6d265fb1_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
