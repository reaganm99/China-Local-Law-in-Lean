import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十六条（节选）　市、县（市）人民代表大会常务委员会应当通过执法检查、工作视察、听取专项工作报告等形式对城乡规划实施情况进行监督，必要时可以作出决议、决定。
义务和选项分句分别核对
-/
def check_3b41a35a9a30_36 : Rule :=
  ⟨⟨"市、县（市）人民代表大会常务委员会", .duty, "通过执法检查、工作视察、听取专项工作报告等形式对城乡规划实施情况进行监督"⟩, ⟨"必要时", .option, "作出决议、决定"⟩⟩
theorem rule_3b41a35a9a30_36 (a b : Evidence) :
    verified check_3b41a35a9a30_36.first a (review check_3b41a35a9a30_36 a b).1 ∧
    verified check_3b41a35a9a30_36.second b (review check_3b41a35a9a30_36 a b).2 :=
  verified_pair check_3b41a35a9a30_36 a b
example : tests check_3b41a35a9a30_36 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十八条（节选）　城市地下空间建设项目规划条件中已明确与相邻城市地下空间建设项目连通要求的，先建单位应当按照规划要求和专业规范预留地下连通工程接口，后建单位应当履行后续城市地下空间建设项目连通义务。
义务和义务分句分别核对
-/
def check_bb6f50f8b131_18 : Rule :=
  ⟨⟨"城市地下空间建设项目规划条件中已明确与相邻城市地下空间建设项目连通要求的，先建单位", .duty, "按照规划要求和专业规范预留地下连通工程接口"⟩, ⟨"后建单位", .duty, "履行后续城市地下空间建设项目连通义务"⟩⟩
theorem rule_bb6f50f8b131_18 (a b : Evidence) :
    verified check_bb6f50f8b131_18.first a (review check_bb6f50f8b131_18 a b).1 ∧
    verified check_bb6f50f8b131_18.second b (review check_bb6f50f8b131_18 a b).2 :=
  verified_pair check_bb6f50f8b131_18 a b
example : tests check_bb6f50f8b131_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十一条（节选）　区、县（市）景观照明建设规划应当根据市景观照明建设总体规划编制，并报市市容和环境卫生主管部门备案；（二）本市景观照明建设规划区域内的建筑物、构筑物、道路、广场、绿地等，应当按照规划要求建设照明设施。
义务和义务分句分别核对
-/
def check_2f130a0cf90e_21 : Rule :=
  ⟨⟨"区、县（市）景观照明建设规划", .duty, "根据市景观照明建设总体规划编制，并报市市容和环境卫生主管部门备案"⟩, ⟨"（二）本市景观照明建设规划区域内的建筑物、构筑物、道路、广场、绿地等，", .duty, "按照规划要求建设照明设施"⟩⟩
theorem rule_2f130a0cf90e_21 (a b : Evidence) :
    verified check_2f130a0cf90e_21.first a (review check_2f130a0cf90e_21 a b).1 ∧
    verified check_2f130a0cf90e_21.second b (review check_2f130a0cf90e_21 a b).2 :=
  verified_pair check_2f130a0cf90e_21 a b
example : tests check_2f130a0cf90e_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第二十六条（节选）　具备条件的国家机关、企业事业单位、社会团体可以将其机动车专用停车场向社会开放，并可以实行有偿使用。
选项和选项分句分别核对
-/
def check_2429ea763ce3_26 : Rule :=
  ⟨⟨"具备条件的国家机关、企业事业单位、社会团体", .option, "将其机动车专用停车场向社会开放"⟩, ⟨"并", .option, "实行有偿使用"⟩⟩
theorem rule_2429ea763ce3_26 (a b : Evidence) :
    verified check_2429ea763ce3_26.first a (review check_2429ea763ce3_26 a b).1 ∧
    verified check_2429ea763ce3_26.second b (review check_2429ea763ce3_26 a b).2 :=
  verified_pair check_2429ea763ce3_26 a b
example : tests check_2429ea763ce3_26 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第二十七条（节选）　大型商场、超市、影剧院、景区等经营性场所的机动车专用停车场，在闲置时段应当错时向社会开放，并可以实行有偿使用。
义务和选项分句分别核对
-/
def check_2429ea763ce3_27 : Rule :=
  ⟨⟨"大型商场、超市、影剧院、景区等经营性场所的机动车专用停车场，在闲置时段", .duty, "错时向社会开放"⟩, ⟨"并", .option, "实行有偿使用"⟩⟩
theorem rule_2429ea763ce3_27 (a b : Evidence) :
    verified check_2429ea763ce3_27.first a (review check_2429ea763ce3_27 a b).1 ∧
    verified check_2429ea763ce3_27.second b (review check_2429ea763ce3_27 a b).2 :=
  verified_pair check_2429ea763ce3_27 a b
example : tests check_2429ea763ce3_27 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十七条（节选）　社会信用主体有权要求采集、归集其社会信用信息的公共信用信息工作机构屏蔽其自身的表彰奖励、志愿服务、慈善捐赠、见义勇为等社会信用信息，也有权要求屏蔽其通过市公共信用信息共享平台自主申报的市场信用信息。
权利和权利分句分别核对
-/
def check_7964b1f8de6f_37 : Rule :=
  ⟨⟨"社会信用主体", .right, "要求采集、归集其社会信用信息的公共信用信息工作机构屏蔽其自身的表彰奖励、志愿服务、慈善捐赠、见义勇为等社会信用信息"⟩, ⟨"也", .right, "要求屏蔽其通过市公共信用信息共享平台自主申报的市场信用信息"⟩⟩
theorem rule_7964b1f8de6f_37 (a b : Evidence) :
    verified check_7964b1f8de6f_37.first a (review check_7964b1f8de6f_37 a b).1 ∧
    verified check_7964b1f8de6f_37.second b (review check_7964b1f8de6f_37 a b).2 :=
  verified_pair check_7964b1f8de6f_37 a b
example : tests check_7964b1f8de6f_37 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
