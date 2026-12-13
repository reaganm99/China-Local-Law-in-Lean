import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十五条（节选）　主席因故不能履行职责时，由副主席代理工作。
所列场合的承办核对
-/
def check_1c91a4cc3275_45 : Rule :=
  ⟨"主席因故不能履行职责时", .atOccasion, "副主席代理工作"⟩
theorem rule_1c91a4cc3275_45 (e : Evidence) :
    review check_1c91a4cc3275_45 e = .recorded ↔ e.scope check_1c91a4cc3275_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1c91a4cc3275_45 e = .yes ∧ e.office check_1c91a4cc3275_45.handling = .yes ∧
      e.action check_1c91a4cc3275_45.handling = .yes :=
  recorded_iff check_1c91a4cc3275_45 e
example : tests check_1c91a4cc3275_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十四条（节选）　省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，大会通过。
明列事项的承办核对
-/
def check_12b985e4e692_34 : Rule :=
  ⟨"省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名，大会通过"⟩
theorem rule_12b985e4e692_34 (e : Evidence) :
    review check_12b985e4e692_34 e = .recorded ↔ e.scope check_12b985e4e692_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_12b985e4e692_34 e = .yes ∧ e.office check_12b985e4e692_34.handling = .yes ∧
      e.action check_12b985e4e692_34.handling = .yes :=
  recorded_iff check_12b985e4e692_34 e
example : tests check_12b985e4e692_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十条（节选）　省人民代表大会会议选举和表决通过专门委员会成员人选的具体办法，由主席团提出，提交省人民代表大会全体会议通过。
明列事项的承办核对
-/
def check_12b985e4e692_40 : Rule :=
  ⟨"省人民代表大会会议选举和表决通过专门委员会成员人选的具体办法", .matter, "主席团提出，提交省人民代表大会全体会议通过"⟩
theorem rule_12b985e4e692_40 (e : Evidence) :
    review check_12b985e4e692_40 e = .recorded ↔ e.scope check_12b985e4e692_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_12b985e4e692_40 e = .yes ∧ e.office check_12b985e4e692_40.handling = .yes ∧
      e.action check_12b985e4e692_40.handling = .yes :=
  recorded_iff check_12b985e4e692_40 e
example : tests check_12b985e4e692_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第六条（节选）　商品价格和服务价格，除政府定价和政府指导价外，由经营者依法自主制定。
明列事项的承办核对
-/
def check_1773282985a8_6 : Rule :=
  ⟨"商品价格和服务价格，除政府定价和政府指导价外", .matter, "经营者依法自主制定"⟩
theorem rule_1773282985a8_6 (e : Evidence) :
    review check_1773282985a8_6 e = .recorded ↔ e.scope check_1773282985a8_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1773282985a8_6 e = .yes ∧ e.office check_1773282985a8_6.handling = .yes ∧
      e.action check_1773282985a8_6.handling = .yes :=
  recorded_iff check_1773282985a8_6 e
example : tests check_1773282985a8_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五十四条（节选）　在江河、湖泊、水库等水域发现的死亡畜禽，由所在地县（市、区）人民政府组织收集、处理并溯源。
明列事项的承办核对
-/
def check_d2738782f38e_54 : Rule :=
  ⟨"在江河、湖泊、水库等水域发现的死亡畜禽", .matter, "所在地县（市、区）人民政府组织收集、处理并溯源"⟩
theorem rule_d2738782f38e_54 (e : Evidence) :
    review check_d2738782f38e_54 e = .recorded ↔ e.scope check_d2738782f38e_54.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d2738782f38e_54 e = .yes ∧ e.office check_d2738782f38e_54.handling = .yes ∧
      e.action check_d2738782f38e_54.handling = .yes :=
  recorded_iff check_d2738782f38e_54 e
example : tests check_d2738782f38e_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十九条（节选）　代表因法定情形而终止代表资格、被暂时停止执行代表职务的或者在任期内恢复执行代表职务的，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告。
明示前提的承办核对
-/
def check_261e897a005c_39 : Rule :=
  ⟨"代表因法定情形而终止代表资格、被暂时停止执行代表职务的或者在任期内恢复执行代表职务的", .ifCase, "代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告"⟩
theorem rule_261e897a005c_39 (e : Evidence) :
    review check_261e897a005c_39 e = .recorded ↔ e.scope check_261e897a005c_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_261e897a005c_39 e = .yes ∧ e.office check_261e897a005c_39.handling = .yes ∧
      e.action check_261e897a005c_39.handling = .yes :=
  recorded_iff check_261e897a005c_39 e
example : tests check_261e897a005c_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十四条（节选）　全省各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_c41837ddbaee_24 : Rule :=
  ⟨"全省各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_c41837ddbaee_24 (e : Evidence) :
    review check_c41837ddbaee_24 e = .recorded ↔ e.scope check_c41837ddbaee_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c41837ddbaee_24 e = .yes ∧ e.office check_c41837ddbaee_24.handling = .yes ∧
      e.action check_c41837ddbaee_24.handling = .yes :=
  recorded_iff check_c41837ddbaee_24 e
