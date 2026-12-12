import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十七条（节选）　不得侵犯相邻住户的合法权益。
直接禁止行为
-/
def check_ae0edef0af31_17 : Rule := ⟨.direct, "", "", "侵犯相邻住户的合法权益"⟩
theorem rule_ae0edef0af31_17 (e : Evidence) :
    review check_ae0edef0af31_17 e = .conflict ↔ conflictFacts check_ae0edef0af31_17 e :=
  conflict_iff check_ae0edef0af31_17 e
example : tests check_ae0edef0af31_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十三条（节选）　禁止饲养危险犬只。
直接禁止行为
-/
def check_e46247ea50f9_13 : Rule := ⟨.direct, "", "", "饲养危险犬只"⟩
theorem rule_e46247ea50f9_13 (e : Evidence) :
    review check_e46247ea50f9_13 e = .conflict ↔ conflictFacts check_e46247ea50f9_13 e :=
  conflict_iff check_e46247ea50f9_13 e
example : tests check_e46247ea50f9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_28ac0bec9152_30 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_28ac0bec9152_30 (e : Evidence) :
    review check_28ac0bec9152_30 e = .conflict ↔ conflictFacts check_28ac0bec9152_30 e :=
  conflict_iff check_28ac0bec9152_30 e
example : tests check_28ac0bec9152_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十四条（节选）　摩托车、电动摩托车、助力车不得加装伞具。
直接禁止行为
-/
def check_28ac0bec9152_34 : Rule := ⟨.direct, "摩托车、电动摩托车、助力车", "", "加装伞具"⟩
theorem rule_28ac0bec9152_34 (e : Evidence) :
    review check_28ac0bec9152_34 e = .conflict ↔ conflictFacts check_28ac0bec9152_34 e :=
  conflict_iff check_28ac0bec9152_34 e
example : tests check_28ac0bec9152_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十八条（节选）　办理丧事和进行祭奠活动，不得在城市道路等公共场所、住宅小区等物业共用部位搭设灵棚、停放遗体、打鼓奏乐、抛撒冥纸、焚烧祭品。
直接禁止行为
-/
def check_28ac0bec9152_38 : Rule := ⟨.direct, "办理丧事和进行祭奠活动，", "", "在城市道路等公共场所、住宅小区等物业共用部位搭设灵棚、停放遗体、打鼓奏乐、抛撒冥纸、焚烧祭品"⟩
theorem rule_28ac0bec9152_38 (e : Evidence) :
    review check_28ac0bec9152_38 e = .conflict ↔ conflictFacts check_28ac0bec9152_38 e :=
  conflict_iff check_28ac0bec9152_38 e
example : tests check_28ac0bec9152_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十条（节选）　新建架空电力线路一般不得跨越房屋等建（构）筑物；
直接禁止行为
-/
def check_c4140f9d5dbf_10 : Rule := ⟨.direct, "新建架空电力线路一般", "", "跨越房屋等建（构）筑物"⟩
theorem rule_c4140f9d5dbf_10 (e : Evidence) :
    review check_c4140f9d5dbf_10 e = .conflict ↔ conflictFacts check_c4140f9d5dbf_10 e :=
  conflict_iff check_c4140f9d5dbf_10 e
example : tests check_c4140f9d5dbf_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十三条（节选）　在架空电力线路导线两侧各三百米范围内，不得放飞风筝、气球、孔明灯以及其他空中漂移物。
直接禁止行为
-/
def check_c4140f9d5dbf_13 : Rule := ⟨.direct, "在架空电力线路导线两侧各三百米范围内，", "", "放飞风筝、气球、孔明灯以及其他空中漂移物"⟩
theorem rule_c4140f9d5dbf_13 (e : Evidence) :
    review check_c4140f9d5dbf_13 e = .conflict ↔ conflictFacts check_c4140f9d5dbf_13 e :=
  conflict_iff check_c4140f9d5dbf_13 e
example : tests check_c4140f9d5dbf_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十四条（节选）　任何单位和个人放飞无人机，不得使其进入发电厂、变电站（所）、储能站及其管制空域和架空电力线路保护区。
直接禁止行为
-/
def check_c4140f9d5dbf_14 : Rule := ⟨.direct, "任何单位和个人放飞无人机，", "", "使其进入发电厂、变电站（所）、储能站及其管制空域和架空电力线路保护区"⟩
theorem rule_c4140f9d5dbf_14 (e : Evidence) :
    review check_c4140f9d5dbf_14 e = .conflict ↔ conflictFacts check_c4140f9d5dbf_14 e :=
  conflict_iff check_c4140f9d5dbf_14 e
example : tests check_c4140f9d5dbf_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
