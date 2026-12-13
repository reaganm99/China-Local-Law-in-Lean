import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十八条（节选）　农业机械生产者应当建立健全质量保障控制体系，
建立与健全事项
-/
def check_1feeab2ab626_18 : Rule := ⟨.both, "农业机械生产者", "质量保障控制体系"⟩
theorem rule_1feeab2ab626_18 (e : Evidence) :
    review check_1feeab2ab626_18 e = .missing ↔ gap check_1feeab2ab626_18 e :=
  gap_iff check_1feeab2ab626_18 e
example : tests check_1feeab2ab626_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十九条（节选）　农村集体经济组织应当建立健全固定资产管理使用制度，
建立与健全事项
-/
def check_381786643e01_19 : Rule := ⟨.both, "农村集体经济组织", "固定资产管理使用制度"⟩
theorem rule_381786643e01_19 (e : Evidence) :
    review check_381786643e01_19 e = .missing ↔ gap check_381786643e01_19 e :=
  gap_iff check_381786643e01_19 e
example : tests check_381786643e01_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十九条（节选）　测绘成果保管单位应当建立健全测绘成果保管制度和基础测绘成果的异地备份存放制度，
建立与健全事项
-/
def check_4b95d4548d2d_29 : Rule := ⟨.both, "测绘成果保管单位", "测绘成果保管制度和基础测绘成果的异地备份存放制度"⟩
theorem rule_4b95d4548d2d_29 (e : Evidence) :
    review check_4b95d4548d2d_29 e = .missing ↔ gap check_4b95d4548d2d_29 e :=
  gap_iff check_4b95d4548d2d_29 e
example : tests check_4b95d4548d2d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十二条（节选）　机动车维修单位应当建立维修车辆登记制度，
建立或设立事项
-/
def check_bed1f4886268_12 : Rule := ⟨.establish, "机动车维修单位", "维修车辆登记制度"⟩
theorem rule_bed1f4886268_12 (e : Evidence) :
    review check_bed1f4886268_12 e = .missing ↔ gap check_bed1f4886268_12 e :=
  gap_iff check_bed1f4886268_12 e
example : tests check_bed1f4886268_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十三条（节选）　学校、幼儿园应当建立预防性侵害、性骚扰未成年人工作制度，
建立或设立事项
-/
def check_5206f77c34a1_23 : Rule := ⟨.establish, "学校、幼儿园", "预防性侵害、性骚扰未成年人工作制度"⟩
theorem rule_5206f77c34a1_23 (e : Evidence) :
    review check_5206f77c34a1_23 e = .missing ↔ gap check_5206f77c34a1_23 e :=
  gap_iff check_5206f77c34a1_23 e
example : tests check_5206f77c34a1_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十七条（节选）　粮食和储备行政管理部门应当建立健全自治区粮食安全监管信息化平台，
建立与健全事项
-/
def check_66cf3fe83bc4_37 : Rule := ⟨.both, "粮食和储备行政管理部门", "自治区粮食安全监管信息化平台"⟩
theorem rule_66cf3fe83bc4_37 (e : Evidence) :
    review check_66cf3fe83bc4_37 e = .missing ↔ gap check_66cf3fe83bc4_37 e :=
  gap_iff check_66cf3fe83bc4_37 e
example : tests check_66cf3fe83bc4_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
