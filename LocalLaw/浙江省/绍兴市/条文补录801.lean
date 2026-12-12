import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第五条（节选）　人力资源和社会保障、经济和信息化、教育、科学技术、财政、文化广电旅游、农业农村、卫生健康、国有资产监督管理等部门按照各自职责做好有关人才工作。
职责分工事项
-/
def check_cfb2d66d102a_5 : Rule := ⟨.allocated, "人力资源和社会保障、经济和信息化、教育、科学技术、财政、文化广电旅游、农业农村、卫生健康、国有资产监督管理等部门", "做好有关人才工作"⟩
theorem rule_cfb2d66d102a_5 (x : Record) :
    assess check_cfb2d66d102a_5 x = .missing ↔
      x.inScope check_cfb2d66d102a_5.office check_cfb2d66d102a_5.matter = .yes ∧
      allocation check_cfb2d66d102a_5 x = .yes ∧ x.performed check_cfb2d66d102a_5.office check_cfb2d66d102a_5.matter = .no :=
  missing_iff _ _
example : tests check_cfb2d66d102a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第六条（节选）　文化旅游主管部门负责组织名人文化资源的调查认定、保护利用、宣传推广以及监督管理等工作。
直接负责事项
-/
def check_2a953d9968cd_6 : Rule := ⟨.direct, "文化旅游主管部门", "组织名人文化资源的调查认定、保护利用、宣传推广以及监督管理等工作"⟩
theorem rule_2a953d9968cd_6 (x : Record) :
    assess check_2a953d9968cd_6 x = .missing ↔
      x.inScope check_2a953d9968cd_6.office check_2a953d9968cd_6.matter = .yes ∧
      allocation check_2a953d9968cd_6 x = .yes ∧ x.performed check_2a953d9968cd_6.office check_2a953d9968cd_6.matter = .no :=
  missing_iff _ _
example : tests check_2a953d9968cd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第三条（节选）　其他有关部门按照各自职责做好城市轨道交通相关监督管理工作。
职责分工事项
-/
def check_1cd8e404c84f_3 : Rule := ⟨.allocated, "其他有关部门", "做好城市轨道交通相关监督管理工作"⟩
theorem rule_1cd8e404c84f_3 (x : Record) :
    assess check_1cd8e404c84f_3 x = .missing ↔
      x.inScope check_1cd8e404c84f_3.office check_1cd8e404c84f_3.matter = .yes ∧
      allocation check_1cd8e404c84f_3 x = .yes ∧ x.performed check_1cd8e404c84f_3.office check_1cd8e404c84f_3.matter = .no :=
  missing_iff _ _
example : tests check_1cd8e404c84f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第五条（节选）　发展和改革、自然资源和规划、生态环境、建设、交通运输、水利、农业农村、综合执法等有关主管部门应当按照各自职责依法做好大运河世界文化遗产保护、管理和利用相关工作。
职责分工事项
-/
def check_635aa00eeb3c_5 : Rule := ⟨.allocated, "发展和改革、自然资源和规划、生态环境、建设、交通运输、水利、农业农村、综合执法等有关主管部门", "依法做好大运河世界文化遗产保护、管理和利用相关工作"⟩
theorem rule_635aa00eeb3c_5 (x : Record) :
    assess check_635aa00eeb3c_5 x = .missing ↔
      x.inScope check_635aa00eeb3c_5.office check_635aa00eeb3c_5.matter = .yes ∧
      allocation check_635aa00eeb3c_5 x = .yes ∧ x.performed check_635aa00eeb3c_5.office check_635aa00eeb3c_5.matter = .no :=
  missing_iff _ _
example : tests check_635aa00eeb3c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第二十六条（节选）　市容环境卫生、环境保护、商务等相关行政主管部门应当按照各自职责做好生活垃圾分类管理工作。
职责分工事项
-/
def check_a1d6f6b3aecc_26 : Rule := ⟨.allocated, "市容环境卫生、环境保护、商务等相关行政主管部门", "做好生活垃圾分类管理工作"⟩
theorem rule_a1d6f6b3aecc_26 (x : Record) :
    assess check_a1d6f6b3aecc_26 x = .missing ↔
      x.inScope check_a1d6f6b3aecc_26.office check_a1d6f6b3aecc_26.matter = .yes ∧
      allocation check_a1d6f6b3aecc_26 x = .yes ∧ x.performed check_a1d6f6b3aecc_26.office check_a1d6f6b3aecc_26.matter = .no :=
  missing_iff _ _
