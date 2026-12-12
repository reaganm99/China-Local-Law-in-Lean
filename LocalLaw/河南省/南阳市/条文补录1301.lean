import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十八条（节选）　严禁违反法定权限、范围、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等行政强制措施。
直接禁止行为
-/
def check_17ce3eecf48b_38 : Rule := ⟨.direct, "", "", "违反法定权限、范围、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等行政强制措施"⟩
theorem rule_17ce3eecf48b_38 (e : Evidence) :
    review check_17ce3eecf48b_38 e = .conflict ↔ conflictFacts check_17ce3eecf48b_38 e :=
  conflict_iff check_17ce3eecf48b_38 e
example : tests check_17ce3eecf48b_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第二十八条（节选）　禁止在机动车车道内、消防通道、盲道、道路交叉口、铁路道口、人员密集场所出入口等区域停放非机动车。
直接禁止行为
-/
def check_076b07001083_28 : Rule := ⟨.direct, "", "", "在机动车车道内、消防通道、盲道、道路交叉口、铁路道口、人员密集场所出入口等区域停放非机动车"⟩
theorem rule_076b07001083_28 (e : Evidence) :
    review check_076b07001083_28 e = .conflict ↔ conflictFacts check_076b07001083_28 e :=
  conflict_iff check_076b07001083_28 e
example : tests check_076b07001083_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第十四条（节选）　道路两侧商场、商店、饭店等不得超出门窗、外墙摆卖物品或者从事其他经营活动。
直接禁止行为
-/
def check_3e99cd823179_14 : Rule := ⟨.direct, "道路两侧商场、商店、饭店等", "", "超出门窗、外墙摆卖物品或者从事其他经营活动"⟩
theorem rule_3e99cd823179_14 (e : Evidence) :
    review check_3e99cd823179_14 e = .conflict ↔ conflictFacts check_3e99cd823179_14 e :=
  conflict_iff check_3e99cd823179_14 e
example : tests check_3e99cd823179_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二十五条（节选）　禁止擅自关闭、闲置、拆除环境卫生设施。
擅自行为限制
-/
def check_3e99cd823179_25 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置、拆除环境卫生设施"⟩
theorem rule_3e99cd823179_25 (e : Evidence) :
    review check_3e99cd823179_25 e = .conflict ↔ conflictFacts check_3e99cd823179_25 e :=
  conflict_iff check_3e99cd823179_25 e
example : tests check_3e99cd823179_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第八条（节选）　城市管理综合执法人员依法开展执法活动及协管人员依法从事执法辅助工作受法律保护，任何单位和个人不得干预、拒绝或者阻碍。
直接禁止行为
-/
def check_510eb21a9bfa_8 : Rule := ⟨.direct, "城市管理综合执法人员依法开展执法活动及协管人员依法从事执法辅助工作受法律保护，任何单位和个人", "", "干预、拒绝或者阻碍"⟩
theorem rule_510eb21a9bfa_8 (e : Evidence) :
    review check_510eb21a9bfa_8 e = .conflict ↔ conflictFacts check_510eb21a9bfa_8 e :=
  conflict_iff check_510eb21a9bfa_8 e
example : tests check_510eb21a9bfa_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十三条（节选）　禁止擅自改变城市绿地使用性质。
擅自行为限制
-/
def check_2aa627e0ad32_23 : Rule := ⟨.unilateral, "", "擅自", "改变城市绿地使用性质"⟩
theorem rule_2aa627e0ad32_23 (e : Evidence) :
    review check_2aa627e0ad32_23 e = .conflict ↔ conflictFacts check_2aa627e0ad32_23 e :=
  conflict_iff check_2aa627e0ad32_23 e
example : tests check_2aa627e0ad32_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十六条（节选）　禁止擅自砍伐、移植城市树木。
擅自行为限制
-/
def check_2aa627e0ad32_26 : Rule := ⟨.unilateral, "", "擅自", "砍伐、移植城市树木"⟩
theorem rule_2aa627e0ad32_26 (e : Evidence) :
    review check_2aa627e0ad32_26 e = .conflict ↔ conflictFacts check_2aa627e0ad32_26 e :=
  conflict_iff check_2aa627e0ad32_26 e
example : tests check_2aa627e0ad32_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机。
直接禁止行为
-/
def check_3c1549533e0f_20 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机"⟩
theorem rule_3c1549533e0f_20 (e : Evidence) :
    review check_3c1549533e0f_20 e = .conflict ↔ conflictFacts check_3c1549533e0f_20 e :=
  conflict_iff check_3c1549533e0f_20 e
example : tests check_3c1549533e0f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第三十一条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_3c1549533e0f_31 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_3c1549533e0f_31 (e : Evidence) :
    review check_3c1549533e0f_31 e = .conflict ↔ conflictFacts check_3c1549533e0f_31 e :=
  conflict_iff check_3c1549533e0f_31 e
example : tests check_3c1549533e0f_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第三十二条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_3c1549533e0f_32 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_3c1549533e0f_32 (e : Evidence) :
    review check_3c1549533e0f_32 e = .conflict ↔ conflictFacts check_3c1549533e0f_32 e :=
  conflict_iff check_3c1549533e0f_32 e
example : tests check_3c1549533e0f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十六条（节选）　禁止擅自改变单位内河湖的现状和用途。
擅自行为限制
-/
def check_3ecf2e2ebba4_26 : Rule := ⟨.unilateral, "", "擅自", "改变单位内河湖的现状和用途"⟩
theorem rule_3ecf2e2ebba4_26 (e : Evidence) :
    review check_3ecf2e2ebba4_26 e = .conflict ↔ conflictFacts check_3ecf2e2ebba4_26 e :=
  conflict_iff check_3ecf2e2ebba4_26 e
example : tests check_3ecf2e2ebba4_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十四条（节选）　禁止引进、新建、改建、扩建不符合产业政策、不符合环境准入条件以及列入产业准入负面清单的产业、企业和项目。
直接禁止行为
-/
def check_1626f539fee1_14 : Rule := ⟨.direct, "", "", "引进、新建、改建、扩建不符合产业政策、不符合环境准入条件以及列入产业准入负面清单的产业、企业和项目"⟩
theorem rule_1626f539fee1_14 (e : Evidence) :
    review check_1626f539fee1_14 e = .conflict ↔ conflictFacts check_1626f539fee1_14 e :=
  conflict_iff check_1626f539fee1_14 e
example : tests check_1626f539fee1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
