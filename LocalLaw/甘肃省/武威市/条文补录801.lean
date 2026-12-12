import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第八十四条（节选）　市人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_2655412843ea_84 : Rule := ⟨.direct, "市人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_2655412843ea_84 (x : Record) :
    assess check_2655412843ea_84 x = .missing ↔
      x.inScope check_2655412843ea_84.office check_2655412843ea_84.matter = .yes ∧
      allocation check_2655412843ea_84 x = .yes ∧ x.performed check_2655412843ea_84.office check_2655412843ea_84.matter = .no :=
  missing_iff _ _
example : tests check_2655412843ea_84 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第四条（节选）　市、县（区）公安机关和住房和城乡建设（城市管理）部门根据各自职责，依法做好城市社会生活噪声污染防治的行政执法工作。
职责分工事项
-/
def check_f9203c805ef7_4 : Rule := ⟨.allocated, "市、县（区）公安机关和住房和城乡建设（城市管理）部门", "依法做好城市社会生活噪声污染防治的行政执法工作"⟩
theorem rule_f9203c805ef7_4 (x : Record) :
    assess check_f9203c805ef7_4 x = .missing ↔
      x.inScope check_f9203c805ef7_4.office check_f9203c805ef7_4.matter = .yes ∧
      allocation check_f9203c805ef7_4 x = .yes ∧ x.performed check_f9203c805ef7_4.office check_f9203c805ef7_4.matter = .no :=
  missing_iff _ _
example : tests check_f9203c805ef7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第五条（节选）　市、县（区）城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_4ab6886f219c_5 : Rule := ⟨.direct, "市、县（区）城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_4ab6886f219c_5 (x : Record) :
    assess check_4ab6886f219c_5 x = .missing ↔
      x.inScope check_4ab6886f219c_5.office check_4ab6886f219c_5.matter = .yes ∧
      allocation check_4ab6886f219c_5 x = .yes ∧ x.performed check_4ab6886f219c_5.office check_4ab6886f219c_5.matter = .no :=
  missing_iff _ _
example : tests check_4ab6886f219c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第六条（节选）　发展改革、教育、公安、民政、司法行政、财政、人社、自然资源、住建、交通运输、文体广电旅游、市场监管、医疗保障、城市综合管理等部门应当按照各自职责，协同做好献血工作。
职责分工事项
-/
def check_cffd34ff9a46_6 : Rule := ⟨.allocated, "发展改革、教育、公安、民政、司法行政、财政、人社、自然资源、住建、交通运输、文体广电旅游、市场监管、医疗保障、城市综合管理等部门", "协同做好献血工作"⟩
theorem rule_cffd34ff9a46_6 (x : Record) :
    assess check_cffd34ff9a46_6 x = .missing ↔
      x.inScope check_cffd34ff9a46_6.office check_cffd34ff9a46_6.matter = .yes ∧
      allocation check_cffd34ff9a46_6 x = .yes ∧ x.performed check_cffd34ff9a46_6.office check_cffd34ff9a46_6.matter = .no :=
  missing_iff _ _
example : tests check_cffd34ff9a46_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内节约用水的监督管理工作。
直接负责事项
-/
def check_4e54edfe860c_6 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内节约用水的监督管理工作"⟩
theorem rule_4e54edfe860c_6 (x : Record) :
    assess check_4e54edfe860c_6 x = .missing ↔
      x.inScope check_4e54edfe860c_6.office check_4e54edfe860c_6.matter = .yes ∧
      allocation check_4e54edfe860c_6 x = .yes ∧ x.performed check_4e54edfe860c_6.office check_4e54edfe860c_6.matter = .no :=
  missing_iff _ _
example : tests check_4e54edfe860c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十一条（节选）　市、县（区）人民政府水行政主管部门负责节水评价的监督管理工作。
直接负责事项
-/
def check_4e54edfe860c_21 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "节水评价的监督管理工作"⟩
theorem rule_4e54edfe860c_21 (x : Record) :
    assess check_4e54edfe860c_21 x = .missing ↔
      x.inScope check_4e54edfe860c_21.office check_4e54edfe860c_21.matter = .yes ∧
      allocation check_4e54edfe860c_21 x = .yes ∧ x.performed check_4e54edfe860c_21.office check_4e54edfe860c_21.matter = .no :=
  missing_iff _ _
example : tests check_4e54edfe860c_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第五条（节选）　市、县（区）人民政府林业草原行政主管部门负责组织、协调、指导、监督本行政区域内的防沙治沙工作。
直接负责事项
-/
def check_39c0eee88c4c_5 : Rule := ⟨.direct, "市、县（区）人民政府林业草原行政主管部门", "组织、协调、指导、监督本行政区域内的防沙治沙工作"⟩
theorem rule_39c0eee88c4c_5 (x : Record) :
    assess check_39c0eee88c4c_5 x = .missing ↔
      x.inScope check_39c0eee88c4c_5.office check_39c0eee88c4c_5.matter = .yes ∧
      allocation check_39c0eee88c4c_5 x = .yes ∧ x.performed check_39c0eee88c4c_5.office check_39c0eee88c4c_5.matter = .no :=
  missing_iff _ _
example : tests check_39c0eee88c4c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
