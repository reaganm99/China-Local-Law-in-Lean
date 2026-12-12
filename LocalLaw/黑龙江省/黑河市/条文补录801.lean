import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十五条（节选）　常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_d1e809aaf680_15 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_d1e809aaf680_15 (x : Record) :
    assess check_d1e809aaf680_15 x = .missing ↔
      x.inScope check_d1e809aaf680_15.office check_d1e809aaf680_15.matter = .yes ∧
      allocation check_d1e809aaf680_15 x = .yes ∧ x.performed check_d1e809aaf680_15.office check_d1e809aaf680_15.matter = .no :=
  missing_iff _ _
example : tests check_d1e809aaf680_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第五条（节选）　其他有关部门应当按照各自职责做好反餐饮浪费相关工作。
职责分工事项
-/
def check_4bab1cb1801d_5 : Rule := ⟨.allocated, "其他有关部门", "做好反餐饮浪费相关工作"⟩
theorem rule_4bab1cb1801d_5 (x : Record) :
    assess check_4bab1cb1801d_5 x = .missing ↔
      x.inScope check_4bab1cb1801d_5.office check_4bab1cb1801d_5.matter = .yes ∧
      allocation check_4bab1cb1801d_5 x = .yes ∧ x.performed check_4bab1cb1801d_5.office check_4bab1cb1801d_5.matter = .no :=
  missing_iff _ _
example : tests check_4bab1cb1801d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第三条（节选）　市、县（市、区）供热主管部门负责本行政区域内供热用热以及相关活动的监督管理工作。
直接负责事项
-/
def check_1ea02266a5bf_3 : Rule := ⟨.direct, "市、县（市、区）供热主管部门", "本行政区域内供热用热以及相关活动的监督管理工作"⟩
theorem rule_1ea02266a5bf_3 (x : Record) :
    assess check_1ea02266a5bf_3 x = .missing ↔
      x.inScope check_1ea02266a5bf_3.office check_1ea02266a5bf_3.matter = .yes ∧
      allocation check_1ea02266a5bf_3 x = .yes ∧ x.performed check_1ea02266a5bf_3.office check_1ea02266a5bf_3.matter = .no :=
  missing_iff _ _
example : tests check_1ea02266a5bf_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第五条（节选）　市工业和信息化主管部门负责本市寒区试车产业服务的统筹协调、综合指导和监督管理工作。
直接负责事项
-/
def check_886aef6abb1e_5 : Rule := ⟨.direct, "市工业和信息化主管部门", "本市寒区试车产业服务的统筹协调、综合指导和监督管理工作"⟩
theorem rule_886aef6abb1e_5 (x : Record) :
    assess check_886aef6abb1e_5 x = .missing ↔
      x.inScope check_886aef6abb1e_5.office check_886aef6abb1e_5.matter = .yes ∧
      allocation check_886aef6abb1e_5 x = .yes ∧ x.performed check_886aef6abb1e_5.office check_886aef6abb1e_5.matter = .no :=
  missing_iff _ _
example : tests check_886aef6abb1e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三条（节选）　市、县（市、区）市容环境卫生主管部门负责本行政区域市容和环境卫生监督管理工作。
直接负责事项
-/
def check_0667f4dd3dec_3 : Rule := ⟨.direct, "市、县（市、区）市容环境卫生主管部门", "本行政区域市容和环境卫生监督管理工作"⟩
theorem rule_0667f4dd3dec_3 (x : Record) :
    assess check_0667f4dd3dec_3 x = .missing ↔
      x.inScope check_0667f4dd3dec_3.office check_0667f4dd3dec_3.matter = .yes ∧
      allocation check_0667f4dd3dec_3 x = .yes ∧ x.performed check_0667f4dd3dec_3.office check_0667f4dd3dec_3.matter = .no :=
  missing_iff _ _
example : tests check_0667f4dd3dec_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
