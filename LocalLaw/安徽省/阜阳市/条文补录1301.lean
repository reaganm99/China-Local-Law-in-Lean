import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三十二条（节选）　相关单位在项目后续报建或者验收环节，原则上不得增加清单外的要求。
直接禁止行为
-/
def check_3c6a2eefc720_32 : Rule := ⟨.direct, "相关单位在项目后续报建或者验收环节，原则上", "", "增加清单外的要求"⟩
theorem rule_3c6a2eefc720_32 (e : Evidence) :
    review check_3c6a2eefc720_32 e = .conflict ↔ conflictFacts check_3c6a2eefc720_32 e :=
  conflict_iff check_3c6a2eefc720_32 e
example : tests check_3c6a2eefc720_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第十一条（节选）　重点管理区内不得饲养禁养犬。
直接禁止行为
-/
def check_4f3fb5581378_11 : Rule := ⟨.direct, "重点管理区内", "", "饲养禁养犬"⟩
theorem rule_4f3fb5581378_11 (e : Evidence) :
    review check_4f3fb5581378_11 e = .conflict ↔ conflictFacts check_4f3fb5581378_11 e :=
  conflict_iff check_4f3fb5581378_11 e
example : tests check_4f3fb5581378_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第二十五条（节选）　鼓励行业协会、动物保护组织、动物诊疗机构和志愿者参与犬只收容、领养等救助活动，但不得从事经营活动。
直接禁止行为
-/
def check_4f3fb5581378_25 : Rule := ⟨.direct, "鼓励行业协会、动物保护组织、动物诊疗机构和志愿者参与犬只收容、领养等救助活动，但", "", "从事经营活动"⟩
theorem rule_4f3fb5581378_25 (e : Evidence) :
    review check_4f3fb5581378_25 e = .conflict ↔ conflictFacts check_4f3fb5581378_25 e :=
  conflict_iff check_4f3fb5581378_25 e
example : tests check_4f3fb5581378_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十六条（节选）　禁止将深层地下水作为地下水源热泵系统的水源。
直接禁止行为
-/
def check_399ec06182be_16 : Rule := ⟨.direct, "", "", "将深层地下水作为地下水源热泵系统的水源"⟩
theorem rule_399ec06182be_16 (e : Evidence) :
    review check_399ec06182be_16 e = .conflict ↔ conflictFacts check_399ec06182be_16 e :=
  conflict_iff check_399ec06182be_16 e
example : tests check_399ec06182be_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十四条（节选）　具有转输功能的自建排水设施，不得妨碍上游雨水、污水的排放；
直接禁止行为
-/
def check_7cad9ed62e72_14 : Rule := ⟨.direct, "具有转输功能的自建排水设施，", "", "妨碍上游雨水、污水的排放"⟩
theorem rule_7cad9ed62e72_14 (e : Evidence) :
    review check_7cad9ed62e72_14 e = .conflict ↔ conflictFacts check_7cad9ed62e72_14 e :=
  conflict_iff check_7cad9ed62e72_14 e
example : tests check_7cad9ed62e72_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二十一条（节选）　排水监测机构不得向排水户收取费用。
直接禁止行为
-/
def check_7cad9ed62e72_21 : Rule := ⟨.direct, "排水监测机构", "", "向排水户收取费用"⟩
theorem rule_7cad9ed62e72_21 (e : Evidence) :
    review check_7cad9ed62e72_21 e = .conflict ↔ conflictFacts check_7cad9ed62e72_21 e :=
  conflict_iff check_7cad9ed62e72_21 e
example : tests check_7cad9ed62e72_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第三十二条（节选）　禁止在城市绿地内堆放物品、停放车辆、设摊经营、烧烤宿营、取土挖窖、饲养家禽、种植蔬菜或者农作物。
直接禁止行为
-/
def check_a46551985046_32 : Rule := ⟨.direct, "", "", "在城市绿地内堆放物品、停放车辆、设摊经营、烧烤宿营、取土挖窖、饲养家禽、种植蔬菜或者农作物"⟩
theorem rule_a46551985046_32 (e : Evidence) :
    review check_a46551985046_32 e = .conflict ↔ conflictFacts check_a46551985046_32 e :=
  conflict_iff check_a46551985046_32 e
example : tests check_a46551985046_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第七条（节选）　生活垃圾处理费专项用于生活垃圾的分类、收集、运输和处置，严禁挪作他用。
直接禁止行为
-/
def check_3e9bab3be2d2_7 : Rule := ⟨.direct, "生活垃圾处理费专项用于生活垃圾的分类、收集、运输和处置，", "", "挪作他用"⟩
theorem rule_3e9bab3be2d2_7 (e : Evidence) :
    review check_3e9bab3be2d2_7 e = .conflict ↔ conflictFacts check_3e9bab3be2d2_7 e :=
  conflict_iff check_3e9bab3be2d2_7 e
example : tests check_3e9bab3be2d2_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十一条（节选）　在分散式饮用水水源保护范围内，不得清洗盛农药容器、有农药残留的容器或者衣物；
直接禁止行为
-/
def check_52420e97313a_21 : Rule := ⟨.direct, "在分散式饮用水水源保护范围内，", "", "清洗盛农药容器、有农药残留的容器或者衣物"⟩
theorem rule_52420e97313a_21 (e : Evidence) :
    review check_52420e97313a_21 e = .conflict ↔ conflictFacts check_52420e97313a_21 e :=
  conflict_iff check_52420e97313a_21 e
example : tests check_52420e97313a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
