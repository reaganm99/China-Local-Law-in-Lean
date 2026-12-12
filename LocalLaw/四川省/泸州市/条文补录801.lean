import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十四条（节选）　常务委员会法制工作机构负责具体办理地方性法规报批工作。
直接负责事项
-/
def check_27c17fb32b75_74 : Rule := ⟨.direct, "常务委员会法制工作机构", "具体办理地方性法规报批工作"⟩
theorem rule_27c17fb32b75_74 (x : Record) :
    assess check_27c17fb32b75_74 x = .missing ↔
      x.inScope check_27c17fb32b75_74.office check_27c17fb32b75_74.matter = .yes ∧
      allocation check_27c17fb32b75_74 x = .yes ∧ x.performed check_27c17fb32b75_74.office check_27c17fb32b75_74.matter = .no :=
  missing_iff _ _
example : tests check_27c17fb32b75_74 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第五条（节选）　市、县（区）人民政府住房城乡建设主管部门负责历史风貌建筑和历史风貌建筑区的普查认定、名录管理、规划实施和修缮利用等工作。
直接负责事项
-/
def check_05671ee0ffd9_5 : Rule := ⟨.direct, "市、县（区）人民政府住房城乡建设主管部门", "历史风貌建筑和历史风貌建筑区的普查认定、名录管理、规划实施和修缮利用等工作"⟩
theorem rule_05671ee0ffd9_5 (x : Record) :
    assess check_05671ee0ffd9_5 x = .missing ↔
      x.inScope check_05671ee0ffd9_5.office check_05671ee0ffd9_5.matter = .yes ∧
      allocation check_05671ee0ffd9_5 x = .yes ∧ x.performed check_05671ee0ffd9_5.office check_05671ee0ffd9_5.matter = .no :=
  missing_iff _ _
example : tests check_05671ee0ffd9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第五条（节选）　发展改革、经济和信息化、公安、住房城乡建设、城乡规划、环境保护、食品药品监管、工商等行政主管部门按照各自职责分工，共同做好市容和环境卫生管理工作。
职责分工事项
-/
def check_e4c724de63d9_5 : Rule := ⟨.allocated, "发展改革、经济和信息化、公安、住房城乡建设、城乡规划、环境保护、食品药品监管、工商等行政主管部门", "共同做好市容和环境卫生管理工作"⟩
theorem rule_e4c724de63d9_5 (x : Record) :
    assess check_e4c724de63d9_5 x = .missing ↔
      x.inScope check_e4c724de63d9_5.office check_e4c724de63d9_5.matter = .yes ∧
      allocation check_e4c724de63d9_5 x = .yes ∧ x.performed check_e4c724de63d9_5.office check_e4c724de63d9_5.matter = .no :=
  missing_iff _ _
example : tests check_e4c724de63d9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第五条（节选）　市、县（区）人民政府文化和旅游主管部门负责文化旅游发展的统筹协调、行业指导、宣传推广和监督管理等工作。
直接负责事项
-/
def check_7794bf47bbd3_5 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "文化旅游发展的统筹协调、行业指导、宣传推广和监督管理等工作"⟩
theorem rule_7794bf47bbd3_5 (x : Record) :
    assess check_7794bf47bbd3_5 x = .missing ↔
      x.inScope check_7794bf47bbd3_5.office check_7794bf47bbd3_5.matter = .yes ∧
      allocation check_7794bf47bbd3_5 x = .yes ∧ x.performed check_7794bf47bbd3_5.office check_7794bf47bbd3_5.matter = .no :=
  missing_iff _ _
example : tests check_7794bf47bbd3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第五条（节选）　市和区县人民政府住房城乡建设主管部门负责海绵城市建设管理的综合协调、规划编制实施、技术指导、监督考核等工作。
直接负责事项
-/
def check_23566d75acb0_5 : Rule := ⟨.direct, "市和区县人民政府住房城乡建设主管部门", "海绵城市建设管理的综合协调、规划编制实施、技术指导、监督考核等工作"⟩
theorem rule_23566d75acb0_5 (x : Record) :
    assess check_23566d75acb0_5 x = .missing ↔
      x.inScope check_23566d75acb0_5.office check_23566d75acb0_5.matter = .yes ∧
      allocation check_23566d75acb0_5 x = .yes ∧ x.performed check_23566d75acb0_5.office check_23566d75acb0_5.matter = .no :=
  missing_iff _ _
example : tests check_23566d75acb0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第五条（节选）　市、县（区）人民政府住房城乡建设主管部门负责物业管理活动的指导和监督管理。
直接负责事项
-/
def check_a28ed77b1bf1_5 : Rule := ⟨.direct, "市、县（区）人民政府住房城乡建设主管部门", "物业管理活动的指导和监督管理"⟩
theorem rule_a28ed77b1bf1_5 (x : Record) :
    assess check_a28ed77b1bf1_5 x = .missing ↔
      x.inScope check_a28ed77b1bf1_5.office check_a28ed77b1bf1_5.matter = .yes ∧
      allocation check_a28ed77b1bf1_5 x = .yes ∧ x.performed check_a28ed77b1bf1_5.office check_a28ed77b1bf1_5.matter = .no :=
  missing_iff _ _
