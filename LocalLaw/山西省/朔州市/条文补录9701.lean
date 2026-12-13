import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十五条（节选）　常务委员会分组会议审议议案或者有关报告的时候，相关单位应当派人到会听取意见，回答询问。
应为事项正反记录核对
-/
def check_75b84e53d7f9_35 : Rule :=
  ⟨"常务委员会分组会议审议议案或者有关报告的时候，相关单位", .duty, "派人到会听取意见，回答询问"⟩
theorem rule_75b84e53d7f9_35 (e : Evidence) :
    (review check_75b84e53d7f9_35 e = present check_75b84e53d7f9_35.mode ↔ eligible check_75b84e53d7f9_35 e ∧
      e.confirms check_75b84e53d7f9_35.conduct = .yes ∧ e.refutes check_75b84e53d7f9_35.conduct = .no) ∧
    (review check_75b84e53d7f9_35 e = absent check_75b84e53d7f9_35.mode ↔ eligible check_75b84e53d7f9_35 e ∧
      e.confirms check_75b84e53d7f9_35.conduct = .no ∧ e.refutes check_75b84e53d7f9_35.conduct = .yes) ∧
    (review check_75b84e53d7f9_35 e = .conflict ↔ eligible check_75b84e53d7f9_35 e ∧
      e.confirms check_75b84e53d7f9_35.conduct = .yes ∧ e.refutes check_75b84e53d7f9_35.conduct = .yes) :=
  outcomes check_75b84e53d7f9_35 e
example : tests check_75b84e53d7f9_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十七条（节选）　市人民代表大会举行会议的时候，专门委员会应当将工作总结印发全体代表。
应为事项正反记录核对
-/
def check_6dfd6f3d15ff_37 : Rule :=
  ⟨"市人民代表大会举行会议的时候，专门委员会", .duty, "将工作总结印发全体代表"⟩
theorem rule_6dfd6f3d15ff_37 (e : Evidence) :
    (review check_6dfd6f3d15ff_37 e = present check_6dfd6f3d15ff_37.mode ↔ eligible check_6dfd6f3d15ff_37 e ∧
      e.confirms check_6dfd6f3d15ff_37.conduct = .yes ∧ e.refutes check_6dfd6f3d15ff_37.conduct = .no) ∧
    (review check_6dfd6f3d15ff_37 e = absent check_6dfd6f3d15ff_37.mode ↔ eligible check_6dfd6f3d15ff_37 e ∧
      e.confirms check_6dfd6f3d15ff_37.conduct = .no ∧ e.refutes check_6dfd6f3d15ff_37.conduct = .yes) ∧
    (review check_6dfd6f3d15ff_37 e = .conflict ↔ eligible check_6dfd6f3d15ff_37 e ∧
      e.confirms check_6dfd6f3d15ff_37.conduct = .yes ∧ e.refutes check_6dfd6f3d15ff_37.conduct = .yes) :=
  outcomes check_6dfd6f3d15ff_37 e
example : tests check_6dfd6f3d15ff_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第二十三条（节选）　业主大会定期会议应当按照业主大会议事规则的规定由业主委员会组织召开。
应为事项正反记录核对
-/
def check_038f39fadb8d_23 : Rule :=
  ⟨"业主大会定期会议", .duty, "按照业主大会议事规则的规定由业主委员会组织召开"⟩
theorem rule_038f39fadb8d_23 (e : Evidence) :
    (review check_038f39fadb8d_23 e = present check_038f39fadb8d_23.mode ↔ eligible check_038f39fadb8d_23 e ∧
      e.confirms check_038f39fadb8d_23.conduct = .yes ∧ e.refutes check_038f39fadb8d_23.conduct = .no) ∧
    (review check_038f39fadb8d_23 e = absent check_038f39fadb8d_23.mode ↔ eligible check_038f39fadb8d_23 e ∧
      e.confirms check_038f39fadb8d_23.conduct = .no ∧ e.refutes check_038f39fadb8d_23.conduct = .yes) ∧
    (review check_038f39fadb8d_23 e = .conflict ↔ eligible check_038f39fadb8d_23 e ∧
      e.confirms check_038f39fadb8d_23.conduct = .yes ∧ e.refutes check_038f39fadb8d_23.conduct = .yes) :=
  outcomes check_038f39fadb8d_23 e
