import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五条（节选）　本市地方性法规不得与宪法、法律、行政法规和省地方性法规相抵触。
直接禁止行为
-/
def check_4aa6790e2e10_5 : Rule := ⟨.direct, "本市地方性法规", "", "与宪法、法律、行政法规和省地方性法规相抵触"⟩
theorem rule_4aa6790e2e10_5 (e : Evidence) :
    review check_4aa6790e2e10_5 e = .conflict ↔ conflictFacts check_4aa6790e2e10_5 e :=
  conflict_iff check_4aa6790e2e10_5 e
example : tests check_4aa6790e2e10_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第六条（节选）　各级政府及有关部门依法作出的经济和社会发展规划、行政许可决定、招商引资承诺、签订的协议等不得随意变更或者撤销。
直接禁止行为
-/
def check_f0533ce8fba7_6 : Rule := ⟨.direct, "各级政府及有关部门依法作出的经济和社会发展规划、行政许可决定、招商引资承诺、签订的协议等", "", "随意变更或者撤销"⟩
theorem rule_f0533ce8fba7_6 (e : Evidence) :
    review check_f0533ce8fba7_6 e = .conflict ↔ conflictFacts check_f0533ce8fba7_6 e :=
  conflict_iff check_f0533ce8fba7_6 e
example : tests check_f0533ce8fba7_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十一条（节选）　不得增加或者变相增加申请人的义务。
直接禁止行为
-/
def check_f0533ce8fba7_11 : Rule := ⟨.direct, "", "", "增加或者变相增加申请人的义务"⟩
theorem rule_f0533ce8fba7_11 (e : Evidence) :
    review check_f0533ce8fba7_11 e = .conflict ↔ conflictFacts check_f0533ce8fba7_11 e :=
  conflict_iff check_f0533ce8fba7_11 e
example : tests check_f0533ce8fba7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十二条（节选）　平等对待各类中介服务机构提供的服务，不得以任何形式指定或者变相指定中介服务机构。
直接禁止行为
-/
def check_f0533ce8fba7_12 : Rule := ⟨.direct, "平等对待各类中介服务机构提供的服务，", "", "以任何形式指定或者变相指定中介服务机构"⟩
theorem rule_f0533ce8fba7_12 (e : Evidence) :
    review check_f0533ce8fba7_12 e = .conflict ↔ conflictFacts check_f0533ce8fba7_12 e :=
  conflict_iff check_f0533ce8fba7_12 e
example : tests check_f0533ce8fba7_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第十七条（节选）　在文物保护区、风景游览区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，不得建设与用地功能无关的建设项目。
直接禁止行为
-/
def check_bfe44ea86808_17 : Rule := ⟨.direct, "在文物保护区、风景游览区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，", "", "建设与用地功能无关的建设项目"⟩
theorem rule_bfe44ea86808_17 (e : Evidence) :
    review check_bfe44ea86808_17 e = .conflict ↔ conflictFacts check_bfe44ea86808_17 e :=
  conflict_iff check_bfe44ea86808_17 e
example : tests check_bfe44ea86808_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第四十一条（节选）　临时建筑不得变更为永久性建筑。
直接禁止行为
-/
def check_bfe44ea86808_41 : Rule := ⟨.direct, "临时建筑", "", "变更为永久性建筑"⟩
theorem rule_bfe44ea86808_41 (e : Evidence) :
    review check_bfe44ea86808_41 e = .conflict ↔ conflictFacts check_bfe44ea86808_41 e :=
  conflict_iff check_bfe44ea86808_41 e
example : tests check_bfe44ea86808_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第二十六条（节选）　流动再生资源回收经营者，不得在城市主要道路、文物园林景点、城市广场等场所收购废旧物品。
直接禁止行为
-/
def check_3e34c64940f9_26 : Rule := ⟨.direct, "流动再生资源回收经营者，", "", "在城市主要道路、文物园林景点、城市广场等场所收购废旧物品"⟩
theorem rule_3e34c64940f9_26 (e : Evidence) :
    review check_3e34c64940f9_26 e = .conflict ↔ conflictFacts check_3e34c64940f9_26 e :=
  conflict_iff check_3e34c64940f9_26 e
example : tests check_3e34c64940f9_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
