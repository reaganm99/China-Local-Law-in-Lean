import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第五十条（节选）　市人民政府和市12345热线主管机关可以根据本条例，结合工作实际，制定具体落实措施。
可选行为记录
-/
def check_1880feb9a82f_50 : Rule :=
  ⟨"市人民政府和市12345热线主管机关", "根据本条例，结合工作实际，制定具体落实措施", .ordinary⟩
theorem rule_1880feb9a82f_50 (e : Evidence) :
    (review check_1880feb9a82f_50 e = success check_1880feb9a82f_50.mode ↔
      e.scope check_1880feb9a82f_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1880feb9a82f_50 e = .yes ∧ e.actionRecord check_1880feb9a82f_50.action = .yes) ∧
    (review check_1880feb9a82f_50 e = .unused ↔
      e.scope check_1880feb9a82f_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1880feb9a82f_50 e, unused_iff check_1880feb9a82f_50 e⟩
example : tests check_1880feb9a82f_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第十五条（节选）　农村土地承包经营权可以在依法、自愿、有偿的原则下进行流转。
可选行为记录
-/
def check_0ddfff664a6d_15 : Rule :=
  ⟨"农村土地承包经营权", "在依法、自愿、有偿的原则下进行流转", .ordinary⟩
theorem rule_0ddfff664a6d_15 (e : Evidence) :
    (review check_0ddfff664a6d_15 e = success check_0ddfff664a6d_15.mode ↔
      e.scope check_0ddfff664a6d_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0ddfff664a6d_15 e = .yes ∧ e.actionRecord check_0ddfff664a6d_15.action = .yes) ∧
    (review check_0ddfff664a6d_15 e = .unused ↔
      e.scope check_0ddfff664a6d_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0ddfff664a6d_15 e, unused_iff check_0ddfff664a6d_15 e⟩
example : tests check_0ddfff664a6d_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十九条（节选）　法规议案经常委会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会进一步审议或者交有关专门委员会或者常委会工作机构进行研究。
暂缓表决记录
-/
def check_f42f8f9dbd44_39 : Rule :=
  ⟨"法规议案经常委会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会进一步审议或者交有关专门委员会或者常委会工作机构进行研究", .deferVote⟩
theorem rule_f42f8f9dbd44_39 (e : Evidence) :
    (review check_f42f8f9dbd44_39 e = success check_f42f8f9dbd44_39.mode ↔
      e.scope check_f42f8f9dbd44_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f42f8f9dbd44_39 e = .yes ∧ e.actionRecord check_f42f8f9dbd44_39.action = .yes) ∧
    (review check_f42f8f9dbd44_39 e = .unused ↔
      e.scope check_f42f8f9dbd44_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f42f8f9dbd44_39 e, unused_iff check_f42f8f9dbd44_39 e⟩
example : tests check_f42f8f9dbd44_39 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第三十一条（节选）　房地产抵押后，该抵押房地产的价值大于所担保债权的余额部分，可以再次抵押。
可选行为记录
-/
def check_988c0010ec3c_31 : Rule :=
  ⟨"房地产抵押后，该抵押房地产的价值大于所担保债权的余额部分，", "再次抵押", .ordinary⟩
theorem rule_988c0010ec3c_31 (e : Evidence) :
    (review check_988c0010ec3c_31 e = success check_988c0010ec3c_31.mode ↔
      e.scope check_988c0010ec3c_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_988c0010ec3c_31 e = .yes ∧ e.actionRecord check_988c0010ec3c_31.action = .yes) ∧
    (review check_988c0010ec3c_31 e = .unused ↔
      e.scope check_988c0010ec3c_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_988c0010ec3c_31 e, unused_iff check_988c0010ec3c_31 e⟩
example : tests check_988c0010ec3c_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十五条（节选）　国有博物馆、纪念馆和文物管理单位根据需要可以向社会征集文物，充实文物藏品。
可选行为记录
-/
def check_c63d367dcba8_15 : Rule :=
  ⟨"国有博物馆、纪念馆和文物管理单位根据需要", "向社会征集文物，充实文物藏品", .ordinary⟩
theorem rule_c63d367dcba8_15 (e : Evidence) :
    (review check_c63d367dcba8_15 e = success check_c63d367dcba8_15.mode ↔
      e.scope check_c63d367dcba8_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c63d367dcba8_15 e = .yes ∧ e.actionRecord check_c63d367dcba8_15.action = .yes) ∧
    (review check_c63d367dcba8_15 e = .unused ↔
      e.scope check_c63d367dcba8_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c63d367dcba8_15 e, unused_iff check_c63d367dcba8_15 e⟩
example : tests check_c63d367dcba8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第十七条（节选）　列席代表在协商期间具有建议权，可以在休会期间与正式代表交换意见。
可选行为记录
-/
def check_eebbfd0624f9_17 : Rule :=
  ⟨"列席代表在协商期间具有建议权，", "在休会期间与正式代表交换意见", .ordinary⟩
theorem rule_eebbfd0624f9_17 (e : Evidence) :
    (review check_eebbfd0624f9_17 e = success check_eebbfd0624f9_17.mode ↔
      e.scope check_eebbfd0624f9_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eebbfd0624f9_17 e = .yes ∧ e.actionRecord check_eebbfd0624f9_17.action = .yes) ∧
    (review check_eebbfd0624f9_17 e = .unused ↔
      e.scope check_eebbfd0624f9_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eebbfd0624f9_17 e, unused_iff check_eebbfd0624f9_17 e⟩
example : tests check_eebbfd0624f9_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
