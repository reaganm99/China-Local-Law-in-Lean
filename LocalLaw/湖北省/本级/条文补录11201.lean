import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第十六条（节选）　省人民代表大会常务委员会工作机构，应当在对代表建议、批评和意见进行调查研究、综合分析以及征求相关方面意见的基础上，提出拟重点办理的代表建议、批评和意见，经常务委员会主任会议研究确定后，交有关机关、组织重点研究办理。
前一环节结束后的事项时序
-/
def check_b3036c6a0651_16 : Rule :=
  ⟨"省人民代表大会常务委员会工作机构，应当在对代表建议、批评和意见进行调查研究、综合分析以及征求相关方面意见的基础上，提出拟重点办理的代表建议、批评和意见，经常务委员会主任会议研究确定后", .done, "，交有关机关、组织重点研究办理"⟩
theorem rule_b3036c6a0651_16 (e : Evidence) :
    review check_b3036c6a0651_16 e = .inOrder ↔ e.scope check_b3036c6a0651_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b3036c6a0651_16.before = .yes ∧ requiredOutcome check_b3036c6a0651_16 e = .yes ∧
      e.secondRecorded check_b3036c6a0651_16.next = .yes ∧ ∃ i j, e.position check_b3036c6a0651_16.before = some i ∧
        e.position check_b3036c6a0651_16.next = some j ∧ i < j :=
  order_iff check_b3036c6a0651_16 e
set_option maxRecDepth 4096 in
example : tests check_b3036c6a0651_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十三条（节选）　拟提请省人民代表大会审议的法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后，决定提请省人民代表大会会议审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_52bf21deac90_23 : Rule :=
  ⟨"拟提请省人民代表大会审议的法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后", .done, "，决定提请省人民代表大会会议审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_52bf21deac90_23 (e : Evidence) :
    review check_52bf21deac90_23 e = .inOrder ↔ e.scope check_52bf21deac90_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_52bf21deac90_23.before = .yes ∧ requiredOutcome check_52bf21deac90_23 e = .yes ∧
      e.secondRecorded check_52bf21deac90_23.next = .yes ∧ ∃ i j, e.position check_52bf21deac90_23.before = some i ∧
        e.position check_52bf21deac90_23.next = some j ∧ i < j :=
  order_iff check_52bf21deac90_23 e
example : tests check_52bf21deac90_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第七条（节选）　重要议题经常委会党组会议研究同意后，提请主任会议决定。
经准许或通过后的事项时序
-/
def check_38997af1f283_7 : Rule :=
  ⟨"重要议题经常委会党组会议研究同意后", .positive, "，提请主任会议决定"⟩
theorem rule_38997af1f283_7 (e : Evidence) :
    review check_38997af1f283_7 e = .inOrder ↔ e.scope check_38997af1f283_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_38997af1f283_7.before = .yes ∧ requiredOutcome check_38997af1f283_7 e = .yes ∧
      e.secondRecorded check_38997af1f283_7.next = .yes ∧ ∃ i j, e.position check_38997af1f283_7.before = some i ∧
        e.position check_38997af1f283_7.next = some j ∧ i < j :=
  order_iff check_38997af1f283_7 e
example : tests check_38997af1f283_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第三十三条（节选）　市州人民政府每年年初制定本行政区域的农村五保供养标准，报省人民政府备案后公布执行。
前一环节结束后的事项时序
-/
def check_d1ef06c1e5ea_33 : Rule :=
  ⟨"市州人民政府每年年初制定本行政区域的农村五保供养标准，报省人民政府备案后", .done, "公布执行"⟩
theorem rule_d1ef06c1e5ea_33 (e : Evidence) :
    review check_d1ef06c1e5ea_33 e = .inOrder ↔ e.scope check_d1ef06c1e5ea_33.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d1ef06c1e5ea_33.before = .yes ∧ requiredOutcome check_d1ef06c1e5ea_33 e = .yes ∧
      e.secondRecorded check_d1ef06c1e5ea_33.next = .yes ∧ ∃ i j, e.position check_d1ef06c1e5ea_33.before = some i ∧
        e.position check_d1ef06c1e5ea_33.next = some j ∧ i < j :=
  order_iff check_d1ef06c1e5ea_33 e
example : tests check_d1ef06c1e5ea_33 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第七条（节选）　市、县土地管理部门依据省人民政府下达的房地产开发用地控制指标拟订年度出让土地使用权总面积方案，由城市规划、建设和房产管理部门签署意见并经本级人民政府审查同意后，报省人民政府批准，由省土地管理部门下达执行。
经准许或通过后的事项时序
-/
def check_fda55aeaff0f_7 : Rule :=
  ⟨"市、县土地管理部门依据省人民政府下达的房地产开发用地控制指标拟订年度出让土地使用权总面积方案，由城市规划、建设和房产管理部门签署意见并经本级人民政府审查同意后", .positive, "，报省人民政府批准，由省土地管理部门下达执行"⟩
