import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_6a796ffe9ec2_49 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6a796ffe9ec2_49 (e : Evidence) :
    review check_6a796ffe9ec2_49 e = .missing ↔ gap check_6a796ffe9ec2_49 e :=
  gap_iff check_6a796ffe9ec2_49 e
example : tests check_6a796ffe9ec2_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十八条（节选）　公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行日期。
登记备案要求
-/
def check_6a796ffe9ec2_58 : Rule := ⟨"公告", none, "", none, .register, "载明", "该地方性法规的制定机关、批准机关和通过、批准、施行日期"⟩
theorem rule_6a796ffe9ec2_58 (e : Evidence) :
    review check_6a796ffe9ec2_58 e = .missing ↔ gap check_6a796ffe9ec2_58 e :=
  gap_iff check_6a796ffe9ec2_58 e
example : tests check_6a796ffe9ec2_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六十五条（节选）　地方性法规清理情况以及处理意见，应当向主任会议报告。
报告报送要求
-/
def check_6a796ffe9ec2_65 : Rule := ⟨"地方性法规清理情况以及处理意见，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_6a796ffe9ec2_65 (e : Evidence) :
    review check_6a796ffe9ec2_65 e = .missing ↔ gap check_6a796ffe9ec2_65 e :=
  gap_iff check_6a796ffe9ec2_65 e
example : tests check_6a796ffe9ec2_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第九条（节选）　选用的村级河（湖）长及巡查保护水域等相关信息应当在乡、村两级公开。
公示公开要求
-/
def check_8ed7f38ad01a_9 : Rule := ⟨"选用的村级河（湖）长及巡查保护水域等相关信息", none, "在乡、村两级", none, .publish, "公开", ""⟩
theorem rule_8ed7f38ad01a_9 (e : Evidence) :
    review check_8ed7f38ad01a_9 e = .missing ↔ gap check_8ed7f38ad01a_9 e :=
  gap_iff check_8ed7f38ad01a_9 e
example : tests check_8ed7f38ad01a_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十八条（节选）　限期未整改的，县级河长制办公室应当向县级河（湖）长报告。
报告报送要求
-/
def check_8ed7f38ad01a_18 : Rule := ⟨"限期未整改的，县级河长制办公室", none, "向县级河（湖）长", none, .report, "报告", ""⟩
theorem rule_8ed7f38ad01a_18 (e : Evidence) :
    review check_8ed7f38ad01a_18 e = .missing ↔ gap check_8ed7f38ad01a_18 e :=
  gap_iff check_8ed7f38ad01a_18 e
example : tests check_8ed7f38ad01a_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第七条（节选）　市、县（区）人民政府应当向本级人民代表大会常务委员会报告蒙顶山茶文化保护工作情况。
报告报送要求
-/
def check_38cd5cd7c107_7 : Rule := ⟨"市、县（区）人民政府", none, "向本级人民代表大会常务委员会", none, .report, "报告", "蒙顶山茶文化保护工作情况"⟩
theorem rule_38cd5cd7c107_7 (e : Evidence) :
    review check_38cd5cd7c107_7 e = .missing ↔ gap check_38cd5cd7c107_7 e :=
  gap_iff check_38cd5cd7c107_7 e
example : tests check_38cd5cd7c107_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
