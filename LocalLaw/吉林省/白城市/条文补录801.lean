import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第六条（节选）　市、县（市、区）人民政府旅游主管部门负责本行政区域内乡村旅游的统筹协调、综合指导、公共服务和监督管理等工作。
直接负责事项
-/
def check_35e5170346a1_6 : Rule := ⟨.direct, "市、县（市、区）人民政府旅游主管部门", "本行政区域内乡村旅游的统筹协调、综合指导、公共服务和监督管理等工作"⟩
theorem rule_35e5170346a1_6 (x : Record) :
    assess check_35e5170346a1_6 x = .missing ↔
      x.inScope check_35e5170346a1_6.office check_35e5170346a1_6.matter = .yes ∧
      allocation check_35e5170346a1_6 x = .yes ∧ x.performed check_35e5170346a1_6.office check_35e5170346a1_6.matter = .no :=
  missing_iff _ _
example : tests check_35e5170346a1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责本行政区域内农村人居环境治理综合协调、组织推动和监督管理工作。
直接负责事项
-/
def check_b649b4c03e2e_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "本行政区域内农村人居环境治理综合协调、组织推动和监督管理工作"⟩
theorem rule_b649b4c03e2e_5 (x : Record) :
    assess check_b649b4c03e2e_5 x = .missing ↔
      x.inScope check_b649b4c03e2e_5.office check_b649b4c03e2e_5.matter = .yes ∧
      allocation check_b649b4c03e2e_5 x = .yes ∧ x.performed check_b649b4c03e2e_5.office check_b649b4c03e2e_5.matter = .no :=
  missing_iff _ _
example : tests check_b649b4c03e2e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第六条（节选）　市场监督管理、工业和信息化、发展改革、自然资源、生态环境、文化和旅游、卫生健康、气象、司法行政、财政等部门按照各自职责，共同做好农村道路交通安全管理工作。
职责分工事项
-/
def check_909a72c6ec99_6 : Rule := ⟨.allocated, "市场监督管理、工业和信息化、发展改革、自然资源、生态环境、文化和旅游、卫生健康、气象、司法行政、财政等部门", "共同做好农村道路交通安全管理工作"⟩
theorem rule_909a72c6ec99_6 (x : Record) :
    assess check_909a72c6ec99_6 x = .missing ↔
      x.inScope check_909a72c6ec99_6.office check_909a72c6ec99_6.matter = .yes ∧
      allocation check_909a72c6ec99_6 x = .yes ∧ x.performed check_909a72c6ec99_6.office check_909a72c6ec99_6.matter = .no :=
  missing_iff _ _
example : tests check_909a72c6ec99_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第六条（节选）　市、区人民政府发展改革、公安、财政、自然资源、住房城乡建设、生态环境、交通运输、水利、农业农村、林业草原等部门在各自的职责范围内，负责城址保护有关工作。
职责分工事项
-/
def check_ad708deb756c_6 : Rule := ⟨.allocated, "市、区人民政府发展改革、公安、财政、自然资源、住房城乡建设、生态环境、交通运输、水利、农业农村、林业草原等部门", "负责城址保护有关工作"⟩
theorem rule_ad708deb756c_6 (x : Record) :
    assess check_ad708deb756c_6 x = .missing ↔
      x.inScope check_ad708deb756c_6.office check_ad708deb756c_6.matter = .yes ∧
      allocation check_ad708deb756c_6 x = .yes ∧ x.performed check_ad708deb756c_6.office check_ad708deb756c_6.matter = .no :=
  missing_iff _ _
example : tests check_ad708deb756c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第六条（节选）　市住房和城乡建设部门负责市属城市公园的建设、运行维护等工作。
直接负责事项
-/
def check_44e3bef40776_6 : Rule := ⟨.direct, "市住房和城乡建设部门", "市属城市公园的建设、运行维护等工作"⟩
theorem rule_44e3bef40776_6 (x : Record) :
    assess check_44e3bef40776_6 x = .missing ↔
      x.inScope check_44e3bef40776_6.office check_44e3bef40776_6.matter = .yes ∧
      allocation check_44e3bef40776_6 x = .yes ∧ x.performed check_44e3bef40776_6.office check_44e3bef40776_6.matter = .no :=
  missing_iff _ _
