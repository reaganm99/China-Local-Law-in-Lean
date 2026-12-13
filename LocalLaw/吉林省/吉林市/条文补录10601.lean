import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第七条（节选）　各专门委员会主任委员、副主任委员和委员的人选，由市人民代表大会主席团在代表中提名，大会通过。
明列事项的承办核对
-/
def check_64dc60b689b6_7 : Rule :=
  ⟨"各专门委员会主任委员、副主任委员和委员的人选", .matter, "市人民代表大会主席团在代表中提名，大会通过"⟩
theorem rule_64dc60b689b6_7 (e : Evidence) :
    review check_64dc60b689b6_7 e = .recorded ↔ e.scope check_64dc60b689b6_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_64dc60b689b6_7 e = .yes ∧ e.office check_64dc60b689b6_7.handling = .yes ∧
      e.action check_64dc60b689b6_7.handling = .yes :=
  recorded_iff check_64dc60b689b6_7 e
example : tests check_64dc60b689b6_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十三条（节选）　经过审议，主席团决定不作为议案处理的，可作为建议、批评和意见处理，由市人民代表大会人事代表选举委员会交有关机关和组织研究处理，并负责答复。
明列事项的承办核对
-/
def check_f5f90def05f0_23 : Rule :=
  ⟨"经过审议，主席团决定不作为议案处理的，可作为建议、批评和意见处理", .matter, "市人民代表大会人事代表选举委员会交有关机关和组织研究处理，并负责答复"⟩
theorem rule_f5f90def05f0_23 (e : Evidence) :
    review check_f5f90def05f0_23 e = .recorded ↔ e.scope check_f5f90def05f0_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f5f90def05f0_23 e = .yes ∧ e.office check_f5f90def05f0_23.handling = .yes ∧
      e.action check_f5f90def05f0_23.handling = .yes :=
  recorded_iff check_f5f90def05f0_23 e
example : tests check_f5f90def05f0_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十六条（节选）　在市人民代表大会闭会期间向市人民代表大会常务委员会提出辞职的，由主任会议将其辞职请求提请市人民代表大会常务委员会会议审议决定。
明示前提的承办核对
-/
def check_f5f90def05f0_36 : Rule :=
  ⟨"在市人民代表大会闭会期间向市人民代表大会常务委员会提出辞职的", .ifCase, "主任会议将其辞职请求提请市人民代表大会常务委员会会议审议决定"⟩
theorem rule_f5f90def05f0_36 (e : Evidence) :
    review check_f5f90def05f0_36 e = .recorded ↔ e.scope check_f5f90def05f0_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f5f90def05f0_36 e = .yes ∧ e.office check_f5f90def05f0_36.handling = .yes ∧
      e.action check_f5f90def05f0_36.handling = .yes :=
  recorded_iff check_f5f90def05f0_36 e
example : tests check_f5f90def05f0_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十四条（节选）　依据有关法律、法规以及规划要求，需要改变产权调换地点、安置层位的，由房屋征收部门与被征收人协商解决。
明示前提的承办核对
-/
def check_8504fb5c92d5_34 : Rule :=
  ⟨"依据有关法律、法规以及规划要求，需要改变产权调换地点、安置层位的", .ifCase, "房屋征收部门与被征收人协商解决"⟩
theorem rule_8504fb5c92d5_34 (e : Evidence) :
    review check_8504fb5c92d5_34 e = .recorded ↔ e.scope check_8504fb5c92d5_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8504fb5c92d5_34 e = .yes ∧ e.office check_8504fb5c92d5_34.handling = .yes ∧
      e.action check_8504fb5c92d5_34.handling = .yes :=
  recorded_iff check_8504fb5c92d5_34 e
example : tests check_8504fb5c92d5_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十八条（节选）　被征收住宅房屋的房屋权属证书、登记簿未标注套内建筑面积的，由房屋征收部门委托房地产测绘机构测绘确定。
明示前提的承办核对
-/
def check_8504fb5c92d5_38 : Rule :=
  ⟨"被征收住宅房屋的房屋权属证书、登记簿未标注套内建筑面积的", .ifCase, "房屋征收部门委托房地产测绘机构测绘确定"⟩
