import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十六条（节选）　其他任何单位和个人不得擅自设置、占用、撤除停车泊位。
擅自行为限制
-/
def check_8c7b31f3f7b5_16 : Rule := ⟨.unilateral, "其他任何单位和个人", "擅自", "设置、占用、撤除停车泊位"⟩
theorem rule_8c7b31f3f7b5_16 (e : Evidence) :
    review check_8c7b31f3f7b5_16 e = .conflict ↔ conflictFacts check_8c7b31f3f7b5_16 e :=
  conflict_iff check_8c7b31f3f7b5_16 e
example : tests check_8c7b31f3f7b5_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第二十三条（节选）　主要街道和重点区域上空不得新建架空管线设施。
直接禁止行为
-/
def check_8c7b31f3f7b5_23 : Rule := ⟨.direct, "主要街道和重点区域上空", "", "新建架空管线设施"⟩
theorem rule_8c7b31f3f7b5_23 (e : Evidence) :
    review check_8c7b31f3f7b5_23 e = .conflict ↔ conflictFacts check_8c7b31f3f7b5_23 e :=
  conflict_iff check_8c7b31f3f7b5_23 e
example : tests check_8c7b31f3f7b5_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第六条（节选）　禁止将遗体土葬。
直接禁止行为
-/
def check_2015f1aeed8e_6 : Rule := ⟨.direct, "", "", "将遗体土葬"⟩
theorem rule_2015f1aeed8e_6 (e : Evidence) :
    review check_2015f1aeed8e_6 e = .conflict ↔ conflictFacts check_2015f1aeed8e_6 e :=
  conflict_iff check_2015f1aeed8e_6 e
example : tests check_2015f1aeed8e_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十三条（节选）　不得改变墓碑材质、形状、朝向、宽度和厚度等。
直接禁止行为
-/
def check_2015f1aeed8e_13 : Rule := ⟨.direct, "", "", "改变墓碑材质、形状、朝向、宽度和厚度等"⟩
theorem rule_2015f1aeed8e_13 (e : Evidence) :
    review check_2015f1aeed8e_13 e = .conflict ↔ conflictFacts check_2015f1aeed8e_13 e :=
  conflict_iff check_2015f1aeed8e_13 e
example : tests check_2015f1aeed8e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第二十五条（节选）　公益性公墓和公益性骨灰堂管理者不得收取墓位、骨灰安放格位使用费。
直接禁止行为
-/
def check_2015f1aeed8e_25 : Rule := ⟨.direct, "公益性公墓和公益性骨灰堂管理者", "", "收取墓位、骨灰安放格位使用费"⟩
theorem rule_2015f1aeed8e_25 (e : Evidence) :
    review check_2015f1aeed8e_25 e = .conflict ↔ conflictFacts check_2015f1aeed8e_25 e :=
  conflict_iff check_2015f1aeed8e_25 e
example : tests check_2015f1aeed8e_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第三十三条（节选）　禁止制造、销售封建迷信丧葬用品。
直接禁止行为
-/
def check_2015f1aeed8e_33 : Rule := ⟨.direct, "", "", "制造、销售封建迷信丧葬用品"⟩
theorem rule_2015f1aeed8e_33 (e : Evidence) :
    review check_2015f1aeed8e_33 e = .conflict ↔ conflictFacts check_2015f1aeed8e_33 e :=
  conflict_iff check_2015f1aeed8e_33 e
example : tests check_2015f1aeed8e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十条（节选）　禁止企事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水库水体排放废水、污水。
直接禁止行为
-/
def check_63b72d68c5c6_20 : Rule := ⟨.direct, "", "", "企事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水库水体排放废水、污水"⟩
theorem rule_63b72d68c5c6_20 (e : Evidence) :
    review check_63b72d68c5c6_20 e = .conflict ↔ conflictFacts check_63b72d68c5c6_20 e :=
  conflict_iff check_63b72d68c5c6_20 e
example : tests check_63b72d68c5c6_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十四条（节选）　旅游者不得进入非开放区、封闭轮休区或者临时性关闭的景区。
直接禁止行为
-/
def check_1c5f80e3536d_14 : Rule := ⟨.direct, "旅游者", "", "进入非开放区、封闭轮休区或者临时性关闭的景区"⟩
theorem rule_1c5f80e3536d_14 (e : Evidence) :
    review check_1c5f80e3536d_14 e = .conflict ↔ conflictFacts check_1c5f80e3536d_14 e :=
  conflict_iff check_1c5f80e3536d_14 e
example : tests check_1c5f80e3536d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
