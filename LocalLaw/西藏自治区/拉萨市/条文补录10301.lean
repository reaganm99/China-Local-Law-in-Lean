import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十条（节选）　提请市人大常委会任免的国家机关工作人员的职务，在任免案通过之前，不得对外公布，报请任命人员不得行使拟任职务。
禁令和禁令分句分别核对
-/
def check_bf5276af94bf_20 : Rule :=
  ⟨⟨"提请市人大常委会任免的国家机关工作人员的职务，在任免案通过之前，", .ban, "对外公布"⟩, ⟨"报请任命人员", .ban, "行使拟任职务"⟩⟩
theorem rule_bf5276af94bf_20 (a b : Evidence) :
    verified check_bf5276af94bf_20.first a (review check_bf5276af94bf_20 a b).1 ∧
    verified check_bf5276af94bf_20.second b (review check_bf5276af94bf_20 a b).2 :=
  verified_pair check_bf5276af94bf_20 a b
example : tests check_bf5276af94bf_20 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十四条（节选）　向常务委员会提出的地方性法规议案、重大事项议案，应当在常务委员会举行会议的二十日前提出；向常务委员会提出人事任免议案，应当在常务委员会举行会议的十五日前提出。
义务和义务分句分别核对
-/
def check_53f650789672_14 : Rule :=
  ⟨⟨"向常务委员会提出的地方性法规议案、重大事项议案，", .duty, "在常务委员会举行会议的二十日前提出"⟩, ⟨"向常务委员会提出人事任免议案，", .duty, "在常务委员会举行会议的十五日前提出"⟩⟩
theorem rule_53f650789672_14 (a b : Evidence) :
    verified check_53f650789672_14.first a (review check_53f650789672_14 a b).1 ∧
    verified check_53f650789672_14.second b (review check_53f650789672_14 a b).2 :=
  verified_pair check_53f650789672_14 a b
example : tests check_53f650789672_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四十二条（节选）　经自然资源行政主管部门批准建设的临时建筑物、构筑物不得转让、出租、抵押或者擅自改变使用性质，住房和城乡建设行政主管部门不得办理房屋产权登记。
禁令和禁令分句分别核对
-/
def check_e7117aa80d4e_42 : Rule :=
  ⟨⟨"经自然资源行政主管部门批准建设的临时建筑物、构筑物", .ban, "转让、出租、抵押或者擅自改变使用性质"⟩, ⟨"住房和城乡建设行政主管部门", .ban, "办理房屋产权登记"⟩⟩
theorem rule_e7117aa80d4e_42 (a b : Evidence) :
    verified check_e7117aa80d4e_42.first a (review check_e7117aa80d4e_42 a b).1 ∧
    verified check_e7117aa80d4e_42.second b (review check_e7117aa80d4e_42 a b).2 :=
  verified_pair check_e7117aa80d4e_42 a b
example : tests check_e7117aa80d4e_42 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第二十四条（节选）　取用水单位和个人应当按照水主管部门批准的计划用水，不得抢占、破坏水源，擅自截水或者开挖引水口门。
义务和禁令分句分别核对
-/
def check_d3f1b09438f5_24 : Rule :=
  ⟨⟨"取用水单位和个人", .duty, "按照水主管部门批准的计划用水"⟩, ⟨"", .ban, "抢占、破坏水源，擅自截水或者开挖引水口门"⟩⟩
theorem rule_d3f1b09438f5_24 (a b : Evidence) :
    verified check_d3f1b09438f5_24.first a (review check_d3f1b09438f5_24 a b).1 ∧
    verified check_d3f1b09438f5_24.second b (review check_d3f1b09438f5_24 a b).2 :=
  verified_pair check_d3f1b09438f5_24 a b
example : tests check_d3f1b09438f5_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十二条（节选）　老城区核心保护区内，除经过审批的基础设施和公共服务设施外，不得进行新建、改建、扩建和拆除建（构）筑物；进行房屋、设施整修和功能配置调整时，外观应当保持原状。
禁令和义务分句分别核对
-/
def check_f03be32c6508_12 : Rule :=
  ⟨⟨"老城区核心保护区内，除经过审批的基础设施和公共服务设施外，", .ban, "进行新建、改建、扩建和拆除建（构）筑物"⟩, ⟨"进行房屋、设施整修和功能配置调整时，外观", .duty, "保持原状"⟩⟩
theorem rule_f03be32c6508_12 (a b : Evidence) :
    verified check_f03be32c6508_12.first a (review check_f03be32c6508_12 a b).1 ∧
    verified check_f03be32c6508_12.second b (review check_f03be32c6508_12 a b).2 :=
  verified_pair check_f03be32c6508_12 a b
example : tests check_f03be32c6508_12 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
