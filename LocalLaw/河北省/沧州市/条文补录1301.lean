import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第十条（节选）　禁止占用南大港湿地。
直接禁止行为
-/
def check_cfa38e4c2242_10 : Rule := ⟨.direct, "", "", "占用南大港湿地"⟩
theorem rule_cfa38e4c2242_10 (e : Evidence) :
    review check_cfa38e4c2242_10 e = .conflict ↔ conflictFacts check_cfa38e4c2242_10 e :=
  conflict_iff check_cfa38e4c2242_10 e
example : tests check_cfa38e4c2242_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十六条（节选）　取用地下水的单位不得擅自停止使用已建成的节约用水设施。
擅自行为限制
-/
def check_f5e44d2c5062_16 : Rule := ⟨.unilateral, "取用地下水的单位", "擅自", "停止使用已建成的节约用水设施"⟩
theorem rule_f5e44d2c5062_16 (e : Evidence) :
    review check_f5e44d2c5062_16 e = .conflict ↔ conflictFacts check_f5e44d2c5062_16 e :=
  conflict_iff check_f5e44d2c5062_16 e
example : tests check_f5e44d2c5062_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第十六条（节选）　建筑垃圾消纳处置场所在运营期间不得擅自关闭或者拒绝消纳处置建筑垃圾。
擅自行为限制
-/
def check_449bf207f876_16 : Rule := ⟨.unilateral, "建筑垃圾消纳处置场所在运营期间", "擅自", "关闭或者拒绝消纳处置建筑垃圾"⟩
theorem rule_449bf207f876_16 (e : Evidence) :
    review check_449bf207f876_16 e = .conflict ↔ conflictFacts check_449bf207f876_16 e :=
  conflict_iff check_449bf207f876_16 e
example : tests check_449bf207f876_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十条（节选）　在大运河文化遗产保护区划内，不得建设危害大运河文化遗产安全或者污染大运河文化遗产环境的设施。
直接禁止行为
-/
def check_123e0dc55969_20 : Rule := ⟨.direct, "在大运河文化遗产保护区划内，", "", "建设危害大运河文化遗产安全或者污染大运河文化遗产环境的设施"⟩
theorem rule_123e0dc55969_20 (e : Evidence) :
    review check_123e0dc55969_20 e = .conflict ↔ conflictFacts check_123e0dc55969_20 e :=
  conflict_iff check_123e0dc55969_20 e
example : tests check_123e0dc55969_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第二十一条（节选）　电梯维护保养单位不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。
直接禁止行为
-/
def check_729e86370a9c_21 : Rule := ⟨.direct, "电梯维护保养单位", "", "将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包"⟩
theorem rule_729e86370a9c_21 (e : Evidence) :
    review check_729e86370a9c_21 e = .conflict ↔ conflictFacts check_729e86370a9c_21 e :=
  conflict_iff check_729e86370a9c_21 e
example : tests check_729e86370a9c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
