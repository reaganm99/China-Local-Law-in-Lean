import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十八条（节选）　发挥工会在维护职工权益、促进劳动关系和谐稳定方面的积极作用。
指定主体实际经办的核对
-/
def check_fa197034e485_58 : Rule :=
  ⟨"发挥工会", "发挥工会", "在维护职工权益、促进劳动关系和谐稳定方面的积极作用", .routine⟩
theorem rule_fa197034e485_58 (e : Evidence) :
    completed check_fa197034e485_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa197034e485_58.scope = .yes ∧
    e.identity check_fa197034e485_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa197034e485_58.office check_fa197034e485_58.task = .yes ∧
    e.recorded check_fa197034e485_58.office check_fa197034e485_58.task = .yes ∧ routeCheck check_fa197034e485_58.route e = .yes :=
  completed_iff check_fa197034e485_58 e
example : tests check_fa197034e485_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十四条（节选）　流动人口、现居住地与户籍所在地不一致的本市居民，其人口与计划生育工作由户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主。
指定主体共同办理的核对
-/
def check_a0fc0b3c2f55_14 : Rule :=
  ⟨"流动人口、现居住地与户籍所在地不一致的本市居民，其人口与计划生育工作由", "户籍所在地和现居住地的人民政府", "共同负责管理，以现居住地为主", .coordination⟩
theorem rule_a0fc0b3c2f55_14 (e : Evidence) :
    completed check_a0fc0b3c2f55_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_a0fc0b3c2f55_14.scope = .yes ∧
    e.identity check_a0fc0b3c2f55_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a0fc0b3c2f55_14.office check_a0fc0b3c2f55_14.task = .yes ∧
    e.recorded check_a0fc0b3c2f55_14.office check_a0fc0b3c2f55_14.task = .yes ∧ routeCheck check_a0fc0b3c2f55_14.route e = .yes :=
  completed_iff check_a0fc0b3c2f55_14 e
example : tests check_a0fc0b3c2f55_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五条（节选）　市和区人才工作综合主管部门负责本行政区域内人才工作和人才队伍建设的牵头抓总，承担组织协调、宏观指导和督促检查等工作，组织实施重大人才政策和人才工程。
指定主体实际经办的核对
-/
def check_78f151ec4977_5 : Rule :=
  ⟨"市和区人才工作综合主管部门", "市和区人才工作综合主管部门", "负责本行政区域内人才工作和人才队伍建设的牵头抓总，承担组织协调、宏观指导和督促检查等工作，组织实施重大人才政策和人才工程", .routine⟩
theorem rule_78f151ec4977_5 (e : Evidence) :
    completed check_78f151ec4977_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_78f151ec4977_5.scope = .yes ∧
    e.identity check_78f151ec4977_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78f151ec4977_5.office check_78f151ec4977_5.task = .yes ∧
    e.recorded check_78f151ec4977_5.office check_78f151ec4977_5.task = .yes ∧ routeCheck check_78f151ec4977_5.route e = .yes :=
  completed_iff check_78f151ec4977_5 e
example : tests check_78f151ec4977_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十三条（节选）　大会秘书处在征询有关方面意见的基础上，经过研究论证和协调，提出议案处理的具体建议，向大会主席团提交议案处理意见的报告，由大会主席团决定代表议案是否列入本次会议议程。
指定主体作出决定的核对
-/
def check_8b7fb74b7800_13 : Rule :=
  ⟨"大会秘书处在征询有关方面意见的基础上，经过研究论证和协调，提出议案处理的具体建议，向大会主席团提交议案处理意见的报告，由", "大会主席团", "决定代表议案是否列入本次会议议程", .decision⟩
theorem rule_8b7fb74b7800_13 (e : Evidence) :
    completed check_8b7fb74b7800_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b7fb74b7800_13.scope = .yes ∧
    e.identity check_8b7fb74b7800_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b7fb74b7800_13.office check_8b7fb74b7800_13.task = .yes ∧
    e.recorded check_8b7fb74b7800_13.office check_8b7fb74b7800_13.task = .yes ∧ routeCheck check_8b7fb74b7800_13.route e = .yes :=
  completed_iff check_8b7fb74b7800_13 e
example : tests check_8b7fb74b7800_13 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四条（节选）　市和区人大常委会开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
指定主体实际经办的核对
-/
def check_0c36f6d1d318_4 : Rule :=
  ⟨"市和区人大常委会", "市和区人大常委会", "开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一", .routine⟩
theorem rule_0c36f6d1d318_4 (e : Evidence) :
    completed check_0c36f6d1d318_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c36f6d1d318_4.scope = .yes ∧
    e.identity check_0c36f6d1d318_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c36f6d1d318_4.office check_0c36f6d1d318_4.task = .yes ∧
    e.recorded check_0c36f6d1d318_4.office check_0c36f6d1d318_4.task = .yes ∧ routeCheck check_0c36f6d1d318_4.route e = .yes :=
  completed_iff check_0c36f6d1d318_4 e
