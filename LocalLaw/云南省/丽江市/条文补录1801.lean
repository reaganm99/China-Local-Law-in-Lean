import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十四条（节选）　市、县（区）人民政府应当按照城市总体规划和城市建设专项规划的要求，建设城市道路、绿地停车场、停车泊位和充电（气）设施、公交站点、出租车停靠点、公厕、垃圾中转站等市政公用设施，
依明示要求办理
-/
def check_66e083786c55_14 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照城市总体规划和城市建设专项规划的要求", "建设城市道路、绿地停车场、停车泊位和充电（气）设施、公交站点、出租车停靠点、公厕、垃圾中转站等市政公用设施"⟩
theorem rule_66e083786c55_14 (e : Evidence) :
    review check_66e083786c55_14 e = .missing ↔ gap check_66e083786c55_14 e :=
  gap_iff check_66e083786c55_14 e
example : tests check_66e083786c55_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第三十条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_7e89b130f6b0_30 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_7e89b130f6b0_30 (e : Evidence) :
    review check_7e89b130f6b0_30 e = .missing ↔ gap check_7e89b130f6b0_30 e :=
  gap_iff check_7e89b130f6b0_30 e
example : tests check_7e89b130f6b0_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第八条（节选）　市、县（区）人民政府应当根据本行政区域经济社会发展需要、水资源开发利用和城市发展规模，加强对集中式饮用水水源地以及饮用水水源工程的统筹规划和建设。
根据实际情况办理
-/
def check_c3ea6ddcb00c_8 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据本行政区域经济社会发展需要、水资源开发利用和城市发展规模", "加强对集中式饮用水水源地以及饮用水水源工程的统筹规划和建设"⟩
theorem rule_c3ea6ddcb00c_8 (e : Evidence) :
    review check_c3ea6ddcb00c_8 e = .missing ↔ gap check_c3ea6ddcb00c_8 e :=
  gap_iff check_c3ea6ddcb00c_8 e
example : tests check_c3ea6ddcb00c_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十三条（节选）　对集中式饮用水水源地应当按照不同水域特点和确保饮用水安全的要求，划定一定面积的水域、陆域作为集中式饮用水水源保护区（以下简称保护区）。
依明示要求办理
-/
def check_c3ea6ddcb00c_13 : Rule := ⟨"对集中式饮用水水源地", .instruction, "按照不同水域特点和确保饮用水安全的要求", "划定一定面积的水域、陆域作为集中式饮用水水源保护区（以下简称保护区）"⟩
theorem rule_c3ea6ddcb00c_13 (e : Evidence) :
    review check_c3ea6ddcb00c_13 e = .missing ↔ gap check_c3ea6ddcb00c_13 e :=
  gap_iff check_c3ea6ddcb00c_13 e
example : tests check_c3ea6ddcb00c_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
