import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第五条（节选）　市、县（市）供热行政主管部门负责本行政区域内供用热及相关活动的指导、监督、管理工作。
直接负责事项
-/
def check_baf467034e26_5 : Rule := ⟨.direct, "市、县（市）供热行政主管部门", "本行政区域内供用热及相关活动的指导、监督、管理工作"⟩
theorem rule_baf467034e26_5 (x : Record) :
    assess check_baf467034e26_5 x = .missing ↔
      x.inScope check_baf467034e26_5.office check_baf467034e26_5.matter = .yes ∧
      allocation check_baf467034e26_5 x = .yes ∧ x.performed check_baf467034e26_5.office check_baf467034e26_5.matter = .no :=
  missing_iff _ _
example : tests check_baf467034e26_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第五条（节选）　公安机关交通管理部门负责统筹、协调停车管理和服务相关工作。
直接负责事项
-/
def check_7604100afbcc_5 : Rule := ⟨.direct, "公安机关交通管理部门", "统筹、协调停车管理和服务相关工作"⟩
theorem rule_7604100afbcc_5 (x : Record) :
    assess check_7604100afbcc_5 x = .missing ↔
      x.inScope check_7604100afbcc_5.office check_7604100afbcc_5.matter = .yes ∧
      allocation check_7604100afbcc_5 x = .yes ∧ x.performed check_7604100afbcc_5.office check_7604100afbcc_5.matter = .no :=
  missing_iff _ _
example : tests check_7604100afbcc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第三条（节选）　县（市、区）城市绿化行政主管部门负责本辖区内的城市绿化工作。
直接负责事项
-/
def check_b2c5ca888163_3 : Rule := ⟨.direct, "县（市、区）城市绿化行政主管部门", "本辖区内的城市绿化工作"⟩
theorem rule_b2c5ca888163_3 (x : Record) :
    assess check_b2c5ca888163_3 x = .missing ↔
      x.inScope check_b2c5ca888163_3.office check_b2c5ca888163_3.matter = .yes ∧
      allocation check_b2c5ca888163_3 x = .yes ∧ x.performed check_b2c5ca888163_3.office check_b2c5ca888163_3.matter = .no :=
  missing_iff _ _
example : tests check_b2c5ca888163_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第五条（节选）　发展改革、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、城市管理、交通运输、农业农村、应急管理、市场监督管理、林业等部门按照各自职责，做好大气污染防治相关监督管理工作。
职责分工事项
-/
def check_0e8a7e200f7a_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、城市管理、交通运输、农业农村、应急管理、市场监督管理、林业等部门", "做好大气污染防治相关监督管理工作"⟩
theorem rule_0e8a7e200f7a_5 (x : Record) :
    assess check_0e8a7e200f7a_5 x = .missing ↔
      x.inScope check_0e8a7e200f7a_5.office check_0e8a7e200f7a_5.matter = .yes ∧
      allocation check_0e8a7e200f7a_5 x = .yes ∧ x.performed check_0e8a7e200f7a_5.office check_0e8a7e200f7a_5.matter = .no :=
  missing_iff _ _
example : tests check_0e8a7e200f7a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第六条（节选）　市、县（市、区）文物行政部门负责大汶口文化遗址保护的指导、协调和监督管理工作。
直接负责事项
-/
def check_99aad82d84eb_6 : Rule := ⟨.direct, "市、县（市、区）文物行政部门", "大汶口文化遗址保护的指导、协调和监督管理工作"⟩
theorem rule_99aad82d84eb_6 (x : Record) :
    assess check_99aad82d84eb_6 x = .missing ↔
      x.inScope check_99aad82d84eb_6.office check_99aad82d84eb_6.matter = .yes ∧
      allocation check_99aad82d84eb_6 x = .yes ∧ x.performed check_99aad82d84eb_6.office check_99aad82d84eb_6.matter = .no :=
  missing_iff _ _
