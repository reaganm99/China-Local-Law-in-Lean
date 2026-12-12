import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十三条（节选）　常务委员会法制工作机构负责地方性法规报批、公布和备案的具体工作。
直接负责事项
-/
def check_b49fe23c210b_63 : Rule := ⟨.direct, "常务委员会法制工作机构", "地方性法规报批、公布和备案的具体工作"⟩
theorem rule_b49fe23c210b_63 (x : Record) :
    assess check_b49fe23c210b_63 x = .missing ↔
      x.inScope check_b49fe23c210b_63.office check_b49fe23c210b_63.matter = .yes ∧
      allocation check_b49fe23c210b_63 x = .yes ∧ x.performed check_b49fe23c210b_63.office check_b49fe23c210b_63.matter = .no :=
  missing_iff _ _
example : tests check_b49fe23c210b_63 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七十二条（节选）　常务委员会法制工作机构负责对地方性法规清理情况以及处理意见向常务委员会主任会议报告。
直接负责事项
-/
def check_b49fe23c210b_72 : Rule := ⟨.direct, "常务委员会法制工作机构", "对地方性法规清理情况以及处理意见向常务委员会主任会议报告"⟩
theorem rule_b49fe23c210b_72 (x : Record) :
    assess check_b49fe23c210b_72 x = .missing ↔
      x.inScope check_b49fe23c210b_72.office check_b49fe23c210b_72.matter = .yes ∧
      allocation check_b49fe23c210b_72 x = .yes ∧ x.performed check_b49fe23c210b_72.office check_b49fe23c210b_72.matter = .no :=
  missing_iff _ _
example : tests check_b49fe23c210b_72 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第四条（节选）　市城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_e84057daca7b_4 : Rule := ⟨.direct, "市城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_e84057daca7b_4 (x : Record) :
    assess check_e84057daca7b_4 x = .missing ↔
      x.inScope check_e84057daca7b_4.office check_e84057daca7b_4.matter = .yes ∧
      allocation check_e84057daca7b_4 x = .yes ∧ x.performed check_e84057daca7b_4.office check_e84057daca7b_4.matter = .no :=
  missing_iff _ _
example : tests check_e84057daca7b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第六条（节选）　市、县（市）区人民政府农业农村、林业和草原、发展和改革、财政、工业和信息化、自然资源、公安、水行政等有关部门应当在各自职责范围内负责废弃食用菌包污染环境防治的监督管理工作。
职责分工事项
-/
def check_104cfee60a20_6 : Rule := ⟨.allocated, "市、县（市）区人民政府农业农村、林业和草原、发展和改革、财政、工业和信息化、自然资源、公安、水行政等有关部门", "负责废弃食用菌包污染环境防治的监督管理工作"⟩
theorem rule_104cfee60a20_6 (x : Record) :
    assess check_104cfee60a20_6 x = .missing ↔
      x.inScope check_104cfee60a20_6.office check_104cfee60a20_6.matter = .yes ∧
      allocation check_104cfee60a20_6 x = .yes ∧ x.performed check_104cfee60a20_6.office check_104cfee60a20_6.matter = .no :=
  missing_iff _ _
example : tests check_104cfee60a20_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第五条（节选）　市市容环境卫生主管部门负责本行政区域内餐厨废弃物的监督管理工作。
直接负责事项
-/
def check_7e07b7ef9d38_5 : Rule := ⟨.direct, "市市容环境卫生主管部门", "本行政区域内餐厨废弃物的监督管理工作"⟩
theorem rule_7e07b7ef9d38_5 (x : Record) :
    assess check_7e07b7ef9d38_5 x = .missing ↔
      x.inScope check_7e07b7ef9d38_5.office check_7e07b7ef9d38_5.matter = .yes ∧
      allocation check_7e07b7ef9d38_5 x = .yes ∧ x.performed check_7e07b7ef9d38_5.office check_7e07b7ef9d38_5.matter = .no :=
  missing_iff _ _
example : tests check_7e07b7ef9d38_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
