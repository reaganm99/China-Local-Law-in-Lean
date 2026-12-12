import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第十九条（节选）　不得恶意反复拨打或者无正当理由长时间占用热线资源；
直接禁止行为
-/
def check_7cec47f9997d_19 : Rule := ⟨.direct, "", "", "恶意反复拨打或者无正当理由长时间占用热线资源"⟩
theorem rule_7cec47f9997d_19 (e : Evidence) :
    review check_7cec47f9997d_19 e = .conflict ↔ conflictFacts check_7cec47f9997d_19 e :=
  conflict_iff check_7cec47f9997d_19 e
example : tests check_7cec47f9997d_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十九条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_0246cfbb068a_39 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_0246cfbb068a_39 (e : Evidence) :
    review check_0246cfbb068a_39 e = .conflict ↔ conflictFacts check_0246cfbb068a_39 e :=
  conflict_iff check_0246cfbb068a_39 e
example : tests check_0246cfbb068a_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第四十一条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_0246cfbb068a_41 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_0246cfbb068a_41 (e : Evidence) :
    review check_0246cfbb068a_41 e = .conflict ↔ conflictFacts check_0246cfbb068a_41 e :=
  conflict_iff check_0246cfbb068a_41 e
example : tests check_0246cfbb068a_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十三条（节选）　禁止向茶园排放、倾倒废水、废气、固体废物或者其他有毒有害物质。
直接禁止行为
-/
def check_c8919a5c769c_13 : Rule := ⟨.direct, "", "", "向茶园排放、倾倒废水、废气、固体废物或者其他有毒有害物质"⟩
theorem rule_c8919a5c769c_13 (e : Evidence) :
    review check_c8919a5c769c_13 e = .conflict ↔ conflictFacts check_c8919a5c769c_13 e :=
  conflict_iff check_c8919a5c769c_13 e
example : tests check_c8919a5c769c_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十八条（节选）　禁止掺杂掺假、以假充真、以次充好或者以不合格产品冒充合格产品。
直接禁止行为
-/
def check_c8919a5c769c_18 : Rule := ⟨.direct, "", "", "掺杂掺假、以假充真、以次充好或者以不合格产品冒充合格产品"⟩
theorem rule_c8919a5c769c_18 (e : Evidence) :
    review check_c8919a5c769c_18 e = .conflict ↔ conflictFacts check_c8919a5c769c_18 e :=
  conflict_iff check_c8919a5c769c_18 e
example : tests check_c8919a5c769c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十六条（节选）　从事捕捞作业的船舶不得妨碍在航道内航行的船舶通行。
直接禁止行为
-/
def check_7d936bc43c44_16 : Rule := ⟨.direct, "从事捕捞作业的船舶", "", "妨碍在航道内航行的船舶通行"⟩
theorem rule_7d936bc43c44_16 (e : Evidence) :
    review check_7d936bc43c44_16 e = .conflict ↔ conflictFacts check_7d936bc43c44_16 e :=
  conflict_iff check_7d936bc43c44_16 e
example : tests check_7d936bc43c44_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十三条（节选）　无关船舶、海上设施不得进入安全作业区。
直接禁止行为
-/
def check_7d936bc43c44_23 : Rule := ⟨.direct, "无关船舶、海上设施", "", "进入安全作业区"⟩
theorem rule_7d936bc43c44_23 (e : Evidence) :
    review check_7d936bc43c44_23 e = .conflict ↔ conflictFacts check_7d936bc43c44_23 e :=
  conflict_iff check_7d936bc43c44_23 e
example : tests check_7d936bc43c44_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三十一条（节选）　游艇不得用于从事捕捞、养殖辅助等活动。
直接禁止行为
-/
def check_7d936bc43c44_31 : Rule := ⟨.direct, "游艇", "", "用于从事捕捞、养殖辅助等活动"⟩
theorem rule_7d936bc43c44_31 (e : Evidence) :
    review check_7d936bc43c44_31 e = .conflict ↔ conflictFacts check_7d936bc43c44_31 e :=
  conflict_iff check_7d936bc43c44_31 e
example : tests check_7d936bc43c44_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十一条（节选）　海岸带陆域范围内禁止新建或者扩建规模化畜禽养殖场。
直接禁止行为
-/
def check_12cac828da32_31 : Rule := ⟨.direct, "海岸带陆域范围内", "", "新建或者扩建规模化畜禽养殖场"⟩
theorem rule_12cac828da32_31 (e : Evidence) :
    review check_12cac828da32_31 e = .conflict ↔ conflictFacts check_12cac828da32_31 e :=
  conflict_iff check_12cac828da32_31 e
example : tests check_12cac828da32_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二十八条（节选）　禁止在海洋牧场海域内排放固体垃圾、生活污水、含油污水以及其他污染物。
直接禁止行为
-/
def check_8be92b1744b7_28 : Rule := ⟨.direct, "", "", "在海洋牧场海域内排放固体垃圾、生活污水、含油污水以及其他污染物"⟩
theorem rule_8be92b1744b7_28 (e : Evidence) :
    review check_8be92b1744b7_28 e = .conflict ↔ conflictFacts check_8be92b1744b7_28 e :=
  conflict_iff check_8be92b1744b7_28 e
example : tests check_8be92b1744b7_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十四条（节选）　住宿、餐饮、旅游、娱乐业等经营者不得主动向消费者提供列入国家限制一次性消费品名录的用品。
直接禁止行为
-/
def check_39147acbc030_24 : Rule := ⟨.direct, "住宿、餐饮、旅游、娱乐业等经营者", "", "主动向消费者提供列入国家限制一次性消费品名录的用品"⟩
theorem rule_39147acbc030_24 (e : Evidence) :
    review check_39147acbc030_24 e = .conflict ↔ conflictFacts check_39147acbc030_24 e :=
  conflict_iff check_39147acbc030_24 e
example : tests check_39147acbc030_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十三条（节选）　沿海防护林内禁止毁林开垦、采石、采砂、采土以及其他毁坏林木和林地行为。
直接禁止行为
-/
def check_1fb9812f3fb9_13 : Rule := ⟨.direct, "沿海防护林内", "", "毁林开垦、采石、采砂、采土以及其他毁坏林木和林地行为"⟩
theorem rule_1fb9812f3fb9_13 (e : Evidence) :
    review check_1fb9812f3fb9_13 e = .conflict ↔ conflictFacts check_1fb9812f3fb9_13 e :=
  conflict_iff check_1fb9812f3fb9_13 e
example : tests check_1fb9812f3fb9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十二条（节选）　禁止在阳光海岸范围内新设排污口。
直接禁止行为
-/
def check_1fb9812f3fb9_22 : Rule := ⟨.direct, "", "", "在阳光海岸范围内新设排污口"⟩
theorem rule_1fb9812f3fb9_22 (e : Evidence) :
    review check_1fb9812f3fb9_22 e = .conflict ↔ conflictFacts check_1fb9812f3fb9_22 e :=
  conflict_iff check_1fb9812f3fb9_22 e
example : tests check_1fb9812f3fb9_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十条（节选）　禁止擅自摆摊设点。
擅自行为限制
-/
def check_1fb9812f3fb9_30 : Rule := ⟨.unilateral, "", "擅自", "摆摊设点"⟩
theorem rule_1fb9812f3fb9_30 (e : Evidence) :
    review check_1fb9812f3fb9_30 e = .conflict ↔ conflictFacts check_1fb9812f3fb9_30 e :=
  conflict_iff check_1fb9812f3fb9_30 e
example : tests check_1fb9812f3fb9_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