example : tests check_0c36f6d1d318_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第三十二条（节选）　确因保护需要，无法按照标准和规范设置的，由所在区人民政府组织相关部门制定相应的防火安全保障方案。
指定主体实际经办的核对
-/
def check_dfe24e93943f_32 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的，由", "所在区人民政府", "组织相关部门制定相应的防火安全保障方案", .routine⟩
theorem rule_dfe24e93943f_32 (e : Evidence) :
    completed check_dfe24e93943f_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_dfe24e93943f_32.scope = .yes ∧
    e.identity check_dfe24e93943f_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dfe24e93943f_32.office check_dfe24e93943f_32.task = .yes ∧
    e.recorded check_dfe24e93943f_32.office check_dfe24e93943f_32.task = .yes ∧ routeCheck check_dfe24e93943f_32.route e = .yes :=
  completed_iff check_dfe24e93943f_32 e
example : tests check_dfe24e93943f_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处在区人民政府确定的职责范围内，负责乡道、村道的建设、养护。
指定主体实际经办的核对
-/
def check_14204e7dde11_46 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "在区人民政府确定的职责范围内，负责乡道、村道的建设、养护", .routine⟩
theorem rule_14204e7dde11_46 (e : Evidence) :
    completed check_14204e7dde11_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_14204e7dde11_46.scope = .yes ∧
    e.identity check_14204e7dde11_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14204e7dde11_46.office check_14204e7dde11_46.task = .yes ∧
    e.recorded check_14204e7dde11_46.office check_14204e7dde11_46.task = .yes ∧ routeCheck check_14204e7dde11_46.route e = .yes :=
  completed_iff check_14204e7dde11_46 e
example : tests check_14204e7dde11_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第四十六条（节选）　社会力量兴办养老机构，符合国家和本市有关规定的，由市和所在地区人民政府给予建设补贴，根据收住老年人的数量给予运营补贴，并根据收住失能半失能老年人的数量增加运营补贴。
指定主体实际经办的核对
-/
def check_c1f051990a50_46 : Rule :=
  ⟨"社会力量兴办养老机构，符合国家和本市有关规定的，由", "市和所在地区人民政府", "给予建设补贴，根据收住老年人的数量给予运营补贴，并根据收住失能半失能老年人的数量增加运营补贴", .routine⟩
theorem rule_c1f051990a50_46 (e : Evidence) :
    completed check_c1f051990a50_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1f051990a50_46.scope = .yes ∧
    e.identity check_c1f051990a50_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1f051990a50_46.office check_c1f051990a50_46.task = .yes ∧
    e.recorded check_c1f051990a50_46.office check_c1f051990a50_46.task = .yes ∧ routeCheck check_c1f051990a50_46.route e = .yes :=
  completed_iff check_c1f051990a50_46 e
example : tests check_c1f051990a50_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十条（节选）　市和有农业的区人民政府对农作物秸秆综合利用、农业机械深耕深松整地、机播机收等有助于改善农业生态环境、提升农业生产综合效益的农业机械作业给予补助。
指定主体实际经办的核对
-/
def check_140d55b85f46_30 : Rule :=
  ⟨"市和有农业的区人民政府", "市和有农业的区人民政府", "对农作物秸秆综合利用、农业机械深耕深松整地、机播机收等有助于改善农业生态环境、提升农业生产综合效益的农业机械作业给予补助", .routine⟩
theorem rule_140d55b85f46_30 (e : Evidence) :
    completed check_140d55b85f46_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_140d55b85f46_30.scope = .yes ∧
    e.identity check_140d55b85f46_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_140d55b85f46_30.office check_140d55b85f46_30.task = .yes ∧
    e.recorded check_140d55b85f46_30.office check_140d55b85f46_30.task = .yes ∧ routeCheck check_140d55b85f46_30.route e = .yes :=
  completed_iff check_140d55b85f46_30 e
example : tests check_140d55b85f46_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十五条（节选）　劳动保障行政部门对用人单位进行劳动保障年度检查，实行年检制度。
指定主体实际经办的核对
-/
def check_fdd56c4e47df_15 : Rule :=
  ⟨"劳动保障行政部门", "劳动保障行政部门", "对用人单位进行劳动保障年度检查，实行年检制度", .routine⟩
theorem rule_fdd56c4e47df_15 (e : Evidence) :
    completed check_fdd56c4e47df_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_fdd56c4e47df_15.scope = .yes ∧
    e.identity check_fdd56c4e47df_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fdd56c4e47df_15.office check_fdd56c4e47df_15.task = .yes ∧
    e.recorded check_fdd56c4e47df_15.office check_fdd56c4e47df_15.task = .yes ∧ routeCheck check_fdd56c4e47df_15.route e = .yes :=
  completed_iff check_fdd56c4e47df_15 e
example : tests check_fdd56c4e47df_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十条（节选）　选举委员会设立办公室，负责宣传、组织、选举事务、选民资格审查等具体工作。
指定主体实际经办的核对
-/
def check_6c08b68ed8d9_10 : Rule :=
  ⟨"选举委员会", "选举委员会", "设立办公室，负责宣传、组织、选举事务、选民资格审查等具体工作", .routine⟩
theorem rule_6c08b68ed8d9_10 (e : Evidence) :
    completed check_6c08b68ed8d9_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_6c08b68ed8d9_10.scope = .yes ∧
    e.identity check_6c08b68ed8d9_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6c08b68ed8d9_10.office check_6c08b68ed8d9_10.task = .yes ∧
    e.recorded check_6c08b68ed8d9_10.office check_6c08b68ed8d9_10.task = .yes ∧ routeCheck check_6c08b68ed8d9_10.route e = .yes :=
  completed_iff check_6c08b68ed8d9_10 e
