import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第五条（节选）　公安机关负责公共安全视频图像信息系统的监督、管理和指导工作。
直接负责事项
-/
def check_47f443314003_5 : Rule := ⟨.direct, "公安机关", "公共安全视频图像信息系统的监督、管理和指导工作"⟩
theorem rule_47f443314003_5 (x : Record) :
    assess check_47f443314003_5 x = .missing ↔
      x.inScope check_47f443314003_5.office check_47f443314003_5.matter = .yes ∧
      allocation check_47f443314003_5 x = .yes ∧ x.performed check_47f443314003_5.office check_47f443314003_5.matter = .no :=
  missing_iff _ _
example : tests check_47f443314003_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第三条（节选）　住房和城乡建设主管部门负责农村村民住房建设的设计、施工、质量安全等监督管理工作。
直接负责事项
-/
def check_ae0edef0af31_3 : Rule := ⟨.direct, "住房和城乡建设主管部门", "农村村民住房建设的设计、施工、质量安全等监督管理工作"⟩
theorem rule_ae0edef0af31_3 (x : Record) :
    assess check_ae0edef0af31_3 x = .missing ↔
      x.inScope check_ae0edef0af31_3.office check_ae0edef0af31_3.matter = .yes ∧
      allocation check_ae0edef0af31_3 x = .yes ∧ x.performed check_ae0edef0af31_3.office check_ae0edef0af31_3.matter = .no :=
  missing_iff _ _
example : tests check_ae0edef0af31_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第六条（节选）　县（市、区）城市管理部门负责本辖区范围内城市综合管理工作的组织实施。
直接负责事项
-/
def check_28ac0bec9152_6 : Rule := ⟨.direct, "县（市、区）城市管理部门", "本辖区范围内城市综合管理工作的组织实施"⟩
theorem rule_28ac0bec9152_6 (x : Record) :
    assess check_28ac0bec9152_6 x = .missing ↔
      x.inScope check_28ac0bec9152_6.office check_28ac0bec9152_6.matter = .yes ∧
      allocation check_28ac0bec9152_6 x = .yes ∧ x.performed check_28ac0bec9152_6.office check_28ac0bec9152_6.matter = .no :=
  missing_iff _ _
example : tests check_28ac0bec9152_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第五条（节选）　发展和改革、工业和信息化、财政、生态环境、住房和城乡建设、自然资源和规划、文化旅游、国有资产监督和管理、档案等主管部门在各自职责范围内，做好工业遗产保护有关工作。
职责分工事项
-/
def check_3914d4ff0e53_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、财政、生态环境、住房和城乡建设、自然资源和规划、文化旅游、国有资产监督和管理、档案等主管部门", "做好工业遗产保护有关工作"⟩
theorem rule_3914d4ff0e53_5 (x : Record) :
    assess check_3914d4ff0e53_5 x = .missing ↔
      x.inScope check_3914d4ff0e53_5.office check_3914d4ff0e53_5.matter = .yes ∧
      allocation check_3914d4ff0e53_5 x = .yes ∧ x.performed check_3914d4ff0e53_5.office check_3914d4ff0e53_5.matter = .no :=
  missing_iff _ _
example : tests check_3914d4ff0e53_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第四条（节选）　自然资源和规划、水利、生态环境、城市管理、发展改革、财政、交通运输、林业、气象等主管部门按照各自职责分工，负责海绵城市建设管理相关工作。
职责分工事项
-/
def check_7d8ce92a3769_4 : Rule := ⟨.allocated, "自然资源和规划、水利、生态环境、城市管理、发展改革、财政、交通运输、林业、气象等主管部门", "负责海绵城市建设管理相关工作"⟩
theorem rule_7d8ce92a3769_4 (x : Record) :
    assess check_7d8ce92a3769_4 x = .missing ↔
      x.inScope check_7d8ce92a3769_4.office check_7d8ce92a3769_4.matter = .yes ∧
      allocation check_7d8ce92a3769_4 x = .yes ∧ x.performed check_7d8ce92a3769_4.office check_7d8ce92a3769_4.matter = .no :=
  missing_iff _ _
example : tests check_7d8ce92a3769_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第四条（节选）　市、县（市、区）生态环境主管部门负责本行政区域内畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_824367abfa9d_4 : Rule := ⟨.direct, "市、县（市、区）生态环境主管部门", "本行政区域内畜禽养殖污染防治的统一监督管理"⟩
theorem rule_824367abfa9d_4 (x : Record) :
    assess check_824367abfa9d_4 x = .missing ↔
      x.inScope check_824367abfa9d_4.office check_824367abfa9d_4.matter = .yes ∧
      allocation check_824367abfa9d_4 x = .yes ∧ x.performed check_824367abfa9d_4.office check_824367abfa9d_4.matter = .no :=
  missing_iff _ _
example : tests check_824367abfa9d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第四条（节选）　市生态环境主管部门负责联席会议日常工作。
直接负责事项
-/
def check_2f6d0f1aee5e_4 : Rule := ⟨.direct, "市生态环境主管部门", "联席会议日常工作"⟩
theorem rule_2f6d0f1aee5e_4 (x : Record) :
    assess check_2f6d0f1aee5e_4 x = .missing ↔
      x.inScope check_2f6d0f1aee5e_4.office check_2f6d0f1aee5e_4.matter = .yes ∧
      allocation check_2f6d0f1aee5e_4 x = .yes ∧ x.performed check_2f6d0f1aee5e_4.office check_2f6d0f1aee5e_4.matter = .no :=
  missing_iff _ _
example : tests check_2f6d0f1aee5e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