example : tests check_99aad82d84eb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第五条（节选）　发展改革、教育、公安、财政、交通运输、农业农村、商务、应急管理、市场监管、大数据等部门在各自职责范围内做好大运河文化遗产保护传承利用及其监督管理工作。
职责分工事项
-/
def check_ac8b46ac042b_5 : Rule := ⟨.allocated, "发展改革、教育、公安、财政、交通运输、农业农村、商务、应急管理、市场监管、大数据等部门", "做好大运河文化遗产保护传承利用及其监督管理工作"⟩
theorem rule_ac8b46ac042b_5 (x : Record) :
    assess check_ac8b46ac042b_5 x = .missing ↔
      x.inScope check_ac8b46ac042b_5.office check_ac8b46ac042b_5.matter = .yes ∧
      allocation check_ac8b46ac042b_5 x = .yes ∧ x.performed check_ac8b46ac042b_5.office check_ac8b46ac042b_5.matter = .no :=
  missing_iff _ _
example : tests check_ac8b46ac042b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_b547e52de0d2_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_b547e52de0d2_5 (x : Record) :
    assess check_b547e52de0d2_5 x = .missing ↔
      x.inScope check_b547e52de0d2_5.office check_b547e52de0d2_5.matter = .yes ∧
      allocation check_b547e52de0d2_5 x = .yes ∧ x.performed check_b547e52de0d2_5.office check_b547e52de0d2_5.matter = .no :=
  missing_iff _ _
example : tests check_b547e52de0d2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第六条（节选）　市、县（市、区）人民政府工业和信息化部门负责新型工业化发展的协调、推进、督促等工作。
直接负责事项
-/
def check_54774c10cd03_6 : Rule := ⟨.direct, "市、县（市、区）人民政府工业和信息化部门", "新型工业化发展的协调、推进、督促等工作"⟩
theorem rule_54774c10cd03_6 (x : Record) :
    assess check_54774c10cd03_6 x = .missing ↔
      x.inScope check_54774c10cd03_6.office check_54774c10cd03_6.matter = .yes ∧
      allocation check_54774c10cd03_6 x = .yes ∧ x.performed check_54774c10cd03_6.office check_54774c10cd03_6.matter = .no :=
  missing_iff _ _
example : tests check_54774c10cd03_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第三条（节选）　公安机关负责烟花爆竹燃放的公共安全管理工作。
直接负责事项
-/
def check_c8210db2d647_3 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的公共安全管理工作"⟩
theorem rule_c8210db2d647_3 (x : Record) :
    assess check_c8210db2d647_3 x = .missing ↔
      x.inScope check_c8210db2d647_3.office check_c8210db2d647_3.matter = .yes ∧
      allocation check_c8210db2d647_3 x = .yes ∧ x.performed check_c8210db2d647_3.office check_c8210db2d647_3.matter = .no :=
  missing_iff _ _
example : tests check_c8210db2d647_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责本行政区域内生活垃圾分类管理相关工作。
直接负责事项
-/
def check_0b36fc171dda_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "本行政区域内生活垃圾分类管理相关工作"⟩
theorem rule_0b36fc171dda_5 (x : Record) :
    assess check_0b36fc171dda_5 x = .missing ↔
      x.inScope check_0b36fc171dda_5.office check_0b36fc171dda_5.matter = .yes ∧
      allocation check_0b36fc171dda_5 x = .yes ∧ x.performed check_0b36fc171dda_5.office check_0b36fc171dda_5.matter = .no :=
  missing_iff _ _
example : tests check_0b36fc171dda_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十三条（节选）　市场监督管理和有关部门应当按照各自职责，加强对过度包装的监督管理。
职责分工事项
-/
def check_0b36fc171dda_23 : Rule := ⟨.allocated, "市场监督管理和有关部门", "加强对过度包装的监督管理"⟩
theorem rule_0b36fc171dda_23 (x : Record) :
    assess check_0b36fc171dda_23 x = .missing ↔
      x.inScope check_0b36fc171dda_23.office check_0b36fc171dda_23.matter = .yes ∧
      allocation check_0b36fc171dda_23 x = .yes ∧ x.performed check_0b36fc171dda_23.office check_0b36fc171dda_23.matter = .no :=
  missing_iff _ _
example : tests check_0b36fc171dda_23 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
