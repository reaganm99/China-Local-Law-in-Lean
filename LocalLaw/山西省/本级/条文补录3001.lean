import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十七条（节选）　提请常务委员会会议审议的撤销职务案，应当附有撤销职务的理由和主要问题的材料。
附件内容核对
-/
def check_8e9e37f1adf5_37 : Rule := ⟨"提请常务委员会会议审议的撤销职务案，", .attach, none, "附有", "撤销职务的理由和主要问题的材料", []⟩
theorem rule_8e9e37f1adf5_37 (e : Evidence) :
    review check_8e9e37f1adf5_37 e = .unmet ↔ deficient check_8e9e37f1adf5_37 e :=
  gap_iff check_8e9e37f1adf5_37 e
example : tests check_8e9e37f1adf5_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十六条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_b7c33371cae0_26 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_b7c33371cae0_26 (e : Evidence) :
    review check_b7c33371cae0_26 e = .unmet ↔ deficient check_b7c33371cae0_26 e :=
  gap_iff check_b7c33371cae0_26 e
example : tests check_b7c33371cae0_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十二条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_b7c33371cae0_42 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_b7c33371cae0_42 (e : Evidence) :
    review check_b7c33371cae0_42 e = .unmet ↔ deficient check_b7c33371cae0_42 e :=
  gap_iff check_b7c33371cae0_42 e
example : tests check_b7c33371cae0_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十九条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_0e2a86c0d302_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_0e2a86c0d302_49 (e : Evidence) :
    review check_0e2a86c0d302_49 e = .unmet ↔ deficient check_0e2a86c0d302_49 e :=
  gap_iff check_0e2a86c0d302_49 e
example : tests check_0e2a86c0d302_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_0e2a86c0d302_54 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_0e2a86c0d302_54 (e : Evidence) :
    review check_0e2a86c0d302_54 e = .unmet ↔ deficient check_0e2a86c0d302_54 e :=
  gap_iff check_0e2a86c0d302_54 e
example : tests check_0e2a86c0d302_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第三十五条（节选）　县级以上人民政府有关部门应当公布证明事项清单；
公示材料内容核对
-/
def check_1d01b2bea735_35 : Rule := ⟨"县级以上人民政府有关部门", .publish, none, "公布", "证明事项清单", []⟩
theorem rule_1d01b2bea735_35 (e : Evidence) :
    review check_1d01b2bea735_35 e = .unmet ↔ deficient check_1d01b2bea735_35 e :=
  gap_iff check_1d01b2bea735_35 e
example : tests check_1d01b2bea735_35 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十四条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_4d4f4eb0ccae_54 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_4d4f4eb0ccae_54 (e : Evidence) :
    review check_4d4f4eb0ccae_54 e = .unmet ↔ deficient check_4d4f4eb0ccae_54 e :=
  gap_iff check_4d4f4eb0ccae_54 e
example : tests check_4d4f4eb0ccae_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十五条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_4d4f4eb0ccae_55 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_4d4f4eb0ccae_55 (e : Evidence) :
    review check_4d4f4eb0ccae_55 e = .unmet ↔ deficient check_4d4f4eb0ccae_55 e :=
  gap_iff check_4d4f4eb0ccae_55 e
example : tests check_4d4f4eb0ccae_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第八条（节选）　房屋征收年度计划应当包括征收目的、征收范围、征收项目、补偿方式、补偿资金筹措等内容。
明确事项核对
-/
def check_26b4a3b2de48_8 : Rule := ⟨"房屋征收年度计划", .specify, none, "包括", "征收目的、征收范围、征收项目、补偿方式、补偿资金筹措等内容", []⟩
theorem rule_26b4a3b2de48_8 (e : Evidence) :
    review check_26b4a3b2de48_8 e = .unmet ↔ deficient check_26b4a3b2de48_8 e :=
  gap_iff check_26b4a3b2de48_8 e
example : tests check_26b4a3b2de48_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十八条（节选）　委托合同应当包括委托人名称、受托人名称、评估项目、评估目的、评估范围、评估要求以及委托日期等内容。
明确事项核对
-/
def check_26b4a3b2de48_38 : Rule := ⟨"委托合同", .specify, none, "包括", "委托人名称、受托人名称、评估项目、评估目的、评估范围、评估要求以及委托日期等内容", []⟩
theorem rule_26b4a3b2de48_38 (e : Evidence) :
    review check_26b4a3b2de48_38 e = .unmet ↔ deficient check_26b4a3b2de48_38 e :=
  gap_iff check_26b4a3b2de48_38 e
example : tests check_26b4a3b2de48_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第十一条（节选）　城市新建、改建、扩建的工程项目需要增加用水的，其工程项目总概算应当包括供水工程建设投资；
明确事项核对
-/
def check_30a492a1f802_11 : Rule := ⟨"城市新建、改建、扩建的工程项目需要增加用水的，其工程项目总概算", .specify, none, "包括", "供水工程建设投资", []⟩
theorem rule_30a492a1f802_11 (e : Evidence) :
    review check_30a492a1f802_11 e = .unmet ↔ deficient check_30a492a1f802_11 e :=
  gap_iff check_30a492a1f802_11 e
