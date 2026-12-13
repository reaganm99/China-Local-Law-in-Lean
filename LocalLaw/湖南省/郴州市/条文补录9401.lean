import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第三十五条（节选）　场内经营者有使用不合格的计量器具和破坏计量器具的准确度以及掺杂、掺假、以假充真、以次充好等损害消费者权益行为的，由市场监督管理部门或者法律、法规规定的其他相关行政主管部门按照《中华人民共和国消费者权益保护法》等法律、法规的规定处理。
按明文援引核对办理
-/
def check_c4557adc36ee_35 : Rule :=
  ⟨"场内经营者有使用不合格的计量器具和破坏计量器具的准确度以及掺杂、掺假、以假充真、以次充好等损害消费者权益行为的，由市场监督管理部门或者法律、法规规定的其他相关行政主管部门", "按照", "《中华人民共和国消费者权益保护法》等法律、法规的规定", "处理", .direct⟩
theorem rule_c4557adc36ee_35 (e : Evidence) :
    review check_c4557adc36ee_35 e = success check_c4557adc36ee_35.mode ↔
    e.scope check_c4557adc36ee_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c4557adc36ee_35.authority = .yes ∧ e.version check_c4557adc36ee_35.authority = .yes ∧
    route check_c4557adc36ee_35 e = .yes ∧ e.performed check_c4557adc36ee_35.act = .yes ∧
    e.conformity check_c4557adc36ee_35.authority check_c4557adc36ee_35.act = .yes :=
  success_iff check_c4557adc36ee_35 e
example : tests check_c4557adc36ee_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第三十六条（节选）　相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由相应主管机关按照规定给予处理。
按明文援引核对办理
-/
def check_d2315485ce1c_36 : Rule :=
  ⟨"相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由相应主管机关", "按照", "规定", "给予处理", .direct⟩
theorem rule_d2315485ce1c_36 (e : Evidence) :
    review check_d2315485ce1c_36 e = success check_d2315485ce1c_36.mode ↔
    e.scope check_d2315485ce1c_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d2315485ce1c_36.authority = .yes ∧ e.version check_d2315485ce1c_36.authority = .yes ∧
    route check_d2315485ce1c_36 e = .yes ∧ e.performed check_d2315485ce1c_36.act = .yes ∧
    e.conformity check_d2315485ce1c_36.authority check_d2315485ce1c_36.act = .yes :=
  success_iff check_d2315485ce1c_36 e
example : tests check_d2315485ce1c_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