example : tests check_038f39fadb8d_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本行政区域高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_c616770fb9e7_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本行政区域高质量发展提供法治保障"⟩
theorem rule_c616770fb9e7_4 (e : Evidence) :
    (review check_c616770fb9e7_4 e = present check_c616770fb9e7_4.mode ↔ eligible check_c616770fb9e7_4 e ∧
      e.confirms check_c616770fb9e7_4.conduct = .yes ∧ e.refutes check_c616770fb9e7_4.conduct = .no) ∧
    (review check_c616770fb9e7_4 e = absent check_c616770fb9e7_4.mode ↔ eligible check_c616770fb9e7_4 e ∧
      e.confirms check_c616770fb9e7_4.conduct = .no ∧ e.refutes check_c616770fb9e7_4.conduct = .yes) ∧
    (review check_c616770fb9e7_4 e = .conflict ↔ eligible check_c616770fb9e7_4 e ∧
      e.confirms check_c616770fb9e7_4.conduct = .yes ∧ e.refutes check_c616770fb9e7_4.conduct = .yes) :=
  outcomes check_c616770fb9e7_4 e
example : tests check_c616770fb9e7_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十九条（节选）　拟提请常务委员会会议审议表决的法规案，根据需要，法制工作委员会可以对法规案中的主要制度规范的可行性、法规出台的时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_c616770fb9e7_49 : Rule :=
  ⟨"拟提请常务委员会会议审议表决的法规案，根据需要，法制工作委员会", .choice, "对法规案中的主要制度规范的可行性、法规出台的时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c616770fb9e7_49 (e : Evidence) :
    (review check_c616770fb9e7_49 e = present check_c616770fb9e7_49.mode ↔ eligible check_c616770fb9e7_49 e ∧
      e.confirms check_c616770fb9e7_49.conduct = .yes ∧ e.refutes check_c616770fb9e7_49.conduct = .no) ∧
    (review check_c616770fb9e7_49 e = absent check_c616770fb9e7_49.mode ↔ eligible check_c616770fb9e7_49 e ∧
      e.confirms check_c616770fb9e7_49.conduct = .no ∧ e.refutes check_c616770fb9e7_49.conduct = .yes) ∧
    (review check_c616770fb9e7_49 e = .conflict ↔ eligible check_c616770fb9e7_49 e ∧
      e.confirms check_c616770fb9e7_49.conduct = .yes ∧ e.refutes check_c616770fb9e7_49.conduct = .yes) :=
  outcomes check_c616770fb9e7_49 e
example : tests check_c616770fb9e7_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第十八条（节选）　根据国家、省关于流域生态保护补偿有关规定，市人民政府应当与桑干河流域上下游同级人民政府采取签订协议等方式，建立桑干河流域横向生态保护补偿机制，实现流域生态修复与保护责任共担、效益共享、合作共治。
应为事项正反记录核对
-/
def check_adbd0f335c7d_18 : Rule :=
  ⟨"根据国家、省关于流域生态保护补偿有关规定，市人民政府", .duty, "与桑干河流域上下游同级人民政府采取签订协议等方式，建立桑干河流域横向生态保护补偿机制，实现流域生态修复与保护责任共担、效益共享、合作共治"⟩
theorem rule_adbd0f335c7d_18 (e : Evidence) :
    (review check_adbd0f335c7d_18 e = present check_adbd0f335c7d_18.mode ↔ eligible check_adbd0f335c7d_18 e ∧
      e.confirms check_adbd0f335c7d_18.conduct = .yes ∧ e.refutes check_adbd0f335c7d_18.conduct = .no) ∧
    (review check_adbd0f335c7d_18 e = absent check_adbd0f335c7d_18.mode ↔ eligible check_adbd0f335c7d_18 e ∧
      e.confirms check_adbd0f335c7d_18.conduct = .no ∧ e.refutes check_adbd0f335c7d_18.conduct = .yes) ∧
    (review check_adbd0f335c7d_18 e = .conflict ↔ eligible check_adbd0f335c7d_18 e ∧
      e.confirms check_adbd0f335c7d_18.conduct = .yes ∧ e.refutes check_adbd0f335c7d_18.conduct = .yes) :=
  outcomes check_adbd0f335c7d_18 e
example : tests check_adbd0f335c7d_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
