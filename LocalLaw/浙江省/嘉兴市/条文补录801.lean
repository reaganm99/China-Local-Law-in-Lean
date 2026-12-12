import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第五条（节选）　市、县（市、区）建设主管部门负责本辖区内物业管理活动的监督管理工作。
直接负责事项
-/
def check_1a4ffbbdf7ea_5 : Rule := ⟨.direct, "市、县（市、区）建设主管部门", "本辖区内物业管理活动的监督管理工作"⟩
theorem rule_1a4ffbbdf7ea_5 (x : Record) :
    assess check_1a4ffbbdf7ea_5 x = .missing ↔
      x.inScope check_1a4ffbbdf7ea_5.office check_1a4ffbbdf7ea_5.matter = .yes ∧
      allocation check_1a4ffbbdf7ea_5 x = .yes ∧ x.performed check_1a4ffbbdf7ea_5.office check_1a4ffbbdf7ea_5.matter = .no :=
  missing_iff _ _
example : tests check_1a4ffbbdf7ea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第四条（节选）　市、县（市、区）体育主管部门负责本辖区内的全民健身工作。
直接负责事项
-/
def check_fa5b38d0eb39_4 : Rule := ⟨.direct, "市、县（市、区）体育主管部门", "本辖区内的全民健身工作"⟩
theorem rule_fa5b38d0eb39_4 (x : Record) :
    assess check_fa5b38d0eb39_4 x = .missing ↔
      x.inScope check_fa5b38d0eb39_4.office check_fa5b38d0eb39_4.matter = .yes ∧
      allocation check_fa5b38d0eb39_4 x = .yes ∧ x.performed check_fa5b38d0eb39_4.office check_fa5b38d0eb39_4.matter = .no :=
  missing_iff _ _
example : tests check_fa5b38d0eb39_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第四条（节选）　市、县（市、区）文化主管部门负责本辖区内的公共文化服务均衡发展促进工作。
直接负责事项
-/
def check_261dd8764af0_4 : Rule := ⟨.direct, "市、县（市、区）文化主管部门", "本辖区内的公共文化服务均衡发展促进工作"⟩
theorem rule_261dd8764af0_4 (x : Record) :
    assess check_261dd8764af0_4 x = .missing ↔
      x.inScope check_261dd8764af0_4.office check_261dd8764af0_4.matter = .yes ∧
      allocation check_261dd8764af0_4 x = .yes ∧ x.performed check_261dd8764af0_4.office check_261dd8764af0_4.matter = .no :=
  missing_iff _ _
example : tests check_261dd8764af0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第五条（节选）　南湖区综合行政执法机构负责南湖保护的执法巡查和行政处罚工作。
直接负责事项
-/
def check_44e3c0022ed4_5 : Rule := ⟨.direct, "南湖区综合行政执法机构", "南湖保护的执法巡查和行政处罚工作"⟩
theorem rule_44e3c0022ed4_5 (x : Record) :
    assess check_44e3c0022ed4_5 x = .missing ↔
      x.inScope check_44e3c0022ed4_5.office check_44e3c0022ed4_5.matter = .yes ∧
      allocation check_44e3c0022ed4_5 x = .yes ∧ x.performed check_44e3c0022ed4_5.office check_44e3c0022ed4_5.matter = .no :=
  missing_iff _ _
example : tests check_44e3c0022ed4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文节选
第四条（节选）　其他有关部门按照各自职责做好危险化学品安全管理的相关工作。
职责分工事项
-/
def check_7077e3a24dc4_4 : Rule := ⟨.allocated, "其他有关部门", "做好危险化学品安全管理的相关工作"⟩
theorem rule_7077e3a24dc4_4 (x : Record) :
    assess check_7077e3a24dc4_4 x = .missing ↔
      x.inScope check_7077e3a24dc4_4.office check_7077e3a24dc4_4.matter = .yes ∧
      allocation check_7077e3a24dc4_4 x = .yes ∧ x.performed check_7077e3a24dc4_4.office check_7077e3a24dc4_4.matter = .no :=
  missing_iff _ _
