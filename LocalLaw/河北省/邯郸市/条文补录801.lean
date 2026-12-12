import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第五条（节选）　市、县级人民政府文化行政主管部门负责本行政区域内传统地方戏剧保护传承工作。
直接负责事项
-/
def check_16727c12d46f_5 : Rule := ⟨.direct, "市、县级人民政府文化行政主管部门", "本行政区域内传统地方戏剧保护传承工作"⟩
theorem rule_16727c12d46f_5 (x : Record) :
    assess check_16727c12d46f_5 x = .missing ↔
      x.inScope check_16727c12d46f_5.office check_16727c12d46f_5.matter = .yes ∧
      allocation check_16727c12d46f_5 x = .yes ∧ x.performed check_16727c12d46f_5.office check_16727c12d46f_5.matter = .no :=
  missing_iff _ _
example : tests check_16727c12d46f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第十条（节选）　市公安部门养犬管理机构负责主城区和邯郸经济开发区内起步区的规划范围的养犬登记工作。
直接负责事项
-/
def check_4695495632b4_10 : Rule := ⟨.direct, "市公安部门养犬管理机构", "主城区和邯郸经济开发区内起步区的规划范围的养犬登记工作"⟩
theorem rule_4695495632b4_10 (x : Record) :
    assess check_4695495632b4_10 x = .missing ↔
      x.inScope check_4695495632b4_10.office check_4695495632b4_10.matter = .yes ∧
      allocation check_4695495632b4_10 x = .yes ∧ x.performed check_4695495632b4_10.office check_4695495632b4_10.matter = .no :=
  missing_iff _ _
example : tests check_4695495632b4_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第四条（节选）　县级人民政府负责所辖区域内历史文化名城、名镇、名村和传统村落的保护、利用及监督管理工作。
直接负责事项
-/
def check_35a9ae37604f_4 : Rule := ⟨.direct, "县级人民政府", "所辖区域内历史文化名城、名镇、名村和传统村落的保护、利用及监督管理工作"⟩
theorem rule_35a9ae37604f_4 (x : Record) :
    assess check_35a9ae37604f_4 x = .missing ↔
      x.inScope check_35a9ae37604f_4.office check_35a9ae37604f_4.matter = .yes ∧
      allocation check_35a9ae37604f_4 x = .yes ∧ x.performed check_35a9ae37604f_4.office check_35a9ae37604f_4.matter = .no :=
  missing_iff _ _
example : tests check_35a9ae37604f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第八条（节选）　市城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_9bed9089730c_8 : Rule := ⟨.direct, "市城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_9bed9089730c_8 (x : Record) :
    assess check_9bed9089730c_8 x = .missing ↔
      x.inScope check_9bed9089730c_8.office check_9bed9089730c_8.matter = .yes ∧
      allocation check_9bed9089730c_8 x = .yes ∧ x.performed check_9bed9089730c_8.office check_9bed9089730c_8.matter = .no :=
  missing_iff _ _
example : tests check_9bed9089730c_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十八条（节选）　市城乡规划主管部门负责对承接本市城乡规划编制工作的规划编制单位进行业务指导和监督。
直接负责事项
-/
def check_9bed9089730c_18 : Rule := ⟨.direct, "市城乡规划主管部门", "对承接本市城乡规划编制工作的规划编制单位进行业务指导和监督"⟩
theorem rule_9bed9089730c_18 (x : Record) :
    assess check_9bed9089730c_18 x = .missing ↔
      x.inScope check_9bed9089730c_18.office check_9bed9089730c_18.matter = .yes ∧
      allocation check_9bed9089730c_18 x = .yes ∧ x.performed check_9bed9089730c_18.office check_9bed9089730c_18.matter = .no :=
  missing_iff _ _
