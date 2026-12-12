import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第八条（节选）　公共绿地建成投入使用后，其主要树种和绿化景观不得随意变更。
直接禁止行为
-/
def check_fb5617368fec_8 : Rule := ⟨.direct, "公共绿地建成投入使用后，其主要树种和绿化景观", "", "随意变更"⟩
theorem rule_fb5617368fec_8 (e : Evidence) :
    review check_fb5617368fec_8 e = .conflict ↔ conflictFacts check_fb5617368fec_8 e :=
  conflict_iff check_fb5617368fec_8 e
example : tests check_fb5617368fec_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十二条（节选）　在城市蓝线范围内禁止从事影响水体空间稳定、危害岸线安全、妨碍行洪及蓄洪的活动。
直接禁止行为
-/
def check_1d6a08926a99_22 : Rule := ⟨.direct, "在城市蓝线范围内", "", "从事影响水体空间稳定、危害岸线安全、妨碍行洪及蓄洪的活动"⟩
theorem rule_1d6a08926a99_22 (e : Evidence) :
    review check_1d6a08926a99_22 e = .conflict ↔ conflictFacts check_1d6a08926a99_22 e :=
  conflict_iff check_1d6a08926a99_22 e
example : tests check_1d6a08926a99_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十三条（节选）　在城市黄线范围内禁止实施损坏城市防洪排涝工程设施或影响城市防洪排涝工程设施安全和正常运转的行为。
直接禁止行为
-/
def check_1d6a08926a99_23 : Rule := ⟨.direct, "在城市黄线范围内", "", "实施损坏城市防洪排涝工程设施或影响城市防洪排涝工程设施安全和正常运转的行为"⟩
theorem rule_1d6a08926a99_23 (e : Evidence) :
    review check_1d6a08926a99_23 e = .conflict ↔ conflictFacts check_1d6a08926a99_23 e :=
  conflict_iff check_1d6a08926a99_23 e
example : tests check_1d6a08926a99_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十七条（节选）　单位和个人不得擅自在公共招贴栏以外区域悬挂、张贴、刻画、喷涂、设置宣传品、标语。
擅自行为限制
-/
def check_0d5594b6f57e_17 : Rule := ⟨.unilateral, "单位和个人", "擅自", "在公共招贴栏以外区域悬挂、张贴、刻画、喷涂、设置宣传品、标语"⟩
theorem rule_0d5594b6f57e_17 (e : Evidence) :
    review check_0d5594b6f57e_17 e = .conflict ↔ conflictFacts check_0d5594b6f57e_17 e :=
  conflict_iff check_0d5594b6f57e_17 e
example : tests check_0d5594b6f57e_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十四条（节选）　禁止单位和个人占用城市道路从事经营性车辆维修、装饰或者清洗作业。
直接禁止行为
-/
def check_0d5594b6f57e_24 : Rule := ⟨.direct, "", "", "单位和个人占用城市道路从事经营性车辆维修、装饰或者清洗作业"⟩
theorem rule_0d5594b6f57e_24 (e : Evidence) :
    review check_0d5594b6f57e_24 e = .conflict ↔ conflictFacts check_0d5594b6f57e_24 e :=
  conflict_iff check_0d5594b6f57e_24 e
example : tests check_0d5594b6f57e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第十五条（节选）　城市建设活动不得破坏历史城区传统格局特征。
直接禁止行为
-/
def check_9db674fea313_15 : Rule := ⟨.direct, "城市建设活动", "", "破坏历史城区传统格局特征"⟩
theorem rule_9db674fea313_15 (e : Evidence) :
    review check_9db674fea313_15 e = .conflict ↔ conflictFacts check_9db674fea313_15 e :=
  conflict_iff check_9db674fea313_15 e
