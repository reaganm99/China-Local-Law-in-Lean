import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第七条（节选）　发展改革、财政、自然资源、人民防空、城市管理综合执法等有关行政主管部门按照各自职责协同做好管廊的相关管理工作。
职责分工事项
-/
def check_370a73ff2613_7 : Rule := ⟨.allocated, "发展改革、财政、自然资源、人民防空、城市管理综合执法等有关行政主管部门", "协同做好管廊的相关管理工作"⟩
theorem rule_370a73ff2613_7 (x : Record) :
    assess check_370a73ff2613_7 x = .missing ↔
      x.inScope check_370a73ff2613_7.office check_370a73ff2613_7.matter = .yes ∧
      allocation check_370a73ff2613_7 x = .yes ∧ x.performed check_370a73ff2613_7.office check_370a73ff2613_7.matter = .no :=
  missing_iff _ _
example : tests check_370a73ff2613_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第四条（节选）　县级人民政府负责具体实施本辖区内城市山体保护工作。
直接负责事项
-/
def check_32e302150251_4 : Rule := ⟨.direct, "县级人民政府", "具体实施本辖区内城市山体保护工作"⟩
theorem rule_32e302150251_4 (x : Record) :
    assess check_32e302150251_4 x = .missing ↔
      x.inScope check_32e302150251_4.office check_32e302150251_4.matter = .yes ∧
      allocation check_32e302150251_4 x = .yes ∧ x.performed check_32e302150251_4.office check_32e302150251_4.matter = .no :=
  missing_iff _ _
example : tests check_32e302150251_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第五条（节选）　自然资源主管部门负责本行政区域内城市山体保护专项规划的编制、自然资源登记等城市山体保护的监督管理和指导工作。
直接负责事项
-/
def check_32e302150251_5 : Rule := ⟨.direct, "自然资源主管部门", "本行政区域内城市山体保护专项规划的编制、自然资源登记等城市山体保护的监督管理和指导工作"⟩
theorem rule_32e302150251_5 (x : Record) :
    assess check_32e302150251_5 x = .missing ↔
      x.inScope check_32e302150251_5.office check_32e302150251_5.matter = .yes ∧
      allocation check_32e302150251_5 x = .yes ∧ x.performed check_32e302150251_5.office check_32e302150251_5.matter = .no :=
  missing_iff _ _
example : tests check_32e302150251_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第十一条（节选）　发展改革、教育、工业和信息化、财政、自然资源、生态环境、住房城乡建设、农业农村、商务、文化广电旅游、卫生健康、市场监督管理等部门应当在各自职责范围内负责生活垃圾分类管理工作。
职责分工事项
-/
def check_df16c6745c49_11 : Rule := ⟨.allocated, "发展改革、教育、工业和信息化、财政、自然资源、生态环境、住房城乡建设、农业农村、商务、文化广电旅游、卫生健康、市场监督管理等部门", "负责生活垃圾分类管理工作"⟩
theorem rule_df16c6745c49_11 (x : Record) :
    assess check_df16c6745c49_11 x = .missing ↔
      x.inScope check_df16c6745c49_11.office check_df16c6745c49_11.matter = .yes ∧
      allocation check_df16c6745c49_11 x = .yes ∧ x.performed check_df16c6745c49_11.office check_df16c6745c49_11.matter = .no :=
  missing_iff _ _
example : tests check_df16c6745c49_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第五条（节选）　公安机关交通管理、发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、水务、市场监督管理等部门在各自职责范围内，负责机动车和非道路移动机械排气污染防治的相关工作。
职责分工事项
-/
def check_1967c8443af3_5 : Rule := ⟨.allocated, "公安机关交通管理、发展改革、工业和信息化、自然资源、住房城乡建设、交通运输、水务、市场监督管理等部门", "负责机动车和非道路移动机械排气污染防治的相关工作"⟩
theorem rule_1967c8443af3_5 (x : Record) :
    assess check_1967c8443af3_5 x = .missing ↔
      x.inScope check_1967c8443af3_5.office check_1967c8443af3_5.matter = .yes ∧
      allocation check_1967c8443af3_5 x = .yes ∧ x.performed check_1967c8443af3_5.office check_1967c8443af3_5.matter = .no :=
  missing_iff _ _
example : tests check_1967c8443af3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四条（节选）　县级以上人民政府城乡规划主管部门负责本行政区域内的村寨规划管理工作。
直接负责事项
-/
def check_772b33a82ed0_4 : Rule := ⟨.direct, "县级以上人民政府城乡规划主管部门", "本行政区域内的村寨规划管理工作"⟩
theorem rule_772b33a82ed0_4 (x : Record) :
    assess check_772b33a82ed0_4 x = .missing ↔
      x.inScope check_772b33a82ed0_4.office check_772b33a82ed0_4.matter = .yes ∧
      allocation check_772b33a82ed0_4 x = .yes ∧ x.performed check_772b33a82ed0_4.office check_772b33a82ed0_4.matter = .no :=
  missing_iff _ _
example : tests check_772b33a82ed0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第四条（节选）　水行政主管部门负责河道、水资源开发利用和水利设施的保护与管理。
直接负责事项
-/
def check_39885dfe01e3_4 : Rule := ⟨.direct, "水行政主管部门", "河道、水资源开发利用和水利设施的保护与管理"⟩
theorem rule_39885dfe01e3_4 (x : Record) :
    assess check_39885dfe01e3_4 x = .missing ↔
      x.inScope check_39885dfe01e3_4.office check_39885dfe01e3_4.matter = .yes ∧
      allocation check_39885dfe01e3_4 x = .yes ∧ x.performed check_39885dfe01e3_4.office check_39885dfe01e3_4.matter = .no :=
  missing_iff _ _
example : tests check_39885dfe01e3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责海绵城市建设管理的综合协调、组织推进、技术指导、监督检查等工作。
直接负责事项
-/
def check_e478f5c14a75_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "海绵城市建设管理的综合协调、组织推进、技术指导、监督检查等工作"⟩
theorem rule_e478f5c14a75_5 (x : Record) :
    assess check_e478f5c14a75_5 x = .missing ↔
      x.inScope check_e478f5c14a75_5.office check_e478f5c14a75_5.matter = .yes ∧
      allocation check_e478f5c14a75_5 x = .yes ∧ x.performed check_e478f5c14a75_5.office check_e478f5c14a75_5.matter = .no :=
  missing_iff _ _
example : tests check_e478f5c14a75_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