example : tests check_9bed9089730c_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第三条（节选）　各县（市）、峰峰矿区、永年区、肥乡区、冀南新区城市供热主管部门负责本区域内的城市供热用热管理工作。
直接负责事项
-/
def check_f0c5a083d1f8_3 : Rule := ⟨.direct, "各县（市）、峰峰矿区、永年区、肥乡区、冀南新区城市供热主管部门", "本区域内的城市供热用热管理工作"⟩
theorem rule_f0c5a083d1f8_3 (x : Record) :
    assess check_f0c5a083d1f8_3 x = .missing ↔
      x.inScope check_f0c5a083d1f8_3.office check_f0c5a083d1f8_3.matter = .yes ∧
      allocation check_f0c5a083d1f8_3 x = .yes ∧ x.performed check_f0c5a083d1f8_3.office check_f0c5a083d1f8_3.matter = .no :=
  missing_iff _ _
example : tests check_f0c5a083d1f8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第三条（节选）　发展改革、自然资源规划、建设、公安、财政、国资、生态环境、城管执法、税务、市场监管、文化广电旅游等有关部门在各自职责范围内，共同做好城市公共汽车客运管理工作。
职责分工事项
-/
def check_ff77a28c0f33_3 : Rule := ⟨.allocated, "发展改革、自然资源规划、建设、公安、财政、国资、生态环境、城管执法、税务、市场监管、文化广电旅游等有关部门", "共同做好城市公共汽车客运管理工作"⟩
theorem rule_ff77a28c0f33_3 (x : Record) :
    assess check_ff77a28c0f33_3 x = .missing ↔
      x.inScope check_ff77a28c0f33_3.office check_ff77a28c0f33_3.matter = .yes ∧
      allocation check_ff77a28c0f33_3 x = .yes ∧ x.performed check_ff77a28c0f33_3.office check_ff77a28c0f33_3.matter = .no :=
  missing_iff _ _
example : tests check_ff77a28c0f33_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五条（节选）　市城市管理行政主管部门负责本市的市容和环境卫生管理工作。
直接负责事项
-/
def check_2b7615f24642_5 : Rule := ⟨.direct, "市城市管理行政主管部门", "本市的市容和环境卫生管理工作"⟩
theorem rule_2b7615f24642_5 (x : Record) :
    assess check_2b7615f24642_5 x = .missing ↔
      x.inScope check_2b7615f24642_5.office check_2b7615f24642_5.matter = .yes ∧
      allocation check_2b7615f24642_5 x = .yes ∧ x.performed check_2b7615f24642_5.office check_2b7615f24642_5.matter = .no :=
  missing_iff _ _
example : tests check_2b7615f24642_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三条（节选）　城市人民政府城市绿化行政主管部门负责本辖区城市规划区内的绿化工作。
直接负责事项
-/
def check_1639ddf492bc_3 : Rule := ⟨.direct, "城市人民政府城市绿化行政主管部门", "本辖区城市规划区内的绿化工作"⟩
theorem rule_1639ddf492bc_3 (x : Record) :
    assess check_1639ddf492bc_3 x = .missing ↔
      x.inScope check_1639ddf492bc_3.office check_1639ddf492bc_3.matter = .yes ∧
      allocation check_1639ddf492bc_3 x = .yes ∧ x.performed check_1639ddf492bc_3.office check_1639ddf492bc_3.matter = .no :=
  missing_iff _ _
example : tests check_1639ddf492bc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第六条（节选）　乡级人民政府负责本行政区域内基本农田的保护和管理工作。
直接负责事项
-/
def check_057d1334abd3_6 : Rule := ⟨.direct, "乡级人民政府", "本行政区域内基本农田的保护和管理工作"⟩
theorem rule_057d1334abd3_6 (x : Record) :
    assess check_057d1334abd3_6 x = .missing ↔
      x.inScope check_057d1334abd3_6.office check_057d1334abd3_6.matter = .yes ∧
      allocation check_057d1334abd3_6 x = .yes ∧ x.performed check_057d1334abd3_6.office check_057d1334abd3_6.matter = .no :=
  missing_iff _ _
