import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第十二条（节选）　监委会职责：（一）组织对住房公积金决策和运作等情况的监督检查；（二）对受委托银行承办住房公积金金融业务进行监督检查；（三）公布住房公积金监督情况；（四）督促有关部门及时处理违反住房公积金管理规定的投诉、举报；（五）协调其他住房公积金监督部门对住房公积金管理的监督工作。
职责清单中适用项目的记录
-/
def check_1d3b17c1168b_12 : Rule :=
  ⟨"监委会职责：", .role, ["组织对住房公积金决策和运作等情况的监督检查", "对受委托银行承办住房公积金金融业务进行监督检查", "公布住房公积金监督情况", "督促有关部门及时处理违反住房公积金管理规定的投诉、举报", "协调其他住房公积金监督部门对住房公积金管理的监督工作"]⟩
theorem rule_1d3b17c1168b_12 (e : Evidence) :
    confirmed check_1d3b17c1168b_12 e = true ↔ e.sameCase = true ∧ e.common check_1d3b17c1168b_12.head = .yes ∧
      (∃ s ∈ check_1d3b17c1168b_12.items, matched check_1d3b17c1168b_12 e s = true) ∧
      (requiresAll check_1d3b17c1168b_12.mode = true → ∀ s ∈ check_1d3b17c1168b_12.items, accounted check_1d3b17c1168b_12 e s = true) :=
  confirmed_iff check_1d3b17c1168b_12 e
set_option maxRecDepth 4096 in
example : tests check_1d3b17c1168b_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第三十五条（节选）　对村民住宅建设中的下列事项，区县（市）人民政府、乡镇人民政府可以给予适当奖励或者补助：（一）申请拆旧异地新建住宅的村民，在承诺的限期内按期拆除旧宅或者完成复垦的；（二）主动申请放弃宅基地使用权的；（三）按照政府免费提供的住宅建筑设计图施工、严格遵循住宅建设用地标准和住宅建设规模、配套建设无害化卫生厕所、按照规定设置污水处理设施、实行生活垃圾分类处理的。
列举事项的分项归属
-/
def check_3b7e8ad42dc8_35 : Rule :=
  ⟨"对村民住宅建设中的下列事项，区县（市）人民政府、乡镇人民政府可以给予适当奖励或者补助：", .candidate, ["申请拆旧异地新建住宅的村民，在承诺的限期内按期拆除旧宅或者完成复垦的", "主动申请放弃宅基地使用权的", "按照政府免费提供的住宅建筑设计图施工、严格遵循住宅建设用地标准和住宅建设规模、配套建设无害化卫生厕所、按照规定设置污水处理设施、实行生活垃圾分类处理的"]⟩
theorem rule_3b7e8ad42dc8_35 (e : Evidence) :
    confirmed check_3b7e8ad42dc8_35 e = true ↔ e.sameCase = true ∧ e.common check_3b7e8ad42dc8_35.head = .yes ∧
      (∃ s ∈ check_3b7e8ad42dc8_35.items, matched check_3b7e8ad42dc8_35 e s = true) ∧
      (requiresAll check_3b7e8ad42dc8_35.mode = true → ∀ s ∈ check_3b7e8ad42dc8_35.items, accounted check_3b7e8ad42dc8_35 e s = true) :=
  confirmed_iff check_3b7e8ad42dc8_35 e
set_option maxRecDepth 4096 in
example : tests check_3b7e8ad42dc8_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十八条（节选）　城市公共供水企业和自建设施对外供水的企业符合以下条件方可从事供水经营活动：（一）市场监督管理部门登记注册；（二）依法取得卫生许可证；（三）法律、法规规定的其他条件。
列举事项的分项归属
-/
def check_d905177eea96_18 : Rule :=
  ⟨"城市公共供水企业和自建设施对外供水的企业符合以下条件方可从事供水经营活动：", .candidate, ["市场监督管理部门登记注册", "依法取得卫生许可证", "法律、法规规定的其他条件"]⟩
theorem rule_d905177eea96_18 (e : Evidence) :
    confirmed check_d905177eea96_18 e = true ↔ e.sameCase = true ∧ e.common check_d905177eea96_18.head = .yes ∧
      (∃ s ∈ check_d905177eea96_18.items, matched check_d905177eea96_18 e s = true) ∧
      (requiresAll check_d905177eea96_18.mode = true → ∀ s ∈ check_d905177eea96_18.items, accounted check_d905177eea96_18 e s = true) :=
  confirmed_iff check_d905177eea96_18 e
set_option maxRecDepth 4096 in
example : tests check_d905177eea96_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
