import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第八条（节选）　中心城区资江两岸新建、改建、扩建建（构）筑物的建筑风貌应当符合本市中心城区资江两岸城市设计的相关要求。
规定要求核对
-/
def check_f82e0f3bdfe6_8 : Rule := ⟨.provisions, "中心城区资江两岸新建、改建、扩建建（构）筑物的建筑风貌", "符合", "本市中心城区资江两岸城市设计的相关要求", []⟩
theorem rule_f82e0f3bdfe6_8 (e : Evidence) :
    review check_f82e0f3bdfe6_8 e = .unmet ↔ gap check_f82e0f3bdfe6_8 e :=
  gap_iff check_f82e0f3bdfe6_8 e
example : tests check_f82e0f3bdfe6_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三条（节选）　农村村民住房建设及其管理，应当遵循规划先行、先批后建、一户一宅、相对集中的原则。
并列原则核对
-/
def check_22518f8f11f9_3 : Rule := ⟨.principles, "农村村民住房建设及其管理，", "遵循", "规划先行", ["先批后建", "一户一宅", "相对集中"]⟩
theorem rule_22518f8f11f9_3 (e : Evidence) :
    review check_22518f8f11f9_3 e = .unmet ↔ gap check_22518f8f11f9_3 e :=
  gap_iff check_22518f8f11f9_3 e
example : tests check_22518f8f11f9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第八条（节选）　农村村民住房建设应当符合村庄规划，
规划方案核对
-/
def check_22518f8f11f9_8 : Rule := ⟨.planning, "农村村民住房建设", "符合", "村庄规划", []⟩
theorem rule_22518f8f11f9_8 (e : Evidence) :
    review check_22518f8f11f9_8 e = .unmet ↔ gap check_22518f8f11f9_8 e :=
  gap_iff check_22518f8f11f9_8 e
example : tests check_22518f8f11f9_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