example : tests check_057d1334abd3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第三条（节选）　其他有关主管部门根据各自职责对大气污染防治实施监督管理。
职责分工事项
-/
def check_fe6e45bc579f_3 : Rule := ⟨.allocated, "其他有关主管部门", "对大气污染防治实施监督管理"⟩
theorem rule_fe6e45bc579f_3 (x : Record) :
    assess check_fe6e45bc579f_3 x = .missing ↔
      x.inScope check_fe6e45bc579f_3.office check_fe6e45bc579f_3.matter = .yes ∧
      allocation check_fe6e45bc579f_3 x = .yes ∧ x.performed check_fe6e45bc579f_3.office check_fe6e45bc579f_3.matter = .no :=
  missing_iff _ _
example : tests check_fe6e45bc579f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第三条（节选）　公安机关负责居住登记和居住证的申领受理、制作、发放、签注等证件管理工作。
直接负责事项
-/
def check_6a37607592b5_3 : Rule := ⟨.direct, "公安机关", "居住登记和居住证的申领受理、制作、发放、签注等证件管理工作"⟩
theorem rule_6a37607592b5_3 (x : Record) :
    assess check_6a37607592b5_3 x = .missing ↔
      x.inScope check_6a37607592b5_3.office check_6a37607592b5_3.matter = .yes ∧
      allocation check_6a37607592b5_3 x = .yes ∧ x.performed check_6a37607592b5_3.office check_6a37607592b5_3.matter = .no :=
  missing_iff _ _
example : tests check_6a37607592b5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第四条（节选）　县（市）、峰峰矿区、肥乡区、永年区市政设施行政主管部门负责本行政区域内城市规划区的市政设施管理工作。
直接负责事项
-/
def check_5357dddde63f_4 : Rule := ⟨.direct, "县（市）、峰峰矿区、肥乡区、永年区市政设施行政主管部门", "本行政区域内城市规划区的市政设施管理工作"⟩
theorem rule_5357dddde63f_4 (x : Record) :
    assess check_5357dddde63f_4 x = .missing ↔
      x.inScope check_5357dddde63f_4.office check_5357dddde63f_4.matter = .yes ∧
      allocation check_5357dddde63f_4 x = .yes ∧ x.performed check_5357dddde63f_4.office check_5357dddde63f_4.matter = .no :=
  missing_iff _ _
example : tests check_5357dddde63f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第五条（节选）　村民委员会、居民委员会负责协助人民政府及其相关部门做好建筑垃圾处置相关工作。
直接负责事项
-/
def check_72e9a35c3025_5 : Rule := ⟨.direct, "村民委员会、居民委员会", "协助人民政府及其相关部门做好建筑垃圾处置相关工作"⟩
theorem rule_72e9a35c3025_5 (x : Record) :
    assess check_72e9a35c3025_5 x = .missing ↔
      x.inScope check_72e9a35c3025_5.office check_72e9a35c3025_5.matter = .yes ∧
      allocation check_72e9a35c3025_5 x = .yes ∧ x.performed check_72e9a35c3025_5.office check_72e9a35c3025_5.matter = .no :=
  missing_iff _ _
example : tests check_72e9a35c3025_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第六条（节选）　市人民政府城市管理主管部门负责全市建筑垃圾处置、管理的组织协调和监督检查。
直接负责事项
-/
def check_72e9a35c3025_6 : Rule := ⟨.direct, "市人民政府城市管理主管部门", "全市建筑垃圾处置、管理的组织协调和监督检查"⟩
theorem rule_72e9a35c3025_6 (x : Record) :
    assess check_72e9a35c3025_6 x = .missing ↔
      x.inScope check_72e9a35c3025_6.office check_72e9a35c3025_6.matter = .yes ∧
      allocation check_72e9a35c3025_6 x = .yes ∧ x.performed check_72e9a35c3025_6.office check_72e9a35c3025_6.matter = .no :=
  missing_iff _ _
example : tests check_72e9a35c3025_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第四条（节选）　市、县（市、区）民政部门负责本行政区域内志愿服务行政管理工作。
直接负责事项
-/
def check_b4b6f1ff7d0c_4 : Rule := ⟨.direct, "市、县（市、区）民政部门", "本行政区域内志愿服务行政管理工作"⟩
theorem rule_b4b6f1ff7d0c_4 (x : Record) :
    assess check_b4b6f1ff7d0c_4 x = .missing ↔
      x.inScope check_b4b6f1ff7d0c_4.office check_b4b6f1ff7d0c_4.matter = .yes ∧
      allocation check_b4b6f1ff7d0c_4 x = .yes ∧ x.performed check_b4b6f1ff7d0c_4.office check_b4b6f1ff7d0c_4.matter = .no :=
  missing_iff _ _
