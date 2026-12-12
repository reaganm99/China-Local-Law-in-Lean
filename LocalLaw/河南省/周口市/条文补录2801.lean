import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第六条（节选）　市、县（市、区）城市市容环境卫生行政主管部门和文化广电旅游、教育、卫生、水利等有关部门，以及车站、广场、商场、公园、旅游景点等公共场所的经营和管理单位，应当加强对城市市容和环境卫生相关知识的宣传教育，
加强工作力度核对
-/
def check_36b59f62c8a6_6 : Rule := ⟨"市、县（市、区）城市市容环境卫生行政主管部门和文化广电旅游、教育、卫生、水利等有关部门，以及车站、广场、商场、公园、旅游景点等公共场所的经营和管理单位，", .strengthen, "加强", "对城市市容和环境卫生相关知识的宣传教育"⟩
theorem rule_36b59f62c8a6_6 (e : Evidence) :
    review check_36b59f62c8a6_6 e = .met ↔ fulfilled check_36b59f62c8a6_6 e :=
  met_iff check_36b59f62c8a6_6 e
example : tests check_36b59f62c8a6_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二十六条（节选）　市、贾鲁河流域县、区人民政府应当统筹城乡污水集中处理设施以及农村污水配套管网建设，
统筹职责核对
-/
def check_d6b620e80e3c_26 : Rule := ⟨"市、贾鲁河流域县、区人民政府", .coordination, "统筹", "城乡污水集中处理设施以及农村污水配套管网建设"⟩
theorem rule_d6b620e80e3c_26 (e : Evidence) :
    review check_d6b620e80e3c_26 e = .met ↔ fulfilled check_d6b620e80e3c_26 e :=
  met_iff check_d6b620e80e3c_26 e
example : tests check_d6b620e80e3c_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第七条（节选）　组织编制高标准农田建设规划应当征求农业农村、自然资源和规划、生态环境、交通运输、水利、气象、林业、电力等有关部门和单位以及相关农村集体经济组织、新型农业经营主体等的意见。
征求职责核对
-/
def check_04415d1bb956_7 : Rule := ⟨"组织编制高标准农田建设规划", .procedure, "征求", "农业农村、自然资源和规划、生态环境、交通运输、水利、气象、林业、电力等有关部门和单位以及相关农村集体经济组织、新型农业经营主体等的意见"⟩
theorem rule_04415d1bb956_7 (e : Evidence) :
    review check_04415d1bb956_7 e = .met ↔ fulfilled check_04415d1bb956_7 e :=
  met_iff check_04415d1bb956_7 e
example : tests check_04415d1bb956_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十三条（节选）　县（市）、区人民政府农业农村部门根据高标准农田建设规划，组织高标准农田建设项目初步设计，应当征求同级自然资源和规划、交通运输、水利、气象、林业、电力等有关部门和单位以及项目所在地乡镇人民政府、农村集体经济组织、新型农业经营主体等的意见，
征求职责核对
-/
def check_04415d1bb956_13 : Rule := ⟨"县（市）、区人民政府农业农村部门根据高标准农田建设规划，组织高标准农田建设项目初步设计，", .procedure, "征求", "同级自然资源和规划、交通运输、水利、气象、林业、电力等有关部门和单位以及项目所在地乡镇人民政府、农村集体经济组织、新型农业经营主体等的意见"⟩
theorem rule_04415d1bb956_13 (e : Evidence) :
    review check_04415d1bb956_13 e = .met ↔ fulfilled check_04415d1bb956_13 e :=
  met_iff check_04415d1bb956_13 e
example : tests check_04415d1bb956_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十四条（节选）　县（市）、区人民政府农业农村、自然资源和规划、交通运输、水利、气象、林业、电力等部门和单位，应当协调推进高标准农田建设项目和项目区内的土地整理、道路交通、农田水利、气象监测、农田防护林、高低压输配电等项目的规划、建设。
协调职责核对
-/
def check_04415d1bb956_14 : Rule := ⟨"县（市）、区人民政府农业农村、自然资源和规划、交通运输、水利、气象、林业、电力等部门和单位，", .coordination, "协调", "推进高标准农田建设项目和项目区内的土地整理、道路交通、农田水利、气象监测、农田防护林、高低压输配电等项目的规划、建设"⟩
theorem rule_04415d1bb956_14 (e : Evidence) :
    review check_04415d1bb956_14 e = .met ↔ fulfilled check_04415d1bb956_14 e :=
  met_iff check_04415d1bb956_14 e
example : tests check_04415d1bb956_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十条（节选）　高标准农田建设项目实行县（市）、区初验、市验收，综合评价高标准农田建设项目完成情况、建设质量、资金使用情况等，项目验收应当听取项目所在地村（居）民委员会、农村集体经济组织、农民等的意见和建议。
听取职责核对
-/
def check_04415d1bb956_20 : Rule := ⟨"高标准农田建设项目实行县（市）、区初验、市验收，综合评价高标准农田建设项目完成情况、建设质量、资金使用情况等，项目验收", .procedure, "听取", "项目所在地村（居）民委员会、农村集体经济组织、农民等的意见和建议"⟩
theorem rule_04415d1bb956_20 (e : Evidence) :
    review check_04415d1bb956_20 e = .met ↔ fulfilled check_04415d1bb956_20 e :=
  met_iff check_04415d1bb956_20 e
example : tests check_04415d1bb956_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十条（节选）　市、县人民政府应当统筹推进农高区高标准农田建设。
统筹推进职责核对
-/
def check_35dabc10bc83_20 : Rule := ⟨"市、县人民政府", .combined, "统筹推进", "农高区高标准农田建设"⟩
theorem rule_35dabc10bc83_20 (e : Evidence) :
    review check_35dabc10bc83_20 e = .met ↔ fulfilled check_35dabc10bc83_20 e :=
  met_iff check_35dabc10bc83_20 e
example : tests check_35dabc10bc83_20 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十二条（节选）　农高区应当加强生态环境保护，
加强工作力度核对
-/
def check_35dabc10bc83_22 : Rule := ⟨"农高区", .strengthen, "加强", "生态环境保护"⟩
theorem rule_35dabc10bc83_22 (e : Evidence) :
    review check_35dabc10bc83_22 e = .met ↔ fulfilled check_35dabc10bc83_22 e :=
  met_iff check_35dabc10bc83_22 e
example : tests check_35dabc10bc83_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十五条（节选）　管委会应当会同相关部门和单位建立企业合规监督评估机制，
会同职责核对
-/
def check_35dabc10bc83_45 : Rule := ⟨"管委会", .coordination, "会同", "相关部门和单位建立企业合规监督评估机制"⟩
theorem rule_35dabc10bc83_45 (e : Evidence) :
    review check_35dabc10bc83_45 e = .met ↔ fulfilled check_35dabc10bc83_45 e :=
  met_iff check_35dabc10bc83_45 e
example : tests check_35dabc10bc83_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
