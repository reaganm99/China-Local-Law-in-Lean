import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第四条（节选）　市、区人民政府负责历史文化名城的保护和监督、管理工作。
直接负责事项
-/
def check_58af7047817d_4 : Rule := ⟨.direct, "市、区人民政府", "历史文化名城的保护和监督、管理工作"⟩
theorem rule_58af7047817d_4 (x : Record) :
    assess check_58af7047817d_4 x = .missing ↔
      x.inScope check_58af7047817d_4.office check_58af7047817d_4.matter = .yes ∧
      allocation check_58af7047817d_4 x = .yes ∧ x.performed check_58af7047817d_4.office check_58af7047817d_4.matter = .no :=
  missing_iff _ _
example : tests check_58af7047817d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第五条（节选）　文化旅游、城市管理、房产、住建、国土资源、环保、发展改革、民政、公安、交通、民族宗教等有关主管部门在各自职责范围内做好历史文化名城保护工作。
职责分工事项
-/
def check_58af7047817d_5 : Rule := ⟨.allocated, "文化旅游、城市管理、房产、住建、国土资源、环保、发展改革、民政、公安、交通、民族宗教等有关主管部门", "做好历史文化名城保护工作"⟩
theorem rule_58af7047817d_5 (x : Record) :
    assess check_58af7047817d_5 x = .missing ↔
      x.inScope check_58af7047817d_5.office check_58af7047817d_5.matter = .yes ∧
      allocation check_58af7047817d_5 x = .yes ∧ x.performed check_58af7047817d_5.office check_58af7047817d_5.matter = .no :=
  missing_iff _ _
example : tests check_58af7047817d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第五条（节选）　市、县（区）城市管理行政主管部门负责本行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_ba2e2f132241_5 : Rule := ⟨.direct, "市、县（区）城市管理行政主管部门", "本行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_ba2e2f132241_5 (x : Record) :
    assess check_ba2e2f132241_5 x = .missing ↔
      x.inScope check_ba2e2f132241_5.office check_ba2e2f132241_5.matter = .yes ∧
      allocation check_ba2e2f132241_5 x = .yes ∧ x.performed check_ba2e2f132241_5.office check_ba2e2f132241_5.matter = .no :=
  missing_iff _ _
example : tests check_ba2e2f132241_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第五条（节选）　城乡规划、城管执法、发展改革、国土资源、住房城乡建设、财政、水务、林业、交通运输、房产、环保、公安等部门按照各自的职责，做好城市绿化的相关工作。
职责分工事项
-/
def check_cf94f0279985_5 : Rule := ⟨.allocated, "城乡规划、城管执法、发展改革、国土资源、住房城乡建设、财政、水务、林业、交通运输、房产、环保、公安等部门", "做好城市绿化的相关工作"⟩
theorem rule_cf94f0279985_5 (x : Record) :
    assess check_cf94f0279985_5 x = .missing ↔
      x.inScope check_cf94f0279985_5.office check_cf94f0279985_5.matter = .yes ∧
      allocation check_cf94f0279985_5 x = .yes ∧ x.performed check_cf94f0279985_5.office check_cf94f0279985_5.matter = .no :=
  missing_iff _ _
example : tests check_cf94f0279985_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第四条（节选）　公安机关交通管理部门负责本行政区域内的城市道路交通秩序管理工作。
直接负责事项
-/
def check_cec91aac5cfd_4 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内的城市道路交通秩序管理工作"⟩
theorem rule_cec91aac5cfd_4 (x : Record) :
    assess check_cec91aac5cfd_4 x = .missing ↔
      x.inScope check_cec91aac5cfd_4.office check_cec91aac5cfd_4.matter = .yes ∧
      allocation check_cec91aac5cfd_4 x = .yes ∧ x.performed check_cec91aac5cfd_4.office check_cec91aac5cfd_4.matter = .no :=
  missing_iff _ _
example : tests check_cec91aac5cfd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第四条（节选）　市、县（区）林业主管部门负责本行政区域内湿地资源及其开发利用的监督管理、湿地保护规划的编制、湿地生态保护修复等工作。
直接负责事项
-/
def check_3268dfc660fc_4 : Rule := ⟨.direct, "市、县（区）林业主管部门", "本行政区域内湿地资源及其开发利用的监督管理、湿地保护规划的编制、湿地生态保护修复等工作"⟩
theorem rule_3268dfc660fc_4 (x : Record) :
    assess check_3268dfc660fc_4 x = .missing ↔
      x.inScope check_3268dfc660fc_4.office check_3268dfc660fc_4.matter = .yes ∧
      allocation check_3268dfc660fc_4 x = .yes ∧ x.performed check_3268dfc660fc_4.office check_3268dfc660fc_4.matter = .no :=
  missing_iff _ _
example : tests check_3268dfc660fc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第四条（节选）　自然资源和规划、住房城乡建设、商务、公安、应急、消防救援、数据资源管理等其他部门在各自职责范围内，做好餐饮业油烟污染防治的有关监督管理工作。
职责分工事项
-/
def check_4f72969ad21d_4 : Rule := ⟨.allocated, "自然资源和规划、住房城乡建设、商务、公安、应急、消防救援、数据资源管理等其他部门", "做好餐饮业油烟污染防治的有关监督管理工作"⟩
theorem rule_4f72969ad21d_4 (x : Record) :
    assess check_4f72969ad21d_4 x = .missing ↔
      x.inScope check_4f72969ad21d_4.office check_4f72969ad21d_4.matter = .yes ∧
      allocation check_4f72969ad21d_4 x = .yes ∧ x.performed check_4f72969ad21d_4.office check_4f72969ad21d_4.matter = .no :=
  missing_iff _ _
example : tests check_4f72969ad21d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
