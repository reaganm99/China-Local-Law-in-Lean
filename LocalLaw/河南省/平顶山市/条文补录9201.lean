import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第三条（节选）　本条例所称建设工地扬尘污染，是指在建筑工程、线路管道工程、设备安装工程、装修装饰工程、绿化工程等各类工程施工，建筑物、构筑物拆除，以及物料堆放等活动产生的颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_a44181cdb2bd_3 : Rule :=
  ⟨"建设工地扬尘污染", "在建筑工程、线路管道工程、设备安装工程、装修装饰工程、绿化工程等各类工程施工，建筑物、构筑物拆除，以及物料堆放等活动产生的颗粒物对大气环境造成", "污染", none⟩
theorem rule_a44181cdb2bd_3 (e : Evidence) :
    positive (review check_a44181cdb2bd_3 e) ↔ confirmed check_a44181cdb2bd_3 e :=
  positive_iff check_a44181cdb2bd_3 e
example : tests check_a44181cdb2bd_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三条（节选）　本条例所称汝瓷，是指以北宋时期汝官窑瓷器烧制技艺为基础，釉料以氧化铁为主要着色剂，经高温烧制而成，釉面成色以天青色为基调，呈现天青、天蓝、月白等釉色的瓷器。
术语与末尾属类同一对象核对
-/
def check_501c16c9925d_3 : Rule :=
  ⟨"汝瓷", "以北宋时期汝官窑瓷器烧制技艺为基础，釉料以氧化铁为主要着色剂，经高温烧制而成，釉面成色以天青色为基调，呈现天青、天蓝、月白等釉色", "瓷器", none⟩
theorem rule_501c16c9925d_3 (e : Evidence) :
    positive (review check_501c16c9925d_3 e) ↔ confirmed check_501c16c9925d_3 e :=
  positive_iff check_501c16c9925d_3 e
example : tests check_501c16c9925d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
