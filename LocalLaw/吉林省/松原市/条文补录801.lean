import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第五条（节选）　市、县（市、区）农业农村主管部门负责本行政区域内农村人居环境治理的综合协调和组织推动工作。
直接负责事项
-/
def check_9ba7285563b9_5 : Rule := ⟨.direct, "市、县（市、区）农业农村主管部门", "本行政区域内农村人居环境治理的综合协调和组织推动工作"⟩
theorem rule_9ba7285563b9_5 (x : Record) :
    assess check_9ba7285563b9_5 x = .missing ↔
      x.inScope check_9ba7285563b9_5.office check_9ba7285563b9_5.matter = .yes ∧
      allocation check_9ba7285563b9_5 x = .yes ∧ x.performed check_9ba7285563b9_5.office check_9ba7285563b9_5.matter = .no :=
  missing_iff _ _
example : tests check_9ba7285563b9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第二十九条（节选）　林业和草原主管部门负责乡村绿化监督指导。
直接负责事项
-/
def check_9ba7285563b9_29 : Rule := ⟨.direct, "林业和草原主管部门", "乡村绿化监督指导"⟩
theorem rule_9ba7285563b9_29 (x : Record) :
    assess check_9ba7285563b9_29 x = .missing ↔
      x.inScope check_9ba7285563b9_29.office check_9ba7285563b9_29.matter = .yes ∧
      allocation check_9ba7285563b9_29 x = .yes ∧ x.performed check_9ba7285563b9_29.office check_9ba7285563b9_29.matter = .no :=
  missing_iff _ _
example : tests check_9ba7285563b9_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十二条（节选）　县级交通运输部门负责对乡道、村道的养护进行技术指导；
直接负责事项
-/
def check_9ba7285563b9_32 : Rule := ⟨.direct, "县级交通运输部门", "对乡道、村道的养护进行技术指导"⟩
theorem rule_9ba7285563b9_32 (x : Record) :
    assess check_9ba7285563b9_32 x = .missing ↔
      x.inScope check_9ba7285563b9_32.office check_9ba7285563b9_32.matter = .yes ∧
      allocation check_9ba7285563b9_32 x = .yes ∧ x.performed check_9ba7285563b9_32.office check_9ba7285563b9_32.matter = .no :=
  missing_iff _ _
example : tests check_9ba7285563b9_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十三条（节选）　市、县（市、区）人民政府生态环境主管部门负责畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_9ba7285563b9_43 : Rule := ⟨.direct, "市、县（市、区）人民政府生态环境主管部门", "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_9ba7285563b9_43 (x : Record) :
    assess check_9ba7285563b9_43 x = .missing ↔
      x.inScope check_9ba7285563b9_43.office check_9ba7285563b9_43.matter = .yes ∧
      allocation check_9ba7285563b9_43 x = .yes ∧ x.performed check_9ba7285563b9_43.office check_9ba7285563b9_43.matter = .no :=
  missing_iff _ _
example : tests check_9ba7285563b9_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第五条（节选）　市城市供热主管部门负责本市市区内的城市供热管理工作。
直接负责事项
-/
def check_940757cafb8c_5 : Rule := ⟨.direct, "市城市供热主管部门", "本市市区内的城市供热管理工作"⟩
theorem rule_940757cafb8c_5 (x : Record) :
    assess check_940757cafb8c_5 x = .missing ↔
      x.inScope check_940757cafb8c_5.office check_940757cafb8c_5.matter = .yes ∧
      allocation check_940757cafb8c_5 x = .yes ∧ x.performed check_940757cafb8c_5.office check_940757cafb8c_5.matter = .no :=
  missing_iff _ _
example : tests check_940757cafb8c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第六条（节选）　公园和广场管理机构负责公园和广场的日常管理和服务工作。
直接负责事项
-/
def check_eabaa9c45c24_6 : Rule := ⟨.direct, "公园和广场管理机构", "公园和广场的日常管理和服务工作"⟩
theorem rule_eabaa9c45c24_6 (x : Record) :
    assess check_eabaa9c45c24_6 x = .missing ↔
      x.inScope check_eabaa9c45c24_6.office check_eabaa9c45c24_6.matter = .yes ∧
      allocation check_eabaa9c45c24_6 x = .yes ∧ x.performed check_eabaa9c45c24_6.office check_eabaa9c45c24_6.matter = .no :=
  missing_iff _ _
