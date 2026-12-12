import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十四条（节选）　常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_bf0f55f0c6b3_14 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_bf0f55f0c6b3_14 (x : Record) :
    assess check_bf0f55f0c6b3_14 x = .missing ↔
      x.inScope check_bf0f55f0c6b3_14.office check_bf0f55f0c6b3_14.matter = .yes ∧
      allocation check_bf0f55f0c6b3_14 x = .yes ∧ x.performed check_bf0f55f0c6b3_14.office check_bf0f55f0c6b3_14.matter = .no :=
  missing_iff _ _
example : tests check_bf0f55f0c6b3_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第四条（节选）　其他具有城市管理职能的行政主管部门应当按照各自职责，做好城市管理相关工作。
职责分工事项
-/
def check_44fc5c5e9d0f_4 : Rule := ⟨.allocated, "其他具有城市管理职能的行政主管部门", "做好城市管理相关工作"⟩
theorem rule_44fc5c5e9d0f_4 (x : Record) :
    assess check_44fc5c5e9d0f_4 x = .missing ↔
      x.inScope check_44fc5c5e9d0f_4.office check_44fc5c5e9d0f_4.matter = .yes ∧
      allocation check_44fc5c5e9d0f_4 x = .yes ∧ x.performed check_44fc5c5e9d0f_4.office check_44fc5c5e9d0f_4.matter = .no :=
  missing_iff _ _
example : tests check_44fc5c5e9d0f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十四条（节选）　城市管理部门负责依法确定的城市化管理区域内生活垃圾恶臭排放的监督管理。
直接负责事项
-/
def check_2f28138581ab_14 : Rule := ⟨.direct, "城市管理部门", "依法确定的城市化管理区域内生活垃圾恶臭排放的监督管理"⟩
theorem rule_2f28138581ab_14 (x : Record) :
    assess check_2f28138581ab_14 x = .missing ↔
      x.inScope check_2f28138581ab_14.office check_2f28138581ab_14.matter = .yes ∧
      allocation check_2f28138581ab_14 x = .yes ∧ x.performed check_2f28138581ab_14.office check_2f28138581ab_14.matter = .no :=
  missing_iff _ _
example : tests check_2f28138581ab_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第五条（节选）　市、县（市、区）人民政府文化主管部门负责孝文化资源保护传承工作。
直接负责事项
-/
def check_14dd5fec70dc_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "孝文化资源保护传承工作"⟩
theorem rule_14dd5fec70dc_5 (x : Record) :
    assess check_14dd5fec70dc_5 x = .missing ↔
      x.inScope check_14dd5fec70dc_5.office check_14dd5fec70dc_5.matter = .yes ∧
      allocation check_14dd5fec70dc_5 x = .yes ∧ x.performed check_14dd5fec70dc_5.office check_14dd5fec70dc_5.matter = .no :=
  missing_iff _ _
example : tests check_14dd5fec70dc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第九条（节选）　市、县（市、区）人民政府文化主管部门负责拟定孝文化资源保护名录并实行动态管理。
直接负责事项
-/
def check_14dd5fec70dc_9 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "拟定孝文化资源保护名录并实行动态管理"⟩
theorem rule_14dd5fec70dc_9 (x : Record) :
    assess check_14dd5fec70dc_9 x = .missing ↔
      x.inScope check_14dd5fec70dc_9.office check_14dd5fec70dc_9.matter = .yes ∧
      allocation check_14dd5fec70dc_9 x = .yes ∧ x.performed check_14dd5fec70dc_9.office check_14dd5fec70dc_9.matter = .no :=
  missing_iff _ _
example : tests check_14dd5fec70dc_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第六条（节选）　市和区（市、县）住房城乡建设主管部门负责海绵城市建设专项规划编制实施、年度目标任务制定、综合协调、技术指导、监督检查等工作。
直接负责事项
-/
def check_6807aac419f3_6 : Rule := ⟨.direct, "市和区（市、县）住房城乡建设主管部门", "海绵城市建设专项规划编制实施、年度目标任务制定、综合协调、技术指导、监督检查等工作"⟩
theorem rule_6807aac419f3_6 (x : Record) :
    assess check_6807aac419f3_6 x = .missing ↔
      x.inScope check_6807aac419f3_6.office check_6807aac419f3_6.matter = .yes ∧
      allocation check_6807aac419f3_6 x = .yes ∧ x.performed check_6807aac419f3_6.office check_6807aac419f3_6.matter = .no :=
  missing_iff _ _
example : tests check_6807aac419f3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第七条（节选）　工业和信息化主管部门负责指导供电、通信专业经营单位做好设施设备的移交和维护管理。
直接负责事项
-/
def check_aaa98b92eee5_7 : Rule := ⟨.direct, "工业和信息化主管部门", "指导供电、通信专业经营单位做好设施设备的移交和维护管理"⟩
theorem rule_aaa98b92eee5_7 (x : Record) :
    assess check_aaa98b92eee5_7 x = .missing ↔
      x.inScope check_aaa98b92eee5_7.office check_aaa98b92eee5_7.matter = .yes ∧
      allocation check_aaa98b92eee5_7 x = .yes ∧ x.performed check_aaa98b92eee5_7.office check_aaa98b92eee5_7.matter = .no :=
  missing_iff _ _
example : tests check_aaa98b92eee5_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第四条（节选）　市、县（市、区）社区治理主管部门负责本行政区域内社区治理的统筹协调、规划指导和督促考核等工作。
直接负责事项
-/
def check_62f0ed91e0b8_4 : Rule := ⟨.direct, "市、县（市、区）社区治理主管部门", "本行政区域内社区治理的统筹协调、规划指导和督促考核等工作"⟩
theorem rule_62f0ed91e0b8_4 (x : Record) :
    assess check_62f0ed91e0b8_4 x = .missing ↔
      x.inScope check_62f0ed91e0b8_4.office check_62f0ed91e0b8_4.matter = .yes ∧
      allocation check_62f0ed91e0b8_4 x = .yes ∧ x.performed check_62f0ed91e0b8_4.office check_62f0ed91e0b8_4.matter = .no :=
  missing_iff _ _
example : tests check_62f0ed91e0b8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内绵竹年画保护工作。
直接负责事项
-/
def check_2ce8be850ce8_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内绵竹年画保护工作"⟩
theorem rule_2ce8be850ce8_6 (x : Record) :
    assess check_2ce8be850ce8_6 x = .missing ↔
      x.inScope check_2ce8be850ce8_6.office check_2ce8be850ce8_6.matter = .yes ∧
      allocation check_2ce8be850ce8_6 x = .yes ∧ x.performed check_2ce8be850ce8_6.office check_2ce8be850ce8_6.matter = .no :=
  missing_iff _ _
example : tests check_2ce8be850ce8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
