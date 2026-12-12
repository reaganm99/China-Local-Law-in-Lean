import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十八条（节选）　禁止在市人民政府划定区域内焚烧冥币、纸元宝等迷信殡葬用品。
直接禁止行为
-/
def check_b51ae05c5074_18 : Rule := ⟨.direct, "", "", "在市人民政府划定区域内焚烧冥币、纸元宝等迷信殡葬用品"⟩
theorem rule_b51ae05c5074_18 (e : Evidence) :
    review check_b51ae05c5074_18 e = .conflict ↔ conflictFacts check_b51ae05c5074_18 e :=
  conflict_iff check_b51ae05c5074_18 e
example : tests check_b51ae05c5074_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第二十八条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_b51ae05c5074_28 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_b51ae05c5074_28 (e : Evidence) :
    review check_b51ae05c5074_28 e = .conflict ↔ conflictFacts check_b51ae05c5074_28 e :=
  conflict_iff check_b51ae05c5074_28 e
example : tests check_b51ae05c5074_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十一条（节选）　禁止任何单位或者个人向河流、沟渠、湖泊、水库及其最高水位线以下的滩地和岸坡、耕地、林地、湿地、草地、道路、桥涵以及法律法规规定的其他地点倾倒、堆放、贮存煤矸石。
直接禁止行为
-/
def check_b9de4df9ca9e_11 : Rule := ⟨.direct, "", "", "任何单位或者个人向河流、沟渠、湖泊、水库及其最高水位线以下的滩地和岸坡、耕地、林地、湿地、草地、道路、桥涵以及法律法规规定的其他地点倾倒、堆放、贮存煤矸石"⟩
theorem rule_b9de4df9ca9e_11 (e : Evidence) :
    review check_b9de4df9ca9e_11 e = .conflict ↔ conflictFacts check_b9de4df9ca9e_11 e :=
  conflict_iff check_b9de4df9ca9e_11 e
example : tests check_b9de4df9ca9e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十六条（节选）　禁止任何单位和个人露天筛分、焙烧煤矸石。
直接禁止行为
-/
def check_b9de4df9ca9e_16 : Rule := ⟨.direct, "", "", "任何单位和个人露天筛分、焙烧煤矸石"⟩
theorem rule_b9de4df9ca9e_16 (e : Evidence) :
    review check_b9de4df9ca9e_16 e = .conflict ↔ conflictFacts check_b9de4df9ca9e_16 e :=
  conflict_iff check_b9de4df9ca9e_16 e
example : tests check_b9de4df9ca9e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第八条（节选）　未通过协议取得特许经营权的企业，不得从事餐厨垃圾的收集、运输和处置活动。
直接禁止行为
-/
def check_0a4ac5aa7591_8 : Rule := ⟨.direct, "未通过协议取得特许经营权的企业，", "", "从事餐厨垃圾的收集、运输和处置活动"⟩
theorem rule_0a4ac5aa7591_8 (e : Evidence) :
    review check_0a4ac5aa7591_8 e = .conflict ↔ conflictFacts check_0a4ac5aa7591_8 e :=
  conflict_iff check_0a4ac5aa7591_8 e
example : tests check_0a4ac5aa7591_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第十五条（节选）　禁止利用餐厨垃圾提炼加工食用油脂；
直接禁止行为
-/
def check_0a4ac5aa7591_15 : Rule := ⟨.direct, "", "", "利用餐厨垃圾提炼加工食用油脂"⟩
theorem rule_0a4ac5aa7591_15 (e : Evidence) :
    review check_0a4ac5aa7591_15 e = .conflict ↔ conflictFacts check_0a4ac5aa7591_15 e :=
  conflict_iff check_0a4ac5aa7591_15 e
example : tests check_0a4ac5aa7591_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
