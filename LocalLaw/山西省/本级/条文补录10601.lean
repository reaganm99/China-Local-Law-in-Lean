import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十八条（节选）　主席因健康情况等原因不能工作或者缺位的时候，由副主席代理工作。
明列事项的承办核对
-/
def check_adb3eff7335a_38 : Rule :=
  ⟨"主席因健康情况等原因不能工作或者缺位的时候", .matter, "副主席代理工作"⟩
theorem rule_adb3eff7335a_38 (e : Evidence) :
    review check_adb3eff7335a_38 e = .recorded ↔ e.scope check_adb3eff7335a_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_adb3eff7335a_38 e = .yes ∧ e.office check_adb3eff7335a_38.handling = .yes ∧
      e.action check_adb3eff7335a_38.handling = .yes :=
  recorded_iff check_adb3eff7335a_38 e
example : tests check_adb3eff7335a_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十三条（节选）　乡镇人民代表大会代表被暂时停止执行代表职务的，由乡镇人民代表大会代表资格审查委员会向乡镇人民代表大会报告。
明示前提的承办核对
-/
def check_adb3eff7335a_43 : Rule :=
  ⟨"乡镇人民代表大会代表被暂时停止执行代表职务的", .ifCase, "乡镇人民代表大会代表资格审查委员会向乡镇人民代表大会报告"⟩
theorem rule_adb3eff7335a_43 (e : Evidence) :
    review check_adb3eff7335a_43 e = .recorded ↔ e.scope check_adb3eff7335a_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_adb3eff7335a_43 e = .yes ∧ e.office check_adb3eff7335a_43.handling = .yes ∧
      e.action check_adb3eff7335a_43.handling = .yes :=
  recorded_iff check_adb3eff7335a_43 e
example : tests check_adb3eff7335a_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十七条（节选）　代表在省人民代表大会会议期间提出的建议、批评和意见，由大会秘书处根据其内容和有关机关、组织的职责，确定承办单位，通过代表议案建议网络平台交办。
明列事项的承办核对
-/
def check_3cdd77cc9c63_17 : Rule :=
  ⟨"代表在省人民代表大会会议期间提出的建议、批评和意见", .matter, "大会秘书处根据其内容和有关机关、组织的职责，确定承办单位，通过代表议案建议网络平台交办"⟩
theorem rule_3cdd77cc9c63_17 (e : Evidence) :
    review check_3cdd77cc9c63_17 e = .recorded ↔ e.scope check_3cdd77cc9c63_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3cdd77cc9c63_17 e = .yes ∧ e.office check_3cdd77cc9c63_17.handling = .yes ∧
      e.action check_3cdd77cc9c63_17.handling = .yes :=
  recorded_iff check_3cdd77cc9c63_17 e
example : tests check_3cdd77cc9c63_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十七条（节选）　大会秘书处对收到的代表议案进行整理、分类和分析，及时征求省人民代表大会专门委员会、常务委员会工作机构和办事机构的意见，提请议案审查委员会审查，由议案审查委员会向主席团提出关于代表议案的审查报告。
明列事项的承办核对
-/
def check_fdab52b8d9b8_17 : Rule :=
  ⟨"大会秘书处对收到的代表议案进行整理、分类和分析，及时征求省人民代表大会专门委员会、常务委员会工作机构和办事机构的意见，提请议案审查委员会审查", .matter, "议案审查委员会向主席团提出关于代表议案的审查报告"⟩
theorem rule_fdab52b8d9b8_17 (e : Evidence) :
    review check_fdab52b8d9b8_17 e = .recorded ↔ e.scope check_fdab52b8d9b8_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fdab52b8d9b8_17 e = .yes ∧ e.office check_fdab52b8d9b8_17.handling = .yes ∧
      e.action check_fdab52b8d9b8_17.handling = .yes :=
  recorded_iff check_fdab52b8d9b8_17 e
example : tests check_fdab52b8d9b8_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十四条（节选）　常务委员会会议审议主任会议提请的人事任免案前，由常务委员会主任或者副主任向常务委员会会议作被提名任免人员的情况说明。
所列节点之前的承办核对
-/
def check_8e9e37f1adf5_14 : Rule :=
  ⟨"常务委员会会议审议主任会议提请的人事任免案前", .earlier, "常务委员会主任或者副主任向常务委员会会议作被提名任免人员的情况说明"⟩
