import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第五条（节选）　市、县（区）文化和旅游主管部门负责本行政区域全域旅游的统筹协调、规划编制、产业促进、形象推广、行业指导、公共服务和监督管理等工作。
直接负责事项
-/
def check_f15b0f499e32_5 : Rule := ⟨.direct, "市、县（区）文化和旅游主管部门", "本行政区域全域旅游的统筹协调、规划编制、产业促进、形象推广、行业指导、公共服务和监督管理等工作"⟩
theorem rule_f15b0f499e32_5 (x : Record) :
    assess check_f15b0f499e32_5 x = .missing ↔
      x.inScope check_f15b0f499e32_5.office check_f15b0f499e32_5.matter = .yes ∧
      allocation check_f15b0f499e32_5 x = .yes ∧ x.performed check_f15b0f499e32_5.office check_f15b0f499e32_5.matter = .no :=
  missing_iff _ _
example : tests check_f15b0f499e32_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第六条（节选）　市、县（区）住房和城乡建设行政主管部门负责古村落内的建设行为的监督管理。
直接负责事项
-/
def check_726544264685_6 : Rule := ⟨.direct, "市、县（区）住房和城乡建设行政主管部门", "古村落内的建设行为的监督管理"⟩
theorem rule_726544264685_6 (x : Record) :
    assess check_726544264685_6 x = .missing ↔
      x.inScope check_726544264685_6.office check_726544264685_6.matter = .yes ∧
      allocation check_726544264685_6 x = .yes ∧ x.performed check_726544264685_6.office check_726544264685_6.matter = .no :=
  missing_iff _ _
example : tests check_726544264685_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第八条（节选）　市、县（区）人民政府有关部门应当按照各自职责，依法做好城乡规划管理的相关工作。
职责分工事项
-/
def check_e7117aa80d4e_8 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "依法做好城乡规划管理的相关工作"⟩
theorem rule_e7117aa80d4e_8 (x : Record) :
    assess check_e7117aa80d4e_8 x = .missing ↔
      x.inScope check_e7117aa80d4e_8.office check_e7117aa80d4e_8.matter = .yes ∧
      allocation check_e7117aa80d4e_8 x = .yes ∧ x.performed check_e7117aa80d4e_8.office check_e7117aa80d4e_8.matter = .no :=
  missing_iff _ _
example : tests check_e7117aa80d4e_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三条（节选）　市、县（区）城市供水主管部门负责本行政区域内供水用水管理和监督工作。
直接负责事项
-/
def check_5dca7e863091_3 : Rule := ⟨.direct, "市、县（区）城市供水主管部门", "本行政区域内供水用水管理和监督工作"⟩
theorem rule_5dca7e863091_3 (x : Record) :
    assess check_5dca7e863091_3 x = .missing ↔
      x.inScope check_5dca7e863091_3.office check_5dca7e863091_3.matter = .yes ∧
      allocation check_5dca7e863091_3 x = .yes ∧ x.performed check_5dca7e863091_3.office check_5dca7e863091_3.matter = .no :=
  missing_iff _ _
example : tests check_5dca7e863091_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第六条（节选）　市人民政府城市管理主管部门负责指导、协调和监督本市市政公用设施和市容环境卫生管理工作；
直接负责事项
-/
def check_4cba56d63f79_6 : Rule := ⟨.direct, "市人民政府城市管理主管部门", "指导、协调和监督本市市政公用设施和市容环境卫生管理工作"⟩
theorem rule_4cba56d63f79_6 (x : Record) :
    assess check_4cba56d63f79_6 x = .missing ↔
      x.inScope check_4cba56d63f79_6.office check_4cba56d63f79_6.matter = .yes ∧
      allocation check_4cba56d63f79_6 x = .yes ∧ x.performed check_4cba56d63f79_6.office check_4cba56d63f79_6.matter = .no :=
  missing_iff _ _
