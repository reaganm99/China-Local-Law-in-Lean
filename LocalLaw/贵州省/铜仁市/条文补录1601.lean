import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第二十五条（节选）　自然资源、林业、城市综合执法等部门应当建立执法信息共享制度，
建立或设立事项
-/
def check_aa4f062b9e25_25 : Rule := ⟨.establish, "自然资源、林业、城市综合执法等部门", "执法信息共享制度"⟩
theorem rule_aa4f062b9e25_25 (e : Evidence) :
    review check_aa4f062b9e25_25 e = .missing ↔ gap check_aa4f062b9e25_25 e :=
  gap_iff check_aa4f062b9e25_25 e
example : tests check_aa4f062b9e25_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十二条（节选）　市、县级精神文明建设工作机构应当建立健全文明行为促进与保障工作机制，
建立与健全事项
-/
def check_3a95945bff37_22 : Rule := ⟨.both, "市、县级精神文明建设工作机构", "文明行为促进与保障工作机制"⟩
theorem rule_3a95945bff37_22 (e : Evidence) :
    review check_3a95945bff37_22 e = .missing ↔ gap check_3a95945bff37_22 e :=
  gap_iff check_3a95945bff37_22 e
example : tests check_3a95945bff37_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第三十六条（节选）　梵净山内宗教活动场所应当建立消防安全、环境保护等管理制度，
建立或设立事项
-/
def check_8ecb6571db9f_36 : Rule := ⟨.establish, "梵净山内宗教活动场所", "消防安全、环境保护等管理制度"⟩
theorem rule_8ecb6571db9f_36 (e : Evidence) :
    review check_8ecb6571db9f_36 e = .missing ↔ gap check_8ecb6571db9f_36 e :=
  gap_iff check_8ecb6571db9f_36 e
example : tests check_8ecb6571db9f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第九条（节选）　县级人民政府文化、退役军人事务、住房城乡建设等主管部门应当建立信息共享机制，
建立或设立事项
-/
def check_810167d00c5b_9 : Rule := ⟨.establish, "县级人民政府文化、退役军人事务、住房城乡建设等主管部门", "信息共享机制"⟩
theorem rule_810167d00c5b_9 (e : Evidence) :
    review check_810167d00c5b_9 e = .missing ↔ gap check_810167d00c5b_9 e :=
  gap_iff check_810167d00c5b_9 e
example : tests check_810167d00c5b_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第六条（节选）　市、县级人民政府应当将锦江流域保护管理经费列入本级财政预算。
纳入或列入事项
-/
def check_93fc3bbf704f_6 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "锦江流域保护管理经费"⟩
theorem rule_93fc3bbf704f_6 (e : Evidence) :
    review check_93fc3bbf704f_6 e = .missing ↔ gap check_93fc3bbf704f_6 e :=
  gap_iff check_93fc3bbf704f_6 e
example : tests check_93fc3bbf704f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
