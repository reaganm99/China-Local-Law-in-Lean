import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第九条（节选）　禁止向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存废弃食用菌菌包。
直接禁止行为
-/
def check_afcd06292221_9 : Rule := ⟨.direct, "", "", "向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存废弃食用菌菌包"⟩
theorem rule_afcd06292221_9 (e : Evidence) :
    review check_afcd06292221_9 e = .conflict ↔ conflictFacts check_afcd06292221_9 e :=
  conflict_iff check_afcd06292221_9 e
example : tests check_afcd06292221_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第十条（节选）　禁止向水体倾倒废弃食用菌菌包。
直接禁止行为
-/
def check_afcd06292221_10 : Rule := ⟨.direct, "", "", "向水体倾倒废弃食用菌菌包"⟩
theorem rule_afcd06292221_10 (e : Evidence) :
    review check_afcd06292221_10 e = .conflict ↔ conflictFacts check_afcd06292221_10 e :=
  conflict_iff check_afcd06292221_10 e
example : tests check_afcd06292221_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十五条（节选）　严禁以歪曲、贬损、丑化等方式利用红色文化遗存。
直接禁止行为
-/
def check_a2f0d393d55a_25 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等方式利用红色文化遗存"⟩
theorem rule_a2f0d393d55a_25 (e : Evidence) :
    review check_a2f0d393d55a_25 e = .conflict ↔ conflictFacts check_a2f0d393d55a_25 e :=
  conflict_iff check_a2f0d393d55a_25 e
example : tests check_a2f0d393d55a_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第二十条（节选）　被检查的单位和个人不得妨碍监督检查人员依法执行公务。
直接禁止行为
-/
def check_124fd57301a6_20 : Rule := ⟨.direct, "被检查的单位和个人", "", "妨碍监督检查人员依法执行公务"⟩
theorem rule_124fd57301a6_20 (e : Evidence) :
    review check_124fd57301a6_20 e = .conflict ↔ conflictFacts check_124fd57301a6_20 e :=
  conflict_iff check_124fd57301a6_20 e
example : tests check_124fd57301a6_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十二条（节选）　禁止向镜泊湖水体排放船舶的残油、废油、含油污水、生活污水。
直接禁止行为
-/
def check_e1e2cd7aaa95_12 : Rule := ⟨.direct, "", "", "向镜泊湖水体排放船舶的残油、废油、含油污水、生活污水"⟩
theorem rule_e1e2cd7aaa95_12 (e : Evidence) :
    review check_e1e2cd7aaa95_12 e = .conflict ↔ conflictFacts check_e1e2cd7aaa95_12 e :=
  conflict_iff check_e1e2cd7aaa95_12 e
example : tests check_e1e2cd7aaa95_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十五条（节选）　在镜泊湖水域从事运动、娱乐活动的摩托艇、橡皮艇、筏、脚踏船等，不得超越镜泊湖风景名胜区管理机构划定的水域活动。
直接禁止行为
-/
def check_e1e2cd7aaa95_15 : Rule := ⟨.direct, "在镜泊湖水域从事运动、娱乐活动的摩托艇、橡皮艇、筏、脚踏船等，", "", "超越镜泊湖风景名胜区管理机构划定的水域活动"⟩
theorem rule_e1e2cd7aaa95_15 (e : Evidence) :
    review check_e1e2cd7aaa95_15 e = .conflict ↔ conflictFacts check_e1e2cd7aaa95_15 e :=
  conflict_iff check_e1e2cd7aaa95_15 e
example : tests check_e1e2cd7aaa95_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
