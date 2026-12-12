import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第二十四条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_9585e9b28bbf_24 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_9585e9b28bbf_24 (e : Evidence) :
    review check_9585e9b28bbf_24 e = .missing ↔ gap check_9585e9b28bbf_24 e :=
  gap_iff check_9585e9b28bbf_24 e
example : tests check_9585e9b28bbf_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第十五条（节选）　划定的森林防火区和森林防火高火险区应当向社会公布。
公示公开要求
-/
def check_0fb1064fbee3_15 : Rule := ⟨"划定的森林防火区和森林防火高火险区", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0fb1064fbee3_15 (e : Evidence) :
    review check_0fb1064fbee3_15 e = .missing ↔ gap check_0fb1064fbee3_15 e :=
  gap_iff check_0fb1064fbee3_15 e
example : tests check_0fb1064fbee3_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十五条（节选）　革命遗址保护名录应当载明革命遗址的名称、类型、产权归属、地理坐标、四至界线、面积、地形图及其文化内涵、历史价值等内容。
登记备案要求
-/
def check_5db6512e4cd0_15 : Rule := ⟨"革命遗址保护名录", none, "", none, .register, "载明", "革命遗址的名称、类型、产权归属、地理坐标、四至界线、面积、地形图及其文化内涵、历史价值等内容"⟩
theorem rule_5db6512e4cd0_15 (e : Evidence) :
    review check_5db6512e4cd0_15 e = .missing ↔ gap check_5db6512e4cd0_15 e :=
  gap_iff check_5db6512e4cd0_15 e
example : tests check_5db6512e4cd0_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