theorem rule_8504fb5c92d5_38 (e : Evidence) :
    review check_8504fb5c92d5_38 e = .recorded ↔ e.scope check_8504fb5c92d5_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8504fb5c92d5_38 e = .yes ∧ e.office check_8504fb5c92d5_38.handling = .yes ∧
      e.action check_8504fb5c92d5_38.handling = .yes :=
  recorded_iff check_8504fb5c92d5_38 e
example : tests check_8504fb5c92d5_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第九条（节选）　出让合同应按照平等、自愿、有偿的原则，由市、县级自然资源主管部门与土地使用者签订。
明列事项的承办核对
-/
def check_a7efacf4f037_9 : Rule :=
  ⟨"出让合同应按照平等、自愿、有偿的原则", .matter, "市、县级自然资源主管部门与土地使用者签订"⟩
theorem rule_a7efacf4f037_9 (e : Evidence) :
    review check_a7efacf4f037_9 e = .recorded ↔ e.scope check_a7efacf4f037_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a7efacf4f037_9 e = .yes ∧ e.office check_a7efacf4f037_9.handling = .yes ∧
      e.action check_a7efacf4f037_9.handling = .yes :=
  recorded_iff check_a7efacf4f037_9 e
example : tests check_a7efacf4f037_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十二条（节选）　隐瞒有关情况或者提供虚假证件、资料导致登记不实的，由当事人承担法律责任。
明示前提的承办核对
-/
def check_eb81c31c59b4_52 : Rule :=
  ⟨"隐瞒有关情况或者提供虚假证件、资料导致登记不实的", .ifCase, "当事人承担法律责任"⟩
theorem rule_eb81c31c59b4_52 (e : Evidence) :
    review check_eb81c31c59b4_52 e = .recorded ↔ e.scope check_eb81c31c59b4_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eb81c31c59b4_52 e = .yes ∧ e.office check_eb81c31c59b4_52.handling = .yes ∧
      e.action check_eb81c31c59b4_52.handling = .yes :=
  recorded_iff check_eb81c31c59b4_52 e
example : tests check_eb81c31c59b4_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第二条（节选）　建成区的具体范围，由市人民政府依据管理工作实际确定并向社会公布。
明列事项的承办核对
-/
def check_2c90b9e5672d_2 : Rule :=
  ⟨"建成区的具体范围", .matter, "市人民政府依据管理工作实际确定并向社会公布"⟩
theorem rule_2c90b9e5672d_2 (e : Evidence) :
    review check_2c90b9e5672d_2 e = .recorded ↔ e.scope check_2c90b9e5672d_2.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2c90b9e5672d_2 e = .yes ∧ e.office check_2c90b9e5672d_2.handling = .yes ∧
      e.action check_2c90b9e5672d_2.handling = .yes :=
  recorded_iff check_2c90b9e5672d_2 e
example : tests check_2c90b9e5672d_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十一条（节选）　各类建（构）筑物、场地或设施的防雷装置的维修、养护，由产权单位或委托管理的单位负责。
明列事项的承办核对
-/
def check_bc61d3ffe012_31 : Rule :=
  ⟨"各类建（构）筑物、场地或设施的防雷装置的维修、养护", .matter, "产权单位或委托管理的单位负责"⟩
theorem rule_bc61d3ffe012_31 (e : Evidence) :
    review check_bc61d3ffe012_31 e = .recorded ↔ e.scope check_bc61d3ffe012_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bc61d3ffe012_31 e = .yes ∧ e.office check_bc61d3ffe012_31.handling = .yes ∧
      e.action check_bc61d3ffe012_31.handling = .yes :=
  recorded_iff check_bc61d3ffe012_31 e
example : tests check_bc61d3ffe012_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
