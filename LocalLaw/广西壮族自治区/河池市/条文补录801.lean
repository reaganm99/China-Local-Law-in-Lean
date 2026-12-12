import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第四条（节选）　市容环境卫生主管部门负责建筑垃圾监督管理工作。
直接负责事项
-/
def check_409349986b61_4 : Rule := ⟨.direct, "市容环境卫生主管部门", "建筑垃圾监督管理工作"⟩
theorem rule_409349986b61_4 (x : Record) :
    assess check_409349986b61_4 x = .missing ↔
      x.inScope check_409349986b61_4.office check_409349986b61_4.matter = .yes ∧
      allocation check_409349986b61_4 x = .yes ∧ x.performed check_409349986b61_4.office check_409349986b61_4.matter = .no :=
  missing_iff _ _
example : tests check_409349986b61_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第六条（节选）　市、县（区）工信、公安、财政、自然资源、住房城乡建设、交通运输、农业农村、林业、卫生健康、市场监督管理等有关部门按照各自职责负责天然优质饮用水资源环境保护、开发、利用、服务及其监督管理工作。
职责分工事项
-/
def check_74554da5cc20_6 : Rule := ⟨.allocated, "市、县（区）工信、公安、财政、自然资源、住房城乡建设、交通运输、农业农村、林业、卫生健康、市场监督管理等有关部门", "负责天然优质饮用水资源环境保护、开发、利用、服务及其监督管理工作"⟩
theorem rule_74554da5cc20_6 (x : Record) :
    assess check_74554da5cc20_6 x = .missing ↔
      x.inScope check_74554da5cc20_6.office check_74554da5cc20_6.matter = .yes ∧
      allocation check_74554da5cc20_6 x = .yes ∧ x.performed check_74554da5cc20_6.office check_74554da5cc20_6.matter = .no :=
  missing_iff _ _
example : tests check_74554da5cc20_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第五条（节选）　市、县（区）人民政府发展改革主管部门负责城市停车设施政策拟定和收费价格管理等工作。
直接负责事项
-/
def check_73ed7a73f7ae_5 : Rule := ⟨.direct, "市、县（区）人民政府发展改革主管部门", "城市停车设施政策拟定和收费价格管理等工作"⟩
theorem rule_73ed7a73f7ae_5 (x : Record) :
    assess check_73ed7a73f7ae_5 x = .missing ↔
      x.inScope check_73ed7a73f7ae_5.office check_73ed7a73f7ae_5.matter = .yes ∧
      allocation check_73ed7a73f7ae_5 x = .yes ∧ x.performed check_73ed7a73f7ae_5.office check_73ed7a73f7ae_5.matter = .no :=
  missing_iff _ _
example : tests check_73ed7a73f7ae_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第七条（节选）　市、县（区）人民政府有关部门应当在各自职责范围内加强对民间传世铜鼓的保护、利用和监督管理。
职责分工事项
-/
def check_f16056c8603f_7 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "加强对民间传世铜鼓的保护、利用和监督管理"⟩
theorem rule_f16056c8603f_7 (x : Record) :
    assess check_f16056c8603f_7 x = .missing ↔
      x.inScope check_f16056c8603f_7.office check_f16056c8603f_7.matter = .yes ∧
      allocation check_f16056c8603f_7 x = .yes ∧ x.performed check_f16056c8603f_7.office check_f16056c8603f_7.matter = .no :=
  missing_iff _ _
example : tests check_f16056c8603f_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第四条（节选）　市人民政府生态环境主管部门及其派出机构负责秸秆露天焚烧的统一监督管理以及区域联防联控工作。
直接负责事项
-/
def check_fff945b99c09_4 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "秸秆露天焚烧的统一监督管理以及区域联防联控工作"⟩
theorem rule_fff945b99c09_4 (x : Record) :
    assess check_fff945b99c09_4 x = .missing ↔
      x.inScope check_fff945b99c09_4.office check_fff945b99c09_4.matter = .yes ∧
      allocation check_fff945b99c09_4 x = .yes ∧ x.performed check_fff945b99c09_4.office check_fff945b99c09_4.matter = .no :=
  missing_iff _ _
example : tests check_fff945b99c09_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六十五条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编工作。
直接负责事项
-/
def check_905f717b5231_65 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编工作"⟩
theorem rule_905f717b5231_65 (x : Record) :
    assess check_905f717b5231_65 x = .missing ↔
      x.inScope check_905f717b5231_65.office check_905f717b5231_65.matter = .yes ∧
      allocation check_905f717b5231_65 x = .yes ∧ x.performed check_905f717b5231_65.office check_905f717b5231_65.matter = .no :=
  missing_iff _ _
example : tests check_905f717b5231_65 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第六条（节选）　乡（镇）人民政府负责乡、村庄规划区内违法建设的防控和查处工作。
直接负责事项
-/
def check_1160d2022599_6 : Rule := ⟨.direct, "乡（镇）人民政府", "乡、村庄规划区内违法建设的防控和查处工作"⟩
theorem rule_1160d2022599_6 (x : Record) :
    assess check_1160d2022599_6 x = .missing ↔
      x.inScope check_1160d2022599_6.office check_1160d2022599_6.matter = .yes ∧
      allocation check_1160d2022599_6 x = .yes ∧ x.performed check_1160d2022599_6.office check_1160d2022599_6.matter = .no :=
  missing_iff _ _
example : tests check_1160d2022599_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第七条（节选）　市、县（区）人民政府文化主管部门负责本行政区域内非物质文化遗产保护、保存工作。
直接负责事项
-/
def check_7554250bfca3_7 : Rule := ⟨.direct, "市、县（区）人民政府文化主管部门", "本行政区域内非物质文化遗产保护、保存工作"⟩
theorem rule_7554250bfca3_7 (x : Record) :
    assess check_7554250bfca3_7 x = .missing ↔
      x.inScope check_7554250bfca3_7.office check_7554250bfca3_7.matter = .yes ∧
      allocation check_7554250bfca3_7 x = .yes ∧ x.performed check_7554250bfca3_7.office check_7554250bfca3_7.matter = .no :=
  missing_iff _ _
example : tests check_7554250bfca3_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
