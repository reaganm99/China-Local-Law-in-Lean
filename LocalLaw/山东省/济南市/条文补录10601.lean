import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十七条（节选）　历史建筑原址保护、迁移、拆除所需费用，由建设单位列入建设工程预算。
明列事项的承办核对
-/
def check_bf198918c95b_37 : Rule :=
  ⟨"历史建筑原址保护、迁移、拆除所需费用", .matter, "建设单位列入建设工程预算"⟩
theorem rule_bf198918c95b_37 (e : Evidence) :
    review check_bf198918c95b_37 e = .recorded ↔ e.scope check_bf198918c95b_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bf198918c95b_37 e = .yes ∧ e.office check_bf198918c95b_37.handling = .yes ∧
      e.action check_bf198918c95b_37.handling = .yes :=
  recorded_iff check_bf198918c95b_37 e
example : tests check_bf198918c95b_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十六条（节选）　经命名、更名和注销的地名，由市、县（市、区）民政部门及时向社会公布，并通知有关部门。
明列事项的承办核对
-/
def check_d29f06259dff_16 : Rule :=
  ⟨"经命名、更名和注销的地名", .matter, "市、县（市、区）民政部门及时向社会公布，并通知有关部门"⟩
theorem rule_d29f06259dff_16 (e : Evidence) :
    review check_d29f06259dff_16 e = .recorded ↔ e.scope check_d29f06259dff_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d29f06259dff_16 e = .yes ∧ e.office check_d29f06259dff_16.handling = .yes ∧
      e.action check_d29f06259dff_16.handling = .yes :=
  recorded_iff check_d29f06259dff_16 e
example : tests check_d29f06259dff_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十五条（节选）　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿。
明列事项的承办核对
-/
def check_c6e29f0666d5_25 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议", .matter, "法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿"⟩
theorem rule_c6e29f0666d5_25 (e : Evidence) :
    review check_c6e29f0666d5_25 e = .recorded ↔ e.scope check_c6e29f0666d5_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c6e29f0666d5_25 e = .yes ∧ e.office check_c6e29f0666d5_25.handling = .yes ∧
      e.action check_c6e29f0666d5_25.handling = .yes :=
  recorded_iff check_c6e29f0666d5_25 e
example : tests check_c6e29f0666d5_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十七条（节选）　执行和维护本办法成绩显著的单位和个人，由市、区人民政府或者教育行政部门给予表彰。
明列事项的承办核对
-/
def check_321077a1d650_17 : Rule :=
  ⟨"执行和维护本办法成绩显著的单位和个人", .matter, "市、区人民政府或者教育行政部门给予表彰"⟩
theorem rule_321077a1d650_17 (e : Evidence) :
    review check_321077a1d650_17 e = .recorded ↔ e.scope check_321077a1d650_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_321077a1d650_17 e = .yes ∧ e.office check_321077a1d650_17.handling = .yes ∧
      e.action check_321077a1d650_17.handling = .yes :=
  recorded_iff check_321077a1d650_17 e
example : tests check_321077a1d650_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十七条（节选）　山体修复治理工程验收合格后，由所在地县、区人民政府指定的单位、山体权属单位或者修复治理责任人负责管理和维护。
所列节点之后的承办核对
-/
def check_f1add642c296_27 : Rule :=
  ⟨"山体修复治理工程验收合格后", .later, "所在地县、区人民政府指定的单位、山体权属单位或者修复治理责任人负责管理和维护"⟩
theorem rule_f1add642c296_27 (e : Evidence) :
    review check_f1add642c296_27 e = .recorded ↔ e.scope check_f1add642c296_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f1add642c296_27 e = .yes ∧ e.office check_f1add642c296_27.handling = .yes ∧
      e.action check_f1add642c296_27.handling = .yes :=
  recorded_iff check_f1add642c296_27 e
example : tests check_f1add642c296_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十二条（节选）　对不可移动文物进行原址保护、迁移、拆除所需费用和因进行基本建设、生产建设需要的考古调查、勘探、发掘所需费用，由建设单位列入建设工程预算。
明列事项的承办核对
-/
def check_6c4074b13540_22 : Rule :=
  ⟨"对不可移动文物进行原址保护、迁移、拆除所需费用和因进行基本建设、生产建设需要的考古调查、勘探、发掘所需费用", .matter, "建设单位列入建设工程预算"⟩
theorem rule_6c4074b13540_22 (e : Evidence) :
    review check_6c4074b13540_22 e = .recorded ↔ e.scope check_6c4074b13540_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6c4074b13540_22 e = .yes ∧ e.office check_6c4074b13540_22.handling = .yes ∧
      e.action check_6c4074b13540_22.handling = .yes :=
  recorded_iff check_6c4074b13540_22 e
example : tests check_6c4074b13540_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十七条（节选）　共有人未委托的，由共有人或者实际管理人履行管理义务，承担相应责任。
明示前提的承办核对
-/
def check_42993a6cb260_17 : Rule :=
  ⟨"共有人未委托的", .ifCase, "共有人或者实际管理人履行管理义务，承担相应责任"⟩
