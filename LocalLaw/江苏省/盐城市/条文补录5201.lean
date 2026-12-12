import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十条（节选）　宾馆酒店的用水、用气、用电、用热收费标准应当按照国家有关规定与工业企业相同。
单类引用要求核对
-/
def check_823df23ae0bf_30 : Rule :=
  ⟨"宾馆酒店的用水、用气、用电、用热收费标准应当", "按照国家有关规定", .national, none, "与工业企业相同"⟩
theorem rule_823df23ae0bf_30 (e : Evidence) :
    review check_823df23ae0bf_30 e = .conforms ↔ aligned check_823df23ae0bf_30 e :=
  aligned_iff check_823df23ae0bf_30 e
example : tests check_823df23ae0bf_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十三条（节选）　符合全国重点文物保护单位和省级文物保护单位条件的，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_5af94f86c7f5_13 : Rule :=
  ⟨"符合全国重点文物保护单位和省级文物保护单位条件的，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_5af94f86c7f5_13 (e : Evidence) :
    review check_5af94f86c7f5_13 e = .conforms ↔ aligned check_5af94f86c7f5_13 e :=
  aligned_iff check_5af94f86c7f5_13 e
example : tests check_5af94f86c7f5_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十四条（节选）　黄海湿地名录中省级以上重要湿地的认定和调整，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_621d53efe274_14 : Rule :=
  ⟨"黄海湿地名录中省级以上重要湿地的认定和调整，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_621d53efe274_14 (e : Evidence) :
    review check_621d53efe274_14 e = .conforms ↔ aligned check_621d53efe274_14 e :=
  aligned_iff check_621d53efe274_14 e
example : tests check_621d53efe274_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十七条（节选）　黄海湿地内的自然保护区、湿地公园、湿地保护小区的设立、调整和管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_621d53efe274_17 : Rule :=
  ⟨"黄海湿地内的自然保护区、湿地公园、湿地保护小区的设立、调整和管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_621d53efe274_17 (e : Evidence) :
    review check_621d53efe274_17 e = .conforms ↔ aligned check_621d53efe274_17 e :=
  aligned_iff check_621d53efe274_17 e
example : tests check_621d53efe274_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
