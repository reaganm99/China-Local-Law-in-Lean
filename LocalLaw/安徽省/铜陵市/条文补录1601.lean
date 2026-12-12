import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第五条（节选）　市和县、区人民政府及其有关部门应当建立畅通有效的政企沟通机制和常态高效的市场主体意见征集机制，
建立或设立事项
-/
def check_6de6d2071930_5 : Rule := ⟨.establish, "市和县、区人民政府及其有关部门", "畅通有效的政企沟通机制和常态高效的市场主体意见征集机制"⟩
theorem rule_6de6d2071930_5 (e : Evidence) :
    review check_6de6d2071930_5 e = .missing ↔ gap check_6de6d2071930_5 e :=
  gap_iff check_6de6d2071930_5 e
example : tests check_6de6d2071930_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第六条（节选）　市和县、区人民政府应当建立健全营商环境投诉维权机制，
建立与健全事项
-/
def check_6de6d2071930_6 : Rule := ⟨.both, "市和县、区人民政府", "营商环境投诉维权机制"⟩
theorem rule_6de6d2071930_6 (e : Evidence) :
    review check_6de6d2071930_6 e = .missing ↔ gap check_6de6d2071930_6 e :=
  gap_iff check_6de6d2071930_6 e
example : tests check_6de6d2071930_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十三条（节选）　市和县、区人民政府应当建立健全集中统一的惠企政策直达平台，
建立与健全事项
-/
def check_6de6d2071930_13 : Rule := ⟨.both, "市和县、区人民政府", "集中统一的惠企政策直达平台"⟩
theorem rule_6de6d2071930_13 (e : Evidence) :
    review check_6de6d2071930_13 e = .missing ↔ gap check_6de6d2071930_13 e :=
  gap_iff check_6de6d2071930_13 e
example : tests check_6de6d2071930_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第三条（节选）　市、县（区）人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_118ab32d3244_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市绿化建设"⟩
theorem rule_118ab32d3244_3 (e : Evidence) :
    review check_118ab32d3244_3 e = .missing ↔ gap check_118ab32d3244_3 e :=
  gap_iff check_118ab32d3244_3 e
example : tests check_118ab32d3244_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第五条（节选）　市和县、区人民政府负责本行政区域内工业遗产保护与利用工作，应当把工业遗产保护与利用纳入本级国民经济与社会发展规划，
纳入或列入事项
-/
def check_6215f8bd69db_5 : Rule := ⟨.includeIn "本级国民经济与社会发展规划", "市和县、区人民政府负责本行政区域内工业遗产保护与利用工作，", "工业遗产保护与利用"⟩
theorem rule_6215f8bd69db_5 (e : Evidence) :
    review check_6215f8bd69db_5 e = .missing ↔ gap check_6215f8bd69db_5 e :=
  gap_iff check_6215f8bd69db_5 e
example : tests check_6215f8bd69db_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十三条（节选）　市和县、区人民政府应当建立志愿服务保障和激励机制，
建立或设立事项
-/
def check_96e99a09e514_23 : Rule := ⟨.establish, "市和县、区人民政府", "志愿服务保障和激励机制"⟩
theorem rule_96e99a09e514_23 (e : Evidence) :
    review check_96e99a09e514_23 e = .missing ↔ gap check_96e99a09e514_23 e :=
  gap_iff check_96e99a09e514_23 e
example : tests check_96e99a09e514_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十八条（节选）　市和县、区人民政府及其部门应当建立和完善教育指导、检查监督、投诉举报、奖励惩戒等文明行为促进工作机制。
建立与健全事项
-/
def check_96e99a09e514_28 : Rule := ⟨.both, "市和县、区人民政府及其部门", "教育指导、检查监督、投诉举报、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_96e99a09e514_28 (e : Evidence) :
    review check_96e99a09e514_28 e = .missing ↔ gap check_96e99a09e514_28 e :=
  gap_iff check_96e99a09e514_28 e
example : tests check_96e99a09e514_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十四条（节选）　市和县、区人民政府应当建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制。
建立或设立事项
-/
def check_31ab88d00845_14 : Rule := ⟨.establish, "市和县、区人民政府", "涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制"⟩
theorem rule_31ab88d00845_14 (e : Evidence) :
    review check_31ab88d00845_14 e = .missing ↔ gap check_31ab88d00845_14 e :=
  gap_iff check_31ab88d00845_14 e
example : tests check_31ab88d00845_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十五条（节选）　市和县、区人民政府市容环境卫生主管部门应当建立生活垃圾分类管理监督检查制度，
建立或设立事项
-/
def check_31ab88d00845_35 : Rule := ⟨.establish, "市和县、区人民政府市容环境卫生主管部门", "生活垃圾分类管理监督检查制度"⟩
theorem rule_31ab88d00845_35 (e : Evidence) :
    review check_31ab88d00845_35 e = .missing ↔ gap check_31ab88d00845_35 e :=
  gap_iff check_31ab88d00845_35 e
example : tests check_31ab88d00845_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第四条（节选）　市和县、区人民政府应当把非物质文化遗产保护工作纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_474061609a1e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市和县、区人民政府", "非物质文化遗产保护工作"⟩
theorem rule_474061609a1e_4 (e : Evidence) :
    review check_474061609a1e_4 e = .missing ↔ gap check_474061609a1e_4 e :=
  gap_iff check_474061609a1e_4 e
example : tests check_474061609a1e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第八条（节选）　市和县、区人民政府应当建立非物质文化遗产保护工作补助制度，
建立或设立事项
-/
def check_474061609a1e_8 : Rule := ⟨.establish, "市和县、区人民政府", "非物质文化遗产保护工作补助制度"⟩
theorem rule_474061609a1e_8 (e : Evidence) :
    review check_474061609a1e_8 e = .missing ↔ gap check_474061609a1e_8 e :=
  gap_iff check_474061609a1e_8 e
example : tests check_474061609a1e_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十九条（节选）　市和县、区自然资源和规划部门应当将具有本地特色的非物质文化遗产经典性元素和标志性符号纳入国土空间规划，
纳入或列入事项
-/
def check_474061609a1e_19 : Rule := ⟨.includeIn "国土空间规划", "市和县、区自然资源和规划部门", "具有本地特色的非物质文化遗产经典性元素和标志性符号"⟩
theorem rule_474061609a1e_19 (e : Evidence) :
    review check_474061609a1e_19 e = .missing ↔ gap check_474061609a1e_19 e :=
  gap_iff check_474061609a1e_19 e
example : tests check_474061609a1e_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
