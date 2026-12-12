import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第二十六条（节选）　县级以上人民政府应当建立非物质文化遗产代表性项目相关文化产品和文化服务的消费促进机制，
建立或设立事项
-/
def check_06aadd6bd363_26 : Rule := ⟨.establish, "县级以上人民政府", "非物质文化遗产代表性项目相关文化产品和文化服务的消费促进机制"⟩
theorem rule_06aadd6bd363_26 (e : Evidence) :
    review check_06aadd6bd363_26 e = .missing ↔ gap check_06aadd6bd363_26 e :=
  gap_iff check_06aadd6bd363_26 e
example : tests check_06aadd6bd363_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十八条（节选）　国家机关、企业事业单位、群团组织、基层群众性自治组织等应当将文明行为规范纳入本单位职业规范要求和岗位培训内容；
纳入或列入事项
-/
def check_9d27e3a0d5f8_38 : Rule := ⟨.includeIn "本单位职业规范要求和岗位培训内容", "国家机关、企业事业单位、群团组织、基层群众性自治组织等", "文明行为规范"⟩
theorem rule_9d27e3a0d5f8_38 (e : Evidence) :
    review check_9d27e3a0d5f8_38 e = .missing ↔ gap check_9d27e3a0d5f8_38 e :=
  gap_iff check_9d27e3a0d5f8_38 e
example : tests check_9d27e3a0d5f8_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十三条（节选）　电梯使用管理单位应当建立电梯安全技术档案。
建立或设立事项
-/
def check_4f107cc1857d_23 : Rule := ⟨.establish, "电梯使用管理单位", "电梯安全技术档案"⟩
theorem rule_4f107cc1857d_23 (e : Evidence) :
    review check_4f107cc1857d_23 e = .missing ↔ gap check_4f107cc1857d_23 e :=
  gap_iff check_4f107cc1857d_23 e
example : tests check_4f107cc1857d_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
