import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十条（节选）　财政、人力资源和社会保障等行政部门按照各自职责，做好公益活动的管理和服务工作。
职责分工事项
-/
def check_503b1aa3c4d5_10 : Rule := ⟨.allocated, "财政、人力资源和社会保障等行政部门", "做好公益活动的管理和服务工作"⟩
theorem rule_503b1aa3c4d5_10 (x : Record) :
    assess check_503b1aa3c4d5_10 x = .missing ↔
      x.inScope check_503b1aa3c4d5_10.office check_503b1aa3c4d5_10.matter = .yes ∧
      allocation check_503b1aa3c4d5_10 x = .yes ∧ x.performed check_503b1aa3c4d5_10.office check_503b1aa3c4d5_10.matter = .no :=
  missing_iff _ _
example : tests check_503b1aa3c4d5_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第五条（节选）　吉木萨尔县人民政府文物行政部门负责北庭故城遗址保护、管理和利用工作。
直接负责事项
-/
def check_557ac8777303_5 : Rule := ⟨.direct, "吉木萨尔县人民政府文物行政部门", "北庭故城遗址保护、管理和利用工作"⟩
theorem rule_557ac8777303_5 (x : Record) :
    assess check_557ac8777303_5 x = .missing ↔
      x.inScope check_557ac8777303_5.office check_557ac8777303_5.matter = .yes ∧
      allocation check_557ac8777303_5 x = .yes ∧ x.performed check_557ac8777303_5.office check_557ac8777303_5.matter = .no :=
  missing_iff _ _
example : tests check_557ac8777303_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第六条（节选）　吉木萨尔县发展和改革、财政、生态环境、公安、文化旅游、自然资源、住房和城乡建设、水利、交通运输、林业和草原等部门按照各自职责，做好北庭故城遗址的保护、管理和利用工作。
职责分工事项
-/
def check_557ac8777303_6 : Rule := ⟨.allocated, "吉木萨尔县发展和改革、财政、生态环境、公安、文化旅游、自然资源、住房和城乡建设、水利、交通运输、林业和草原等部门", "做好北庭故城遗址的保护、管理和利用工作"⟩
theorem rule_557ac8777303_6 (x : Record) :
    assess check_557ac8777303_6 x = .missing ↔
      x.inScope check_557ac8777303_6.office check_557ac8777303_6.matter = .yes ∧
      allocation check_557ac8777303_6 x = .yes ∧ x.performed check_557ac8777303_6.office check_557ac8777303_6.matter = .no :=
  missing_iff _ _
example : tests check_557ac8777303_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第五条（节选）　阜康市人民政府负责天山天池风景名胜区的保护管理工作。
直接负责事项
-/
def check_0ca042374963_5 : Rule := ⟨.direct, "阜康市人民政府", "天山天池风景名胜区的保护管理工作"⟩
theorem rule_0ca042374963_5 (x : Record) :
    assess check_0ca042374963_5 x = .missing ↔
      x.inScope check_0ca042374963_5.office check_0ca042374963_5.matter = .yes ∧
      allocation check_0ca042374963_5 x = .yes ∧ x.performed check_0ca042374963_5.office check_0ca042374963_5.matter = .no :=
  missing_iff _ _
example : tests check_0ca042374963_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
