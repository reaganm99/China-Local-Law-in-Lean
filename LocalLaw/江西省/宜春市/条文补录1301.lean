import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第十条（节选）　城市公共道路、城市公共绿地、城市河道等公共区域不得划入物业管理区域。
直接禁止行为
-/
def check_a7d2d527fada_10 : Rule := ⟨.direct, "城市公共道路、城市公共绿地、城市河道等公共区域", "", "划入物业管理区域"⟩
theorem rule_a7d2d527fada_10 (e : Evidence) :
    review check_a7d2d527fada_10 e = .conflict ↔ conflictFacts check_a7d2d527fada_10 e :=
  conflict_iff check_a7d2d527fada_10 e
example : tests check_a7d2d527fada_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第四十五条（节选）　物业服务人不得采取停止供水、供电、供热、供气等方式催交物业费。
直接禁止行为
-/
def check_a7d2d527fada_45 : Rule := ⟨.direct, "物业服务人", "", "采取停止供水、供电、供热、供气等方式催交物业费"⟩
theorem rule_a7d2d527fada_45 (e : Evidence) :
    review check_a7d2d527fada_45 e = .conflict ↔ conflictFacts check_a7d2d527fada_45 e :=
  conflict_iff check_a7d2d527fada_45 e
example : tests check_a7d2d527fada_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十六条（节选）　任何单位和个人都不得擅自拆除环境卫生设施或者改变其使用性质；
擅自行为限制
-/
def check_55eb2ab81a46_26 : Rule := ⟨.unilateral, "任何单位和个人都", "擅自", "拆除环境卫生设施或者改变其使用性质"⟩
theorem rule_55eb2ab81a46_26 (e : Evidence) :
    review check_55eb2ab81a46_26 e = .conflict ↔ conflictFacts check_55eb2ab81a46_26 e :=
  conflict_iff check_55eb2ab81a46_26 e
example : tests check_55eb2ab81a46_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第十条（节选）　禁止使用易燃可燃材料作为高层住宅建筑外墙外保温材料。
直接禁止行为
-/
def check_480bd6c2e2fc_10 : Rule := ⟨.direct, "", "", "使用易燃可燃材料作为高层住宅建筑外墙外保温材料"⟩
theorem rule_480bd6c2e2fc_10 (e : Evidence) :
    review check_480bd6c2e2fc_10 e = .conflict ↔ conflictFacts check_480bd6c2e2fc_10 e :=
  conflict_iff check_480bd6c2e2fc_10 e
example : tests check_480bd6c2e2fc_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十三条（节选）　禁止将医疗废物、危险废物、工业固体废物、市政污泥等混入生活垃圾投放。
直接禁止行为
-/
def check_7f6cc3eec192_23 : Rule := ⟨.direct, "", "", "将医疗废物、危险废物、工业固体废物、市政污泥等混入生活垃圾投放"⟩
theorem rule_7f6cc3eec192_23 (e : Evidence) :
    review check_7f6cc3eec192_23 e = .conflict ↔ conflictFacts check_7f6cc3eec192_23 e :=
  conflict_iff check_7f6cc3eec192_23 e
example : tests check_7f6cc3eec192_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十八条（节选）　禁止将已分类投放的生活垃圾混合收集。
直接禁止行为
-/
def check_7f6cc3eec192_28 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集"⟩
theorem rule_7f6cc3eec192_28 (e : Evidence) :
    review check_7f6cc3eec192_28 e = .conflict ↔ conflictFacts check_7f6cc3eec192_28 e :=
  conflict_iff check_7f6cc3eec192_28 e
example : tests check_7f6cc3eec192_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十九条（节选）　禁止将已分类收集的生活垃圾混合运输。
直接禁止行为
-/
def check_7f6cc3eec192_29 : Rule := ⟨.direct, "", "", "将已分类收集的生活垃圾混合运输"⟩
theorem rule_7f6cc3eec192_29 (e : Evidence) :
    review check_7f6cc3eec192_29 e = .conflict ↔ conflictFacts check_7f6cc3eec192_29 e :=
  conflict_iff check_7f6cc3eec192_29 e
example : tests check_7f6cc3eec192_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十一条（节选）　旅游者不得进入非开放区、封闭轮休区或者临时性关闭的景区。
直接禁止行为
-/
def check_18a097ee3813_11 : Rule := ⟨.direct, "旅游者", "", "进入非开放区、封闭轮休区或者临时性关闭的景区"⟩
theorem rule_18a097ee3813_11 (e : Evidence) :
    review check_18a097ee3813_11 e = .conflict ↔ conflictFacts check_18a097ee3813_11 e :=
  conflict_iff check_18a097ee3813_11 e
example : tests check_18a097ee3813_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十三条（节选）　任何单位和个人未经批准不得在宜春明月山景区内开展经营活动。
须事先取得批准
-/
def check_18a097ee3813_13 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "在宜春明月山景区内开展经营活动"⟩
theorem rule_18a097ee3813_13 (e : Evidence) :
    review check_18a097ee3813_13 e = .conflict ↔ conflictFacts check_18a097ee3813_13 e :=
  conflict_iff check_18a097ee3813_13 e
example : tests check_18a097ee3813_13 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