example : tests check_6c08b68ed8d9_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十二条（节选）　主持选举的人员将选举结果连同选票报送选举委员会，由选举委员会根据选举法和本实施细则确定是否有效，并在本选区张榜公布选举结果。
指定主体实际经办的核对
-/
def check_6c08b68ed8d9_52 : Rule :=
  ⟨"主持选举的人员将选举结果连同选票报送选举委员会，由", "选举委员会", "根据选举法和本实施细则确定是否有效，并在本选区张榜公布选举结果", .routine⟩
theorem rule_6c08b68ed8d9_52 (e : Evidence) :
    completed check_6c08b68ed8d9_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_6c08b68ed8d9_52.scope = .yes ∧
    e.identity check_6c08b68ed8d9_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6c08b68ed8d9_52.office check_6c08b68ed8d9_52.task = .yes ∧
    e.recorded check_6c08b68ed8d9_52.office check_6c08b68ed8d9_52.task = .yes ∧ routeCheck check_6c08b68ed8d9_52.route e = .yes :=
  completed_iff check_6c08b68ed8d9_52 e
example : tests check_6c08b68ed8d9_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第十八条（节选）　司法鉴定人和司法鉴定机构依法独立开展司法鉴定活动。
指定主体实际经办的核对
-/
def check_ee98dc9bc782_18 : Rule :=
  ⟨"司法鉴定人和司法鉴定机构", "司法鉴定人和司法鉴定机构", "依法独立开展司法鉴定活动", .routine⟩
theorem rule_ee98dc9bc782_18 (e : Evidence) :
    completed check_ee98dc9bc782_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee98dc9bc782_18.scope = .yes ∧
    e.identity check_ee98dc9bc782_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee98dc9bc782_18.office check_ee98dc9bc782_18.task = .yes ∧
    e.recorded check_ee98dc9bc782_18.office check_ee98dc9bc782_18.task = .yes ∧ routeCheck check_ee98dc9bc782_18.route e = .yes :=
  completed_iff check_ee98dc9bc782_18 e
example : tests check_ee98dc9bc782_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第四十五条（节选）　从事本条例第三条规定以外的鉴定活动，由有关部门依法按照各自职责进行管理。
指定主体实际经办的核对
-/
def check_ee98dc9bc782_45 : Rule :=
  ⟨"从事本条例第三条规定以外的鉴定活动，由", "有关部门", "依法按照各自职责进行管理", .routine⟩
theorem rule_ee98dc9bc782_45 (e : Evidence) :
    completed check_ee98dc9bc782_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee98dc9bc782_45.scope = .yes ∧
    e.identity check_ee98dc9bc782_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee98dc9bc782_45.office check_ee98dc9bc782_45.task = .yes ∧
    e.recorded check_ee98dc9bc782_45.office check_ee98dc9bc782_45.task = .yes ∧ routeCheck check_ee98dc9bc782_45.route e = .yes :=
  completed_iff check_ee98dc9bc782_45 e
example : tests check_ee98dc9bc782_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十七条（节选）　设置地名标志的部门或者单位负责地名标志的维护和管理，保持地名标志的清晰、完整。
指定主体实际经办的核对
-/
def check_1deeda4d6617_27 : Rule :=
  ⟨"设置地名标志的部门或者单位", "设置地名标志的部门或者单位", "负责地名标志的维护和管理，保持地名标志的清晰、完整", .routine⟩
theorem rule_1deeda4d6617_27 (e : Evidence) :
    completed check_1deeda4d6617_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_1deeda4d6617_27.scope = .yes ∧
    e.identity check_1deeda4d6617_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1deeda4d6617_27.office check_1deeda4d6617_27.task = .yes ∧
    e.recorded check_1deeda4d6617_27.office check_1deeda4d6617_27.task = .yes ∧ routeCheck check_1deeda4d6617_27.route e = .yes :=
  completed_iff check_1deeda4d6617_27 e
example : tests check_1deeda4d6617_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会根据京津冀协同发展的需要，与北京市、河北省人民代表大会及其常务委员会协同制定地方性法规，服务保障京津冀区域协同发展、高质量发展。
指定主体实际经办的核对
-/
def check_2f5eb3d9452c_52 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "根据京津冀协同发展的需要，与北京市、河北省人民代表大会及其常务委员会协同制定地方性法规，服务保障京津冀区域协同发展、高质量发展", .routine⟩
theorem rule_2f5eb3d9452c_52 (e : Evidence) :
    completed check_2f5eb3d9452c_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f5eb3d9452c_52.scope = .yes ∧
    e.identity check_2f5eb3d9452c_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f5eb3d9452c_52.office check_2f5eb3d9452c_52.task = .yes ∧
    e.recorded check_2f5eb3d9452c_52.office check_2f5eb3d9452c_52.task = .yes ∧ routeCheck check_2f5eb3d9452c_52.route e = .yes :=
  completed_iff check_2f5eb3d9452c_52 e
example : tests check_2f5eb3d9452c_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四条（节选）　市和区人民政府领导本行政区域内学校安全工作。
指定主体实际经办的核对
-/
def check_3812ede41d41_4 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "领导本行政区域内学校安全工作", .routine⟩
theorem rule_3812ede41d41_4 (e : Evidence) :
    completed check_3812ede41d41_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_3812ede41d41_4.scope = .yes ∧
    e.identity check_3812ede41d41_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3812ede41d41_4.office check_3812ede41d41_4.task = .yes ∧
    e.recorded check_3812ede41d41_4.office check_3812ede41d41_4.task = .yes ∧ routeCheck check_3812ede41d41_4.route e = .yes :=
  completed_iff check_3812ede41d41_4 e
