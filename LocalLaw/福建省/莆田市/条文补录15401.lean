import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十八条（节选）　中小学校、幼儿园建设资金按照下列渠道筹措：（一）财政拨款；（二）依法征收的教育费附加、地方教育附加；（三）土地出让收益的百分之十；（四）社会组织和个人的捐资或者投资；（五）开发建设单位纳入综合开发计划的建设资金；（六）法律、法规规定的其他渠道筹措的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_cd641ea89486_18 : Rule :=
  ⟨"中小学校、幼儿园建设资金按照下列渠道筹措：", .candidate, ["财政拨款", "依法征收的教育费附加、地方教育附加", "土地出让收益的百分之十", "社会组织和个人的捐资或者投资", "开发建设单位纳入综合开发计划的建设资金", "法律、法规规定的其他渠道筹措的资金"]⟩
theorem rule_cd641ea89486_18 (e : Evidence) :
    confirmed check_cd641ea89486_18 e = true ↔ e.sameCase = true ∧ e.common check_cd641ea89486_18.head = .yes ∧
      (∃ s ∈ check_cd641ea89486_18.items, matched check_cd641ea89486_18 e s = true) ∧
      (requiresAll check_cd641ea89486_18.mode = true → ∀ s ∈ check_cd641ea89486_18.items, accounted check_cd641ea89486_18 e s = true) :=
  confirmed_iff check_cd641ea89486_18 e
set_option maxRecDepth 4096 in
example : tests check_cd641ea89486_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第三条（节选）　下列与莆仙戏相关的具有历史、文学、艺术价值的传统文化表现形式、实物和场所，受本条例保护：（一）方言、唱腔、道白、音乐、传统表演艺术、舞台美术等；（二）代表性剧目、剧本、曲谱等；（三）乐器、服装、道具、脸谱、化妆原料等制作技艺；（四）文献档案、口述历史、影音资料、器具实物等；（五）建（构）筑物、遗迹、场所等；（六）演出规俗、观戏风俗等传统民俗；（七）其他需要保护的对象。
连续编号分项核对·列举事项的分项归属
-/
def check_17ec0f94fb37_3 : Rule :=
  ⟨"下列与莆仙戏相关的具有历史、文学、艺术价值的传统文化表现形式、实物和场所，受本条例保护：", .candidate, ["方言、唱腔、道白、音乐、传统表演艺术、舞台美术等", "代表性剧目、剧本、曲谱等", "乐器、服装、道具、脸谱、化妆原料等制作技艺", "文献档案、口述历史、影音资料、器具实物等", "建（构）筑物、遗迹、场所等", "演出规俗、观戏风俗等传统民俗", "其他需要保护的对象"]⟩
theorem rule_17ec0f94fb37_3 (e : Evidence) :
    confirmed check_17ec0f94fb37_3 e = true ↔ e.sameCase = true ∧ e.common check_17ec0f94fb37_3.head = .yes ∧
      (∃ s ∈ check_17ec0f94fb37_3.items, matched check_17ec0f94fb37_3 e s = true) ∧
      (requiresAll check_17ec0f94fb37_3.mode = true → ∀ s ∈ check_17ec0f94fb37_3.items, accounted check_17ec0f94fb37_3 e s = true) :=
  confirmed_iff check_17ec0f94fb37_3 e
set_option maxRecDepth 4096 in
example : tests check_17ec0f94fb37_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
