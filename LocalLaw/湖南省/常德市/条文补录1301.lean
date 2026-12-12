import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十七条（节选）　中心城区范围内不得建设生活垃圾填埋场。
直接禁止行为
-/
def check_9be2a5f6bec0_17 : Rule := ⟨.direct, "中心城区范围内", "", "建设生活垃圾填埋场"⟩
theorem rule_9be2a5f6bec0_17 (e : Evidence) :
    review check_9be2a5f6bec0_17 e = .conflict ↔ conflictFacts check_9be2a5f6bec0_17 e :=
  conflict_iff check_9be2a5f6bec0_17 e
example : tests check_9be2a5f6bec0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十八条（节选）　中心城区范围内禁止设立畜禽养殖场和养殖小区。
直接禁止行为
-/
def check_9be2a5f6bec0_18 : Rule := ⟨.direct, "中心城区范围内", "", "设立畜禽养殖场和养殖小区"⟩
theorem rule_9be2a5f6bec0_18 (e : Evidence) :
    review check_9be2a5f6bec0_18 e = .conflict ↔ conflictFacts check_9be2a5f6bec0_18 e :=
  conflict_iff check_9be2a5f6bec0_18 e
example : tests check_9be2a5f6bec0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第五条（节选）　在风道内不得新建高于二十米的建筑。
直接禁止行为
-/
def check_cb3c27fdc79d_5 : Rule := ⟨.direct, "在风道内", "", "新建高于二十米的建筑"⟩
theorem rule_cb3c27fdc79d_5 (e : Evidence) :
    review check_cb3c27fdc79d_5 e = .conflict ↔ conflictFacts check_cb3c27fdc79d_5 e :=
  conflict_iff check_cb3c27fdc79d_5 e
example : tests check_cb3c27fdc79d_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第十三条（节选）　在居民住宅楼、未配套建设专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内，不得从事产生油烟、异味、废气的餐饮服务。
直接禁止行为
-/
def check_cb3c27fdc79d_13 : Rule := ⟨.direct, "在居民住宅楼、未配套建设专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内，", "", "从事产生油烟、异味、废气的餐饮服务"⟩
theorem rule_cb3c27fdc79d_13 (e : Evidence) :
    review check_cb3c27fdc79d_13 e = .conflict ↔ conflictFacts check_cb3c27fdc79d_13 e :=
  conflict_iff check_cb3c27fdc79d_13 e
example : tests check_cb3c27fdc79d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十一条（节选）　禁止在室内公共场所、工作场所的非吸烟区和中小学校、幼儿园、托儿所等未成年人活动的场所以及医院诊疗区、电梯、公共交通工具内吸烟。
直接禁止行为
-/
def check_4abf8979d4ce_11 : Rule := ⟨.direct, "", "", "在室内公共场所、工作场所的非吸烟区和中小学校、幼儿园、托儿所等未成年人活动的场所以及医院诊疗区、电梯、公共交通工具内吸烟"⟩
theorem rule_4abf8979d4ce_11 (e : Evidence) :
    review check_4abf8979d4ce_11 e = .conflict ↔ conflictFacts check_4abf8979d4ce_11 e :=
  conflict_iff check_4abf8979d4ce_11 e
example : tests check_4abf8979d4ce_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
