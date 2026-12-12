import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十七条（节选）　对未实行雨污分流的地区，应当按照城镇排水与污水处理规划要求，进行雨水、污水收集设施分流改造。
依明示要求办理
-/
def check_4454751c6179_37 : Rule := ⟨"对未实行雨污分流的地区，", .instruction, "按照城镇排水与污水处理规划要求", "进行雨水、污水收集设施分流改造"⟩
theorem rule_4454751c6179_37 (e : Evidence) :
    review check_4454751c6179_37 e = .missing ↔ gap check_4454751c6179_37 e :=
  gap_iff check_4454751c6179_37 e
example : tests check_4454751c6179_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度。
依明示要求办理
-/
def check_470d261d03ac_21 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照产生者付费原则", "建立生活垃圾处理收费制度"⟩
theorem rule_470d261d03ac_21 (e : Evidence) :
    review check_470d261d03ac_21 e = .missing ↔ gap check_470d261d03ac_21 e :=
  gap_iff check_470d261d03ac_21 e
example : tests check_470d261d03ac_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第二十六条（节选）　市、靖边县人民政府应当根据统万城遗址保护规划要求，加强统万城遗址保护利用设施和遗址公园及其相关配套的基础设施建设，
依明示要求办理
-/
def check_e57a31b82af3_26 : Rule := ⟨"市、靖边县人民政府", .instruction, "根据统万城遗址保护规划要求", "加强统万城遗址保护利用设施和遗址公园及其相关配套的基础设施建设"⟩
theorem rule_e57a31b82af3_26 (e : Evidence) :
    review check_e57a31b82af3_26 e = .missing ↔ gap check_e57a31b82af3_26 e :=
  gap_iff check_e57a31b82af3_26 e
example : tests check_e57a31b82af3_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当根据本行政区域水资源自然禀赋和经济社会发展需要，调整优化产业结构、产业布局和产业规模，
根据实际情况办理
-/
def check_749cf656eb43_26 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域水资源自然禀赋和经济社会发展需要", "调整优化产业结构、产业布局和产业规模"⟩
theorem rule_749cf656eb43_26 (e : Evidence) :
    review check_749cf656eb43_26 e = .missing ↔ gap check_749cf656eb43_26 e :=
  gap_iff check_749cf656eb43_26 e
example : tests check_749cf656eb43_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当根据本行政区域水资源利用状况和经济发展水平，合理调整农作物种植结构以及农林牧渔业用水结构，
根据实际情况办理
-/
def check_749cf656eb43_29 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域水资源利用状况和经济发展水平", "合理调整农作物种植结构以及农林牧渔业用水结构"⟩
theorem rule_749cf656eb43_29 (e : Evidence) :
    review check_749cf656eb43_29 e = .missing ↔ gap check_749cf656eb43_29 e :=
  gap_iff check_749cf656eb43_29 e
example : tests check_749cf656eb43_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十五条（节选）　采煤企业应当根据非常规水利用规划，制定本企业煤炭矿井水综合利用方案，
依明示要求办理
-/
def check_749cf656eb43_35 : Rule := ⟨"采煤企业", .instruction, "根据非常规水利用规划", "制定本企业煤炭矿井水综合利用方案"⟩
theorem rule_749cf656eb43_35 (e : Evidence) :
    review check_749cf656eb43_35 e = .missing ↔ gap check_749cf656eb43_35 e :=
  gap_iff check_749cf656eb43_35 e
example : tests check_749cf656eb43_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
