import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第三条（节选）　本条例所称扬尘污染，是指工程施工、建（构）筑物拆除、公共场所和道路清扫保洁、绿化养护、物料运输堆存、石材木料作业、采砂取土、农业机械作业等人为活动或者裸露地面因自然力所产生的颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_c89daa6b24a1_3 : Rule :=
  ⟨"扬尘污染", "工程施工、建（构）筑物拆除、公共场所和道路清扫保洁、绿化养护、物料运输堆存、石材木料作业、采砂取土、农业机械作业等人为活动或者裸露地面因自然力所产生的颗粒物对大气环境造成", "污染", none⟩
theorem rule_c89daa6b24a1_3 (e : Evidence) :
    positive (review check_c89daa6b24a1_3 e) ↔ confirmed check_c89daa6b24a1_3 e :=
  positive_iff check_c89daa6b24a1_3 e
example : tests check_c89daa6b24a1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