example : tests check_7077e3a24dc4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第三条（节选）　市、县（市、区）建设主管部门负责本辖区内的绿化工作。
直接负责事项
-/
def check_410af4dcbffe_3 : Rule := ⟨.direct, "市、县（市、区）建设主管部门", "本辖区内的绿化工作"⟩
theorem rule_410af4dcbffe_3 (x : Record) :
    assess check_410af4dcbffe_3 x = .missing ↔
      x.inScope check_410af4dcbffe_3.office check_410af4dcbffe_3.matter = .yes ∧
      allocation check_410af4dcbffe_3 x = .yes ∧ x.performed check_410af4dcbffe_3.office check_410af4dcbffe_3.matter = .no :=
  missing_iff _ _
example : tests check_410af4dcbffe_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第五条（节选）　发展和改革、教育、公安、财政、国土资源、环境保护、城乡规划、交通运输、水利、农业、文化、旅游、综合执法、气象等有关部门应当按照各自职责，协同做好大运河遗产保护工作。
职责分工事项
-/
def check_0731239c3c7e_5 : Rule := ⟨.allocated, "发展和改革、教育、公安、财政、国土资源、环境保护、城乡规划、交通运输、水利、农业、文化、旅游、综合执法、气象等有关部门", "协同做好大运河遗产保护工作"⟩
theorem rule_0731239c3c7e_5 (x : Record) :
    assess check_0731239c3c7e_5 x = .missing ↔
      x.inScope check_0731239c3c7e_5.office check_0731239c3c7e_5.matter = .yes ∧
      allocation check_0731239c3c7e_5 x = .yes ∧ x.performed check_0731239c3c7e_5.office check_0731239c3c7e_5.matter = .no :=
  missing_iff _ _
example : tests check_0731239c3c7e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第五条（节选）　公安机关交通管理部门负责智能网联车辆道路交通安全管理工作。
直接负责事项
-/
def check_2a059e1b9798_5 : Rule := ⟨.direct, "公安机关交通管理部门", "智能网联车辆道路交通安全管理工作"⟩
theorem rule_2a059e1b9798_5 (x : Record) :
    assess check_2a059e1b9798_5 x = .missing ↔
      x.inScope check_2a059e1b9798_5.office check_2a059e1b9798_5.matter = .yes ∧
      allocation check_2a059e1b9798_5 x = .yes ∧ x.performed check_2a059e1b9798_5.office check_2a059e1b9798_5.matter = .no :=
  missing_iff _ _
example : tests check_2a059e1b9798_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第五条（节选）　公安机关交通管理部门负责城市道路停车泊位的设置、使用和管理工作。
直接负责事项
-/
def check_b6589fee1801_5 : Rule := ⟨.direct, "公安机关交通管理部门", "城市道路停车泊位的设置、使用和管理工作"⟩
theorem rule_b6589fee1801_5 (x : Record) :
    assess check_b6589fee1801_5 x = .missing ↔
      x.inScope check_b6589fee1801_5.office check_b6589fee1801_5.matter = .yes ∧
      allocation check_b6589fee1801_5 x = .yes ∧ x.performed check_b6589fee1801_5.office check_b6589fee1801_5.matter = .no :=
  missing_iff _ _
example : tests check_b6589fee1801_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第五条（节选）　市、县（市、区）人民政府环境保护主管部门负责本行政区域内秸秆露天禁烧的监督管理工作。
直接负责事项
-/
def check_29dd184984ab_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境保护主管部门", "本行政区域内秸秆露天禁烧的监督管理工作"⟩
theorem rule_29dd184984ab_5 (x : Record) :
    assess check_29dd184984ab_5 x = .missing ↔
      x.inScope check_29dd184984ab_5.office check_29dd184984ab_5.matter = .yes ∧
      allocation check_29dd184984ab_5 x = .yes ∧ x.performed check_29dd184984ab_5.office check_29dd184984ab_5.matter = .no :=
  missing_iff _ _
example : tests check_29dd184984ab_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第三条（节选）　生态环境部门负责餐饮业油烟污染防治的统一监督管理。
直接负责事项
-/
def check_b6c7f9a13011_3 : Rule := ⟨.direct, "生态环境部门", "餐饮业油烟污染防治的统一监督管理"⟩
theorem rule_b6c7f9a13011_3 (x : Record) :
    assess check_b6c7f9a13011_3 x = .missing ↔
      x.inScope check_b6c7f9a13011_3.office check_b6c7f9a13011_3.matter = .yes ∧
      allocation check_b6c7f9a13011_3 x = .yes ∧ x.performed check_b6c7f9a13011_3.office check_b6c7f9a13011_3.matter = .no :=
  missing_iff _ _
example : tests check_b6c7f9a13011_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
