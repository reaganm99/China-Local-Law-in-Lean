import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第五条（节选）　市人民政府市容环境卫生主管部门负责全市市容和环境卫生管理工作。
直接负责事项
-/
def check_7241e41a0088_5 : Rule := ⟨.direct, "市人民政府市容环境卫生主管部门", "全市市容和环境卫生管理工作"⟩
theorem rule_7241e41a0088_5 (x : Record) :
    assess check_7241e41a0088_5 x = .missing ↔
      x.inScope check_7241e41a0088_5.office check_7241e41a0088_5.matter = .yes ∧
      allocation check_7241e41a0088_5 x = .yes ∧ x.performed check_7241e41a0088_5.office check_7241e41a0088_5.matter = .no :=
  missing_iff _ _
example : tests check_7241e41a0088_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第四条（节选）　发展改革、财政、自然资源和规划、行政审批、住建、城管综合执法、林业和草原、交通运输、水务、生态环境等部门按照各自职责做好相关工作。
职责分工事项
-/
def check_61063d1d4b35_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、行政审批、住建、城管综合执法、林业和草原、交通运输、水务、生态环境等部门", "做好相关工作"⟩
theorem rule_61063d1d4b35_4 (x : Record) :
    assess check_61063d1d4b35_4 x = .missing ↔
      x.inScope check_61063d1d4b35_4.office check_61063d1d4b35_4.matter = .yes ∧
      allocation check_61063d1d4b35_4 x = .yes ∧ x.performed check_61063d1d4b35_4.office check_61063d1d4b35_4.matter = .no :=
  missing_iff _ _
example : tests check_61063d1d4b35_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第五条（节选）　市人民政府林业和草原主管部门负责组织、协调、监督、指导官厅水库湿地保护工作。
直接负责事项
-/
def check_9c9a72f5d49e_5 : Rule := ⟨.direct, "市人民政府林业和草原主管部门", "组织、协调、监督、指导官厅水库湿地保护工作"⟩
theorem rule_9c9a72f5d49e_5 (x : Record) :
    assess check_9c9a72f5d49e_5 x = .missing ↔
      x.inScope check_9c9a72f5d49e_5.office check_9c9a72f5d49e_5.matter = .yes ∧
      allocation check_9c9a72f5d49e_5 x = .yes ∧ x.performed check_9c9a72f5d49e_5.office check_9c9a72f5d49e_5.matter = .no :=
  missing_iff _ _
example : tests check_9c9a72f5d49e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第五条（节选）　市邮政管理机构负责本市行政区域内快递业发展规划、快递行业市场监督管理工作。
直接负责事项
-/
def check_8b7e3df0e11c_5 : Rule := ⟨.direct, "市邮政管理机构", "本市行政区域内快递业发展规划、快递行业市场监督管理工作"⟩
theorem rule_8b7e3df0e11c_5 (x : Record) :
    assess check_8b7e3df0e11c_5 x = .missing ↔
      x.inScope check_8b7e3df0e11c_5.office check_8b7e3df0e11c_5.matter = .yes ∧
      allocation check_8b7e3df0e11c_5 x = .yes ∧ x.performed check_8b7e3df0e11c_5.office check_8b7e3df0e11c_5.matter = .no :=
  missing_iff _ _
example : tests check_8b7e3df0e11c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第四条（节选）　市、县（区）精神文明建设委员会负责统筹推进本行政区域内文明行为促进工作。
直接负责事项
-/
def check_29ecb65061d1_4 : Rule := ⟨.direct, "市、县（区）精神文明建设委员会", "统筹推进本行政区域内文明行为促进工作"⟩
theorem rule_29ecb65061d1_4 (x : Record) :
    assess check_29ecb65061d1_4 x = .missing ↔
      x.inScope check_29ecb65061d1_4.office check_29ecb65061d1_4.matter = .yes ∧
      allocation check_29ecb65061d1_4 x = .yes ∧ x.performed check_29ecb65061d1_4.office check_29ecb65061d1_4.matter = .no :=
  missing_iff _ _
