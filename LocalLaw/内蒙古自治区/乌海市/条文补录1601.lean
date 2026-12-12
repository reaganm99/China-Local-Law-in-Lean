import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第四条（节选）　市、区人民政府应当建立物业管理激励机制，
建立或设立事项
-/
def check_c3302dcfc62a_4 : Rule := ⟨.establish, "市、区人民政府", "物业管理激励机制"⟩
theorem rule_c3302dcfc62a_4 (e : Evidence) :
    review check_c3302dcfc62a_4 e = .missing ↔ gap check_c3302dcfc62a_4 e :=
  gap_iff check_c3302dcfc62a_4 e
example : tests check_c3302dcfc62a_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第六条（节选）　市、区人民政府应当将可降解材料产业发展纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_e23b1d2ad508_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区人民政府", "可降解材料产业发展"⟩
theorem rule_e23b1d2ad508_6 (e : Evidence) :
    review check_e23b1d2ad508_6 e = .missing ↔ gap check_e23b1d2ad508_6 e :=
  gap_iff check_e23b1d2ad508_6 e
example : tests check_e23b1d2ad508_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十条（节选）　市、区人民政府应当制定地下水超采区域自备机电井关闭计划及方案。
制定文件
-/
def check_219fd1f3191a_10 : Rule := ⟨.formulate, "市、区人民政府", "地下水超采区域自备机电井关闭计划及方案"⟩
theorem rule_219fd1f3191a_10 (e : Evidence) :
    review check_219fd1f3191a_10 e = .missing ↔ gap check_219fd1f3191a_10 e :=
  gap_iff check_219fd1f3191a_10 e
example : tests check_219fd1f3191a_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十条（节选）　市、区人民政府应当建立和完善部门间城市综合管理信息共享、案件移送和结案反馈等协同配合机制。
建立与健全事项
-/
def check_86381279d0c8_10 : Rule := ⟨.both, "市、区人民政府", "部门间城市综合管理信息共享、案件移送和结案反馈等协同配合机制"⟩
theorem rule_86381279d0c8_10 (e : Evidence) :
    review check_86381279d0c8_10 e = .missing ↔ gap check_86381279d0c8_10 e :=
  gap_iff check_86381279d0c8_10 e
example : tests check_86381279d0c8_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第六条（节选）　市人民政府、海勃湾区人民政府应当将海勃湾生态涵养区的保护、建设和管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c28a15f0abe8_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、海勃湾区人民政府", "海勃湾生态涵养区的保护、建设和管理工作"⟩
theorem rule_c28a15f0abe8_6 (e : Evidence) :
    review check_c28a15f0abe8_6 e = .missing ↔ gap check_c28a15f0abe8_6 e :=
  gap_iff check_c28a15f0abe8_6 e
example : tests check_c28a15f0abe8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第十九条（节选）　市、区人民政府自然资源主管部门应当将矿区生态修复费用提取与使用情况、年度治理计划编制情况、矿区生态修复方案的审查情况、执行和验收情况列入矿业权人勘查开采信息公示系统。
纳入或列入事项
-/
def check_57ba10c74ad3_19 : Rule := ⟨.includeIn "矿业权人勘查开采信息公示系统", "市、区人民政府自然资源主管部门", "矿区生态修复费用提取与使用情况、年度治理计划编制情况、矿区生态修复方案的审查情况、执行和验收情况"⟩
theorem rule_57ba10c74ad3_19 (e : Evidence) :
    review check_57ba10c74ad3_19 e = .missing ↔ gap check_57ba10c74ad3_19 e :=
  gap_iff check_57ba10c74ad3_19 e
example : tests check_57ba10c74ad3_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十二条（节选）　市、区人民政府应当建立健全水权交易市场机制，
建立与健全事项
-/
def check_8e3948ef8961_12 : Rule := ⟨.both, "市、区人民政府", "水权交易市场机制"⟩
theorem rule_8e3948ef8961_12 (e : Evidence) :
    review check_8e3948ef8961_12 e = .missing ↔ gap check_8e3948ef8961_12 e :=
  gap_iff check_8e3948ef8961_12 e
example : tests check_8e3948ef8961_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二十七条（节选）　市、区人民政府水行政主管部门应当建立黄河河道检查制度，
建立或设立事项
-/
def check_913cf19ad073_27 : Rule := ⟨.establish, "市、区人民政府水行政主管部门", "黄河河道检查制度"⟩
theorem rule_913cf19ad073_27 (e : Evidence) :
    review check_913cf19ad073_27 e = .missing ↔ gap check_913cf19ad073_27 e :=
  gap_iff check_913cf19ad073_27 e
example : tests check_913cf19ad073_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
