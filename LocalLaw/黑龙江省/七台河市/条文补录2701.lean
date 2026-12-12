import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十一条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构和市人民政府法制工作机构应当根据需要，对立法建议项目进行调研、评估和论证，
遵照依据核对
-/
def check_d623301e6458_21 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会工作机构和市人民政府法制工作机构", .source, "根据", "需要", "对立法建议项目进行调研、评估和论证"⟩
theorem rule_d623301e6458_21 (e : Evidence) :
    review check_d623301e6458_21 e = .met ↔ fulfilled check_d623301e6458_21 e :=
  met_iff check_d623301e6458_21 e
example : tests check_d623301e6458_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九十条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_d623301e6458_90 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_d623301e6458_90 (e : Evidence) :
    review check_d623301e6458_90 e = .met ↔ fulfilled check_d623301e6458_90 e :=
  met_iff check_d623301e6458_90 e
example : tests check_d623301e6458_90 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十一条（节选）　倭肯河流域内排放工业废水的企业应当采取有效措施，收集和处理产生的污水，
明示途径核对
-/
def check_4f04aee2ba23_21 : Rule := ⟨"倭肯河流域内排放工业废水的企业", .means, "采取", "有效措施", "收集和处理产生的污水"⟩
theorem rule_4f04aee2ba23_21 (e : Evidence) :
    review check_4f04aee2ba23_21 e = .met ↔ fulfilled check_4f04aee2ba23_21 e :=
  met_iff check_4f04aee2ba23_21 e
example : tests check_4f04aee2ba23_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第四条（节选）　产生、收集、贮存、运输、利用、处置煤矸石的单位和个人，应当采取措施，减少煤矸石的产生量和贮存量，
明示途径核对
-/
def check_2a112754cd8e_4 : Rule := ⟨"产生、收集、贮存、运输、利用、处置煤矸石的单位和个人，", .means, "采取", "措施", "减少煤矸石的产生量和贮存量"⟩
theorem rule_2a112754cd8e_4 (e : Evidence) :
    review check_2a112754cd8e_4 e = .met ↔ fulfilled check_2a112754cd8e_4 e :=
  met_iff check_2a112754cd8e_4 e
example : tests check_2a112754cd8e_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二十条（节选）　市、县（区）人民政府发展改革、工业和信息化等主管部门应当根据本地区实际情况制定相应的煤矸石综合利用引导、扶持政策和措施。
遵照依据核对
-/
def check_2a112754cd8e_20 : Rule := ⟨"市、县（区）人民政府发展改革、工业和信息化等主管部门", .source, "根据", "本地区实际情况", "制定相应的煤矸石综合利用引导、扶持政策和措施"⟩
theorem rule_2a112754cd8e_20 (e : Evidence) :
    review check_2a112754cd8e_20 e = .met ↔ fulfilled check_2a112754cd8e_20 e :=
  met_iff check_2a112754cd8e_20 e
example : tests check_2a112754cd8e_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第五条（节选）　住房和城乡建设、自然资源和规划、交通运输、生态环境、文化广电旅游、卫生健康、林业和草原等部门应当按照职责分工，做好美丽乡村建设相关工作。
遵照依据核对
-/
def check_e0e6eb9a73f8_5 : Rule := ⟨"住房和城乡建设、自然资源和规划、交通运输、生态环境、文化广电旅游、卫生健康、林业和草原等部门", .source, "按照", "职责分工", "做好美丽乡村建设相关工作"⟩
theorem rule_e0e6eb9a73f8_5 (e : Evidence) :
    review check_e0e6eb9a73f8_5 e = .met ↔ fulfilled check_e0e6eb9a73f8_5 e :=
  met_iff check_e0e6eb9a73f8_5 e
example : tests check_e0e6eb9a73f8_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
