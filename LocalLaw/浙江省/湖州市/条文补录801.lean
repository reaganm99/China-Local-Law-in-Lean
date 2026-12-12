import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第五条（节选）　文化和旅游部门负责乡村旅游促进工作的统筹、协调和推进。
直接负责事项
-/
def check_3e788260db51_5 : Rule := ⟨.direct, "文化和旅游部门", "乡村旅游促进工作的统筹、协调和推进"⟩
theorem rule_3e788260db51_5 (x : Record) :
    assess check_3e788260db51_5 x = .missing ↔
      x.inScope check_3e788260db51_5.office check_3e788260db51_5.matter = .yes ∧
      allocation check_3e788260db51_5 x = .yes ∧ x.performed check_3e788260db51_5.office check_3e788260db51_5.matter = .no :=
  missing_iff _ _
example : tests check_3e788260db51_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源和规划、住房和城乡建设、农业农村、卫生健康、应急管理、城市管理、消防救援等部门和机构应当按照各自职责，做好农贸市场监督管理相关工作。
职责分工事项
-/
def check_c6dcdc1f69a7_5 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源和规划、住房和城乡建设、农业农村、卫生健康、应急管理、城市管理、消防救援等部门和机构", "做好农贸市场监督管理相关工作"⟩
theorem rule_c6dcdc1f69a7_5 (x : Record) :
    assess check_c6dcdc1f69a7_5 x = .missing ↔
      x.inScope check_c6dcdc1f69a7_5.office check_c6dcdc1f69a7_5.matter = .yes ∧
      allocation check_c6dcdc1f69a7_5 x = .yes ∧ x.performed check_c6dcdc1f69a7_5.office check_c6dcdc1f69a7_5.matter = .no :=
  missing_iff _ _
example : tests check_c6dcdc1f69a7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第五条（节选）　体育主管部门负责城乡社区体育健身设施管理工作的统筹、监督和指导。
直接负责事项
-/
def check_62ccfc1bdc97_5 : Rule := ⟨.direct, "体育主管部门", "城乡社区体育健身设施管理工作的统筹、监督和指导"⟩
theorem rule_62ccfc1bdc97_5 (x : Record) :
    assess check_62ccfc1bdc97_5 x = .missing ↔
      x.inScope check_62ccfc1bdc97_5.office check_62ccfc1bdc97_5.matter = .yes ∧
      allocation check_62ccfc1bdc97_5 x = .yes ∧ x.performed check_62ccfc1bdc97_5.office check_62ccfc1bdc97_5.matter = .no :=
  missing_iff _ _
example : tests check_62ccfc1bdc97_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第五条（节选）　发展和改革部门负责能源结构调整及相关监督管理工作。
直接负责事项
-/
def check_7dcdbfa21c99_5 : Rule := ⟨.direct, "发展和改革部门", "能源结构调整及相关监督管理工作"⟩
theorem rule_7dcdbfa21c99_5 (x : Record) :
    assess check_7dcdbfa21c99_5 x = .missing ↔
      x.inScope check_7dcdbfa21c99_5.office check_7dcdbfa21c99_5.matter = .yes ∧
      allocation check_7dcdbfa21c99_5 x = .yes ∧ x.performed check_7dcdbfa21c99_5.office check_7dcdbfa21c99_5.matter = .no :=
  missing_iff _ _
example : tests check_7dcdbfa21c99_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第五条（节选）　水行政主管部门负责组织、监督辖区内太湖溇港遗产的保护、传承和利用工作。
直接负责事项
-/
def check_4757eb847b6e_5 : Rule := ⟨.direct, "水行政主管部门", "组织、监督辖区内太湖溇港遗产的保护、传承和利用工作"⟩
theorem rule_4757eb847b6e_5 (x : Record) :
    assess check_4757eb847b6e_5 x = .missing ↔
      x.inScope check_4757eb847b6e_5.office check_4757eb847b6e_5.matter = .yes ∧
      allocation check_4757eb847b6e_5 x = .yes ∧ x.performed check_4757eb847b6e_5.office check_4757eb847b6e_5.matter = .no :=
  missing_iff _ _
