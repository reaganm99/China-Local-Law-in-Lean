import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责本行政区域内农村人居环境治理的综合协调、督促指导和监督检查工作。
直接负责事项
-/
def check_2d4b794c1475_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "本行政区域内农村人居环境治理的综合协调、督促指导和监督检查工作"⟩
theorem rule_2d4b794c1475_5 (x : Record) :
    assess check_2d4b794c1475_5 x = .missing ↔
      x.inScope check_2d4b794c1475_5.office check_2d4b794c1475_5.matter = .yes ∧
      allocation check_2d4b794c1475_5 x = .yes ∧ x.performed check_2d4b794c1475_5.office check_2d4b794c1475_5.matter = .no :=
  missing_iff _ _
example : tests check_2d4b794c1475_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第五条（节选）　市、县（区）人民政府城镇绿化行政主管部门负责本行政区域的城镇绿化工作。
直接负责事项
-/
def check_841d63c6c2e1_5 : Rule := ⟨.direct, "市、县（区）人民政府城镇绿化行政主管部门", "本行政区域的城镇绿化工作"⟩
theorem rule_841d63c6c2e1_5 (x : Record) :
    assess check_841d63c6c2e1_5 x = .missing ↔
      x.inScope check_841d63c6c2e1_5.office check_841d63c6c2e1_5.matter = .yes ∧
      allocation check_841d63c6c2e1_5 x = .yes ∧ x.performed check_841d63c6c2e1_5.office check_841d63c6c2e1_5.matter = .no :=
  missing_iff _ _
example : tests check_841d63c6c2e1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第四条（节选）　水行政主管部门负责本行政区域内泉域水资源统一管理和监督工作；
直接负责事项
-/
def check_aa6ea792ce09_4 : Rule := ⟨.direct, "水行政主管部门", "本行政区域内泉域水资源统一管理和监督工作"⟩
theorem rule_aa6ea792ce09_4 (x : Record) :
    assess check_aa6ea792ce09_4 x = .missing ↔
      x.inScope check_aa6ea792ce09_4.office check_aa6ea792ce09_4.matter = .yes ∧
      allocation check_aa6ea792ce09_4 x = .yes ∧ x.performed check_aa6ea792ce09_4.office check_aa6ea792ce09_4.matter = .no :=
  missing_iff _ _
example : tests check_aa6ea792ce09_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第五条（节选）　发展改革、公安、财政、自然资源、生态环境、农业农村、林草、应急管理、防震减灾等有关部门和消防救援机构按照各自职责，做好名城保护的相关工作。
职责分工事项
-/
def check_6b0a80e7f27c_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源、生态环境、农业农村、林草、应急管理、防震减灾等有关部门和消防救援机构", "做好名城保护的相关工作"⟩
theorem rule_6b0a80e7f27c_5 (x : Record) :
    assess check_6b0a80e7f27c_5 x = .missing ↔
      x.inScope check_6b0a80e7f27c_5.office check_6b0a80e7f27c_5.matter = .yes ∧
      allocation check_6b0a80e7f27c_5 x = .yes ∧ x.performed check_6b0a80e7f27c_5.office check_6b0a80e7f27c_5.matter = .no :=
  missing_iff _ _
example : tests check_6b0a80e7f27c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第六条（节选）　市、县（市、区）人民政府文化和旅游行政部门负责组织、协调和监督本行政区域内革命遗址的保护工作。
直接负责事项
-/
def check_5db6512e4cd0_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游行政部门", "组织、协调和监督本行政区域内革命遗址的保护工作"⟩
theorem rule_5db6512e4cd0_6 (x : Record) :
    assess check_5db6512e4cd0_6 x = .missing ↔
      x.inScope check_5db6512e4cd0_6.office check_5db6512e4cd0_6.matter = .yes ∧
      allocation check_5db6512e4cd0_6 x = .yes ∧ x.performed check_5db6512e4cd0_6.office check_5db6512e4cd0_6.matter = .no :=
  missing_iff _ _
example : tests check_5db6512e4cd0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