example : tests check_a28ed77b1bf1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第六条（节选）　市、县（区）人民政府环境卫生主管部门负责生活垃圾分类管理工作的组织、协调、指导和监督。
直接负责事项
-/
def check_9ddc0d9a03f8_6 : Rule := ⟨.direct, "市、县（区）人民政府环境卫生主管部门", "生活垃圾分类管理工作的组织、协调、指导和监督"⟩
theorem rule_9ddc0d9a03f8_6 (x : Record) :
    assess check_9ddc0d9a03f8_6 x = .missing ↔
      x.inScope check_9ddc0d9a03f8_6.office check_9ddc0d9a03f8_6.matter = .yes ∧
      allocation check_9ddc0d9a03f8_6 x = .yes ∧ x.performed check_9ddc0d9a03f8_6.office check_9ddc0d9a03f8_6.matter = .no :=
  missing_iff _ _
example : tests check_9ddc0d9a03f8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第六条（节选）　市、县（区）人民政府文化主管部门负责白酒历史文化遗产保护和发展工作。
直接负责事项
-/
def check_98c468a8704c_6 : Rule := ⟨.direct, "市、县（区）人民政府文化主管部门", "白酒历史文化遗产保护和发展工作"⟩
theorem rule_98c468a8704c_6 (x : Record) :
    assess check_98c468a8704c_6 x = .missing ↔
      x.inScope check_98c468a8704c_6.office check_98c468a8704c_6.matter = .yes ∧
      allocation check_98c468a8704c_6 x = .yes ∧ x.performed check_98c468a8704c_6.office check_98c468a8704c_6.matter = .no :=
  missing_iff _ _
example : tests check_98c468a8704c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第七条（节选）　市、县（区）人民政府文化和旅游、退役军人事务、经济和信息化、住房城乡建设等主管部门按照各自职责，负责红色资源保护传承的具体工作。
职责分工事项
-/
def check_4236045c0ac9_7 : Rule := ⟨.allocated, "市、县（区）人民政府文化和旅游、退役军人事务、经济和信息化、住房城乡建设等主管部门", "负责红色资源保护传承的具体工作"⟩
theorem rule_4236045c0ac9_7 (x : Record) :
    assess check_4236045c0ac9_7 x = .missing ↔
      x.inScope check_4236045c0ac9_7.office check_4236045c0ac9_7.matter = .yes ∧
      allocation check_4236045c0ac9_7 x = .yes ∧ x.performed check_4236045c0ac9_7.office check_4236045c0ac9_7.matter = .no :=
  missing_iff _ _
example : tests check_4236045c0ac9_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第六条（节选）　区人民政府城市管理行政执法部门负责本行政区域城市规划区内的违法建设查处工作；
直接负责事项
-/
def check_c33ddbb2cd12_6 : Rule := ⟨.direct, "区人民政府城市管理行政执法部门", "本行政区域城市规划区内的违法建设查处工作"⟩
theorem rule_c33ddbb2cd12_6 (x : Record) :
    assess check_c33ddbb2cd12_6 x = .missing ↔
      x.inScope check_c33ddbb2cd12_6.office check_c33ddbb2cd12_6.matter = .yes ∧
      allocation check_c33ddbb2cd12_6 x = .yes ∧ x.performed check_c33ddbb2cd12_6.office check_c33ddbb2cd12_6.matter = .no :=
  missing_iff _ _
example : tests check_c33ddbb2cd12_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第七条（节选）　市、县（区）人民政府城乡规划、住房和城乡建设、国土资源、工商行政管理、公安、消防、人民防空、经济和信息化等部门按照各自职责做好违法建设治理相关工作。
职责分工事项
-/
def check_c33ddbb2cd12_7 : Rule := ⟨.allocated, "市、县（区）人民政府城乡规划、住房和城乡建设、国土资源、工商行政管理、公安、消防、人民防空、经济和信息化等部门", "做好违法建设治理相关工作"⟩
theorem rule_c33ddbb2cd12_7 (x : Record) :
    assess check_c33ddbb2cd12_7 x = .missing ↔
      x.inScope check_c33ddbb2cd12_7.office check_c33ddbb2cd12_7.matter = .yes ∧
      allocation check_c33ddbb2cd12_7 x = .yes ∧ x.performed check_c33ddbb2cd12_7.office check_c33ddbb2cd12_7.matter = .no :=
  missing_iff _ _
example : tests check_c33ddbb2cd12_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
