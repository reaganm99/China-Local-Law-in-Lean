import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十二条（节选）　专门委员会、常务委员会工作机构和市人民政府法制工作机构应当根据需要，对立法建议项目进行调研、评估和论证，
遵照依据核对
-/
def check_b2cfa1cf6481_22 : Rule := ⟨"专门委员会、常务委员会工作机构和市人民政府法制工作机构", .source, "根据", "需要", "对立法建议项目进行调研、评估和论证"⟩
theorem rule_b2cfa1cf6481_22 (e : Evidence) :
    review check_b2cfa1cf6481_22 e = .met ↔ fulfilled check_b2cfa1cf6481_22 e :=
  met_iff check_b2cfa1cf6481_22 e
example : tests check_b2cfa1cf6481_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七十七条（节选）　有关专门委员会、常务委员会法制工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_b2cfa1cf6481_77 : Rule := ⟨"有关专门委员会、常务委员会法制工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_b2cfa1cf6481_77 (e : Evidence) :
    review check_b2cfa1cf6481_77 e = .met ↔ fulfilled check_b2cfa1cf6481_77 e :=
  met_iff check_b2cfa1cf6481_77 e
example : tests check_b2cfa1cf6481_77 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十四条（节选）　修改经依法批准的城乡规划应当按照规定的权限、条件和程序进行，
遵照依据核对
-/
def check_f83da281729f_24 : Rule := ⟨"修改经依法批准的城乡规划", .source, "按照", "规定的权限、条件和程序", "进行"⟩
theorem rule_f83da281729f_24 (e : Evidence) :
    review check_f83da281729f_24 e = .met ↔ fulfilled check_f83da281729f_24 e :=
  met_iff check_f83da281729f_24 e
example : tests check_f83da281729f_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十三条（节选）　城市公厕外部建设应当与周边环境相协调，
协调关系核对
-/
def check_1f9db7944e8a_13 : Rule := ⟨"城市公厕外部建设", .relation, "与", "周边环境", "相协调"⟩
theorem rule_1f9db7944e8a_13 (e : Evidence) :
    review check_1f9db7944e8a_13 e = .met ↔ fulfilled check_1f9db7944e8a_13 e :=
  met_iff check_1f9db7944e8a_13 e
example : tests check_1f9db7944e8a_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十条（节选）　河道治理应当按照批准的规划进行，
遵照依据核对
-/
def check_b1c99735ff53_10 : Rule := ⟨"河道治理", .source, "按照", "批准的规划", "进行"⟩
theorem rule_b1c99735ff53_10 (e : Evidence) :
    review check_b1c99735ff53_10 e = .met ↔ fulfilled check_b1c99735ff53_10 e :=
  met_iff check_b1c99735ff53_10 e
example : tests check_b1c99735ff53_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
