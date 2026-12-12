import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十七条（节选）　任何组织和个人不得有下列影响村容村貌和环境卫生的行为：（一）在道路、建（构）筑物、树木以及其他设施上擅自涂写、刻画和张贴广告、墙报、标语、海报等宣传品；（二）占用道路、广场等公共场地堆放物料；（三）侵占损毁公共绿地、广场、道路及其配套设施等；（四）在垃圾收集容器内焚烧垃圾、秸秆、树叶等废弃物；（五）随意排放、倾倒厕所粪污、生活污水等；（六）违规搭建生产生活用房和畜禽养殖棚圈等建筑物；（七）其他影响村容村貌的行为。
逐项禁令核对
-/
def check_23f7c63f326b_27 : Rule := ⟨.prohibition, "任何组织和个人不得有下列影响村容村貌和环境卫生的行为：", ["在道路、建（构）筑物、树木以及其他设施上擅自涂写、刻画和张贴广告、墙报、标语、海报等宣传品", "占用道路、广场等公共场地堆放物料", "侵占损毁公共绿地、广场、道路及其配套设施等", "在垃圾收集容器内焚烧垃圾、秸秆、树叶等废弃物", "随意排放、倾倒厕所粪污、生活污水等", "违规搭建生产生活用房和畜禽养殖棚圈等建筑物", "其他影响村容村貌的行为"]⟩
theorem rule_23f7c63f326b_27 (e : Evidence) (k : Nat) (s : String) (h : check_23f7c63f326b_27.items[k]? = some s) :
    (review check_23f7c63f326b_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23f7c63f326b_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_23f7c63f326b_27 e k s h, applicable check_23f7c63f326b_27 e k s h⟩
example : probes check_23f7c63f326b_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十九条（节选）　任何组织和个人不得有下列影响垃圾治理的行为：（一）在非指定地点堆放、弃置、倾倒垃圾；（二）城镇生活垃圾、建筑垃圾等向指定场所以外的乡村转移、倾倒、填埋或者跨旗（市、区）行政区域倾倒、填埋；（三）擅自拆除、迁移、改建、停用乡村生活垃圾收集、转运、处置设施、场所或者改变其用途；（四）其他影响垃圾治理的行为。
逐项禁令核对
-/
def check_23f7c63f326b_39 : Rule := ⟨.prohibition, "任何组织和个人不得有下列影响垃圾治理的行为：", ["在非指定地点堆放、弃置、倾倒垃圾", "城镇生活垃圾、建筑垃圾等向指定场所以外的乡村转移、倾倒、填埋或者跨旗（市、区）行政区域倾倒、填埋", "擅自拆除、迁移、改建、停用乡村生活垃圾收集、转运、处置设施、场所或者改变其用途", "其他影响垃圾治理的行为"]⟩
theorem rule_23f7c63f326b_39 (e : Evidence) (k : Nat) (s : String) (h : check_23f7c63f326b_39.items[k]? = some s) :
    (review check_23f7c63f326b_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23f7c63f326b_39 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_23f7c63f326b_39 e k s h, applicable check_23f7c63f326b_39 e k s h⟩
example : probes check_23f7c63f326b_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十一条（节选）　任何组织和个人不得有下列影响生活污水治理的行为：（一）向河道、湖泊、水库、沟渠等直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；（二）向公共场所、街道倾倒生活污水；（三）损毁污水管网或者污水处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；（四）其他影响生活污水治理的行为。
逐项禁令核对
-/
def check_23f7c63f326b_41 : Rule := ⟨.prohibition, "任何组织和个人不得有下列影响生活污水治理的行为：", ["向河道、湖泊、水库、沟渠等直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物", "向公共场所、街道倾倒生活污水", "损毁污水管网或者污水处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物", "其他影响生活污水治理的行为"]⟩
theorem rule_23f7c63f326b_41 (e : Evidence) (k : Nat) (s : String) (h : check_23f7c63f326b_41.items[k]? = some s) :
    (review check_23f7c63f326b_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23f7c63f326b_41 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_23f7c63f326b_41 e k s h, applicable check_23f7c63f326b_41 e k s h⟩
example : probes check_23f7c63f326b_41 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第十六条（节选）　非物质文化遗产代表性传承人依法享有下列权利：（一）取得开展传承、传播或者其他活动相应的报酬；（二）参加各级文化主管部门组织的培训、对外交流等活动；（三）选择学徒和传承方式；（四）从国家机关或者社会组织获得帮助和支持；（五）开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动；（六）其他与非物质文化遗产保护传承有关的权利。
逐项权利核对
-/
def check_091e3df74af0_16 : Rule := ⟨.right, "非物质文化遗产代表性传承人依法享有下列权利：", ["取得开展传承、传播或者其他活动相应的报酬", "参加各级文化主管部门组织的培训、对外交流等活动", "选择学徒和传承方式", "从国家机关或者社会组织获得帮助和支持", "开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动", "其他与非物质文化遗产保护传承有关的权利"]⟩
theorem rule_091e3df74af0_16 (e : Evidence) (k : Nat) (s : String) (h : check_091e3df74af0_16.items[k]? = some s) :
    (review check_091e3df74af0_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_091e3df74af0_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_091e3df74af0_16 e k s h, applicable check_091e3df74af0_16 e k s h⟩
example : probes check_091e3df74af0_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
