import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十三条（节选）　已登记公布的一般不可移动文物，由区县文物行政部门或者开发区管理委员会建立资料档案，设立保护标志，明确保护管理责任人并书面告知其法定的权利和义务。
明列事项的承办核对
-/
def check_01dfc3440344_23 : Rule :=
  ⟨"已登记公布的一般不可移动文物", .matter, "区县文物行政部门或者开发区管理委员会建立资料档案，设立保护标志，明确保护管理责任人并书面告知其法定的权利和义务"⟩
theorem rule_01dfc3440344_23 (e : Evidence) :
    review check_01dfc3440344_23 e = .recorded ↔ e.scope check_01dfc3440344_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_01dfc3440344_23 e = .yes ∧ e.office check_01dfc3440344_23.handling = .yes ∧
      e.action check_01dfc3440344_23.handling = .yes :=
  recorded_iff check_01dfc3440344_23 e
example : tests check_01dfc3440344_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十一条（节选）　公民、法人和其他组织因依法采取不可移动文物保护措施或者配合政府进行不可移动文物保护而遭受损失的，由市、区县人民政府或者开发区管理委员会对其所受损失予以合理补偿。
明示前提的承办核对
-/
def check_01dfc3440344_41 : Rule :=
  ⟨"公民、法人和其他组织因依法采取不可移动文物保护措施或者配合政府进行不可移动文物保护而遭受损失的", .ifCase, "市、区县人民政府或者开发区管理委员会对其所受损失予以合理补偿"⟩
theorem rule_01dfc3440344_41 (e : Evidence) :
    review check_01dfc3440344_41 e = .recorded ↔ e.scope check_01dfc3440344_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_01dfc3440344_41 e = .yes ∧ e.office check_01dfc3440344_41.handling = .yes ∧
      e.action check_01dfc3440344_41.handling = .yes :=
  recorded_iff check_01dfc3440344_41 e
example : tests check_01dfc3440344_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十四条（节选）　遗址保护范围内有碍遗址保护的现有建筑及其他设施按照国家计划，由区县人民政府分期分批组织迁建或者拆除，并按有关规定对被拆迁的村民、居民予以安置和补偿。
明列事项的承办核对
-/
def check_ae25c5f531da_14 : Rule :=
  ⟨"遗址保护范围内有碍遗址保护的现有建筑及其他设施按照国家计划", .matter, "区县人民政府分期分批组织迁建或者拆除，并按有关规定对被拆迁的村民、居民予以安置和补偿"⟩
theorem rule_ae25c5f531da_14 (e : Evidence) :
    review check_ae25c5f531da_14 e = .recorded ↔ e.scope check_ae25c5f531da_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ae25c5f531da_14 e = .yes ∧ e.office check_ae25c5f531da_14.handling = .yes ∧
      e.action check_ae25c5f531da_14.handling = .yes :=
  recorded_iff check_ae25c5f531da_14 e
example : tests check_ae25c5f531da_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第六条（节选）　征用集体土地进行储备的，由资源规划主管部门按照法定程序组织实施，将已征用的土地直接存入政府土地储备库。
明示前提的承办核对
-/
def check_24c136789d16_6 : Rule :=
  ⟨"征用集体土地进行储备的", .ifCase, "资源规划主管部门按照法定程序组织实施，将已征用的土地直接存入政府土地储备库"⟩
theorem rule_24c136789d16_6 (e : Evidence) :
    review check_24c136789d16_6 e = .recorded ↔ e.scope check_24c136789d16_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_24c136789d16_6 e = .yes ∧ e.office check_24c136789d16_6.handling = .yes ∧
      e.action check_24c136789d16_6.handling = .yes :=
  recorded_iff check_24c136789d16_6 e
example : tests check_24c136789d16_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三十五条（节选）　本条例施行前已建成的住宅未达到一户一贸易结算水表的，由城市供水企业按照市人民政府的规定逐步改造。
明示前提的承办核对
-/
def check_ae05c865e4a8_35 : Rule :=
  ⟨"本条例施行前已建成的住宅未达到一户一贸易结算水表的", .ifCase, "城市供水企业按照市人民政府的规定逐步改造"⟩
theorem rule_ae05c865e4a8_35 (e : Evidence) :
    review check_ae05c865e4a8_35 e = .recorded ↔ e.scope check_ae05c865e4a8_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ae05c865e4a8_35 e = .yes ∧ e.office check_ae05c865e4a8_35.handling = .yes ∧
      e.action check_ae05c865e4a8_35.handling = .yes :=
  recorded_iff check_ae05c865e4a8_35 e
