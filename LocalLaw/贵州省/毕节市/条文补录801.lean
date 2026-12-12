import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第六条（节选）　县级以上人民政府投资促进部门负责本行政区域内优化营商环境的组织、指导、协调、督促等工作。
直接负责事项
-/
def check_ec73b1adfc24_6 : Rule := ⟨.direct, "县级以上人民政府投资促进部门", "本行政区域内优化营商环境的组织、指导、协调、督促等工作"⟩
theorem rule_ec73b1adfc24_6 (x : Record) :
    assess check_ec73b1adfc24_6 x = .missing ↔
      x.inScope check_ec73b1adfc24_6.office check_ec73b1adfc24_6.matter = .yes ∧
      allocation check_ec73b1adfc24_6 x = .yes ∧ x.performed check_ec73b1adfc24_6.office check_ec73b1adfc24_6.matter = .no :=
  missing_iff _ _
example : tests check_ec73b1adfc24_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第四条（节选）　县级以上人民政府发展改革、市场监管、规划、应急、生态环境等主管部门在各自的职责范围内，做好供热用热管理相关工作。
职责分工事项
-/
def check_16409ff17925_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、市场监管、规划、应急、生态环境等主管部门", "做好供热用热管理相关工作"⟩
theorem rule_16409ff17925_4 (x : Record) :
    assess check_16409ff17925_4 x = .missing ↔
      x.inScope check_16409ff17925_4.office check_16409ff17925_4.matter = .yes ∧
      allocation check_16409ff17925_4 x = .yes ∧ x.performed check_16409ff17925_4.office check_16409ff17925_4.matter = .no :=
  missing_iff _ _
example : tests check_16409ff17925_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第五条（节选）　市人民政府管理城乡规划工作的部门负责本市行政区域内相关规划管理工作。
直接负责事项
-/
def check_2022ca70e534_5 : Rule := ⟨.direct, "市人民政府管理城乡规划工作的部门", "本市行政区域内相关规划管理工作"⟩
theorem rule_2022ca70e534_5 (x : Record) :
    assess check_2022ca70e534_5 x = .missing ↔
      x.inScope check_2022ca70e534_5.office check_2022ca70e534_5.matter = .yes ∧
      allocation check_2022ca70e534_5 x = .yes ∧ x.performed check_2022ca70e534_5.office check_2022ca70e534_5.matter = .no :=
  missing_iff _ _
example : tests check_2022ca70e534_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第七条（节选）　市、县（区）的城乡规划委员会负责审查评估本行政区域内城乡规划制定和修改工作中涉及的重大事项。
直接负责事项
-/
def check_2022ca70e534_7 : Rule := ⟨.direct, "市、县（区）的城乡规划委员会", "审查评估本行政区域内城乡规划制定和修改工作中涉及的重大事项"⟩
theorem rule_2022ca70e534_7 (x : Record) :
    assess check_2022ca70e534_7 x = .missing ↔
      x.inScope check_2022ca70e534_7.office check_2022ca70e534_7.matter = .yes ∧
      allocation check_2022ca70e534_7 x = .yes ∧ x.performed check_2022ca70e534_7.office check_2022ca70e534_7.matter = .no :=
  missing_iff _ _
example : tests check_2022ca70e534_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第六条（节选）　县级以上人民政府城市公园和广场主管部门负责统筹本级城市公园和广场的建设指导与监督管理。
直接负责事项
-/
def check_04dc8b47d38f_6 : Rule := ⟨.direct, "县级以上人民政府城市公园和广场主管部门", "统筹本级城市公园和广场的建设指导与监督管理"⟩
theorem rule_04dc8b47d38f_6 (x : Record) :
    assess check_04dc8b47d38f_6 x = .missing ↔
      x.inScope check_04dc8b47d38f_6.office check_04dc8b47d38f_6.matter = .yes ∧
      allocation check_04dc8b47d38f_6 x = .yes ∧ x.performed check_04dc8b47d38f_6.office check_04dc8b47d38f_6.matter = .no :=
  missing_iff _ _
example : tests check_04dc8b47d38f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第五条（节选）　县级以上人民政府城市园林绿化主管部门负责本行政区域内城市园林绿化的统筹协调和监督管理工作。
直接负责事项
-/
def check_5ffff0f50957_5 : Rule := ⟨.direct, "县级以上人民政府城市园林绿化主管部门", "本行政区域内城市园林绿化的统筹协调和监督管理工作"⟩
theorem rule_5ffff0f50957_5 (x : Record) :
    assess check_5ffff0f50957_5 x = .missing ↔
      x.inScope check_5ffff0f50957_5.office check_5ffff0f50957_5.matter = .yes ∧
      allocation check_5ffff0f50957_5 x = .yes ∧ x.performed check_5ffff0f50957_5.office check_5ffff0f50957_5.matter = .no :=
  missing_iff _ _
