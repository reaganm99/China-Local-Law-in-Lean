import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二十八条（节选）　市、县级人民政府应当建立监督举报制度，公布投诉电话、举报信箱或者其他联系方式，受理对破坏乡村绿美行为的投诉、举报，并依法及时处理。
层级履行核对
-/
def check_2e46446fe4ad_28 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立监督举报制度，公布投诉电话、举报信箱或者其他联系方式，受理对破坏乡村绿美行为的投诉、举报，并依法及时处理"⟩
theorem rule_2e46446fe4ad_28 (e : Evidence) :
    review check_2e46446fe4ad_28 e = .differentLevel ↔
    (e check_2e46446fe4ad_28).area = .yes ∧ ∃ k, (e check_2e46446fe4ad_28).category = some k ∧
      k ∉ check_2e46446fe4ad_28.named := other_level_iff check_2e46446fe4ad_28 e
example : tests check_2e46446fe4ad_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十条（节选）　市、县级人民政府及其有关部门应当贯彻落实国家、省数据要素流通交易制度，推进实施公共数据资源登记制度、授权运营规范以及相应的信息披露机制，加强对政务信息、商业秘密、个人信息、个人隐私等数据的保护。
层级履行核对
-/
def check_485ca466dd1f_20 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "贯彻落实国家、省数据要素流通交易制度，推进实施公共数据资源登记制度、授权运营规范以及相应的信息披露机制，加强对政务信息、商业秘密、个人信息、个人隐私等数据的保护"⟩
theorem rule_485ca466dd1f_20 (e : Evidence) :
    review check_485ca466dd1f_20 e = .differentLevel ↔
    (e check_485ca466dd1f_20).area = .yes ∧ ∃ k, (e check_485ca466dd1f_20).category = some k ∧
      k ∉ check_485ca466dd1f_20.named := other_level_iff check_485ca466dd1f_20 e
example : tests check_485ca466dd1f_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第十七条（节选）　市、县级人民政府应当结合城市新区建设、旧城区改造和城市道路建设，逐步推进综合管廊建设，并有序推进三线入廊，探索建立经营性管线有偿使用城市地下空间机制。
层级履行核对
-/
def check_7ff37d4643af_17 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合城市新区建设、旧城区改造和城市道路建设，逐步推进综合管廊建设，并有序推进三线入廊，探索建立经营性管线有偿使用城市地下空间机制"⟩
theorem rule_7ff37d4643af_17 (e : Evidence) :
    review check_7ff37d4643af_17 e = .differentLevel ↔
    (e check_7ff37d4643af_17).area = .yes ∧ ∃ k, (e check_7ff37d4643af_17).category = some k ∧
      k ∉ check_7ff37d4643af_17.named := other_level_iff check_7ff37d4643af_17 e
example : tests check_7ff37d4643af_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内的居住出租房屋安全管理工作，建立联席会议制度，保障居住出租房屋安全管理工作所需的人员和经费，运用大数据、物联网、云计算等现代科学技术，推进居住出租房屋管理信息化建设，整合和共享利用各类信息资源。
层级职责核对
-/
def check_1f7a8b958c6a_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的居住出租房屋安全管理工作，建立联席会议制度，保障居住出租房屋安全管理工作所需的人员和经费，运用大数据、物联网、云计算等现代科学技术，推进居住出租房屋管理信息化建设，整合和共享利用各类信息资源"⟩
theorem rule_1f7a8b958c6a_4 (e : Evidence) :
    review check_1f7a8b958c6a_4 e = .differentLevel ↔
    (e check_1f7a8b958c6a_4).area = .yes ∧ ∃ k, (e check_1f7a8b958c6a_4).category = some k ∧
      k ∉ check_1f7a8b958c6a_4.named := other_level_iff check_1f7a8b958c6a_4 e
