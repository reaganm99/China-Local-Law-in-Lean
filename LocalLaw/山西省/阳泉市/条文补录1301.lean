import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第十条（节选）　禁止无证或者超越资质证书规定的经营范围进行城市供水工程的设计或者施工。
直接禁止行为
-/
def check_f00cbfab531b_10 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的经营范围进行城市供水工程的设计或者施工"⟩
theorem rule_f00cbfab531b_10 (e : Evidence) :
    review check_f00cbfab531b_10 e = .conflict ↔ conflictFacts check_f00cbfab531b_10 e :=
  conflict_iff check_f00cbfab531b_10 e
example : tests check_f00cbfab531b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第十一条（节选）　在城市公共供水管网覆盖范围内不得新建自备水源井；
直接禁止行为
-/
def check_f00cbfab531b_11 : Rule := ⟨.direct, "在城市公共供水管网覆盖范围内", "", "新建自备水源井"⟩
theorem rule_f00cbfab531b_11 (e : Evidence) :
    review check_f00cbfab531b_11 e = .conflict ↔ conflictFacts check_f00cbfab531b_11 e :=
  conflict_iff check_f00cbfab531b_11 e
example : tests check_f00cbfab531b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十一条（节选）　禁止砍伐、移植和损坏城市古树名木和古树后续资源。
直接禁止行为
-/
def check_6b9dbf899700_41 : Rule := ⟨.direct, "", "", "砍伐、移植和损坏城市古树名木和古树后续资源"⟩
theorem rule_6b9dbf899700_41 (e : Evidence) :
    review check_6b9dbf899700_41 e = .conflict ↔ conflictFacts check_6b9dbf899700_41 e :=
  conflict_iff check_6b9dbf899700_41 e
example : tests check_6b9dbf899700_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第六条（节选）　禁止新建、扩建高污染工业项目。
直接禁止行为
-/
def check_e7df511470a1_6 : Rule := ⟨.direct, "", "", "新建、扩建高污染工业项目"⟩
theorem rule_e7df511470a1_6 (e : Evidence) :
    review check_e7df511470a1_6 e = .conflict ↔ conflictFacts check_e7df511470a1_6 e :=
  conflict_iff check_e7df511470a1_6 e
example : tests check_e7df511470a1_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十四条（节选）　禁止生产、进口或者销售大气污染物排放超过标准的机动车以及挖掘机、装载机、平地机、铺路机、压路机、叉车等非道路移动机械。
直接禁止行为
-/
def check_e7df511470a1_24 : Rule := ⟨.direct, "", "", "生产、进口或者销售大气污染物排放超过标准的机动车以及挖掘机、装载机、平地机、铺路机、压路机、叉车等非道路移动机械"⟩
theorem rule_e7df511470a1_24 (e : Evidence) :
    review check_e7df511470a1_24 e = .conflict ↔ conflictFacts check_e7df511470a1_24 e :=
  conflict_iff check_e7df511470a1_24 e
example : tests check_e7df511470a1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十五条（节选）　机动车所有者或者使用者不得擅自改装、拆除、停用排气污染防治装置。
擅自行为限制
-/
def check_e7df511470a1_25 : Rule := ⟨.unilateral, "机动车所有者或者使用者", "擅自", "改装、拆除、停用排气污染防治装置"⟩
theorem rule_e7df511470a1_25 (e : Evidence) :
    review check_e7df511470a1_25 e = .conflict ↔ conflictFacts check_e7df511470a1_25 e :=
  conflict_iff check_e7df511470a1_25 e
example : tests check_e7df511470a1_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十条（节选）　禁止过境货车、农用车进入城市建成区行驶。
直接禁止行为
-/
def check_e7df511470a1_30 : Rule := ⟨.direct, "", "", "过境货车、农用车进入城市建成区行驶"⟩
theorem rule_e7df511470a1_30 (e : Evidence) :
    review check_e7df511470a1_30 e = .conflict ↔ conflictFacts check_e7df511470a1_30 e :=
  conflict_iff check_e7df511470a1_30 e
example : tests check_e7df511470a1_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十六条（节选）　禁止在居民楼等人口集中地区新建、改建和扩建产生有毒有害气体、恶臭气体的生产经营场所。
直接禁止行为
-/
def check_e7df511470a1_36 : Rule := ⟨.direct, "", "", "在居民楼等人口集中地区新建、改建和扩建产生有毒有害气体、恶臭气体的生产经营场所"⟩
theorem rule_e7df511470a1_36 (e : Evidence) :
    review check_e7df511470a1_36 e = .conflict ↔ conflictFacts check_e7df511470a1_36 e :=
  conflict_iff check_e7df511470a1_36 e
example : tests check_e7df511470a1_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第八条（节选）　禁止生产、进口、销售不符合标准的机动车、非道路移动机械用燃料。
直接禁止行为
-/
def check_206f65518703_8 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车、非道路移动机械用燃料"⟩
theorem rule_206f65518703_8 (e : Evidence) :
    review check_206f65518703_8 e = .conflict ↔ conflictFacts check_206f65518703_8 e :=
  conflict_iff check_206f65518703_8 e
example : tests check_206f65518703_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第十五条（节选）　非道路移动机械所有人不得在编码登记中弄虚作假。
直接禁止行为
-/
def check_206f65518703_15 : Rule := ⟨.direct, "非道路移动机械所有人", "", "在编码登记中弄虚作假"⟩
theorem rule_206f65518703_15 (e : Evidence) :
    review check_206f65518703_15 e = .conflict ↔ conflictFacts check_206f65518703_15 e :=
  conflict_iff check_206f65518703_15 e
example : tests check_206f65518703_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十二条（节选）　没有划定停放地点的，电动自行车停放不得影响道路通行和市容环境。
直接禁止行为
-/
def check_6d4f4192b9b5_32 : Rule := ⟨.direct, "没有划定停放地点的，电动自行车停放", "", "影响道路通行和市容环境"⟩
theorem rule_6d4f4192b9b5_32 (e : Evidence) :
    review check_6d4f4192b9b5_32 e = .conflict ↔ conflictFacts check_6d4f4192b9b5_32 e :=
  conflict_iff check_6d4f4192b9b5_32 e
example : tests check_6d4f4192b9b5_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二十四条（节选）　禁止正三轮摩托车、三轮车、四轮车、人力三轮车和畜力车在本市设置的文明示范街（路）通行。
直接禁止行为
-/
def check_aaa2613985c0_24 : Rule := ⟨.direct, "", "", "正三轮摩托车、三轮车、四轮车、人力三轮车和畜力车在本市设置的文明示范街（路）通行"⟩
theorem rule_aaa2613985c0_24 (e : Evidence) :
    review check_aaa2613985c0_24 e = .conflict ↔ conflictFacts check_aaa2613985c0_24 e :=
  conflict_iff check_aaa2613985c0_24 e
example : tests check_aaa2613985c0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第七条（节选）　预留的集中供热设施建设用地，任何单位和个人不得擅自毁坏、占用、改变其用途。
擅自行为限制
-/
def check_574e8e95fe28_7 : Rule := ⟨.unilateral, "预留的集中供热设施建设用地，任何单位和个人", "擅自", "毁坏、占用、改变其用途"⟩
theorem rule_574e8e95fe28_7 (e : Evidence) :
    review check_574e8e95fe28_7 e = .conflict ↔ conflictFacts check_574e8e95fe28_7 e :=
  conflict_iff check_574e8e95fe28_7 e
example : tests check_574e8e95fe28_7 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