example : tests check_b4b6f1ff7d0c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第三条（节选）　市建设行政主管部门负责本市行政区域内新型墙体材料与建筑保温材料的推广应用和指导、监督、管理工作。
直接负责事项
-/
def check_7c5832d1aa36_3 : Rule := ⟨.direct, "市建设行政主管部门", "本市行政区域内新型墙体材料与建筑保温材料的推广应用和指导、监督、管理工作"⟩
theorem rule_7c5832d1aa36_3 (x : Record) :
    assess check_7c5832d1aa36_3 x = .missing ↔
      x.inScope check_7c5832d1aa36_3.office check_7c5832d1aa36_3.matter = .yes ∧
      allocation check_7c5832d1aa36_3 x = .yes ∧ x.performed check_7c5832d1aa36_3.office check_7c5832d1aa36_3.matter = .no :=
  missing_iff _ _
example : tests check_7c5832d1aa36_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内村庄建设的政策、规划、计划制定和统筹协调。
直接负责事项
-/
def check_77217e2e99d3_4 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内村庄建设的政策、规划、计划制定和统筹协调"⟩
theorem rule_77217e2e99d3_4 (x : Record) :
    assess check_77217e2e99d3_4 x = .missing ↔
      x.inScope check_77217e2e99d3_4.office check_77217e2e99d3_4.matter = .yes ∧
      allocation check_77217e2e99d3_4 x = .yes ∧ x.performed check_77217e2e99d3_4.office check_77217e2e99d3_4.matter = .no :=
  missing_iff _ _
example : tests check_77217e2e99d3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第三条（节选）　市人民政府水行政主管部门负责全市水利工程的统一管理。
直接负责事项
-/
def check_5c1e708df34f_3 : Rule := ⟨.direct, "市人民政府水行政主管部门", "全市水利工程的统一管理"⟩
theorem rule_5c1e708df34f_3 (x : Record) :
    assess check_5c1e708df34f_3 x = .missing ↔
      x.inScope check_5c1e708df34f_3.office check_5c1e708df34f_3.matter = .yes ∧
      allocation check_5c1e708df34f_3 x = .yes ∧ x.performed check_5c1e708df34f_3.office check_5c1e708df34f_3.matter = .no :=
  missing_iff _ _
example : tests check_5c1e708df34f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第四条（节选）　市人民政府水行政主管部门负责全市水网的水源调配、供水用水等管理工作；
直接负责事项
-/
def check_f6018a5a9fe2_4 : Rule := ⟨.direct, "市人民政府水行政主管部门", "全市水网的水源调配、供水用水等管理工作"⟩
theorem rule_f6018a5a9fe2_4 (x : Record) :
    assess check_f6018a5a9fe2_4 x = .missing ↔
      x.inScope check_f6018a5a9fe2_4.office check_f6018a5a9fe2_4.matter = .yes ∧
      allocation check_f6018a5a9fe2_4 x = .yes ∧ x.performed check_f6018a5a9fe2_4.office check_f6018a5a9fe2_4.matter = .no :=
  missing_iff _ _
example : tests check_f6018a5a9fe2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十三条（节选）　各级人民政府及有关部门按照各自职责做好水网安全事故防范和处理工作。
职责分工事项
-/
def check_f6018a5a9fe2_23 : Rule := ⟨.allocated, "各级人民政府及有关部门", "做好水网安全事故防范和处理工作"⟩
theorem rule_f6018a5a9fe2_23 (x : Record) :
    assess check_f6018a5a9fe2_23 x = .missing ↔
      x.inScope check_f6018a5a9fe2_23.office check_f6018a5a9fe2_23.matter = .yes ∧
      allocation check_f6018a5a9fe2_23 x = .yes ∧ x.performed check_f6018a5a9fe2_23.office check_f6018a5a9fe2_23.matter = .no :=
  missing_iff _ _
