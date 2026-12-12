import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第十七条（节选）　任何单位和个人不得伪造、变造业主选票、表决票、业主签名、授权委托书和电子投票数据；
直接禁止行为
-/
def check_d79d5dd38fd4_17 : Rule := ⟨.direct, "任何单位和个人", "", "伪造、变造业主选票、表决票、业主签名、授权委托书和电子投票数据"⟩
theorem rule_d79d5dd38fd4_17 (e : Evidence) :
    review check_d79d5dd38fd4_17 e = .conflict ↔ conflictFacts check_d79d5dd38fd4_17 e :=
  conflict_iff check_d79d5dd38fd4_17 e
example : tests check_d79d5dd38fd4_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第二十三条（节选）　禁止通过目测的方式认定货物运输车辆违法超限超载。
直接禁止行为
-/
def check_55ea5c3b1fac_23 : Rule := ⟨.direct, "", "", "通过目测的方式认定货物运输车辆违法超限超载"⟩
theorem rule_55ea5c3b1fac_23 (e : Evidence) :
    review check_55ea5c3b1fac_23 e = .conflict ↔ conflictFacts check_55ea5c3b1fac_23 e :=
  conflict_iff check_55ea5c3b1fac_23 e
example : tests check_55ea5c3b1fac_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十三条（节选）　居所报送人不得为未提供个人信息的非本市户籍人口提供居所。
直接禁止行为
-/
def check_3f45855cd70b_13 : Rule := ⟨.direct, "居所报送人", "", "为未提供个人信息的非本市户籍人口提供居所"⟩
theorem rule_3f45855cd70b_13 (e : Evidence) :
    review check_3f45855cd70b_13 e = .conflict ↔ conflictFacts check_3f45855cd70b_13 e :=
  conflict_iff check_3f45855cd70b_13 e
example : tests check_3f45855cd70b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十六条（节选）　非本市户籍人口办理居住登记、居住变更登记，办理单位不得收取费用。
直接禁止行为
-/
def check_3f45855cd70b_16 : Rule := ⟨.direct, "非本市户籍人口办理居住登记、居住变更登记，办理单位", "", "收取费用"⟩
theorem rule_3f45855cd70b_16 (e : Evidence) :
    review check_3f45855cd70b_16 e = .conflict ↔ conflictFacts check_3f45855cd70b_16 e :=
  conflict_iff check_3f45855cd70b_16 e
example : tests check_3f45855cd70b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