theorem rule_42993a6cb260_17 (e : Evidence) :
    review check_42993a6cb260_17 e = .recorded ↔ e.scope check_42993a6cb260_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_42993a6cb260_17 e = .yes ∧ e.office check_42993a6cb260_17.handling = .yes ∧
      e.action check_42993a6cb260_17.handling = .yes :=
  recorded_iff check_42993a6cb260_17 e
example : tests check_42993a6cb260_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十九条（节选）　本条例实施前已建成和使用的住宅小区供电经营设施、设备未达到电力供应企业直接对最终用户实行分户控制计量供电条件的，由市、县（市、区）人民政府按照国家《物业管理条例》和《山东省物业管理条例》等相关规定制定具体实施办法予以解决。
明示前提的承办核对
-/
def check_65a54c721f6f_19 : Rule :=
  ⟨"本条例实施前已建成和使用的住宅小区供电经营设施、设备未达到电力供应企业直接对最终用户实行分户控制计量供电条件的", .ifCase, "市、县（市、区）人民政府按照国家《物业管理条例》和《山东省物业管理条例》等相关规定制定具体实施办法予以解决"⟩
theorem rule_65a54c721f6f_19 (e : Evidence) :
    review check_65a54c721f6f_19 e = .recorded ↔ e.scope check_65a54c721f6f_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_65a54c721f6f_19 e = .yes ∧ e.office check_65a54c721f6f_19.handling = .yes ∧
      e.action check_65a54c721f6f_19.handling = .yes :=
  recorded_iff check_65a54c721f6f_19 e
example : tests check_65a54c721f6f_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十四条（节选）　对在新技术、新产品开发和科学技术成果申报中，采用欺骗手段取得优惠待遇或奖励的，由给予优惠政策待遇或奖励的部门取消其已取得的优惠待遇或奖励，并按有关法律、法规给予处理。
明示前提的承办核对
-/
def check_a73b39daba73_34 : Rule :=
  ⟨"对在新技术、新产品开发和科学技术成果申报中，采用欺骗手段取得优惠待遇或奖励的", .ifCase, "给予优惠政策待遇或奖励的部门取消其已取得的优惠待遇或奖励，并按有关法律、法规给予处理"⟩
theorem rule_a73b39daba73_34 (e : Evidence) :
    review check_a73b39daba73_34 e = .recorded ↔ e.scope check_a73b39daba73_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a73b39daba73_34 e = .yes ∧ e.office check_a73b39daba73_34.handling = .yes ∧
      e.action check_a73b39daba73_34.handling = .yes :=
  recorded_iff check_a73b39daba73_34 e
example : tests check_a73b39daba73_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二十三条（节选）　创新创优项目考核，由绩效责任单位自愿申报，绩效管理工作机构进行审核评估。
明列事项的承办核对
-/
def check_183554a0a20c_23 : Rule :=
  ⟨"创新创优项目考核", .matter, "绩效责任单位自愿申报，绩效管理工作机构进行审核评估"⟩
theorem rule_183554a0a20c_23 (e : Evidence) :
    review check_183554a0a20c_23 e = .recorded ↔ e.scope check_183554a0a20c_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_183554a0a20c_23 e = .yes ∧ e.office check_183554a0a20c_23.handling = .yes ∧
      e.action check_183554a0a20c_23.handling = .yes :=
  recorded_iff check_183554a0a20c_23 e
example : tests check_183554a0a20c_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三十条（节选）　农村居民采伐自留山和个人承包集体林地上的林木，由区县绿化主管部门或者其委托的镇人民政府核发采伐许可证。
明列事项的承办核对
-/
def check_d875caf8823f_30 : Rule :=
  ⟨"农村居民采伐自留山和个人承包集体林地上的林木", .matter, "区县绿化主管部门或者其委托的镇人民政府核发采伐许可证"⟩
theorem rule_d875caf8823f_30 (e : Evidence) :
    review check_d875caf8823f_30 e = .recorded ↔ e.scope check_d875caf8823f_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d875caf8823f_30 e = .yes ∧ e.office check_d875caf8823f_30.handling = .yes ∧
      e.action check_d875caf8823f_30.handling = .yes :=
  recorded_iff check_d875caf8823f_30 e
example : tests check_d875caf8823f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第十六条（节选）　实施告知承诺办理的行政审批事项，按照相关规定，需要通过在线核查、函告、数据共享等方式对承诺内容进行核查的，由行政审批服务部门实施。
明示前提的承办核对
-/
def check_a9954c042f91_16 : Rule :=
  ⟨"实施告知承诺办理的行政审批事项，按照相关规定，需要通过在线核查、函告、数据共享等方式对承诺内容进行核查的", .ifCase, "行政审批服务部门实施"⟩
theorem rule_a9954c042f91_16 (e : Evidence) :
    review check_a9954c042f91_16 e = .recorded ↔ e.scope check_a9954c042f91_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9954c042f91_16 e = .yes ∧ e.office check_a9954c042f91_16.handling = .yes ∧
      e.action check_a9954c042f91_16.handling = .yes :=
  recorded_iff check_a9954c042f91_16 e
example : tests check_a9954c042f91_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