example : tests check_eabaa9c45c24_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第三条（节选）　市人民政府城市市容和环境卫生行政主管部门负责本市市容和环境卫生管理工作。
直接负责事项
-/
def check_aa906319a45d_3 : Rule := ⟨.direct, "市人民政府城市市容和环境卫生行政主管部门", "本市市容和环境卫生管理工作"⟩
theorem rule_aa906319a45d_3 (x : Record) :
    assess check_aa906319a45d_3 x = .missing ↔
      x.inScope check_aa906319a45d_3.office check_aa906319a45d_3.matter = .yes ∧
      allocation check_aa906319a45d_3 x = .yes ∧ x.performed check_aa906319a45d_3.office check_aa906319a45d_3.matter = .no :=
  missing_iff _ _
example : tests check_aa906319a45d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第四条（节选）　城市管理部门负责辖区内建筑垃圾监督管理工作。
直接负责事项
-/
def check_3ab3ac688d78_4 : Rule := ⟨.direct, "城市管理部门", "辖区内建筑垃圾监督管理工作"⟩
theorem rule_3ab3ac688d78_4 (x : Record) :
    assess check_3ab3ac688d78_4 x = .missing ↔
      x.inScope check_3ab3ac688d78_4.office check_3ab3ac688d78_4.matter = .yes ∧
      allocation check_3ab3ac688d78_4 x = .yes ∧ x.performed check_3ab3ac688d78_4.office check_3ab3ac688d78_4.matter = .no :=
  missing_iff _ _
example : tests check_3ab3ac688d78_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第五条（节选）　市、县（市）人民政府城市绿化主管部门负责城市规划区内城市绿化的监督管理工作。
直接负责事项
-/
def check_30543a89d603_5 : Rule := ⟨.direct, "市、县（市）人民政府城市绿化主管部门", "城市规划区内城市绿化的监督管理工作"⟩
theorem rule_30543a89d603_5 (x : Record) :
    assess check_30543a89d603_5 x = .missing ↔
      x.inScope check_30543a89d603_5.office check_30543a89d603_5.matter = .yes ∧
      allocation check_30543a89d603_5 x = .yes ∧ x.performed check_30543a89d603_5.office check_30543a89d603_5.matter = .no :=
  missing_iff _ _
example : tests check_30543a89d603_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十九条（节选）　自然资源、住房城乡建设、城市管理行政执法、市场监管等部门按各自职责对海绵城市建设和运营维护情况进行监督检查。
职责分工事项
-/
def check_cf90b48eede3_29 : Rule := ⟨.allocated, "自然资源、住房城乡建设、城市管理行政执法、市场监管等部门", "对海绵城市建设和运营维护情况进行监督检查"⟩
theorem rule_cf90b48eede3_29 (x : Record) :
    assess check_cf90b48eede3_29 x = .missing ↔
      x.inScope check_cf90b48eede3_29.office check_cf90b48eede3_29.matter = .yes ∧
      allocation check_cf90b48eede3_29 x = .yes ∧ x.performed check_cf90b48eede3_29.office check_cf90b48eede3_29.matter = .no :=
  missing_iff _ _
example : tests check_cf90b48eede3_29 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第五条（节选）　市城市管理主管部门负责本市生活垃圾分类管理工作。
直接负责事项
-/
def check_ce6447a3e0bb_5 : Rule := ⟨.direct, "市城市管理主管部门", "本市生活垃圾分类管理工作"⟩
theorem rule_ce6447a3e0bb_5 (x : Record) :
    assess check_ce6447a3e0bb_5 x = .missing ↔
      x.inScope check_ce6447a3e0bb_5.office check_ce6447a3e0bb_5.matter = .yes ∧
      allocation check_ce6447a3e0bb_5 x = .yes ∧ x.performed check_ce6447a3e0bb_5.office check_ce6447a3e0bb_5.matter = .no :=
  missing_iff _ _
example : tests check_ce6447a3e0bb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
