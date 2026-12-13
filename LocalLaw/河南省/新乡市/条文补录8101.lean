import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第三十三条（节选）　市、县（市、区）人民政府教育督导机构应当对实施本条例的有关情况进行专项督导，
对字限定与同案行为核对
-/
def check_bc5d833a08e2_33 : Rule :=
  ⟨"市、县（市、区）人民政府教育督导机构", false, .regarding, "实施本条例的有关情况", "进行", "专项督导"⟩
theorem rule_bc5d833a08e2_33 (e : Evidence) :
    review check_bc5d833a08e2_33 e = .matched ↔ confirmed check_bc5d833a08e2_33 e :=
  matched_iff check_bc5d833a08e2_33 e
example : tests check_bc5d833a08e2_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第十四条（节选）　市、卫河流域县级人民政府及其有关部门应当与毗邻的同级人民政府及其有关部门建立健全卫河流域生态环境、水资源、水文、气象、水灾害等监测网络体系和信息共享系统，
与字限定与同案行为核对
-/
def check_83843349cb10_14 : Rule :=
  ⟨"市、卫河流域县级人民政府及其有关部门", false, .withParty, "毗邻的同级人民政府及其有关部门", "建立", "健全卫河流域生态环境、水资源、水文、气象、水灾害等监测网络体系和信息共享系统"⟩
theorem rule_83843349cb10_14 (e : Evidence) :
    review check_83843349cb10_14 e = .matched ↔ confirmed check_83843349cb10_14 e :=
  matched_iff check_83843349cb10_14 e
example : tests check_83843349cb10_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第十八条（节选）　市、卫河流域县级人民代表大会常务委员会应当与焦作市、鹤壁市、安阳市、濮阳市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_83843349cb10_18 : Rule :=
  ⟨"市、卫河流域县级人民代表大会常务委员会", false, .withParty, "焦作市、鹤壁市、安阳市、濮阳市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_83843349cb10_18 (e : Evidence) :
    review check_83843349cb10_18 e = .matched ↔ confirmed check_83843349cb10_18 e :=
  matched_iff check_83843349cb10_18 e
example : tests check_83843349cb10_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十条（节选）　在发生或者预测可能发生污染天气、冬季采暖、静稳天气和高温天气期间，市人民政府生态环境主管部门会同工业和信息化部门依据大气污染物排放单位的能耗水平、污染物排放水平和清洁生产水平等，可以对影响大气环境质量程度较大的大气污染物排放单位进行区别管控。
对字限定与同案行为核对
-/
def check_91996095d3f3_10 : Rule :=
  ⟨"在发生或者预测可能发生污染天气、冬季采暖、静稳天气和高温天气期间，市人民政府生态环境主管部门会同工业和信息化部门依据大气污染物排放单位的能耗水平、污染物排放水平和清洁生产水平等，", true, .regarding, "影响大气环境质量程度较大的大气污染物排放单位", "进行", "区别管控"⟩
theorem rule_91996095d3f3_10 (e : Evidence) :
    review check_91996095d3f3_10 e = .matched ↔ confirmed check_91996095d3f3_10 e :=
  matched_iff check_91996095d3f3_10 e
example : tests check_91996095d3f3_10 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十六条（节选）　相关行业协会应当将文明行为促进工作纳入行业服务规范，
将字限定与同案行为核对
-/
def check_7455332e5ef5_16 : Rule :=
  ⟨"相关行业协会", false, .object, "文明行为促进工作", "纳入", "行业服务规范"⟩
theorem rule_7455332e5ef5_16 (e : Evidence) :
    review check_7455332e5ef5_16 e = .matched ↔ confirmed check_7455332e5ef5_16 e :=
  matched_iff check_7455332e5ef5_16 e
example : tests check_7455332e5ef5_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
