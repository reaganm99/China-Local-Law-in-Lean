import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十八条（节选）　中小学校、幼儿园建设资金按照下列渠道筹措：（一）财政拨款；（二）社会组织和个人的捐资；（三）其他合法渠道。
连续编号分项核对·列举事项的分项归属
-/
def check_27540e950a77_18 : Rule :=
  ⟨"中小学校、幼儿园建设资金按照下列渠道筹措：", .candidate, ["财政拨款", "社会组织和个人的捐资", "其他合法渠道"]⟩
theorem rule_27540e950a77_18 (e : Evidence) :
    confirmed check_27540e950a77_18 e = true ↔ e.sameCase = true ∧ e.common check_27540e950a77_18.head = .yes ∧
      (∃ s ∈ check_27540e950a77_18.items, matched check_27540e950a77_18 e s = true) ∧
      (requiresAll check_27540e950a77_18.mode = true → ∀ s ∈ check_27540e950a77_18.items, accounted check_27540e950a77_18 e s = true) :=
  confirmed_iff check_27540e950a77_18 e
set_option maxRecDepth 4096 in
example : tests check_27540e950a77_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第三十二条（节选）　在本条例第九条明确的事项范围内，除应当由市人民代表大会制定地方性法规的以外，常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规的规定，需要根据本市的实际情况作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项；（三）除只能由法律规定的事项外，国家尚未制定法律、行政法规，根据本市实际，需要先行制定法规予以规范的事项；（四）市人民代表大会授权常务委员会作出规定的事项；（五）法律规定由常务委员会作出规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8197d3d17f94_32 : Rule :=
  ⟨"在本条例第九条明确的事项范围内，除应当由市人民代表大会制定地方性法规的以外，常务委员会可以就下列事项制定地方性法规：", .candidate, ["为执行法律、行政法规和本省地方性法规的规定，需要根据本市的实际情况作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项", "除只能由法律规定的事项外，国家尚未制定法律、行政法规，根据本市实际，需要先行制定法规予以规范的事项", "市人民代表大会授权常务委员会作出规定的事项", "法律规定由常务委员会作出规定的其他事项"]⟩
theorem rule_8197d3d17f94_32 (e : Evidence) :
    confirmed check_8197d3d17f94_32 e = true ↔ e.sameCase = true ∧ e.common check_8197d3d17f94_32.head = .yes ∧
      (∃ s ∈ check_8197d3d17f94_32.items, matched check_8197d3d17f94_32 e s = true) ∧
      (requiresAll check_8197d3d17f94_32.mode = true → ∀ s ∈ check_8197d3d17f94_32.items, accounted check_8197d3d17f94_32 e s = true) :=
  confirmed_iff check_8197d3d17f94_32 e
set_option maxRecDepth 4096 in
example : tests check_8197d3d17f94_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第十六条（节选）　城市建成区的裸露地面应当进行绿化，不具备绿化条件的应当硬化、透水铺装或者遮盖、固化，并采取洒水降尘等防尘措施，其责任主体按照下列规定确定：（一）单位管理范围内的土地，由所在单位负责；（二）居住区内的土地，由物业服务人负责；（三）市政道路、公共绿地、河道范围内的土地，由管理单位负责；（四）储备土地，由辖区县级人民政府、管委会负责；（五）闲置土地由土地所有权人、使用权人或者管理人负责；（六）其他区域土地，由所在地乡、镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_3577e14b683f_16 : Rule :=
  ⟨"城市建成区的裸露地面应当进行绿化，不具备绿化条件的应当硬化、透水铺装或者遮盖、固化，并采取洒水降尘等防尘措施，其责任主体按照下列规定确定：", .candidate, ["单位管理范围内的土地，由所在单位负责", "居住区内的土地，由物业服务人负责", "市政道路、公共绿地、河道范围内的土地，由管理单位负责", "储备土地，由辖区县级人民政府、管委会负责", "闲置土地由土地所有权人、使用权人或者管理人负责", "其他区域土地，由所在地乡、镇人民政府、街道办事处负责"]⟩
theorem rule_3577e14b683f_16 (e : Evidence) :
    confirmed check_3577e14b683f_16 e = true ↔ e.sameCase = true ∧ e.common check_3577e14b683f_16.head = .yes ∧
      (∃ s ∈ check_3577e14b683f_16.items, matched check_3577e14b683f_16 e s = true) ∧
      (requiresAll check_3577e14b683f_16.mode = true → ∀ s ∈ check_3577e14b683f_16.items, accounted check_3577e14b683f_16 e s = true) :=
  confirmed_iff check_3577e14b683f_16 e
set_option maxRecDepth 4096 in
example : tests check_3577e14b683f_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
