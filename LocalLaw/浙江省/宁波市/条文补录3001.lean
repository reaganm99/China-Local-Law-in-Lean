import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第十条（节选）　节约用水规划应当包括水资源状况评价、用水现状和节约用水潜力，
明确事项核对
-/
def check_6a34b440c0dd_10 : Rule := ⟨"节约用水规划", .specify, none, "包括", "水资源状况评价、用水现状和节约用水潜力", []⟩
theorem rule_6a34b440c0dd_10 (e : Evidence) :
    review check_6a34b440c0dd_10 e = .unmet ↔ deficient check_6a34b440c0dd_10 e :=
  gap_iff check_6a34b440c0dd_10 e
example : tests check_6a34b440c0dd_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十条（节选）　公共体育设施建设专项规划应当包括设施的配建标准、规划布局以及实施保障等内容。
明确事项核对
-/
def check_9278970dc434_10 : Rule := ⟨"公共体育设施建设专项规划", .specify, none, "包括", "设施的配建标准、规划布局以及实施保障等内容", []⟩
theorem rule_9278970dc434_10 (e : Evidence) :
    review check_9278970dc434_10 e = .unmet ↔ deficient check_9278970dc434_10 e :=
  gap_iff check_9278970dc434_10 e
example : tests check_9278970dc434_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第五条（节选）　全民阅读促进工作规划和年度工作计划应当包括全民阅读服务设施的建设、阅读服务单位和组织培育、阅读服务活动推广、阅读服务保障等内容，
明确事项核对
-/
def check_5d7c07634606_5 : Rule := ⟨"全民阅读促进工作规划和年度工作计划", .specify, none, "包括", "全民阅读服务设施的建设、阅读服务单位和组织培育、阅读服务活动推广、阅读服务保障等内容", []⟩
theorem rule_5d7c07634606_5 (e : Evidence) :
    review check_5d7c07634606_5 e = .unmet ↔ deficient check_5d7c07634606_5 e :=
  gap_iff check_5d7c07634606_5 e
example : tests check_5d7c07634606_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第二十三条（节选）　国土空间总体规划应当明确国土空间用途管制要求，
明确事项核对
-/
def check_b3a1bd18e58b_23 : Rule := ⟨"国土空间总体规划", .specify, none, "明确", "国土空间用途管制要求", []⟩
theorem rule_b3a1bd18e58b_23 (e : Evidence) :
    review check_b3a1bd18e58b_23 e = .unmet ↔ deficient check_b3a1bd18e58b_23 e :=
  gap_iff check_b3a1bd18e58b_23 e
example : tests check_b3a1bd18e58b_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第九条（节选）　无居民海岛保护与利用规划应当包括无居民海岛的资源与环境特征、土地利用规划、配套基础设施规划、海岛岸线使用方案、资源与环境保护和整治方案等内容。
明确事项核对
-/
def check_f9bcf2b6665a_9 : Rule := ⟨"无居民海岛保护与利用规划", .specify, none, "包括", "无居民海岛的资源与环境特征、土地利用规划、配套基础设施规划、海岛岸线使用方案、资源与环境保护和整治方案等内容", []⟩
theorem rule_f9bcf2b6665a_9 (e : Evidence) :
    review check_f9bcf2b6665a_9 e = .unmet ↔ deficient check_f9bcf2b6665a_9 e :=
  gap_iff check_f9bcf2b6665a_9 e
example : tests check_f9bcf2b6665a_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第十六条（节选）　各单位的建设工程、技术改造、产品定型、重要设备更新和科学技术研究等项目的验收、鉴定，应当包括档案的验收。
明确事项核对
-/
def check_3cae32e0732e_16 : Rule := ⟨"各单位的建设工程、技术改造、产品定型、重要设备更新和科学技术研究等项目的验收、鉴定，", .specify, none, "包括", "档案的验收", []⟩
theorem rule_3cae32e0732e_16 (e : Evidence) :
    review check_3cae32e0732e_16 e = .unmet ↔ deficient check_3cae32e0732e_16 e :=
  gap_iff check_3cae32e0732e_16 e
example : tests check_3cae32e0732e_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第十二条（节选）　气候资源区划应当包括气候资源分布现状、保护重点，
明确事项核对
-/
def check_ef22c24a3374_12 : Rule := ⟨"气候资源区划", .specify, none, "包括", "气候资源分布现状、保护重点", []⟩
theorem rule_ef22c24a3374_12 (e : Evidence) :
    review check_ef22c24a3374_12 e = .unmet ↔ deficient check_ef22c24a3374_12 e :=
  gap_iff check_ef22c24a3374_12 e
example : tests check_ef22c24a3374_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第十九条（节选）　村级小微权力清单应当包括村民委员会等村级组织在村级重大事项决策、招投标事项管理、财务管理、集体资产资源处置等方面的职责和权限。
明确事项核对
-/
def check_baaeaea0ec70_19 : Rule := ⟨"村级小微权力清单", .specify, none, "包括", "村民委员会等村级组织在村级重大事项决策、招投标事项管理、财务管理、集体资产资源处置等方面的职责和权限", []⟩
theorem rule_baaeaea0ec70_19 (e : Evidence) :
    review check_baaeaea0ec70_19 e = .unmet ↔ deficient check_baaeaea0ec70_19 e :=
  gap_iff check_baaeaea0ec70_19 e
example : tests check_baaeaea0ec70_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
