import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五条（节选）　市、旗（市、区）人民政府乡村振兴主管部门负责本行政区域内乡村人居环境建设管理工作。
直接负责事项
-/
def check_23f7c63f326b_5 : Rule := ⟨.direct, "市、旗（市、区）人民政府乡村振兴主管部门", "本行政区域内乡村人居环境建设管理工作"⟩
theorem rule_23f7c63f326b_5 (x : Record) :
    assess check_23f7c63f326b_5 x = .missing ↔
      x.inScope check_23f7c63f326b_5.office check_23f7c63f326b_5.matter = .yes ∧
      allocation check_23f7c63f326b_5 x = .yes ∧ x.performed check_23f7c63f326b_5.office check_23f7c63f326b_5.matter = .no :=
  missing_iff _ _
example : tests check_23f7c63f326b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第六条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门负责历史建筑的保护和监督管理工作。
直接负责事项
-/
def check_52afc730ab25_6 : Rule := ⟨.direct, "市、旗（市、区）人民政府住房和城乡建设主管部门", "历史建筑的保护和监督管理工作"⟩
theorem rule_52afc730ab25_6 (x : Record) :
    assess check_52afc730ab25_6 x = .missing ↔
      x.inScope check_52afc730ab25_6.office check_52afc730ab25_6.matter = .yes ∧
      allocation check_52afc730ab25_6 x = .yes ∧ x.performed check_52afc730ab25_6.office check_52afc730ab25_6.matter = .no :=
  missing_iff _ _
example : tests check_52afc730ab25_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第四条（节选）　市人民政府城市市容和环境卫生主管部门负责全市的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_9b3e344dd748_4 : Rule := ⟨.direct, "市人民政府城市市容和环境卫生主管部门", "全市的城市市容和环境卫生管理工作"⟩
theorem rule_9b3e344dd748_4 (x : Record) :
    assess check_9b3e344dd748_4 x = .missing ↔
      x.inScope check_9b3e344dd748_4.office check_9b3e344dd748_4.matter = .yes ∧
      allocation check_9b3e344dd748_4 x = .yes ∧ x.performed check_9b3e344dd748_4.office check_9b3e344dd748_4.matter = .no :=
  missing_iff _ _
example : tests check_9b3e344dd748_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十五条（节选）　城市市容和环境卫生主管部门负责对建筑垃圾收集、运输、处置实行统一管理。
直接负责事项
-/
def check_9b3e344dd748_35 : Rule := ⟨.direct, "城市市容和环境卫生主管部门", "对建筑垃圾收集、运输、处置实行统一管理"⟩
theorem rule_9b3e344dd748_35 (x : Record) :
    assess check_9b3e344dd748_35 x = .missing ↔
      x.inScope check_9b3e344dd748_35.office check_9b3e344dd748_35.matter = .yes ∧
      allocation check_9b3e344dd748_35 x = .yes ∧ x.performed check_9b3e344dd748_35.office check_9b3e344dd748_35.matter = .no :=
  missing_iff _ _
example : tests check_9b3e344dd748_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第五条（节选）　市人民政府住房和城乡建设主管部门负责全市城镇开发边界内的绿化管理工作。
直接负责事项
-/
def check_716b915a4f5e_5 : Rule := ⟨.direct, "市人民政府住房和城乡建设主管部门", "全市城镇开发边界内的绿化管理工作"⟩
theorem rule_716b915a4f5e_5 (x : Record) :
    assess check_716b915a4f5e_5 x = .missing ↔
      x.inScope check_716b915a4f5e_5.office check_716b915a4f5e_5.matter = .yes ∧
      allocation check_716b915a4f5e_5 x = .yes ∧ x.performed check_716b915a4f5e_5.office check_716b915a4f5e_5.matter = .no :=
  missing_iff _ _
example : tests check_716b915a4f5e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第二十条（节选）　成品油流通领域行政主管部门及有关部门在各自职责范围内依法对成品油质量实施监管。
职责分工事项
-/
def check_41f11edd2e60_20 : Rule := ⟨.allocated, "成品油流通领域行政主管部门及有关部门", "依法对成品油质量实施监管"⟩
theorem rule_41f11edd2e60_20 (x : Record) :
    assess check_41f11edd2e60_20 x = .missing ↔
      x.inScope check_41f11edd2e60_20.office check_41f11edd2e60_20.matter = .yes ∧
      allocation check_41f11edd2e60_20 x = .yes ∧ x.performed check_41f11edd2e60_20.office check_41f11edd2e60_20.matter = .no :=
  missing_iff _ _
