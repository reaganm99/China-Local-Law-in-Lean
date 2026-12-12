import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第六条（节选）　市、县（区）人民政府文化和旅游主管部门负责本行政区域内伏羲文化保护传承工作。
直接负责事项
-/
def check_ca3df2e419b8_6 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "本行政区域内伏羲文化保护传承工作"⟩
theorem rule_ca3df2e419b8_6 (x : Record) :
    assess check_ca3df2e419b8_6 x = .missing ↔
      x.inScope check_ca3df2e419b8_6.office check_ca3df2e419b8_6.matter = .yes ∧
      allocation check_ca3df2e419b8_6 x = .yes ∧ x.performed check_ca3df2e419b8_6.office check_ca3df2e419b8_6.matter = .no :=
  missing_iff _ _
example : tests check_ca3df2e419b8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第三条（节选）　市、县（区）承担精神文明建设工作的部门负责文明行为促进具体工作的统筹、指导、协调、监督、检查和宣传等事宜。
直接负责事项
-/
def check_0b7f46101442_3 : Rule := ⟨.direct, "市、县（区）承担精神文明建设工作的部门", "文明行为促进具体工作的统筹、指导、协调、监督、检查和宣传等事宜"⟩
theorem rule_0b7f46101442_3 (x : Record) :
    assess check_0b7f46101442_3 x = .missing ↔
      x.inScope check_0b7f46101442_3.office check_0b7f46101442_3.matter = .yes ∧
      allocation check_0b7f46101442_3 x = .yes ∧ x.performed check_0b7f46101442_3.office check_0b7f46101442_3.matter = .no :=
  missing_iff _ _
example : tests check_0b7f46101442_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第三条（节选）　武山旋鼓舞保护传承坚持政府负责、部门协同、社会参与的原则。
直接负责事项
-/
def check_d69c52f8a0f0_3 : Rule := ⟨.direct, "武山旋鼓舞保护传承坚持政府", "、部门协同、社会参与的原则"⟩
theorem rule_d69c52f8a0f0_3 (x : Record) :
    assess check_d69c52f8a0f0_3 x = .missing ↔
      x.inScope check_d69c52f8a0f0_3.office check_d69c52f8a0f0_3.matter = .yes ∧
      allocation check_d69c52f8a0f0_3 x = .yes ∧ x.performed check_d69c52f8a0f0_3.office check_d69c52f8a0f0_3.matter = .no :=
  missing_iff _ _
example : tests check_d69c52f8a0f0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五条（节选）　市人民政府生态环境主管部门及其派出机构负责渭河流域水污染防治、生态保护的监督管理、协调指导等工作。
直接负责事项
-/
def check_0deb042d1e21_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "渭河流域水污染防治、生态保护的监督管理、协调指导等工作"⟩
theorem rule_0deb042d1e21_5 (x : Record) :
    assess check_0deb042d1e21_5 x = .missing ↔
      x.inScope check_0deb042d1e21_5.office check_0deb042d1e21_5.matter = .yes ∧
      allocation check_0deb042d1e21_5 x = .yes ∧ x.performed check_0deb042d1e21_5.office check_0deb042d1e21_5.matter = .no :=
  missing_iff _ _
example : tests check_0deb042d1e21_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