example : tests check_3812ede41d41_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第六条（节选）　市和区人民政府安全生产委员会负责研究部署、统筹协调、推动解决本行政区域内安全生产工作中的重大事项和重大问题，研究确定各成员单位的安全生产职责分工。
指定主体实际经办的核对
-/
def check_7628bfb9f148_6 : Rule :=
  ⟨"市和区人民政府安全生产委员会", "市和区人民政府安全生产委员会", "负责研究部署、统筹协调、推动解决本行政区域内安全生产工作中的重大事项和重大问题，研究确定各成员单位的安全生产职责分工", .routine⟩
theorem rule_7628bfb9f148_6 (e : Evidence) :
    completed check_7628bfb9f148_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7628bfb9f148_6.scope = .yes ∧
    e.identity check_7628bfb9f148_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7628bfb9f148_6.office check_7628bfb9f148_6.task = .yes ∧
    e.recorded check_7628bfb9f148_6.office check_7628bfb9f148_6.task = .yes ∧ routeCheck check_7628bfb9f148_6.route e = .yes :=
  completed_iff check_7628bfb9f148_6 e
example : tests check_7628bfb9f148_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二十三条（节选）　鼓励其他生产经营单位建立并实施安全生产班前会、班后会制度。
指定主体实际经办的核对
-/
def check_7628bfb9f148_23 : Rule :=
  ⟨"鼓励其他生产经营单位", "鼓励其他生产经营单位", "建立并实施安全生产班前会、班后会制度", .routine⟩
theorem rule_7628bfb9f148_23 (e : Evidence) :
    completed check_7628bfb9f148_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_7628bfb9f148_23.scope = .yes ∧
    e.identity check_7628bfb9f148_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7628bfb9f148_23.office check_7628bfb9f148_23.task = .yes ∧
    e.recorded check_7628bfb9f148_23.office check_7628bfb9f148_23.task = .yes ∧ routeCheck check_7628bfb9f148_23.route e = .yes :=
  completed_iff check_7628bfb9f148_23 e
example : tests check_7628bfb9f148_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十九条（节选）　市和区、县审计机关依法对义务教育经费收支管理情况进行审计监督。
指定主体实际经办的核对
-/
def check_a5d0d9d206bc_49 : Rule :=
  ⟨"市和区、县审计机关", "市和区、县审计机关", "依法对义务教育经费收支管理情况进行审计监督", .routine⟩
theorem rule_a5d0d9d206bc_49 (e : Evidence) :
    completed check_a5d0d9d206bc_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_a5d0d9d206bc_49.scope = .yes ∧
    e.identity check_a5d0d9d206bc_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a5d0d9d206bc_49.office check_a5d0d9d206bc_49.task = .yes ∧
    e.recorded check_a5d0d9d206bc_49.office check_a5d0d9d206bc_49.task = .yes ∧ routeCheck check_a5d0d9d206bc_49.route e = .yes :=
  completed_iff check_a5d0d9d206bc_49 e
example : tests check_a5d0d9d206bc_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第八条（节选）　居民委员会管理本居民委员会的财产。
指定主体实际经办的核对
-/
def check_20c636b1e497_8 : Rule :=
  ⟨"居民委员会", "居民委员会", "管理本居民委员会的财产", .routine⟩
theorem rule_20c636b1e497_8 (e : Evidence) :
    completed check_20c636b1e497_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_20c636b1e497_8.scope = .yes ∧
    e.identity check_20c636b1e497_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20c636b1e497_8.office check_20c636b1e497_8.task = .yes ∧
    e.recorded check_20c636b1e497_8.office check_20c636b1e497_8.task = .yes ∧ routeCheck check_20c636b1e497_8.route e = .yes :=
  completed_iff check_20c636b1e497_8 e
example : tests check_20c636b1e497_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第八条（节选）　工会各级组织按照民主集中制原则建立。
指定主体实际经办的核对
-/
def check_e3ecc4fc9aeb_8 : Rule :=
  ⟨"工会各级组织", "工会各级组织", "按照民主集中制原则建立", .routine⟩
theorem rule_e3ecc4fc9aeb_8 (e : Evidence) :
    completed check_e3ecc4fc9aeb_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_e3ecc4fc9aeb_8.scope = .yes ∧
    e.identity check_e3ecc4fc9aeb_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e3ecc4fc9aeb_8.office check_e3ecc4fc9aeb_8.task = .yes ∧
    e.recorded check_e3ecc4fc9aeb_8.office check_e3ecc4fc9aeb_8.task = .yes ∧ routeCheck check_e3ecc4fc9aeb_8.route e = .yes :=
  completed_iff check_e3ecc4fc9aeb_8 e
example : tests check_e3ecc4fc9aeb_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二条（节选）　村民委员会向村民会议、村民代表会议负责并报告工作。
指定主体实际经办的核对
-/
def check_0cb8576f97a7_2 : Rule :=
  ⟨"村民委员会", "村民委员会", "向村民会议、村民代表会议负责并报告工作", .routine⟩