theorem rule_8e9e37f1adf5_14 (e : Evidence) :
    review check_8e9e37f1adf5_14 e = .recorded ↔ e.scope check_8e9e37f1adf5_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8e9e37f1adf5_14 e = .yes ∧ e.office check_8e9e37f1adf5_14.handling = .yes ∧
      e.action check_8e9e37f1adf5_14.handling = .yes :=
  recorded_iff check_8e9e37f1adf5_14 e
example : tests check_8e9e37f1adf5_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十五条（节选）　常务委员会决定任命、任命、批准任命的地方国家机关工作人员，其任职机构撤销或者合并的，原任职务自行终止，由原提请机关报常务委员会备案。
明列事项的承办核对
-/
def check_8e9e37f1adf5_25 : Rule :=
  ⟨"常务委员会决定任命、任命、批准任命的地方国家机关工作人员，其任职机构撤销或者合并的，原任职务自行终止", .matter, "原提请机关报常务委员会备案"⟩
theorem rule_8e9e37f1adf5_25 (e : Evidence) :
    review check_8e9e37f1adf5_25 e = .recorded ↔ e.scope check_8e9e37f1adf5_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8e9e37f1adf5_25 e = .yes ∧ e.office check_8e9e37f1adf5_25.handling = .yes ∧
      e.action check_8e9e37f1adf5_25.handling = .yes :=
  recorded_iff check_8e9e37f1adf5_25 e
example : tests check_8e9e37f1adf5_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十四条（节选）　各级人民代表大会代表的名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_4d4f4eb0ccae_14 : Rule :=
  ⟨"各级人民代表大会代表的名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_4d4f4eb0ccae_14 (e : Evidence) :
    review check_4d4f4eb0ccae_14 e = .recorded ↔ e.scope check_4d4f4eb0ccae_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4d4f4eb0ccae_14 e = .yes ∧ e.office check_4d4f4eb0ccae_14.handling = .yes ∧
      e.action check_4d4f4eb0ccae_14.handling = .yes :=
  recorded_iff check_4d4f4eb0ccae_14 e
example : tests check_4d4f4eb0ccae_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十五条（节选）　各级人民代表大会代表的名额，应一次全部分配到选区或者选举单位，由选区或者选举单位按应选名额进行选举。
明列事项的承办核对
-/
def check_4d4f4eb0ccae_15 : Rule :=
  ⟨"各级人民代表大会代表的名额，应一次全部分配到选区或者选举单位", .matter, "选区或者选举单位按应选名额进行选举"⟩
theorem rule_4d4f4eb0ccae_15 (e : Evidence) :
    review check_4d4f4eb0ccae_15 e = .recorded ↔ e.scope check_4d4f4eb0ccae_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4d4f4eb0ccae_15 e = .yes ∧ e.office check_4d4f4eb0ccae_15.handling = .yes ∧
      e.action check_4d4f4eb0ccae_15.handling = .yes :=
  recorded_iff check_4d4f4eb0ccae_15 e
example : tests check_4d4f4eb0ccae_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十七条（节选）　临时安置补助费、搬迁补助费的具体标准，由设区的市、县（市、区）人民政府根据当地物价水平规定，每二年公布一次。
明列事项的承办核对
-/
def check_26b4a3b2de48_27 : Rule :=
  ⟨"临时安置补助费、搬迁补助费的具体标准", .matter, "设区的市、县（市、区）人民政府根据当地物价水平规定，每二年公布一次"⟩
theorem rule_26b4a3b2de48_27 (e : Evidence) :
    review check_26b4a3b2de48_27 e = .recorded ↔ e.scope check_26b4a3b2de48_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_26b4a3b2de48_27 e = .yes ∧ e.office check_26b4a3b2de48_27.handling = .yes ∧
      e.action check_26b4a3b2de48_27.handling = .yes :=
  recorded_iff check_26b4a3b2de48_27 e
