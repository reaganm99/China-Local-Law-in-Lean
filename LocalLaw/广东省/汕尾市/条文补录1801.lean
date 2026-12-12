import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十三条（节选）　市、城区人民政府应当根据品清湖底泥淤积情况，统筹相关资金，
根据实际情况办理
-/
def check_413127287423_13 : Rule := ⟨"市、城区人民政府", .circumstance, "根据品清湖底泥淤积情况", "统筹相关资金"⟩
theorem rule_413127287423_13 (e : Evidence) :
    review check_413127287423_13 e = .missing ↔ gap check_413127287423_13 e :=
  gap_iff check_413127287423_13 e
example : tests check_413127287423_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十三条（节选）　市市容和环境卫生主管部门应当根据生活垃圾分类标准，制定公布生活垃圾分类指导目录，
依明示要求办理
-/
def check_6bcbf1f710e4_13 : Rule := ⟨"市市容和环境卫生主管部门", .instruction, "根据生活垃圾分类标准", "制定公布生活垃圾分类指导目录"⟩
theorem rule_6bcbf1f710e4_13 (e : Evidence) :
    review check_6bcbf1f710e4_13 e = .missing ↔ gap check_6bcbf1f710e4_13 e :=
  gap_iff check_6bcbf1f710e4_13 e
example : tests check_6bcbf1f710e4_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第三十五条（节选）　新区开发、旧区改造以及新建住宅小区等综合开发建设，应当按照环境卫生设施专项规划，制定环境卫生设施配套建设的设计方案。
依明示要求办理
-/
def check_54e14f82404f_35 : Rule := ⟨"新区开发、旧区改造以及新建住宅小区等综合开发建设，", .instruction, "按照环境卫生设施专项规划", "制定环境卫生设施配套建设的设计方案"⟩
theorem rule_54e14f82404f_35 (e : Evidence) :
    review check_54e14f82404f_35 e = .missing ↔ gap check_54e14f82404f_35 e :=
  gap_iff check_54e14f82404f_35 e
example : tests check_54e14f82404f_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第七条（节选）　市、县级城市管理行政主管部门和有关部门应当依据国土空间总体规划和实际需要，组织编制综合交通、海绵城市、排水防涝、污水处理、地下管线、园林绿化、停车设施、岸线沙滩等专项规划，
根据实际情况办理
-/
def check_a24f30ef88c4_7 : Rule := ⟨"市、县级城市管理行政主管部门和有关部门", .circumstance, "依据国土空间总体规划和实际需要", "组织编制综合交通、海绵城市、排水防涝、污水处理、地下管线、园林绿化、停车设施、岸线沙滩等专项规划"⟩
theorem rule_a24f30ef88c4_7 (e : Evidence) :
    review check_a24f30ef88c4_7 e = .missing ↔ gap check_a24f30ef88c4_7 e :=
  gap_iff check_a24f30ef88c4_7 e
example : tests check_a24f30ef88c4_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第十八条（节选）　市、县级人民政府应当按照城镇排水与污水处理规划和年度建设改造计划，统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等公共排水与污水处理设施的建设和改造。
依明示要求办理
-/
def check_a24f30ef88c4_18 : Rule := ⟨"市、县级人民政府", .instruction, "按照城镇排水与污水处理规划和年度建设改造计划", "统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等公共排水与污水处理设施的建设和改造"⟩
theorem rule_a24f30ef88c4_18 (e : Evidence) :
    review check_a24f30ef88c4_18 e = .missing ↔ gap check_a24f30ef88c4_18 e :=
  gap_iff check_a24f30ef88c4_18 e
example : tests check_a24f30ef88c4_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第七条（节选）　工会、共青团、妇联、残联、工商联、侨联、法学会等群团组织应当结合行业特点和特定群体的需求，发挥各自的组织优势，
结合特定情况办理
-/
def check_9cb46f0e8a75_7 : Rule := ⟨"工会、共青团、妇联、残联、工商联、侨联、法学会等群团组织", .consider, "结合行业特点和特定群体的需求", "发挥各自的组织优势"⟩
theorem rule_9cb46f0e8a75_7 (e : Evidence) :
    review check_9cb46f0e8a75_7 e = .missing ↔ gap check_9cb46f0e8a75_7 e :=
  gap_iff check_9cb46f0e8a75_7 e
example : tests check_9cb46f0e8a75_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
