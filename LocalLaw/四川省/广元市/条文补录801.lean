import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第九条（节选）　常务委员会法制工作委员会负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_b6c931c2d55c_9 : Rule := ⟨.direct, "常务委员会法制工作委员会", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_b6c931c2d55c_9 (x : Record) :
    assess check_b6c931c2d55c_9 x = .missing ↔
      x.inScope check_b6c931c2d55c_9.office check_b6c931c2d55c_9.matter = .yes ∧
      allocation check_b6c931c2d55c_9 x = .yes ∧ x.performed check_b6c931c2d55c_9.office check_b6c931c2d55c_9.matter = .no :=
  missing_iff _ _
example : tests check_b6c931c2d55c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十九条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构负责对口联系部门、单位法规清理的指导和督促等工作。
直接负责事项
-/
def check_b6c931c2d55c_59 : Rule := ⟨.direct, "市人民代表大会有关的专门委员会、常务委员会有关工作机构", "对口联系部门、单位法规清理的指导和督促等工作"⟩
theorem rule_b6c931c2d55c_59 (x : Record) :
    assess check_b6c931c2d55c_59 x = .missing ↔
      x.inScope check_b6c931c2d55c_59.office check_b6c931c2d55c_59.matter = .yes ∧
      allocation check_b6c931c2d55c_59 x = .yes ∧ x.performed check_b6c931c2d55c_59.office check_b6c931c2d55c_59.matter = .no :=
  missing_iff _ _
example : tests check_b6c931c2d55c_59 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四条（节选）　其他有关部门按照各自职责，共同做好优化营商环境相关工作。
职责分工事项
-/
def check_d8e580e6f49d_4 : Rule := ⟨.allocated, "其他有关部门", "共同做好优化营商环境相关工作"⟩
theorem rule_d8e580e6f49d_4 (x : Record) :
    assess check_d8e580e6f49d_4 x = .missing ↔
      x.inScope check_d8e580e6f49d_4.office check_d8e580e6f49d_4.matter = .yes ∧
      allocation check_d8e580e6f49d_4 x = .yes ∧ x.performed check_d8e580e6f49d_4.office check_d8e580e6f49d_4.matter = .no :=
  missing_iff _ _
example : tests check_d8e580e6f49d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第五条（节选）　市、县（区）人民政府文物主管部门负责本行政区域内剑门蜀道保护日常监督管理工作。
直接负责事项
-/
def check_d683bfa29475_5 : Rule := ⟨.direct, "市、县（区）人民政府文物主管部门", "本行政区域内剑门蜀道保护日常监督管理工作"⟩
theorem rule_d683bfa29475_5 (x : Record) :
    assess check_d683bfa29475_5 x = .missing ↔
      x.inScope check_d683bfa29475_5.office check_d683bfa29475_5.matter = .yes ∧
      allocation check_d683bfa29475_5 x = .yes ∧ x.performed check_d683bfa29475_5.office check_d683bfa29475_5.matter = .no :=
  missing_iff _ _
example : tests check_d683bfa29475_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第六条（节选）　市、县（区）人民政府住房城乡建设主管部门负责城市园林绿化工作。
直接负责事项
-/
def check_861956b7227f_6 : Rule := ⟨.direct, "市、县（区）人民政府住房城乡建设主管部门", "城市园林绿化工作"⟩
theorem rule_861956b7227f_6 (x : Record) :
    assess check_861956b7227f_6 x = .missing ↔
      x.inScope check_861956b7227f_6.office check_861956b7227f_6.matter = .yes ∧
      allocation check_861956b7227f_6 x = .yes ∧ x.performed check_861956b7227f_6.office check_861956b7227f_6.matter = .no :=
  missing_iff _ _
example : tests check_861956b7227f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四条（节选）　市、县（区）人民政府市容环境卫生主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_76ff025e8a28_4 : Rule := ⟨.direct, "市、县（区）人民政府市容环境卫生主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_76ff025e8a28_4 (x : Record) :
    assess check_76ff025e8a28_4 x = .missing ↔
      x.inScope check_76ff025e8a28_4.office check_76ff025e8a28_4.matter = .yes ∧
      allocation check_76ff025e8a28_4 x = .yes ∧ x.performed check_76ff025e8a28_4.office check_76ff025e8a28_4.matter = .no :=
  missing_iff _ _
example : tests check_76ff025e8a28_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第九条（节选）　市人民政府和有关县区人民政府规划建设、环境保护、公安、国土资源、交通运输、安全监管、水务、农业、林业、文物保护等有关行政主管部门按照各自职责，负责湖区保护工作。
职责分工事项
-/
def check_4ee2f5f66ba0_9 : Rule := ⟨.allocated, "市人民政府和有关县区人民政府规划建设、环境保护、公安、国土资源、交通运输、安全监管、水务、农业、林业、文物保护等有关行政主管部门", "负责湖区保护工作"⟩
theorem rule_4ee2f5f66ba0_9 (x : Record) :
    assess check_4ee2f5f66ba0_9 x = .missing ↔
      x.inScope check_4ee2f5f66ba0_9.office check_4ee2f5f66ba0_9.matter = .yes ∧
      allocation check_4ee2f5f66ba0_9 x = .yes ∧ x.performed check_4ee2f5f66ba0_9.office check_4ee2f5f66ba0_9.matter = .no :=
  missing_iff _ _
example : tests check_4ee2f5f66ba0_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第五条（节选）　市人民政府负责皇泽寺和千佛崖摩崖造像保护工作。
直接负责事项
-/
def check_c754e6bd564d_5 : Rule := ⟨.direct, "市人民政府", "皇泽寺和千佛崖摩崖造像保护工作"⟩
theorem rule_c754e6bd564d_5 (x : Record) :
    assess check_c754e6bd564d_5 x = .missing ↔
      x.inScope check_c754e6bd564d_5.office check_c754e6bd564d_5.matter = .yes ∧
      allocation check_c754e6bd564d_5 x = .yes ∧ x.performed check_c754e6bd564d_5.office check_c754e6bd564d_5.matter = .no :=
  missing_iff _ _
example : tests check_c754e6bd564d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第六条（节选）　市、县区、乡镇人民政府负责本行政区域内的红色革命遗址遗迹保护工作。
直接负责事项
-/
def check_51abef99a56e_6 : Rule := ⟨.direct, "市、县区、乡镇人民政府", "本行政区域内的红色革命遗址遗迹保护工作"⟩
theorem rule_51abef99a56e_6 (x : Record) :
    assess check_51abef99a56e_6 x = .missing ↔
      x.inScope check_51abef99a56e_6.office check_51abef99a56e_6.matter = .yes ∧
      allocation check_51abef99a56e_6 x = .yes ∧ x.performed check_51abef99a56e_6.office check_51abef99a56e_6.matter = .no :=
  missing_iff _ _
example : tests check_51abef99a56e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
