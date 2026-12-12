import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第二十条（节选）　因特殊情况确需在城市河道桥梁安全保护区域内从事打桩、挖掘、顶进等作业的单位和个人，应当按规定向市政主管部门和有关部门提出申请和保护措施，
明示办理依据核对
-/
def check_8307063fe04e_20 : Rule :=
  ⟨"因特殊情况确需在城市河道桥梁安全保护区域内从事打桩、挖掘、顶进等作业的单位和个人，应当", false, "按规定", "向市政主管部门和有关部门提出申请和保护措施", .rules, false⟩
theorem rule_8307063fe04e_20 (e : Evidence) :
    review check_8307063fe04e_20 e = .met ↔ observed check_8307063fe04e_20 e :=
  met_iff check_8307063fe04e_20 e
example : tests check_8307063fe04e_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十一条（节选）　餐饮服务场所烹饪操作间的排油烟罩及使用明火的部位应当按照相关标准设置自动灭火装置，
明示办理依据核对
-/
def check_4ce3e9d15f02_11 : Rule :=
  ⟨"餐饮服务场所烹饪操作间的排油烟罩及使用明火的部位应当", false, "按照相关标准", "设置自动灭火装置", .standard, false⟩
theorem rule_4ce3e9d15f02_11 (e : Evidence) :
    review check_4ce3e9d15f02_11 e = .met ↔ observed check_4ce3e9d15f02_11 e :=
  met_iff check_4ce3e9d15f02_11 e
example : tests check_4ce3e9d15f02_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