theorem rule_0cb8576f97a7_2 (e : Evidence) :
    completed check_0cb8576f97a7_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cb8576f97a7_2.scope = .yes ∧
    e.identity check_0cb8576f97a7_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cb8576f97a7_2.office check_0cb8576f97a7_2.task = .yes ∧
    e.recorded check_0cb8576f97a7_2.office check_0cb8576f97a7_2.task = .yes ∧ routeCheck check_0cb8576f97a7_2.route e = .yes :=
  completed_iff check_0cb8576f97a7_2 e
example : tests check_0cb8576f97a7_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十八条（节选）　市和区、县林业行政主管部门依法对森林资源的保护、利用、更新进行管理和监督。
指定主体实际经办的核对
-/
def check_2e2c415bb730_18 : Rule :=
  ⟨"市和区、县林业行政主管部门", "市和区、县林业行政主管部门", "依法对森林资源的保护、利用、更新进行管理和监督", .routine⟩
theorem rule_2e2c415bb730_18 (e : Evidence) :
    completed check_2e2c415bb730_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e2c415bb730_18.scope = .yes ∧
    e.identity check_2e2c415bb730_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e2c415bb730_18.office check_2e2c415bb730_18.task = .yes ∧
    e.recorded check_2e2c415bb730_18.office check_2e2c415bb730_18.task = .yes ∧ routeCheck check_2e2c415bb730_18.route e = .yes :=
  completed_iff check_2e2c415bb730_18 e
example : tests check_2e2c415bb730_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十七条（节选）　市人民政府按照本条例规定制定促进就业的具体规定，并根据就业形势变化适时进行调整。
指定主体实际经办的核对
-/
def check_afe5a4bb5fd6_37 : Rule :=
  ⟨"市人民政府", "市人民政府", "按照本条例规定制定促进就业的具体规定，并根据就业形势变化适时进行调整", .routine⟩
theorem rule_afe5a4bb5fd6_37 (e : Evidence) :
    completed check_afe5a4bb5fd6_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_afe5a4bb5fd6_37.scope = .yes ∧
    e.identity check_afe5a4bb5fd6_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_afe5a4bb5fd6_37.office check_afe5a4bb5fd6_37.task = .yes ∧
    e.recorded check_afe5a4bb5fd6_37.office check_afe5a4bb5fd6_37.task = .yes ∧ routeCheck check_afe5a4bb5fd6_37.route e = .yes :=
  completed_iff check_afe5a4bb5fd6_37 e
example : tests check_afe5a4bb5fd6_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六十三条（节选）　平安建设工作组织协调部门建立人民群众安全感、满意度测评机制，通过委托第三方评估等方式，了解人民群众对平安建设的需求，接受社会监督和评价。
指定主体实际经办的核对
-/
def check_28bde0b0a6f8_63 : Rule :=
  ⟨"平安建设工作组织", "平安建设工作组织", "协调部门建立人民群众安全感、满意度测评机制，通过委托第三方评估等方式，了解人民群众对平安建设的需求，接受社会监督和评价", .routine⟩
theorem rule_28bde0b0a6f8_63 (e : Evidence) :
    completed check_28bde0b0a6f8_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_28bde0b0a6f8_63.scope = .yes ∧
    e.identity check_28bde0b0a6f8_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_28bde0b0a6f8_63.office check_28bde0b0a6f8_63.task = .yes ∧
    e.recorded check_28bde0b0a6f8_63.office check_28bde0b0a6f8_63.task = .yes ∧ routeCheck check_28bde0b0a6f8_63.route e = .yes :=
  completed_iff check_28bde0b0a6f8_63 e
example : tests check_28bde0b0a6f8_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第九条（节选）　市建设行政主管部门根据国家和本市节能目标评价责任考核等有关规定，制定本市建筑节能目标评价考核的具体办法。
指定主体实际经办的核对
-/
def check_733c1a1fa6bb_9 : Rule :=
  ⟨"市建设行政主管部门", "市建设行政主管部门", "根据国家和本市节能目标评价责任考核等有关规定，制定本市建筑节能目标评价考核的具体办法", .routine⟩
theorem rule_733c1a1fa6bb_9 (e : Evidence) :
    completed check_733c1a1fa6bb_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_733c1a1fa6bb_9.scope = .yes ∧
    e.identity check_733c1a1fa6bb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_733c1a1fa6bb_9.office check_733c1a1fa6bb_9.task = .yes ∧
    e.recorded check_733c1a1fa6bb_9.office check_733c1a1fa6bb_9.task = .yes ∧ routeCheck check_733c1a1fa6bb_9.route e = .yes :=
  completed_iff check_733c1a1fa6bb_9 e
example : tests check_733c1a1fa6bb_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十五条（节选）　施工单位对建设工程的保修期，自建设工程竣工验收合格之日起计算。
指定主体实际经办的核对
-/
def check_300eb0c46c61_25 : Rule :=
  ⟨"施工单位", "施工单位", "对建设工程的保修期，自建设工程竣工验收合格之日起计算", .routine⟩
theorem rule_300eb0c46c61_25 (e : Evidence) :
    completed check_300eb0c46c61_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_300eb0c46c61_25.scope = .yes ∧
    e.identity check_300eb0c46c61_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_300eb0c46c61_25.office check_300eb0c46c61_25.task = .yes ∧
    e.recorded check_300eb0c46c61_25.office check_300eb0c46c61_25.task = .yes ∧ routeCheck check_300eb0c46c61_25.route e = .yes :=
  completed_iff check_300eb0c46c61_25 e
