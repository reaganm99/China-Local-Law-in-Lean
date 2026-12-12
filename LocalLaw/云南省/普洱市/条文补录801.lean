import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第五条（节选）　卫生健康部门负责推进医养结合和老年健康服务工作；
直接负责事项
-/
def check_0e62bd00764a_5 : Rule := ⟨.direct, "卫生健康部门", "推进医养结合和老年健康服务工作"⟩
theorem rule_0e62bd00764a_5 (x : Record) :
    assess check_0e62bd00764a_5 x = .missing ↔
      x.inScope check_0e62bd00764a_5.office check_0e62bd00764a_5.matter = .yes ∧
      allocation check_0e62bd00764a_5 x = .yes ∧ x.performed check_0e62bd00764a_5.office check_0e62bd00764a_5.matter = .no :=
  missing_iff _ _
example : tests check_0e62bd00764a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第六条（节选）　市、县（区）林业行政部门负责古茶树资源的保护、管理、开发利用工作。
直接负责事项
-/
def check_c20b556d0919_6 : Rule := ⟨.direct, "市、县（区）林业行政部门", "古茶树资源的保护、管理、开发利用工作"⟩
theorem rule_c20b556d0919_6 (x : Record) :
    assess check_c20b556d0919_6 x = .missing ↔
      x.inScope check_c20b556d0919_6.office check_c20b556d0919_6.matter = .yes ∧
      allocation check_c20b556d0919_6 x = .yes ∧ x.performed check_c20b556d0919_6.office check_c20b556d0919_6.matter = .no :=
  missing_iff _ _
example : tests check_c20b556d0919_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第四条（节选）　市水行政主管部门负责思茅城区河道管理工作的业务指导和监督。
直接负责事项
-/
def check_c0f3b68a7826_4 : Rule := ⟨.direct, "市水行政主管部门", "思茅城区河道管理工作的业务指导和监督"⟩
theorem rule_c0f3b68a7826_4 (x : Record) :
    assess check_c0f3b68a7826_4 x = .missing ↔
      x.inScope check_c0f3b68a7826_4.office check_c0f3b68a7826_4.matter = .yes ∧
      allocation check_c0f3b68a7826_4 x = .yes ∧ x.performed check_c0f3b68a7826_4.office check_c0f3b68a7826_4.matter = .no :=
  missing_iff _ _
example : tests check_c0f3b68a7826_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第五条（节选）　市、县（区）人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_0e8aec98c0c4_5 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_0e8aec98c0c4_5 (x : Record) :
    assess check_0e8aec98c0c4_5 x = .missing ↔
      x.inScope check_0e8aec98c0c4_5.office check_0e8aec98c0c4_5.matter = .yes ∧
      allocation check_0e8aec98c0c4_5 x = .yes ∧ x.performed check_0e8aec98c0c4_5.office check_0e8aec98c0c4_5.matter = .no :=
  missing_iff _ _
example : tests check_0e8aec98c0c4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第四条（节选）　公安、自然资源、生态环境、交通运输、农业农村、应急管理、市场监管、林业和草原等有关部门及海事管理机构应当按照各自职责做好相关工作。
职责分工事项
-/
def check_4f12ed2a15e7_4 : Rule := ⟨.allocated, "公安、自然资源、生态环境、交通运输、农业农村、应急管理、市场监管、林业和草原等有关部门及海事管理机构", "做好相关工作"⟩
theorem rule_4f12ed2a15e7_4 (x : Record) :
    assess check_4f12ed2a15e7_4 x = .missing ↔
      x.inScope check_4f12ed2a15e7_4.office check_4f12ed2a15e7_4.matter = .yes ∧
      allocation check_4f12ed2a15e7_4 x = .yes ∧ x.performed check_4f12ed2a15e7_4.office check_4f12ed2a15e7_4.matter = .no :=
  missing_iff _ _
example : tests check_4f12ed2a15e7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第五条（节选）　市、县（区）住房城乡建设行政主管部门负责本行政区域内物业管理活动的指导和监督管理。
直接负责事项
-/
def check_445492ab2ce7_5 : Rule := ⟨.direct, "市、县（区）住房城乡建设行政主管部门", "本行政区域内物业管理活动的指导和监督管理"⟩
theorem rule_445492ab2ce7_5 (x : Record) :
    assess check_445492ab2ce7_5 x = .missing ↔
      x.inScope check_445492ab2ce7_5.office check_445492ab2ce7_5.matter = .yes ∧
      allocation check_445492ab2ce7_5 x = .yes ∧ x.performed check_445492ab2ce7_5.office check_445492ab2ce7_5.matter = .no :=
  missing_iff _ _
example : tests check_445492ab2ce7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第六条（节选）　发展改革、公安、民政、司法行政、财政、自然资源和规划、卫生健康、应急管理、市场监管、城市管理、综合行政执法等部门以及消防救援机构按照各自职责，依法做好物业管理活动的有关指导、监督管理工作。
职责分工事项
-/
def check_445492ab2ce7_6 : Rule := ⟨.allocated, "发展改革、公安、民政、司法行政、财政、自然资源和规划、卫生健康、应急管理、市场监管、城市管理、综合行政执法等部门以及消防救援机构", "依法做好物业管理活动的有关指导、监督管理工作"⟩
theorem rule_445492ab2ce7_6 (x : Record) :
    assess check_445492ab2ce7_6 x = .missing ↔
      x.inScope check_445492ab2ce7_6.office check_445492ab2ce7_6.matter = .yes ∧
      allocation check_445492ab2ce7_6 x = .yes ∧ x.performed check_445492ab2ce7_6.office check_445492ab2ce7_6.matter = .no :=
  missing_iff _ _
example : tests check_445492ab2ce7_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第四条（节选）　文化和旅游行政部门负责本行政区域内茶马古道文化遗产保护和利用的监督管理工作。
直接负责事项
-/
def check_a6f9c0e63912_4 : Rule := ⟨.direct, "文化和旅游行政部门", "本行政区域内茶马古道文化遗产保护和利用的监督管理工作"⟩
theorem rule_a6f9c0e63912_4 (x : Record) :
    assess check_a6f9c0e63912_4 x = .missing ↔
      x.inScope check_a6f9c0e63912_4.office check_a6f9c0e63912_4.matter = .yes ∧
      allocation check_a6f9c0e63912_4 x = .yes ∧ x.performed check_a6f9c0e63912_4.office check_a6f9c0e63912_4.matter = .no :=
  missing_iff _ _
example : tests check_a6f9c0e63912_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
