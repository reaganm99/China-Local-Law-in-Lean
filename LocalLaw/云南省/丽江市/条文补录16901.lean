import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十五条（节选）　违反本条例规定的下列行为，按照以下规定予以处罚：（一）违反本条例第十九条第二款规定，从事旅游经营活动的网络交易经营者未在其网站首页显著位置持续公示经营者营业执照信息、与其经营业务有关的行政许可信息或者上述信息的电子链接标识的，由市场监督管理部门责令限期改正，可以处1万元以下的罚款；（二）违反本条例第二十一条第一项规定，旅行社未经旅游者同意，擅自变更旅游行程安排严重损害旅游者权益的或者擅自转团、并团的，由旅游行政主管部门责令改正，处3万元以上30万元以下罚款，并责令停业整顿；造成旅游者滞留等严重后果的，依法吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处2000元以上2万元以下罚款，并暂扣或者吊销导游证；
按共同前提逐项核对前两项归属
-/
def check_d62a4ddcdbe3_35 : Rule :=
  ⟨"违反本条例规定的下列行为，按照以下规定予以处罚", .member, "违反本条例第十九条第二款规定，从事旅游经营活动的网络交易经营者未在其网站首页显著位置持续公示经营者营业执照信息、与其经营业务有关的行政许可信息或者上述信息的电子链接标识的，由市场监督管理部门责令限期改正，可以处1万元以下的罚款", "违反本条例第二十一条第一项规定，旅行社未经旅游者同意，擅自变更旅游行程安排严重损害旅游者权益的或者擅自转团、并团的，由旅游行政主管部门责令改正，处3万元以上30万元以下罚款，并责令停业整顿；造成旅游者滞留等严重后果的，依法吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处2000元以上2万元以下罚款，并暂扣或者吊销导游证"⟩
theorem rule_d62a4ddcdbe3_35 (e : Evidence) (i : Position) :
    review check_d62a4ddcdbe3_35 e i = .listed ↔
    e.applies check_d62a4ddcdbe3_35 i (words check_d62a4ddcdbe3_35 i) = .yes ∧
    e.fact check_d62a4ddcdbe3_35 i (words check_d62a4ddcdbe3_35 i) = .yes :=
  positive_iff check_d62a4ddcdbe3_35 e i
example : tests check_d62a4ddcdbe3_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
