import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第十三条（节选）　农村村民不得超出批准的宅基地用地四至范围占地搭建建筑物、构筑物或者其他附属设施。
直接禁止行为
-/
def check_f78c0f63a0fc_13 : Rule := ⟨.direct, "农村村民", "", "超出批准的宅基地用地四至范围占地搭建建筑物、构筑物或者其他附属设施"⟩
theorem rule_f78c0f63a0fc_13 (e : Evidence) :
    review check_f78c0f63a0fc_13 e = .conflict ↔ conflictFacts check_f78c0f63a0fc_13 e :=
  conflict_iff check_f78c0f63a0fc_13 e
example : tests check_f78c0f63a0fc_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第十五条（节选）　在乡（镇）国土空间规划、村庄规划制定前已建的不符合乡（镇）国土空间规划、村庄规划确定的用途的建筑物、构筑物，不得重建、扩建。
直接禁止行为
-/
def check_f78c0f63a0fc_15 : Rule := ⟨.direct, "在乡（镇）国土空间规划、村庄规划制定前已建的不符合乡（镇）国土空间规划、村庄规划确定的用途的建筑物、构筑物，", "", "重建、扩建"⟩
theorem rule_f78c0f63a0fc_15 (e : Evidence) :
    review check_f78c0f63a0fc_15 e = .conflict ↔ conflictFacts check_f78c0f63a0fc_15 e :=
  conflict_iff check_f78c0f63a0fc_15 e
example : tests check_f78c0f63a0fc_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第二十七条（节选）　燃气经营者不得收取国家和本省、市规定之外的其他费用。
直接禁止行为
-/
def check_a9765f70e928_27 : Rule := ⟨.direct, "燃气经营者", "", "收取国家和本省、市规定之外的其他费用"⟩
theorem rule_a9765f70e928_27 (e : Evidence) :
    review check_a9765f70e928_27 e = .conflict ↔ conflictFacts check_a9765f70e928_27 e :=
  conflict_iff check_a9765f70e928_27 e
example : tests check_a9765f70e928_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十二条（节选）　物业使用人在物业管理活动中的权利义务由业主和物业使用人约定，但不得违反法律、法规和管理规约的有关规定。
直接禁止行为
-/
def check_e39cb1f0f207_52 : Rule := ⟨.direct, "物业使用人在物业管理活动中的权利义务由业主和物业使用人约定，但", "", "违反法律、法规和管理规约的有关规定"⟩
theorem rule_e39cb1f0f207_52 (e : Evidence) :
    review check_e39cb1f0f207_52 e = .conflict ↔ conflictFacts check_e39cb1f0f207_52 e :=
  conflict_iff check_e39cb1f0f207_52 e
example : tests check_e39cb1f0f207_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十三条（节选）　董志塬区域内修建的淤地坝、湿（湖）塘、蓄水池等海绵城市和固沟保塬设施，管理使用单位或者个人不得擅自改变其设计用途。
擅自行为限制
-/
def check_56798317ad8d_13 : Rule := ⟨.unilateral, "董志塬区域内修建的淤地坝、湿（湖）塘、蓄水池等海绵城市和固沟保塬设施，管理使用单位或者个人", "擅自", "改变其设计用途"⟩
theorem rule_56798317ad8d_13 (e : Evidence) :
    review check_56798317ad8d_13 e = .conflict ↔ conflictFacts check_56798317ad8d_13 e :=
  conflict_iff check_56798317ad8d_13 e
example : tests check_56798317ad8d_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十五条（节选）　禁止在禁采区和禁采期从事河道采砂活动。
直接禁止行为
-/
def check_56798317ad8d_25 : Rule := ⟨.direct, "", "", "在禁采区和禁采期从事河道采砂活动"⟩
theorem rule_56798317ad8d_25 (e : Evidence) :
    review check_56798317ad8d_25 e = .conflict ↔ conflictFacts check_56798317ad8d_25 e :=
  conflict_iff check_56798317ad8d_25 e
example : tests check_56798317ad8d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
