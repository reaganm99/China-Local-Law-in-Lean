import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第十一条（节选）　禁止占用永久基本农田。
直接禁止行为
-/
def check_c797a636dfcc_11 : Rule := ⟨.direct, "", "", "占用永久基本农田"⟩
theorem rule_c797a636dfcc_11 (e : Evidence) :
    review check_c797a636dfcc_11 e = .conflict ↔ conflictFacts check_c797a636dfcc_11 e :=
  conflict_iff check_c797a636dfcc_11 e
example : tests check_c797a636dfcc_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十九条（节选）　城市公共汽车客运经营者不得转让、出租或者变相转让、出租城市公共汽车客运线路运营权。
直接禁止行为
-/
def check_010104d99d63_19 : Rule := ⟨.direct, "城市公共汽车客运经营者", "", "转让、出租或者变相转让、出租城市公共汽车客运线路运营权"⟩
theorem rule_010104d99d63_19 (e : Evidence) :
    review check_010104d99d63_19 e = .conflict ↔ conflictFacts check_010104d99d63_19 e :=
  conflict_iff check_010104d99d63_19 e
example : tests check_010104d99d63_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十条（节选）　任何单位和个人不得擅自在城市道路和公共场地设置地桩、地锁等障碍物或者禁停、禁行标识标牌以及非机动车停放点；
擅自行为限制
-/
def check_f98936faa82b_20 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "在城市道路和公共场地设置地桩、地锁等障碍物或者禁停、禁行标识标牌以及非机动车停放点"⟩
theorem rule_f98936faa82b_20 (e : Evidence) :
    review check_f98936faa82b_20 e = .conflict ↔ conflictFacts check_f98936faa82b_20 e :=
  conflict_iff check_f98936faa82b_20 e
example : tests check_f98936faa82b_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第二十一条（节选）　参与城市绿化建设和养护的单位和个人，不得损害产权人利益或者改变绿地使用性质和规划。
直接禁止行为
-/
def check_64d87ce544c6_21 : Rule := ⟨.direct, "参与城市绿化建设和养护的单位和个人，", "", "损害产权人利益或者改变绿地使用性质和规划"⟩
theorem rule_64d87ce544c6_21 (e : Evidence) :
    review check_64d87ce544c6_21 e = .conflict ↔ conflictFacts check_64d87ce544c6_21 e :=
  conflict_iff check_64d87ce544c6_21 e
example : tests check_64d87ce544c6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第十九条（节选）　电缆井、管道井内供电、供热、供气、通信等管道或者线路的安装、改造，不得影响防火分隔功能。
直接禁止行为
-/
def check_9665922ead78_19 : Rule := ⟨.direct, "电缆井、管道井内供电、供热、供气、通信等管道或者线路的安装、改造，", "", "影响防火分隔功能"⟩
theorem rule_9665922ead78_19 (e : Evidence) :
    review check_9665922ead78_19 e = .conflict ↔ conflictFacts check_9665922ead78_19 e :=
  conflict_iff check_9665922ead78_19 e
example : tests check_9665922ead78_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十四条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
直接禁止行为
-/
def check_64c74ade5b74_24 : Rule := ⟨.direct, "在堤防和护堤地，", "", "建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动"⟩
theorem rule_64c74ade5b74_24 (e : Evidence) :
    review check_64c74ade5b74_24 e = .conflict ↔ conflictFacts check_64c74ade5b74_24 e :=
  conflict_iff check_64c74ade5b74_24 e
example : tests check_64c74ade5b74_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十条（节选）　具备水源替代条件的地下水超采区，禁止取用地下水。
直接禁止行为
-/
def check_e66fd5f03f7b_10 : Rule := ⟨.direct, "具备水源替代条件的地下水超采区，", "", "取用地下水"⟩
theorem rule_e66fd5f03f7b_10 (e : Evidence) :
    review check_e66fd5f03f7b_10 e = .conflict ↔ conflictFacts check_e66fd5f03f7b_10 e :=
  conflict_iff check_e66fd5f03f7b_10 e
example : tests check_e66fd5f03f7b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
