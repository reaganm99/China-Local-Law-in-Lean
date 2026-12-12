import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_de5ed7ab6582_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_de5ed7ab6582_14 (xs : List Entry) :
    review check_de5ed7ab6582_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de5ed7ab6582_14 x :=
  witness _ _
example : tests check_de5ed7ab6582_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合、协助做好电梯安全管理相关工作。
乡镇和街道职责
-/
def check_9e69ad47517e_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合、协助做好电梯安全管理相关工作", false⟩
theorem rule_9e69ad47517e_4 (xs : List Entry) :
    review check_9e69ad47517e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e69ad47517e_4 x :=
  witness _ _
example : tests check_9e69ad47517e_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第六条（节选）　任何单位和个人都应当遵守经依法批准并公布实施的城乡规划。
普遍义务
-/
def check_fc9e81568cf3_6 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布实施的城乡规划", false⟩
theorem rule_fc9e81568cf3_6 (xs : List Entry) :
    review check_fc9e81568cf3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc9e81568cf3_6 x :=
  witness _ _
example : tests check_fc9e81568cf3_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第八条（节选）　任何单位和个人不得擅自占用城市公共汽车客运设施用地或者改变其土地用途。
普遍禁止
-/
def check_010104d99d63_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市公共汽车客运设施用地或者改变其土地用途", true⟩
theorem rule_010104d99d63_8 (xs : List Entry) :
    review check_010104d99d63_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_010104d99d63_8 x :=
  witness _ _
example : tests check_010104d99d63_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十五条（节选）　任何单位和个人不得损坏或者擅自移动、拆除灯光设施。
普遍禁止
-/
def check_f98936faa82b_25 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动、拆除灯光设施", true⟩
theorem rule_f98936faa82b_25 (xs : List Entry) :
    review check_f98936faa82b_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f98936faa82b_25 x :=
  witness _ _
example : tests check_f98936faa82b_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三十一条（节选）　任何单位和个人应当按照城市市容和环境卫生行政主管部门的规定，将城市生活垃圾投放到指定的垃圾容器或者收集场所。
普遍义务
-/
def check_f98936faa82b_31 : Rule := ⟨.publicActors, "任何单位和个人", "按照城市市容和环境卫生行政主管部门的规定，将城市生活垃圾投放到指定的垃圾容器或者收集场所", false⟩
theorem rule_f98936faa82b_31 (xs : List Entry) :
    review check_f98936faa82b_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f98936faa82b_31 x :=
  witness _ _
example : tests check_f98936faa82b_31 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三十四条（节选）　任何单位和个人不得擅自销售、使用、处置未经无害化处理的粪便。
普遍禁止
-/
def check_f98936faa82b_34 : Rule := ⟨.publicActors, "任何单位和个人", "擅自销售、使用、处置未经无害化处理的粪便", true⟩
theorem rule_f98936faa82b_34 (xs : List Entry) :
    review check_f98936faa82b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f98936faa82b_34 x :=
  witness _ _
example : tests check_f98936faa82b_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第五条（节选）　居民委员会、村民委员会应当协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_050614f793e3_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好文明行为促进相关工作", false⟩
theorem rule_050614f793e3_5 (xs : List Entry) :
    review check_050614f793e3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_050614f793e3_5 x :=
  witness _ _
example : tests check_050614f793e3_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照权限履行本行政区域内的河道保护职责。
乡镇和街道职责
-/
def check_64c74ade5b74_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照权限履行本行政区域内的河道保护职责", false⟩
theorem rule_64c74ade5b74_4 (xs : List Entry) :
    review check_64c74ade5b74_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64c74ade5b74_4 x :=
  witness _ _
example : tests check_64c74ade5b74_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第六条（节选）　县级以上人民政府应当设置河长制办公室，具体负责河长制日常工作。
县级以上职责
-/
def check_64c74ade5b74_6 : Rule := ⟨.countyUp, "县级以上人民政府", "设置河长制办公室，具体负责河长制日常工作", false⟩
theorem rule_64c74ade5b74_6 (xs : List Entry) :
    review check_64c74ade5b74_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64c74ade5b74_6 x :=
  witness _ _
example : tests check_64c74ade5b74_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好节约用水监督管理工作。
乡镇和街道职责
-/
def check_e66fd5f03f7b_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好节约用水监督管理工作", false⟩
theorem rule_e66fd5f03f7b_5 (xs : List Entry) :
    review check_e66fd5f03f7b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e66fd5f03f7b_5 x :=
  witness _ _
example : tests check_e66fd5f03f7b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