example : tests check_c41837ddbaee_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十条（节选）　常务委员会听取的专项工作报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况或者执行决议、决定情况的报告，由常务委员会向本级人民代表大会代表通报并向社会公布。
明列事项的承办核对
-/
def check_e774851a4655_20 : Rule :=
  ⟨"常务委员会听取的专项工作报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况或者执行决议、决定情况的报告", .matter, "常务委员会向本级人民代表大会代表通报并向社会公布"⟩
theorem rule_e774851a4655_20 (e : Evidence) :
    review check_e774851a4655_20 e = .recorded ↔ e.scope check_e774851a4655_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e774851a4655_20 e = .yes ∧ e.office check_e774851a4655_20.handling = .yes ∧
      e.action check_e774851a4655_20.handling = .yes :=
  recorded_iff check_e774851a4655_20 e
example : tests check_e774851a4655_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七十七条（节选）　人民政府、监察委员会、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
明示前提的承办核对
-/
def check_e774851a4655_77 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作关于撤职案的说明"⟩
theorem rule_e774851a4655_77 (e : Evidence) :
    review check_e774851a4655_77 e = .recorded ↔ e.scope check_e774851a4655_77.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e774851a4655_77 e = .yes ∧ e.office check_e774851a4655_77.handling = .yes ∧
      e.action check_e774851a4655_77.handling = .yes :=
  recorded_iff check_e774851a4655_77 e
example : tests check_e774851a4655_77 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第十七条（节选）　居民委员会日常运转经费、成员报酬及其标准，由县（市、区）人民政府或者上级人民政府规定并拨付。
明列事项的承办核对
-/
def check_2a0cb65e55dd_17 : Rule :=
  ⟨"居民委员会日常运转经费、成员报酬及其标准", .matter, "县（市、区）人民政府或者上级人民政府规定并拨付"⟩
theorem rule_2a0cb65e55dd_17 (e : Evidence) :
    review check_2a0cb65e55dd_17 e = .recorded ↔ e.scope check_2a0cb65e55dd_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2a0cb65e55dd_17 e = .yes ∧ e.office check_2a0cb65e55dd_17.handling = .yes ∧
      e.action check_2a0cb65e55dd_17.handling = .yes :=
  recorded_iff check_2a0cb65e55dd_17 e
example : tests check_2a0cb65e55dd_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十一条（节选）　母婴保健技术鉴定委员会组成人员，由卫生行政部门提名，报同级人民政府聘任。
明列事项的承办核对
-/
def check_27584b7c4922_21 : Rule :=
  ⟨"母婴保健技术鉴定委员会组成人员", .matter, "卫生行政部门提名，报同级人民政府聘任"⟩
theorem rule_27584b7c4922_21 (e : Evidence) :
    review check_27584b7c4922_21 e = .recorded ↔ e.scope check_27584b7c4922_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_27584b7c4922_21 e = .yes ∧ e.office check_27584b7c4922_21.handling = .yes ∧
      e.action check_27584b7c4922_21.handling = .yes :=
  recorded_iff check_27584b7c4922_21 e
example : tests check_27584b7c4922_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十四条（节选）　馆藏档案的开放审核，由档案馆会同档案形成单位或者移交单位共同负责。
明列事项的承办核对
-/
def check_bc9a48e43f00_34 : Rule :=
  ⟨"馆藏档案的开放审核", .matter, "档案馆会同档案形成单位或者移交单位共同负责"⟩
theorem rule_bc9a48e43f00_34 (e : Evidence) :
    review check_bc9a48e43f00_34 e = .recorded ↔ e.scope check_bc9a48e43f00_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bc9a48e43f00_34 e = .yes ∧ e.office check_bc9a48e43f00_34.handling = .yes ∧
      e.action check_bc9a48e43f00_34.handling = .yes :=
  recorded_iff check_bc9a48e43f00_34 e
example : tests check_bc9a48e43f00_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十四条（节选）　对担任监护人有争议的，由精神障碍患者的所在单位或者住所地的居民委员会、村民委员会在近亲属中指定。
明示前提的承办核对
-/
def check_306315bf40c7_14 : Rule :=
  ⟨"对担任监护人有争议的", .ifCase, "精神障碍患者的所在单位或者住所地的居民委员会、村民委员会在近亲属中指定"⟩
theorem rule_306315bf40c7_14 (e : Evidence) :
    review check_306315bf40c7_14 e = .recorded ↔ e.scope check_306315bf40c7_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_306315bf40c7_14 e = .yes ∧ e.office check_306315bf40c7_14.handling = .yes ∧
      e.action check_306315bf40c7_14.handling = .yes :=
  recorded_iff check_306315bf40c7_14 e
example : tests check_306315bf40c7_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十五条（节选）　职工代表缺额时，由原选举单位依照选举职工代表程序补选。
所列场合的承办核对
-/
def check_90463e8bf2b2_15 : Rule :=
  ⟨"职工代表缺额时", .atOccasion, "原选举单位依照选举职工代表程序补选"⟩
theorem rule_90463e8bf2b2_15 (e : Evidence) :
    review check_90463e8bf2b2_15 e = .recorded ↔ e.scope check_90463e8bf2b2_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_90463e8bf2b2_15 e = .yes ∧ e.office check_90463e8bf2b2_15.handling = .yes ∧
      e.action check_90463e8bf2b2_15.handling = .yes :=
  recorded_iff check_90463e8bf2b2_15 e
example : tests check_90463e8bf2b2_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

end LocalLaw.Supplement
