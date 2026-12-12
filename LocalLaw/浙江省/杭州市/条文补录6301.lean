import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第十八条（节选）　规划建设超高层建筑，应当按照有关规定先行评估其对世界遗产、历史城区等保护对象的景观风貌可能产生的负面影响。
明示办理依据核对
-/
def check_f480ea87c881_18 : Rule :=
  ⟨"规划建设超高层建筑，应当", false, "按照有关规定", "先行评估其对世界遗产、历史城区等保护对象的景观风貌可能产生的负面影响", .rules, false⟩
theorem rule_f480ea87c881_18 (e : Evidence) :
    review check_f480ea87c881_18 e = .met ↔ observed check_f480ea87c881_18 e :=
  met_iff check_f480ea87c881_18 e
example : tests check_f480ea87c881_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第三十条（节选）　市和区、县（市）人民政府及其有关部门应当按照规定在知识产权保护和促进工作中开展信用承诺、信用评价、守信激励、失信惩戒和信用修复等工作。
明示办理依据核对
-/
def check_4b9eec68d12d_30 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门应当", false, "按照规定", "在知识产权保护和促进工作中开展信用承诺、信用评价、守信激励、失信惩戒和信用修复等工作", .rules, false⟩
theorem rule_4b9eec68d12d_30 (e : Evidence) :
    review check_4b9eec68d12d_30 e = .met ↔ observed check_4b9eec68d12d_30 e :=
  met_iff check_4b9eec68d12d_30 e
example : tests check_4b9eec68d12d_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十三条（节选）　西湖内经营性船舶应当按规定向西湖水域管理机构缴纳风景名胜区维护管理费。
明示办理依据核对
-/
def check_e397102dc86f_23 : Rule :=
  ⟨"西湖内经营性船舶应当", false, "按规定", "向西湖水域管理机构缴纳风景名胜区维护管理费", .rules, false⟩
theorem rule_e397102dc86f_23 (e : Evidence) :
    review check_e397102dc86f_23 e = .met ↔ observed check_e397102dc86f_23 e :=
  met_iff check_e397102dc86f_23 e
example : tests check_e397102dc86f_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
