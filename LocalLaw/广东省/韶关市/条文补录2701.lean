import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十二条（节选）　农村住房建筑高度、体量、材料、色彩应当与环境相协调，
协调关系核对
-/
def check_3b9c2e28eaf3_12 : Rule := ⟨"农村住房建筑高度、体量、材料、色彩", .relation, "与", "环境", "相协调"⟩
theorem rule_3b9c2e28eaf3_12 (e : Evidence) :
    review check_3b9c2e28eaf3_12 e = .met ↔ fulfilled check_3b9c2e28eaf3_12 e :=
  met_iff check_3b9c2e28eaf3_12 e
example : tests check_3b9c2e28eaf3_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十八条（节选）　市、县（市、区）人民政府城市园林绿化主管部门应当根据区位、规模、服务半径覆盖率、景观和生态功能等要素，确定城市绿地养护级别。
遵照依据核对
-/
def check_381d4f5ef043_18 : Rule := ⟨"市、县（市、区）人民政府城市园林绿化主管部门", .source, "根据", "区位、规模、服务半径覆盖率、景观和生态功能等要素", "确定城市绿地养护级别"⟩
theorem rule_381d4f5ef043_18 (e : Evidence) :
    review check_381d4f5ef043_18 e = .met ↔ fulfilled check_381d4f5ef043_18 e :=
  met_iff check_381d4f5ef043_18 e
example : tests check_381d4f5ef043_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第十条（节选）　建筑垃圾产生后应当采取措施，利用现代技术对混凝土、金属、木材、沥青、砖块等废弃材料实行资源化利用，
明示途径核对
-/
def check_48c968b262ab_10 : Rule := ⟨"建筑垃圾产生后", .means, "采取", "措施", "利用现代技术对混凝土、金属、木材、沥青、砖块等废弃材料实行资源化利用"⟩
theorem rule_48c968b262ab_10 (e : Evidence) :
    review check_48c968b262ab_10 e = .met ↔ fulfilled check_48c968b262ab_10 e :=
  met_iff check_48c968b262ab_10 e
example : tests check_48c968b262ab_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
