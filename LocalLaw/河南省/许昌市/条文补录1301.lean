import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二十八条（节选）　禁止将雨水管道与污水管道直接连通；
直接禁止行为
-/
def check_27ec65d568d8_28 : Rule := ⟨.direct, "", "", "将雨水管道与污水管道直接连通"⟩
theorem rule_27ec65d568d8_28 (e : Evidence) :
    review check_27ec65d568d8_28 e = .conflict ↔ conflictFacts check_27ec65d568d8_28 e :=
  conflict_iff check_27ec65d568d8_28 e
example : tests check_27ec65d568d8_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三十六条（节选）　禁止向水体排放或者倾倒污水、废油、垃圾等污染物、废弃物。
直接禁止行为
-/
def check_27ec65d568d8_36 : Rule := ⟨.direct, "", "", "向水体排放或者倾倒污水、废油、垃圾等污染物、废弃物"⟩
theorem rule_27ec65d568d8_36 (e : Evidence) :
    review check_27ec65d568d8_36 e = .conflict ↔ conflictFacts check_27ec65d568d8_36 e :=
  conflict_iff check_27ec65d568d8_36 e
example : tests check_27ec65d568d8_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第十二条（节选）　第三方评价机构作出的影响评价报告不得通过改变项目建设用地范围之外的现状建筑、路网布局、交通组织方式等满足项目需求。
直接禁止行为
-/
def check_751fefcb07a5_12 : Rule := ⟨.direct, "第三方评价机构作出的影响评价报告", "", "通过改变项目建设用地范围之外的现状建筑、路网布局、交通组织方式等满足项目需求"⟩
theorem rule_751fefcb07a5_12 (e : Evidence) :
    review check_751fefcb07a5_12 e = .conflict ↔ conflictFacts check_751fefcb07a5_12 e :=
  conflict_iff check_751fefcb07a5_12 e
example : tests check_751fefcb07a5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十五条（节选）　在城市主要街道临街建筑物的平台、外走廊、阳台外、窗外，不得堆放、吊挂有碍市容或者危及安全的物品；
直接禁止行为
-/
def check_9835f3a0e0aa_15 : Rule := ⟨.direct, "在城市主要街道临街建筑物的平台、外走廊、阳台外、窗外，", "", "堆放、吊挂有碍市容或者危及安全的物品"⟩
theorem rule_9835f3a0e0aa_15 (e : Evidence) :
    review check_9835f3a0e0aa_15 e = .conflict ↔ conflictFacts check_9835f3a0e0aa_15 e :=
  conflict_iff check_9835f3a0e0aa_15 e
example : tests check_9835f3a0e0aa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十三条（节选）　城市新建、改建、扩建工程项目，不得降低城市规划确定的绿地率。
直接禁止行为
-/
def check_a4212af67cb9_13 : Rule := ⟨.direct, "城市新建、改建、扩建工程项目，", "", "降低城市规划确定的绿地率"⟩
theorem rule_a4212af67cb9_13 (e : Evidence) :
    review check_a4212af67cb9_13 e = .conflict ↔ conflictFacts check_a4212af67cb9_13 e :=
  conflict_iff check_a4212af67cb9_13 e
example : tests check_a4212af67cb9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第二十条（节选）　城市绿地内配套建设的公共建筑、设施，不得擅自扩建或者改变性质和用途。
擅自行为限制
-/
def check_a4212af67cb9_20 : Rule := ⟨.unilateral, "城市绿地内配套建设的公共建筑、设施，", "擅自", "扩建或者改变性质和用途"⟩
theorem rule_a4212af67cb9_20 (e : Evidence) :
    review check_a4212af67cb9_20 e = .conflict ↔ conflictFacts check_a4212af67cb9_20 e :=
  conflict_iff check_a4212af67cb9_20 e
example : tests check_a4212af67cb9_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十七条（节选）　夏季每日二十一时至次日六时、冬季每日二十一时至次日七时，禁止进行以上产生噪声的文体活动。
直接禁止行为
-/
def check_f5baf8e9b95c_17 : Rule := ⟨.direct, "夏季每日二十一时至次日六时、冬季每日二十一时至次日七时，", "", "进行以上产生噪声的文体活动"⟩
theorem rule_f5baf8e9b95c_17 (e : Evidence) :
    review check_f5baf8e9b95c_17 e = .conflict ↔ conflictFacts check_f5baf8e9b95c_17 e :=
  conflict_iff check_f5baf8e9b95c_17 e
example : tests check_f5baf8e9b95c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十八条（节选）　办公场所不得使用一次性水杯。
直接禁止行为
-/
def check_f5baf8e9b95c_18 : Rule := ⟨.direct, "办公场所", "", "使用一次性水杯"⟩
theorem rule_f5baf8e9b95c_18 (e : Evidence) :
    review check_f5baf8e9b95c_18 e = .conflict ↔ conflictFacts check_f5baf8e9b95c_18 e :=
  conflict_iff check_f5baf8e9b95c_18 e
example : tests check_f5baf8e9b95c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十九条（节选）　机动车、非道路移动机械所有人不得以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车、非道路移动机械排放检验。
直接禁止行为
-/
def check_52e7d72d2274_19 : Rule := ⟨.direct, "机动车、非道路移动机械所有人", "", "以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车、非道路移动机械排放检验"⟩
theorem rule_52e7d72d2274_19 (e : Evidence) :
    review check_52e7d72d2274_19 e = .conflict ↔ conflictFacts check_52e7d72d2274_19 e :=
  conflict_iff check_52e7d72d2274_19 e
example : tests check_52e7d72d2274_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十条（节选）　禁止生产、销售侵犯注册商标权、专利权和著作权的钧瓷产品。
直接禁止行为
-/
def check_947351cf4aa2_20 : Rule := ⟨.direct, "", "", "生产、销售侵犯注册商标权、专利权和著作权的钧瓷产品"⟩
theorem rule_947351cf4aa2_20 (e : Evidence) :
    review check_947351cf4aa2_20 e = .conflict ↔ conflictFacts check_947351cf4aa2_20 e :=
  conflict_iff check_947351cf4aa2_20 e
example : tests check_947351cf4aa2_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十四条（节选）　热生产企业、热经营企业不得擅自提高供热价格。
擅自行为限制
-/
def check_c1de39ad20a4_24 : Rule := ⟨.unilateral, "热生产企业、热经营企业", "擅自", "提高供热价格"⟩
theorem rule_c1de39ad20a4_24 (e : Evidence) :
    review check_c1de39ad20a4_24 e = .conflict ↔ conflictFacts check_c1de39ad20a4_24 e :=
  conflict_iff check_c1de39ad20a4_24 e
example : tests check_c1de39ad20a4_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