example : tests check_26b4a3b2de48_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十四条（节选）　常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议对法规草案修改稿进行审议。
所列节点之后的承办核对
-/
def check_5801dd930fe3_44 : Rule :=
  ⟨"常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议对法规草案修改稿进行审议"⟩
theorem rule_5801dd930fe3_44 (e : Evidence) :
    review check_5801dd930fe3_44 e = .recorded ↔ e.scope check_5801dd930fe3_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5801dd930fe3_44 e = .yes ∧ e.office check_5801dd930fe3_44.handling = .yes ∧
      e.action check_5801dd930fe3_44.handling = .yes :=
  recorded_iff check_5801dd930fe3_44 e
example : tests check_5801dd930fe3_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十六条（节选）　需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议进行审议。
所列节点之后的承办核对
-/
def check_5801dd930fe3_46 : Rule :=
  ⟨"需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议进行审议"⟩
theorem rule_5801dd930fe3_46 (e : Evidence) :
    review check_5801dd930fe3_46 e = .recorded ↔ e.scope check_5801dd930fe3_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5801dd930fe3_46 e = .yes ∧ e.office check_5801dd930fe3_46.handling = .yes ∧
      e.action check_5801dd930fe3_46.handling = .yes :=
  recorded_iff check_5801dd930fe3_46 e
example : tests check_5801dd930fe3_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十五条（节选）　外商投资企业设立劳动争议调解委员会的，由工会代表担任调解委员会主任，主持劳动争议调解委员会的日常工作。
明示前提的承办核对
-/
def check_0fb94d727ff2_25 : Rule :=
  ⟨"外商投资企业设立劳动争议调解委员会的", .ifCase, "工会代表担任调解委员会主任，主持劳动争议调解委员会的日常工作"⟩
theorem rule_0fb94d727ff2_25 (e : Evidence) :
    review check_0fb94d727ff2_25 e = .recorded ↔ e.scope check_0fb94d727ff2_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0fb94d727ff2_25 e = .yes ∧ e.office check_0fb94d727ff2_25.handling = .yes ∧
      e.action check_0fb94d727ff2_25.handling = .yes :=
  recorded_iff check_0fb94d727ff2_25 e
example : tests check_0fb94d727ff2_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第十四条（节选）　就近入学的范围，由县（市、区）人民政府教育行政部门根据本行政区域内学校布局及适龄儿童、少年数量和分布状况合理确定，并向社会公布。
明列事项的承办核对
-/
def check_2a9cad52974b_14 : Rule :=
  ⟨"就近入学的范围", .matter, "县（市、区）人民政府教育行政部门根据本行政区域内学校布局及适龄儿童、少年数量和分布状况合理确定，并向社会公布"⟩
theorem rule_2a9cad52974b_14 (e : Evidence) :
    review check_2a9cad52974b_14 e = .recorded ↔ e.scope check_2a9cad52974b_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2a9cad52974b_14 e = .yes ∧ e.office check_2a9cad52974b_14.handling = .yes ∧
      e.action check_2a9cad52974b_14.handling = .yes :=
  recorded_iff check_2a9cad52974b_14 e
example : tests check_2a9cad52974b_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三十五条（节选）　人民政府、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
明示前提的承办核对
-/
def check_3b4db355cb08_35 : Rule :=
  ⟨"人民政府、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作关于撤职案的说明"⟩
theorem rule_3b4db355cb08_35 (e : Evidence) :
    review check_3b4db355cb08_35 e = .recorded ↔ e.scope check_3b4db355cb08_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3b4db355cb08_35 e = .yes ∧ e.office check_3b4db355cb08_35.handling = .yes ∧
      e.action check_3b4db355cb08_35.handling = .yes :=
  recorded_iff check_3b4db355cb08_35 e
example : tests check_3b4db355cb08_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三十八条（节选）　常务委员会组成人员提出的审议意见，由人民代表大会有关专门委员会或者常务委员会有关工作机构归纳整理。
明列事项的承办核对
-/
def check_3b4db355cb08_38 : Rule :=
  ⟨"常务委员会组成人员提出的审议意见", .matter, "人民代表大会有关专门委员会或者常务委员会有关工作机构归纳整理"⟩
