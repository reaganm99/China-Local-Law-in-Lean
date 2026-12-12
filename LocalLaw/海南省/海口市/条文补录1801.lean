import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十五条（节选）　各代表团审议地方性法规案时，提案人、有关机关、组织应当根据代表团的要求，派人介绍情况，
依明示要求办理
-/
def check_8857ef91bd5b_25 : Rule := ⟨"各代表团审议地方性法规案时，提案人、有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_8857ef91bd5b_25 (e : Evidence) :
    review check_8857ef91bd5b_25 e = .missing ↔ gap check_8857ef91bd5b_25 e :=
  gap_iff check_8857ef91bd5b_25 e
example : tests check_8857ef91bd5b_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十三条（节选）　市、区人民政府应当按照保护规划和历史文化街区专项规划，优先建设和完善历史文化街区的基础设施和公共服务设施，
依明示要求办理
-/
def check_606fdc3be4c2_23 : Rule := ⟨"市、区人民政府", .instruction, "按照保护规划和历史文化街区专项规划", "优先建设和完善历史文化街区的基础设施和公共服务设施"⟩
theorem rule_606fdc3be4c2_23 (e : Evidence) :
    review check_606fdc3be4c2_23 e = .missing ↔ gap check_606fdc3be4c2_23 e :=
  gap_iff check_606fdc3be4c2_23 e
example : tests check_606fdc3be4c2_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十五条（节选）　旅游和文化行政主管部门应当根据不同文物的保护需要，制定具体的保护措施，
根据实际情况办理
-/
def check_606fdc3be4c2_35 : Rule := ⟨"旅游和文化行政主管部门", .circumstance, "根据不同文物的保护需要", "制定具体的保护措施"⟩
theorem rule_606fdc3be4c2_35 (e : Evidence) :
    review check_606fdc3be4c2_35 e = .missing ↔ gap check_606fdc3be4c2_35 e :=
  gap_iff check_606fdc3be4c2_35 e
example : tests check_606fdc3be4c2_35 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十四条（节选）　旅游和文化行政主管部门应当按照国家和本省有关规定，认定和公布本级非物质文化遗产代表性项目的代表性传承人、代表性传承团体（群体），
依明示要求办理
-/
def check_606fdc3be4c2_44 : Rule := ⟨"旅游和文化行政主管部门", .instruction, "按照国家和本省有关规定", "认定和公布本级非物质文化遗产代表性项目的代表性传承人、代表性传承团体（群体）"⟩
theorem rule_606fdc3be4c2_44 (e : Evidence) :
    review check_606fdc3be4c2_44 e = .missing ↔ gap check_606fdc3be4c2_44 e :=
  gap_iff check_606fdc3be4c2_44 e
example : tests check_606fdc3be4c2_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三条（节选）　制定和实施城乡规划，应当结合实际，合理确定建设规模和时序，
结合特定情况办理
-/
def check_bfbbf9ab7d58_3 : Rule := ⟨"制定和实施城乡规划，", .consider, "结合实际", "合理确定建设规模和时序"⟩
theorem rule_bfbbf9ab7d58_3 (e : Evidence) :
    review check_bfbbf9ab7d58_3 e = .missing ↔ gap check_bfbbf9ab7d58_3 e :=
  gap_iff check_bfbbf9ab7d58_3 e
example : tests check_bfbbf9ab7d58_3 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第七条（节选）　市城乡规划委员会应当根据市人民政府确定的工作职责，制定运作程序和表决方式等工作规程。
依明示要求办理
-/
def check_bfbbf9ab7d58_7 : Rule := ⟨"市城乡规划委员会", .instruction, "根据市人民政府确定的工作职责", "制定运作程序和表决方式等工作规程"⟩
theorem rule_bfbbf9ab7d58_7 (e : Evidence) :
    review check_bfbbf9ab7d58_7 e = .missing ↔ gap check_bfbbf9ab7d58_7 e :=
  gap_iff check_bfbbf9ab7d58_7 e
