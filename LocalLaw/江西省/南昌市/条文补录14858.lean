import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十八条（节选）　严禁在城市桥涵及其保护范围内兴建影响桥涵功能与安全的建筑物和构筑物。
直接禁止行为
-/
def check_626236e74fa5_28 : Rule := ⟨.direct, "", "", "在城市桥涵及其保护范围内兴建影响桥涵功能与安全的建筑物和构筑物"⟩
theorem rule_626236e74fa5_28 (e : Evidence) :
    review check_626236e74fa5_28 e = .conflict ↔ conflictFacts check_626236e74fa5_28 e :=
  conflict_iff check_626236e74fa5_28 e
example : tests check_626236e74fa5_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十条（节选）　禁止生产、销售纸扎祭祀品和纸钱、冥币等迷信丧葬用品。
直接禁止行为
-/
def check_0929beb286f5_20 : Rule := ⟨.direct, "", "", "生产、销售纸扎祭祀品和纸钱、冥币等迷信丧葬用品"⟩
theorem rule_0929beb286f5_20 (e : Evidence) :
    review check_0929beb286f5_20 e = .conflict ↔ conflictFacts check_0929beb286f5_20 e :=
  conflict_iff check_0929beb286f5_20 e
example : tests check_0929beb286f5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十二条（节选）　禁止违法转让、买卖或者以其他方式提供墓地、墓穴。
直接禁止行为
-/
def check_0929beb286f5_32 : Rule := ⟨.direct, "", "", "违法转让、买卖或者以其他方式提供墓地、墓穴"⟩
theorem rule_0929beb286f5_32 (e : Evidence) :
    review check_0929beb286f5_32 e = .conflict ↔ conflictFacts check_0929beb286f5_32 e :=
  conflict_iff check_0929beb286f5_32 e
example : tests check_0929beb286f5_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十三条（节选）　禁止用喝彩、强行为坟墓培土等手段敲诈墓主或者扫墓人员的财物。
直接禁止行为
-/
def check_0929beb286f5_33 : Rule := ⟨.direct, "", "", "用喝彩、强行为坟墓培土等手段敲诈墓主或者扫墓人员的财物"⟩
theorem rule_0929beb286f5_33 (e : Evidence) :
    review check_0929beb286f5_33 e = .conflict ↔ conflictFacts check_0929beb286f5_33 e :=
  conflict_iff check_0929beb286f5_33 e
example : tests check_0929beb286f5_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十三条（节选）　禁止在高新区兴建污染环境以及其他有碍可持续发展的项目。
直接禁止行为
-/
def check_047e107cf487_13 : Rule := ⟨.direct, "", "", "在高新区兴建污染环境以及其他有碍可持续发展的项目"⟩
theorem rule_047e107cf487_13 (e : Evidence) :
    review check_047e107cf487_13 e = .conflict ↔ conflictFacts check_047e107cf487_13 e :=
  conflict_iff check_047e107cf487_13 e
example : tests check_047e107cf487_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十六条（节选）　禁止在高新区生产、复制、销售侵权的软件和电子出版物。
直接禁止行为
-/
def check_047e107cf487_36 : Rule := ⟨.direct, "", "", "在高新区生产、复制、销售侵权的软件和电子出版物"⟩
theorem rule_047e107cf487_36 (e : Evidence) :
    review check_047e107cf487_36 e = .conflict ↔ conflictFacts check_047e107cf487_36 e :=
  conflict_iff check_047e107cf487_36 e
example : tests check_047e107cf487_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
