import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十六条（节选）　新建、改建、扩建服务区、加油（充电）站、收费站等交通工程设施，应当符合交通沿线特色风貌规划要求。
规划方案核对
-/
def check_0425870c453e_16 : Rule := ⟨.planning, "新建、改建、扩建服务区、加油（充电）站、收费站等交通工程设施，", "符合", "交通沿线特色风貌规划要求", []⟩
theorem rule_0425870c453e_16 (e : Evidence) :
    review check_0425870c453e_16 e = .unmet ↔ gap check_0425870c453e_16 e :=
  gap_iff check_0425870c453e_16 e
example : tests check_0425870c453e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
