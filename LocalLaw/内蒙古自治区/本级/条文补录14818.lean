import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十八条（节选）　已在户籍所在嘎查村或者居住嘎查村登记参加选举的嘎查村民，不得再参加其他地方嘎查村民委员会的选举。
直接禁止行为
-/
def check_701d4899eb57_18 : Rule := ⟨.direct, "已在户籍所在嘎查村或者居住嘎查村登记参加选举的嘎查村民，", "", "再参加其他地方嘎查村民委员会的选举"⟩
theorem rule_701d4899eb57_18 (e : Evidence) :
    review check_701d4899eb57_18 e = .conflict ↔ conflictFacts check_701d4899eb57_18 e :=
  conflict_iff check_701d4899eb57_18 e
example : tests check_701d4899eb57_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第五条（节选）　严禁危害、破坏电力设施和盗窃电力设备器材的行为。
直接禁止行为
-/
def check_cf1ce8b61574_5 : Rule := ⟨.direct, "", "", "危害、破坏电力设施和盗窃电力设备器材的行为"⟩
theorem rule_cf1ce8b61574_5 (e : Evidence) :
    review check_cf1ce8b61574_5 e = .conflict ↔ conflictFacts check_cf1ce8b61574_5 e :=
  conflict_iff check_cf1ce8b61574_5 e
example : tests check_cf1ce8b61574_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