example : tests check_1f7a8b958c6a_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第五条（节选）　市、县级人民政府负责本行政区域内山体保护工作，将山体保护工作纳入本级国民经济和社会发展规划，设立山体保护修复治理专项资金，加大山体保护工作投入。
层级职责核对
-/
def check_d1635d5953e7_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内山体保护工作，将山体保护工作纳入本级国民经济和社会发展规划，设立山体保护修复治理专项资金，加大山体保护工作投入"⟩
theorem rule_d1635d5953e7_5 (e : Evidence) :
    review check_d1635d5953e7_5 e = .differentLevel ↔
    (e check_d1635d5953e7_5).area = .yes ∧ ∃ k, (e check_d1635d5953e7_5).category = some k ∧
      k ∉ check_d1635d5953e7_5.named := other_level_iff check_d1635d5953e7_5 e
example : tests check_d1635d5953e7_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十七条（节选）　市、县级人民政府应当将扬尘污染应对措施纳入重污染天气应对预案。
层级履行核对
-/
def check_6f3808e8ec6e_37 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将扬尘污染应对措施纳入重污染天气应对预案"⟩
theorem rule_6f3808e8ec6e_37 (e : Evidence) :
    review check_6f3808e8ec6e_37 e = .differentLevel ↔
    (e check_6f3808e8ec6e_37).area = .yes ∧ ∃ k, (e check_6f3808e8ec6e_37).category = some k ∧
      k ∉ check_6f3808e8ec6e_37.named := other_level_iff check_6f3808e8ec6e_37 e
example : tests check_6f3808e8ec6e_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十八条（节选）　市、县级人民政府应当充分挖掘汕尾市的革命历史文化价值，加强红色资源整合与开发利用，推动革命老区遗址遗迹集中连片保护利用，以红宫红场旧址、彭湃烈士故居为核心，打造海陆丰红色文化旅游品牌，建设红色文化精品旅游带。
层级履行核对
-/
def check_fb670b6773b9_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "充分挖掘汕尾市的革命历史文化价值，加强红色资源整合与开发利用，推动革命老区遗址遗迹集中连片保护利用，以红宫红场旧址、彭湃烈士故居为核心，打造海陆丰红色文化旅游品牌，建设红色文化精品旅游带"⟩
theorem rule_fb670b6773b9_18 (e : Evidence) :
    review check_fb670b6773b9_18 e = .differentLevel ↔
    (e check_fb670b6773b9_18).area = .yes ∧ ∃ k, (e check_fb670b6773b9_18).category = some k ∧
      k ∉ check_fb670b6773b9_18.named := other_level_iff check_fb670b6773b9_18 e
example : tests check_fb670b6773b9_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十条（节选）　市、县级人民政府应当坚持文化引领、生态优先，促进自然生态、休闲农业与乡村风貌、乡土文化融合发展，依托莲花山、神象山、罗经嶂等优质生态和特色村镇，引导开发户外拓展、山地运动、森林康养、温泉度假、民俗体验、农耕体验、生态教育等文化旅游产品，建设全域绿色生态旅游示范带。
层级履行核对
-/
def check_fb670b6773b9_20 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持文化引领、生态优先，促进自然生态、休闲农业与乡村风貌、乡土文化融合发展，依托莲花山、神象山、罗经嶂等优质生态和特色村镇，引导开发户外拓展、山地运动、森林康养、温泉度假、民俗体验、农耕体验、生态教育等文化旅游产品，建设全域绿色生态旅游示范带"⟩
theorem rule_fb670b6773b9_20 (e : Evidence) :
    review check_fb670b6773b9_20 e = .differentLevel ↔
    (e check_fb670b6773b9_20).area = .yes ∧ ∃ k, (e check_fb670b6773b9_20).category = some k ∧
      k ∉ check_fb670b6773b9_20.named := other_level_iff check_fb670b6773b9_20 e
