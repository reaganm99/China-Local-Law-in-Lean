import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第七条（节选）　市、县（市、区）人民政府以及有关部门、乡镇人民政府、街道办事处、居（村）民委员会、物业服务人、有关行业协会、动物保护组织应当通过多种形式，开展依法养犬、文明养犬、狂犬病防治宣传教育，
明示途径核对
-/
def check_703164445cdc_7 : Rule := ⟨"市、县（市、区）人民政府以及有关部门、乡镇人民政府、街道办事处、居（村）民委员会、物业服务人、有关行业协会、动物保护组织", .means, "通过", "多种形式", "开展依法养犬、文明养犬、狂犬病防治宣传教育"⟩
theorem rule_703164445cdc_7 (e : Evidence) :
    review check_703164445cdc_7 e = .met ↔ fulfilled check_703164445cdc_7 e :=
  met_iff check_703164445cdc_7 e
example : tests check_703164445cdc_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第八条（节选）　建设单位应当按照有关法律法规的规定，对配套建设的煤矸石污染环境防治设施进行验收。
遵照依据核对
-/
def check_4ebd1e790f6a_8 : Rule := ⟨"建设单位", .source, "按照", "有关法律法规的规定", "对配套建设的煤矸石污染环境防治设施进行验收"⟩
theorem rule_4ebd1e790f6a_8 (e : Evidence) :
    review check_4ebd1e790f6a_8 e = .met ↔ fulfilled check_4ebd1e790f6a_8 e :=
  met_iff check_4ebd1e790f6a_8 e
example : tests check_4ebd1e790f6a_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第十九条（节选）　市、县（市、区）人民政府发展和改革、工业和信息化等部门应当根据本地区实际情况制定相应的煤矸石综合利用引导、扶持政策和措施。
遵照依据核对
-/
def check_4ebd1e790f6a_19 : Rule := ⟨"市、县（市、区）人民政府发展和改革、工业和信息化等部门", .source, "根据", "本地区实际情况", "制定相应的煤矸石综合利用引导、扶持政策和措施"⟩
theorem rule_4ebd1e790f6a_19 (e : Evidence) :
    review check_4ebd1e790f6a_19 e = .met ↔ fulfilled check_4ebd1e790f6a_19 e :=
  met_iff check_4ebd1e790f6a_19 e
example : tests check_4ebd1e790f6a_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
