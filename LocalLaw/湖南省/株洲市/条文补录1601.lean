import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当制定相应的城市管理突发事件应急预案，
制定文件
-/
def check_28ac0bec9152_41 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "相应的城市管理突发事件应急预案"⟩
theorem rule_28ac0bec9152_41 (e : Evidence) :
    review check_28ac0bec9152_41 e = .missing ↔ gap check_28ac0bec9152_41 e :=
  gap_iff check_28ac0bec9152_41 e
example : tests check_28ac0bec9152_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第六条（节选）　在建设项目规划许可阶段，应当将雨水、污水分流要求以及建设用地和周边地区的坡度、标高衔接要求纳入规划设计方案审查内容。
纳入或列入事项
-/
def check_7d8ce92a3769_6 : Rule := ⟨.includeIn "规划设计方案审查内容", "在建设项目规划许可阶段，", "雨水、污水分流要求以及建设用地和周边地区的坡度、标高衔接要求"⟩
theorem rule_7d8ce92a3769_6 (e : Evidence) :
    review check_7d8ce92a3769_6 e = .missing ↔ gap check_7d8ce92a3769_6 e :=
  gap_iff check_7d8ce92a3769_6 e
example : tests check_7d8ce92a3769_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十六条（节选）　市、县（市、区）生态环境主管部门和农业农村主管部门应当建立信息共享机制，
建立或设立事项
-/
def check_824367abfa9d_16 : Rule := ⟨.establish, "市、县（市、区）生态环境主管部门和农业农村主管部门", "信息共享机制"⟩
theorem rule_824367abfa9d_16 (e : Evidence) :
    review check_824367abfa9d_16 e = .missing ↔ gap check_824367abfa9d_16 e :=
  gap_iff check_824367abfa9d_16 e
example : tests check_824367abfa9d_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