example : tests check_bfbbf9ab7d58_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第五条（节选）　规划、土地、住建、公安、市政、园林、环卫、工商、生态环保等有关行政管理部门，应当按照各自职责，协同做好综合执法的相关工作。
依明示要求办理
-/
def check_d98fb19957b8_5 : Rule := ⟨"规划、土地、住建、公安、市政、园林、环卫、工商、生态环保等有关行政管理部门，", .instruction, "按照各自职责", "协同做好综合执法的相关工作"⟩
theorem rule_d98fb19957b8_5 (e : Evidence) :
    review check_d98fb19957b8_5 e = .missing ↔ gap check_d98fb19957b8_5 e :=
  gap_iff check_d98fb19957b8_5 e
example : tests check_d98fb19957b8_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第六条（节选）　市、区人民政府应当根据区域面积、人口数量、管理需求等状况，合理配置综合执法人员和城市管理执法协管人员，
根据实际情况办理
-/
def check_d98fb19957b8_6 : Rule := ⟨"市、区人民政府", .circumstance, "根据区域面积、人口数量、管理需求等状况", "合理配置综合执法人员和城市管理执法协管人员"⟩
theorem rule_d98fb19957b8_6 (e : Evidence) :
    review check_d98fb19957b8_6 e = .missing ↔ gap check_d98fb19957b8_6 e :=
  gap_iff check_d98fb19957b8_6 e
example : tests check_d98fb19957b8_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第七条（节选）　修建性详细规划应当根据控制性详细规划，明确绿地布局，
依明示要求办理
-/
def check_478a8727bc8a_7 : Rule := ⟨"修建性详细规划", .instruction, "根据控制性详细规划", "明确绿地布局"⟩
theorem rule_478a8727bc8a_7 (e : Evidence) :
    review check_478a8727bc8a_7 e = .missing ↔ gap check_478a8727bc8a_7 e :=
  gap_iff check_478a8727bc8a_7 e
example : tests check_478a8727bc8a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第十六条（节选）　城市绿线范围内的公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等，应当按照《城市用地分类与规划建设用地标准》、《公园设计规范》等标准，进行绿地建设。
依明示要求办理
-/
def check_478a8727bc8a_16 : Rule := ⟨"城市绿线范围内的公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等，", .instruction, "按照《城市用地分类与规划建设用地标准》、《公园设计规范》等标准", "进行绿地建设"⟩
theorem rule_478a8727bc8a_16 (e : Evidence) :
    review check_478a8727bc8a_16 e = .missing ↔ gap check_478a8727bc8a_16 e :=
  gap_iff check_478a8727bc8a_16 e
example : tests check_478a8727bc8a_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十九条（节选）　市、区人民政府应当按照国家和省有关规定，建立长期护理保险制度，
依明示要求办理
-/
def check_53b99561f587_19 : Rule := ⟨"市、区人民政府", .instruction, "按照国家和省有关规定", "建立长期护理保险制度"⟩
theorem rule_53b99561f587_19 (e : Evidence) :
    review check_53b99561f587_19 e = .missing ↔ gap check_53b99561f587_19 e :=
  gap_iff check_53b99561f587_19 e
example : tests check_53b99561f587_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第三条（节选）　江东新区应当按照海南自由贸易港建设的有关要求，坚持生态优先、绿色发展，
依明示要求办理
-/
def check_12485d76007f_3 : Rule := ⟨"江东新区", .instruction, "按照海南自由贸易港建设的有关要求", "坚持生态优先、绿色发展"⟩
theorem rule_12485d76007f_3 (e : Evidence) :
    review check_12485d76007f_3 e = .missing ↔ gap check_12485d76007f_3 e :=
  gap_iff check_12485d76007f_3 e
example : tests check_12485d76007f_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第五条（节选）　市发展和改革、自然资源和规划、水务、林业、农业农村、园林和环境卫生、住房和城乡建设、交通运输和港航管理、公安、市场监督管理、综合行政执法等部门应当按照各自职责，做好江东新区生态环境保护的相关工作。
依明示要求办理
-/
def check_12485d76007f_5 : Rule := ⟨"市发展和改革、自然资源和规划、水务、林业、农业农村、园林和环境卫生、住房和城乡建设、交通运输和港航管理、公安、市场监督管理、综合行政执法等部门", .instruction, "按照各自职责", "做好江东新区生态环境保护的相关工作"⟩
theorem rule_12485d76007f_5 (e : Evidence) :
    review check_12485d76007f_5 e = .missing ↔ gap check_12485d76007f_5 e :=
  gap_iff check_12485d76007f_5 e
