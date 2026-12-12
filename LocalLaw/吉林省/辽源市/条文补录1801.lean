import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十条（节选）　市、县（区）人民政府应当根据农村的人口分布密度、自然环境、污水产生规模，科学规划建设农村生活污水收集、处理设施。
根据实际情况办理
-/
def check_b3804afb5945_20 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据农村的人口分布密度、自然环境、污水产生规模", "科学规划建设农村生活污水收集、处理设施"⟩
theorem rule_b3804afb5945_20 (e : Evidence) :
    review check_b3804afb5945_20 e = .missing ↔ gap check_b3804afb5945_20 e :=
  gap_iff check_b3804afb5945_20 e
example : tests check_b3804afb5945_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第六条（节选）　市、县（区）人民政府应当依据自然条件和经济发展水平，建立冰雪产业发展监督与评估机制，
根据实际情况办理
-/
def check_da4e42fac18c_6 : Rule := ⟨"市、县（区）人民政府", .circumstance, "依据自然条件和经济发展水平", "建立冰雪产业发展监督与评估机制"⟩
theorem rule_da4e42fac18c_6 (e : Evidence) :
    review check_da4e42fac18c_6 e = .missing ↔ gap check_da4e42fac18c_6 e :=
  gap_iff check_da4e42fac18c_6 e
example : tests check_da4e42fac18c_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十四条（节选）　市、县（区）人民政府应当根据区域冰雪资源特点，推进冰雪旅游与乡村旅游、生态旅游、文化遗产旅游、民俗史迹旅游、休闲度假旅游等相互融合，
根据实际情况办理
-/
def check_da4e42fac18c_14 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据区域冰雪资源特点", "推进冰雪旅游与乡村旅游、生态旅游、文化遗产旅游、民俗史迹旅游、休闲度假旅游等相互融合"⟩
theorem rule_da4e42fac18c_14 (e : Evidence) :
    review check_da4e42fac18c_14 e = .missing ↔ gap check_da4e42fac18c_14 e :=
  gap_iff check_da4e42fac18c_14 e
example : tests check_da4e42fac18c_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十三条（节选）　热电联产企业应当按照以热定电的原则，合理制定供热期热电联产机组的电力生产、供应计划，
依明示要求办理
-/
def check_8899824e13c3_13 : Rule := ⟨"热电联产企业", .instruction, "按照以热定电的原则", "合理制定供热期热电联产机组的电力生产、供应计划"⟩
theorem rule_8899824e13c3_13 (e : Evidence) :
    review check_8899824e13c3_13 e = .missing ↔ gap check_8899824e13c3_13 e :=
  gap_iff check_8899824e13c3_13 e
example : tests check_8899824e13c3_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十七条（节选）　市城市供热主管部门应当根据城市供热专项规划确定供热方案，明确建设项目的供热方式及热源等。
依明示要求办理
-/
def check_8899824e13c3_17 : Rule := ⟨"市城市供热主管部门", .instruction, "根据城市供热专项规划确定供热方案", "明确建设项目的供热方式及热源等"⟩
theorem rule_8899824e13c3_17 (e : Evidence) :
    review check_8899824e13c3_17 e = .missing ↔ gap check_8899824e13c3_17 e :=
  gap_iff check_8899824e13c3_17 e
example : tests check_8899824e13c3_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第五十条（节选）　市、区人民政府、开发区管委会应当按照国家、省有关规定，组织有关部门制定供热突发事件应急预案。
依明示要求办理
-/
def check_8899824e13c3_50 : Rule := ⟨"市、区人民政府、开发区管委会", .instruction, "按照国家、省有关规定", "组织有关部门制定供热突发事件应急预案"⟩
theorem rule_8899824e13c3_50 (e : Evidence) :
    review check_8899824e13c3_50 e = .missing ↔ gap check_8899824e13c3_50 e :=
  gap_iff check_8899824e13c3_50 e
example : tests check_8899824e13c3_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第六条（节选）　室外公共体育设施的数量、种类、规模以及布局，应当结合环境条件、人口结构和体育健身需求，统筹兼顾，
结合特定情况办理
-/
def check_bb748823ec89_6 : Rule := ⟨"室外公共体育设施的数量、种类、规模以及布局，", .consider, "结合环境条件、人口结构和体育健身需求", "统筹兼顾"⟩
theorem rule_bb748823ec89_6 (e : Evidence) :
    review check_bb748823ec89_6 e = .missing ↔ gap check_bb748823ec89_6 e :=
  gap_iff check_bb748823ec89_6 e
example : tests check_bb748823ec89_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第十二条（节选）　农作物秸秆应当按照乡镇人民政府和村民委员会的要求，收集堆放在指定的地点，
依明示要求办理
-/
def check_5e7102f40bf4_12 : Rule := ⟨"农作物秸秆", .instruction, "按照乡镇人民政府和村民委员会的要求", "收集堆放在指定的地点"⟩
theorem rule_5e7102f40bf4_12 (e : Evidence) :
    review check_5e7102f40bf4_12 e = .missing ↔ gap check_5e7102f40bf4_12 e :=
  gap_iff check_5e7102f40bf4_12 e
example : tests check_5e7102f40bf4_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三十条（节选）　保护责任人应当按照规定，加强煤矿文化遗产火源、电源的管理，
依明示要求办理
-/
def check_734a06b70d45_30 : Rule := ⟨"保护责任人", .instruction, "按照规定", "加强煤矿文化遗产火源、电源的管理"⟩
theorem rule_734a06b70d45_30 (e : Evidence) :
    review check_734a06b70d45_30 e = .missing ↔ gap check_734a06b70d45_30 e :=
  gap_iff check_734a06b70d45_30 e
example : tests check_734a06b70d45_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