example : tests check_29ecb65061d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第六条（节选）　市、县级人民政府气象主管机构负责本行政区域气候资源保护和开发利用工作的监督指导。
直接负责事项
-/
def check_cdee6ecf3ff7_6 : Rule := ⟨.direct, "市、县级人民政府气象主管机构", "本行政区域气候资源保护和开发利用工作的监督指导"⟩
theorem rule_cdee6ecf3ff7_6 (x : Record) :
    assess check_cdee6ecf3ff7_6 x = .missing ↔
      x.inScope check_cdee6ecf3ff7_6.office check_cdee6ecf3ff7_6.matter = .yes ∧
      allocation check_cdee6ecf3ff7_6 x = .yes ∧ x.performed check_cdee6ecf3ff7_6.office check_cdee6ecf3ff7_6.matter = .no :=
  missing_iff _ _
example : tests check_cdee6ecf3ff7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十七条（节选）　市、县级河（湖）长制办公室负责协助本级总河（湖）长、河（湖）长开展工作。
直接负责事项
-/
def check_2d43a677dec4_37 : Rule := ⟨.direct, "市、县级河（湖）长制办公室", "协助本级总河（湖）长、河（湖）长开展工作"⟩
theorem rule_2d43a677dec4_37 (x : Record) :
    assess check_2d43a677dec4_37 x = .missing ↔
      x.inScope check_2d43a677dec4_37.office check_2d43a677dec4_37.matter = .yes ∧
      allocation check_2d43a677dec4_37 x = .yes ∧ x.performed check_2d43a677dec4_37.office check_2d43a677dec4_37.matter = .no :=
  missing_iff _ _
example : tests check_2d43a677dec4_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第四条（节选）　公安部门负责烟花爆竹的公共安全管理。
直接负责事项
-/
def check_cadff61806c5_4 : Rule := ⟨.direct, "公安部门", "烟花爆竹的公共安全管理"⟩
theorem rule_cadff61806c5_4 (x : Record) :
    assess check_cadff61806c5_4 x = .missing ↔
      x.inScope check_cadff61806c5_4.office check_cadff61806c5_4.matter = .yes ∧
      allocation check_cadff61806c5_4 x = .yes ∧ x.performed check_cadff61806c5_4.office check_cadff61806c5_4.matter = .no :=
  missing_iff _ _
example : tests check_cadff61806c5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第五条（节选）　再生资源回收主管部门负责生活垃圾中可回收物回收监管。
直接负责事项
-/
def check_1f51a4a674b7_5 : Rule := ⟨.direct, "再生资源回收主管部门", "生活垃圾中可回收物回收监管"⟩
theorem rule_1f51a4a674b7_5 (x : Record) :
    assess check_1f51a4a674b7_5 x = .missing ↔
      x.inScope check_1f51a4a674b7_5.office check_1f51a4a674b7_5.matter = .yes ∧
      allocation check_1f51a4a674b7_5 x = .yes ∧ x.performed check_1f51a4a674b7_5.office check_1f51a4a674b7_5.matter = .no :=
  missing_iff _ _
example : tests check_1f51a4a674b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十三条（节选）　市、县级人民政府及其有关部门应当根据各自职责，建立符合行业特点的生活垃圾减量工作机制。
职责分工事项
-/
def check_1f51a4a674b7_13 : Rule := ⟨.allocated, "市、县级人民政府及其有关部门", "建立符合行业特点的生活垃圾减量工作机制"⟩
theorem rule_1f51a4a674b7_13 (x : Record) :
    assess check_1f51a4a674b7_13 x = .missing ↔
      x.inScope check_1f51a4a674b7_13.office check_1f51a4a674b7_13.matter = .yes ∧
      allocation check_1f51a4a674b7_13 x = .yes ∧ x.performed check_1f51a4a674b7_13.office check_1f51a4a674b7_13.matter = .no :=
  missing_iff _ _
example : tests check_1f51a4a674b7_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第五条（节选）　市、县级人民政府负责组织和协调本行政区域内的禁牧工作。
直接负责事项
-/
def check_c0ec61b188f2_5 : Rule := ⟨.direct, "市、县级人民政府", "组织和协调本行政区域内的禁牧工作"⟩
theorem rule_c0ec61b188f2_5 (x : Record) :
    assess check_c0ec61b188f2_5 x = .missing ↔
      x.inScope check_c0ec61b188f2_5.office check_c0ec61b188f2_5.matter = .yes ∧
      allocation check_c0ec61b188f2_5 x = .yes ∧ x.performed check_c0ec61b188f2_5.office check_c0ec61b188f2_5.matter = .no :=
  missing_iff _ _
example : tests check_c0ec61b188f2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