example : tests check_ae05c865e4a8_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十二条（节选）　用户主体变更的，应在结清费用的基础上办理过户手续，由新用户与城市供水企业重新签订供用水合同。
明列事项的承办核对
-/
def check_ae05c865e4a8_42 : Rule :=
  ⟨"用户主体变更的，应在结清费用的基础上办理过户手续", .matter, "新用户与城市供水企业重新签订供用水合同"⟩
theorem rule_ae05c865e4a8_42 (e : Evidence) :
    review check_ae05c865e4a8_42 e = .recorded ↔ e.scope check_ae05c865e4a8_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ae05c865e4a8_42 e = .yes ∧ e.office check_ae05c865e4a8_42.handling = .yes ∧
      e.action check_ae05c865e4a8_42.handling = .yes :=
  recorded_iff check_ae05c865e4a8_42 e
example : tests check_ae05c865e4a8_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十九条（节选）　开发区内的高新技术及其产品和技术合同的认定，科技成果和产品的鉴定，各类科技产业计划等项目的审报、审查，由开发区管理委员会按规定程序组织进行。
明列事项的承办核对
-/
def check_55d766e71e23_19 : Rule :=
  ⟨"开发区内的高新技术及其产品和技术合同的认定，科技成果和产品的鉴定，各类科技产业计划等项目的审报、审查", .matter, "开发区管理委员会按规定程序组织进行"⟩
theorem rule_55d766e71e23_19 (e : Evidence) :
    review check_55d766e71e23_19 e = .recorded ↔ e.scope check_55d766e71e23_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_55d766e71e23_19 e = .yes ∧ e.office check_55d766e71e23_19.handling = .yes ∧
      e.action check_55d766e71e23_19.handling = .yes :=
  recorded_iff check_55d766e71e23_19 e
example : tests check_55d766e71e23_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第二十三条（节选）　业主委员会是业主大会的执行机构，由业主大会选举产生。
明列事项的承办核对
-/
def check_299bd6a0a564_23 : Rule :=
  ⟨"业主委员会是业主大会的执行机构", .matter, "业主大会选举产生"⟩
theorem rule_299bd6a0a564_23 (e : Evidence) :
    review check_299bd6a0a564_23 e = .recorded ↔ e.scope check_299bd6a0a564_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_299bd6a0a564_23 e = .yes ∧ e.office check_299bd6a0a564_23.handling = .yes ∧
      e.action check_299bd6a0a564_23.handling = .yes :=
  recorded_iff check_299bd6a0a564_23 e
example : tests check_299bd6a0a564_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十九条（节选）　篡改统计资料、编造虚假数据骗取荣誉称号、物质奖励或晋升职务的，由作出有关决定的机关或上级机关、监察机关取消其荣誉称号，追缴所得物质奖励和撤销晋升的职务。
明示前提的承办核对
-/
def check_96b0e35bfeda_39 : Rule :=
  ⟨"篡改统计资料、编造虚假数据骗取荣誉称号、物质奖励或晋升职务的", .ifCase, "作出有关决定的机关或上级机关、监察机关取消其荣誉称号，追缴所得物质奖励和撤销晋升的职务"⟩
theorem rule_96b0e35bfeda_39 (e : Evidence) :
    review check_96b0e35bfeda_39 e = .recorded ↔ e.scope check_96b0e35bfeda_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_96b0e35bfeda_39 e = .yes ∧ e.office check_96b0e35bfeda_39.handling = .yes ∧
      e.action check_96b0e35bfeda_39.handling = .yes :=
  recorded_iff check_96b0e35bfeda_39 e
example : tests check_96b0e35bfeda_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三十六条（节选）　集中供热价格的核定和调整，由价格主管部门按照相关权限的规定提出方案，举行听证会，按照规定程序报批。
明列事项的承办核对
-/
def check_e4c0864c3966_36 : Rule :=
  ⟨"集中供热价格的核定和调整", .matter, "价格主管部门按照相关权限的规定提出方案，举行听证会，按照规定程序报批"⟩
theorem rule_e4c0864c3966_36 (e : Evidence) :
    review check_e4c0864c3966_36 e = .recorded ↔ e.scope check_e4c0864c3966_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e4c0864c3966_36 e = .yes ∧ e.office check_e4c0864c3966_36.handling = .yes ∧
      e.action check_e4c0864c3966_36.handling = .yes :=
  recorded_iff check_e4c0864c3966_36 e
example : tests check_e4c0864c3966_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