example : tests check_fb670b6773b9_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第二十五条（节选）　市、县级人民政府应当发挥汕尾体育品牌优势，创新体育旅游产品，打造体育旅游目的地和精品线路，促进运动休闲特色小镇、体育旅游示范基地建设，引导和规范帆船、帆板、马拉松、自行车、徒步、民间武术等体育运动大众化、产业化发展，策划常态化、品牌化的体育赛事活动，不断扩大汕尾体育品牌知名度。
层级履行核对
-/
def check_fb670b6773b9_25 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥汕尾体育品牌优势，创新体育旅游产品，打造体育旅游目的地和精品线路，促进运动休闲特色小镇、体育旅游示范基地建设，引导和规范帆船、帆板、马拉松、自行车、徒步、民间武术等体育运动大众化、产业化发展，策划常态化、品牌化的体育赛事活动，不断扩大汕尾体育品牌知名度"⟩
theorem rule_fb670b6773b9_25 (e : Evidence) :
    review check_fb670b6773b9_25 e = .differentLevel ↔
    (e check_fb670b6773b9_25).area = .yes ∧ ∃ k, (e check_fb670b6773b9_25).category = some k ∧
      k ∉ check_fb670b6773b9_25.named := other_level_iff check_fb670b6773b9_25 e
example : tests check_fb670b6773b9_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第二十六条（节选）　市、县（市、区）人民政府及有关部门应当依法科学规划、合理布局，逐步完善文明行为促进有关设施设备的建设和管理。
层级履行核对
-/
def check_91b5f1221b2f_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依法科学规划、合理布局，逐步完善文明行为促进有关设施设备的建设和管理"⟩
theorem rule_91b5f1221b2f_26 (e : Evidence) :
    review check_91b5f1221b2f_26 e = .differentLevel ↔
    (e check_91b5f1221b2f_26).area = .yes ∧ ∃ k, (e check_91b5f1221b2f_26).category = some k ∧
      k ∉ check_91b5f1221b2f_26.named := other_level_iff check_91b5f1221b2f_26 e
example : tests check_91b5f1221b2f_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十一条（节选）　市、县级人民政府应当划定林地综合管护责任区，加强植树造林和森林抚育管护，提升水源涵养和水土保持能力，通过林地征用、林地租用、提高生态补偿标准等方式扩大生态公益林面积，提高生态公益林质量。
层级履行核对
-/
def check_bf13a5c89a4c_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定林地综合管护责任区，加强植树造林和森林抚育管护，提升水源涵养和水土保持能力，通过林地征用、林地租用、提高生态补偿标准等方式扩大生态公益林面积，提高生态公益林质量"⟩
theorem rule_bf13a5c89a4c_11 (e : Evidence) :
    review check_bf13a5c89a4c_11 e = .differentLevel ↔
    (e check_bf13a5c89a4c_11).area = .yes ∧ ∃ k, (e check_bf13a5c89a4c_11).category = some k ∧
      k ∉ check_bf13a5c89a4c_11.named := other_level_iff check_bf13a5c89a4c_11 e
example : tests check_bf13a5c89a4c_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十九条（节选）　市、县级人民政府应当对饮用水水源保护区及其上游地区农村生活污水连片整治，采取截污、调蓄、生态处理等措施，防止污水直接排入江河、水库、水塘、湖泊、渠道。
层级履行核对
-/
def check_bf13a5c89a4c_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对饮用水水源保护区及其上游地区农村生活污水连片整治，采取截污、调蓄、生态处理等措施，防止污水直接排入江河、水库、水塘、湖泊、渠道"⟩
theorem rule_bf13a5c89a4c_19 (e : Evidence) :
    review check_bf13a5c89a4c_19 e = .differentLevel ↔
    (e check_bf13a5c89a4c_19).area = .yes ∧ ∃ k, (e check_bf13a5c89a4c_19).category = some k ∧
      k ∉ check_bf13a5c89a4c_19.named := other_level_iff check_bf13a5c89a4c_19 e
example : tests check_bf13a5c89a4c_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
