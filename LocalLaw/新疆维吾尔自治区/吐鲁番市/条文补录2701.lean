import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十一条（节选）　编制立法规划和立法计划，应当与自治区的立法规划、立法计划相协调，
协调关系核对
-/
def check_6a70113aa015_11 : Rule := ⟨"编制立法规划和立法计划，", .relation, "与", "自治区的立法规划、立法计划", "相协调"⟩
theorem rule_6a70113aa015_11 (e : Evidence) :
    review check_6a70113aa015_11 e = .met ↔ fulfilled check_6a70113aa015_11 e :=
  met_iff check_6a70113aa015_11 e
example : tests check_6a70113aa015_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十五条（节选）　市人民代表大会各专门委员会和常务委员会各工作机构，应当根据各自的职责范围，适时对有关地方性法规进行清理，
遵照依据核对
-/
def check_6a70113aa015_65 : Rule := ⟨"市人民代表大会各专门委员会和常务委员会各工作机构，", .source, "根据", "各自的职责范围", "适时对有关地方性法规进行清理"⟩
theorem rule_6a70113aa015_65 (e : Evidence) :
    review check_6a70113aa015_65 e = .met ↔ fulfilled check_6a70113aa015_65 e :=
  met_iff check_6a70113aa015_65 e
example : tests check_6a70113aa015_65 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第二十四条（节选）　距县城垃圾无害化处理设施较近的乡村，应当采取城乡一体化模式处理垃圾；
明示途径核对
-/
def check_e4f296a0cd49_24 : Rule := ⟨"距县城垃圾无害化处理设施较近的乡村，", .means, "采取", "城乡一体化模式", "处理垃圾"⟩
theorem rule_e4f296a0cd49_24 (e : Evidence) :
    review check_e4f296a0cd49_24 e = .met ↔ fulfilled check_e4f296a0cd49_24 e :=
  met_iff check_e4f296a0cd49_24 e
example : tests check_e4f296a0cd49_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第六条（节选）　广播、电视、报刊、网络等新闻媒体应当采用通俗易懂、群众喜闻乐见的方式，开展移风易俗法律法规及政策宣传教育、先进事迹宣传报道、舆论监督等工作，
明示途径核对
-/
def check_80b63f73ca76_6 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .means, "采用", "通俗易懂、群众喜闻乐见的方式", "开展移风易俗法律法规及政策宣传教育、先进事迹宣传报道、舆论监督等工作"⟩
theorem rule_80b63f73ca76_6 (e : Evidence) :
    review check_80b63f73ca76_6 e = .met ↔ fulfilled check_80b63f73ca76_6 e :=
  met_iff check_80b63f73ca76_6 e
example : tests check_80b63f73ca76_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