example : tests check_4cba56d63f79_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第四条（节选）　市场监督管理、生态环境、商务、公安等部门应当按照各自职责做好塑料购物袋管理工作。
职责分工事项
-/
def check_2d1ca9f2a705_4 : Rule := ⟨.allocated, "市场监督管理、生态环境、商务、公安等部门", "做好塑料购物袋管理工作"⟩
theorem rule_2d1ca9f2a705_4 (x : Record) :
    assess check_2d1ca9f2a705_4 x = .missing ↔
      x.inScope check_2d1ca9f2a705_4.office check_2d1ca9f2a705_4.matter = .yes ∧
      allocation check_2d1ca9f2a705_4 x = .yes ∧ x.performed check_2d1ca9f2a705_4.office check_2d1ca9f2a705_4.matter = .no :=
  missing_iff _ _
example : tests check_2d1ca9f2a705_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四条（节选）　县（区）市政市容主管部门负责本县（区）的市容环境卫生管理工作。
直接负责事项
-/
def check_bd5b83cfad63_4 : Rule := ⟨.direct, "县（区）市政市容主管部门", "本县（区）的市容环境卫生管理工作"⟩
theorem rule_bd5b83cfad63_4 (x : Record) :
    assess check_bd5b83cfad63_4 x = .missing ↔
      x.inScope check_bd5b83cfad63_4.office check_bd5b83cfad63_4.matter = .yes ∧
      allocation check_bd5b83cfad63_4 x = .yes ∧ x.performed check_bd5b83cfad63_4.office check_bd5b83cfad63_4.matter = .no :=
  missing_iff _ _
example : tests check_bd5b83cfad63_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第六条（节选）　公安、住房和城乡建设、国土资源规划、环境保护、卫生、工商、林业绿化等部门应当按照各自职责做好市容环境卫生相关管理工作。
职责分工事项
-/
def check_bd5b83cfad63_6 : Rule := ⟨.allocated, "公安、住房和城乡建设、国土资源规划、环境保护、卫生、工商、林业绿化等部门", "做好市容环境卫生相关管理工作"⟩
theorem rule_bd5b83cfad63_6 (x : Record) :
    assess check_bd5b83cfad63_6 x = .missing ↔
      x.inScope check_bd5b83cfad63_6.office check_bd5b83cfad63_6.matter = .yes ∧
      allocation check_bd5b83cfad63_6 x = .yes ∧ x.performed check_bd5b83cfad63_6.office check_bd5b83cfad63_6.matter = .no :=
  missing_iff _ _
example : tests check_bd5b83cfad63_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第六条（节选）　市城市管理主管部门负责本市建筑垃圾处理的监督管理工作。
直接负责事项
-/
def check_d62f32ccbf35_6 : Rule := ⟨.direct, "市城市管理主管部门", "本市建筑垃圾处理的监督管理工作"⟩
theorem rule_d62f32ccbf35_6 (x : Record) :
    assess check_d62f32ccbf35_6 x = .missing ↔
      x.inScope check_d62f32ccbf35_6.office check_d62f32ccbf35_6.matter = .yes ∧
      allocation check_d62f32ccbf35_6 x = .yes ∧ x.performed check_d62f32ccbf35_6.office check_d62f32ccbf35_6.matter = .no :=
  missing_iff _ _
example : tests check_d62f32ccbf35_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第五条（节选）　市、县（区）人民政府工作部门应当在各自职责范围内做好文明行为促进工作。
职责分工事项
-/
def check_4f8c9b50beff_5 : Rule := ⟨.allocated, "市、县（区）人民政府工作部门", "做好文明行为促进工作"⟩
theorem rule_4f8c9b50beff_5 (x : Record) :
    assess check_4f8c9b50beff_5 x = .missing ↔
      x.inScope check_4f8c9b50beff_5.office check_4f8c9b50beff_5.matter = .yes ∧
      allocation check_4f8c9b50beff_5 x = .yes ∧ x.performed check_4f8c9b50beff_5.office check_4f8c9b50beff_5.matter = .no :=
  missing_iff _ _
example : tests check_4f8c9b50beff_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第六条（节选）　市城市管理主管部门负责本市机动车停车场规划、建设、使用和管理的统筹协调、监督检查以及其他相关工作。
直接负责事项
-/
def check_a19eb95e29a2_6 : Rule := ⟨.direct, "市城市管理主管部门", "本市机动车停车场规划、建设、使用和管理的统筹协调、监督检查以及其他相关工作"⟩
theorem rule_a19eb95e29a2_6 (x : Record) :
    assess check_a19eb95e29a2_6 x = .missing ↔
      x.inScope check_a19eb95e29a2_6.office check_a19eb95e29a2_6.matter = .yes ∧
      allocation check_a19eb95e29a2_6 x = .yes ∧ x.performed check_a19eb95e29a2_6.office check_a19eb95e29a2_6.matter = .no :=
  missing_iff _ _
