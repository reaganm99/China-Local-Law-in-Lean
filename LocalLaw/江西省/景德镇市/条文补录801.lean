import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责地下管线建设的统一管理和综合协调工作。
直接负责事项
-/
def check_cb9c55c4cc90_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "地下管线建设的统一管理和综合协调工作"⟩
theorem rule_cb9c55c4cc90_5 (x : Record) :
    assess check_cb9c55c4cc90_5 x = .missing ↔
      x.inScope check_cb9c55c4cc90_5.office check_cb9c55c4cc90_5.matter = .yes ∧
      allocation check_cb9c55c4cc90_5 x = .yes ∧ x.performed check_cb9c55c4cc90_5.office check_cb9c55c4cc90_5.matter = .no :=
  missing_iff _ _
example : tests check_cb9c55c4cc90_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第四条（节选）　市人民政府负责本行政区域内的城市山体保护工作。
直接负责事项
-/
def check_01a0ac92ed24_4 : Rule := ⟨.direct, "市人民政府", "本行政区域内的城市山体保护工作"⟩
theorem rule_01a0ac92ed24_4 (x : Record) :
    assess check_01a0ac92ed24_4 x = .missing ↔
      x.inScope check_01a0ac92ed24_4.office check_01a0ac92ed24_4.matter = .yes ∧
      allocation check_01a0ac92ed24_4 x = .yes ∧ x.performed check_01a0ac92ed24_4.office check_01a0ac92ed24_4.matter = .no :=
  missing_iff _ _
example : tests check_01a0ac92ed24_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第五条（节选）　城市管理部门负责对随意倾倒、抛撒、堆放、填埋生活垃圾和建筑垃圾以及擅自设置户外广告等破坏城市山体的行为进行监督管理。
直接负责事项
-/
def check_01a0ac92ed24_5 : Rule := ⟨.direct, "城市管理部门", "对随意倾倒、抛撒、堆放、填埋生活垃圾和建筑垃圾以及擅自设置户外广告等破坏城市山体的行为进行监督管理"⟩
theorem rule_01a0ac92ed24_5 (x : Record) :
    assess check_01a0ac92ed24_5 x = .missing ↔
      x.inScope check_01a0ac92ed24_5.office check_01a0ac92ed24_5.matter = .yes ∧
      allocation check_01a0ac92ed24_5 x = .yes ∧ x.performed check_01a0ac92ed24_5.office check_01a0ac92ed24_5.matter = .no :=
  missing_iff _ _
example : tests check_01a0ac92ed24_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第四条（节选）　县（市、区）人民政府市容和环境卫生主管部门负责本辖区内的市容和环境卫生管理和执法工作。
直接负责事项
-/
def check_b059d200837b_4 : Rule := ⟨.direct, "县（市、区）人民政府市容和环境卫生主管部门", "本辖区内的市容和环境卫生管理和执法工作"⟩
theorem rule_b059d200837b_4 (x : Record) :
    assess check_b059d200837b_4 x = .missing ↔
      x.inScope check_b059d200837b_4.office check_b059d200837b_4.matter = .yes ∧
      allocation check_b059d200837b_4 x = .yes ∧ x.performed check_b059d200837b_4.office check_b059d200837b_4.matter = .no :=
  missing_iff _ _
example : tests check_b059d200837b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三十三条（节选）　市、县（市、区）人民政府市容和环境卫生主管部门负责组织生活垃圾分类收集、运输、处理。
直接负责事项
-/
def check_b059d200837b_33 : Rule := ⟨.direct, "市、县（市、区）人民政府市容和环境卫生主管部门", "组织生活垃圾分类收集、运输、处理"⟩
theorem rule_b059d200837b_33 (x : Record) :
    assess check_b059d200837b_33 x = .missing ↔
      x.inScope check_b059d200837b_33.office check_b059d200837b_33.matter = .yes ∧
      allocation check_b059d200837b_33 x = .yes ∧ x.performed check_b059d200837b_33.office check_b059d200837b_33.matter = .no :=
  missing_iff _ _
example : tests check_b059d200837b_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第五条（节选）　御窑厂遗址保护管理机构负责御窑厂遗址日常保护管理工作。
直接负责事项
-/
def check_8e12f0863989_5 : Rule := ⟨.direct, "御窑厂遗址保护管理机构", "御窑厂遗址日常保护管理工作"⟩
theorem rule_8e12f0863989_5 (x : Record) :
    assess check_8e12f0863989_5 x = .missing ↔
      x.inScope check_8e12f0863989_5.office check_8e12f0863989_5.matter = .yes ∧
      allocation check_8e12f0863989_5 x = .yes ∧ x.performed check_8e12f0863989_5.office check_8e12f0863989_5.matter = .no :=
  missing_iff _ _
example : tests check_8e12f0863989_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第五条（节选）　市人民政府文物主管部门负责管理指导瓷业文化遗产保护工作。
直接负责事项
-/
def check_aead137d30ba_5 : Rule := ⟨.direct, "市人民政府文物主管部门", "管理指导瓷业文化遗产保护工作"⟩
theorem rule_aead137d30ba_5 (x : Record) :
    assess check_aead137d30ba_5 x = .missing ↔
      x.inScope check_aead137d30ba_5.office check_aead137d30ba_5.matter = .yes ∧
      allocation check_aead137d30ba_5 x = .yes ∧ x.performed check_aead137d30ba_5.office check_aead137d30ba_5.matter = .no :=
  missing_iff _ _
example : tests check_aead137d30ba_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第八条（节选）　常务委员会法制工作机构负责编制立法规划和拟订年度立法计划。
直接负责事项
-/
def check_f5c889cb55a4_8 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划和拟订年度立法计划"⟩
theorem rule_f5c889cb55a4_8 (x : Record) :
    assess check_f5c889cb55a4_8 x = .missing ↔
      x.inScope check_f5c889cb55a4_8.office check_f5c889cb55a4_8.matter = .yes ∧
      allocation check_f5c889cb55a4_8 x = .yes ∧ x.performed check_f5c889cb55a4_8.office check_f5c889cb55a4_8.matter = .no :=
  missing_iff _ _
example : tests check_f5c889cb55a4_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第六条（节选）　市、县（市、区）人民政府文化旅游主管部门负责具体落实陶瓷文化传承创新工作。
直接负责事项
-/
def check_1b8a3df69929_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化旅游主管部门", "具体落实陶瓷文化传承创新工作"⟩
theorem rule_1b8a3df69929_6 (x : Record) :
    assess check_1b8a3df69929_6 x = .missing ↔
      x.inScope check_1b8a3df69929_6.office check_1b8a3df69929_6.matter = .yes ∧
      allocation check_1b8a3df69929_6 x = .yes ∧ x.performed check_1b8a3df69929_6.office check_1b8a3df69929_6.matter = .no :=
  missing_iff _ _
example : tests check_1b8a3df69929_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
