import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十条（节选）　法制工作机构负责督促立法规划和年度立法计划的落实。
直接负责事项
-/
def check_f014f29b09b3_10 : Rule := ⟨.direct, "法制工作机构", "督促立法规划和年度立法计划的落实"⟩
theorem rule_f014f29b09b3_10 (x : Record) :
    assess check_f014f29b09b3_10 x = .missing ↔
      x.inScope check_f014f29b09b3_10.office check_f014f29b09b3_10.matter = .yes ∧
      allocation check_f014f29b09b3_10 x = .yes ∧ x.performed check_f014f29b09b3_10.office check_f014f29b09b3_10.matter = .no :=
  missing_iff _ _
example : tests check_f014f29b09b3_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十三条（节选）　常务委员会负责地方性法规的解释。
直接负责事项
-/
def check_f014f29b09b3_43 : Rule := ⟨.direct, "常务委员会", "地方性法规的解释"⟩
theorem rule_f014f29b09b3_43 (x : Record) :
    assess check_f014f29b09b3_43 x = .missing ↔
      x.inScope check_f014f29b09b3_43.office check_f014f29b09b3_43.matter = .yes ∧
      allocation check_f014f29b09b3_43 x = .yes ∧ x.performed check_f014f29b09b3_43.office check_f014f29b09b3_43.matter = .no :=
  missing_iff _ _
example : tests check_f014f29b09b3_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第五条（节选）　县级以上人民政府绿化主管部门负责本区域内绿化的统筹协调和监督管理工作。
直接负责事项
-/
def check_f5f96acfdd47_5 : Rule := ⟨.direct, "县级以上人民政府绿化主管部门", "本区域内绿化的统筹协调和监督管理工作"⟩
theorem rule_f5f96acfdd47_5 (x : Record) :
    assess check_f5f96acfdd47_5 x = .missing ↔
      x.inScope check_f5f96acfdd47_5.office check_f5f96acfdd47_5.matter = .yes ∧
      allocation check_f5f96acfdd47_5 x = .yes ∧ x.performed check_f5f96acfdd47_5.office check_f5f96acfdd47_5.matter = .no :=
  missing_iff _ _
example : tests check_f5f96acfdd47_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第五条（节选）　市场监督管理部门负责依法查处销售假冒伪劣商品、商业贿赂、不按规定明码标价等违法行为；
直接负责事项
-/
def check_8aa33b648334_5 : Rule := ⟨.direct, "市场监督管理部门", "依法查处销售假冒伪劣商品、商业贿赂、不按规定明码标价等违法行为"⟩
theorem rule_8aa33b648334_5 (x : Record) :
    assess check_8aa33b648334_5 x = .missing ↔
      x.inScope check_8aa33b648334_5.office check_8aa33b648334_5.matter = .yes ∧
      allocation check_8aa33b648334_5 x = .yes ∧ x.performed check_8aa33b648334_5.office check_8aa33b648334_5.matter = .no :=
  missing_iff _ _
example : tests check_8aa33b648334_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第五条（节选）　市、区人民政府自然资源、生态环境、林业、住房城乡建设、水务、农业农村、卫生健康、市场监督管理、公安、城市管理等部门依照各自职责，做好虹山湖公园的保护和管理工作。
职责分工事项
-/
def check_5948e66cd92b_5 : Rule := ⟨.allocated, "市、区人民政府自然资源、生态环境、林业、住房城乡建设、水务、农业农村、卫生健康、市场监督管理、公安、城市管理等部门", "做好虹山湖公园的保护和管理工作"⟩
theorem rule_5948e66cd92b_5 (x : Record) :
    assess check_5948e66cd92b_5 x = .missing ↔
      x.inScope check_5948e66cd92b_5.office check_5948e66cd92b_5.matter = .yes ∧
      allocation check_5948e66cd92b_5 x = .yes ∧ x.performed check_5948e66cd92b_5.office check_5948e66cd92b_5.matter = .no :=
  missing_iff _ _
example : tests check_5948e66cd92b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
