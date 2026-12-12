import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第四条（节选）　市人民政府负责编制计划和预算草案。
直接负责事项
-/
def check_4900fe93bf39_4 : Rule := ⟨.direct, "市人民政府", "编制计划和预算草案"⟩
theorem rule_4900fe93bf39_4 (x : Record) :
    assess check_4900fe93bf39_4 x = .missing ↔
      x.inScope check_4900fe93bf39_4.office check_4900fe93bf39_4.matter = .yes ∧
      allocation check_4900fe93bf39_4 x = .yes ∧ x.performed check_4900fe93bf39_4.office check_4900fe93bf39_4.matter = .no :=
  missing_iff _ _
example : tests check_4900fe93bf39_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十条（节选）　专门委员会、工作机构负责做好接访的准备和服务工作。
直接负责事项
-/
def check_a6ad4f9b4303_10 : Rule := ⟨.direct, "专门委员会、工作机构", "做好接访的准备和服务工作"⟩
theorem rule_a6ad4f9b4303_10 (x : Record) :
    assess check_a6ad4f9b4303_10 x = .missing ↔
      x.inScope check_a6ad4f9b4303_10.office check_a6ad4f9b4303_10.matter = .yes ∧
      allocation check_a6ad4f9b4303_10 x = .yes ∧ x.performed check_a6ad4f9b4303_10.office check_a6ad4f9b4303_10.matter = .no :=
  missing_iff _ _
example : tests check_a6ad4f9b4303_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第六条（节选）　市交通运输、规划和自然资源部门负责本市停车场建设的规划；
直接负责事项
-/
def check_e77d893e5646_6 : Rule := ⟨.direct, "市交通运输、规划和自然资源部门", "本市停车场建设的规划"⟩
theorem rule_e77d893e5646_6 (x : Record) :
    assess check_e77d893e5646_6 x = .missing ↔
      x.inScope check_e77d893e5646_6.office check_e77d893e5646_6.matter = .yes ∧
      allocation check_e77d893e5646_6 x = .yes ∧ x.performed check_e77d893e5646_6.office check_e77d893e5646_6.matter = .no :=
  missing_iff _ _
example : tests check_e77d893e5646_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第七条（节选）　公安、市场监管、住房建设等部门应当在各自职责范围内，协助人力资源主管部门做好用人单位工资支付的监督管理工作。
职责分工事项
-/
def check_6ddc9235b69d_7 : Rule := ⟨.allocated, "公安、市场监管、住房建设等部门", "协助人力资源主管部门做好用人单位工资支付的监督管理工作"⟩
theorem rule_6ddc9235b69d_7 (x : Record) :
    assess check_6ddc9235b69d_7 x = .missing ↔
      x.inScope check_6ddc9235b69d_7.office check_6ddc9235b69d_7.matter = .yes ∧
      allocation check_6ddc9235b69d_7 x = .yes ∧ x.performed check_6ddc9235b69d_7.office check_6ddc9235b69d_7.matter = .no :=
  missing_iff _ _
example : tests check_6ddc9235b69d_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四条（节选）　各有关行政管理部门在各自的职责范围内对学校安全履行相应的职责。
职责分工事项
-/
def check_63f3a9233628_4 : Rule := ⟨.allocated, "各有关行政管理部门", "对学校安全履行相应的职责"⟩
theorem rule_63f3a9233628_4 (x : Record) :
    assess check_63f3a9233628_4 x = .missing ↔
      x.inScope check_63f3a9233628_4.office check_63f3a9233628_4.matter = .yes ∧
      allocation check_63f3a9233628_4 x = .yes ∧ x.performed check_63f3a9233628_4.office check_63f3a9233628_4.matter = .no :=
  missing_iff _ _
example : tests check_63f3a9233628_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十三条（节选）　其他有关部门在各自职责范围内，依法做好有关安全监督和管理工作。
职责分工事项
-/
def check_622b7411ad0a_13 : Rule := ⟨.allocated, "其他有关部门", "依法做好有关安全监督和管理工作"⟩
theorem rule_622b7411ad0a_13 (x : Record) :
    assess check_622b7411ad0a_13 x = .missing ↔
      x.inScope check_622b7411ad0a_13.office check_622b7411ad0a_13.matter = .yes ∧
      allocation check_622b7411ad0a_13 x = .yes ∧ x.performed check_622b7411ad0a_13.office check_622b7411ad0a_13.matter = .no :=
  missing_iff _ _
example : tests check_622b7411ad0a_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第十条（节选）　本届工会委员会负责下一届工会委员会换届筹备工作。
直接负责事项
-/
def check_9e380eab44db_10 : Rule := ⟨.direct, "本届工会委员会", "下一届工会委员会换届筹备工作"⟩
theorem rule_9e380eab44db_10 (x : Record) :
    assess check_9e380eab44db_10 x = .missing ↔
      x.inScope check_9e380eab44db_10.office check_9e380eab44db_10.matter = .yes ∧
      allocation check_9e380eab44db_10 x = .yes ∧ x.performed check_9e380eab44db_10.office check_9e380eab44db_10.matter = .no :=
  missing_iff _ _
