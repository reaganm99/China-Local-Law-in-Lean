import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第十三条（节选）　禁止利用城市内自然水体清洗车辆、污物。
直接禁止行为
-/
def check_0ab94f3eed60_13 : Rule := ⟨.direct, "", "", "利用城市内自然水体清洗车辆、污物"⟩
theorem rule_0ab94f3eed60_13 (e : Evidence) :
    review check_0ab94f3eed60_13 e = .conflict ↔ conflictFacts check_0ab94f3eed60_13 e :=
  conflict_iff check_0ab94f3eed60_13 e
example : tests check_0ab94f3eed60_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十条（节选）　工业遗产保护单位保护范围内不得实施与保护工作无关的建设工程。
直接禁止行为
-/
def check_6215f8bd69db_20 : Rule := ⟨.direct, "工业遗产保护单位保护范围内", "", "实施与保护工作无关的建设工程"⟩
theorem rule_6215f8bd69db_20 (e : Evidence) :
    review check_6215f8bd69db_20 e = .conflict ↔ conflictFacts check_6215f8bd69db_20 e :=
  conflict_iff check_6215f8bd69db_20 e
example : tests check_6215f8bd69db_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第三十三条（节选）　拒不改正的，车辆不得上道路行驶。
直接禁止行为
-/
def check_94eb813a40e6_33 : Rule := ⟨.direct, "拒不改正的，车辆", "", "上道路行驶"⟩
theorem rule_94eb813a40e6_33 (e : Evidence) :
    review check_94eb813a40e6_33 e = .conflict ↔ conflictFacts check_94eb813a40e6_33 e :=
  conflict_iff check_94eb813a40e6_33 e
example : tests check_94eb813a40e6_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第七条（节选）　禁止生产、进口、销售超过大气污染物排放标准的机动车和非道路移动机械。
直接禁止行为
-/
def check_d9ed3b481b33_7 : Rule := ⟨.direct, "", "", "生产、进口、销售超过大气污染物排放标准的机动车和非道路移动机械"⟩
theorem rule_d9ed3b481b33_7 (e : Evidence) :
    review check_d9ed3b481b33_7 e = .conflict ↔ conflictFacts check_d9ed3b481b33_7 e :=
  conflict_iff check_d9ed3b481b33_7 e
example : tests check_d9ed3b481b33_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十二条（节选）　禁止破坏、拆除、篡改、屏蔽、伪造排放控制系统。
直接禁止行为
-/
def check_d9ed3b481b33_12 : Rule := ⟨.direct, "", "", "破坏、拆除、篡改、屏蔽、伪造排放控制系统"⟩
theorem rule_d9ed3b481b33_12 (e : Evidence) :
    review check_d9ed3b481b33_12 e = .conflict ↔ conflictFacts check_d9ed3b481b33_12 e :=
  conflict_iff check_d9ed3b481b33_12 e
example : tests check_d9ed3b481b33_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十一条（节选）　禁止将工业固体废物、建筑垃圾、危险废物、医疗废物以及园林绿化垃圾等混入生活垃圾。
直接禁止行为
-/
def check_31ab88d00845_21 : Rule := ⟨.direct, "", "", "将工业固体废物、建筑垃圾、危险废物、医疗废物以及园林绿化垃圾等混入生活垃圾"⟩
theorem rule_31ab88d00845_21 (e : Evidence) :
    review check_31ab88d00845_21 e = .conflict ↔ conflictFacts check_31ab88d00845_21 e :=
  conflict_iff check_31ab88d00845_21 e
example : tests check_31ab88d00845_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十七条（节选）　禁止将已分类投放的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_31ab88d00845_27 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集、运输"⟩
theorem rule_31ab88d00845_27 (e : Evidence) :
    review check_31ab88d00845_27 e = .conflict ↔ conflictFacts check_31ab88d00845_27 e :=
  conflict_iff check_31ab88d00845_27 e
example : tests check_31ab88d00845_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
