import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十四条（节选）　询问问题涉及多个部门的，应当以承担主要职责的部门为主答复，其他有关部门补充答复。
触发事实下的义务记录
-/
def check_02df75c25954_14 : Rule :=
  ⟨"询问问题涉及多个部门的", "", "以承担主要职责的部门为主答复，其他有关部门补充答复", .condition, .duty⟩
theorem rule_02df75c25954_14 (e : Evidence) :
    review check_02df75c25954_14 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_02df75c25954_14.condition = .yes ∧
      e.sameSubject check_02df75c25954_14.subject = .yes ∧ stageFact check_02df75c25954_14 e = .yes ∧
      e.occurrence check_02df75c25954_14.action = .yes :=
  positive_iff check_02df75c25954_14 e
example : tests check_02df75c25954_14 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十九条（节选）　国有建设用地使用权出让、租赁，设区的市、县（市）人民政府以国有建设用地使用权作价出资或者入股，收回国有建设用地使用权，以划拨方式取得的国有建设用地使用权作价出资或者入股，集体经营性建设用地使用权依法入市，以及因调整土地使用条件、发生土地增值的，应当依法进行地价评估。
触发事实下的义务记录
-/
def check_9f8569187095_49 : Rule :=
  ⟨"国有建设用地使用权出让、租赁，设区的市、县（市）人民政府以国有建设用地使用权作价出资或者入股，收回国有建设用地使用权，以划拨方式取得的国有建设用地使用权作价出资或者入股，集体经营性建设用地使用权依法入市，以及因调整土地使用条件、发生土地增值的", "", "依法进行地价评估", .condition, .duty⟩
theorem rule_9f8569187095_49 (e : Evidence) :
    review check_9f8569187095_49 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9f8569187095_49.condition = .yes ∧
      e.sameSubject check_9f8569187095_49.subject = .yes ∧ stageFact check_9f8569187095_49 e = .yes ∧
      e.occurrence check_9f8569187095_49.action = .yes :=
  positive_iff check_9f8569187095_49 e
example : tests check_9f8569187095_49 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十条（节选）　科技人员从事技术交易活动取得显著社会效益和经济效益，经省技术市场主管部门核定并出具证明后，可以作为晋级和职称评定的主要依据之一。
后续时点下的可选路径记录
-/
def check_ddacd40fa304_20 : Rule :=
  ⟨"科技人员从事技术交易活动取得显著社会效益和经济效益，经省技术市场主管部门核定并出具证明后", "", "作为晋级和职称评定的主要依据之一", .after, .option⟩
theorem rule_ddacd40fa304_20 (e : Evidence) :
    review check_ddacd40fa304_20 e = .selected ↔ e.scope = .yes ∧ e.facts check_ddacd40fa304_20.condition = .yes ∧
      e.sameSubject check_ddacd40fa304_20.subject = .yes ∧ stageFact check_ddacd40fa304_20 e = .yes ∧
      e.occurrence check_ddacd40fa304_20.action = .yes :=
  positive_iff check_ddacd40fa304_20 e
example : tests check_ddacd40fa304_20 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第十五条（节选）　财政部门发现监督对象制定或者执行的规定与国家和省有关规定相抵触的，应当依法纠正或者建议有权机关纠正。
触发事实下的义务记录
-/
def check_76ddd516d4d6_15 : Rule :=
  ⟨"财政部门发现监督对象制定或者执行的规定与国家和省有关规定相抵触的", "", "依法纠正或者建议有权机关纠正", .condition, .duty⟩
theorem rule_76ddd516d4d6_15 (e : Evidence) :
    review check_76ddd516d4d6_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_76ddd516d4d6_15.condition = .yes ∧
      e.sameSubject check_76ddd516d4d6_15.subject = .yes ∧ stageFact check_76ddd516d4d6_15 e = .yes ∧
      e.occurrence check_76ddd516d4d6_15.action = .yes :=
  positive_iff check_76ddd516d4d6_15 e
example : tests check_76ddd516d4d6_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十三条（节选）　拆除铁路线路安全保护区内的建筑物、构筑物，清理铁路线路安全保护区的植物，或者对他人在铁路线路安全保护区内已依法取得的相关合法权利予以限制，给他人造成损失的，应当依法给予补偿或者采取必要的补救措施。
触发事实下的义务记录
-/
def check_312269b9ddcc_23 : Rule :=
  ⟨"拆除铁路线路安全保护区内的建筑物、构筑物，清理铁路线路安全保护区的植物，或者对他人在铁路线路安全保护区内已依法取得的相关合法权利予以限制，给他人造成损失的", "", "依法给予补偿或者采取必要的补救措施", .condition, .duty⟩
theorem rule_312269b9ddcc_23 (e : Evidence) :
    review check_312269b9ddcc_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_312269b9ddcc_23.condition = .yes ∧
      e.sameSubject check_312269b9ddcc_23.subject = .yes ∧ stageFact check_312269b9ddcc_23 e = .yes ∧
      e.occurrence check_312269b9ddcc_23.action = .yes :=
  positive_iff check_312269b9ddcc_23 e
example : tests check_312269b9ddcc_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十七条（节选）　用人单位不履行集体合同，侵犯劳动者合法权益的，应当依法承担法律责任。
触发事实下的义务记录
-/
def check_cd8f31594cfb_47 : Rule :=
  ⟨"用人单位不履行集体合同，侵犯劳动者合法权益的", "", "依法承担法律责任", .condition, .duty⟩
theorem rule_cd8f31594cfb_47 (e : Evidence) :
    review check_cd8f31594cfb_47 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_cd8f31594cfb_47.condition = .yes ∧
      e.sameSubject check_cd8f31594cfb_47.subject = .yes ∧ stageFact check_cd8f31594cfb_47 e = .yes ∧
      e.occurrence check_cd8f31594cfb_47.action = .yes :=
  positive_iff check_cd8f31594cfb_47 e
example : tests check_cd8f31594cfb_47 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
