import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十一条（节选）　市民不得在城市道路、住宅小区的公共区域搭设灵棚、停放遗体、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品。
直接禁止行为
-/
def check_48202f8019e7_41 : Rule := ⟨.direct, "市民", "", "在城市道路、住宅小区的公共区域搭设灵棚、停放遗体、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品"⟩
theorem rule_48202f8019e7_41 (e : Evidence) :
    review check_48202f8019e7_41 e = .conflict ↔ conflictFacts check_48202f8019e7_41 e :=
  conflict_iff check_48202f8019e7_41 e
example : tests check_48202f8019e7_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十二条（节选）　在风景区和风景协调区内，不得建设破坏视线走廊和自然景观、污染环境、妨碍游览的建筑物、构筑物及其他设施。
直接禁止行为
-/
def check_44669932dc69_12 : Rule := ⟨.direct, "在风景区和风景协调区内，", "", "建设破坏视线走廊和自然景观、污染环境、妨碍游览的建筑物、构筑物及其他设施"⟩
theorem rule_44669932dc69_12 (e : Evidence) :
    review check_44669932dc69_12 e = .conflict ↔ conflictFacts check_44669932dc69_12 e :=
  conflict_iff check_44669932dc69_12 e
example : tests check_44669932dc69_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十五条（节选）　禁止擅自进入未开发开放区域进行游览、探险等影响风景区资源安全和人身安全的活动。
擅自行为限制
-/
def check_44669932dc69_25 : Rule := ⟨.unilateral, "", "擅自", "进入未开发开放区域进行游览、探险等影响风景区资源安全和人身安全的活动"⟩
theorem rule_44669932dc69_25 (e : Evidence) :
    review check_44669932dc69_25 e = .conflict ↔ conflictFacts check_44669932dc69_25 e :=
  conflict_iff check_44669932dc69_25 e
example : tests check_44669932dc69_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十七条（节选）　风景区内禁止私埋乱葬、修坟立碑。
直接禁止行为
-/
def check_44669932dc69_27 : Rule := ⟨.direct, "风景区内", "", "私埋乱葬、修坟立碑"⟩
theorem rule_44669932dc69_27 (e : Evidence) :
    review check_44669932dc69_27 e = .conflict ↔ conflictFacts check_44669932dc69_27 e :=
  conflict_iff check_44669932dc69_27 e
example : tests check_44669932dc69_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十八条（节选）　不得破坏生态环境；
直接禁止行为
-/
def check_ceaa559ef4f6_18 : Rule := ⟨.direct, "", "", "破坏生态环境"⟩
theorem rule_ceaa559ef4f6_18 (e : Evidence) :
    review check_ceaa559ef4f6_18 e = .conflict ↔ conflictFacts check_ceaa559ef4f6_18 e :=
  conflict_iff check_ceaa559ef4f6_18 e
example : tests check_ceaa559ef4f6_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第十三条（节选）　禁止在灌区饮用水水源保护区渠道内设置排污口。
直接禁止行为
-/
def check_0ce4f9a2b610_13 : Rule := ⟨.direct, "", "", "在灌区饮用水水源保护区渠道内设置排污口"⟩
theorem rule_0ce4f9a2b610_13 (e : Evidence) :
    review check_0ce4f9a2b610_13 e = .conflict ↔ conflictFacts check_0ce4f9a2b610_13 e :=
  conflict_iff check_0ce4f9a2b610_13 e
example : tests check_0ce4f9a2b610_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
