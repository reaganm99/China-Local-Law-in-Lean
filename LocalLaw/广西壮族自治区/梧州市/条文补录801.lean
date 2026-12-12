import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第六条（节选）　市发展和改革、土地、建设、公安机关交通管理、城市管理、交通运输、财政、工商、人防、价格、消防等部门在各自职责范围内，协同做好停车场规划、建设、使用和管理的相关工作。
职责分工事项
-/
def check_7425016024ba_6 : Rule := ⟨.allocated, "市发展和改革、土地、建设、公安机关交通管理、城市管理、交通运输、财政、工商、人防、价格、消防等部门", "协同做好停车场规划、建设、使用和管理的相关工作"⟩
theorem rule_7425016024ba_6 (x : Record) :
    assess check_7425016024ba_6 x = .missing ↔
      x.inScope check_7425016024ba_6.office check_7425016024ba_6.matter = .yes ∧
      allocation check_7425016024ba_6 x = .yes ∧ x.performed check_7425016024ba_6.office check_7425016024ba_6.matter = .no :=
  missing_iff _ _
example : tests check_7425016024ba_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第五条（节选）　县（市、区）人民政府市容和环境卫生行政主管部门负责本行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_51a243f639ad_5 : Rule := ⟨.direct, "县（市、区）人民政府市容和环境卫生行政主管部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_51a243f639ad_5 (x : Record) :
    assess check_51a243f639ad_5 x = .missing ↔
      x.inScope check_51a243f639ad_5.office check_51a243f639ad_5.matter = .yes ∧
      allocation check_51a243f639ad_5 x = .yes ∧ x.performed check_51a243f639ad_5.office check_51a243f639ad_5.matter = .no :=
  missing_iff _ _
example : tests check_51a243f639ad_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第五条（节选）　生态环境主管部门负责对宝石加工环境污染防治工作实施统一监督管理。
直接负责事项
-/
def check_eced47e0f1b6_5 : Rule := ⟨.direct, "生态环境主管部门", "对宝石加工环境污染防治工作实施统一监督管理"⟩
theorem rule_eced47e0f1b6_5 (x : Record) :
    assess check_eced47e0f1b6_5 x = .missing ↔
      x.inScope check_eced47e0f1b6_5.office check_eced47e0f1b6_5.matter = .yes ∧
      allocation check_eced47e0f1b6_5 x = .yes ∧ x.performed check_eced47e0f1b6_5.office check_eced47e0f1b6_5.matter = .no :=
  missing_iff _ _
example : tests check_eced47e0f1b6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第五条（节选）　市、县（市、区）人民政府文化和旅游主管部门负责本行政区域内文化旅游发展的统筹协调、服务保障和监督管理等工作。
直接负责事项
-/
def check_45404e6a94eb_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游主管部门", "本行政区域内文化旅游发展的统筹协调、服务保障和监督管理等工作"⟩
theorem rule_45404e6a94eb_5 (x : Record) :
    assess check_45404e6a94eb_5 x = .missing ↔
      x.inScope check_45404e6a94eb_5.office check_45404e6a94eb_5.matter = .yes ∧
      allocation check_45404e6a94eb_5 x = .yes ∧ x.performed check_45404e6a94eb_5.office check_45404e6a94eb_5.matter = .no :=
  missing_iff _ _
example : tests check_45404e6a94eb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第四条（节选）　公安机关负责烟花爆竹燃放的监督管理工作。
直接负责事项
-/
def check_01eec95bb12e_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的监督管理工作"⟩
theorem rule_01eec95bb12e_4 (x : Record) :
    assess check_01eec95bb12e_4 x = .missing ↔
      x.inScope check_01eec95bb12e_4.office check_01eec95bb12e_4.matter = .yes ∧
      allocation check_01eec95bb12e_4 x = .yes ∧ x.performed check_01eec95bb12e_4.office check_01eec95bb12e_4.matter = .no :=
  missing_iff _ _
example : tests check_01eec95bb12e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第四条（节选）　自然资源、住房和城乡建设、城市管理监督、市场监督、公安、工业和信息化、交通运输等其他相关部门应当在各自职责范围内做好电动车停放、充电消防安全管理工作。
职责分工事项
-/
def check_7bceff74030e_4 : Rule := ⟨.allocated, "自然资源、住房和城乡建设、城市管理监督、市场监督、公安、工业和信息化、交通运输等其他相关部门", "做好电动车停放、充电消防安全管理工作"⟩
theorem rule_7bceff74030e_4 (x : Record) :
    assess check_7bceff74030e_4 x = .missing ↔
      x.inScope check_7bceff74030e_4.office check_7bceff74030e_4.matter = .yes ∧
      allocation check_7bceff74030e_4 x = .yes ∧ x.performed check_7bceff74030e_4.office check_7bceff74030e_4.matter = .no :=
  missing_iff _ _
example : tests check_7bceff74030e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十六条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编等工作。
直接负责事项
-/
def check_611093d40eb6_66 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编等工作"⟩
theorem rule_611093d40eb6_66 (x : Record) :
    assess check_611093d40eb6_66 x = .missing ↔
      x.inScope check_611093d40eb6_66.office check_611093d40eb6_66.matter = .yes ∧
      allocation check_611093d40eb6_66 x = .yes ∧ x.performed check_611093d40eb6_66.office check_611093d40eb6_66.matter = .no :=
  missing_iff _ _
example : tests check_611093d40eb6_66 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
