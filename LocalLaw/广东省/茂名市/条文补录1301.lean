import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和省地方性法规相抵触。
直接禁止行为
-/
def check_ef6133525b40_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和省地方性法规相抵触"⟩
theorem rule_ef6133525b40_4 (e : Evidence) :
    review check_ef6133525b40_4 e = .conflict ↔ conflictFacts check_ef6133525b40_4 e :=
  conflict_iff check_ef6133525b40_4 e
example : tests check_ef6133525b40_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第三十二条（节选）　经营者不得擅自超出门、窗、外墙进行店外经营、作业或者摆设物品。
擅自行为限制
-/
def check_7b314c82ae9d_32 : Rule := ⟨.unilateral, "经营者", "擅自", "超出门、窗、外墙进行店外经营、作业或者摆设物品"⟩
theorem rule_7b314c82ae9d_32 (e : Evidence) :
    review check_7b314c82ae9d_32 e = .conflict ↔ conflictFacts check_7b314c82ae9d_32 e :=
  conflict_iff check_7b314c82ae9d_32 e
example : tests check_7b314c82ae9d_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第三十三条（节选）　禁止占用城市道路和公共场地从事机动车辆清洗或者维修业务。
直接禁止行为
-/
def check_7b314c82ae9d_33 : Rule := ⟨.direct, "", "", "占用城市道路和公共场地从事机动车辆清洗或者维修业务"⟩
theorem rule_7b314c82ae9d_33 (e : Evidence) :
    review check_7b314c82ae9d_33 e = .conflict ↔ conflictFacts check_7b314c82ae9d_33 e :=
  conflict_iff check_7b314c82ae9d_33 e
example : tests check_7b314c82ae9d_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十三条（节选）　禁止占用永久基本农田。
直接禁止行为
-/
def check_666a5303770d_23 : Rule := ⟨.direct, "", "", "占用永久基本农田"⟩
theorem rule_666a5303770d_23 (e : Evidence) :
    review check_666a5303770d_23 e = .conflict ↔ conflictFacts check_666a5303770d_23 e :=
  conflict_iff check_666a5303770d_23 e
example : tests check_666a5303770d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十七条（节选）　禁养区内禁止从事畜禽养殖业。
直接禁止行为
-/
def check_4f70fd66c3ac_17 : Rule := ⟨.direct, "禁养区内", "", "从事畜禽养殖业"⟩
theorem rule_4f70fd66c3ac_17 (e : Evidence) :
    review check_4f70fd66c3ac_17 e = .conflict ↔ conflictFacts check_4f70fd66c3ac_17 e :=
  conflict_iff check_4f70fd66c3ac_17 e
example : tests check_4f70fd66c3ac_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第三十八条（节选）　大型活动不得在输油管道安全距离范围内举行。
直接禁止行为
-/
def check_1bec510dfbeb_38 : Rule := ⟨.direct, "大型活动", "", "在输油管道安全距离范围内举行"⟩
theorem rule_1bec510dfbeb_38 (e : Evidence) :
    review check_1bec510dfbeb_38 e = .conflict ↔ conflictFacts check_1bec510dfbeb_38 e :=
  conflict_iff check_1bec510dfbeb_38 e
example : tests check_1bec510dfbeb_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