example : tests check_9e380eab44db_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第六条（节选）　市、区发展改革、工业和信息化、财政、规划和自然资源、生态环境等部门在各自职责范围内，协同做好有关建筑废弃物的管理工作。
职责分工事项
-/
def check_520bbccb31f3_6 : Rule := ⟨.allocated, "市、区发展改革、工业和信息化、财政、规划和自然资源、生态环境等部门", "协同做好有关建筑废弃物的管理工作"⟩
theorem rule_520bbccb31f3_6 (x : Record) :
    assess check_520bbccb31f3_6 x = .missing ↔
      x.inScope check_520bbccb31f3_6.office check_520bbccb31f3_6.matter = .yes ∧
      allocation check_520bbccb31f3_6 x = .yes ∧ x.performed check_520bbccb31f3_6.office check_520bbccb31f3_6.matter = .no :=
  missing_iff _ _
example : tests check_520bbccb31f3_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第八条（节选）　市交通运输、水务等专业工程主管部门按照各自的职责分工，负责有关专业工程质量的监督管理。
职责分工事项
-/
def check_0fff5969e256_8 : Rule := ⟨.allocated, "市交通运输、水务等专业工程主管部门", "负责有关专业工程质量的监督管理"⟩
theorem rule_0fff5969e256_8 (x : Record) :
    assess check_0fff5969e256_8 x = .missing ↔
      x.inScope check_0fff5969e256_8.office check_0fff5969e256_8.matter = .yes ∧
      allocation check_0fff5969e256_8 x = .yes ∧ x.performed check_0fff5969e256_8.office check_0fff5969e256_8.matter = .no :=
  missing_iff _ _
example : tests check_0fff5969e256_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第三条（节选）　市林业主管部门负责全市生态公益林的规划、建设、管理和保护工作。
直接负责事项
-/
def check_19e478816fca_3 : Rule := ⟨.direct, "市林业主管部门", "全市生态公益林的规划、建设、管理和保护工作"⟩
theorem rule_19e478816fca_3 (x : Record) :
    assess check_19e478816fca_3 x = .missing ↔
      x.inScope check_19e478816fca_3.office check_19e478816fca_3.matter = .yes ∧
      allocation check_19e478816fca_3 x = .yes ∧ x.performed check_19e478816fca_3.office check_19e478816fca_3.matter = .no :=
  missing_iff _ _
example : tests check_19e478816fca_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第七条（节选）　市、区发展改革、规划和自然资源、生态环境、住房建设、教育、商务、文化广电旅游体育、市场监管等部门在各自职责范围内依法做好生活垃圾分类管理相关工作。
职责分工事项
-/
def check_c9757f2a337c_7 : Rule := ⟨.allocated, "市、区发展改革、规划和自然资源、生态环境、住房建设、教育、商务、文化广电旅游体育、市场监管等部门", "依法做好生活垃圾分类管理相关工作"⟩
theorem rule_c9757f2a337c_7 (x : Record) :
    assess check_c9757f2a337c_7 x = .missing ↔
      x.inScope check_c9757f2a337c_7.office check_c9757f2a337c_7.matter = .yes ∧
      allocation check_c9757f2a337c_7 x = .yes ∧ x.performed check_c9757f2a337c_7.office check_c9757f2a337c_7.matter = .no :=
  missing_iff _ _
example : tests check_c9757f2a337c_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第六条（节选）　市、区工业和信息化部门负责本辖区资源综合利用的监督管理工作。
直接负责事项
-/
def check_b8df6aa54308_6 : Rule := ⟨.direct, "市、区工业和信息化部门", "本辖区资源综合利用的监督管理工作"⟩
theorem rule_b8df6aa54308_6 (x : Record) :
    assess check_b8df6aa54308_6 x = .missing ↔
      x.inScope check_b8df6aa54308_6.office check_b8df6aa54308_6.matter = .yes ∧
      allocation check_b8df6aa54308_6 x = .yes ∧ x.performed check_b8df6aa54308_6.office check_b8df6aa54308_6.matter = .no :=
  missing_iff _ _
example : tests check_b8df6aa54308_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第四条（节选）　市场监管部门负责农产品质量安全的监督管理以及农业投入品的日常监督管理工作。
直接负责事项
-/
def check_cff8faa8eba1_4 : Rule := ⟨.direct, "市场监管部门", "农产品质量安全的监督管理以及农业投入品的日常监督管理工作"⟩
theorem rule_cff8faa8eba1_4 (x : Record) :
    assess check_cff8faa8eba1_4 x = .missing ↔
      x.inScope check_cff8faa8eba1_4.office check_cff8faa8eba1_4.matter = .yes ∧
      allocation check_cff8faa8eba1_4 x = .yes ∧ x.performed check_cff8faa8eba1_4.office check_cff8faa8eba1_4.matter = .no :=
  missing_iff _ _
example : tests check_cff8faa8eba1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