example : tests check_9db674fea313_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第十七条（节选）　历史城区新建建筑物不得破坏以鼓楼为核心构成的十字轴线的走向和视觉通廊。
直接禁止行为
-/
def check_9db674fea313_17 : Rule := ⟨.direct, "历史城区新建建筑物", "", "破坏以鼓楼为核心构成的十字轴线的走向和视觉通廊"⟩
theorem rule_9db674fea313_17 (e : Evidence) :
    review check_9db674fea313_17 e = .conflict ↔ conflictFacts check_9db674fea313_17 e :=
  conflict_iff check_9db674fea313_17 e
example : tests check_9db674fea313_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第十九条（节选）　禁止破坏保护规划确定的历史街巷走向、尺度和传统界面特征。
直接禁止行为
-/
def check_9db674fea313_19 : Rule := ⟨.direct, "", "", "破坏保护规划确定的历史街巷走向、尺度和传统界面特征"⟩
theorem rule_9db674fea313_19 (e : Evidence) :
    review check_9db674fea313_19 e = .conflict ↔ conflictFacts check_9db674fea313_19 e :=
  conflict_iff check_9db674fea313_19 e
example : tests check_9db674fea313_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第二十四条（节选）　禁止擅自在历史城区城址环境保护范围内开挖山体、砍伐树木、破坏植被、填埋水体。
擅自行为限制
-/
def check_9db674fea313_24 : Rule := ⟨.unilateral, "", "擅自", "在历史城区城址环境保护范围内开挖山体、砍伐树木、破坏植被、填埋水体"⟩
theorem rule_9db674fea313_24 (e : Evidence) :
    review check_9db674fea313_24 e = .conflict ↔ conflictFacts check_9db674fea313_24 e :=
  conflict_iff check_9db674fea313_24 e
example : tests check_9db674fea313_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第二十五条（节选）　禁止在地下文物埋藏区保护范围内进行与遗址保护无关的工程建设活动或者其他有损遗址的活动。
直接禁止行为
-/
def check_9db674fea313_25 : Rule := ⟨.direct, "", "", "在地下文物埋藏区保护范围内进行与遗址保护无关的工程建设活动或者其他有损遗址的活动"⟩
theorem rule_9db674fea313_25 (e : Evidence) :
    review check_9db674fea313_25 e = .conflict ↔ conflictFacts check_9db674fea313_25 e :=
  conflict_iff check_9db674fea313_25 e
example : tests check_9db674fea313_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十二条（节选）　不可移动朱子文化遗存实施原址保护，任何单位、组织和个人不得擅自迁移、拆除。
擅自行为限制
-/
def check_e2baa7a7ae66_22 : Rule := ⟨.unilateral, "不可移动朱子文化遗存实施原址保护，任何单位、组织和个人", "擅自", "迁移、拆除"⟩
theorem rule_e2baa7a7ae66_22 (e : Evidence) :
    review check_e2baa7a7ae66_22 e = .conflict ↔ conflictFacts check_e2baa7a7ae66_22 e :=
  conflict_iff check_e2baa7a7ae66_22 e
example : tests check_e2baa7a7ae66_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十九条（节选）　在饮用水水源一级保护区内，禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_a11bec652210_19 : Rule := ⟨.direct, "在饮用水水源一级保护区内，", "", "新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_a11bec652210_19 (e : Evidence) :
    review check_a11bec652210_19 e = .conflict ↔ conflictFacts check_a11bec652210_19 e :=
  conflict_iff check_a11bec652210_19 e
example : tests check_a11bec652210_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十四条（节选）　在饮用水水源一级保护区内，禁止从事网箱养殖、旅游、游泳、垂钓以及便溺、洗涤污物等可能污染饮用水水体的活动。
直接禁止行为
-/
def check_a11bec652210_24 : Rule := ⟨.direct, "在饮用水水源一级保护区内，", "", "从事网箱养殖、旅游、游泳、垂钓以及便溺、洗涤污物等可能污染饮用水水体的活动"⟩
theorem rule_a11bec652210_24 (e : Evidence) :
    review check_a11bec652210_24 e = .conflict ↔ conflictFacts check_a11bec652210_24 e :=
  conflict_iff check_a11bec652210_24 e
example : tests check_a11bec652210_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
