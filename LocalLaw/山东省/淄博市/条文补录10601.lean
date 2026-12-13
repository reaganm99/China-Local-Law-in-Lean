import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十九条（节选）　区域或者行业职工方协商代表，由区域或者行业工会推荐，并经区域或者行业职工代表大会审议通过。
明列事项的承办核对
-/
def check_450c1c9ee4cc_49 : Rule :=
  ⟨"区域或者行业职工方协商代表", .matter, "区域或者行业工会推荐，并经区域或者行业职工代表大会审议通过"⟩
theorem rule_450c1c9ee4cc_49 (e : Evidence) :
    review check_450c1c9ee4cc_49 e = .recorded ↔ e.scope check_450c1c9ee4cc_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_450c1c9ee4cc_49 e = .yes ∧ e.office check_450c1c9ee4cc_49.handling = .yes ∧
      e.action check_450c1c9ee4cc_49.handling = .yes :=
  recorded_iff check_450c1c9ee4cc_49 e
example : tests check_450c1c9ee4cc_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第十条（节选）　以市、区县行政区域名称冠名的地方综合年鉴，由市、区县人民政府地方史志工作机构按照年度组织编纂，以出版年份为序号。
明列事项的承办核对
-/
def check_8b1025dee55c_10 : Rule :=
  ⟨"以市、区县行政区域名称冠名的地方综合年鉴", .matter, "市、区县人民政府地方史志工作机构按照年度组织编纂，以出版年份为序号"⟩
theorem rule_8b1025dee55c_10 (e : Evidence) :
    review check_8b1025dee55c_10 e = .recorded ↔ e.scope check_8b1025dee55c_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8b1025dee55c_10 e = .yes ∧ e.office check_8b1025dee55c_10.handling = .yes ∧
      e.action check_8b1025dee55c_10.handling = .yes :=
  recorded_iff check_8b1025dee55c_10 e
example : tests check_8b1025dee55c_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第十九条（节选）　风景名胜区内建设工程的规划许可，由城乡规划主管部门依据风景名胜区规划审批。
明列事项的承办核对
-/
def check_06f1855bafa6_19 : Rule :=
  ⟨"风景名胜区内建设工程的规划许可", .matter, "城乡规划主管部门依据风景名胜区规划审批"⟩
theorem rule_06f1855bafa6_19 (e : Evidence) :
    review check_06f1855bafa6_19 e = .recorded ↔ e.scope check_06f1855bafa6_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_06f1855bafa6_19 e = .yes ∧ e.office check_06f1855bafa6_19.handling = .yes ∧
      e.action check_06f1855bafa6_19.handling = .yes :=
  recorded_iff check_06f1855bafa6_19 e
example : tests check_06f1855bafa6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第二十三条（节选）　利用各类土地后备资源开发耕地、复垦旧村用地增加基本农田以及改造中、低产田的，由市、区（县）人民政府按规定给予资金补贴。
明示前提的承办核对
-/
def check_ec16154cc421_23 : Rule :=
  ⟨"利用各类土地后备资源开发耕地、复垦旧村用地增加基本农田以及改造中、低产田的", .ifCase, "市、区（县）人民政府按规定给予资金补贴"⟩
theorem rule_ec16154cc421_23 (e : Evidence) :
    review check_ec16154cc421_23 e = .recorded ↔ e.scope check_ec16154cc421_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ec16154cc421_23 e = .yes ∧ e.office check_ec16154cc421_23.handling = .yes ∧
      e.action check_ec16154cc421_23.handling = .yes :=
  recorded_iff check_ec16154cc421_23 e
example : tests check_ec16154cc421_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十六条（节选）　（四）集贸市场的清扫保洁，由管理单位负责。
明列事项的承办核对
-/
def check_a8d377d02356_16 : Rule :=
  ⟨"（四）集贸市场的清扫保洁", .matter, "管理单位负责"⟩
theorem rule_a8d377d02356_16 (e : Evidence) :
    review check_a8d377d02356_16 e = .recorded ↔ e.scope check_a8d377d02356_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a8d377d02356_16 e = .yes ∧ e.office check_a8d377d02356_16.handling = .yes ∧
      e.action check_a8d377d02356_16.handling = .yes :=
  recorded_iff check_a8d377d02356_16 e
example : tests check_a8d377d02356_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十条（节选）　本市行政区域内的地下文物保护区，由县级以上人民政府文物行政部门根据文物调查、普查的结果划定，并报本级人民政府核定公布。
明列事项的承办核对
-/
def check_da961abc1585_20 : Rule :=
  ⟨"本市行政区域内的地下文物保护区", .matter, "县级以上人民政府文物行政部门根据文物调查、普查的结果划定，并报本级人民政府核定公布"⟩
theorem rule_da961abc1585_20 (e : Evidence) :
    review check_da961abc1585_20 e = .recorded ↔ e.scope check_da961abc1585_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_da961abc1585_20 e = .yes ∧ e.office check_da961abc1585_20.handling = .yes ∧
      e.action check_da961abc1585_20.handling = .yes :=
  recorded_iff check_da961abc1585_20 e
example : tests check_da961abc1585_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第三十四条（节选）　区县规划期用水控制指标，由市水行政主管部门依据省水行政主管部门下达的规划期用水控制指标和市人民政府批准的水资源综合规划和调度配置方案确定，并报市人民政府批准。
明列事项的承办核对
-/
def check_dc53312064fc_34 : Rule :=
  ⟨"区县规划期用水控制指标", .matter, "市水行政主管部门依据省水行政主管部门下达的规划期用水控制指标和市人民政府批准的水资源综合规划和调度配置方案确定，并报市人民政府批准"⟩
theorem rule_dc53312064fc_34 (e : Evidence) :
    review check_dc53312064fc_34 e = .recorded ↔ e.scope check_dc53312064fc_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dc53312064fc_34 e = .yes ∧ e.office check_dc53312064fc_34.handling = .yes ∧
      e.action check_dc53312064fc_34.handling = .yes :=
  recorded_iff check_dc53312064fc_34 e
example : tests check_dc53312064fc_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
