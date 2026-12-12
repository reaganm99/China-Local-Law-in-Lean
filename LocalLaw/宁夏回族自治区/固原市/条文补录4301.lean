import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十九条（节选）　原州区人民政府应当统筹固原古城遗址的合理利用，在确保固原古城遗址利用活动不影响文物安全、不破坏历史风貌、不损害遗址文化价值的前提下，开展下列有利于遗址保护、文化传承和旅游发展的活动：（一）发掘固原古城遗址的历史文化内涵，开展丝绸之路文化展示、爱国主义教育、乡土记忆体验、民俗艺术表演等活动，推动历史文化与地方旅游产业深度融合；（二）发展文化创意产业，开发具有古城遗址特色的艺术品、纪念品、文创产品，打造固原古城文化旅游品牌；（三）开展教学实践、科学考察等社会教育活动，发挥固原古城遗址的公共文化服务和社会教育功能；（四）运用数字扫描、人工智能、虚拟现实等现代科技手段，对固原古城遗址进行数据采集、复原展示和创新利用；（五）培育与固原古城遗址文化相协调的旅游业态，合理发展特色民宿、传统餐饮、非遗工坊等旅游服务项目。
逐项履行核对
-/
def check_0f3af937d1a9_19 : Rule := ⟨.duty, "原州区人民政府应当统筹固原古城遗址的合理利用，在确保固原古城遗址利用活动不影响文物安全、不破坏历史风貌、不损害遗址文化价值的前提下，开展下列有利于遗址保护、文化传承和旅游发展的活动：", ["发掘固原古城遗址的历史文化内涵，开展丝绸之路文化展示、爱国主义教育、乡土记忆体验、民俗艺术表演等活动，推动历史文化与地方旅游产业深度融合", "发展文化创意产业，开发具有古城遗址特色的艺术品、纪念品、文创产品，打造固原古城文化旅游品牌", "开展教学实践、科学考察等社会教育活动，发挥固原古城遗址的公共文化服务和社会教育功能", "运用数字扫描、人工智能、虚拟现实等现代科技手段，对固原古城遗址进行数据采集、复原展示和创新利用", "培育与固原古城遗址文化相协调的旅游业态，合理发展特色民宿、传统餐饮、非遗工坊等旅游服务项目"]⟩
theorem rule_0f3af937d1a9_19 (e : Evidence) (k : Nat) (s : String) (h : check_0f3af937d1a9_19.items[k]? = some s) :
    (review check_0f3af937d1a9_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f3af937d1a9_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f3af937d1a9_19 e k s h, applicable check_0f3af937d1a9_19 e k s h⟩
example : probes check_0f3af937d1a9_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十七条（节选）　不得有下列影响环境卫生的行为：（一）随地吐痰、随处便溺；（二）乱倒垃圾、粪便、污水，乱扔动物尸体；（三）乱弃瓜果皮（核）、纸屑、烟蒂、口香糖、废旧电池、物品包装物等废弃物；（四）在公共场所抛撒或者未使用容器就地焚烧丧葬、祭祀用品；（五）散发小广告，擅自张贴、喷涂宣传品；（六）向花坛、绿化带、窨井、雨水通道、湖泊、河道扫入或者倾倒废弃物；（七）在垃圾站、垃圾箱（桶）内焚烧杂物和倾倒粪便、积雪、污水；（八）在道路、广场以及居民区等露天场所焚烧废弃物及其他物品等；（九）在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动；（十）在街道两侧从事经营性废品收购和废弃物接纳作业；（十一）在道路等公共场所冲洗各种机动车辆；（十二）将产生的垃圾、泔水排入雨水管道、污水排水管道、河道、公共厕所等地方；（十三）其他影响环境卫生的行为。
逐项禁令核对
-/
def check_e7fe43f9acce_17 : Rule := ⟨.prohibition, "不得有下列影响环境卫生的行为：", ["随地吐痰、随处便溺", "乱倒垃圾、粪便、污水，乱扔动物尸体", "乱弃瓜果皮（核）、纸屑、烟蒂、口香糖、废旧电池、物品包装物等废弃物", "在公共场所抛撒或者未使用容器就地焚烧丧葬、祭祀用品", "散发小广告，擅自张贴、喷涂宣传品", "向花坛、绿化带、窨井、雨水通道、湖泊、河道扫入或者倾倒废弃物", "在垃圾站、垃圾箱（桶）内焚烧杂物和倾倒粪便、积雪、污水", "在道路、广场以及居民区等露天场所焚烧废弃物及其他物品等", "在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动", "在街道两侧从事经营性废品收购和废弃物接纳作业", "在道路等公共场所冲洗各种机动车辆", "将产生的垃圾、泔水排入雨水管道、污水排水管道、河道、公共厕所等地方", "其他影响环境卫生的行为"]⟩
theorem rule_e7fe43f9acce_17 (e : Evidence) (k : Nat) (s : String) (h : check_e7fe43f9acce_17.items[k]? = some s) :
    (review check_e7fe43f9acce_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e7fe43f9acce_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e7fe43f9acce_17 e k s h, applicable check_e7fe43f9acce_17 e k s h⟩
example : probes check_e7fe43f9acce_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十一条（节选）　红色文化遗址保护责任人应当建立安全保护责任制度，履行下列保护责任：（一）进行日常维护，保护红色文化遗址及其附属设施完整；（二）保持红色文化遗址原状，不得损毁或者擅自改建、拆除其所依存的建筑物、构筑物及其他设施；（三）落实防火、防盗、防损害等安全措施，防止事故发生。
逐项履行核对
-/
def check_131dc940e8c6_21 : Rule := ⟨.duty, "红色文化遗址保护责任人应当建立安全保护责任制度，履行下列保护责任：", ["进行日常维护，保护红色文化遗址及其附属设施完整", "保持红色文化遗址原状，不得损毁或者擅自改建、拆除其所依存的建筑物、构筑物及其他设施", "落实防火、防盗、防损害等安全措施，防止事故发生"]⟩
theorem rule_131dc940e8c6_21 (e : Evidence) (k : Nat) (s : String) (h : check_131dc940e8c6_21.items[k]? = some s) :
    (review check_131dc940e8c6_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_131dc940e8c6_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_131dc940e8c6_21 e k s h, applicable check_131dc940e8c6_21 e k s h⟩
example : probes check_131dc940e8c6_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