example : tests check_4757eb847b6e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第五条（节选）　发展和改革、经济和信息化、公安、财政、人力资源和社会保障、自然资源和规划、建设、市场监督管理、税务、网信等有关部门按照各自职责，做好客运出租汽车管理工作。
职责分工事项
-/
def check_7a0e1e066337_5 : Rule := ⟨.allocated, "发展和改革、经济和信息化、公安、财政、人力资源和社会保障、自然资源和规划、建设、市场监督管理、税务、网信等有关部门", "做好客运出租汽车管理工作"⟩
theorem rule_7a0e1e066337_5 (x : Record) :
    assess check_7a0e1e066337_5 x = .missing ↔
      x.inScope check_7a0e1e066337_5.office check_7a0e1e066337_5.matter = .yes ∧
      allocation check_7a0e1e066337_5 x = .yes ∧ x.performed check_7a0e1e066337_5.office check_7a0e1e066337_5.matter = .no :=
  missing_iff _ _
example : tests check_7a0e1e066337_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第三条（节选）　市、区县人民政府市容环境卫生行政主管部门负责市容和环境卫生管理工作。
直接负责事项
-/
def check_772446791586_3 : Rule := ⟨.direct, "市、区县人民政府市容环境卫生行政主管部门", "市容和环境卫生管理工作"⟩
theorem rule_772446791586_3 (x : Record) :
    assess check_772446791586_3 x = .missing ↔
      x.inScope check_772446791586_3.office check_772446791586_3.matter = .yes ∧
      allocation check_772446791586_3 x = .yes ∧ x.performed check_772446791586_3.office check_772446791586_3.matter = .no :=
  missing_iff _ _
example : tests check_772446791586_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第五条（节选）　交通运输主管部门负责智能网联车辆在交通运输领域的相关协调和管理工作。
直接负责事项
-/
def check_88b65eb38de8_5 : Rule := ⟨.direct, "交通运输主管部门", "智能网联车辆在交通运输领域的相关协调和管理工作"⟩
theorem rule_88b65eb38de8_5 (x : Record) :
    assess check_88b65eb38de8_5 x = .missing ↔
      x.inScope check_88b65eb38de8_5.office check_88b65eb38de8_5.matter = .yes ∧
      allocation check_88b65eb38de8_5 x = .yes ∧ x.performed check_88b65eb38de8_5.office check_88b65eb38de8_5.matter = .no :=
  missing_iff _ _
example : tests check_88b65eb38de8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第六条（节选）　发展和改革、科技、财政、自然资源和规划、生态环境、建设、交通运输、水行政、综合行政执法等部门按照各自职责，做好桑基鱼塘系统保护相关工作。
职责分工事项
-/
def check_84f01610e703_6 : Rule := ⟨.allocated, "发展和改革、科技、财政、自然资源和规划、生态环境、建设、交通运输、水行政、综合行政执法等部门", "做好桑基鱼塘系统保护相关工作"⟩
theorem rule_84f01610e703_6 (x : Record) :
    assess check_84f01610e703_6 x = .missing ↔
      x.inScope check_84f01610e703_6.office check_84f01610e703_6.matter = .yes ∧
      allocation check_84f01610e703_6 x = .yes ∧ x.performed check_84f01610e703_6.office check_84f01610e703_6.matter = .no :=
  missing_iff _ _
example : tests check_84f01610e703_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第五条（节选）　发展和改革、教育、人力资源和社会保障、自然资源和规划、建设、农业农村、科技、财政、商务等部门按照各自职责做好湖笔保护、发展以及相关监督管理工作。
职责分工事项
-/
def check_c360b4b296aa_5 : Rule := ⟨.allocated, "发展和改革、教育、人力资源和社会保障、自然资源和规划、建设、农业农村、科技、财政、商务等部门", "做好湖笔保护、发展以及相关监督管理工作"⟩
theorem rule_c360b4b296aa_5 (x : Record) :
    assess check_c360b4b296aa_5 x = .missing ↔
      x.inScope check_c360b4b296aa_5.office check_c360b4b296aa_5.matter = .yes ∧
      allocation check_c360b4b296aa_5 x = .yes ∧ x.performed check_c360b4b296aa_5.office check_c360b4b296aa_5.matter = .no :=
  missing_iff _ _
