import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第十六条（节选）　禁止在主要街道两侧和重点区域的公共场所吊挂、晾晒物品。
直接禁止行为
-/
def check_b059d200837b_16 : Rule := ⟨.direct, "", "", "在主要街道两侧和重点区域的公共场所吊挂、晾晒物品"⟩
theorem rule_b059d200837b_16 (e : Evidence) :
    review check_b059d200837b_16 e = .conflict ↔ conflictFacts check_b059d200837b_16 e :=
  conflict_iff check_b059d200837b_16 e
example : tests check_b059d200837b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第四十三条（节选）　陶瓷废瓷不得随意倾倒、填埋。
直接禁止行为
-/
def check_b059d200837b_43 : Rule := ⟨.direct, "陶瓷废瓷", "", "随意倾倒、填埋"⟩
theorem rule_b059d200837b_43 (e : Evidence) :
    review check_b059d200837b_43 e = .conflict ↔ conflictFacts check_b059d200837b_43 e :=
  conflict_iff check_b059d200837b_43 e
example : tests check_b059d200837b_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第十二条（节选）　道路和社会公共区域不得擅自安装、摆放阻车装置、车位柱（锁）等设施。
擅自行为限制
-/
def check_25e421d70eb8_12 : Rule := ⟨.unilateral, "道路和社会公共区域", "擅自", "安装、摆放阻车装置、车位柱（锁）等设施"⟩
theorem rule_25e421d70eb8_12 (e : Evidence) :
    review check_25e421d70eb8_12 e = .conflict ↔ conflictFacts check_25e421d70eb8_12 e :=
  conflict_iff check_25e421d70eb8_12 e
example : tests check_25e421d70eb8_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第十四条（节选）　禁止生产、销售不符合国家标准的电动自行车。
直接禁止行为
-/
def check_25e421d70eb8_14 : Rule := ⟨.direct, "", "", "生产、销售不符合国家标准的电动自行车"⟩
theorem rule_25e421d70eb8_14 (e : Evidence) :
    review check_25e421d70eb8_14 e = .conflict ↔ conflictFacts check_25e421d70eb8_14 e :=
  conflict_iff check_25e421d70eb8_14 e
example : tests check_25e421d70eb8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十六条（节选）　风景名胜区管委会的工作人员，不得在风景名胜区内的企业兼职。
直接禁止行为
-/
def check_c261f9d6802e_36 : Rule := ⟨.direct, "风景名胜区管委会的工作人员，", "", "在风景名胜区内的企业兼职"⟩
theorem rule_c261f9d6802e_36 (e : Evidence) :
    review check_c261f9d6802e_36 e = .conflict ↔ conflictFacts check_c261f9d6802e_36 e :=
  conflict_iff check_c261f9d6802e_36 e
example : tests check_c261f9d6802e_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十八条（节选）　在瑶里古镇内禁止占用沿街沿河等公共活动场所摆设摊点、乱放杂物；
直接禁止行为
-/
def check_c261f9d6802e_38 : Rule := ⟨.direct, "在瑶里古镇内", "", "占用沿街沿河等公共活动场所摆设摊点、乱放杂物"⟩
theorem rule_c261f9d6802e_38 (e : Evidence) :
    review check_c261f9d6802e_38 e = .conflict ↔ conflictFacts check_c261f9d6802e_38 e :=
  conflict_iff check_c261f9d6802e_38 e
example : tests check_c261f9d6802e_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
