import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十五条（节选）　常务委员会法制工作机构负责地方性法规报批、公布和备案的具体工作。
直接负责事项
-/
def check_e95efa563557_55 : Rule := ⟨.direct, "常务委员会法制工作机构", "地方性法规报批、公布和备案的具体工作"⟩
theorem rule_e95efa563557_55 (x : Record) :
    assess check_e95efa563557_55 x = .missing ↔
      x.inScope check_e95efa563557_55.office check_e95efa563557_55.matter = .yes ∧
      allocation check_e95efa563557_55 x = .yes ∧ x.performed check_e95efa563557_55.office check_e95efa563557_55.matter = .no :=
  missing_iff _ _
example : tests check_e95efa563557_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第五条（节选）　市、县（市）区政府住建部门负责城市二次供水的管理工作。
直接负责事项
-/
def check_8bd34c755d81_5 : Rule := ⟨.direct, "市、县（市）区政府住建部门", "城市二次供水的管理工作"⟩
theorem rule_8bd34c755d81_5 (x : Record) :
    assess check_8bd34c755d81_5 x = .missing ↔
      x.inScope check_8bd34c755d81_5.office check_8bd34c755d81_5.matter = .yes ∧
      allocation check_8bd34c755d81_5 x = .yes ∧ x.performed check_8bd34c755d81_5.office check_8bd34c755d81_5.matter = .no :=
  missing_iff _ _
example : tests check_8bd34c755d81_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第四条（节选）　城市管理综合执法、发改、公安、财政、自然资源和规划、生态环境、水务、文体广电和旅游、应急管理、市场监督管理等有关部门按照各自职责，做好公园的相关工作。
职责分工事项
-/
def check_88088082a1b0_4 : Rule := ⟨.allocated, "城市管理综合执法、发改、公安、财政、自然资源和规划、生态环境、水务、文体广电和旅游、应急管理、市场监督管理等有关部门", "做好公园的相关工作"⟩
theorem rule_88088082a1b0_4 (x : Record) :
    assess check_88088082a1b0_4 x = .missing ↔
      x.inScope check_88088082a1b0_4.office check_88088082a1b0_4.matter = .yes ∧
      allocation check_88088082a1b0_4 x = .yes ∧ x.performed check_88088082a1b0_4.office check_88088082a1b0_4.matter = .no :=
  missing_iff _ _
example : tests check_88088082a1b0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第五条（节选）　县（市、区）城市管理行政主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_d944cdefc289_5 : Rule := ⟨.direct, "县（市、区）城市管理行政主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_d944cdefc289_5 (x : Record) :
    assess check_d944cdefc289_5 x = .missing ↔
      x.inScope check_d944cdefc289_5.office check_d944cdefc289_5.matter = .yes ∧
      allocation check_d944cdefc289_5 x = .yes ∧ x.performed check_d944cdefc289_5.office check_d944cdefc289_5.matter = .no :=
  missing_iff _ _
example : tests check_d944cdefc289_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第五条（节选）　市场监督管理、城市管理综合执法、公安、消防救援、林业和草原等部门按照各自职责做好文明祭祀的相关工作。
职责分工事项
-/
def check_9d5192c0df9d_5 : Rule := ⟨.allocated, "市场监督管理、城市管理综合执法、公安、消防救援、林业和草原等部门", "做好文明祭祀的相关工作"⟩
theorem rule_9d5192c0df9d_5 (x : Record) :
    assess check_9d5192c0df9d_5 x = .missing ↔
      x.inScope check_9d5192c0df9d_5.office check_9d5192c0df9d_5.matter = .yes ∧
      allocation check_9d5192c0df9d_5 x = .yes ∧ x.performed check_9d5192c0df9d_5.office check_9d5192c0df9d_5.matter = .no :=
  missing_iff _ _
example : tests check_9d5192c0df9d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第五条（节选）　市气象主管机构负责组织管理和指导监督全市的防御雷电灾害工作。
直接负责事项
-/
def check_b8e60fc5a8aa_5 : Rule := ⟨.direct, "市气象主管机构", "组织管理和指导监督全市的防御雷电灾害工作"⟩
theorem rule_b8e60fc5a8aa_5 (x : Record) :
    assess check_b8e60fc5a8aa_5 x = .missing ↔
      x.inScope check_b8e60fc5a8aa_5.office check_b8e60fc5a8aa_5.matter = .yes ∧
      allocation check_b8e60fc5a8aa_5 x = .yes ∧ x.performed check_b8e60fc5a8aa_5.office check_b8e60fc5a8aa_5.matter = .no :=
  missing_iff _ _
example : tests check_b8e60fc5a8aa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