example : tests check_300eb0c46c61_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第六条（节选）　有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好征兵有关工作。
指定主体实际经办的核对
-/
def check_944667664713_6 : Rule :=
  ⟨"有关部门", "有关部门", "在本级人民政府征兵办公室的统一组织下，按照职责分工做好征兵有关工作", .routine⟩
theorem rule_944667664713_6 (e : Evidence) :
    completed check_944667664713_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_944667664713_6.scope = .yes ∧
    e.identity check_944667664713_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_944667664713_6.office check_944667664713_6.task = .yes ∧
    e.recorded check_944667664713_6.office check_944667664713_6.task = .yes ∧ routeCheck check_944667664713_6.route e = .yes :=
  completed_iff check_944667664713_6 e
example : tests check_944667664713_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十三条（节选）　被批准服现役的应征公民，是机关、团体、企业事业组织工作人员的，由原单位发给离职当月的全部工资、奖金以及各种补贴。
指定主体实际经办的核对
-/
def check_944667664713_23 : Rule :=
  ⟨"被批准服现役的应征公民，是机关、团体、企业事业组织工作人员的，由", "原单位", "发给离职当月的全部工资、奖金以及各种补贴", .routine⟩
theorem rule_944667664713_23 (e : Evidence) :
    completed check_944667664713_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_944667664713_23.scope = .yes ∧
    e.identity check_944667664713_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_944667664713_23.office check_944667664713_23.task = .yes ∧
    e.recorded check_944667664713_23.office check_944667664713_23.task = .yes ∧ routeCheck check_944667664713_23.route e = .yes :=
  completed_iff check_944667664713_23 e
example : tests check_944667664713_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十六条（节选）　退回人员返回原征集地后，由原征集地人民政府按照有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_944667664713_26 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_944667664713_26 (e : Evidence) :
    completed check_944667664713_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_944667664713_26.scope = .yes ∧
    e.identity check_944667664713_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_944667664713_26.office check_944667664713_26.task = .yes ∧
    e.recorded check_944667664713_26.office check_944667664713_26.task = .yes ∧ routeCheck check_944667664713_26.route e = .yes :=
  completed_iff check_944667664713_26 e
example : tests check_944667664713_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第五条（节选）　市和区、县卫生行政管理部门对本行政区域内控制吸烟工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_50f9571e3ab5_5 : Rule :=
  ⟨"市和区、县卫生行政管理部门", "市和区、县卫生行政管理部门", "对本行政区域内控制吸烟工作实施统一监督管理", .routine⟩
theorem rule_50f9571e3ab5_5 (e : Evidence) :
    completed check_50f9571e3ab5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_50f9571e3ab5_5.scope = .yes ∧
    e.identity check_50f9571e3ab5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_50f9571e3ab5_5.office check_50f9571e3ab5_5.task = .yes ∧
    e.recorded check_50f9571e3ab5_5.office check_50f9571e3ab5_5.task = .yes ∧ routeCheck check_50f9571e3ab5_5.route e = .yes :=
  completed_iff check_50f9571e3ab5_5 e
example : tests check_50f9571e3ab5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第十九条（节选）　管理机关事务工作的机构负责机关及其提供公共服务的室内区域控制吸烟工作的日常监督管理。
指定主体实际经办的核对
-/
def check_50f9571e3ab5_19 : Rule :=
  ⟨"管理机关事务工作的机构", "管理机关事务工作的机构", "负责机关及其提供公共服务的室内区域控制吸烟工作的日常监督管理", .routine⟩
theorem rule_50f9571e3ab5_19 (e : Evidence) :
    completed check_50f9571e3ab5_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_50f9571e3ab5_19.scope = .yes ∧
    e.identity check_50f9571e3ab5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_50f9571e3ab5_19.office check_50f9571e3ab5_19.task = .yes ∧
    e.recorded check_50f9571e3ab5_19.office check_50f9571e3ab5_19.task = .yes ∧ routeCheck check_50f9571e3ab5_19.route e = .yes :=
  completed_iff check_50f9571e3ab5_19 e
example : tests check_50f9571e3ab5_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三十三条（节选）　本市充分发挥专业标准化技术委员会在开展标准体系建设以及标准的研究、制定、实施和评价等工作中的技术支撑作用，加强与全国专业标准化技术委员会和相关国际标准化技术委员会对接，积极推动全国或者国际标准化技术委员会、分技术委员会、工作组等技术机构落户天津。
指定主体实际经办的核对
-/
def check_59b6e4cc1dc8_33 : Rule :=
  ⟨"本市充分发挥专业标准化技术委员会", "本市充分发挥专业标准化技术委员会", "在开展标准体系建设以及标准的研究、制定、实施和评价等工作中的技术支撑作用，加强与全国专业标准化技术委员会和相关国际标准化技术委员会对接，积极推动全国或者国际标准化技术委员会、分技术委员会、工作组等技术机构落户天津", .routine⟩
theorem rule_59b6e4cc1dc8_33 (e : Evidence) :
    completed check_59b6e4cc1dc8_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_59b6e4cc1dc8_33.scope = .yes ∧
    e.identity check_59b6e4cc1dc8_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_59b6e4cc1dc8_33.office check_59b6e4cc1dc8_33.task = .yes ∧
    e.recorded check_59b6e4cc1dc8_33.office check_59b6e4cc1dc8_33.task = .yes ∧ routeCheck check_59b6e4cc1dc8_33.route e = .yes :=
  completed_iff check_59b6e4cc1dc8_33 e
