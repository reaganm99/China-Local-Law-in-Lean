import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十八条（节选）　禁止在建筑内的共用走道、楼梯间、安全出口处停放电动自行车或者为电动自行车充电。
直接禁止行为
-/
def check_2b54dc849111_38 : Rule := ⟨.direct, "", "", "在建筑内的共用走道、楼梯间、安全出口处停放电动自行车或者为电动自行车充电"⟩
theorem rule_2b54dc849111_38 (e : Evidence) :
    review check_2b54dc849111_38 e = .conflict ↔ conflictFacts check_2b54dc849111_38 e :=
  conflict_iff check_2b54dc849111_38 e
example : tests check_2b54dc849111_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第十七条（节选）　禁止伪造、变造、买卖或者冒用犬只狂犬病免疫证明、养犬登记证、犬牌、犬只电子识别标识。
直接禁止行为
-/
def check_ed088fda0b03_17 : Rule := ⟨.direct, "", "", "伪造、变造、买卖或者冒用犬只狂犬病免疫证明、养犬登记证、犬牌、犬只电子识别标识"⟩
theorem rule_ed088fda0b03_17 (e : Evidence) :
    review check_ed088fda0b03_17 e = .conflict ↔ conflictFacts check_ed088fda0b03_17 e :=
  conflict_iff check_ed088fda0b03_17 e
example : tests check_ed088fda0b03_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第七条（节选）　投入使用的电动自行车集中停放和充电场所，不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_3508e9d211d4_7 : Rule := ⟨.unilateral, "投入使用的电动自行车集中停放和充电场所，", "擅自", "停止使用或者改作他用"⟩
theorem rule_3508e9d211d4_7 (e : Evidence) :
    review check_3508e9d211d4_7 e = .conflict ↔ conflictFacts check_3508e9d211d4_7 e :=
  conflict_iff check_3508e9d211d4_7 e
example : tests check_3508e9d211d4_7 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十六条（节选）　禁止在消防车通道和建筑物的楼道、共用走道等疏散通道、安全出口、楼梯间停放电动自行车或者给电动自行车充电。
直接禁止行为
-/
def check_3508e9d211d4_16 : Rule := ⟨.direct, "", "", "在消防车通道和建筑物的楼道、共用走道等疏散通道、安全出口、楼梯间停放电动自行车或者给电动自行车充电"⟩
theorem rule_3508e9d211d4_16 (e : Evidence) :
    review check_3508e9d211d4_16 e = .conflict ↔ conflictFacts check_3508e9d211d4_16 e :=
  conflict_iff check_3508e9d211d4_16 e
example : tests check_3508e9d211d4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
