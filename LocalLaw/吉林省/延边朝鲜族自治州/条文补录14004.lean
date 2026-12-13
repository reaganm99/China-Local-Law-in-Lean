import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第三十二条（节选）　违反本条例第十八条、第十九条规定，养犬人有下列行为之一的，由城市管理行政执法部门责令改正；拒不改正的，处一百元以上二百元以下罚款：（一）携带犬只出户未为犬只佩戴智能犬只识别牌的；（二）携带犬只出户未用长度二米以下且不具有伸缩性的犬绳牵领犬只的；（三）携带犬只出户未即时清理犬只粪便和呕吐物的；（四）由无民事行为能力人或者限制民事行为能力人单独携带犬只的；（五）进入楼道、电梯等拥挤场所，未给犬只佩戴嘴套，或者将犬只装入犬袋、犬笼，或者近身约束犬只的；（六）携带犬只进入禁止犬只进入的场所的。
列举行为择一核对
-/
def check_bac08cd5f46c_32 : Rule := ⟨"违反本条例第十八条、第十九条规定，养犬人有", "下列行为之一的，由城市管理行政执法部门责令改正；拒不改正的，处一百元以上二百元以下罚款",
    "携带犬只出户未为犬只佩戴智能犬只识别牌的", "携带犬只出户未用长度二米以下且不具有伸缩性的犬绳牵领犬只的", ["携带犬只出户未即时清理犬只粪便和呕吐物的", "由无民事行为能力人或者限制民事行为能力人单独携带犬只的", "进入楼道、电梯等拥挤场所，未给犬只佩戴嘴套，或者将犬只装入犬袋、犬笼，或者近身约束犬只的", "携带犬只进入禁止犬只进入的场所的"], none⟩
theorem rule_bac08cd5f46c_32 (e : Evidence) :
    review check_bac08cd5f46c_32 e = .triggered ↔ hit check_bac08cd5f46c_32 e :=
  hit_iff check_bac08cd5f46c_32 e
example : tests check_bac08cd5f46c_32 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