example : tests check_59b6e4cc1dc8_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十三条（节选）　市和区、县人民政府及其有关部门会同残疾人联合会制定和实施残疾预防行动计划，宣传、普及残疾预防知识，建立健全以社区和村为基础、以病因预防和防止损伤为重点的残疾预防体系，减轻残疾程度，减少残疾发生。
指定主体共同办理的核对
-/
def check_f1feda06fcc4_13 : Rule :=
  ⟨"市和区、县人民政府及其有关部门", "市和区、县人民政府及其有关部门", "会同残疾人联合会制定和实施残疾预防行动计划，宣传、普及残疾预防知识，建立健全以社区和村为基础、以病因预防和防止损伤为重点的残疾预防体系，减轻残疾程度，减少残疾发生", .coordination⟩
theorem rule_f1feda06fcc4_13 (e : Evidence) :
    completed check_f1feda06fcc4_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_f1feda06fcc4_13.scope = .yes ∧
    e.identity check_f1feda06fcc4_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f1feda06fcc4_13.office check_f1feda06fcc4_13.task = .yes ∧
    e.recorded check_f1feda06fcc4_13.office check_f1feda06fcc4_13.task = .yes ∧ routeCheck check_f1feda06fcc4_13.route e = .yes :=
  completed_iff check_f1feda06fcc4_13 e
example : tests check_f1feda06fcc4_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三条（节选）　爱国卫生工作实行政府组织、部门协调、属地管理、单位负责、全民参与、社会监督、科学治理、分类指导的原则。
指定主体实际经办的核对
-/
def check_cdf1fbc5e57d_3 : Rule :=
  ⟨"爱国卫生工作实行政府组织、部门", "爱国卫生工作实行政府组织、部门", "协调、属地管理、单位负责、全民参与、社会监督、科学治理、分类指导的原则", .routine⟩
theorem rule_cdf1fbc5e57d_3 (e : Evidence) :
    completed check_cdf1fbc5e57d_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_cdf1fbc5e57d_3.scope = .yes ∧
    e.identity check_cdf1fbc5e57d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cdf1fbc5e57d_3.office check_cdf1fbc5e57d_3.task = .yes ∧
    e.recorded check_cdf1fbc5e57d_3.office check_cdf1fbc5e57d_3.task = .yes ∧ routeCheck check_cdf1fbc5e57d_3.route e = .yes :=
  completed_iff check_cdf1fbc5e57d_3 e
example : tests check_cdf1fbc5e57d_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第十四条（节选）　重要信息基础设施的认定规则、具体范围和安全保护办法，由市网信部门会同有关行业和领域的主管部门、监督管理部门制定。
指定主体共同办理的核对
-/
def check_b60a6dd5fd31_14 : Rule :=
  ⟨"重要信息基础设施的认定规则、具体范围和安全保护办法，由", "市网信部门", "会同有关行业和领域的主管部门、监督管理部门制定", .coordination⟩
theorem rule_b60a6dd5fd31_14 (e : Evidence) :
    completed check_b60a6dd5fd31_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_b60a6dd5fd31_14.scope = .yes ∧
    e.identity check_b60a6dd5fd31_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b60a6dd5fd31_14.office check_b60a6dd5fd31_14.task = .yes ∧
    e.recorded check_b60a6dd5fd31_14.office check_b60a6dd5fd31_14.task = .yes ∧ routeCheck check_b60a6dd5fd31_14.route e = .yes :=
  completed_iff check_b60a6dd5fd31_14 e
example : tests check_b60a6dd5fd31_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十二条（节选）　市和区人民政府在有条件的区域组织建设蓄水设施，按照全市统筹安排适时拦蓄雨（雪）、洪、沥水等，增加有效水源。
指定主体实际经办的核对
-/
def check_4d01c3ceb63c_42 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "在有条件的区域组织建设蓄水设施，按照全市统筹安排适时拦蓄雨（雪）、洪、沥水等，增加有效水源", .routine⟩
theorem rule_4d01c3ceb63c_42 (e : Evidence) :
    completed check_4d01c3ceb63c_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d01c3ceb63c_42.scope = .yes ∧
    e.identity check_4d01c3ceb63c_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d01c3ceb63c_42.office check_4d01c3ceb63c_42.task = .yes ∧
    e.recorded check_4d01c3ceb63c_42.office check_4d01c3ceb63c_42.task = .yes ∧ routeCheck check_4d01c3ceb63c_42.route e = .yes :=
  completed_iff check_4d01c3ceb63c_42 e
example : tests check_4d01c3ceb63c_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十四条（节选）　市和区、县统计部门会同同级有关部门按照能源统计制度和能源统计指标体系，开展相关能耗调查与统计工作，定期发布市和区、县及主要耗能行业的能源消费和节能情况等信息。
指定主体共同办理的核对
-/
def check_bd5974a5473a_14 : Rule :=
  ⟨"市和区、县统计部门", "市和区、县统计部门", "会同同级有关部门按照能源统计制度和能源统计指标体系，开展相关能耗调查与统计工作，定期发布市和区、县及主要耗能行业的能源消费和节能情况等信息", .coordination⟩
theorem rule_bd5974a5473a_14 (e : Evidence) :
    completed check_bd5974a5473a_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_bd5974a5473a_14.scope = .yes ∧
    e.identity check_bd5974a5473a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bd5974a5473a_14.office check_bd5974a5473a_14.task = .yes ∧
    e.recorded check_bd5974a5473a_14.office check_bd5974a5473a_14.task = .yes ∧ routeCheck check_bd5974a5473a_14.route e = .yes :=
  completed_iff check_bd5974a5473a_14 e