theorem rule_3b4db355cb08_38 (e : Evidence) :
    review check_3b4db355cb08_38 e = .recorded ↔ e.scope check_3b4db355cb08_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3b4db355cb08_38 e = .yes ∧ e.office check_3b4db355cb08_38.handling = .yes ∧
      e.action check_3b4db355cb08_38.handling = .yes :=
  recorded_iff check_3b4db355cb08_38 e
example : tests check_3b4db355cb08_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十二条（节选）　新建居民住宅区和居民区改造，应把居民委员会的办公用房，纳入建设计划，由负责建设的单位实施。
明列事项的承办核对
-/
def check_01a905e14c02_22 : Rule :=
  ⟨"新建居民住宅区和居民区改造，应把居民委员会的办公用房，纳入建设计划", .matter, "负责建设的单位实施"⟩
theorem rule_01a905e14c02_22 (e : Evidence) :
    review check_01a905e14c02_22 e = .recorded ↔ e.scope check_01a905e14c02_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_01a905e14c02_22 e = .yes ∧ e.office check_01a905e14c02_22.handling = .yes ∧
      e.action check_01a905e14c02_22.handling = .yes :=
  recorded_iff check_01a905e14c02_22 e
example : tests check_01a905e14c02_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第三十五条（节选）　村民委员会成员、村务监督委员会成员、村民小组组长等有关工作人员的报酬或者补贴，由县级人民政府按照有关规定，根据本地区经济社会发展水平，结合工作实际确定。
明列事项的承办核对
-/
def check_496b186005d9_35 : Rule :=
  ⟨"村民委员会成员、村务监督委员会成员、村民小组组长等有关工作人员的报酬或者补贴", .matter, "县级人民政府按照有关规定，根据本地区经济社会发展水平，结合工作实际确定"⟩
theorem rule_496b186005d9_35 (e : Evidence) :
    review check_496b186005d9_35 e = .recorded ↔ e.scope check_496b186005d9_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_496b186005d9_35 e = .yes ∧ e.office check_496b186005d9_35.handling = .yes ∧
      e.action check_496b186005d9_35.handling = .yes :=
  recorded_iff check_496b186005d9_35 e
example : tests check_496b186005d9_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十六条（节选）　旅游景区、景点的等级评定，由省人民政府管理旅游工作的部门按照国家标准组织实施，并分别将其纳入国际、国内旅游线路，向社会公告。
明列事项的承办核对
-/
def check_d1eefdaebe9d_26 : Rule :=
  ⟨"旅游景区、景点的等级评定", .matter, "省人民政府管理旅游工作的部门按照国家标准组织实施，并分别将其纳入国际、国内旅游线路，向社会公告"⟩
theorem rule_d1eefdaebe9d_26 (e : Evidence) :
    review check_d1eefdaebe9d_26 e = .recorded ↔ e.scope check_d1eefdaebe9d_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d1eefdaebe9d_26 e = .yes ∧ e.office check_d1eefdaebe9d_26.handling = .yes ∧
      e.action check_d1eefdaebe9d_26.handling = .yes :=
  recorded_iff check_d1eefdaebe9d_26 e
example : tests check_d1eefdaebe9d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第六条（节选）　国家兴建的水工程，属全民所有，由县级以上人民政府设置管理机构。
明列事项的承办核对
-/
def check_3de1d05ccfc0_6 : Rule :=
  ⟨"国家兴建的水工程，属全民所有", .matter, "县级以上人民政府设置管理机构"⟩
theorem rule_3de1d05ccfc0_6 (e : Evidence) :
    review check_3de1d05ccfc0_6 e = .recorded ↔ e.scope check_3de1d05ccfc0_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3de1d05ccfc0_6 e = .yes ∧ e.office check_3de1d05ccfc0_6.handling = .yes ∧
      e.action check_3de1d05ccfc0_6.handling = .yes :=
  recorded_iff check_3de1d05ccfc0_6 e
example : tests check_3de1d05ccfc0_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十六条（节选）　水工程新增用水单位或原用水单位增加用水量，水工程管理单位应报经上级主管部门批准，由新用水单位修建替代工程或交纳替代工程补偿费。
明列事项的承办核对
-/
def check_3de1d05ccfc0_16 : Rule :=
  ⟨"水工程新增用水单位或原用水单位增加用水量，水工程管理单位应报经上级主管部门批准", .matter, "新用水单位修建替代工程或交纳替代工程补偿费"⟩
