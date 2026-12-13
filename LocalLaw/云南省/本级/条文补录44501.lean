import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第十条（节选）　军事禁区外围安全控制范围内的土地及其附着物，不因划入控制范围而改变原所有权、使用权。
行政主体与所列义务或权限的对应范围
-/
-- 仅确认划入本条范围本身不改变原有两类权利。第一项取「土地」这类主体或条件，第二项取「所有权」这类对应事项。
def listedPair_e58606bd90ad_10 (scope item : String) : Bool :=
  (["土地", "附着物"] : List String).contains scope && (["所有权", "使用权"] : List String).contains item
theorem rule_e58606bd90ad_10 (s i : String) :
    listedPair_e58606bd90ad_10 s i = true ↔ s ∈ (["土地", "附着物"] : List String) ∧ i ∈ (["所有权", "使用权"] : List String) := by
  simp only [listedPair_e58606bd90ad_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e58606bd90ad_10 "土地" "所有权" = true := by decide
example : listedPair_e58606bd90ad_10 "附着物" "使用权" = true := by decide
example : listedPair_e58606bd90ad_10 "土地" "未列事项" = false := by decide
example : listedPair_e58606bd90ad_10 "未列对象" "使用权" = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十九条（节选）　动物、动物产品在县内经营的，须有产地检疫证明；
行政主体与所列义务或权限的对应范围
-/
-- 仅列县内经营应有的证明。第一项取「动物」这类主体或条件，第二项取「产地检疫证明」这类对应事项。
def listedPair_423421a802a5_19 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["产地检疫证明"] : List String).contains item
theorem rule_423421a802a5_19 (s i : String) :
    listedPair_423421a802a5_19 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["产地检疫证明"] : List String) := by
  simp only [listedPair_423421a802a5_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_423421a802a5_19 "动物" "产地检疫证明" = true := by decide
example : listedPair_423421a802a5_19 "动物产品" "产地检疫证明" = true := by decide
example : listedPair_423421a802a5_19 "动物" "未列事项" = false := by decide
example : listedPair_423421a802a5_19 "未列对象" "产地检疫证明" = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十一条（节选）　动物的屠宰检疫由动物防疫监督机构实施。
行政主体与所列义务或权限的对应范围
-/
-- 仅核对首句规定的实施机关。第一项取「动物的屠宰检疫」这类主体或条件，第二项取「动物防疫监督机构」这类对应事项。
def listedPair_423421a802a5_21 (scope item : String) : Bool :=
  (["动物的屠宰检疫"] : List String).contains scope && (["动物防疫监督机构"] : List String).contains item
theorem rule_423421a802a5_21 (s i : String) :
    listedPair_423421a802a5_21 s i = true ↔ s ∈ (["动物的屠宰检疫"] : List String) ∧ i ∈ (["动物防疫监督机构"] : List String) := by
  simp only [listedPair_423421a802a5_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_423421a802a5_21 "动物的屠宰检疫" "动物防疫监督机构" = true := by decide
example : listedPair_423421a802a5_21 "动物的屠宰检疫" "动物防疫监督机构" = true := by decide
example : listedPair_423421a802a5_21 "动物的屠宰检疫" "未列事项" = false := by decide
example : listedPair_423421a802a5_21 "未列对象" "动物防疫监督机构" = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十四条（节选）　动物防疫监督工作人员执行动物防疫和动物防疫监督任务时，应当佩戴标志，出示执法证件，依法行政，文明执法。
行政主体与所列义务或权限的对应范围
-/
-- 限执行动物防疫和动物防疫监督任务时的要求。第一项取「动物防疫监督工作人员」这类主体或条件，第二项取「佩戴标志」这类对应事项。
def listedPair_423421a802a5_24 (scope item : String) : Bool :=
  (["动物防疫监督工作人员"] : List String).contains scope && (["佩戴标志", "出示执法证件", "依法行政", "文明执法"] : List String).contains item
theorem rule_423421a802a5_24 (s i : String) :
    listedPair_423421a802a5_24 s i = true ↔ s ∈ (["动物防疫监督工作人员"] : List String) ∧ i ∈ (["佩戴标志", "出示执法证件", "依法行政", "文明执法"] : List String) := by
  simp only [listedPair_423421a802a5_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_423421a802a5_24 "动物防疫监督工作人员" "佩戴标志" = true := by decide
example : listedPair_423421a802a5_24 "动物防疫监督工作人员" "文明执法" = true := by decide
example : listedPair_423421a802a5_24 "动物防疫监督工作人员" "未列事项" = false := by decide
example : listedPair_423421a802a5_24 "未列对象" "文明执法" = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第六条（节选）　从事实验动物工作的单位应当设立实验动物管理机构，配备专业技术人员，负责对实验动物项目的管理和对动物实验伦理审查。
行政主体与所列义务或权限的对应范围
-/
-- 仅列组织管理和人员配备要求。第一项取「从事实验动物工作的单位」这类主体或条件，第二项取「设立实验动物管理机构」这类对应事项。
def listedPair_401aef5601ea_6 (scope item : String) : Bool :=
  (["从事实验动物工作的单位"] : List String).contains scope && (["设立实验动物管理机构", "配备专业技术人员"] : List String).contains item
theorem rule_401aef5601ea_6 (s i : String) :
    listedPair_401aef5601ea_6 s i = true ↔ s ∈ (["从事实验动物工作的单位"] : List String) ∧ i ∈ (["设立实验动物管理机构", "配备专业技术人员"] : List String) := by
  simp only [listedPair_401aef5601ea_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_401aef5601ea_6 "从事实验动物工作的单位" "设立实验动物管理机构" = true := by decide
example : listedPair_401aef5601ea_6 "从事实验动物工作的单位" "配备专业技术人员" = true := by decide
example : listedPair_401aef5601ea_6 "从事实验动物工作的单位" "未列事项" = false := by decide
example : listedPair_401aef5601ea_6 "未列对象" "配备专业技术人员" = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第八条（节选）　从事实验动物工作的单位应当组织专业技术人员和技术工人参加实验动物相关专业的继续教育；
行政主体与所列义务或权限的对应范围
-/
-- 核对单位应组织参加实验动物相关专业继续教育的人员范围。第一项取「专业技术人员」这类主体或条件，第二项取「继续教育」这类对应事项。
def listedPair_401aef5601ea_8 (scope item : String) : Bool :=
  (["专业技术人员", "技术工人"] : List String).contains scope && (["继续教育"] : List String).contains item
theorem rule_401aef5601ea_8 (s i : String) :
    listedPair_401aef5601ea_8 s i = true ↔ s ∈ (["专业技术人员", "技术工人"] : List String) ∧ i ∈ (["继续教育"] : List String) := by
  simp only [listedPair_401aef5601ea_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_401aef5601ea_8 "专业技术人员" "继续教育" = true := by decide
example : listedPair_401aef5601ea_8 "技术工人" "继续教育" = true := by decide
example : listedPair_401aef5601ea_8 "专业技术人员" "未列事项" = false := by decide
example : listedPair_401aef5601ea_8 "未列对象" "继续教育" = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第九条（节选）　从事实验动物工作的单位应当对从事实验动物的工作人员采取安全防护措施，每年组织身体健康检查，确保工作人员的安全。
行政主体与所列义务或权限的对应范围
-/
-- 限对相关工作人员的安全保障和年度健康检查义务。第一项取「从事实验动物工作的单位」这类主体或条件，第二项取「采取安全防护措施」这类对应事项。
def listedPair_401aef5601ea_9 (scope item : String) : Bool :=
  (["从事实验动物工作的单位"] : List String).contains scope && (["采取安全防护措施", "每年组织身体健康检查"] : List String).contains item
theorem rule_401aef5601ea_9 (s i : String) :
    listedPair_401aef5601ea_9 s i = true ↔ s ∈ (["从事实验动物工作的单位"] : List String) ∧ i ∈ (["采取安全防护措施", "每年组织身体健康检查"] : List String) := by
  simp only [listedPair_401aef5601ea_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_401aef5601ea_9 "从事实验动物工作的单位" "采取安全防护措施" = true := by decide
example : listedPair_401aef5601ea_9 "从事实验动物工作的单位" "每年组织身体健康检查" = true := by decide
example : listedPair_401aef5601ea_9 "从事实验动物工作的单位" "未列事项" = false := by decide
example : listedPair_401aef5601ea_9 "未列对象" "每年组织身体健康检查" = false := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十二条（节选）　猪、牛、羊等牲畜应当实行定点交易、屠宰、检疫、检验。
行政主体与所列义务或权限的对应范围
-/
-- 只核对各类牲畜须实行定点管理的事项。第一项取「猪」这类主体或条件，第二项取「交易」这类对应事项。
def listedPair_1b5e79f708cb_32 (scope item : String) : Bool :=
  (["猪", "牛", "羊"] : List String).contains scope && (["交易", "屠宰", "检疫", "检验"] : List String).contains item
theorem rule_1b5e79f708cb_32 (s i : String) :
    listedPair_1b5e79f708cb_32 s i = true ↔ s ∈ (["猪", "牛", "羊"] : List String) ∧ i ∈ (["交易", "屠宰", "检疫", "检验"] : List String) := by
  simp only [listedPair_1b5e79f708cb_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1b5e79f708cb_32 "猪" "交易" = true := by decide
example : listedPair_1b5e79f708cb_32 "羊" "检验" = true := by decide
example : listedPair_1b5e79f708cb_32 "猪" "未列事项" = false := by decide
example : listedPair_1b5e79f708cb_32 "未列对象" "检验" = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第八条（节选）　全社会大力营造人文关怀的社会氛围，不得歧视艾滋病病毒感染者和艾滋病病人（以下简称感染者和病人）。感染者和病人及其家庭成员的婚姻、就业、就医、入学、入托、抚养、赡养等合法权益受法律保护。
行政主体与所列义务或权限的对应范围
-/
-- 限第二句中艾滋病病毒感染者和病人及其家庭成员受法律保护的合法权益。第一项取「感染者」这类主体或条件，第二项取「婚姻」这类对应事项。
def listedPair_e18947a3f914_8 (scope item : String) : Bool :=
  (["感染者", "病人", "家庭成员"] : List String).contains scope && (["婚姻", "就业", "就医", "入学", "入托", "抚养", "赡养"] : List String).contains item
theorem rule_e18947a3f914_8 (s i : String) :
    listedPair_e18947a3f914_8 s i = true ↔ s ∈ (["感染者", "病人", "家庭成员"] : List String) ∧ i ∈ (["婚姻", "就业", "就医", "入学", "入托", "抚养", "赡养"] : List String) := by
  simp only [listedPair_e18947a3f914_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e18947a3f914_8 "感染者" "婚姻" = true := by decide
example : listedPair_e18947a3f914_8 "家庭成员" "赡养" = true := by decide
example : listedPair_e18947a3f914_8 "感染者" "未列事项" = false := by decide
example : listedPair_e18947a3f914_8 "未列对象" "赡养" = false := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十四条（节选）　鼓励企业、院校、科研机构驯化、培育、示范和推广花卉新品种，开展花卉生产技术以及产品标准、土壤治理、病虫害防治、采后处理、贮藏运输等技术的研究和推广应用。
行政主体与所列义务或权限的对应范围
-/
-- 仅译鼓励参与花卉新品种示范推广的主体。第一项取「企业」这类主体或条件，第二项取「示范」这类对应事项。
def listedPair_a9c82b6ba4c4_14 (scope item : String) : Bool :=
  (["企业", "院校", "科研机构"] : List String).contains scope && (["示范", "推广"] : List String).contains item
theorem rule_a9c82b6ba4c4_14 (s i : String) :
    listedPair_a9c82b6ba4c4_14 s i = true ↔ s ∈ (["企业", "院校", "科研机构"] : List String) ∧ i ∈ (["示范", "推广"] : List String) := by
  simp only [listedPair_a9c82b6ba4c4_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a9c82b6ba4c4_14 "企业" "示范" = true := by decide
example : listedPair_a9c82b6ba4c4_14 "科研机构" "推广" = true := by decide
example : listedPair_a9c82b6ba4c4_14 "企业" "未列事项" = false := by decide
example : listedPair_a9c82b6ba4c4_14 "未列对象" "推广" = false := by decide

end LocalLaw.Supplement