example : tests check_bd5974a5473a_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第三十七条（节选）　本市推动非物质文化遗产代表性项目保护单位、传承人群和行业组织开展国际交流合作，加强与“一带一路”沿线国家和地区非物质文化遗产保护的研究、交流与合作，创新合作模式，联合打造特色文化交流品牌。
指定主体实际经办的核对
-/
def check_15cc1f10c5cf_37 : Rule :=
  ⟨"本市推动非物质文化遗产代表性项目保护单位、传承人群和行业组织", "本市推动非物质文化遗产代表性项目保护单位、传承人群和行业组织", "开展国际交流合作，加强与“一带一路”沿线国家和地区非物质文化遗产保护的研究、交流与合作，创新合作模式，联合打造特色文化交流品牌", .routine⟩
theorem rule_15cc1f10c5cf_37 (e : Evidence) :
    completed check_15cc1f10c5cf_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_15cc1f10c5cf_37.scope = .yes ∧
    e.identity check_15cc1f10c5cf_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_15cc1f10c5cf_37.office check_15cc1f10c5cf_37.task = .yes ∧
    e.recorded check_15cc1f10c5cf_37.office check_15cc1f10c5cf_37.task = .yes ∧ routeCheck check_15cc1f10c5cf_37.route e = .yes :=
  completed_iff check_15cc1f10c5cf_37 e
example : tests check_15cc1f10c5cf_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第四条（节选）　市、区人大常委会监督本级总预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算，撤销本级人民政府和下一级人民代表大会及其常务委员会关于预算、决算的不适当的决定、命令和决议。
指定主体实际经办的核对
-/
def check_83d7a4b95db2_4 : Rule :=
  ⟨"市、区人大常委会", "市、区人大常委会", "监督本级总预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算，撤销本级人民政府和下一级人民代表大会及其常务委员会关于预算、决算的不适当的决定、命令和决议", .routine⟩
theorem rule_83d7a4b95db2_4 (e : Evidence) :
    completed check_83d7a4b95db2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_83d7a4b95db2_4.scope = .yes ∧
    e.identity check_83d7a4b95db2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_83d7a4b95db2_4.office check_83d7a4b95db2_4.task = .yes ∧
    e.recorded check_83d7a4b95db2_4.office check_83d7a4b95db2_4.task = .yes ∧ routeCheck check_83d7a4b95db2_4.route e = .yes :=
  completed_iff check_83d7a4b95db2_4 e
example : tests check_83d7a4b95db2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第七条（节选）　市、区人大常委会财经预算工作机构协助本级人大财经委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作。
指定主体实际经办的核对
-/
def check_83d7a4b95db2_7 : Rule :=
  ⟨"市、区人大常委会财经预算工作机构协助本级人大财经委员会", "市、区人大常委会财经预算工作机构协助本级人大财经委员会", "承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作", .routine⟩
theorem rule_83d7a4b95db2_7 (e : Evidence) :
    completed check_83d7a4b95db2_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_83d7a4b95db2_7.scope = .yes ∧
    e.identity check_83d7a4b95db2_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_83d7a4b95db2_7.office check_83d7a4b95db2_7.task = .yes ∧
    e.recorded check_83d7a4b95db2_7.office check_83d7a4b95db2_7.task = .yes ∧ routeCheck check_83d7a4b95db2_7.route e = .yes :=
  completed_iff check_83d7a4b95db2_7 e
example : tests check_83d7a4b95db2_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十三条（节选）　市、区人大财经委员会对决算草案进行初步审查，并向本级人大常委会提出审查结果报告。
指定主体实际经办的核对
-/
def check_83d7a4b95db2_33 : Rule :=
  ⟨"市、区人大财经委员会", "市、区人大财经委员会", "对决算草案进行初步审查，并向本级人大常委会提出审查结果报告", .routine⟩
theorem rule_83d7a4b95db2_33 (e : Evidence) :
    completed check_83d7a4b95db2_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_83d7a4b95db2_33.scope = .yes ∧
    e.identity check_83d7a4b95db2_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_83d7a4b95db2_33.office check_83d7a4b95db2_33.task = .yes ∧
    e.recorded check_83d7a4b95db2_33.office check_83d7a4b95db2_33.task = .yes ∧ routeCheck check_83d7a4b95db2_33.route e = .yes :=
  completed_iff check_83d7a4b95db2_33 e
example : tests check_83d7a4b95db2_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十四条（节选）　园区财政纳入本市财政管理体制。
指定主体实际经办的核对
-/
def check_680d457bf860_14 : Rule :=
  ⟨"园区财政纳入本市财政", "园区财政纳入本市财政", "管理体制", .routine⟩
theorem rule_680d457bf860_14 (e : Evidence) :
    completed check_680d457bf860_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_680d457bf860_14.scope = .yes ∧
    e.identity check_680d457bf860_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_680d457bf860_14.office check_680d457bf860_14.task = .yes ∧
    e.recorded check_680d457bf860_14.office check_680d457bf860_14.task = .yes ∧ routeCheck check_680d457bf860_14.route e = .yes :=
  completed_iff check_680d457bf860_14 e
example : tests check_680d457bf860_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
