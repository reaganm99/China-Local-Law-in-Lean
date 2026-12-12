import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第十二条（节选）　禁止占用、堵塞、封闭出租屋的疏散通道、安全出口。
直接禁止行为
-/
def check_acdd724711be_12 : Rule := ⟨.direct, "", "", "占用、堵塞、封闭出租屋的疏散通道、安全出口"⟩
theorem rule_acdd724711be_12 (e : Evidence) :
    review check_acdd724711be_12 e = .conflict ↔ conflictFacts check_acdd724711be_12 e :=
  conflict_iff check_acdd724711be_12 e
example : tests check_acdd724711be_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_3fd52927ae36_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_3fd52927ae36_4 (e : Evidence) :
    review check_3fd52927ae36_4 e = .conflict ↔ conflictFacts check_3fd52927ae36_4 e :=
  conflict_iff check_3fd52927ae36_4 e
example : tests check_3fd52927ae36_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第二十四条（节选）　经营人不得擅自超出门、窗、外墙进行店外经营、作业或者摆设商品、桌椅、广告牌等物品。
擅自行为限制
-/
def check_d5a316941c3b_24 : Rule := ⟨.unilateral, "经营人", "擅自", "超出门、窗、外墙进行店外经营、作业或者摆设商品、桌椅、广告牌等物品"⟩
theorem rule_d5a316941c3b_24 (e : Evidence) :
    review check_d5a316941c3b_24 e = .conflict ↔ conflictFacts check_d5a316941c3b_24 e :=
  conflict_iff check_d5a316941c3b_24 e
example : tests check_d5a316941c3b_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第二十六条（节选）　在城市道路上空、公共场所以及楼宇之间不得擅自新设架空管线。
擅自行为限制
-/
def check_d5a316941c3b_26 : Rule := ⟨.unilateral, "在城市道路上空、公共场所以及楼宇之间", "擅自", "新设架空管线"⟩
theorem rule_d5a316941c3b_26 (e : Evidence) :
    review check_d5a316941c3b_26 e = .conflict ↔ conflictFacts check_d5a316941c3b_26 e :=
  conflict_iff check_d5a316941c3b_26 e
example : tests check_d5a316941c3b_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十三条（节选）　居民饲养猫、狗等宠物不得影响环境卫生。
直接禁止行为
-/
def check_d5a316941c3b_33 : Rule := ⟨.direct, "居民饲养猫、狗等宠物", "", "影响环境卫生"⟩
theorem rule_d5a316941c3b_33 (e : Evidence) :
    review check_d5a316941c3b_33 e = .conflict ↔ conflictFacts check_d5a316941c3b_33 e :=
  conflict_iff check_d5a316941c3b_33 e
example : tests check_d5a316941c3b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十六条（节选）　建筑外立面改造施工，不得发包给不具备相应资质、资格的单位和个人。
直接禁止行为
-/
def check_46c3ea00d35f_16 : Rule := ⟨.direct, "建筑外立面改造施工，", "", "发包给不具备相应资质、资格的单位和个人"⟩
theorem rule_46c3ea00d35f_16 (e : Evidence) :
    review check_46c3ea00d35f_16 e = .conflict ↔ conflictFacts check_46c3ea00d35f_16 e :=
  conflict_iff check_46c3ea00d35f_16 e
example : tests check_46c3ea00d35f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第二十条（节选）　山体修复不得对周边区域的生态环境造成新的破坏。
直接禁止行为
-/
def check_9579775e6cac_20 : Rule := ⟨.direct, "山体修复", "", "对周边区域的生态环境造成新的破坏"⟩
theorem rule_9579775e6cac_20 (e : Evidence) :
    review check_9579775e6cac_20 e = .conflict ↔ conflictFacts check_9579775e6cac_20 e :=
  conflict_iff check_9579775e6cac_20 e
example : tests check_9579775e6cac_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十条（节选）　禁设区内不得设置任何户外广告设施。
直接禁止行为
-/
def check_4b2525276af1_10 : Rule := ⟨.direct, "禁设区内", "", "设置任何户外广告设施"⟩
theorem rule_4b2525276af1_10 (e : Evidence) :
    review check_4b2525276af1_10 e = .conflict ↔ conflictFacts check_4b2525276af1_10 e :=
  conflict_iff check_4b2525276af1_10 e
example : tests check_4b2525276af1_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十三条（节选）　禁止露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_03891d383d89_23 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_03891d383d89_23 (e : Evidence) :
    review check_03891d383d89_23 e = .conflict ↔ conflictFacts check_03891d383d89_23 e :=
  conflict_iff check_03891d383d89_23 e
example : tests check_03891d383d89_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十九条（节选）　证明商标注册人不得拒绝办理手续。
直接禁止行为
-/
def check_ff05701a1763_19 : Rule := ⟨.direct, "证明商标注册人", "", "拒绝办理手续"⟩
theorem rule_ff05701a1763_19 (e : Evidence) :
    review check_ff05701a1763_19 e = .conflict ↔ conflictFacts check_ff05701a1763_19 e :=
  conflict_iff check_ff05701a1763_19 e
example : tests check_ff05701a1763_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第七条（节选）　禁止销售拼装、非法加装或者改装的电动自行车。
直接禁止行为
-/
def check_0ad1a04685be_7 : Rule := ⟨.direct, "", "", "销售拼装、非法加装或者改装的电动自行车"⟩
theorem rule_0ad1a04685be_7 (e : Evidence) :
    review check_0ad1a04685be_7 e = .conflict ↔ conflictFacts check_0ad1a04685be_7 e :=
  conflict_iff check_0ad1a04685be_7 e
example : tests check_0ad1a04685be_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第十三条（节选）　禁止伪造、变造电动自行车行驶证、号牌或者使用伪造、变造的电动自行车行驶证、号牌。
直接禁止行为
-/
def check_0ad1a04685be_13 : Rule := ⟨.direct, "", "", "伪造、变造电动自行车行驶证、号牌或者使用伪造、变造的电动自行车行驶证、号牌"⟩
theorem rule_0ad1a04685be_13 (e : Evidence) :
    review check_0ad1a04685be_13 e = .conflict ↔ conflictFacts check_0ad1a04685be_13 e :=
  conflict_iff check_0ad1a04685be_13 e
example : tests check_0ad1a04685be_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