example : tests check_c360b4b296aa_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第五条（节选）　发展改革、公安、司法行政、财政、自然资源和规划、生态环境、应急管理、市场监督管理、人民防空、大数据、综合行政执法等部门应当按照各自职责，做好相关的监督管理工作。
职责分工事项
-/
def check_4b20664d0edc_5 : Rule := ⟨.allocated, "发展改革、公安、司法行政、财政、自然资源和规划、生态环境、应急管理、市场监督管理、人民防空、大数据、综合行政执法等部门", "做好相关的监督管理工作"⟩
theorem rule_4b20664d0edc_5 (x : Record) :
    assess check_4b20664d0edc_5 x = .missing ↔
      x.inScope check_4b20664d0edc_5.office check_4b20664d0edc_5.matter = .yes ∧
      allocation check_4b20664d0edc_5 x = .yes ∧ x.performed check_4b20664d0edc_5.office check_4b20664d0edc_5.matter = .no :=
  missing_iff _ _
example : tests check_4b20664d0edc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第六条（节选）　发展和改革部门负责统筹推进绿色低碳发展、生态产品价值实现等工作。
直接负责事项
-/
def check_8e345b48dcf6_6 : Rule := ⟨.direct, "发展和改革部门", "统筹推进绿色低碳发展、生态产品价值实现等工作"⟩
theorem rule_8e345b48dcf6_6 (x : Record) :
    assess check_8e345b48dcf6_6 x = .missing ↔
      x.inScope check_8e345b48dcf6_6.office check_8e345b48dcf6_6.matter = .yes ∧
      allocation check_8e345b48dcf6_6 x = .yes ∧ x.performed check_8e345b48dcf6_6.office check_8e345b48dcf6_6.matter = .no :=
  missing_iff _ _
example : tests check_8e345b48dcf6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第四条（节选）　市、县（区）人民政府特种设备安全监督管理部门负责本行政区域内电梯使用安全监督管理工作。
直接负责事项
-/
def check_f53673ae11d6_4 : Rule := ⟨.direct, "市、县（区）人民政府特种设备安全监督管理部门", "本行政区域内电梯使用安全监督管理工作"⟩
theorem rule_f53673ae11d6_4 (x : Record) :
    assess check_f53673ae11d6_4 x = .missing ↔
      x.inScope check_f53673ae11d6_4.office check_f53673ae11d6_4.matter = .yes ∧
      allocation check_f53673ae11d6_4 x = .yes ∧ x.performed check_f53673ae11d6_4.office check_f53673ae11d6_4.matter = .no :=
  missing_iff _ _
example : tests check_f53673ae11d6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第五条（节选）　综合行政执法部门负责车辆停放管理工作的统筹、协调和推进。
直接负责事项
-/
def check_613df14624c2_5 : Rule := ⟨.direct, "综合行政执法部门", "车辆停放管理工作的统筹、协调和推进"⟩
theorem rule_613df14624c2_5 (x : Record) :
    assess check_613df14624c2_5 x = .missing ↔
      x.inScope check_613df14624c2_5.office check_613df14624c2_5.matter = .yes ∧
      allocation check_613df14624c2_5 x = .yes ∧ x.performed check_613df14624c2_5.office check_613df14624c2_5.matter = .no :=
  missing_iff _ _
example : tests check_613df14624c2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第六条（节选）　其他部门和机构按照各自职责，做好青年入乡发展促进相关工作。
职责分工事项
-/
def check_ffaaabdffade_6 : Rule := ⟨.allocated, "其他部门和机构", "做好青年入乡发展促进相关工作"⟩
theorem rule_ffaaabdffade_6 (x : Record) :
    assess check_ffaaabdffade_6 x = .missing ↔
      x.inScope check_ffaaabdffade_6.office check_ffaaabdffade_6.matter = .yes ∧
      allocation check_ffaaabdffade_6 x = .yes ∧ x.performed check_ffaaabdffade_6.office check_ffaaabdffade_6.matter = .no :=
  missing_iff _ _
example : tests check_ffaaabdffade_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十五条（节选）　市、区县司法行政部门负责指导本行政区域的人民调解工作。
直接负责事项
-/
def check_eaa655a05615_35 : Rule := ⟨.direct, "市、区县司法行政部门", "指导本行政区域的人民调解工作"⟩
theorem rule_eaa655a05615_35 (x : Record) :
    assess check_eaa655a05615_35 x = .missing ↔
      x.inScope check_eaa655a05615_35.office check_eaa655a05615_35.matter = .yes ∧
      allocation check_eaa655a05615_35 x = .yes ∧ x.performed check_eaa655a05615_35.office check_eaa655a05615_35.matter = .no :=
  missing_iff _ _
example : tests check_eaa655a05615_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
