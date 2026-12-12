import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第二十二条（节选）　已建立住宅专项维修资金账户的老旧住宅小区，可以使用住宅专项维修资金加装电梯，
可选办理方式
-/
def check_28d1f0f418bf_22 : Rule := ⟨"已建立住宅专项维修资金账户的老旧住宅小区，", none, none, .method, "使用", "住宅专项维修资金加装电梯"⟩
theorem rule_28d1f0f418bf_22 (e : Evidence) (c : Claim) :
    review check_28d1f0f418bf_22 e c = .supported ↔ supported check_28d1f0f418bf_22 e c :=
  supported_iff check_28d1f0f418bf_22 e c
example : tests check_28d1f0f418bf_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_88a1a68cbcbc_29 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_88a1a68cbcbc_29 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_29 e c = .supported ↔ supported check_88a1a68cbcbc_29 e c :=
  supported_iff check_88a1a68cbcbc_29 e c
example : tests check_88a1a68cbcbc_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十一条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_88a1a68cbcbc_31 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_88a1a68cbcbc_31 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_31 e c = .supported ↔ supported check_88a1a68cbcbc_31 e c :=
  supported_iff check_88a1a68cbcbc_31 e c
example : tests check_88a1a68cbcbc_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_88a1a68cbcbc_51 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_88a1a68cbcbc_51 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_51 e c = .supported ↔ supported check_88a1a68cbcbc_51 e c :=
  supported_iff check_88a1a68cbcbc_51 e c
example : tests check_88a1a68cbcbc_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_88a1a68cbcbc_53 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_88a1a68cbcbc_53 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_53 e c = .supported ↔ supported check_88a1a68cbcbc_53 e c :=
  supported_iff check_88a1a68cbcbc_53 e c
example : tests check_88a1a68cbcbc_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十四条（节选）　有关专门委员会、常务委员会有关工作机构可以适时组织对有关法规或者法规中的有关规定进行立法后评估，
可选组织及规划
-/
def check_88a1a68cbcbc_54 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构", none, some "适时", .organization, "组织", "对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_88a1a68cbcbc_54 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_54 e c = .supported ↔ supported check_88a1a68cbcbc_54 e c :=
  supported_iff check_88a1a68cbcbc_54 e c
example : tests check_88a1a68cbcbc_54 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第十九条（节选）　公众聚集场所和投入使用超过十五年的电梯，电梯使用单位可以根据电梯运行的实际状况，委托维护保养单位增加维护保养频次和维护保养项目。
可选委托、授权及邀请
-/
def check_5b0652b90ba5_19 : Rule := ⟨"公众聚集场所和投入使用超过十五年的电梯，电梯使用单位", none, some "根据电梯运行的实际状况", .entrust, "委托", "维护保养单位增加维护保养频次和维护保养项目"⟩
theorem rule_5b0652b90ba5_19 (e : Evidence) (c : Claim) :
    review check_5b0652b90ba5_19 e c = .supported ↔ supported check_5b0652b90ba5_19 e c :=
  supported_iff check_5b0652b90ba5_19 e c
example : tests check_5b0652b90ba5_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第三十三条（节选）　协商不成的，可以申请供热行政主管部门调解，
可选申请及提议
-/
def check_574e8e95fe28_33 : Rule := ⟨"协商不成的，", none, none, .request, "申请", "供热行政主管部门调解"⟩
theorem rule_574e8e95fe28_33 (e : Evidence) (c : Claim) :
    review check_574e8e95fe28_33 e c = .supported ↔ supported check_574e8e95fe28_33 e c :=
  supported_iff check_574e8e95fe28_33 e c
example : tests check_574e8e95fe28_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
