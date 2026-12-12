import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十七条（节选）　市、英德市人民政府应当按照统一规划、合理布局的原则，支持茶叶交易场所和交易平台的建设运营，
遵照依据核对
-/
def check_91177504fb57_17 : Rule := ⟨"市、英德市人民政府", .source, "按照", "统一规划、合理布局的原则", "支持茶叶交易场所和交易平台的建设运营"⟩
theorem rule_91177504fb57_17 (e : Evidence) :
    review check_91177504fb57_17 e = .met ↔ fulfilled check_91177504fb57_17 e :=
  met_iff check_91177504fb57_17 e
example : tests check_91177504fb57_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第十四条（节选）　已经分类投放的生活垃圾应当按照规定分类收集、运输。
遵照依据核对
-/
def check_6192db53dcf2_14 : Rule := ⟨"已经分类投放的生活垃圾", .source, "按照", "规定分类", "收集、运输"⟩
theorem rule_6192db53dcf2_14 (e : Evidence) :
    review check_6192db53dcf2_14 e = .met ↔ fulfilled check_6192db53dcf2_14 e :=
  met_iff check_6192db53dcf2_14 e
example : tests check_6192db53dcf2_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第十二条（节选）　村庄规划期限应当与乡镇国土空间规划年限相一致。
一致关系核对
-/
def check_410b59294965_12 : Rule := ⟨"村庄规划期限", .relation, "与", "乡镇国土空间规划年限", "相一致"⟩
theorem rule_410b59294965_12 (e : Evidence) :
    review check_410b59294965_12 e = .met ↔ fulfilled check_410b59294965_12 e :=
  met_iff check_410b59294965_12 e
example : tests check_410b59294965_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第十六条（节选）　新建建筑应当与原有建筑风格相协调。
协调关系核对
-/
def check_410b59294965_16 : Rule := ⟨"新建建筑", .relation, "与", "原有建筑风格", "相协调"⟩
theorem rule_410b59294965_16 (e : Evidence) :
    review check_410b59294965_16 e = .met ↔ fulfilled check_410b59294965_16 e :=
  met_iff check_410b59294965_16 e
example : tests check_410b59294965_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第十二条（节选）　县级以上人民政府对集中式饮用水源应当按规定申报划定饮用水源保护区。
遵照依据核对
-/
def check_7cddae4f5473_12 : Rule := ⟨"县级以上人民政府对集中式饮用水源", .source, "按", "规定", "申报划定饮用水源保护区"⟩
theorem rule_7cddae4f5473_12 (e : Evidence) :
    review check_7cddae4f5473_12 e = .met ↔ fulfilled check_7cddae4f5473_12 e :=
  met_iff check_7cddae4f5473_12 e
example : tests check_7cddae4f5473_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
