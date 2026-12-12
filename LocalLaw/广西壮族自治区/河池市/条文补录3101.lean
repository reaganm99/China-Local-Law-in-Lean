import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第九条（节选）　划定的保护区可以根据天然优质饮用水资源开采年限、水质状况以及供水变化等情况进行调整。
可选办理方式
-/
def check_74554da5cc20_9 : Rule := ⟨"划定的保护区", none, some "根据天然优质饮用水资源开采年限、水质状况以及供水变化等情况", .method, "进行", "调整"⟩
theorem rule_74554da5cc20_9 (e : Evidence) (c : Claim) :
    review check_74554da5cc20_9 e c = .supported ↔ supported check_74554da5cc20_9 e c :=
  supported_iff check_74554da5cc20_9 e c
example : tests check_74554da5cc20_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_905f717b5231_29 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_905f717b5231_29 (e : Evidence) (c : Claim) :
    review check_905f717b5231_29 e c = .supported ↔ supported check_905f717b5231_29 e c :=
  supported_iff check_905f717b5231_29 e c
example : tests check_905f717b5231_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三十一条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_905f717b5231_31 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_905f717b5231_31 (e : Evidence) (c : Claim) :
    review check_905f717b5231_31 e c = .supported ↔ supported check_905f717b5231_31 e c :=
  supported_iff check_905f717b5231_31 e c
example : tests check_905f717b5231_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三十九条（节选）　常务委员会会议审议法规案，根据需要，可以召开联组会议，
可选议事与提交程序
-/
def check_905f717b5231_39 : Rule := ⟨"常务委员会会议审议法规案，根据需要，", some "根据需要", none, .convene, "召开", "联组会议"⟩
theorem rule_905f717b5231_39 (e : Evidence) (c : Claim) :
    review check_905f717b5231_39 e c = .supported ↔ supported check_905f717b5231_39 e c :=
  supported_iff check_905f717b5231_39 e c
example : tests check_905f717b5231_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十六条（节选）　拟提请常务委员会会议审议通过的法规案，常务委员会法制工作机构可以组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_905f717b5231_46 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，常务委员会法制工作机构", none, none, .organization, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_905f717b5231_46 (e : Evidence) (c : Claim) :
    review check_905f717b5231_46 e c = .supported ↔ supported check_905f717b5231_46 e c :=
  supported_iff check_905f717b5231_46 e c
example : tests check_905f717b5231_46 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_905f717b5231_51 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_905f717b5231_51 (e : Evidence) (c : Claim) :
    review check_905f717b5231_51 e c = .supported ↔ supported check_905f717b5231_51 e c :=
  supported_iff check_905f717b5231_51 e c
example : tests check_905f717b5231_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十三条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大原则分歧意见搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_905f717b5231_53 : Rule := ⟨"列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大原则分歧意见搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_905f717b5231_53 (e : Evidence) (c : Claim) :
    review check_905f717b5231_53 e c = .supported ↔ supported check_905f717b5231_53 e c :=
  supported_iff check_905f717b5231_53 e c
example : tests check_905f717b5231_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六十八条（节选）　地方性法规实施满两年后，有关专门委员会、常务委员会工作机构可以组织对法规或者法规的有关规定进行立法后评估，
可选组织及规划
-/
def check_905f717b5231_68 : Rule := ⟨"地方性法规实施满两年后，有关专门委员会、常务委员会工作机构", none, none, .organization, "组织", "对法规或者法规的有关规定进行立法后评估"⟩
theorem rule_905f717b5231_68 (e : Evidence) (c : Claim) :
    review check_905f717b5231_68 e c = .supported ↔ supported check_905f717b5231_68 e c :=
  supported_iff check_905f717b5231_68 e c
example : tests check_905f717b5231_68 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第七十二条（节选）　立法调研、立法评估、法规清理等立法相关活动可以委托第三方进行。
可选委托、授权及邀请
-/
def check_905f717b5231_72 : Rule := ⟨"立法调研、立法评估、法规清理等立法相关活动", none, none, .entrust, "委托", "第三方进行"⟩
theorem rule_905f717b5231_72 (e : Evidence) (c : Claim) :
    review check_905f717b5231_72 e c = .supported ↔ supported check_905f717b5231_72 e c :=
  supported_iff check_905f717b5231_72 e c
example : tests check_905f717b5231_72 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