example : tests check_41f11edd2e60_20 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第五条（节选）　公安机关、生态环境、应急管理、市场监督管理、林业和草原、城市管理综合执法等部门按照各自职责监督管理文明祭祀相关工作。
职责分工事项
-/
def check_d0747b4b4e1d_5 : Rule := ⟨.allocated, "公安机关、生态环境、应急管理、市场监督管理、林业和草原、城市管理综合执法等部门", "监督管理文明祭祀相关工作"⟩
theorem rule_d0747b4b4e1d_5 (x : Record) :
    assess check_d0747b4b4e1d_5 x = .missing ↔
      x.inScope check_d0747b4b4e1d_5.office check_d0747b4b4e1d_5.matter = .yes ∧
      allocation check_d0747b4b4e1d_5 x = .yes ∧ x.performed check_d0747b4b4e1d_5.office check_d0747b4b4e1d_5.matter = .no :=
  missing_iff _ _
example : tests check_d0747b4b4e1d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第五条（节选）　市、旗（市、区）人民政府市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_cfd7fc1dd184_5 : Rule := ⟨.direct, "市、旗（市、区）人民政府市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_cfd7fc1dd184_5 (x : Record) :
    assess check_cfd7fc1dd184_5 x = .missing ↔
      x.inScope check_cfd7fc1dd184_5.office check_cfd7fc1dd184_5.matter = .yes ∧
      allocation check_cfd7fc1dd184_5 x = .yes ∧ x.performed check_cfd7fc1dd184_5.office check_cfd7fc1dd184_5.matter = .no :=
  missing_iff _ _
example : tests check_cfd7fc1dd184_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十二条（节选）　住房和城乡建设、自然资源、市场监督管理、财政等部门应当根据各自职责做好既有住宅加装电梯相关管理和指导工作。
职责分工事项
-/
def check_cfd7fc1dd184_32 : Rule := ⟨.allocated, "住房和城乡建设、自然资源、市场监督管理、财政等部门", "做好既有住宅加装电梯相关管理和指导工作"⟩
theorem rule_cfd7fc1dd184_32 (x : Record) :
    assess check_cfd7fc1dd184_32 x = .missing ↔
      x.inScope check_cfd7fc1dd184_32.office check_cfd7fc1dd184_32.matter = .yes ∧
      allocation check_cfd7fc1dd184_32 x = .yes ∧ x.performed check_cfd7fc1dd184_32.office check_cfd7fc1dd184_32.matter = .no :=
  missing_iff _ _
example : tests check_cfd7fc1dd184_32 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第八条（节选）　能源、应急管理、财政、生态环境、水行政、林业和草原等相关部门按照各自职责，对绿色矿山建设实施监督管理。
职责分工事项
-/
def check_9440267c77ff_8 : Rule := ⟨.allocated, "能源、应急管理、财政、生态环境、水行政、林业和草原等相关部门", "对绿色矿山建设实施监督管理"⟩
theorem rule_9440267c77ff_8 (x : Record) :
    assess check_9440267c77ff_8 x = .missing ↔
      x.inScope check_9440267c77ff_8.office check_9440267c77ff_8.matter = .yes ∧
      allocation check_9440267c77ff_8 x = .yes ∧ x.performed check_9440267c77ff_8.office check_9440267c77ff_8.matter = .no :=
  missing_iff _ _
example : tests check_9440267c77ff_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第四条（节选）　市、旗（市、区）人民政府负责本行政区域内集中式饮用水水源的保护和监督管理。
直接负责事项
-/
def check_0e6a442b04a8_4 : Rule := ⟨.direct, "市、旗（市、区）人民政府", "本行政区域内集中式饮用水水源的保护和监督管理"⟩
theorem rule_0e6a442b04a8_4 (x : Record) :
    assess check_0e6a442b04a8_4 x = .missing ↔
      x.inScope check_0e6a442b04a8_4.office check_0e6a442b04a8_4.matter = .yes ∧
      allocation check_0e6a442b04a8_4 x = .yes ∧ x.performed check_0e6a442b04a8_4.office check_0e6a442b04a8_4.matter = .no :=
  missing_iff _ _
example : tests check_0e6a442b04a8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第四条（节选）　市、旗（市、区）人民政府文化主管部门负责本行政区域内非物质文化遗产代表性传承人的申报认定、保护管理等工作。
直接负责事项
-/
def check_091e3df74af0_4 : Rule := ⟨.direct, "市、旗（市、区）人民政府文化主管部门", "本行政区域内非物质文化遗产代表性传承人的申报认定、保护管理等工作"⟩
theorem rule_091e3df74af0_4 (x : Record) :
    assess check_091e3df74af0_4 x = .missing ↔
      x.inScope check_091e3df74af0_4.office check_091e3df74af0_4.matter = .yes ∧
      allocation check_091e3df74af0_4 x = .yes ∧ x.performed check_091e3df74af0_4.office check_091e3df74af0_4.matter = .no :=
  missing_iff _ _
example : tests check_091e3df74af0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
