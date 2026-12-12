import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五十二条（节选）　会议主持人宣布议案交付表决后，常务委员会组成人员不得再对该议案发表意见。
直接禁止行为
-/
def check_b1cd00625b3f_52 : Rule := ⟨.direct, "会议主持人宣布议案交付表决后，常务委员会组成人员", "", "再对该议案发表意见"⟩
theorem rule_b1cd00625b3f_52 (e : Evidence) :
    review check_b1cd00625b3f_52 e = .conflict ↔ conflictFacts check_b1cd00625b3f_52 e :=
  conflict_iff check_b1cd00625b3f_52 e
example : tests check_b1cd00625b3f_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十六条（节选）　围挡外侧不得堆放材料、机具和废弃物；
直接禁止行为
-/
def check_0667f4dd3dec_16 : Rule := ⟨.direct, "围挡外侧", "", "堆放材料、机具和废弃物"⟩
theorem rule_0667f4dd3dec_16 (e : Evidence) :
    review check_0667f4dd3dec_16 e = .conflict ↔ conflictFacts check_0667f4dd3dec_16 e :=
  conflict_iff check_0667f4dd3dec_16 e
example : tests check_0667f4dd3dec_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十三条（节选）　城市道路两侧和公共场地周围门店经营者，不得在门头、橱窗上乱贴乱画。
直接禁止行为
-/
def check_0667f4dd3dec_23 : Rule := ⟨.direct, "城市道路两侧和公共场地周围门店经营者，", "", "在门头、橱窗上乱贴乱画"⟩
theorem rule_0667f4dd3dec_23 (e : Evidence) :
    review check_0667f4dd3dec_23 e = .conflict ↔ conflictFacts check_0667f4dd3dec_23 e :=
  conflict_iff check_0667f4dd3dec_23 e
example : tests check_0667f4dd3dec_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十四条（节选）　禁止利用护栏、路牌、广告牌、杆线、树木、绿篱、草坪、花坛、墙体等设施或者场地吊挂物品、晾晒衣物、拉搭线缆。
直接禁止行为
-/
def check_0667f4dd3dec_24 : Rule := ⟨.direct, "", "", "利用护栏、路牌、广告牌、杆线、树木、绿篱、草坪、花坛、墙体等设施或者场地吊挂物品、晾晒衣物、拉搭线缆"⟩
theorem rule_0667f4dd3dec_24 (e : Evidence) :
    review check_0667f4dd3dec_24 e = .conflict ↔ conflictFacts check_0667f4dd3dec_24 e :=
  conflict_iff check_0667f4dd3dec_24 e
example : tests check_0667f4dd3dec_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三十四条（节选）　禁止在城市水域以及周边倾倒工业废渣、垃圾、油类等废弃物、污染物；
直接禁止行为
-/
def check_0667f4dd3dec_34 : Rule := ⟨.direct, "", "", "在城市水域以及周边倾倒工业废渣、垃圾、油类等废弃物、污染物"⟩
theorem rule_0667f4dd3dec_34 (e : Evidence) :
    review check_0667f4dd3dec_34 e = .conflict ↔ conflictFacts check_0667f4dd3dec_34 e :=
  conflict_iff check_0667f4dd3dec_34 e
example : tests check_0667f4dd3dec_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十六条（节选）　禁止在城市主要街道、重点区域焚烧祭祀品。
直接禁止行为
-/
def check_0667f4dd3dec_46 : Rule := ⟨.direct, "", "", "在城市主要街道、重点区域焚烧祭祀品"⟩
theorem rule_0667f4dd3dec_46 (e : Evidence) :
    review check_0667f4dd3dec_46 e = .conflict ↔ conflictFacts check_0667f4dd3dec_46 e :=
  conflict_iff check_0667f4dd3dec_46 e
example : tests check_0667f4dd3dec_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十九条（节选）　禁止将落叶、垃圾、冰雪以及其他废弃物扫入下水道或者抛撒到绿地、花坛等处。
直接禁止行为
-/
def check_0667f4dd3dec_49 : Rule := ⟨.direct, "", "", "将落叶、垃圾、冰雪以及其他废弃物扫入下水道或者抛撒到绿地、花坛等处"⟩
theorem rule_0667f4dd3dec_49 (e : Evidence) :
    review check_0667f4dd3dec_49 e = .conflict ↔ conflictFacts check_0667f4dd3dec_49 e :=
  conflict_iff check_0667f4dd3dec_49 e
example : tests check_0667f4dd3dec_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五十一条（节选）　单位和个人不得随意倾倒、抛撒或者堆放生活垃圾。
直接禁止行为
-/
def check_0667f4dd3dec_51 : Rule := ⟨.direct, "单位和个人", "", "随意倾倒、抛撒或者堆放生活垃圾"⟩
theorem rule_0667f4dd3dec_51 (e : Evidence) :
    review check_0667f4dd3dec_51 e = .conflict ↔ conflictFacts check_0667f4dd3dec_51 e :=
  conflict_iff check_0667f4dd3dec_51 e
example : tests check_0667f4dd3dec_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五十二条（节选）　单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾。
直接禁止行为
-/
def check_0667f4dd3dec_52 : Rule := ⟨.direct, "单位和个人", "", "随意倾倒、抛撒或者堆放建筑垃圾"⟩
theorem rule_0667f4dd3dec_52 (e : Evidence) :
    review check_0667f4dd3dec_52 e = .conflict ↔ conflictFacts check_0667f4dd3dec_52 e :=
  conflict_iff check_0667f4dd3dec_52 e
example : tests check_0667f4dd3dec_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五十三条（节选）　单位和个人不得擅自减免城市生活垃圾处理费。
擅自行为限制
-/
def check_0667f4dd3dec_53 : Rule := ⟨.unilateral, "单位和个人", "擅自", "减免城市生活垃圾处理费"⟩
theorem rule_0667f4dd3dec_53 (e : Evidence) :
    review check_0667f4dd3dec_53 e = .conflict ↔ conflictFacts check_0667f4dd3dec_53 e :=
  conflict_iff check_0667f4dd3dec_53 e
example : tests check_0667f4dd3dec_53 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