example : tests check_5ffff0f50957_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责海绵城市建设管理的综合协调、专项规划实施、技术指导、监督检查等工作。
直接负责事项
-/
def check_fa3347508eea_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "海绵城市建设管理的综合协调、专项规划实施、技术指导、监督检查等工作"⟩
theorem rule_fa3347508eea_5 (x : Record) :
    assess check_fa3347508eea_5 x = .missing ↔
      x.inScope check_fa3347508eea_5.office check_fa3347508eea_5.matter = .yes ∧
      allocation check_fa3347508eea_5 x = .yes ∧ x.performed check_fa3347508eea_5.office check_fa3347508eea_5.matter = .no :=
  missing_iff _ _
example : tests check_fa3347508eea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第七条（节选）　市人民政府有关行政主管部门在各自职责范围内指导、监督管委会做好风景名胜区保护、利用和管理工作。
职责分工事项
-/
def check_8682d7e20e7c_7 : Rule := ⟨.allocated, "市人民政府有关行政主管部门", "指导、监督管委会做好风景名胜区保护、利用和管理工作"⟩
theorem rule_8682d7e20e7c_7 (x : Record) :
    assess check_8682d7e20e7c_7 x = .missing ↔
      x.inScope check_8682d7e20e7c_7.office check_8682d7e20e7c_7.matter = .yes ∧
      allocation check_8682d7e20e7c_7 x = .yes ∧ x.performed check_8682d7e20e7c_7.office check_8682d7e20e7c_7.matter = .no :=
  missing_iff _ _
example : tests check_8682d7e20e7c_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第四条（节选）　市人民政府负责对织金古城的保护、管理和利用工作进行监督指导。
直接负责事项
-/
def check_3ce9f09745cc_4 : Rule := ⟨.direct, "市人民政府", "对织金古城的保护、管理和利用工作进行监督指导"⟩
theorem rule_3ce9f09745cc_4 (x : Record) :
    assess check_3ce9f09745cc_4 x = .missing ↔
      x.inScope check_3ce9f09745cc_4.office check_3ce9f09745cc_4.matter = .yes ∧
      allocation check_3ce9f09745cc_4 x = .yes ∧ x.performed check_3ce9f09745cc_4.office check_3ce9f09745cc_4.matter = .no :=
  missing_iff _ _
example : tests check_3ce9f09745cc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文节选
第五条（节选）　县级以上人民政府卫生健康主管部门负责组织、协调、考核评估、监督管理本行政区域内院前医疗急救相关工作。
直接负责事项
-/
def check_e99eeb57e1a8_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "组织、协调、考核评估、监督管理本行政区域内院前医疗急救相关工作"⟩
theorem rule_e99eeb57e1a8_5 (x : Record) :
    assess check_e99eeb57e1a8_5 x = .missing ↔
      x.inScope check_e99eeb57e1a8_5.office check_e99eeb57e1a8_5.matter = .yes ∧
      allocation check_e99eeb57e1a8_5 x = .yes ∧ x.performed check_e99eeb57e1a8_5.office check_e99eeb57e1a8_5.matter = .no :=
  missing_iff _ _
example : tests check_e99eeb57e1a8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第六条（节选）　赫章县人民政府发展改革、民族宗教、生态环境、水行政、自然资源和规划、综合行政执法等有关部门按照各自职责，共同做好景区的保护、管理和利用工作。
职责分工事项
-/
def check_cf28c853c3ef_6 : Rule := ⟨.allocated, "赫章县人民政府发展改革、民族宗教、生态环境、水行政、自然资源和规划、综合行政执法等有关部门", "共同做好景区的保护、管理和利用工作"⟩
theorem rule_cf28c853c3ef_6 (x : Record) :
    assess check_cf28c853c3ef_6 x = .missing ↔
      x.inScope check_cf28c853c3ef_6.office check_cf28c853c3ef_6.matter = .yes ∧
      allocation check_cf28c853c3ef_6 x = .yes ∧ x.performed check_cf28c853c3ef_6.office check_cf28c853c3ef_6.matter = .no :=
  missing_iff _ _
example : tests check_cf28c853c3ef_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
