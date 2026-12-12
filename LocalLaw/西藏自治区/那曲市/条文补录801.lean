import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四条（节选）　发展改革、自然资源、生态环境、住房城乡建设、卫生健康、文化旅游、市场监督管理等相关部门按照各自职责，做好市容和环境卫生管理的相关工作。
职责分工事项
-/
def check_758078a36296_4 : Rule := ⟨.allocated, "发展改革、自然资源、生态环境、住房城乡建设、卫生健康、文化旅游、市场监督管理等相关部门", "做好市容和环境卫生管理的相关工作"⟩
theorem rule_758078a36296_4 (x : Record) :
    assess check_758078a36296_4 x = .missing ↔
      x.inScope check_758078a36296_4.office check_758078a36296_4.matter = .yes ∧
      allocation check_758078a36296_4 x = .yes ∧ x.performed check_758078a36296_4.office check_758078a36296_4.matter = .no :=
  missing_iff _ _
example : tests check_758078a36296_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第五条（节选）　市、县（区）人民政府林业草原主管部门负责那曲冬虫夏草的保护和管理工作。
直接负责事项
-/
def check_5972f075a288_5 : Rule := ⟨.direct, "市、县（区）人民政府林业草原主管部门", "那曲冬虫夏草的保护和管理工作"⟩
theorem rule_5972f075a288_5 (x : Record) :
    assess check_5972f075a288_5 x = .missing ↔
      x.inScope check_5972f075a288_5.office check_5972f075a288_5.matter = .yes ∧
      allocation check_5972f075a288_5 x = .yes ∧ x.performed check_5972f075a288_5.office check_5972f075a288_5.matter = .no :=
  missing_iff _ _
example : tests check_5972f075a288_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第六条（节选）　水行政、卫生健康、住房城乡建设、自然资源、农业农村、林业草原、交通运输、教育、公安、应急管理等有关部门按照各自职责，协同做好饮用水水源地保护工作。
职责分工事项
-/
def check_fad54f77c27e_6 : Rule := ⟨.allocated, "水行政、卫生健康、住房城乡建设、自然资源、农业农村、林业草原、交通运输、教育、公安、应急管理等有关部门", "协同做好饮用水水源地保护工作"⟩
theorem rule_fad54f77c27e_6 (x : Record) :
    assess check_fad54f77c27e_6 x = .missing ↔
      x.inScope check_fad54f77c27e_6.office check_fad54f77c27e_6.matter = .yes ∧
      allocation check_fad54f77c27e_6 x = .yes ∧ x.performed check_fad54f77c27e_6.office check_fad54f77c27e_6.matter = .no :=
  missing_iff _ _
example : tests check_fad54f77c27e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
