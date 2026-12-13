import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第二条（节选）　本规定所称前山河流域，是指本市行政区域内前山河、洪湾涌、广昌涌、沙心涌和东灌渠以及直接相连的重要支流形成的集水区域。
定义的属类与限定语核对
-/
def check_c3a431782db0_2 : Rule :=
  ⟨"前山河流域", "本市行政区域内前山河、洪湾涌、广昌涌、沙心涌和东灌渠以及直接相连的重要支流形成", "集水区域", []⟩
theorem rule_c3a431782db0_2 (e : Evidence) :
    review check_c3a431782db0_2 e = .matched ↔ fits check_c3a431782db0_2 e :=
  matched_iff check_c3a431782db0_2 e
example : tests check_c3a431782db0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二条（节选）　本条例所称市场开办者，是指依法成立，从事市场投资、经营和管理的企业。
定义的属类与限定语核对
-/
def check_301cf70e3713_2 : Rule :=
  ⟨"市场开办者", "依法成立，从事市场投资、经营和管理", "企业", []⟩
theorem rule_301cf70e3713_2 (e : Evidence) :
    review check_301cf70e3713_2 e = .matched ↔ fits check_301cf70e3713_2 e :=
  matched_iff check_301cf70e3713_2 e
example : tests check_301cf70e3713_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三条（节选）　本条例所称文件是指国家机关、事业组织、社会团体形成的尚未移交档案馆保管的文书材料。
定义的属类与限定语核对
-/
def check_fe9a5c343e04_3 : Rule :=
  ⟨"文件", "国家机关、事业组织、社会团体形成的尚未移交档案馆保管", "文书材料", []⟩
theorem rule_fe9a5c343e04_3 (e : Evidence) :
    review check_fe9a5c343e04_3 e = .matched ↔ fits check_fe9a5c343e04_3 e :=
  matched_iff check_fe9a5c343e04_3 e
example : tests check_fe9a5c343e04_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
