import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十六条（节选）　市、县（市）区人民政府应当根据国家有关规定，适时开展本市民营经济统计监测，
依明示要求办理
-/
def check_f29c50d73e8b_26 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据国家有关规定", "适时开展本市民营经济统计监测"⟩
theorem rule_f29c50d73e8b_26 (e : Evidence) :
    review check_f29c50d73e8b_26 e = .missing ↔ gap check_f29c50d73e8b_26 e :=
  gap_iff check_f29c50d73e8b_26 e
example : tests check_f29c50d73e8b_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十二条（节选）　城市供水单位应当根据城市供水年度计划，编制供水工程建设、改造方案，
依明示要求办理
-/
def check_32a51c9df1f8_12 : Rule := ⟨"城市供水单位", .instruction, "根据城市供水年度计划", "编制供水工程建设、改造方案"⟩
theorem rule_32a51c9df1f8_12 (e : Evidence) :
    review check_32a51c9df1f8_12 e = .missing ↔ gap check_32a51c9df1f8_12 e :=
  gap_iff check_32a51c9df1f8_12 e
example : tests check_32a51c9df1f8_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第二十二条（节选）　市和县（市）区人民政府应当根据区域煤炭消费总量控制目标，制定本地区煤炭消费总量控制计划并组织实施。
根据实际情况办理
-/
def check_326ad5b7b7fa_22 : Rule := ⟨"市和县（市）区人民政府", .circumstance, "根据区域煤炭消费总量控制目标", "制定本地区煤炭消费总量控制计划并组织实施"⟩
theorem rule_326ad5b7b7fa_22 (e : Evidence) :
    review check_326ad5b7b7fa_22 e = .missing ↔ gap check_326ad5b7b7fa_22 e :=
  gap_iff check_326ad5b7b7fa_22 e
example : tests check_326ad5b7b7fa_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十八条（节选）　各类施工工地应当按照国家、省、市有关规定，采取围挡设立、物料堆放覆盖、出入车辆冲洗、施工现场地面硬化、混凝土密闭搅拌等防尘措施。
依明示要求办理
-/
def check_326ad5b7b7fa_38 : Rule := ⟨"各类施工工地", .instruction, "按照国家、省、市有关规定", "采取围挡设立、物料堆放覆盖、出入车辆冲洗、施工现场地面硬化、混凝土密闭搅拌等防尘措施"⟩
theorem rule_326ad5b7b7fa_38 (e : Evidence) :
    review check_326ad5b7b7fa_38 e = .missing ↔ gap check_326ad5b7b7fa_38 e :=
  gap_iff check_326ad5b7b7fa_38 e
example : tests check_326ad5b7b7fa_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第二十五条（节选）　市物业行政主管部门应当根据住宅小区的配套设施设备建设与维护、物业服务内容、物业服务人管理等情况，制定物业服务评级办法，
根据实际情况办理
-/
def check_c3e7ee6c0924_25 : Rule := ⟨"市物业行政主管部门", .circumstance, "根据住宅小区的配套设施设备建设与维护、物业服务内容、物业服务人管理等情况", "制定物业服务评级办法"⟩
theorem rule_c3e7ee6c0924_25 (e : Evidence) :
    review check_c3e7ee6c0924_25 e = .missing ↔ gap check_c3e7ee6c0924_25 e :=
  gap_iff check_c3e7ee6c0924_25 e
example : tests check_c3e7ee6c0924_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