theorem rule_3de1d05ccfc0_16 (e : Evidence) :
    review check_3de1d05ccfc0_16 e = .recorded ↔ e.scope check_3de1d05ccfc0_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3de1d05ccfc0_16 e = .yes ∧ e.office check_3de1d05ccfc0_16.handling = .yes ∧
      e.action check_3de1d05ccfc0_16.handling = .yes :=
  recorded_iff check_3de1d05ccfc0_16 e
example : tests check_3de1d05ccfc0_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第十八条（节选）　法律援助机构之间发生受理争议的，由共同的上一级司法行政部门在三日内指定受理。
明示前提的承办核对
-/
def check_5b0efa5aada2_18 : Rule :=
  ⟨"法律援助机构之间发生受理争议的", .ifCase, "共同的上一级司法行政部门在三日内指定受理"⟩
theorem rule_5b0efa5aada2_18 (e : Evidence) :
    review check_5b0efa5aada2_18 e = .recorded ↔ e.scope check_5b0efa5aada2_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5b0efa5aada2_18 e = .yes ∧ e.office check_5b0efa5aada2_18.handling = .yes ∧
      e.action check_5b0efa5aada2_18.handling = .yes :=
  recorded_iff check_5b0efa5aada2_18 e
example : tests check_5b0efa5aada2_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十六条（节选）　开采矿产储量规模为小型的河砂及砖瓦黏土，由县级地质矿产主管部门审批登记，颁发采矿许可证。
明列事项的承办核对
-/
def check_d758c040305c_16 : Rule :=
  ⟨"开采矿产储量规模为小型的河砂及砖瓦黏土", .matter, "县级地质矿产主管部门审批登记，颁发采矿许可证"⟩
theorem rule_d758c040305c_16 (e : Evidence) :
    review check_d758c040305c_16 e = .recorded ↔ e.scope check_d758c040305c_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d758c040305c_16 e = .yes ∧ e.office check_d758c040305c_16.handling = .yes ∧
      e.action check_d758c040305c_16.handling = .yes :=
  recorded_iff check_d758c040305c_16 e
example : tests check_d758c040305c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十一条（节选）　按照国家和省有关规定应进行地震安全性评价的建设工程，由省地震工作主管部门根据审定的地震安全性评价结果确定抗震设防要求，下达抗震设防要求审批书，或将初审意见报国务院地震行政主管部门。
明列事项的承办核对
-/
def check_b45f786b6136_21 : Rule :=
  ⟨"按照国家和省有关规定应进行地震安全性评价的建设工程", .matter, "省地震工作主管部门根据审定的地震安全性评价结果确定抗震设防要求，下达抗震设防要求审批书，或将初审意见报国务院地震行政主管部门"⟩
theorem rule_b45f786b6136_21 (e : Evidence) :
    review check_b45f786b6136_21 e = .recorded ↔ e.scope check_b45f786b6136_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b45f786b6136_21 e = .yes ∧ e.office check_b45f786b6136_21.handling = .yes ∧
      e.action check_b45f786b6136_21.handling = .yes :=
  recorded_iff check_b45f786b6136_21 e
example : tests check_b45f786b6136_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十一条（节选）　风景名胜区建设工程选址意见书、建设用地规划许可证、建设工程规划许可证，由省人民政府建设行政主管部门统一监制。
明列事项的承办核对
-/
def check_3b799e172a21_31 : Rule :=
  ⟨"风景名胜区建设工程选址意见书、建设用地规划许可证、建设工程规划许可证", .matter, "省人民政府建设行政主管部门统一监制"⟩
theorem rule_3b799e172a21_31 (e : Evidence) :
    review check_3b799e172a21_31 e = .recorded ↔ e.scope check_3b799e172a21_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3b799e172a21_31 e = .yes ∧ e.office check_3b799e172a21_31.handling = .yes ∧
      e.action check_3b799e172a21_31.handling = .yes :=
  recorded_iff check_3b799e172a21_31 e
example : tests check_3b799e172a21_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
