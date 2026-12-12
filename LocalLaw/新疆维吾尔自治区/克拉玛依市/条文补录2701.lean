import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当根据地方性法规实施情况向常务委员会提出清理法规的建议。
遵照依据核对
-/
def check_cfaec50ad22c_39 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院", .source, "根据", "地方性法规", "实施情况向常务委员会提出清理法规的建议"⟩
theorem rule_cfaec50ad22c_39 (e : Evidence) :
    review check_cfaec50ad22c_39 e = .met ↔ fulfilled check_cfaec50ad22c_39 e :=
  met_iff check_cfaec50ad22c_39 e
example : tests check_cfaec50ad22c_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第九条（节选）　新建城市道路应当根据道路条件和通行情况，规划设计机动车道、非机动车道、人行道。
遵照依据核对
-/
def check_d722b24661b9_9 : Rule := ⟨"新建城市道路", .source, "根据", "道路条件和通行情况", "规划设计机动车道、非机动车道、人行道"⟩
theorem rule_d722b24661b9_9 (e : Evidence) :
    review check_d722b24661b9_9 e = .met ↔ fulfilled check_d722b24661b9_9 e :=
  met_iff check_d722b24661b9_9 e
example : tests check_d722b24661b9_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十四条（节选）　国家机关、法律法规授权具有管理公共事务职能的组织应当依据有关法律、法规和国家规定，对照公共信用信息目录，
遵照依据核对
-/
def check_7d8aeb5944ad_14 : Rule := ⟨"国家机关、法律法规授权具有管理公共事务职能的组织", .source, "依据", "有关法律、法规和国家规定", "对照公共信用信息目录"⟩
theorem rule_7d8aeb5944ad_14 (e : Evidence) :
    review check_7d8aeb5944ad_14 e = .met ↔ fulfilled check_7d8aeb5944ad_14 e :=
  met_iff check_7d8aeb5944ad_14 e
example : tests check_7d8aeb5944ad_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