theorem rule_fda55aeaff0f_7 (e : Evidence) :
    review check_fda55aeaff0f_7 e = .inOrder ↔ e.scope check_fda55aeaff0f_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fda55aeaff0f_7.before = .yes ∧ requiredOutcome check_fda55aeaff0f_7 e = .yes ∧
      e.secondRecorded check_fda55aeaff0f_7.next = .yes ∧ ∃ i j, e.position check_fda55aeaff0f_7.before = some i ∧
        e.position check_fda55aeaff0f_7.next = some j ∧ i < j :=
  order_iff check_fda55aeaff0f_7 e
example : tests check_fda55aeaff0f_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第八条（节选）　省人民政府水行政主管部门会同有关部门和有关市（州）人民政府依照国家流域综合规划和全省水资源综合规划，编制本省区域综合规划和省人民政府确认的重要江河、湖泊、水库以及跨市、州的流域综合规划、区域综合规划，报省人民政府批准后，报国务院水行政主管部门备案。
经准许或通过后的事项时序
-/
def check_516d8b90dda1_8 : Rule :=
  ⟨"省人民政府水行政主管部门会同有关部门和有关市（州）人民政府依照国家流域综合规划和全省水资源综合规划，编制本省区域综合规划和省人民政府确认的重要江河、湖泊、水库以及跨市、州的流域综合规划、区域综合规划，报省人民政府批准后", .positive, "，报国务院水行政主管部门备案"⟩
theorem rule_516d8b90dda1_8 (e : Evidence) :
    review check_516d8b90dda1_8 e = .inOrder ↔ e.scope check_516d8b90dda1_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_516d8b90dda1_8.before = .yes ∧ requiredOutcome check_516d8b90dda1_8 e = .yes ∧
      e.secondRecorded check_516d8b90dda1_8.next = .yes ∧ ∃ i j, e.position check_516d8b90dda1_8.before = some i ∧
        e.position check_516d8b90dda1_8.next = some j ∧ i < j :=
  order_iff check_516d8b90dda1_8 e
set_option maxRecDepth 4096 in
example : tests check_516d8b90dda1_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十九条（节选）　在本省行政区域内从事以测绘为目的的航空摄影与遥感活动，应当事先向省测绘行政主管部门提出申请，经审核并报有关部门审查批准后方可实施。
经准许或通过后的事项时序
-/
def check_ee0d4604dfa3_19 : Rule :=
  ⟨"在本省行政区域内从事以测绘为目的的航空摄影与遥感活动，应当事先向省测绘行政主管部门提出申请，经审核并报有关部门审查批准后", .positive, "方可实施"⟩
theorem rule_ee0d4604dfa3_19 (e : Evidence) :
    review check_ee0d4604dfa3_19 e = .inOrder ↔ e.scope check_ee0d4604dfa3_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ee0d4604dfa3_19.before = .yes ∧ requiredOutcome check_ee0d4604dfa3_19 e = .yes ∧
      e.secondRecorded check_ee0d4604dfa3_19.next = .yes ∧ ∃ i j, e.position check_ee0d4604dfa3_19.before = some i ∧
        e.position check_ee0d4604dfa3_19.next = some j ∧ i < j :=
  order_iff check_ee0d4604dfa3_19 e
example : tests check_ee0d4604dfa3_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十九条（节选）　采矿权人因故需中途歇业六个月以上的，应向原发证机关提出歇业申请，经审查同意后，办理歇业手续。
经准许或通过后的事项时序
-/
def check_5816917c217b_19 : Rule :=
  ⟨"采矿权人因故需中途歇业六个月以上的，应向原发证机关提出歇业申请，经审查同意后", .positive, "，办理歇业手续"⟩
theorem rule_5816917c217b_19 (e : Evidence) :
    review check_5816917c217b_19 e = .inOrder ↔ e.scope check_5816917c217b_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5816917c217b_19.before = .yes ∧ requiredOutcome check_5816917c217b_19 e = .yes ∧
      e.secondRecorded check_5816917c217b_19.next = .yes ∧ ∃ i j, e.position check_5816917c217b_19.before = some i ∧
        e.position check_5816917c217b_19.next = some j ∧ i < j :=
  order_iff check_5816917c217b_19 e
example : tests check_5816917c217b_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
