import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第八条（节选）　禁养区内禁止建设畜禽养殖场。
直接禁止行为
-/
def check_9a6424013e15_8 : Rule := ⟨.direct, "禁养区内", "", "建设畜禽养殖场"⟩
theorem rule_9a6424013e15_8 (e : Evidence) :
    review check_9a6424013e15_8 e = .conflict ↔ conflictFacts check_9a6424013e15_8 e :=
  conflict_iff check_9a6424013e15_8 e
example : tests check_9a6424013e15_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_b2c79f8cedf7_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_b2c79f8cedf7_4 (e : Evidence) :
    review check_b2c79f8cedf7_4 e = .conflict ↔ conflictFacts check_b2c79f8cedf7_4 e :=
  conflict_iff check_b2c79f8cedf7_4 e
example : tests check_b2c79f8cedf7_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十六条（节选）　未开展调查评估、未完成历史文化街区划定和历史建筑确定专项工作的区域，不得实施城市更新。
直接禁止行为
-/
def check_89a2459f3a48_16 : Rule := ⟨.direct, "未开展调查评估、未完成历史文化街区划定和历史建筑确定专项工作的区域，", "", "实施城市更新"⟩
theorem rule_89a2459f3a48_16 (e : Evidence) :
    review check_89a2459f3a48_16 e = .conflict ↔ conflictFacts check_89a2459f3a48_16 e :=
  conflict_iff check_89a2459f3a48_16 e
example : tests check_89a2459f3a48_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十七条（节选）　临街建（构）筑物的阳台、窗外，不得吊挂或者堆放有碍市容的物品。
直接禁止行为
-/
def check_6d9a4a2ff15a_17 : Rule := ⟨.direct, "临街建（构）筑物的阳台、窗外，", "", "吊挂或者堆放有碍市容的物品"⟩
theorem rule_6d9a4a2ff15a_17 (e : Evidence) :
    review check_6d9a4a2ff15a_17 e = .conflict ↔ conflictFacts check_6d9a4a2ff15a_17 e :=
  conflict_iff check_6d9a4a2ff15a_17 e
example : tests check_6d9a4a2ff15a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第二十六条（节选）　单位和个人不得擅自在城市道路和其他公共区域设置地锁、地桩等障碍物。
擅自行为限制
-/
def check_6d9a4a2ff15a_26 : Rule := ⟨.unilateral, "单位和个人", "擅自", "在城市道路和其他公共区域设置地锁、地桩等障碍物"⟩
theorem rule_6d9a4a2ff15a_26 (e : Evidence) :
    review check_6d9a4a2ff15a_26 e = .conflict ↔ conflictFacts check_6d9a4a2ff15a_26 e :=
  conflict_iff check_6d9a4a2ff15a_26 e
example : tests check_6d9a4a2ff15a_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十九条（节选）　暴雨天气警报和暴雨预警信号由市、县（市、区）气象主管机构所属气象台统一向社会发布，其他任何组织和个人不得向社会发布。
直接禁止行为
-/
def check_05738ec084b0_29 : Rule := ⟨.direct, "暴雨天气警报和暴雨预警信号由市、县（市、区）气象主管机构所属气象台统一向社会发布，其他任何组织和个人", "", "向社会发布"⟩
theorem rule_05738ec084b0_29 (e : Evidence) :
    review check_05738ec084b0_29 e = .conflict ↔ conflictFacts check_05738ec084b0_29 e :=
  conflict_iff check_05738ec084b0_29 e
example : tests check_05738ec084b0_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
