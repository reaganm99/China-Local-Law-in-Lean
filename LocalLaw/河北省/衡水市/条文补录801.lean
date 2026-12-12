import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第五条（节选）　县（市、区）市容和环境卫生行政主管部门按照各自职责，负责本辖区内的城市市容和环境卫生管理及执法工作。
职责分工事项
-/
def check_9967c2792ecc_5 : Rule := ⟨.allocated, "县（市、区）市容和环境卫生行政主管部门", "负责本辖区内的城市市容和环境卫生管理及执法工作"⟩
theorem rule_9967c2792ecc_5 (x : Record) :
    assess check_9967c2792ecc_5 x = .missing ↔
      x.inScope check_9967c2792ecc_5.office check_9967c2792ecc_5.matter = .yes ∧
      allocation check_9967c2792ecc_5 x = .yes ∧ x.performed check_9967c2792ecc_5.office check_9967c2792ecc_5.matter = .no :=
  missing_iff _ _
example : tests check_9967c2792ecc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第十条（节选）　县级生态环境主管部门负责本行政区域内非道路移动机械信息编码登记的具体工作。
直接负责事项
-/
def check_9eefe054f758_10 : Rule := ⟨.direct, "县级生态环境主管部门", "本行政区域内非道路移动机械信息编码登记的具体工作"⟩
theorem rule_9eefe054f758_10 (x : Record) :
    assess check_9eefe054f758_10 x = .missing ↔
      x.inScope check_9eefe054f758_10.office check_9eefe054f758_10.matter = .yes ∧
      allocation check_9eefe054f758_10 x = .yes ∧ x.performed check_9eefe054f758_10.office check_9eefe054f758_10.matter = .no :=
  missing_iff _ _
example : tests check_9eefe054f758_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第四条（节选）　市邮政管理部门负责本市行政区域内快递业的监督管理工作。
直接负责事项
-/
def check_fcc82348d1ae_4 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内快递业的监督管理工作"⟩
theorem rule_fcc82348d1ae_4 (x : Record) :
    assess check_fcc82348d1ae_4 x = .missing ↔
      x.inScope check_fcc82348d1ae_4.office check_fcc82348d1ae_4.matter = .yes ∧
      allocation check_fcc82348d1ae_4 x = .yes ∧ x.performed check_fcc82348d1ae_4.office check_fcc82348d1ae_4.matter = .no :=
  missing_iff _ _
example : tests check_fcc82348d1ae_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_a072fd6734b9_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_a072fd6734b9_5 (x : Record) :
    assess check_a072fd6734b9_5 x = .missing ↔
      x.inScope check_a072fd6734b9_5.office check_a072fd6734b9_5.matter = .yes ∧
      allocation check_a072fd6734b9_5 x = .yes ∧ x.performed check_a072fd6734b9_5.office check_a072fd6734b9_5.matter = .no :=
  missing_iff _ _
example : tests check_a072fd6734b9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第四条（节选）　本市各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_ccd1e62d2979_4 : Rule := ⟨.direct, "本市各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_ccd1e62d2979_4 (x : Record) :
    assess check_ccd1e62d2979_4 x = .missing ↔
      x.inScope check_ccd1e62d2979_4.office check_ccd1e62d2979_4.matter = .yes ∧
      allocation check_ccd1e62d2979_4 x = .yes ∧ x.performed check_ccd1e62d2979_4.office check_ccd1e62d2979_4.matter = .no :=
  missing_iff _ _
example : tests check_ccd1e62d2979_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十二条（节选）　大运河（衡水段）沿线市、县（市、区）人民政府文化和旅游主管部门、文物行政主管部门负责本行政区域内的大运河物质文化遗产保护利用工作。
直接负责事项
-/
def check_ccd1e62d2979_12 : Rule := ⟨.direct, "大运河（衡水段）沿线市、县（市、区）人民政府文化和旅游主管部门、文物行政主管部门", "本行政区域内的大运河物质文化遗产保护利用工作"⟩
theorem rule_ccd1e62d2979_12 (x : Record) :
    assess check_ccd1e62d2979_12 x = .missing ↔
      x.inScope check_ccd1e62d2979_12.office check_ccd1e62d2979_12.matter = .yes ∧
      allocation check_ccd1e62d2979_12 x = .yes ∧ x.performed check_ccd1e62d2979_12.office check_ccd1e62d2979_12.matter = .no :=
  missing_iff _ _
example : tests check_ccd1e62d2979_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_3c3275fb22f5_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_3c3275fb22f5_5 (x : Record) :
    assess check_3c3275fb22f5_5 x = .missing ↔
      x.inScope check_3c3275fb22f5_5.office check_3c3275fb22f5_5.matter = .yes ∧
      allocation check_3c3275fb22f5_5 x = .yes ∧ x.performed check_3c3275fb22f5_5.office check_3c3275fb22f5_5.matter = .no :=
  missing_iff _ _
example : tests check_3c3275fb22f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第五条（节选）　市、县级人民政府水行政主管部门负责本行政区域节水工作。
直接负责事项
-/
def check_3c866d3e024b_5 : Rule := ⟨.direct, "市、县级人民政府水行政主管部门", "本行政区域节水工作"⟩
theorem rule_3c866d3e024b_5 (x : Record) :
    assess check_3c866d3e024b_5 x = .missing ↔
      x.inScope check_3c866d3e024b_5.office check_3c866d3e024b_5.matter = .yes ∧
      allocation check_3c866d3e024b_5 x = .yes ∧ x.performed check_3c866d3e024b_5.office check_3c866d3e024b_5.matter = .no :=
  missing_iff _ _
example : tests check_3c866d3e024b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第六条（节选）　环境保护、水务、林业、农牧、发展改革、旅游、公安、国土资源、城乡规划、住房和城乡建设、财政、交通、教育等主管部门按照各自职责做好衡水湖水质保护与管理工作。
职责分工事项
-/
def check_d15d64d8fec7_6 : Rule := ⟨.allocated, "环境保护、水务、林业、农牧、发展改革、旅游、公安、国土资源、城乡规划、住房和城乡建设、财政、交通、教育等主管部门", "做好衡水湖水质保护与管理工作"⟩
theorem rule_d15d64d8fec7_6 (x : Record) :
    assess check_d15d64d8fec7_6 x = .missing ↔
      x.inScope check_d15d64d8fec7_6.office check_d15d64d8fec7_6.matter = .yes ∧
      allocation check_d15d64d8fec7_6 x = .yes ∧ x.performed check_d15d64d8fec7_6.office check_d15d64d8fec7_6.matter = .no :=
  missing_iff _ _
example : tests check_d15d64d8fec7_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
