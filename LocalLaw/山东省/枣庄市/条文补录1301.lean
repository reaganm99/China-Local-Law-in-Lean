import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第二十二条（节选）　学校门口最低交通行走距离一百米范围内禁止摆摊设点。
直接禁止行为
-/
def check_97450335b7fc_22 : Rule := ⟨.direct, "学校门口最低交通行走距离一百米范围内", "", "摆摊设点"⟩
theorem rule_97450335b7fc_22 (e : Evidence) :
    review check_97450335b7fc_22 e = .conflict ↔ conflictFacts check_97450335b7fc_22 e :=
  conflict_iff check_97450335b7fc_22 e
example : tests check_97450335b7fc_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第二十九条（节选）　学校围墙或者边界任意一点向外直线延伸二百米范围内不得设置营业性歌舞娱乐场所、酒吧、台球室、电子游戏场所、互联网上网服务营业场所以及其他不适宜学生活动的场所。
直接禁止行为
-/
def check_97450335b7fc_29 : Rule := ⟨.direct, "学校围墙或者边界任意一点向外直线延伸二百米范围内", "", "设置营业性歌舞娱乐场所、酒吧、台球室、电子游戏场所、互联网上网服务营业场所以及其他不适宜学生活动的场所"⟩
theorem rule_97450335b7fc_29 (e : Evidence) :
    review check_97450335b7fc_29 e = .conflict ↔ conflictFacts check_97450335b7fc_29 e :=
  conflict_iff check_97450335b7fc_29 e
example : tests check_97450335b7fc_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十九条（节选）　破损山体修复治理不得对周边的生态环境造成新的破坏。
直接禁止行为
-/
def check_0970d1bafc92_29 : Rule := ⟨.direct, "破损山体修复治理", "", "对周边的生态环境造成新的破坏"⟩
theorem rule_0970d1bafc92_29 (e : Evidence) :
    review check_0970d1bafc92_29 e = .conflict ↔ conflictFacts check_0970d1bafc92_29 e :=
  conflict_iff check_0970d1bafc92_29 e
example : tests check_0970d1bafc92_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第十一条（节选）　在城乡燃气管网规划范围内不得建设瓶组气化站；
直接禁止行为
-/
def check_82a418a2be96_11 : Rule := ⟨.direct, "在城乡燃气管网规划范围内", "", "建设瓶组气化站"⟩
theorem rule_82a418a2be96_11 (e : Evidence) :
    review check_82a418a2be96_11 e = .conflict ↔ conflictFacts check_82a418a2be96_11 e :=
  conflict_iff check_82a418a2be96_11 e
example : tests check_82a418a2be96_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第十九条（节选）　休闲慢行专用路段和建有观光专用设施的路段，禁止机动车和电动自行车通行。
直接禁止行为
-/
def check_dfeeb3f234f6_19 : Rule := ⟨.direct, "休闲慢行专用路段和建有观光专用设施的路段，", "", "机动车和电动自行车通行"⟩
theorem rule_dfeeb3f234f6_19 (e : Evidence) :
    review check_dfeeb3f234f6_19 e = .conflict ↔ conflictFacts check_dfeeb3f234f6_19 e :=
  conflict_iff check_dfeeb3f234f6_19 e
example : tests check_dfeeb3f234f6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十二条（节选）　电梯生产单位、维护保养单位不得在电梯控制系统中设置限制电梯运行的技术障碍。
直接禁止行为
-/
def check_89b9dfa76827_12 : Rule := ⟨.direct, "电梯生产单位、维护保养单位", "", "在电梯控制系统中设置限制电梯运行的技术障碍"⟩
theorem rule_89b9dfa76827_12 (e : Evidence) :
    review check_89b9dfa76827_12 e = .conflict ↔ conflictFacts check_89b9dfa76827_12 e :=
  conflict_iff check_89b9dfa76827_12 e
example : tests check_89b9dfa76827_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十七条（节选）　生产、加工石榴制品，不得使用不符合质量安全标准的石榴原料。
直接禁止行为
-/
def check_48e95e2d42da_27 : Rule := ⟨.direct, "生产、加工石榴制品，", "", "使用不符合质量安全标准的石榴原料"⟩
theorem rule_48e95e2d42da_27 (e : Evidence) :
    review check_48e95e2d42da_27 e = .conflict ↔ conflictFacts check_48e95e2d42da_27 e :=
  conflict_iff check_48e95e2d42da_27 e
example : tests check_48e95e2d42da_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十六条（节选）　行政许可、行政处罚、行政强制以及其他与网格职责不符的事项，不得纳入网格化服务管理事项清单。
直接禁止行为
-/
def check_6cfade724379_16 : Rule := ⟨.direct, "行政许可、行政处罚、行政强制以及其他与网格职责不符的事项，", "", "纳入网格化服务管理事项清单"⟩
theorem rule_6cfade724379_16 (e : Evidence) :
    review check_6cfade724379_16 e = .conflict ↔ conflictFacts check_6cfade724379_16 e :=
  conflict_iff check_6cfade724379_16 e
example : tests check_6cfade724379_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二十条（节选）　实行地下饮用水取水总量控制和水位控制制度，严禁超总量、超水位开采地下水。
直接禁止行为
-/
def check_c4070f56d359_20 : Rule := ⟨.direct, "实行地下饮用水取水总量控制和水位控制制度，", "", "超总量、超水位开采地下水"⟩
theorem rule_c4070f56d359_20 (e : Evidence) :
    review check_c4070f56d359_20 e = .conflict ↔ conflictFacts check_c4070f56d359_20 e :=
  conflict_iff check_c4070f56d359_20 e
example : tests check_c4070f56d359_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二十一条（节选）　在公共供水管网覆盖区域不得新建地下水取水工程。
直接禁止行为
-/
def check_c4070f56d359_21 : Rule := ⟨.direct, "在公共供水管网覆盖区域", "", "新建地下水取水工程"⟩
theorem rule_c4070f56d359_21 (e : Evidence) :
    review check_c4070f56d359_21 e = .conflict ↔ conflictFacts check_c4070f56d359_21 e :=
  conflict_iff check_c4070f56d359_21 e
example : tests check_c4070f56d359_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
