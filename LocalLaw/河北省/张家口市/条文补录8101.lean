import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第八条（节选）　国家机关、企事业单位、社会团体和其他社会组织应当将控制吸烟工作纳入本单位日常管理，
将字限定与同案行为核对
-/
def check_f76cb9b8cb10_8 : Rule :=
  ⟨"国家机关、企事业单位、社会团体和其他社会组织", false, .object, "控制吸烟工作", "纳入", "本单位日常管理"⟩
theorem rule_f76cb9b8cb10_8 (e : Evidence) :
    review check_f76cb9b8cb10_8 e = .matched ↔ confirmed check_f76cb9b8cb10_8 e :=
  matched_iff check_f76cb9b8cb10_8 e
example : tests check_f76cb9b8cb10_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十八条（节选）　跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施的建设单位、产权单位或者使用单位，应当对设施进行日常检查和维护，
对字限定与同案行为核对
-/
def check_2d43a677dec4_28 : Rule :=
  ⟨"跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施的建设单位、产权单位或者使用单位，", false, .regarding, "设施", "进行", "日常检查和维护"⟩
theorem rule_2d43a677dec4_28 (e : Evidence) :
    review check_2d43a677dec4_28 e = .matched ↔ confirmed check_2d43a677dec4_28 e :=
  matched_iff check_2d43a677dec4_28 e
example : tests check_2d43a677dec4_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十四条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_1f51a4a674b7_24 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质的单位进行无害化处理"⟩
theorem rule_1f51a4a674b7_24 (e : Evidence) :
    review check_1f51a4a674b7_24 e = .matched ↔ confirmed check_1f51a4a674b7_24 e :=
  matched_iff check_1f51a4a674b7_24 e
example : tests check_1f51a4a674b7_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
