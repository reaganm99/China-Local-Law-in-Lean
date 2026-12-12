import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十八条（节选）　没有法定依据并经法定程序批准，不得采取要求相关行业、领域的市场主体普遍停产停业等措施。
直接禁止行为
-/
def check_493a3e7989c6_38 : Rule := ⟨.direct, "没有法定依据并经法定程序批准，", "", "采取要求相关行业、领域的市场主体普遍停产停业等措施"⟩
theorem rule_493a3e7989c6_38 (e : Evidence) :
    review check_493a3e7989c6_38 e = .conflict ↔ conflictFacts check_493a3e7989c6_38 e :=
  conflict_iff check_493a3e7989c6_38 e
example : tests check_493a3e7989c6_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十四条（节选）　从事生活垃圾收集、运输的企业不得对分类投放的生活垃圾进行混合收集、混合运输。
直接禁止行为
-/
def check_44fc5c5e9d0f_14 : Rule := ⟨.direct, "从事生活垃圾收集、运输的企业", "", "对分类投放的生活垃圾进行混合收集、混合运输"⟩
theorem rule_44fc5c5e9d0f_14 (e : Evidence) :
    review check_44fc5c5e9d0f_14 e = .conflict ↔ conflictFacts check_44fc5c5e9d0f_14 e :=
  conflict_iff check_44fc5c5e9d0f_14 e
example : tests check_44fc5c5e9d0f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十九条（节选）　禁止向河道、湖泊等公共水域内排放污水、倾倒垃圾和废弃物。
直接禁止行为
-/
def check_44fc5c5e9d0f_19 : Rule := ⟨.direct, "", "", "向河道、湖泊等公共水域内排放污水、倾倒垃圾和废弃物"⟩
theorem rule_44fc5c5e9d0f_19 (e : Evidence) :
    review check_44fc5c5e9d0f_19 e = .conflict ↔ conflictFacts check_44fc5c5e9d0f_19 e :=
  conflict_iff check_44fc5c5e9d0f_19 e
example : tests check_44fc5c5e9d0f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十条（节选）　禁止在规划已经确定的通风廊道区域内新建、改建、扩建增加该区域大气污染物排放总量的工业项目；
直接禁止行为
-/
def check_2f28138581ab_10 : Rule := ⟨.direct, "", "", "在规划已经确定的通风廊道区域内新建、改建、扩建增加该区域大气污染物排放总量的工业项目"⟩
theorem rule_2f28138581ab_10 (e : Evidence) :
    review check_2f28138581ab_10 e = .conflict ↔ conflictFacts check_2f28138581ab_10 e :=
  conflict_iff check_2f28138581ab_10 e
example : tests check_2f28138581ab_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十三条（节选）　在市人民政府依法划定的禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_2f28138581ab_23 : Rule := ⟨.direct, "在市人民政府依法划定的禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_2f28138581ab_23 (e : Evidence) :
    review check_2f28138581ab_23 e = .conflict ↔ conflictFacts check_2f28138581ab_23 e :=
  conflict_iff check_2f28138581ab_23 e
example : tests check_2f28138581ab_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十条（节选）　物业服务人不得采取停止供水、供电、供气以及限制业主进出物业服务区域、使用电梯等方式催交物业费。
直接禁止行为
-/
def check_aaa98b92eee5_20 : Rule := ⟨.direct, "物业服务人", "", "采取停止供水、供电、供气以及限制业主进出物业服务区域、使用电梯等方式催交物业费"⟩
theorem rule_aaa98b92eee5_20 (e : Evidence) :
    review check_aaa98b92eee5_20 e = .conflict ↔ conflictFacts check_aaa98b92eee5_20 e :=
  conflict_iff check_aaa98b92eee5_20 e
example : tests check_aaa98b92eee5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十五条（节选）　禁止携带电动自行车、电动摩托车及其蓄电池进入电梯轿厢；
直接禁止行为
-/
def check_aaa98b92eee5_25 : Rule := ⟨.direct, "", "", "携带电动自行车、电动摩托车及其蓄电池进入电梯轿厢"⟩
theorem rule_aaa98b92eee5_25 (e : Evidence) :
    review check_aaa98b92eee5_25 e = .conflict ↔ conflictFacts check_aaa98b92eee5_25 e :=
  conflict_iff check_aaa98b92eee5_25 e
example : tests check_aaa98b92eee5_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
