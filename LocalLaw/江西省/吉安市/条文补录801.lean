import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第五条（节选）　市、县（市、区）市容和环境卫生主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_8c7b31f3f7b5_5 : Rule := ⟨.direct, "市、县（市、区）市容和环境卫生主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_8c7b31f3f7b5_5 (x : Record) :
    assess check_8c7b31f3f7b5_5 x = .missing ↔
      x.inScope check_8c7b31f3f7b5_5.office check_8c7b31f3f7b5_5.matter = .yes ∧
      allocation check_8c7b31f3f7b5_5 x = .yes ∧ x.performed check_8c7b31f3f7b5_5.office check_8c7b31f3f7b5_5.matter = .no :=
  missing_iff _ _
example : tests check_8c7b31f3f7b5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第五条（节选）　生态环境主管部门负责对本行政区域内工业固体废物污染环境防治工作实施统一监督管理。
直接负责事项
-/
def check_eae65785ef36_5 : Rule := ⟨.direct, "生态环境主管部门", "对本行政区域内工业固体废物污染环境防治工作实施统一监督管理"⟩
theorem rule_eae65785ef36_5 (x : Record) :
    assess check_eae65785ef36_5 x = .missing ↔
      x.inScope check_eae65785ef36_5.office check_eae65785ef36_5.matter = .yes ∧
      allocation check_eae65785ef36_5 x = .yes ∧ x.performed check_eae65785ef36_5.office check_eae65785ef36_5.matter = .no :=
  missing_iff _ _
example : tests check_eae65785ef36_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第五条（节选）　市、县（市、区）人民政府民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_2015f1aeed8e_5 : Rule := ⟨.direct, "市、县（市、区）人民政府民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_2015f1aeed8e_5 (x : Record) :
    assess check_2015f1aeed8e_5 x = .missing ↔
      x.inScope check_2015f1aeed8e_5.office check_2015f1aeed8e_5.matter = .yes ∧
      allocation check_2015f1aeed8e_5 x = .yes ∧ x.performed check_2015f1aeed8e_5.office check_2015f1aeed8e_5.matter = .no :=
  missing_iff _ _
example : tests check_2015f1aeed8e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第六条（节选）　生态环境主管部门负责本行政区域内水库水污染防治的统一监督管理工作。
直接负责事项
-/
def check_63b72d68c5c6_6 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内水库水污染防治的统一监督管理工作"⟩
theorem rule_63b72d68c5c6_6 (x : Record) :
    assess check_63b72d68c5c6_6 x = .missing ↔
      x.inScope check_63b72d68c5c6_6.office check_63b72d68c5c6_6.matter = .yes ∧
      allocation check_63b72d68c5c6_6 x = .yes ∧ x.performed check_63b72d68c5c6_6.office check_63b72d68c5c6_6.matter = .no :=
  missing_iff _ _
example : tests check_63b72d68c5c6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
