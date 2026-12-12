import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十二条（节选）　官厅、密云水库上游水源集水区域，应当按照有关规划，落实水源涵养工程项目，
依明示要求办理
-/
def check_cbef9b900c60_12 : Rule := ⟨"官厅、密云水库上游水源集水区域，", .instruction, "按照有关规划", "落实水源涵养工程项目"⟩
theorem rule_cbef9b900c60_12 (e : Evidence) :
    review check_cbef9b900c60_12 e = .missing ↔ gap check_cbef9b900c60_12 e :=
  gap_iff check_cbef9b900c60_12 e
example : tests check_cbef9b900c60_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第二十三条（节选）　市、县级人民政府对地下水严重短缺和城镇水源地地区，应当按照国家水资源用途管制要求，明确用水顺序，
依明示要求办理
-/
def check_cbef9b900c60_23 : Rule := ⟨"市、县级人民政府对地下水严重短缺和城镇水源地地区，", .instruction, "按照国家水资源用途管制要求", "明确用水顺序"⟩
theorem rule_cbef9b900c60_23 (e : Evidence) :
    review check_cbef9b900c60_23 e = .missing ↔ gap check_cbef9b900c60_23 e :=
  gap_iff check_cbef9b900c60_23 e
example : tests check_cbef9b900c60_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第八条（节选）　责任人应当按照本市规定的城市容貌标准和城市环境卫生质量标准，做好责任区内的城市市容和环境卫生工作。
依明示要求办理
-/
def check_7241e41a0088_8 : Rule := ⟨"责任人", .instruction, "按照本市规定的城市容貌标准和城市环境卫生质量标准", "做好责任区内的城市市容和环境卫生工作"⟩
theorem rule_7241e41a0088_8 (e : Evidence) :
    review check_7241e41a0088_8 e = .missing ↔ gap check_7241e41a0088_8 e :=
  gap_iff check_7241e41a0088_8 e
example : tests check_7241e41a0088_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第二十二条（节选）　城市绿化养护管理责任人应当按照省、市城市园林绿化养护技术规范，开展绿化养护管理工作。
依明示要求办理
-/
def check_61063d1d4b35_22 : Rule := ⟨"城市绿化养护管理责任人", .instruction, "按照省、市城市园林绿化养护技术规范", "开展绿化养护管理工作"⟩
theorem rule_61063d1d4b35_22 (e : Evidence) :
    review check_61063d1d4b35_22 e = .missing ↔ gap check_61063d1d4b35_22 e :=
  gap_iff check_61063d1d4b35_22 e
example : tests check_61063d1d4b35_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十四条（节选）　市、县级人民政府应当根据本地气候资源特点、气候资源区划和评估结果，科学编制国土空间规划，
根据实际情况办理
-/
def check_cdee6ecf3ff7_14 : Rule := ⟨"市、县级人民政府", .circumstance, "根据本地气候资源特点、气候资源区划和评估结果", "科学编制国土空间规划"⟩
theorem rule_cdee6ecf3ff7_14 (e : Evidence) :
    review check_cdee6ecf3ff7_14 e = .missing ↔ gap check_cdee6ecf3ff7_14 e :=
  gap_iff check_cdee6ecf3ff7_14 e
example : tests check_cdee6ecf3ff7_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十四条（节选）　市、县级人民政府应当按照管理权限，组织水行政、自然资源和规划、民政等有关部门，
依明示要求办理
-/
def check_2d43a677dec4_24 : Rule := ⟨"市、县级人民政府", .instruction, "按照管理权限", "组织水行政、自然资源和规划、民政等有关部门"⟩
theorem rule_2d43a677dec4_24 (e : Evidence) :
    review check_2d43a677dec4_24 e = .missing ↔ gap check_2d43a677dec4_24 e :=
  gap_iff check_2d43a677dec4_24 e
example : tests check_2d43a677dec4_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十三条（节选）　市、县级人民政府水行政主管部门应当按照管理权限，制定水库调度计划，
依明示要求办理
-/
def check_2d43a677dec4_33 : Rule := ⟨"市、县级人民政府水行政主管部门", .instruction, "按照管理权限", "制定水库调度计划"⟩
theorem rule_2d43a677dec4_33 (e : Evidence) :
    review check_2d43a677dec4_33 e = .missing ↔ gap check_2d43a677dec4_33 e :=
  gap_iff check_2d43a677dec4_33 e
example : tests check_2d43a677dec4_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十四条（节选）　市、县级人民政府水行政主管部门应当按照管理权限，健全水库工程设施及其附属设施设备的安全运行管理制度，
依明示要求办理
-/
def check_2d43a677dec4_34 : Rule := ⟨"市、县级人民政府水行政主管部门", .instruction, "按照管理权限", "健全水库工程设施及其附属设施设备的安全运行管理制度"⟩
theorem rule_2d43a677dec4_34 (e : Evidence) :
    review check_2d43a677dec4_34 e = .missing ↔ gap check_2d43a677dec4_34 e :=
  gap_iff check_2d43a677dec4_34 e
example : tests check_2d43a677dec4_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十条（节选）　市、县级人民政府应当按照生活垃圾处理设施专项规划，统筹组织建设生活垃圾收集点位、转运站、可回收物中转、分拣、拆解场所，
依明示要求办理
-/
def check_1f51a4a674b7_10 : Rule := ⟨"市、县级人民政府", .instruction, "按照生活垃圾处理设施专项规划", "统筹组织建设生活垃圾收集点位、转运站、可回收物中转、分拣、拆解场所"⟩
theorem rule_1f51a4a674b7_10 (e : Evidence) :
    review check_1f51a4a674b7_10 e = .missing ↔ gap check_1f51a4a674b7_10 e :=
  gap_iff check_1f51a4a674b7_10 e
example : tests check_1f51a4a674b7_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
