import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第八条（节选）　本市对在中医药事业发展中做出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_45fd5cbb52ca_8 : Rule :=
  ⟨"本市对在中医药事业发展中做出突出贡献的组织和个人，", "国家和本市有关规定", "给予表彰、奖励", .direct⟩
theorem rule_45fd5cbb52ca_8 (e : Evidence) :
    documented check_45fd5cbb52ca_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_45fd5cbb52ca_8.matter = .yes ∧
      e.identified check_45fd5cbb52ca_8.basis = .yes ∧ e.fits check_45fd5cbb52ca_8.matter check_45fd5cbb52ca_8.basis = .yes ∧
      condition check_45fd5cbb52ca_8.mode e = true ∧ e.performed check_45fd5cbb52ca_8.basis check_45fd5cbb52ca_8.action = .yes :=
  documented_iff check_45fd5cbb52ca_8 e
example : tests check_45fd5cbb52ca_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第三十条（节选）　技工学校学生的事故预防与处理由本市人力资源社会保障部门依照本条例，负责组织、监督、指导和协调。
明确转引的办理依据及事项
-/
def check_d83eea7a6cd1_30 : Rule :=
  ⟨"技工学校学生的事故预防与处理由本市人力资源社会保障部门", "本条例", "负责组织、监督、指导和协调", .direct⟩
theorem rule_d83eea7a6cd1_30 (e : Evidence) :
    documented check_d83eea7a6cd1_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_d83eea7a6cd1_30.matter = .yes ∧
      e.identified check_d83eea7a6cd1_30.basis = .yes ∧ e.fits check_d83eea7a6cd1_30.matter check_d83eea7a6cd1_30.basis = .yes ∧
      condition check_d83eea7a6cd1_30.mode e = true ∧ e.performed check_d83eea7a6cd1_30.basis check_d83eea7a6cd1_30.action = .yes :=
  documented_iff check_d83eea7a6cd1_30 e
example : tests check_d83eea7a6cd1_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第十条（节选）　本市城市管理综合执法部门按照授权的范围，依法对本条例规定的市容环境卫生违法行为实施行政处罚。
明确转引的办理依据及事项
-/
def check_eece1816ecf7_10 : Rule :=
  ⟨"本市城市管理综合执法部门", "授权的范围", "依法对本条例规定的市容环境卫生违法行为实施行政处罚", .direct⟩
theorem rule_eece1816ecf7_10 (e : Evidence) :
    documented check_eece1816ecf7_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_eece1816ecf7_10.matter = .yes ∧
      e.identified check_eece1816ecf7_10.basis = .yes ∧ e.fits check_eece1816ecf7_10.matter check_eece1816ecf7_10.basis = .yes ∧
      condition check_eece1816ecf7_10.mode e = true ∧ e.performed check_eece1816ecf7_10.basis check_eece1816ecf7_10.action = .yes :=
  documented_iff check_eece1816ecf7_10 e
example : tests check_eece1816ecf7_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第四十二条（节选）　本条例规定的街道办事处、乡镇人民政府或者相关部门的行政处罚分工，依据市人民政府制定的行政执法职权清单确定。
明确转引的办理依据及事项
-/
def check_79c697495497_42 : Rule :=
  ⟨"本条例规定的街道办事处、乡镇人民政府或者相关部门的行政处罚分工，", "市人民政府制定的行政执法职权清单", "确定", .direct⟩
theorem rule_79c697495497_42 (e : Evidence) :
    documented check_79c697495497_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_79c697495497_42.matter = .yes ∧
      e.identified check_79c697495497_42.basis = .yes ∧ e.fits check_79c697495497_42.matter check_79c697495497_42.basis = .yes ∧
      condition check_79c697495497_42.mode e = true ∧ e.performed check_79c697495497_42.basis check_79c697495497_42.action = .yes :=
  documented_iff check_79c697495497_42 e
example : tests check_79c697495497_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第二十条（节选）　具体收费标准按照国家和本市有关规定执行。
明确转引的办理依据及事项
-/
def check_04091771d681_20 : Rule :=
  ⟨"具体收费标准", "国家和本市有关规定", "执行", .direct⟩
theorem rule_04091771d681_20 (e : Evidence) :
    documented check_04091771d681_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_04091771d681_20.matter = .yes ∧
      e.identified check_04091771d681_20.basis = .yes ∧ e.fits check_04091771d681_20.matter check_04091771d681_20.basis = .yes ∧
      condition check_04091771d681_20.mode e = true ∧ e.performed check_04091771d681_20.basis check_04091771d681_20.action = .yes :=
  documented_iff check_04091771d681_20 e
example : tests check_04091771d681_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