example : tests check_a19eb95e29a2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内村庄规划建设管理的政策制定和统筹协调。
直接负责事项
-/
def check_b75d8a82e50c_5 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内村庄规划建设管理的政策制定和统筹协调"⟩
theorem rule_b75d8a82e50c_5 (x : Record) :
    assess check_b75d8a82e50c_5 x = .missing ↔
      x.inScope check_b75d8a82e50c_5.office check_b75d8a82e50c_5.matter = .yes ∧
      allocation check_b75d8a82e50c_5 x = .yes ∧ x.performed check_b75d8a82e50c_5.office check_b75d8a82e50c_5.matter = .no :=
  missing_iff _ _
example : tests check_b75d8a82e50c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第六条（节选）　市、县（区）人民政府民族事务主管部门负责本辖区内民族团结进步的具体工作。
直接负责事项
-/
def check_aab9b8466081_6 : Rule := ⟨.direct, "市、县（区）人民政府民族事务主管部门", "本辖区内民族团结进步的具体工作"⟩
theorem rule_aab9b8466081_6 (x : Record) :
    assess check_aab9b8466081_6 x = .missing ↔
      x.inScope check_aab9b8466081_6.office check_aab9b8466081_6.matter = .yes ∧
      allocation check_aab9b8466081_6 x = .yes ∧ x.performed check_aab9b8466081_6.office check_aab9b8466081_6.matter = .no :=
  missing_iff _ _
example : tests check_aab9b8466081_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第四条（节选）　拉萨市人民政府水行政主管部门负责全市水利工程的统一管理工作。
直接负责事项
-/
def check_f6f1d07f3e52_4 : Rule := ⟨.direct, "拉萨市人民政府水行政主管部门", "全市水利工程的统一管理工作"⟩
theorem rule_f6f1d07f3e52_4 (x : Record) :
    assess check_f6f1d07f3e52_4 x = .missing ↔
      x.inScope check_f6f1d07f3e52_4.office check_f6f1d07f3e52_4.matter = .yes ∧
      allocation check_f6f1d07f3e52_4 x = .yes ∧ x.performed check_f6f1d07f3e52_4.office check_f6f1d07f3e52_4.matter = .no :=
  missing_iff _ _
example : tests check_f6f1d07f3e52_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第六条（节选）　市、县（区）水主管部门负责本行政区域内水资源的统一管理、保护和监督工作。
直接负责事项
-/
def check_d3f1b09438f5_6 : Rule := ⟨.direct, "市、县（区）水主管部门", "本行政区域内水资源的统一管理、保护和监督工作"⟩
theorem rule_d3f1b09438f5_6 (x : Record) :
    assess check_d3f1b09438f5_6 x = .missing ↔
      x.inScope check_d3f1b09438f5_6.office check_d3f1b09438f5_6.matter = .yes ∧
      allocation check_d3f1b09438f5_6 x = .yes ∧ x.performed check_d3f1b09438f5_6.office check_d3f1b09438f5_6.matter = .no :=
  missing_iff _ _
example : tests check_d3f1b09438f5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第五条（节选）　市林业和草原主管部门负责本市乡村绿化、造林绿化工作。
直接负责事项
-/
def check_e4e2300e5ea0_5 : Rule := ⟨.direct, "市林业和草原主管部门", "本市乡村绿化、造林绿化工作"⟩
theorem rule_e4e2300e5ea0_5 (x : Record) :
    assess check_e4e2300e5ea0_5 x = .missing ↔
      x.inScope check_e4e2300e5ea0_5.office check_e4e2300e5ea0_5.matter = .yes ∧
      allocation check_e4e2300e5ea0_5 x = .yes ∧ x.performed check_e4e2300e5ea0_5.office check_e4e2300e5ea0_5.matter = .no :=
  missing_iff _ _
example : tests check_e4e2300e5ea0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