example : tests check_44e3bef40776_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第四条（节选）　市、县（市、区）人民政府城市绿化行政主管部门负责本辖区的城市绿化工作。
直接负责事项
-/
def check_4759872cec30_4 : Rule := ⟨.direct, "市、县（市、区）人民政府城市绿化行政主管部门", "本辖区的城市绿化工作"⟩
theorem rule_4759872cec30_4 (x : Record) :
    assess check_4759872cec30_4 x = .missing ↔
      x.inScope check_4759872cec30_4.office check_4759872cec30_4.matter = .yes ∧
      allocation check_4759872cec30_4 x = .yes ∧ x.performed check_4759872cec30_4.office check_4759872cec30_4.matter = .no :=
  missing_iff _ _
example : tests check_4759872cec30_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第六条（节选）　旅游区管理机构负责旅游区的保护、利用和日常管理工作。
直接负责事项
-/
def check_84e558ed9ea2_6 : Rule := ⟨.direct, "旅游区管理机构", "旅游区的保护、利用和日常管理工作"⟩
theorem rule_84e558ed9ea2_6 (x : Record) :
    assess check_84e558ed9ea2_6 x = .missing ↔
      x.inScope check_84e558ed9ea2_6.office check_84e558ed9ea2_6.matter = .yes ∧
      allocation check_84e558ed9ea2_6 x = .yes ∧ x.performed check_84e558ed9ea2_6.office check_84e558ed9ea2_6.matter = .no :=
  missing_iff _ _
example : tests check_84e558ed9ea2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第四条（节选）　住房和城乡建设、自然资源、公安、生态环境等有关部门按照各自职责，做好市容和环境卫生管理工作。
职责分工事项
-/
def check_0a0afbdea6a5_4 : Rule := ⟨.allocated, "住房和城乡建设、自然资源、公安、生态环境等有关部门", "做好市容和环境卫生管理工作"⟩
theorem rule_0a0afbdea6a5_4 (x : Record) :
    assess check_0a0afbdea6a5_4 x = .missing ↔
      x.inScope check_0a0afbdea6a5_4.office check_0a0afbdea6a5_4.matter = .yes ∧
      allocation check_0a0afbdea6a5_4 x = .yes ∧ x.performed check_0a0afbdea6a5_4.office check_0a0afbdea6a5_4.matter = .no :=
  missing_iff _ _
example : tests check_0a0afbdea6a5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第六条（节选）　市、县（市、区）人民政府有关部门按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_54c40e0d3ebe_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_54c40e0d3ebe_6 (x : Record) :
    assess check_54c40e0d3ebe_6 x = .missing ↔
      x.inScope check_54c40e0d3ebe_6.office check_54c40e0d3ebe_6.matter = .yes ∧
      allocation check_54c40e0d3ebe_6 x = .yes ∧ x.performed check_54c40e0d3ebe_6.office check_54c40e0d3ebe_6.matter = .no :=
  missing_iff _ _
example : tests check_54c40e0d3ebe_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第六条（节选）　市、县（市、区）人民政府草原主管部门负责草原生态保护的监督管理工作。
直接负责事项
-/
def check_d2b66277f2e8_6 : Rule := ⟨.direct, "市、县（市、区）人民政府草原主管部门", "草原生态保护的监督管理工作"⟩
theorem rule_d2b66277f2e8_6 (x : Record) :
    assess check_d2b66277f2e8_6 x = .missing ↔
      x.inScope check_d2b66277f2e8_6.office check_d2b66277f2e8_6.matter = .yes ∧
      allocation check_d2b66277f2e8_6 x = .yes ∧ x.performed check_d2b66277f2e8_6.office check_d2b66277f2e8_6.matter = .no :=
  missing_iff _ _
example : tests check_d2b66277f2e8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第六条（节选）　市人民政府城市管理主管部门负责监督、检查、协调、指导、考核全市落实门前责任区管理工作。
直接负责事项
-/
def check_6a85c3729ed7_6 : Rule := ⟨.direct, "市人民政府城市管理主管部门", "监督、检查、协调、指导、考核全市落实门前责任区管理工作"⟩
theorem rule_6a85c3729ed7_6 (x : Record) :
    assess check_6a85c3729ed7_6 x = .missing ↔
      x.inScope check_6a85c3729ed7_6.office check_6a85c3729ed7_6.matter = .yes ∧
      allocation check_6a85c3729ed7_6 x = .yes ∧ x.performed check_6a85c3729ed7_6.office check_6a85c3729ed7_6.matter = .no :=
  missing_iff _ _
example : tests check_6a85c3729ed7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