example : tests check_30a492a1f802_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十五条（节选）　房屋出租人和承租人应当签订书面租赁合同，
签署事项核对
-/
def check_f9c337ff9d6b_35 : Rule := ⟨"房屋出租人和承租人", .sign, none, "签订", "书面租赁合同", []⟩
theorem rule_f9c337ff9d6b_35 (e : Evidence) :
    review check_f9c337ff9d6b_35 e = .unmet ↔ deficient check_f9c337ff9d6b_35 e :=
  gap_iff check_f9c337ff9d6b_35 e
example : tests check_f9c337ff9d6b_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第十二条（节选）　城市更新片区策划应当明确边界范围、片区体检、发展定位、功能业态、更新方式、设计引导、更新项目、土地供应、规划调整、实施步骤等内容。
明确事项核对
-/
def check_4f5332f62436_12 : Rule := ⟨"城市更新片区策划", .specify, none, "明确", "边界范围、片区体检、发展定位、功能业态、更新方式、设计引导、更新项目、土地供应、规划调整、实施步骤等内容", []⟩
theorem rule_4f5332f62436_12 (e : Evidence) :
    review check_4f5332f62436_12 e = .unmet ↔ deficient check_4f5332f62436_12 e :=
  gap_iff check_4f5332f62436_12 e
example : tests check_4f5332f62436_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十五条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_7c3410b654ad_15 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_7c3410b654ad_15 (e : Evidence) :
    review check_7c3410b654ad_15 e = .unmet ↔ deficient check_7c3410b654ad_15 e :=
  gap_iff check_7c3410b654ad_15 e
example : tests check_7c3410b654ad_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十八条（节选）　报送规范性文件备案，应当附有备案报告和其他相关材料。
附件内容核对
-/
def check_3b4db355cb08_28 : Rule := ⟨"报送规范性文件备案，", .attach, none, "附有", "备案报告和其他相关材料", []⟩
theorem rule_3b4db355cb08_28 (e : Evidence) :
    review check_3b4db355cb08_28 e = .unmet ↔ deficient check_3b4db355cb08_28 e :=
  gap_iff check_3b4db355cb08_28 e
example : tests check_3b4db355cb08_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三十一条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_3b4db355cb08_31 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_3b4db355cb08_31 (e : Evidence) :
    review check_3b4db355cb08_31 e = .unmet ↔ deficient check_3b4db355cb08_31 e :=
  gap_iff check_3b4db355cb08_31 e
example : tests check_3b4db355cb08_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第五条（节选）　教育、人力资源和社会保障、新闻出版、电影、广播电视、文化和旅游、卫生健康、住房和城乡建设、市场监督管理、通信、邮政、金融等行政和行业主管部门，负责管理和监督本系统国家通用语言文字的使用，并应当明确负责此项工作的人员。
明确事项核对
-/
def check_9d43749ef6bb_5 : Rule := ⟨"教育、人力资源和社会保障、新闻出版、电影、广播电视、文化和旅游、卫生健康、住房和城乡建设、市场监督管理、通信、邮政、金融等行政和行业主管部门，负责管理和监督本系统国家通用语言文字的使用，并", .specify, none, "明确", "负责此项工作的人员", []⟩
theorem rule_9d43749ef6bb_5 (e : Evidence) :
    review check_9d43749ef6bb_5 e = .unmet ↔ deficient check_9d43749ef6bb_5 e :=
  gap_iff check_9d43749ef6bb_5 e
example : tests check_9d43749ef6bb_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十七条（节选）　对造成渔业水域严重污染的，县级以上人民政府渔业行政主管部门应当提出意见，
文书及材料核对
-/
def check_5926530a6f55_27 : Rule := ⟨"对造成渔业水域严重污染的，县级以上人民政府渔业行政主管部门", .submit, none, "提出", "意见", []⟩
theorem rule_5926530a6f55_27 (e : Evidence) :
    review check_5926530a6f55_27 e = .unmet ↔ deficient check_5926530a6f55_27 e :=
  gap_iff check_5926530a6f55_27 e
example : tests check_5926530a6f55_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十二条（节选）　学校、医院、车站、体育场（馆）等公共场所应当明确气象灾害应急联系人，
明确事项核对
-/
def check_19e7972f0834_22 : Rule := ⟨"学校、医院、车站、体育场（馆）等公共场所", .specify, none, "明确", "气象灾害应急联系人", []⟩
theorem rule_19e7972f0834_22 (e : Evidence) :
    review check_19e7972f0834_22 e = .unmet ↔ deficient check_19e7972f0834_22 e :=
  gap_iff check_19e7972f0834_22 e
example : tests check_19e7972f0834_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第三十一条（节选）　因增加举借债务进行的预算调整，预算调整方案报告应当包括政府举借债务的必要性和合法性，
明确事项核对
-/
def check_b4b156ea0d40_31 : Rule := ⟨"因增加举借债务进行的预算调整，预算调整方案报告", .specify, none, "包括", "政府举借债务的必要性和合法性", []⟩
theorem rule_b4b156ea0d40_31 (e : Evidence) :
    review check_b4b156ea0d40_31 e = .unmet ↔ deficient check_b4b156ea0d40_31 e :=
  gap_iff check_b4b156ea0d40_31 e
example : tests check_b4b156ea0d40_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
