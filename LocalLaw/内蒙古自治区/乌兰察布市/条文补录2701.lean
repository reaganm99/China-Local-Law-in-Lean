import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第五条（节选）　城市总体规划、镇总体规划、苏木乡规划和嘎查村庄规划，应当依据国民经济和社会发展规划编制，
遵照依据核对
-/
def check_4e29d5ce8ad7_5 : Rule := ⟨"城市总体规划、镇总体规划、苏木乡规划和嘎查村庄规划，", .source, "依据", "国民经济和社会发展规划", "编制"⟩
theorem rule_4e29d5ce8ad7_5 (e : Evidence) :
    review check_4e29d5ce8ad7_5 e = .met ↔ fulfilled check_4e29d5ce8ad7_5 e :=
  met_iff check_4e29d5ce8ad7_5 e
example : tests check_4e29d5ce8ad7_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十一条（节选）　城市园林绿地保护和管理应当按照国家、自治区、市园林绿化养护技术和标准进行。
遵照依据核对
-/
def check_3b4c1bf9b062_21 : Rule := ⟨"城市园林绿地保护和管理", .source, "按照", "国家、自治区、市园林绿化养护技术和标准", "进行"⟩
theorem rule_3b4c1bf9b062_21 (e : Evidence) :
    review check_3b4c1bf9b062_21 e = .met ↔ fulfilled check_3b4c1bf9b062_21 e :=
  met_iff check_3b4c1bf9b062_21 e
example : tests check_3b4c1bf9b062_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第十条（节选）　保护规划应当与水生态环境保护规划、水资源综合利用规划、水土保持规划、湿地自然保护区规划、防洪规划、水功能区划、绿地系统规划以及补水规划等相衔接。
衔接关系核对
-/
def check_2eef9ef52d6b_10 : Rule := ⟨"保护规划", .relation, "与", "水生态环境保护规划、水资源综合利用规划、水土保持规划、湿地自然保护区规划、防洪规划、水功能区划、绿地系统规划以及补水规划等", "相衔接"⟩
theorem rule_2eef9ef52d6b_10 (e : Evidence) :
    review check_2eef9ef52d6b_10 e = .met ↔ fulfilled check_2eef9ef52d6b_10 e :=
  met_iff check_2eef9ef52d6b_10 e
example : tests check_2eef9ef52d6b_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
