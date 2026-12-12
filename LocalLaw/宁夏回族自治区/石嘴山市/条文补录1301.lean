import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第八条（节选）　犬只登记证由公安机关统一制作，任何单位和个人不得伪造、变造、或者买卖。
直接禁止行为
-/
def check_cd3283d9c163_8 : Rule := ⟨.direct, "犬只登记证由公安机关统一制作，任何单位和个人", "", "伪造、变造、或者买卖"⟩
theorem rule_cd3283d9c163_8 (e : Evidence) :
    review check_cd3283d9c163_8 e = .conflict ↔ conflictFacts check_cd3283d9c163_8 e :=
  conflict_iff check_cd3283d9c163_8 e
example : tests check_cd3283d9c163_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第二十五条（节选）　禁止在住宅区内从事犬只销售、诊疗、美容、寄养、训练、展览、表演等经营活动。
直接禁止行为
-/
def check_cd3283d9c163_25 : Rule := ⟨.direct, "", "", "在住宅区内从事犬只销售、诊疗、美容、寄养、训练、展览、表演等经营活动"⟩
theorem rule_cd3283d9c163_25 (e : Evidence) :
    review check_cd3283d9c163_25 e = .conflict ↔ conflictFacts check_cd3283d9c163_25 e :=
  conflict_iff check_cd3283d9c163_25 e
example : tests check_cd3283d9c163_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第二十六条（节选）　禁止占用道路、桥梁、人行天桥等公共场所从事犬只经营活动。
直接禁止行为
-/
def check_cd3283d9c163_26 : Rule := ⟨.direct, "", "", "占用道路、桥梁、人行天桥等公共场所从事犬只经营活动"⟩
theorem rule_cd3283d9c163_26 (e : Evidence) :
    review check_cd3283d9c163_26 e = .conflict ↔ conflictFacts check_cd3283d9c163_26 e :=
  conflict_iff check_cd3283d9c163_26 e
example : tests check_cd3283d9c163_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十九条（节选）　不得在城市公园内堆放有毒有害物品及焚烧树叶、废纸等杂物。
直接禁止行为
-/
def check_216f9cbd1eb5_19 : Rule := ⟨.direct, "", "", "在城市公园内堆放有毒有害物品及焚烧树叶、废纸等杂物"⟩
theorem rule_216f9cbd1eb5_19 (e : Evidence) :
    review check_216f9cbd1eb5_19 e = .conflict ↔ conflictFacts check_216f9cbd1eb5_19 e :=
  conflict_iff check_216f9cbd1eb5_19 e
example : tests check_216f9cbd1eb5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十条（节选）　单位或者个人不得擅自改变城市公园内建（构）筑物的用途；
擅自行为限制
-/
def check_216f9cbd1eb5_20 : Rule := ⟨.unilateral, "单位或者个人", "擅自", "改变城市公园内建（构）筑物的用途"⟩
theorem rule_216f9cbd1eb5_20 (e : Evidence) :
    review check_216f9cbd1eb5_20 e = .conflict ↔ conflictFacts check_216f9cbd1eb5_20 e :=
  conflict_iff check_216f9cbd1eb5_20 e
example : tests check_216f9cbd1eb5_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十三条（节选）　不得擅自倾倒、堆放、丢弃、遗撒工业固体废物。
擅自行为限制
-/
def check_5a84f254ab96_23 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放、丢弃、遗撒工业固体废物"⟩
theorem rule_5a84f254ab96_23 (e : Evidence) :
    review check_5a84f254ab96_23 e = .conflict ↔ conflictFacts check_5a84f254ab96_23 e :=
  conflict_iff check_5a84f254ab96_23 e
example : tests check_5a84f254ab96_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第十五条（节选）　禁止在市容和环境卫生管理部门划定的区域以外摆摊设点。
直接禁止行为
-/
def check_049b5ff1637b_15 : Rule := ⟨.direct, "", "", "在市容和环境卫生管理部门划定的区域以外摆摊设点"⟩
theorem rule_049b5ff1637b_15 (e : Evidence) :
    review check_049b5ff1637b_15 e = .conflict ↔ conflictFacts check_049b5ff1637b_15 e :=
  conflict_iff check_049b5ff1637b_15 e
example : tests check_049b5ff1637b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三十条（节选）　禁止在城市绿地内排放污水、倾倒垃圾、焚烧落叶杂物等。
直接禁止行为
-/
def check_049b5ff1637b_30 : Rule := ⟨.direct, "", "", "在城市绿地内排放污水、倾倒垃圾、焚烧落叶杂物等"⟩
theorem rule_049b5ff1637b_30 (e : Evidence) :
    review check_049b5ff1637b_30 e = .conflict ↔ conflictFacts check_049b5ff1637b_30 e :=
  conflict_iff check_049b5ff1637b_30 e
example : tests check_049b5ff1637b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第四十一条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_049b5ff1637b_41 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_049b5ff1637b_41 (e : Evidence) :
    review check_049b5ff1637b_41 e = .conflict ↔ conflictFacts check_049b5ff1637b_41 e :=
  conflict_iff check_049b5ff1637b_41 e
example : tests check_049b5ff1637b_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第十七条（节选）　临时管理规约不得侵害房屋买受人的合法权益。
直接禁止行为
-/
def check_e18d872fbe8c_17 : Rule := ⟨.direct, "临时管理规约", "", "侵害房屋买受人的合法权益"⟩
theorem rule_e18d872fbe8c_17 (e : Evidence) :
    review check_e18d872fbe8c_17 e = .conflict ↔ conflictFacts check_e18d872fbe8c_17 e :=
  conflict_iff check_e18d872fbe8c_17 e
example : tests check_e18d872fbe8c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十二条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_ee218804171f_12 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_ee218804171f_12 (e : Evidence) :
    review check_ee218804171f_12 e = .conflict ↔ conflictFacts check_ee218804171f_12 e :=
  conflict_iff check_ee218804171f_12 e
example : tests check_ee218804171f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
