import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第三条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，落实必要的人员、经费、场所、装备设施等工作保障。
并列两项任务
-/
def check_433b3eab09f7_3 : Rule := ⟨"市、县（区）人民政府", "加强对养犬管理工作的领导", "落实必要的人员、经费、场所、装备设施等工作保障", []⟩
theorem rule_433b3eab09f7_3 (x : Record) :
    review check_433b3eab09f7_3 x = .missing ↔ gap check_433b3eab09f7_3 x :=
  missing_iff check_433b3eab09f7_3 x
example : tests check_433b3eab09f7_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第七条（节选）　市、县（区）人民政府应当加强农村供水工作的宣传，提高居民安全用水、节约用水和有偿用水意识。
并列两项任务
-/
def check_30ee02ec2b22_7 : Rule := ⟨"市、县（区）人民政府", "加强农村供水工作的宣传", "提高居民安全用水、节约用水和有偿用水意识", []⟩
theorem rule_30ee02ec2b22_7 (x : Record) :
    review check_30ee02ec2b22_7 x = .missing ↔ gap check_30ee02ec2b22_7 x :=
  missing_iff check_30ee02ec2b22_7 x
example : tests check_30ee02ec2b22_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十六条（节选）　市、县（区）人民政府应当加强农村供水从业人员队伍建设，健全完善农村供水从业人员制度。
并列两项任务
-/
def check_30ee02ec2b22_16 : Rule := ⟨"市、县（区）人民政府", "加强农村供水从业人员队伍建设", "健全完善农村供水从业人员制度", []⟩
theorem rule_30ee02ec2b22_16 (x : Record) :
    review check_30ee02ec2b22_16 x = .missing ↔ gap check_30ee02ec2b22_16 x :=
  missing_iff check_30ee02ec2b22_16 x
example : tests check_30ee02ec2b22_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十一条（节选）　市、县（区）人民政府农业农村主管部门应当加强农业管理和农业生产技术指导，引导科学合理使用化肥农药，推广缓释肥料和绿色防控技术。
并列三项任务
-/
def check_dec71b6852e1_41 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "加强农业管理和农业生产技术指导", "引导科学合理使用化肥农药", ["推广缓释肥料和绿色防控技术"]⟩
theorem rule_dec71b6852e1_41 (x : Record) :
    review check_dec71b6852e1_41 x = .missing ↔ gap check_dec71b6852e1_41 x :=
  missing_iff check_dec71b6852e1_41 x
example : tests check_dec71b6852e1_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十条（节选）　本市各级人民政府、精神文明建设工作机构应当推进文明村镇建设，加强村镇环境整治和保护，完善村镇公共基础设施建设，保护村镇自然、历史、人文风貌；
并列四项任务
-/
def check_a28afd057b94_20 : Rule := ⟨"本市各级人民政府、精神文明建设工作机构", "推进文明村镇建设", "加强村镇环境整治和保护", ["完善村镇公共基础设施建设", "保护村镇自然、历史、人文风貌"]⟩
theorem rule_a28afd057b94_20 (x : Record) :
    review check_a28afd057b94_20 x = .missing ↔ gap check_a28afd057b94_20 x :=
  missing_iff check_a28afd057b94_20 x
example : tests check_a28afd057b94_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第五条（节选）　市、县（区）人民政府应当加强对停车场管理工作的领导，统筹制定政策，保障资金投入，协调解决停车场规划、建设与管理中的重大问题。
并列四项任务
-/
def check_81c89f070323_5 : Rule := ⟨"市、县（区）人民政府", "加强对停车场管理工作的领导", "统筹制定政策", ["保障资金投入", "协调解决停车场规划、建设与管理中的重大问题"]⟩
theorem rule_81c89f070323_5 (x : Record) :
    review check_81c89f070323_5 x = .missing ↔ gap check_81c89f070323_5 x :=
  missing_iff check_81c89f070323_5 x
example : tests check_81c89f070323_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十五条（节选）　市、县（区）人民政府应当组织对本辖区内各类入河排污口开展排查整治，明确责任主体，实施分类监督管理。
并列三项任务
-/
def check_119ab8d99c60_35 : Rule := ⟨"市、县（区）人民政府", "组织对本辖区内各类入河排污口开展排查整治", "明确责任主体", ["实施分类监督管理"]⟩
theorem rule_119ab8d99c60_35 (x : Record) :
    review check_119ab8d99c60_35 x = .missing ↔ gap check_119ab8d99c60_35 x :=
  missing_iff check_119ab8d99c60_35 x
example : tests check_119ab8d99c60_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十六条（节选）　市、县（区）人民政府应当建立汉江流域水质保护的风险防范体系，依法制定汉江流域水污染事故应急预案，落实责任主体，并做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作，加强对沿江河工业企业、矿山企业及尾矿库和工业聚集区环境风险的监督管理。
并列五项任务
-/
def check_119ab8d99c60_36 : Rule := ⟨"市、县（区）人民政府", "建立汉江流域水质保护的风险防范体系", "依法制定汉江流域水污染事故应急预案", ["落实责任主体", "并做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作", "加强对沿江河工业企业、矿山企业及尾矿库和工业聚集区环境风险的监督管理"]⟩
theorem rule_119ab8d99c60_36 (x : Record) :
    review check_119ab8d99c60_36 x = .missing ↔ gap check_119ab8d99c60_36 x :=
  missing_iff check_119ab8d99c60_36 x
example : tests check_119ab8d99c60_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十二条（节选）　市、县（区）人民政府应当加强对陕南民歌演出团体的支持、规范和引导，扶持其健康发展。
并列两项任务
-/
def check_9d6f774e93e3_12 : Rule := ⟨"市、县（区）人民政府", "加强对陕南民歌演出团体的支持、规范和引导", "扶持其健康发展", []⟩
theorem rule_9d6f774e93e3_12 (x : Record) :
    review check_9d6f774e93e3_12 x = .missing ↔ gap check_9d6f774e93e3_12 x :=
  missing_iff check_9d6f774e93e3_12 x
example : tests check_9d6f774e93e3_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
