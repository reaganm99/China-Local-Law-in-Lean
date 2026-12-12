import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第十五条（节选）　对公众反映的大气污染环境问题，生态环境主管部门和其他有关部门应当按照各自职责调查处理，
遵照依据核对
-/
def check_df2181ab4a52_15 : Rule := ⟨"对公众反映的大气污染环境问题，生态环境主管部门和其他有关部门", .source, "按照", "各自职责调查", "处理"⟩
theorem rule_df2181ab4a52_15 (e : Evidence) :
    review check_df2181ab4a52_15 e = .met ↔ fulfilled check_df2181ab4a52_15 e :=
  met_iff check_df2181ab4a52_15 e
example : tests check_df2181ab4a52_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第十六条（节选）　市、县（市、区）人民政府文物行政主管部门应当通过文字、图片、图纸、照片、视听资料等形式，采集工业遗产相关信息并建立工业遗产数据库。
明示途径核对
-/
def check_3914d4ff0e53_16 : Rule := ⟨"市、县（市、区）人民政府文物行政主管部门", .means, "通过", "文字、图片、图纸、照片、视听资料等形式", "采集工业遗产相关信息并建立工业遗产数据库"⟩
theorem rule_3914d4ff0e53_16 (e : Evidence) :
    review check_3914d4ff0e53_16 e = .met ↔ fulfilled check_3914d4ff0e53_16 e :=
  met_iff check_3914d4ff0e53_16 e
example : tests check_3914d4ff0e53_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第九条（节选）　畜禽养殖污染防治规划应当与畜牧业发展规划相衔接，
衔接关系核对
-/
def check_824367abfa9d_9 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜牧业发展规划", "相衔接"⟩
theorem rule_824367abfa9d_9 (e : Evidence) :
    review check_824367abfa9d_9 e = .met ↔ fulfilled check_824367abfa9d_9 e :=
  met_iff check_824367abfa9d_9 e
example : tests check_824367abfa9d_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十条（节选）　乡镇国土空间规划、村庄规划应当根据本地实际情况安排畜禽养殖用地。
遵照依据核对
-/
def check_824367abfa9d_10 : Rule := ⟨"乡镇国土空间规划、村庄规划", .source, "根据", "本地实际情况", "安排畜禽养殖用地"⟩
theorem rule_824367abfa9d_10 (e : Evidence) :
    review check_824367abfa9d_10 e = .met ↔ fulfilled check_824367abfa9d_10 e :=
  met_iff check_824367abfa9d_10 e
example : tests check_824367abfa9d_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
