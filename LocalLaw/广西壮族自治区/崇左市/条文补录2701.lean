import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第七条（节选）　建设单位、施工单位应当按照规划、环保等方面的要求，就地利用建筑垃圾。
遵照依据核对
-/
def check_7f7b2673f39b_7 : Rule := ⟨"建设单位、施工单位", .source, "按照", "规划、环保等方面的要求", "就地利用建筑垃圾"⟩
theorem rule_7f7b2673f39b_7 (e : Evidence) :
    review check_7f7b2673f39b_7 e = .met ↔ fulfilled check_7f7b2673f39b_7 e :=
  met_iff check_7f7b2673f39b_7 e
example : tests check_7f7b2673f39b_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第八条（节选）　左江花山岩画文化景观所在地的县级土地利用总体规划、城乡建设总体规划应当与左江花山岩画文化景观保护管理总体规划相衔接。
衔接关系核对
-/
def check_99fabc6ed951_8 : Rule := ⟨"左江花山岩画文化景观所在地的县级土地利用总体规划、城乡建设总体规划", .relation, "与", "左江花山岩画文化景观保护管理总体规划", "相衔接"⟩
theorem rule_99fabc6ed951_8 (e : Evidence) :
    review check_99fabc6ed951_8 e = .met ↔ fulfilled check_99fabc6ed951_8 e :=
  met_iff check_99fabc6ed951_8 e
example : tests check_99fabc6ed951_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第二十三条（节选）　在左江花山岩画文化景观保护区域内从事住宿、餐饮、娱乐等经营活动的企业和个人，应当采取有效的污染防治措施，确保垃圾处置、污水和油烟排放符合国家和地方规定的标准。
明示途径核对
-/
def check_99fabc6ed951_23 : Rule := ⟨"在左江花山岩画文化景观保护区域内从事住宿、餐饮、娱乐等经营活动的企业和个人，", .means, "采取", "有效的污染防治措施", "确保垃圾处置、污水和油烟排放符合国家和地方规定的标准"⟩
theorem rule_99fabc6ed951_23 (e : Evidence) :
    review check_99fabc6ed951_23 e = .met ↔ fulfilled check_99fabc6ed951_23 e :=
  met_iff check_99fabc6ed951_23 e
example : tests check_99fabc6ed951_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三条（节选）　制定地方性法规应当根据本行政区域的具体情况和实际需要，适应经济社会发展和全面深化改革的要求，
遵照依据核对
-/
def check_95b01c94bf01_3 : Rule := ⟨"制定地方性法规", .source, "根据", "本行政区域的具体情况和实际需要", "适应经济社会发展和全面深化改革的要求"⟩
theorem rule_95b01c94bf01_3 (e : Evidence) :
    review check_95b01c94bf01_3 e = .met ↔ fulfilled check_95b01c94bf01_3 e :=
  met_iff check_95b01c94bf01_3 e
example : tests check_95b01c94bf01_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第六十四条（节选）　对地方性法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_95b01c94bf01_64 : Rule := ⟨"对地方性法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_95b01c94bf01_64 (e : Evidence) :
    review check_95b01c94bf01_64 e = .met ↔ fulfilled check_95b01c94bf01_64 e :=
  met_iff check_95b01c94bf01_64 e
example : tests check_95b01c94bf01_64 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
