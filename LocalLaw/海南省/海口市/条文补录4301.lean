import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十二条（节选）　旅游和文化行政主管部门应当根据实际情况做好下列非物质文化遗产的普查、收集、整理、建档和研究等工作：（一）海南椰雕、龙塘雕刻艺术等传统美术；（二）琼剧、海南公仔戏、海南斋戏等传统戏曲；（三）海南八音器乐等传统音乐；（四）海南黄花梨家具制作技艺、土法制糖技艺、海南粉烹制技艺等传统技艺；（五）海南麒麟舞、海南狮舞、海南虎舞、海口龙舞等传统舞蹈；（六）冼夫人信俗（军坡节）、府城元宵换花节等民俗；（七）传说、故事、歌谣等民间文学以及其它非物质文化遗产。
逐项履行核对
-/
def check_606fdc3be4c2_42 : Rule := ⟨.duty, "旅游和文化行政主管部门应当根据实际情况做好下列非物质文化遗产的普查、收集、整理、建档和研究等工作：", ["海南椰雕、龙塘雕刻艺术等传统美术", "琼剧、海南公仔戏、海南斋戏等传统戏曲", "海南八音器乐等传统音乐", "海南黄花梨家具制作技艺、土法制糖技艺、海南粉烹制技艺等传统技艺", "海南麒麟舞、海南狮舞、海南虎舞、海口龙舞等传统舞蹈", "冼夫人信俗（军坡节）、府城元宵换花节等民俗", "传说、故事、歌谣等民间文学以及其它非物质文化遗产"]⟩
theorem rule_606fdc3be4c2_42 (e : Evidence) (k : Nat) (s : String) (h : check_606fdc3be4c2_42.items[k]? = some s) :
    (review check_606fdc3be4c2_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_606fdc3be4c2_42 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_606fdc3be4c2_42 e k s h, applicable check_606fdc3be4c2_42 e k s h⟩
example : probes check_606fdc3be4c2_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十三条（节选）　在城市黄线范围内禁止进行下列活动：（一）非法占用土地，改变城市黄线规划确定的土地用途；（二）未取得建设工程规划许可证或者不按照建设工程规划许可证要求建设建筑物、构筑物及其他设施；（三）未经批准，改建、扩建、迁移或者拆毁原有城市基础设施；（四）违反国家、省市有关技术标准和规范进行建设；（五）其他损坏城市基础设施或者影响其安全和正常运转的行为。
逐项禁令核对
-/
def check_4d59b310d134_13 : Rule := ⟨.prohibition, "在城市黄线范围内禁止进行下列活动：", ["非法占用土地，改变城市黄线规划确定的土地用途", "未取得建设工程规划许可证或者不按照建设工程规划许可证要求建设建筑物、构筑物及其他设施", "未经批准，改建、扩建、迁移或者拆毁原有城市基础设施", "违反国家、省市有关技术标准和规范进行建设", "其他损坏城市基础设施或者影响其安全和正常运转的行为"]⟩
theorem rule_4d59b310d134_13 (e : Evidence) (k : Nat) (s : String) (h : check_4d59b310d134_13.items[k]? = some s) :
    (review check_4d59b310d134_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4d59b310d134_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4d59b310d134_13 e k s h, applicable check_4d59b310d134_13 e k s h⟩
example : probes check_4d59b310d134_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第十二条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）选择参加志愿服务活动，拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务；（三）获得从事志愿服务的相关信息、必要的物质条件、培训和安全保障；（四）对志愿服务活动进行监督，提出批评和建议；（五）在自身有志愿服务需求时，优先获得志愿服务组织和其他志愿者提供的志愿服务；（六）要求志愿服务组织无偿、如实出具志愿服务记录证明；（七）法律、法规以及志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_fd2b0c6a2d57_12 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "选择参加志愿服务活动，拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务", "获得从事志愿服务的相关信息、必要的物质条件、培训和安全保障", "对志愿服务活动进行监督，提出批评和建议", "在自身有志愿服务需求时，优先获得志愿服务组织和其他志愿者提供的志愿服务", "要求志愿服务组织无偿、如实出具志愿服务记录证明", "法律、法规以及志愿服务组织章程规定的其他权利"]⟩
theorem rule_fd2b0c6a2d57_12 (e : Evidence) (k : Nat) (s : String) (h : check_fd2b0c6a2d57_12.items[k]? = some s) :
    (review check_fd2b0c6a2d57_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fd2b0c6a2d57_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_fd2b0c6a2d57_12 e k s h, applicable check_fd2b0c6a2d57_12 e k s h⟩
example : probes check_fd2b0c6a2d57_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十条（节选）　物料堆放场所应当符合下列扬尘污染防治要求：（一）划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）场坪、道路进行硬化处理；（三）砂石、粉煤灰等物料、构件按平面布置图分类、分规格存放，易产生扬尘的石膏粉、重钙粉、腻子粉等物料采用密闭容器存放，或者袋装入库集中管理；（四）露天堆放的物料采取挡墙、密闭式防尘网遮盖等防尘措施；（五）装卸物料采取密闭、喷淋等防尘措施；（六）对长期性的废弃物料堆放场所进行绿化、铺装或者采用密闭式防尘网遮盖；（七）在大型物料堆放场所出口处安装车辆冲洗设施设备，车辆冲洗干净后方可驶出。
逐项履行核对
-/
def check_11e05a88ce23_20 : Rule := ⟨.duty, "物料堆放场所应当符合下列扬尘污染防治要求：", ["划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "场坪、道路进行硬化处理", "砂石、粉煤灰等物料、构件按平面布置图分类、分规格存放，易产生扬尘的石膏粉、重钙粉、腻子粉等物料采用密闭容器存放，或者袋装入库集中管理", "露天堆放的物料采取挡墙、密闭式防尘网遮盖等防尘措施", "装卸物料采取密闭、喷淋等防尘措施", "对长期性的废弃物料堆放场所进行绿化、铺装或者采用密闭式防尘网遮盖", "在大型物料堆放场所出口处安装车辆冲洗设施设备，车辆冲洗干净后方可驶出"]⟩
theorem rule_11e05a88ce23_20 (e : Evidence) (k : Nat) (s : String) (h : check_11e05a88ce23_20.items[k]? = some s) :
    (review check_11e05a88ce23_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_11e05a88ce23_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_11e05a88ce23_20 e k s h, applicable check_11e05a88ce23_20 e k s h⟩
example : probes check_11e05a88ce23_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
