import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第八条（节选）　对属于上述情形的，市人民代表大会秘书处（以下简称大会秘书处）或者市人民代表大会常务委员会代表工作委员会向代表说明情况后，可以退回代表或者作代表来信处理。
后续时点下的可选路径记录
-/
def check_51bcb0cf8e0a_8 : Rule :=
  ⟨"对属于上述情形的，市人民代表大会秘书处（以下简称大会秘书处）或者市人民代表大会常务委员会代表工作委员会向代表说明情况后", "", "退回代表或者作代表来信处理", .after, .option⟩
theorem rule_51bcb0cf8e0a_8 (e : Evidence) :
    review check_51bcb0cf8e0a_8 e = .selected ↔ e.scope = .yes ∧ e.facts check_51bcb0cf8e0a_8.condition = .yes ∧
      e.sameSubject check_51bcb0cf8e0a_8.subject = .yes ∧ stageFact check_51bcb0cf8e0a_8 e = .yes ∧
      e.occurrence check_51bcb0cf8e0a_8.action = .yes :=
  positive_iff check_51bcb0cf8e0a_8 e
example : tests check_51bcb0cf8e0a_8 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十四条（节选）　城市建设中发现有保护价值而尚未确定为优秀历史建筑的建筑，经市规划资源管理部门和市房屋管理部门初步确认后，可以参照本条例的有关规定采取先予保护的措施，再按照本条例第十一条规定的程序报批列为优秀历史建筑。
后续时点下的可选路径记录
-/
def check_2fb566997ab1_14 : Rule :=
  ⟨"城市建设中发现有保护价值而尚未确定为优秀历史建筑的建筑，经市规划资源管理部门和市房屋管理部门初步确认后", "", "参照本条例的有关规定采取先予保护的措施，再按照本条例第十一条规定的程序报批列为优秀历史建筑", .after, .option⟩
theorem rule_2fb566997ab1_14 (e : Evidence) :
    review check_2fb566997ab1_14 e = .selected ↔ e.scope = .yes ∧ e.facts check_2fb566997ab1_14.condition = .yes ∧
      e.sameSubject check_2fb566997ab1_14.subject = .yes ∧ stageFact check_2fb566997ab1_14 e = .yes ∧
      e.occurrence check_2fb566997ab1_14.action = .yes :=
  positive_iff check_2fb566997ab1_14 e
example : tests check_2fb566997ab1_14 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十八条（节选）　物业权利人按照本市规定自主或者引入其他主体，以拆除重建、改建、扩建以及土地用途调整的方式实施城市更新的，可以按照土地用途和利用情况，依法重新设定土地使用期限，并由实施主体依法办理存量补地价和相关不动产登记手续。
触发事实下的可选路径记录
-/
def check_0a5e96b40015_28 : Rule :=
  ⟨"物业权利人按照本市规定自主或者引入其他主体，以拆除重建、改建、扩建以及土地用途调整的方式实施城市更新的", "", "按照土地用途和利用情况，依法重新设定土地使用期限，并由实施主体依法办理存量补地价和相关不动产登记手续", .condition, .option⟩
theorem rule_0a5e96b40015_28 (e : Evidence) :
    review check_0a5e96b40015_28 e = .selected ↔ e.scope = .yes ∧ e.facts check_0a5e96b40015_28.condition = .yes ∧
      e.sameSubject check_0a5e96b40015_28.subject = .yes ∧ stageFact check_0a5e96b40015_28 e = .yes ∧
      e.occurrence check_0a5e96b40015_28.action = .yes :=
  positive_iff check_0a5e96b40015_28 e
example : tests check_0a5e96b40015_28 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十七条（节选）　归侨、侨眷获准出境定居，出境前依法参加本市补充养老保险（企业年金）的，可以按照国家和本市有关规定享受相应的社会保险待遇。
触发事实下的可选路径记录
-/
def check_ddbce27c6e02_27 : Rule :=
  ⟨"归侨、侨眷获准出境定居，出境前依法参加本市补充养老保险（企业年金）的", "", "按照国家和本市有关规定享受相应的社会保险待遇", .condition, .option⟩
theorem rule_ddbce27c6e02_27 (e : Evidence) :
    review check_ddbce27c6e02_27 e = .selected ↔ e.scope = .yes ∧ e.facts check_ddbce27c6e02_27.condition = .yes ∧
      e.sameSubject check_ddbce27c6e02_27.subject = .yes ∧ stageFact check_ddbce27c6e02_27 e = .yes ∧
      e.occurrence check_ddbce27c6e02_27.action = .yes :=
  positive_iff check_ddbce27c6e02_27 e
example : tests check_ddbce27c6e02_27 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第三十三条（节选）　户外广告设施设置期满或者因搬迁、退租等原因不再需要户外招牌的，设置者应当拆除。
触发事实下的义务记录
-/
def check_99d08ad3a950_33 : Rule :=
  ⟨"户外广告设施设置期满或者因搬迁、退租等原因不再需要户外招牌的", "设置者", "拆除", .condition, .duty⟩
theorem rule_99d08ad3a950_33 (e : Evidence) :
    review check_99d08ad3a950_33 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_99d08ad3a950_33.condition = .yes ∧
      e.sameSubject check_99d08ad3a950_33.subject = .yes ∧ stageFact check_99d08ad3a950_33 e = .yes ∧
      e.occurrence check_99d08ad3a950_33.action = .yes :=
  positive_iff check_99d08ad3a950_33 e
example : tests check_99d08ad3a950_33 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十四条（节选）　新建绿色建筑交付时，建设单位应当向建筑所有权人、使用权人或者物业服务人提供绿色建筑星级、性能指标、装配式建筑维护要求和全装修、可再生能源应用系统以及其他绿色建筑相关设施设备、材料的使用、维护、保修等资料。
办理场合下的义务记录
-/
def check_83b95ecc25f1_24 : Rule :=
  ⟨"新建绿色建筑交付时", "建设单位", "向建筑所有权人、使用权人或者物业服务人提供绿色建筑星级、性能指标、装配式建筑维护要求和全装修、可再生能源应用系统以及其他绿色建筑相关设施设备、材料的使用、维护、保修等资料", .during, .duty⟩
theorem rule_83b95ecc25f1_24 (e : Evidence) :
    review check_83b95ecc25f1_24 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_83b95ecc25f1_24.condition = .yes ∧
      e.sameSubject check_83b95ecc25f1_24.subject = .yes ∧ stageFact check_83b95ecc25f1_24 e = .yes ∧
      e.occurrence check_83b95ecc25f1_24.action = .yes :=
  positive_iff check_83b95ecc25f1_24 e
example : tests check_83b95ecc25f1_24 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