example : tests check_12485d76007f_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第七条（节选）　消防救援、市场监督管理、住房和城乡建设等部门应当按照各自职责，加强对生产、流通和使用领域消防产品质量的监督检查，
依明示要求办理
-/
def check_bb1b3e249e94_7 : Rule := ⟨"消防救援、市场监督管理、住房和城乡建设等部门", .instruction, "按照各自职责", "加强对生产、流通和使用领域消防产品质量的监督检查"⟩
theorem rule_bb1b3e249e94_7 (e : Evidence) :
    review check_bb1b3e249e94_7 e = .missing ↔ gap check_bb1b3e249e94_7 e :=
  gap_iff check_bb1b3e249e94_7 e
example : tests check_bb1b3e249e94_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十九条（节选）　高速公路、隧道、大型桥梁等设施的管理者应当根据应急处置需要，配置灭火救援装备、器材，
根据实际情况办理
-/
def check_bb1b3e249e94_19 : Rule := ⟨"高速公路、隧道、大型桥梁等设施的管理者", .circumstance, "根据应急处置需要", "配置灭火救援装备、器材"⟩
theorem rule_bb1b3e249e94_19 (e : Evidence) :
    review check_bb1b3e249e94_19 e = .missing ↔ gap check_bb1b3e249e94_19 e :=
  gap_iff check_bb1b3e249e94_19 e
example : tests check_bb1b3e249e94_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十条（节选）　工会、共青团、妇联等团体应当结合自身特点，组织开展对职工、青少年、妇女等的健康教育活动。
结合特定情况办理
-/
def check_6b5b02c7cf71_20 : Rule := ⟨"工会、共青团、妇联等团体", .consider, "结合自身特点", "组织开展对职工、青少年、妇女等的健康教育活动"⟩
theorem rule_6b5b02c7cf71_20 (e : Evidence) :
    review check_6b5b02c7cf71_20 e = .missing ↔ gap check_6b5b02c7cf71_20 e :=
  gap_iff check_6b5b02c7cf71_20 e
example : tests check_6b5b02c7cf71_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第四条（节选）　住建、规划、工商、安监、公安、教育等行政主管部门应当按照职责分工，做好电梯安全监督管理工作。
依明示要求办理
-/
def check_fd313632330b_4 : Rule := ⟨"住建、规划、工商、安监、公安、教育等行政主管部门", .instruction, "按照职责分工", "做好电梯安全监督管理工作"⟩
theorem rule_fd313632330b_4 (e : Evidence) :
    review check_fd313632330b_4 e = .missing ↔ gap check_fd313632330b_4 e :=
  gap_iff check_fd313632330b_4 e
example : tests check_fd313632330b_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十条（节选）　农业、林业、海洋渔业等行政主管部门及科学技术协会应当根据农村实际情况，制定并组织实施农村科普工作计划；
根据实际情况办理
-/
def check_beea3571e9a6_10 : Rule := ⟨"农业、林业、海洋渔业等行政主管部门及科学技术协会", .circumstance, "根据农村实际情况", "制定并组织实施农村科普工作计划"⟩
theorem rule_beea3571e9a6_10 (e : Evidence) :
    review check_beea3571e9a6_10 e = .missing ↔ gap check_beea3571e9a6_10 e :=
  gap_iff check_beea3571e9a6_10 e
example : tests check_beea3571e9a6_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第十六条（节选）　市、区生态环境保护行政主管部门和龙塘饮用水水源保护区管理机构应当按照各自职责建立动态巡查制度，组织对龙塘饮用水水源保护区、准保护区及相关设施进行巡查；
依明示要求办理
-/
def check_c3860c10e9f3_16 : Rule := ⟨"市、区生态环境保护行政主管部门和龙塘饮用水水源保护区管理机构", .instruction, "按照各自职责建立动态巡查制度", "组织对龙塘饮用水水源保护区、准保护区及相关设施进行巡查"⟩
theorem rule_c3860c10e9f3_16 (e : Evidence) :
    review check_c3860c10e9f3_16 e = .missing ↔ gap check_c3860c10e9f3_16 e :=
  gap_iff check_c3860c10e9f3_16 e
example : tests check_c3860c10e9f3_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
