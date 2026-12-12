import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十一条（节选）　农田防护林建设应当遵循因害设防、因地制宜、节约用地的原则，
并列原则核对
-/
def check_2f7c55b5111f_11 : Rule := ⟨.principles, "农田防护林建设", "遵循", "因害设防", ["因地制宜", "节约用地"]⟩
theorem rule_2f7c55b5111f_11 (e : Evidence) :
    review check_2f7c55b5111f_11 e = .unmet ↔ gap check_2f7c55b5111f_11 e :=
  gap_iff check_2f7c55b5111f_11 e
example : tests check_2f7c55b5111f_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十四条（节选）　工业、服务业用水应当遵守取水总量控制和定额管理要求。
规定要求核对
-/
def check_1df3539796b1_14 : Rule := ⟨.provisions, "工业、服务业用水", "遵守", "取水总量控制和定额管理要求", []⟩
theorem rule_1df3539796b1_14 (e : Evidence) :
    review check_1df3539796b1_14 e = .unmet ↔ gap check_1df3539796b1_14 e :=
  gap_iff check_1df3539796b1_14 e
example : tests check_1df3539796b1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二十条（节选）　城市供水、排水设施建设应当符合城市规划要求，
规划方案核对
-/
def check_bdbdb847ecdf_20 : Rule := ⟨.planning, "城市供水、排水设施建设", "符合", "城市规划要求", []⟩
theorem rule_bdbdb847ecdf_20 (e : Evidence) :
    review check_bdbdb847ecdf_20 e = .unmet ↔ gap check_bdbdb847ecdf_20 e :=
  gap_iff check_bdbdb847ecdf_20 e
example : tests check_bdbdb847ecdf_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
