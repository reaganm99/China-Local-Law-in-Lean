import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第二十六条（节选）　出租人在安装和使用技防产品和技防系统时不得侵害承租人、共同居住人的隐私权。
直接禁止行为
-/
def check_571dfc43995f_26 : Rule := ⟨.direct, "出租人在安装和使用技防产品和技防系统时", "", "侵害承租人、共同居住人的隐私权"⟩
theorem rule_571dfc43995f_26 (e : Evidence) :
    review check_571dfc43995f_26 e = .conflict ↔ conflictFacts check_571dfc43995f_26 e :=
  conflict_iff check_571dfc43995f_26 e
example : tests check_571dfc43995f_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_77da23ff9927_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_77da23ff9927_4 (e : Evidence) :
    review check_77da23ff9927_4 e = .conflict ↔ conflictFacts check_77da23ff9927_4 e :=
  conflict_iff check_77da23ff9927_4 e
example : tests check_77da23ff9927_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第二十七条（节选）　临街店铺不得擅自超出门窗和外墙占用户外场地进行摆卖、堆放、展示、作业等活动。
擅自行为限制
-/
def check_fa0e74f8f417_27 : Rule := ⟨.unilateral, "临街店铺", "擅自", "超出门窗和外墙占用户外场地进行摆卖、堆放、展示、作业等活动"⟩
theorem rule_fa0e74f8f417_27 (e : Evidence) :
    review check_fa0e74f8f417_27 e = .conflict ↔ conflictFacts check_fa0e74f8f417_27 e :=
  conflict_iff check_fa0e74f8f417_27 e
example : tests check_fa0e74f8f417_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第二十七条（节选）　禁止利用招牌发布广告或者变相发布广告。
直接禁止行为
-/
def check_4e484efeb2e1_27 : Rule := ⟨.direct, "", "", "利用招牌发布广告或者变相发布广告"⟩
theorem rule_4e484efeb2e1_27 (e : Evidence) :
    review check_4e484efeb2e1_27 e = .conflict ↔ conflictFacts check_4e484efeb2e1_27 e :=
  conflict_iff check_4e484efeb2e1_27 e
example : tests check_4e484efeb2e1_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十八条（节选）　禁止露天和敞开式维修喷涂作业。
直接禁止行为
-/
def check_f323c20a92b8_18 : Rule := ⟨.direct, "", "", "露天和敞开式维修喷涂作业"⟩
theorem rule_f323c20a92b8_18 (e : Evidence) :
    review check_f323c20a92b8_18 e = .conflict ↔ conflictFacts check_f323c20a92b8_18 e :=
  conflict_iff check_f323c20a92b8_18 e
example : tests check_f323c20a92b8_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十一条（节选）　禁止载运危险货物的船舶在城市航道、通航密集区、渡区、船闸、大型桥梁等内河水域进行熏舱或者驱气作业。
直接禁止行为
-/
def check_f323c20a92b8_21 : Rule := ⟨.direct, "", "", "载运危险货物的船舶在城市航道、通航密集区、渡区、船闸、大型桥梁等内河水域进行熏舱或者驱气作业"⟩
theorem rule_f323c20a92b8_21 (e : Evidence) :
    review check_f323c20a92b8_21 e = .conflict ↔ conflictFacts check_f323c20a92b8_21 e :=
  conflict_iff check_f323c20a92b8_21 e
example : tests check_f323c20a92b8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十五条（节选）　禁养区内禁止任何单位和个人从事经营性质的畜禽养殖活动。
直接禁止行为
-/
def check_01c1ef5b7e52_25 : Rule := ⟨.direct, "禁养区内", "", "任何单位和个人从事经营性质的畜禽养殖活动"⟩
theorem rule_01c1ef5b7e52_25 (e : Evidence) :
    review check_01c1ef5b7e52_25 e = .conflict ↔ conflictFacts check_01c1ef5b7e52_25 e :=
  conflict_iff check_01c1ef5b7e52_25 e
example : tests check_01c1ef5b7e52_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十七条（节选）　不得新建、扩建燃用高污染燃料设施。
直接禁止行为
-/
def check_01c1ef5b7e52_27 : Rule := ⟨.direct, "", "", "新建、扩建燃用高污染燃料设施"⟩
theorem rule_01c1ef5b7e52_27 (e : Evidence) :
    review check_01c1ef5b7e52_27 e = .conflict ↔ conflictFacts check_01c1ef5b7e52_27 e :=
  conflict_iff check_01c1ef5b7e52_27 e
example : tests check_01c1ef5b7e52_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第五十九条（节选）　禁止篡改、伪造或者指使篡改、伪造生态文明建设相关统计和监测数据。
直接禁止行为
-/
def check_01c1ef5b7e52_59 : Rule := ⟨.direct, "", "", "篡改、伪造或者指使篡改、伪造生态文明建设相关统计和监测数据"⟩
theorem rule_01c1ef5b7e52_59 (e : Evidence) :
    review check_01c1ef5b7e52_59 e = .conflict ↔ conflictFacts check_01c1ef5b7e52_59 e :=
  conflict_iff check_01c1ef5b7e52_59 e
example : tests check_01c1ef5b7e52_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十五条（节选）　不得将楼梯间、疏散通道、安全出口、消防车通道、消防登高操作场地设置为电动自行车充电区域。
直接禁止行为
-/
def check_005da758baf8_35 : Rule := ⟨.direct, "", "", "将楼梯间、疏散通道、安全出口、消防车通道、消防登高操作场地设置为电动自行车充电区域"⟩
theorem rule_005da758baf8_35 (e : Evidence) :
    review check_005da758baf8_35 e = .conflict ↔ conflictFacts check_005da758baf8_35 e :=
  conflict_iff check_005da758baf8_35 e
example : tests check_005da758baf8_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十六条（节选）　没有划定停放地点的，电动自行车停放不得影响道路通行和市容环境。
直接禁止行为
-/
def check_005da758baf8_36 : Rule := ⟨.direct, "没有划定停放地点的，电动自行车停放", "", "影响道路通行和市容环境"⟩
theorem rule_005da758baf8_36 (e : Evidence) :
    review check_005da758baf8_36 e = .conflict ↔ conflictFacts check_005da758baf8_36 e :=
  conflict_iff check_005da758baf8_36 e
example : tests check_005da758baf8_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第二十二条（节选）　不得在转移运输途中倾倒或者喷洒零散工业废水。
直接禁止行为
-/
def check_5075cc15ef91_22 : Rule := ⟨.direct, "", "", "在转移运输途中倾倒或者喷洒零散工业废水"⟩
theorem rule_5075cc15ef91_22 (e : Evidence) :
    review check_5075cc15ef91_22 e = .conflict ↔ conflictFacts check_5075cc15ef91_22 e :=
  conflict_iff check_5075cc15ef91_22 e
example : tests check_5075cc15ef91_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十六条（节选）　饮用水源准保护区内不得新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_9e981f3d65a4_26 : Rule := ⟨.direct, "饮用水源准保护区内", "", "新建、扩建对水体污染严重的建设项目"⟩
theorem rule_9e981f3d65a4_26 (e : Evidence) :
    review check_9e981f3d65a4_26 e = .conflict ↔ conflictFacts check_9e981f3d65a4_26 e :=
  conflict_iff check_9e981f3d65a4_26 e
example : tests check_9e981f3d65a4_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
