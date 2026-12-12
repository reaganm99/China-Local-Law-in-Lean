import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十八条（节选）　市、县（区）人民政府应当将市容和环境卫生管理工作纳入经济社会发展综合考评内容和领导干部绩效考核体系，
纳入或列入事项
-/
def check_758078a36296_48 : Rule := ⟨.includeIn "经济社会发展综合考评内容和领导干部绩效考核体系", "市、县（区）人民政府", "市容和环境卫生管理工作"⟩
theorem rule_758078a36296_48 (e : Evidence) :
    review check_758078a36296_48 e = .missing ↔ gap check_758078a36296_48 e :=
  gap_iff check_758078a36296_48 e
example : tests check_758078a36296_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十三条（节选）　市、县（区）精神文明建设工作机构，市、县（区）人民政府及其有关部门应当完善文明行为促进的相关工作制度和机制，
健全或完善事项
-/
def check_ab5c970de08e_23 : Rule := ⟨.improve, "市、县（区）精神文明建设工作机构，市、县（区）人民政府及其有关部门", "文明行为促进的相关工作制度和机制"⟩
theorem rule_ab5c970de08e_23 (e : Evidence) :
    review check_ab5c970de08e_23 e = .missing ↔ gap check_ab5c970de08e_23 e :=
  gap_iff check_ab5c970de08e_23 e
example : tests check_ab5c970de08e_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当建立文明行为记录制度，
建立或设立事项
-/
def check_ab5c970de08e_27 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "文明行为记录制度"⟩
theorem rule_ab5c970de08e_27 (e : Evidence) :
    review check_ab5c970de08e_27 e = .missing ↔ gap check_ab5c970de08e_27 e :=
  gap_iff check_ab5c970de08e_27 e
example : tests check_ab5c970de08e_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十七条（节选）　市、县（区）人民政府和有关部门应当建立健全那曲冬虫夏草保护和管理信息共享、联防联控、联合执法、突发事件应急处置等机制，
建立与健全事项
-/
def check_5972f075a288_27 : Rule := ⟨.both, "市、县（区）人民政府和有关部门", "那曲冬虫夏草保护和管理信息共享、联防联控、联合执法、突发事件应急处置等机制"⟩
theorem rule_5972f075a288_27 (e : Evidence) :
    review check_5972f075a288_27 e = .missing ↔ gap check_5972f075a288_27 e :=
  gap_iff check_5972f075a288_27 e
example : tests check_5972f075a288_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第七条（节选）　市、县（区）应当将饮用水水源地保护纳入河湖长责任体系，
纳入或列入事项
-/
def check_fad54f77c27e_7 : Rule := ⟨.includeIn "河湖长责任体系", "市、县（区）", "饮用水水源地保护"⟩
theorem rule_fad54f77c27e_7 (e : Evidence) :
    review check_fad54f77c27e_7 e = .missing ↔ gap check_fad54f77c27e_7 e :=
  gap_iff check_fad54f77c27e_7 e
example : tests check_fad54f77c27e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
