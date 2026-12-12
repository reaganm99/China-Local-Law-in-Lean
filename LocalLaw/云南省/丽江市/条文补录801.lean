import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第五条（节选）　县级以上人民政府乡村振兴、自然资源和规划、住房和城乡建设、生态环境、发展改革、卫生健康、教育体育、交通运输、水务、林草等相关部门按照各自职责做好乡村清洁工作。
职责分工事项
-/
def check_7f8750089561_5 : Rule := ⟨.allocated, "县级以上人民政府乡村振兴、自然资源和规划、住房和城乡建设、生态环境、发展改革、卫生健康、教育体育、交通运输、水务、林草等相关部门", "做好乡村清洁工作"⟩
theorem rule_7f8750089561_5 (x : Record) :
    assess check_7f8750089561_5 x = .missing ↔
      x.inScope check_7f8750089561_5.office check_7f8750089561_5.matter = .yes ∧
      allocation check_7f8750089561_5 x = .yes ∧ x.performed check_7f8750089561_5.office check_7f8750089561_5.matter = .no :=
  missing_iff _ _
example : tests check_7f8750089561_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第七条（节选）　教育体育部门负责将生活垃圾分类相关知识纳入学校教育和学生社会实践内容。
直接负责事项
-/
def check_8aaffd0a314c_7 : Rule := ⟨.direct, "教育体育部门", "将生活垃圾分类相关知识纳入学校教育和学生社会实践内容"⟩
theorem rule_8aaffd0a314c_7 (x : Record) :
    assess check_8aaffd0a314c_7 x = .missing ↔
      x.inScope check_8aaffd0a314c_7.office check_8aaffd0a314c_7.matter = .yes ∧
      allocation check_8aaffd0a314c_7 x = .yes ∧ x.performed check_8aaffd0a314c_7.office check_8aaffd0a314c_7.matter = .no :=
  missing_iff _ _
example : tests check_8aaffd0a314c_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第五条（节选）　市、县（区）人民政府住房城乡建设行政部门负责本行政区域内城市管理工作的指导协调监督和考核。
直接负责事项
-/
def check_66e083786c55_5 : Rule := ⟨.direct, "市、县（区）人民政府住房城乡建设行政部门", "本行政区域内城市管理工作的指导协调监督和考核"⟩
theorem rule_66e083786c55_5 (x : Record) :
    assess check_66e083786c55_5 x = .missing ↔
      x.inScope check_66e083786c55_5.office check_66e083786c55_5.matter = .yes ∧
      allocation check_66e083786c55_5 x = .yes ∧ x.performed check_66e083786c55_5.office check_66e083786c55_5.matter = .no :=
  missing_iff _ _
example : tests check_66e083786c55_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第五条（节选）　市、县（区）人民政府旅游行政主管部门负责本行政区域内旅游业的规划、指导、协调、管理、监督和服务工作。
直接负责事项
-/
def check_d62a4ddcdbe3_5 : Rule := ⟨.direct, "市、县（区）人民政府旅游行政主管部门", "本行政区域内旅游业的规划、指导、协调、管理、监督和服务工作"⟩
theorem rule_d62a4ddcdbe3_5 (x : Record) :
    assess check_d62a4ddcdbe3_5 x = .missing ↔
      x.inScope check_d62a4ddcdbe3_5.office check_d62a4ddcdbe3_5.matter = .yes ∧
      allocation check_d62a4ddcdbe3_5 x = .yes ∧ x.performed check_d62a4ddcdbe3_5.office check_d62a4ddcdbe3_5.matter = .no :=
  missing_iff _ _
example : tests check_d62a4ddcdbe3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第五条（节选）　市人民政府生态环境主管部门负责本行政区域内集中式饮用水水源地水环境保护和污染防治的统一监督管理。
直接负责事项
-/
def check_c3ea6ddcb00c_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本行政区域内集中式饮用水水源地水环境保护和污染防治的统一监督管理"⟩
theorem rule_c3ea6ddcb00c_5 (x : Record) :
    assess check_c3ea6ddcb00c_5 x = .missing ↔
      x.inScope check_c3ea6ddcb00c_5.office check_c3ea6ddcb00c_5.matter = .yes ∧
      allocation check_c3ea6ddcb00c_5 x = .yes ∧ x.performed check_c3ea6ddcb00c_5.office check_c3ea6ddcb00c_5.matter = .no :=
  missing_iff _ _
example : tests check_c3ea6ddcb00c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
