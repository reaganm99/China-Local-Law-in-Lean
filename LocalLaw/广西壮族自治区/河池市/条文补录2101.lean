import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第八条（节选）　县级以上人民政府可以根据文明行为促进工作需要，广泛征求社会公众意见，在规定范围内适时对重点治理的不文明行为作出调整，并向社会公布。
许可条件与依据
-/
def check_7d17ccbfc9fd_8 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据文明行为促进工作需要", "广泛征求社会公众意见，在规定范围内适时对重点治理的不文明行为作出调整，并向社会公布"⟩
theorem rule_7d17ccbfc9fd_8 (e : Evidence) :
    review check_7d17ccbfc9fd_8 e = .allowed ↔ established check_7d17ccbfc9fd_8 e :=
  established_iff check_7d17ccbfc9fd_8 e
example : tests check_7d17ccbfc9fd_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十三条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_905f717b5231_23 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_905f717b5231_23 (e : Evidence) :
    review check_905f717b5231_23 e = .allowed ↔ established check_905f717b5231_23 e :=
  established_iff check_905f717b5231_23 e
example : tests check_905f717b5231_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三十七条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_905f717b5231_37 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_905f717b5231_37 (e : Evidence) :
    review check_905f717b5231_37 e = .allowed ↔ established check_905f717b5231_37 e :=
  established_iff check_905f717b5231_37 e
example : tests check_905f717b5231_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十一条（节选）　根据需要，可以安排公民旁听。
许可条件与完整事项
-/
def check_905f717b5231_41 : Rule := ⟨.may, some "根据需要", none, .none, "安排公民旁听"⟩
theorem rule_905f717b5231_41 (e : Evidence) :
    review check_905f717b5231_41 e = .allowed ↔ established check_905f717b5231_41 e :=
  established_iff check_905f717b5231_41 e
example : tests check_905f717b5231_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六十二条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究，予以答复，并向主任会议报告。
许可条件与完整事项
-/
def check_905f717b5231_62 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "对地方性法规有关具体问题的询问进行研究，予以答复，并向主任会议报告"⟩
theorem rule_905f717b5231_62 (e : Evidence) :
    review check_905f717b5231_62 e = .allowed ↔ established check_905f717b5231_62 e :=
  established_iff check_905f717b5231_62 e
example : tests check_905f717b5231_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
