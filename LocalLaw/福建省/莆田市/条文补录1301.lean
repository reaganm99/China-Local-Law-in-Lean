import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十五条（节选）　在中小学校、幼儿园周边二百米范围内，不得设立互联网上网服务营业场所、营业性电子游艺娱乐场所、歌舞娱乐场所等影响正常教学秩序和青少年身心健康的经营性场所。
直接禁止行为
-/
def check_cd641ea89486_15 : Rule := ⟨.direct, "在中小学校、幼儿园周边二百米范围内，", "", "设立互联网上网服务营业场所、营业性电子游艺娱乐场所、歌舞娱乐场所等影响正常教学秩序和青少年身心健康的经营性场所"⟩
theorem rule_cd641ea89486_15 (e : Evidence) :
    review check_cd641ea89486_15 e = .conflict ↔ conflictFacts check_cd641ea89486_15 e :=
  conflict_iff check_cd641ea89486_15 e
example : tests check_cd641ea89486_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第十三条（节选）　一般保留类村庄不得扩大现有的村庄建设边界。
直接禁止行为
-/
def check_f705b891eeef_13 : Rule := ⟨.direct, "一般保留类村庄", "", "扩大现有的村庄建设边界"⟩
theorem rule_f705b891eeef_13 (e : Evidence) :
    review check_f705b891eeef_13 e = .conflict ↔ conflictFacts check_f705b891eeef_13 e :=
  conflict_iff check_f705b891eeef_13 e
example : tests check_f705b891eeef_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第二十四条（节选）　禁止在绿心水域从事网箱养殖、围栏养殖、投饵养殖和施肥养殖等水产养殖活动。
直接禁止行为
-/
def check_f705b891eeef_24 : Rule := ⟨.direct, "", "", "在绿心水域从事网箱养殖、围栏养殖、投饵养殖和施肥养殖等水产养殖活动"⟩
theorem rule_f705b891eeef_24 (e : Evidence) :
    review check_f705b891eeef_24 e = .conflict ↔ conflictFacts check_f705b891eeef_24 e :=
  conflict_iff check_f705b891eeef_24 e
example : tests check_f705b891eeef_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第二十五条（节选）　禁止在绿心内新建坟墓。
直接禁止行为
-/
def check_f705b891eeef_25 : Rule := ⟨.direct, "", "", "在绿心内新建坟墓"⟩
theorem rule_f705b891eeef_25 (e : Evidence) :
    review check_f705b891eeef_25 e = .conflict ↔ conflictFacts check_f705b891eeef_25 e :=
  conflict_iff check_f705b891eeef_25 e
example : tests check_f705b891eeef_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十七条（节选）　禁止在二十五度以上山体陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物。
直接禁止行为
-/
def check_d4e72af1d765_17 : Rule := ⟨.direct, "", "", "在二十五度以上山体陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物"⟩
theorem rule_d4e72af1d765_17 (e : Evidence) :
    review check_d4e72af1d765_17 e = .conflict ↔ conflictFacts check_d4e72af1d765_17 e :=
  conflict_iff check_d4e72af1d765_17 e
example : tests check_d4e72af1d765_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第十三条（节选）　流域内禁止新建、扩建以发电为主的水电站项目。
直接禁止行为
-/
def check_e0ba4add2a02_13 : Rule := ⟨.direct, "流域内", "", "新建、扩建以发电为主的水电站项目"⟩
theorem rule_e0ba4add2a02_13 (e : Evidence) :
    review check_e0ba4add2a02_13 e = .conflict ↔ conflictFacts check_e0ba4add2a02_13 e :=
  conflict_iff check_e0ba4add2a02_13 e
example : tests check_e0ba4add2a02_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十五条（节选）　流域内禁止新增利用耕地、池塘的水产养殖。
直接禁止行为
-/
def check_e0ba4add2a02_25 : Rule := ⟨.direct, "流域内", "", "新增利用耕地、池塘的水产养殖"⟩
theorem rule_e0ba4add2a02_25 (e : Evidence) :
    review check_e0ba4add2a02_25 e = .conflict ↔ conflictFacts check_e0ba4add2a02_25 e :=
  conflict_iff check_e0ba4add2a02_25 e
example : tests check_e0ba4add2a02_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十九条（节选）　流域内禁止河道采砂。
直接禁止行为
-/
def check_e0ba4add2a02_29 : Rule := ⟨.direct, "流域内", "", "河道采砂"⟩
theorem rule_e0ba4add2a02_29 (e : Evidence) :
    review check_e0ba4add2a02_29 e = .conflict ↔ conflictFacts check_e0ba4add2a02_29 e :=
  conflict_iff check_e0ba4add2a02_29 e
example : tests check_e0ba4add2a02_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第九条（节选）　非因避灾等特殊情况，采砂船舶（机具）不得在湄洲岛海域内滞留或者停靠。
直接禁止行为
-/
def check_684a47b083b5_9 : Rule := ⟨.direct, "非因避灾等特殊情况，采砂船舶（机具）", "", "在湄洲岛海域内滞留或者停靠"⟩
theorem rule_684a47b083b5_9 (e : Evidence) :
    review check_684a47b083b5_9 e = .conflict ↔ conflictFacts check_684a47b083b5_9 e :=
  conflict_iff check_684a47b083b5_9 e
example : tests check_684a47b083b5_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十三条（节选）　禁止运输活禽活畜进入湄洲岛。
直接禁止行为
-/
def check_684a47b083b5_13 : Rule := ⟨.direct, "", "", "运输活禽活畜进入湄洲岛"⟩
theorem rule_684a47b083b5_13 (e : Evidence) :
    review check_684a47b083b5_13 e = .conflict ↔ conflictFacts check_684a47b083b5_13 e :=
  conflict_iff check_684a47b083b5_13 e
example : tests check_684a47b083b5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十一条（节选）　禁止在湄洲岛露天焚烧秸秆、落叶和垃圾等产生烟尘污染的物质。
直接禁止行为
-/
def check_684a47b083b5_21 : Rule := ⟨.direct, "", "", "在湄洲岛露天焚烧秸秆、落叶和垃圾等产生烟尘污染的物质"⟩
theorem rule_684a47b083b5_21 (e : Evidence) :
    review check_684a47b083b5_21 e = .conflict ↔ conflictFacts check_684a47b083b5_21 e :=
  conflict_iff check_684a47b083b5_21 e
example : tests check_684a47b083b5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十四条（节选）　禁止在湄洲岛建设工业项目。
直接禁止行为
-/
def check_684a47b083b5_24 : Rule := ⟨.direct, "", "", "在湄洲岛建设工业项目"⟩
theorem rule_684a47b083b5_24 (e : Evidence) :
    review check_684a47b083b5_24 e = .conflict ↔ conflictFacts check_684a47b083b5_24 e :=
  conflict_iff check_684a47b083b5_24 e
example : tests check_684a47b083b5_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
