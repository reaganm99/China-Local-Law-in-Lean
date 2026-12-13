import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三条（节选）　本条例所称工资集体协商，是指企业方与职工方依法就签订工资集体协议有关事项进行平等协商的行为。
地方用语在完整释义下的个案归类
-/
def check_724d51797d69_3 : Rule :=
  ⟨"工资集体协商", "企业方与职工方依法就签订工资集体协议有关事项进行平等协商的行为"⟩
theorem rule_724d51797d69_3 (e : Review) :
    assess check_724d51797d69_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_724d51797d69_3.term = .yes ∧
      ((e.description check_724d51797d69_3.meaning = .yes ∧ e.usage check_724d51797d69_3.term = .no) ∨
       (e.description check_724d51797d69_3.meaning = .no ∧ e.usage check_724d51797d69_3.term = .yes)) :=
  conflict_iff check_724d51797d69_3 e
example : tests check_724d51797d69_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第三条（节选）　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物，包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料（如废纸、废棉等）、废轻化工原料（如橡胶、塑料等）、废玻璃等。
地方用语在完整释义下的个案归类
-/
def check_d560f8826a40_3 : Rule :=
  ⟨"再生资源", "在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物，包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料（如废纸、废棉等）、废轻化工原料（如橡胶、塑料等）、废玻璃等"⟩
theorem rule_d560f8826a40_3 (e : Review) :
    assess check_d560f8826a40_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d560f8826a40_3.term = .yes ∧
      ((e.description check_d560f8826a40_3.meaning = .yes ∧ e.usage check_d560f8826a40_3.term = .no) ∨
       (e.description check_d560f8826a40_3.meaning = .no ∧ e.usage check_d560f8826a40_3.term = .yes)) :=
  conflict_iff check_d560f8826a40_3 e
example : tests check_d560f8826a40_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第三条（节选）　本条例所称农村绿化，是指在农村进行植树、造林、种草、栽花、育苗及其养护等绿化活动。
地方用语在完整释义下的个案归类
-/
def check_c6b6ef9adba5_3 : Rule :=
  ⟨"农村绿化", "在农村进行植树、造林、种草、栽花、育苗及其养护等绿化活动"⟩
theorem rule_c6b6ef9adba5_3 (e : Review) :
    assess check_c6b6ef9adba5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c6b6ef9adba5_3.term = .yes ∧
      ((e.description check_c6b6ef9adba5_3.meaning = .yes ∧ e.usage check_c6b6ef9adba5_3.term = .no) ∨
       (e.description check_c6b6ef9adba5_3.meaning = .no ∧ e.usage check_c6b6ef9adba5_3.term = .yes)) :=
  conflict_iff check_c6b6ef9adba5_3 e
example : tests check_c6b6ef9adba5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二条（节选）　本条例所称的档案工作，是指档案行政管理工作、地方国家档案馆工作、单位档案工作和档案宣传、教育、科学研究、出版等工作。
地方用语在完整释义下的个案归类
-/
def check_3cae32e0732e_2 : Rule :=
  ⟨"档案工作", "档案行政管理工作、地方国家档案馆工作、单位档案工作和档案宣传、教育、科学研究、出版等工作"⟩
theorem rule_3cae32e0732e_2 (e : Review) :
    assess check_3cae32e0732e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3cae32e0732e_2.term = .yes ∧
      ((e.description check_3cae32e0732e_2.meaning = .yes ∧ e.usage check_3cae32e0732e_2.term = .no) ∨
       (e.description check_3cae32e0732e_2.meaning = .no ∧ e.usage check_3cae32e0732e_2.term = .yes)) :=
  conflict_iff check_3cae32e0732e_2 e
example : tests check_3cae32e0732e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三条（节选）　本条例所称的生活垃圾，是指单位和个人在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
地方用语在完整释义下的个案归类
-/
def check_1532cc55f251_3 : Rule :=
  ⟨"生活垃圾", "单位和个人在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物"⟩
theorem rule_1532cc55f251_3 (e : Review) :
    assess check_1532cc55f251_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1532cc55f251_3.term = .yes ∧
      ((e.description check_1532cc55f251_3.meaning = .yes ∧ e.usage check_1532cc55f251_3.term = .no) ∨
       (e.description check_1532cc55f251_3.meaning = .no ∧ e.usage check_1532cc55f251_3.term = .yes)) :=
  conflict_iff check_1532cc55f251_3 e
example : tests check_1532cc55f251_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
