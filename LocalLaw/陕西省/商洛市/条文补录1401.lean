import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第十九条（节选）　农村居民饮水安全工程的勘察、设计、施工和监理，应当符合国家有关技术标准和规范；
规定要求核对
-/
def check_fa45f9e20bd7_19 : Rule := ⟨.provisions, "农村居民饮水安全工程的勘察、设计、施工和监理，", "符合", "国家有关技术标准和规范", []⟩
theorem rule_fa45f9e20bd7_19 (e : Evidence) :
    review check_fa45f9e20bd7_19 e = .unmet ↔ gap check_fa45f9e20bd7_19 e :=
  gap_iff check_fa45f9e20bd7_19 e
example : tests check_fa45f9e20bd7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第四条（节选）　排放污染物，应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_b5e6b62656eb_4 : Rule := ⟨.provisions, "排放污染物，", "符合", "污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_b5e6b62656eb_4 (e : Evidence) :
    review check_b5e6b62656eb_4 e = .unmet ↔ gap check_b5e6b62656eb_4 e :=
  gap_iff check_b5e6b62656eb_4 e
example : tests check_b5e6b62656eb_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
