import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据城乡居民出行需要，优化配置城乡公共交通资源，
根据实际情况办理
-/
def check_80299e21f8eb_6 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据城乡居民出行需要", "优化配置城乡公共交通资源"⟩
theorem rule_80299e21f8eb_6 (e : Evidence) :
    review check_80299e21f8eb_6 e = .missing ↔ gap check_80299e21f8eb_6 e :=
  gap_iff check_80299e21f8eb_6 e
example : tests check_80299e21f8eb_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当根据商业网点专项规划，配套建设商贸物流和公共服务等设施。
依明示要求办理
-/
def check_0b16ab7dc0c1_19 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据商业网点专项规划", "配套建设商贸物流和公共服务等设施"⟩
theorem rule_0b16ab7dc0c1_19 (e : Evidence) :
    review check_0b16ab7dc0c1_19 e = .missing ↔ gap check_0b16ab7dc0c1_19 e :=
  gap_iff check_0b16ab7dc0c1_19 e
example : tests check_0b16ab7dc0c1_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第二十一条（节选）　列为统计调查对象的商业网点应当按照商务、统计、工商等行政主管部门的要求，提供有关信息、数据和资料。
依明示要求办理
-/
def check_0b16ab7dc0c1_21 : Rule := ⟨"列为统计调查对象的商业网点", .instruction, "按照商务、统计、工商等行政主管部门的要求", "提供有关信息、数据和资料"⟩
theorem rule_0b16ab7dc0c1_21 (e : Evidence) :
    review check_0b16ab7dc0c1_21 e = .missing ↔ gap check_0b16ab7dc0c1_21 e :=
  gap_iff check_0b16ab7dc0c1_21 e
example : tests check_0b16ab7dc0c1_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照先规划后建设的原则，统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等设施建设和改造，
依明示要求办理
-/
def check_81ad4ce469b3_10 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照先规划后建设的原则", "统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等设施建设和改造"⟩
theorem rule_81ad4ce469b3_10 (e : Evidence) :
    review check_81ad4ce469b3_10 e = .missing ↔ gap check_81ad4ce469b3_10 e :=
  gap_iff check_81ad4ce469b3_10 e
example : tests check_81ad4ce469b3_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十二条（节选）　新建、改建、扩建污水处理厂应当根据城镇发展需要，合理确定建设规模，
根据实际情况办理
-/
def check_81ad4ce469b3_12 : Rule := ⟨"新建、改建、扩建污水处理厂", .circumstance, "根据城镇发展需要", "合理确定建设规模"⟩
theorem rule_81ad4ce469b3_12 (e : Evidence) :
    review check_81ad4ce469b3_12 e = .missing ↔ gap check_81ad4ce469b3_12 e :=
  gap_iff check_81ad4ce469b3_12 e
example : tests check_81ad4ce469b3_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十四条（节选）　新建、改建、扩建的建设项目应当按照海绵城市建设要求，建设雨水源头减排设施，
依明示要求办理
-/
def check_81ad4ce469b3_14 : Rule := ⟨"新建、改建、扩建的建设项目", .instruction, "按照海绵城市建设要求", "建设雨水源头减排设施"⟩
theorem rule_81ad4ce469b3_14 (e : Evidence) :
    review check_81ad4ce469b3_14 e = .missing ↔ gap check_81ad4ce469b3_14 e :=
  gap_iff check_81ad4ce469b3_14 e
example : tests check_81ad4ce469b3_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当根据本地水资源和水环境状况，制定促进再生水利用保障措施，
根据实际情况办理
-/
def check_81ad4ce469b3_31 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本地水资源和水环境状况", "制定促进再生水利用保障措施"⟩
theorem rule_81ad4ce469b3_31 (e : Evidence) :
    review check_81ad4ce469b3_31 e = .missing ↔ gap check_81ad4ce469b3_31 e :=
  gap_iff check_81ad4ce469b3_31 e
example : tests check_81ad4ce469b3_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第三十三条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥职能作用，
依明示要求办理
-/
def check_c5c7a528b6c9_33 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥职能作用"⟩
theorem rule_c5c7a528b6c9_33 (e : Evidence) :
    review check_c5c7a528b6c9_33 e = .missing ↔ gap check_c5c7a528b6c9_33 e :=
  gap_iff check_c5c7a528b6c9_33 e
example : tests check_c5c7a528b6c9_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第二十六条（节选）　市、县（市、区）人民政府及相关部门应当根据基础设施规划，建设城市道路两侧电动自行车停放场地和充电设施。
依明示要求办理
-/
def check_0f57e5f208ac_26 : Rule := ⟨"市、县（市、区）人民政府及相关部门", .instruction, "根据基础设施规划", "建设城市道路两侧电动自行车停放场地和充电设施"⟩
theorem rule_0f57e5f208ac_26 (e : Evidence) :
    review check_0f57e5f208ac_26 e = .missing ↔ gap check_0f57e5f208ac_26 e :=
  gap_iff check_0f57e5f208ac_26 e
example : tests check_0f57e5f208ac_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
