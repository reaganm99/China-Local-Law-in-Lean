import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十四条（节选）　清单之外，有关部门、公用企事业单位和服务机构不得索要证明。
直接禁止行为
-/
def check_48e94eece620_14 : Rule := ⟨.direct, "清单之外，有关部门、公用企事业单位和服务机构", "", "索要证明"⟩
theorem rule_48e94eece620_14 (e : Evidence) :
    review check_48e94eece620_14 e = .conflict ↔ conflictFacts check_48e94eece620_14 e :=
  conflict_iff check_48e94eece620_14 e
example : tests check_48e94eece620_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第二十四条（节选）　领养的犬只不得用于经营活动。
直接禁止行为
-/
def check_eca105f5abf1_24 : Rule := ⟨.direct, "领养的犬只", "", "用于经营活动"⟩
theorem rule_eca105f5abf1_24 (e : Evidence) :
    review check_eca105f5abf1_24 e = .conflict ↔ conflictFacts check_eca105f5abf1_24 e :=
  conflict_iff check_eca105f5abf1_24 e
example : tests check_eca105f5abf1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第二十五条（节选）　重点管理区内禁止销售禁养犬。
直接禁止行为
-/
def check_eca105f5abf1_25 : Rule := ⟨.direct, "重点管理区内", "", "销售禁养犬"⟩
theorem rule_eca105f5abf1_25 (e : Evidence) :
    review check_eca105f5abf1_25 e = .conflict ↔ conflictFacts check_eca105f5abf1_25 e :=
  conflict_iff check_eca105f5abf1_25 e
example : tests check_eca105f5abf1_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第二十四条（节选）　禁止以侮辱、诽谤或者其他方式侵害英雄烈士的姓名、肖像、名誉、荣誉；
直接禁止行为
-/
def check_31e7b31fb763_24 : Rule := ⟨.direct, "", "", "以侮辱、诽谤或者其他方式侵害英雄烈士的姓名、肖像、名誉、荣誉"⟩
theorem rule_31e7b31fb763_24 (e : Evidence) :
    review check_31e7b31fb763_24 e = .conflict ↔ conflictFacts check_31e7b31fb763_24 e :=
  conflict_iff check_31e7b31fb763_24 e
example : tests check_31e7b31fb763_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第四十三条（节选）　禁止在疏散通道、安全出口、楼梯间停放电动车以及私拉电线为电动车充电。
直接禁止行为
-/
def check_f884e4c798b8_43 : Rule := ⟨.direct, "", "", "在疏散通道、安全出口、楼梯间停放电动车以及私拉电线为电动车充电"⟩
theorem rule_f884e4c798b8_43 (e : Evidence) :
    review check_f884e4c798b8_43 e = .conflict ↔ conflictFacts check_f884e4c798b8_43 e :=
  conflict_iff check_f884e4c798b8_43 e
example : tests check_f884e4c798b8_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十二条（节选）　禁止随意倾倒、抛撒、堆放、焚烧或者填埋生活垃圾。
直接禁止行为
-/
def check_fd6373e643ed_12 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放、焚烧或者填埋生活垃圾"⟩
theorem rule_fd6373e643ed_12 (e : Evidence) :
    review check_fd6373e643ed_12 e = .conflict ↔ conflictFacts check_fd6373e643ed_12 e :=
  conflict_iff check_fd6373e643ed_12 e
example : tests check_fd6373e643ed_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十七条（节选）　在革命遗址遗迹保护范围内，不得从事可能破坏革命遗址遗迹历史风貌、影响革命遗址遗迹安全及其环境的活动。
直接禁止行为
-/
def check_11cf1ac2f1c6_17 : Rule := ⟨.direct, "在革命遗址遗迹保护范围内，", "", "从事可能破坏革命遗址遗迹历史风貌、影响革命遗址遗迹安全及其环境的活动"⟩
theorem rule_11cf1ac2f1c6_17 (e : Evidence) :
    review check_11cf1ac2f1c6_17 e = .conflict ↔ conflictFacts check_11cf1ac2f1c6_17 e :=
  conflict_iff check_11cf1ac2f1c6_17 e
example : tests check_11cf1ac2f1c6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十八条（节选）　禁止刻划、涂污革命遗址遗迹。
直接禁止行为
-/
def check_11cf1ac2f1c6_18 : Rule := ⟨.direct, "", "", "刻划、涂污革命遗址遗迹"⟩
theorem rule_11cf1ac2f1c6_18 (e : Evidence) :
    review check_11cf1ac2f1c6_18 e = .conflict ↔ conflictFacts check_11cf1ac2f1c6_18 e :=
  conflict_iff check_11cf1ac2f1c6_18 e
example : tests check_11cf1ac2f1c6_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
