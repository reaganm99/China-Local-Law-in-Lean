import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第五条（节选）　市、县级卫生行政部门负责对集中消毒服务单位清洗消毒公共餐具饮具的监督管理。
直接负责事项
-/
def check_b074ccfd5f01_5 : Rule := ⟨.direct, "市、县级卫生行政部门", "对集中消毒服务单位清洗消毒公共餐具饮具的监督管理"⟩
theorem rule_b074ccfd5f01_5 (x : Record) :
    assess check_b074ccfd5f01_5 x = .missing ↔
      x.inScope check_b074ccfd5f01_5.office check_b074ccfd5f01_5.matter = .yes ∧
      allocation check_b074ccfd5f01_5 x = .yes ∧ x.performed check_b074ccfd5f01_5.office check_b074ccfd5f01_5.matter = .no :=
  missing_iff _ _
example : tests check_b074ccfd5f01_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三条（节选）　街道办事处和乡镇人民政府负责本辖区内市容环境卫生的具体工作。
直接负责事项
-/
def check_74345f4028a3_3 : Rule := ⟨.direct, "街道办事处和乡镇人民政府", "本辖区内市容环境卫生的具体工作"⟩
theorem rule_74345f4028a3_3 (x : Record) :
    assess check_74345f4028a3_3 x = .missing ↔
      x.inScope check_74345f4028a3_3.office check_74345f4028a3_3.matter = .yes ∧
      allocation check_74345f4028a3_3 x = .yes ∧ x.performed check_74345f4028a3_3.office check_74345f4028a3_3.matter = .no :=
  missing_iff _ _
example : tests check_74345f4028a3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第五条（节选）　发展改革、财政、自然资源规划、生态环境、交通运输、水务、市场监管、林业、城管执法、气象等部门按照各自职责，负责海绵城市建设管理相关工作。
职责分工事项
-/
def check_5e4999fb96d6_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源规划、生态环境、交通运输、水务、市场监管、林业、城管执法、气象等部门", "负责海绵城市建设管理相关工作"⟩
theorem rule_5e4999fb96d6_5 (x : Record) :
    assess check_5e4999fb96d6_5 x = .missing ↔
      x.inScope check_5e4999fb96d6_5.office check_5e4999fb96d6_5.matter = .yes ∧
      allocation check_5e4999fb96d6_5 x = .yes ∧ x.performed check_5e4999fb96d6_5.office check_5e4999fb96d6_5.matter = .no :=
  missing_iff _ _
example : tests check_5e4999fb96d6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第七条（节选）　文化和旅游主管部门负责与红色资源保护传承相关的文艺作品创作及展演、公共文化服务、旅游服务等工作。
直接负责事项
-/
def check_f9e301db3516_7 : Rule := ⟨.direct, "文化和旅游主管部门", "与红色资源保护传承相关的文艺作品创作及展演、公共文化服务、旅游服务等工作"⟩
theorem rule_f9e301db3516_7 (x : Record) :
    assess check_f9e301db3516_7 x = .missing ↔
      x.inScope check_f9e301db3516_7.office check_f9e301db3516_7.matter = .yes ∧
      allocation check_f9e301db3516_7 x = .yes ∧ x.performed check_f9e301db3516_7.office check_f9e301db3516_7.matter = .no :=
  missing_iff _ _
example : tests check_f9e301db3516_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第六条（节选）　环境保护主管部门负责本行政区域内的集中式饮用水水源安全保护统一监督管理工作。
直接负责事项
-/
def check_6d672fd32cbf_6 : Rule := ⟨.direct, "环境保护主管部门", "本行政区域内的集中式饮用水水源安全保护统一监督管理工作"⟩
theorem rule_6d672fd32cbf_6 (x : Record) :
    assess check_6d672fd32cbf_6 x = .missing ↔
      x.inScope check_6d672fd32cbf_6.office check_6d672fd32cbf_6.matter = .yes ∧
      allocation check_6d672fd32cbf_6 x = .yes ∧ x.performed check_6d672fd32cbf_6.office check_6d672fd32cbf_6.matter = .no :=
  missing_iff _ _
example : tests check_6d672fd32cbf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第四条（节选）　本市各级人民政府负责辖区责任范围内邓小平故里历史文化遗存的保护、管理和传承、利用。
直接负责事项
-/
def check_23d23624f703_4 : Rule := ⟨.direct, "本市各级人民政府", "辖区责任范围内邓小平故里历史文化遗存的保护、管理和传承、利用"⟩
theorem rule_23d23624f703_4 (x : Record) :
    assess check_23d23624f703_4 x = .missing ↔
      x.inScope check_23d23624f703_4.office check_23d23624f703_4.matter = .yes ∧
      allocation check_23d23624f703_4 x = .yes ∧ x.performed check_23d23624f703_4.office check_23d23624f703_4.matter = .no :=
  missing_iff _ _
example : tests check_23d23624f703_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第五条（节选）　邓小平故里管理局负责统筹、协调、指导、监督邓小平故里历史文化遗存的保护、管理和传承、利用。
直接负责事项
-/
def check_23d23624f703_5 : Rule := ⟨.direct, "邓小平故里管理局", "统筹、协调、指导、监督邓小平故里历史文化遗存的保护、管理和传承、利用"⟩
theorem rule_23d23624f703_5 (x : Record) :
    assess check_23d23624f703_5 x = .missing ↔
      x.inScope check_23d23624f703_5.office check_23d23624f703_5.matter = .yes ∧
      allocation check_23d23624f703_5 x = .yes ∧ x.performed check_23d23624f703_5.office check_23d23624f703_5.matter = .no :=
  missing_iff _ _
example : tests check_23d23624f703_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