example : tests check_a1d6f6b3aecc_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第五条（节选）　市和区、县（市）人民政府及其工作部门、乡（镇）人民政府、街道办事处、居民委员会、村民委员会应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_77715e9478cf_5 : Rule := ⟨.allocated, "市和区、县（市）人民政府及其工作部门、乡（镇）人民政府、街道办事处、居民委员会、村民委员会", "做好文明行为促进工作"⟩
theorem rule_77715e9478cf_5 (x : Record) :
    assess check_77715e9478cf_5 x = .missing ↔
      x.inScope check_77715e9478cf_5.office check_77715e9478cf_5.matter = .yes ∧
      allocation check_77715e9478cf_5 x = .yes ∧ x.performed check_77715e9478cf_5.office check_77715e9478cf_5.matter = .no :=
  missing_iff _ _
example : tests check_77715e9478cf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第四条（节选）　自然资源和规划部门负责本行政区域内村庄规划制定、实施的监督管理和指导服务工作；
直接负责事项
-/
def check_bdb1d17e94fa_4 : Rule := ⟨.direct, "自然资源和规划部门", "本行政区域内村庄规划制定、实施的监督管理和指导服务工作"⟩
theorem rule_bdb1d17e94fa_4 (x : Record) :
    assess check_bdb1d17e94fa_4 x = .missing ↔
      x.inScope check_bdb1d17e94fa_4.office check_bdb1d17e94fa_4.matter = .yes ∧
      allocation check_bdb1d17e94fa_4 x = .yes ∧ x.performed check_bdb1d17e94fa_4.office check_bdb1d17e94fa_4.matter = .no :=
  missing_iff _ _
example : tests check_bdb1d17e94fa_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第五条（节选）　文化旅游主管部门负责组织浙东唐诗之路文化资源的规划编制、调查认定、保护利用、宣传推广以及监督管理等工作。
直接负责事项
-/
def check_4f57cfc90048_5 : Rule := ⟨.direct, "文化旅游主管部门", "组织浙东唐诗之路文化资源的规划编制、调查认定、保护利用、宣传推广以及监督管理等工作"⟩
theorem rule_4f57cfc90048_5 (x : Record) :
    assess check_4f57cfc90048_5 x = .missing ↔
      x.inScope check_4f57cfc90048_5.office check_4f57cfc90048_5.matter = .yes ∧
      allocation check_4f57cfc90048_5 x = .yes ∧ x.performed check_4f57cfc90048_5.office check_4f57cfc90048_5.matter = .no :=
  missing_iff _ _
example : tests check_4f57cfc90048_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第四条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_34aa106691ef_4 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_34aa106691ef_4 (x : Record) :
    assess check_34aa106691ef_4 x = .missing ↔
      x.inScope check_34aa106691ef_4.office check_34aa106691ef_4.matter = .yes ∧
      allocation check_34aa106691ef_4 x = .yes ∧ x.performed check_34aa106691ef_4.office check_34aa106691ef_4.matter = .no :=
  missing_iff _ _
example : tests check_34aa106691ef_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第五条（节选）　农业农村、林业主管部门按照各自职责依法承担植物新品种保护和促进的具体工作。
职责分工事项
-/
def check_aeebc9a1b2d1_5 : Rule := ⟨.allocated, "农业农村、林业主管部门", "依法承担植物新品种保护和促进的具体工作"⟩
theorem rule_aeebc9a1b2d1_5 (x : Record) :
    assess check_aeebc9a1b2d1_5 x = .missing ↔
      x.inScope check_aeebc9a1b2d1_5.office check_aeebc9a1b2d1_5.matter = .yes ∧
      allocation check_aeebc9a1b2d1_5 x = .yes ∧ x.performed check_aeebc9a1b2d1_5.office check_aeebc9a1b2d1_5.matter = .no :=
  missing_iff _ _
example : tests check_aeebc9a1b2d1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第五条（节选）　文化旅游主管部门负责越剧的保护、传承、发展等工作。
直接负责事项
-/
def check_da67583dbcee_5 : Rule := ⟨.direct, "文化旅游主管部门", "越剧的保护、传承、发展等工作"⟩
theorem rule_da67583dbcee_5 (x : Record) :
    assess check_da67583dbcee_5 x = .missing ↔
      x.inScope check_da67583dbcee_5.office check_da67583dbcee_5.matter = .yes ∧
      allocation check_da67583dbcee_5 x = .yes ∧ x.performed check_da67583dbcee_5.office check_da67583dbcee_5.matter = .no :=
  missing_iff _ _
example : tests check_da67583dbcee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第四条（节选）　商务主管部门负责绍兴老字号管理工作。
直接负责事项
-/
def check_bb72ebc40a63_4 : Rule := ⟨.direct, "商务主管部门", "绍兴老字号管理工作"⟩
theorem rule_bb72ebc40a63_4 (x : Record) :
    assess check_bb72ebc40a63_4 x = .missing ↔
      x.inScope check_bb72ebc40a63_4.office check_bb72ebc40a63_4.matter = .yes ∧
      allocation check_bb72ebc40a63_4 x = .yes ∧ x.performed check_bb72ebc40a63_4.office check_bb72ebc40a63_4.matter = .no :=
  missing_iff _ _
example : tests check_bb72ebc40a63_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
