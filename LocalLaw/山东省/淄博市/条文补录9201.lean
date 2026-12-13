import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第三条（节选）　企业民主管理，是指企业通过职工代表大会或者职工大会、厂务公开、工资集体协商和职工董事、职工监事以及与企业相适应的其他形式，组织职工参与企业管理和监督的活动。
术语与末尾属类同一对象核对
-/
def check_450c1c9ee4cc_3 : Rule :=
  ⟨"企业民主管理", "企业通过职工代表大会或者职工大会、厂务公开、工资集体协商和职工董事、职工监事以及与企业相适应的其他形式，组织职工参与企业管理和监督", "活动", none⟩
theorem rule_450c1c9ee4cc_3 (e : Evidence) :
    positive (review check_450c1c9ee4cc_3 e) ↔ confirmed check_450c1c9ee4cc_3 e :=
  positive_iff check_450c1c9ee4cc_3 e
example : tests check_450c1c9ee4cc_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第五十六条（节选）　（一）一心，是指以张店区为核心的主城区；
分项释义同一对象核对
-/
def check_4e77e667146b_56 : Rule :=
  ⟨"一心", "以张店区为核心", "主城区", none⟩
theorem rule_4e77e667146b_56 (e : Evidence) :
    positive (review check_4e77e667146b_56 e) ↔ confirmed check_4e77e667146b_56 e :=
  positive_iff check_4e77e667146b_56 e
example : tests check_4e77e667146b_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二条（节选）　本条例所称公共汽车是指起止点在本市行政区域内，按照固定线路、站点和规定时间运行，并按照核定票价标准收费的载客汽车。
术语与末尾属类同一对象核对
-/
def check_84ff438e164a_2 : Rule :=
  ⟨"公共汽车", "起止点在本市行政区域内，按照固定线路、站点和规定时间运行，并按照核定票价标准收费", "载客汽车", none⟩
theorem rule_84ff438e164a_2 (e : Evidence) :
    positive (review check_84ff438e164a_2 e) ↔ confirmed check_84ff438e164a_2 e :=
  positive_iff check_84ff438e164a_2 e
example : tests check_84ff438e164a_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第二条（节选）　本办法所称农业综合开发项目，是指经国家农业综合开发主管机构批准立项，利用中央财政专项资金、地方财政配套资金以及其他自筹资金（含建设单位、农民自筹及劳务折资等），对农业资源进行综合开发和利用而建成的项目，包括土地治理项目和产业化经营项目。
释义及其明列示例核对
-/
def check_214e34e24580_2 : Rule :=
  ⟨"农业综合开发项目", "经国家农业综合开发主管机构批准立项，利用中央财政专项资金、地方财政配套资金以及其他自筹资金（含建设单位、农民自筹及劳务折资等），对农业资源进行综合开发和利用而建成", "项目", some "土地治理项目和产业化经营项目"⟩
theorem rule_214e34e24580_2 (e : Evidence) :
    positive (review check_214e34e24580_2 e) ↔ confirmed check_214e34e24580_2 e :=
  positive_iff check_214e34e24580_2 e
example : tests check_214e34e24580_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第三条（节选）　地方志书，是指全面系统地记述本行政区域自然、政治、经济、文化和社会的历史与现状的资料性文献，包括市志、区县志、乡（镇、街道）志。
释义及其明列示例核对
-/
def check_8b1025dee55c_3 : Rule :=
  ⟨"地方志书", "全面系统地记述本行政区域自然、政治、经济、文化和社会的历史与现状", "资料性文献", some "市志、区县志、乡（镇、街道）志"⟩
theorem rule_8b1025dee55c_3 (e : Evidence) :
    positive (review check_8b1025dee55c_3 e) ↔ confirmed check_8b1025dee55c_3 e :=
  positive_iff check_8b1025dee55c_3 e
example : tests check_8b1025dee55c_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三条（节选）　本条例所称城乡建设档案，是指在城乡建设活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像、电子文件、实物等各种形式和载体的历史记录。
术语与末尾属类同一对象核对
-/
def check_acc2d22a4989_3 : Rule :=
  ⟨"城乡建设档案", "在城乡建设活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像、电子文件、实物等各种形式和载体", "历史记录", none⟩
theorem rule_acc2d22a4989_3 (e : Evidence) :
    positive (review check_acc2d22a4989_3 e) ↔ confirmed check_acc2d22a4989_3 e :=
  positive_iff check_acc2d22a4989_3 e
example : tests check_acc2d22a4989_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第三十七条（节选）　城市绿线，是指城市各类绿地范围的控制线。
术语与末尾属类同一对象核对
-/
def check_06f1855bafa6_37 : Rule :=
  ⟨"城市绿线", "城市各类绿地范围", "控制线", none⟩
theorem rule_06f1855bafa6_37 (e : Evidence) :
    positive (review check_06f1855bafa6_37 e) ↔ confirmed check_06f1855bafa6_37 e :=
  positive_iff check_06f1855bafa6_37 e
example : tests check_06f1855bafa6_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四十六条（节选）　（一）养老服务组织，是指养老机构、从事居家养老服务的组织以及其他为老年人提供养老服务的组织；
分项释义同一对象核对
-/
def check_027ede070cb1_46 : Rule :=
  ⟨"养老服务组织", "养老机构、从事居家养老服务的组织以及其他为老年人提供养老服务", "组织", none⟩
theorem rule_027ede070cb1_46 (e : Evidence) :
    positive (review check_027ede070cb1_46 e) ↔ confirmed check_027ede070cb1_46 e :=
  positive_iff check_027ede070cb1_46 e
example : tests check_027ede070cb1_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第四十七条（节选）　（二）城市排水设施，是指收集、输送城市雨水、污水的管网设施，包括雨水管道、污水管道、排水沟渠、雨水口、排水口、排水窨井、泵站等设施；
释义及其明列示例核对
-/
def check_a706f4520460_47 : Rule :=
  ⟨"城市排水设施", "收集、输送城市雨水、污水", "管网设施", some "雨水管道、污水管道、排水沟渠、雨水口、排水口、排水窨井、泵站等设施"⟩
theorem rule_a706f4520460_47 (e : Evidence) :
    positive (review check_a706f4520460_47 e) ↔ confirmed check_a706f4520460_47 e :=
  positive_iff check_a706f4520460_47 e
example : tests check_a706f4520460_47 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第五十二条（节选）　（一）重点用能单位，是指年综合能源消费总量五千吨标准煤以上的用能单位。
分项释义同一对象核对
-/
def check_95c5e029e881_52 : Rule :=
  ⟨"重点用能单位", "年综合能源消费总量五千吨标准煤以上", "用能单位", none⟩
theorem rule_95c5e029e881_52 (e : Evidence) :
    positive (review check_95c5e029e881_52 e) ↔ confirmed check_95c5e029e881_52 e :=
  positive_iff check_95c5e029e881_52 e
example : tests check_95c5e029e881_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