example : tests check_f6018a5a9fe2_23 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第四条（节选）　市和县（市、区）人民政府水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_f0d16e0372f3_4 : Rule := ⟨.direct, "市和县（市、区）人民政府水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_f0d16e0372f3_4 (x : Record) :
    assess check_f0d16e0372f3_4 x = .missing ↔
      x.inScope check_f0d16e0372f3_4.office check_f0d16e0372f3_4.matter = .yes ∧
      allocation check_f0d16e0372f3_4 x = .yes ∧ x.performed check_f0d16e0372f3_4.office check_f0d16e0372f3_4.matter = .no :=
  missing_iff _ _
example : tests check_f0d16e0372f3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第四条（节选）　市和县（区）人民政府环境保护、规划、建设、市政、城市管理等有关行政主管部门按照各自的职责分工，做好滏阳河管理的相关工作。
职责分工事项
-/
def check_f146e5a771be_4 : Rule := ⟨.allocated, "市和县（区）人民政府环境保护、规划、建设、市政、城市管理等有关行政主管部门", "做好滏阳河管理的相关工作"⟩
theorem rule_f146e5a771be_4 (x : Record) :
    assess check_f146e5a771be_4 x = .missing ↔
      x.inScope check_f146e5a771be_4.office check_f146e5a771be_4.matter = .yes ∧
      allocation check_f146e5a771be_4 x = .yes ∧ x.performed check_f146e5a771be_4.office check_f146e5a771be_4.matter = .no :=
  missing_iff _ _
example : tests check_f146e5a771be_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第五条（节选）　发展与改革、城市综合管理、公安机关、财政、自然资源规划等相关行政部门应当根据各自职责，做好烈士纪念设施保护的相关工作。
职责分工事项
-/
def check_25cd46befd3f_5 : Rule := ⟨.allocated, "发展与改革、城市综合管理、公安机关、财政、自然资源规划等相关行政部门", "做好烈士纪念设施保护的相关工作"⟩
theorem rule_25cd46befd3f_5 (x : Record) :
    assess check_25cd46befd3f_5 x = .missing ↔
      x.inScope check_25cd46befd3f_5.office check_25cd46befd3f_5.matter = .yes ∧
      allocation check_25cd46befd3f_5 x = .yes ∧ x.performed check_25cd46befd3f_5.office check_25cd46befd3f_5.matter = .no :=
  missing_iff _ _
example : tests check_25cd46befd3f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第三条（节选）　市人民政府燃气行政主管部门负责本市燃气管理工作。
直接负责事项
-/
def check_d2e797ab5d2c_3 : Rule := ⟨.direct, "市人民政府燃气行政主管部门", "本市燃气管理工作"⟩
theorem rule_d2e797ab5d2c_3 (x : Record) :
    assess check_d2e797ab5d2c_3 x = .missing ↔
      x.inScope check_d2e797ab5d2c_3.office check_d2e797ab5d2c_3.matter = .yes ∧
      allocation check_d2e797ab5d2c_3 x = .yes ∧ x.performed check_d2e797ab5d2c_3.office check_d2e797ab5d2c_3.matter = .no :=
  missing_iff _ _
example : tests check_d2e797ab5d2c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第五条（节选）　市、县级特种设备安全监督管理部门负责对所管辖区域内电梯安全实施监督管理。
直接负责事项
-/
def check_27b225a0a9f6_5 : Rule := ⟨.direct, "市、县级特种设备安全监督管理部门", "对所管辖区域内电梯安全实施监督管理"⟩
theorem rule_27b225a0a9f6_5 (x : Record) :
    assess check_27b225a0a9f6_5 x = .missing ↔
      x.inScope check_27b225a0a9f6_5.office check_27b225a0a9f6_5.matter = .yes ∧
      allocation check_27b225a0a9f6_5 x = .yes ∧ x.performed check_27b225a0a9f6_5.office check_27b225a0a9f6_5.matter = .no :=
  missing_iff _ _
