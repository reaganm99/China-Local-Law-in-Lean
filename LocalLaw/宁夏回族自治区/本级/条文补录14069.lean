import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三条（节选）　县级以上人民政府电力行政主管部门负责本行政区域内电力供应和使用的监督管理工作。
直接负责事项
-/
def check_83a6481c4672_3 : Rule := ⟨.direct, "县级以上人民政府电力行政主管部门", "本行政区域内电力供应和使用的监督管理工作"⟩
theorem rule_83a6481c4672_3 (x : Record) :
    assess check_83a6481c4672_3 x = .missing ↔
      x.inScope check_83a6481c4672_3.office check_83a6481c4672_3.matter = .yes ∧
      allocation check_83a6481c4672_3 x = .yes ∧ x.performed check_83a6481c4672_3.office check_83a6481c4672_3.matter = .no :=
  missing_iff _ _
example : tests check_83a6481c4672_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第四条（节选）　县级以上地方人民政府有关行政主管部门按照各自的职责分工管理本部门、本行业的标准化工作。
职责分工事项
-/
def check_f50ca03f939c_4 : Rule := ⟨.allocated, "县级以上地方人民政府有关行政主管部门", "管理本部门、本行业的标准化工作"⟩
theorem rule_f50ca03f939c_4 (x : Record) :
    assess check_f50ca03f939c_4 x = .missing ↔
      x.inScope check_f50ca03f939c_4.office check_f50ca03f939c_4.matter = .yes ∧
      allocation check_f50ca03f939c_4 x = .yes ∧ x.performed check_f50ca03f939c_4.office check_f50ca03f939c_4.matter = .no :=
  missing_iff _ _
example : tests check_f50ca03f939c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第六条（节选）　县级以上人民政府农牧、林业主管部门按照各自职责负责本行政区域内禁牧封育的监督管理工作。
职责分工事项
-/
def check_bc0cb4762cbd_6 : Rule := ⟨.allocated, "县级以上人民政府农牧、林业主管部门", "负责本行政区域内禁牧封育的监督管理工作"⟩
theorem rule_bc0cb4762cbd_6 (x : Record) :
    assess check_bc0cb4762cbd_6 x = .missing ↔
      x.inScope check_bc0cb4762cbd_6.office check_bc0cb4762cbd_6.matter = .yes ∧
      allocation check_bc0cb4762cbd_6 x = .yes ∧ x.performed check_bc0cb4762cbd_6.office check_bc0cb4762cbd_6.matter = .no :=
  missing_iff _ _
example : tests check_bc0cb4762cbd_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十六条（节选）　其他有关部门应当按照各自职责开展相关科普工作。
职责分工事项
-/
def check_01dabb1abfae_16 : Rule := ⟨.allocated, "其他有关部门", "开展相关科普工作"⟩
theorem rule_01dabb1abfae_16 (x : Record) :
    assess check_01dabb1abfae_16 x = .missing ↔
      x.inScope check_01dabb1abfae_16.office check_01dabb1abfae_16.matter = .yes ∧
      allocation check_01dabb1abfae_16 x = .yes ∧ x.performed check_01dabb1abfae_16.office check_01dabb1abfae_16.matter = .no :=
  missing_iff _ _
example : tests check_01dabb1abfae_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四条（节选）　自治区邮政管理部门负责自治区行政区域内邮政普遍服务和邮政市场的监督管理工作；
直接负责事项
-/
def check_4014c059d9c5_4 : Rule := ⟨.direct, "自治区邮政管理部门", "自治区行政区域内邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_4014c059d9c5_4 (x : Record) :
    assess check_4014c059d9c5_4 x = .missing ↔
      x.inScope check_4014c059d9c5_4.office check_4014c059d9c5_4.matter = .yes ∧
      allocation check_4014c059d9c5_4 x = .yes ∧ x.performed check_4014c059d9c5_4.office check_4014c059d9c5_4.matter = .no :=
  missing_iff _ _
example : tests check_4014c059d9c5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
