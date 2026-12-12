import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第五条（节选）　市、县（区）人民政府应当建立完善综合协调机制，
建立与健全事项
-/
def check_27469e382ad1_5 : Rule := ⟨.both, "市、县（区）人民政府", "综合协调机制"⟩
theorem rule_27469e382ad1_5 (e : Evidence) :
    review check_27469e382ad1_5 e = .missing ↔ gap check_27469e382ad1_5 e :=
  gap_iff check_27469e382ad1_5 e
example : tests check_27469e382ad1_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二十条（节选）　市、县、乡级河长制办公室应当建立跨界水域的协调联动机制，
建立或设立事项
-/
def check_8ed7f38ad01a_20 : Rule := ⟨.establish, "市、县、乡级河长制办公室", "跨界水域的协调联动机制"⟩
theorem rule_8ed7f38ad01a_20 (e : Evidence) :
    review check_8ed7f38ad01a_20 e = .missing ↔ gap check_8ed7f38ad01a_20 e :=
  gap_iff check_8ed7f38ad01a_20 e
example : tests check_8ed7f38ad01a_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二十六条（节选）　县级河长制办公室应当制定村级河（湖）长培训计划，
制定文件
-/
def check_8ed7f38ad01a_26 : Rule := ⟨.formulate, "县级河长制办公室", "村级河（湖）长培训计划"⟩
theorem rule_8ed7f38ad01a_26 (e : Evidence) :
    review check_8ed7f38ad01a_26 e = .missing ↔ gap check_8ed7f38ad01a_26 e :=
  gap_iff check_8ed7f38ad01a_26 e
example : tests check_8ed7f38ad01a_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第五条（节选）　市、县（区）人民政府应当将蒙顶山茶文化保护所需经费纳入本级预算，
纳入或列入事项
-/
def check_38cd5cd7c107_5 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "蒙顶山茶文化保护所需经费"⟩
theorem rule_38cd5cd7c107_5 (e : Evidence) :
    review check_38cd5cd7c107_5 e = .missing ↔ gap check_38cd5cd7c107_5 e :=
  gap_iff check_38cd5cd7c107_5 e
example : tests check_38cd5cd7c107_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第二十五条（节选）　市、县（区）人民政府旅游主管部门应当将蒙顶山茶文化保护工作纳入旅游专项规划，
纳入或列入事项
-/
def check_38cd5cd7c107_25 : Rule := ⟨.includeIn "旅游专项规划", "市、县（区）人民政府旅游主管部门", "蒙顶山茶文化保护工作"⟩
theorem rule_38cd5cd7c107_25 (e : Evidence) :
    review check_38cd5cd7c107_25 e = .missing ↔ gap check_38cd5cd7c107_25 e :=
  gap_iff check_38cd5cd7c107_25 e
example : tests check_38cd5cd7c107_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十条（节选）　市、县（区）人民政府应当建立防治青衣江流域水体污染的应急处置机制，
建立或设立事项
-/
def check_8eb83104e554_10 : Rule := ⟨.establish, "市、县（区）人民政府", "防治青衣江流域水体污染的应急处置机制"⟩
theorem rule_8eb83104e554_10 (e : Evidence) :
    review check_8eb83104e554_10 e = .missing ↔ gap check_8eb83104e554_10 e :=
  gap_iff check_8eb83104e554_10 e
example : tests check_8eb83104e554_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十一条（节选）　市、县（区）人民政府生态环境主管部门应当建立排污单位环境保护诚信档案，
建立或设立事项
-/
def check_8eb83104e554_11 : Rule := ⟨.establish, "市、县（区）人民政府生态环境主管部门", "排污单位环境保护诚信档案"⟩
theorem rule_8eb83104e554_11 (e : Evidence) :
    review check_8eb83104e554_11 e = .missing ↔ gap check_8eb83104e554_11 e :=
  gap_iff check_8eb83104e554_11 e
example : tests check_8eb83104e554_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第五十一条（节选）　市、县（区）人民政府应当建立本行政区域内水电站最小下泄流量在线监控系统。
建立或设立事项
-/
def check_8eb83104e554_51 : Rule := ⟨.establish, "市、县（区）人民政府", "本行政区域内水电站最小下泄流量在线监控系统"⟩
theorem rule_8eb83104e554_51 (e : Evidence) :
    review check_8eb83104e554_51 e = .missing ↔ gap check_8eb83104e554_51 e :=
  gap_iff check_8eb83104e554_51 e
example : tests check_8eb83104e554_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