example : tests check_27b225a0a9f6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三十七条（节选）　市、县级人民政府负责协调调度特种设备安全监督管理、应急管理、公安等相关部门和单位开展电梯应急救援工作。
直接负责事项
-/
def check_27b225a0a9f6_37 : Rule := ⟨.direct, "市、县级人民政府", "协调调度特种设备安全监督管理、应急管理、公安等相关部门和单位开展电梯应急救援工作"⟩
theorem rule_27b225a0a9f6_37 (x : Record) :
    assess check_27b225a0a9f6_37 x = .missing ↔
      x.inScope check_27b225a0a9f6_37.office check_27b225a0a9f6_37.matter = .yes ∧
      allocation check_27b225a0a9f6_37 x = .yes ∧ x.performed check_27b225a0a9f6_37.office check_27b225a0a9f6_37.matter = .no :=
  missing_iff _ _
example : tests check_27b225a0a9f6_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三十九条（节选）　市特种设备安全监督管理部门负责应急处置平台的监管。
直接负责事项
-/
def check_27b225a0a9f6_39 : Rule := ⟨.direct, "市特种设备安全监督管理部门", "应急处置平台的监管"⟩
theorem rule_27b225a0a9f6_39 (x : Record) :
    assess check_27b225a0a9f6_39 x = .missing ↔
      x.inScope check_27b225a0a9f6_39.office check_27b225a0a9f6_39.matter = .yes ∧
      allocation check_27b225a0a9f6_39 x = .yes ∧ x.performed check_27b225a0a9f6_39.office check_27b225a0a9f6_39.matter = .no :=
  missing_iff _ _
example : tests check_27b225a0a9f6_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第六条（节选）　市和相关县级人民政府文化和旅游主管部门负责本行政区域内的磁州窑文化保护传承利用工作。
直接负责事项
-/
def check_d3dc80683c58_6 : Rule := ⟨.direct, "市和相关县级人民政府文化和旅游主管部门", "本行政区域内的磁州窑文化保护传承利用工作"⟩
theorem rule_d3dc80683c58_6 (x : Record) :
    assess check_d3dc80683c58_6 x = .missing ↔
      x.inScope check_d3dc80683c58_6.office check_d3dc80683c58_6.matter = .yes ∧
      allocation check_d3dc80683c58_6 x = .yes ∧ x.performed check_d3dc80683c58_6.office check_d3dc80683c58_6.matter = .no :=
  missing_iff _ _
example : tests check_d3dc80683c58_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第五条（节选）　市和县（市、区）人民政府教育行政部门负责本行政区域内职业教育校企合作促进工作。
直接负责事项
-/
def check_68c7473b2872_5 : Rule := ⟨.direct, "市和县（市、区）人民政府教育行政部门", "本行政区域内职业教育校企合作促进工作"⟩
theorem rule_68c7473b2872_5 (x : Record) :
    assess check_68c7473b2872_5 x = .missing ↔
      x.inScope check_68c7473b2872_5.office check_68c7473b2872_5.matter = .yes ∧
      allocation check_68c7473b2872_5 x = .yes ∧ x.performed check_68c7473b2872_5.office check_68c7473b2872_5.matter = .no :=
  missing_iff _ _
example : tests check_68c7473b2872_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第十五条（节选）　县（市）、区建设行政主管部门负责所属范围内的城区防洪排涝工程设施管理和维护。
直接负责事项
-/
def check_2870ed6439a8_15 : Rule := ⟨.direct, "县（市）、区建设行政主管部门", "所属范围内的城区防洪排涝工程设施管理和维护"⟩
theorem rule_2870ed6439a8_15 (x : Record) :
    assess check_2870ed6439a8_15 x = .missing ↔
      x.inScope check_2870ed6439a8_15.office check_2870ed6439a8_15.matter = .yes ∧
      allocation check_2870ed6439a8_15 x = .yes ∧ x.performed check_2870ed6439a8_15.office check_2870ed6439a8_15.matter = .no :=
  missing_iff _ _
example : tests check_2870ed6439a8_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
