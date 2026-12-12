import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十条（节选）　重点管理区内禁止饲养烈性犬。
直接禁止行为
-/
def check_4442d830991b_10 : Rule := ⟨.direct, "重点管理区内", "", "饲养烈性犬"⟩
theorem rule_4442d830991b_10 (e : Evidence) :
    review check_4442d830991b_10 e = .conflict ↔ conflictFacts check_4442d830991b_10 e :=
  conflict_iff check_4442d830991b_10 e
example : tests check_4442d830991b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十八条（节选）　禁止携带犬只乘坐公共交通工具；
直接禁止行为
-/
def check_4442d830991b_18 : Rule := ⟨.direct, "", "", "携带犬只乘坐公共交通工具"⟩
theorem rule_4442d830991b_18 (e : Evidence) :
    review check_4442d830991b_18 e = .conflict ↔ conflictFacts check_4442d830991b_18 e :=
  conflict_iff check_4442d830991b_18 e
example : tests check_4442d830991b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十九条（节选）　禁止占用道路、桥梁、地下通道等公共场所饲养犬只。
直接禁止行为
-/
def check_4442d830991b_19 : Rule := ⟨.direct, "", "", "占用道路、桥梁、地下通道等公共场所饲养犬只"⟩
theorem rule_4442d830991b_19 (e : Evidence) :
    review check_4442d830991b_19 e = .conflict ↔ conflictFacts check_4442d830991b_19 e :=
  conflict_iff check_4442d830991b_19 e
example : tests check_4442d830991b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第二十六条（节选）　禁止在重点管理区内从事犬只经营性养殖和烈性犬的销售活动。
直接禁止行为
-/
def check_4442d830991b_26 : Rule := ⟨.direct, "", "", "在重点管理区内从事犬只经营性养殖和烈性犬的销售活动"⟩
theorem rule_4442d830991b_26 (e : Evidence) :
    review check_4442d830991b_26 e = .conflict ↔ conflictFacts check_4442d830991b_26 e :=
  conflict_iff check_4442d830991b_26 e
example : tests check_4442d830991b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第十三条（节选）　任何单位和个人不得擅自占用城市绿化用地；
擅自行为限制
-/
def check_f4b7ae0af577_13 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "占用城市绿化用地"⟩
theorem rule_f4b7ae0af577_13 (e : Evidence) :
    review check_f4b7ae0af577_13 e = .conflict ↔ conflictFacts check_f4b7ae0af577_13 e :=
  conflict_iff check_f4b7ae0af577_13 e
example : tests check_f4b7ae0af577_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十五条（节选）　禁止在中小学校学生上下学接送区域设置路内停车泊位。
直接禁止行为
-/
def check_f4b7ae0af577_25 : Rule := ⟨.direct, "", "", "在中小学校学生上下学接送区域设置路内停车泊位"⟩
theorem rule_f4b7ae0af577_25 (e : Evidence) :
    review check_f4b7ae0af577_25 e = .conflict ↔ conflictFacts check_f4b7ae0af577_25 e :=
  conflict_iff check_f4b7ae0af577_25 e
example : tests check_f4b7ae0af577_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第十一条（节选）　禁止任何单位或者个人向江河、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律、法规规定的其他地点倾倒、堆放、贮存建筑垃圾。
直接禁止行为
-/
def check_307eb7b3cb39_11 : Rule := ⟨.direct, "", "", "任何单位或者个人向江河、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律、法规规定的其他地点倾倒、堆放、贮存建筑垃圾"⟩
theorem rule_307eb7b3cb39_11 (e : Evidence) :
    review check_307eb7b3cb39_11 e = .conflict ↔ conflictFacts check_307eb7b3cb39_11 e :=
  conflict_iff check_307eb7b3cb39_11 e
example : tests check_307eb7b3cb39_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
