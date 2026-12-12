import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十五条（节选）　国有旅游资源进行出让、转让、租赁、委托经营等，应当通过招标、拍卖等公平竞争的方式进行，
明示途径核对
-/
def check_3511dabcf897_15 : Rule := ⟨"国有旅游资源进行出让、转让、租赁、委托经营等，", .means, "通过", "招标、拍卖等公平竞争的方式", "进行"⟩
theorem rule_3511dabcf897_15 (e : Evidence) :
    review check_3511dabcf897_15 e = .met ↔ fulfilled check_3511dabcf897_15 e :=
  met_iff check_3511dabcf897_15 e
example : tests check_3511dabcf897_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十一条（节选）　景区应当按照国家标准，建设数量充足、干净卫生、免费使用的厕所。
遵照依据核对
-/
def check_3511dabcf897_21 : Rule := ⟨"景区", .source, "按照", "国家标准", "建设数量充足、干净卫生、免费使用的厕所"⟩
theorem rule_3511dabcf897_21 (e : Evidence) :
    review check_3511dabcf897_21 e = .met ↔ fulfilled check_3511dabcf897_21 e :=
  met_iff check_3511dabcf897_21 e
example : tests check_3511dabcf897_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十二条（节选）　详细规划应当按照国土空间总体规划、城乡建筑风貌专项规划中的管控原则以及要素，提出地块内建筑形态、色彩等建筑风貌建设要求。
遵照依据核对
-/
def check_bad13381ab3a_12 : Rule := ⟨"详细规划", .source, "按照", "国土空间总体规划、城乡建筑风貌专项规划中的管控原则以及要素", "提出地块内建筑形态、色彩等建筑风貌建设要求"⟩
theorem rule_bad13381ab3a_12 (e : Evidence) :
    review check_bad13381ab3a_12 e = .met ↔ fulfilled check_bad13381ab3a_12 e :=
  met_iff check_bad13381ab3a_12 e
example : tests check_bad13381ab3a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第四十五条（节选）　村（居）民委员会、业主委员会等公民自治组织应当通过民主方式制定村（居）民公约和业主公约，
明示途径核对
-/
def check_6ec67b33b8f9_45 : Rule := ⟨"村（居）民委员会、业主委员会等公民自治组织", .means, "通过", "民主方式", "制定村（居）民公约和业主公约"⟩
theorem rule_6ec67b33b8f9_45 (e : Evidence) :
    review check_6ec67b33b8f9_45 e = .met ↔ fulfilled check_6ec67b33b8f9_45 e :=
  met_iff check_6ec67b33b8f9_45 e
example : tests check_6ec67b33b8f9_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第十一条（节选）　所有单位和个人都应当按规划建设停车设施，
遵照依据核对
-/
def check_ccf69c6c2aaf_11 : Rule := ⟨"所有单位和个人都", .source, "按", "规划", "建设停车设施"⟩
theorem rule_ccf69c6c2aaf_11 (e : Evidence) :
    review check_ccf69c6c2aaf_11 e = .met ↔ fulfilled check_ccf69c6c2aaf_11 e :=
  met_iff check_ccf69c6c2aaf_11 e
example : tests check_ccf69c6c2aaf_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第十五条（节选）　农村应当根据需要分类设置生活垃圾收集容器，
遵照依据核对
-/
def check_c0c05191171b_15 : Rule := ⟨"农村", .source, "根据", "需要分类", "设置生活垃圾收集容器"⟩
theorem rule_c0c05191171b_15 (e : Evidence) :
    review check_c0c05191171b_15 e = .met ↔ fulfilled check_c0c05191171b_15 e :=
  met_iff check_c0c05191171b_15 e
example : tests check_c0c05191171b_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
