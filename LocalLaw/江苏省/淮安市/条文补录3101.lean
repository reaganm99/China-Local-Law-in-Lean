import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第二十一条（节选）　对符合条件的市场主体，可以按照简易程序办理注销登记。
可选组织及规划
-/
def check_86e46b5115c1_21 : Rule := ⟨"对符合条件的市场主体，", none, some "按照简易程序", .organization, "办理", "注销登记"⟩
theorem rule_86e46b5115c1_21 (e : Evidence) (c : Claim) :
    review check_86e46b5115c1_21 e c = .supported ↔ supported check_86e46b5115c1_21 e c :=
  supported_iff check_86e46b5115c1_21 e c
example : tests check_86e46b5115c1_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六十六条（节选）　已建住宅物业管理区域内，经业主大会或者业主大会授权的业主委员会同意，可以通过改造、加装等方式建设充电设施。
可选办理方式
-/
def check_103ab5ba880e_66 : Rule := ⟨"已建住宅物业管理区域内，经业主大会或者业主大会授权的业主委员会同意，", none, none, .method, "通过", "改造、加装等方式建设充电设施"⟩
theorem rule_103ab5ba880e_66 (e : Evidence) (c : Claim) :
    review check_103ab5ba880e_66 e c = .supported ↔ supported check_103ab5ba880e_66 e c :=
  supported_iff check_103ab5ba880e_66 e c
example : tests check_103ab5ba880e_66 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十九条（节选）　专门委员会、常务委员会工作机构进行立法调研，可以邀请市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_979ba8366144_19 : Rule := ⟨"专门委员会、常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "市人民代表大会代表参加"⟩
theorem rule_979ba8366144_19 (e : Evidence) (c : Claim) :
    review check_979ba8366144_19 e c = .supported ↔ supported check_979ba8366144_19 e c :=
  supported_iff check_979ba8366144_19 e c
example : tests check_979ba8366144_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_979ba8366144_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_979ba8366144_24 (e : Evidence) (c : Claim) :
    review check_979ba8366144_24 e c = .supported ↔ supported check_979ba8366144_24 e c :=
  supported_iff check_979ba8366144_24 e c
example : tests check_979ba8366144_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十一条（节选）　有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_979ba8366144_31 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议"⟩
theorem rule_979ba8366144_31 (e : Evidence) (c : Claim) :
    review check_979ba8366144_31 e c = .supported ↔ supported check_979ba8366144_31 e c :=
  supported_iff check_979ba8366144_31 e c
example : tests check_979ba8366144_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_979ba8366144_44 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_979ba8366144_44 (e : Evidence) (c : Claim) :
    review check_979ba8366144_44 e c = .supported ↔ supported check_979ba8366144_44 e c :=
  supported_iff check_979ba8366144_44 e c
example : tests check_979ba8366144_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_979ba8366144_45 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_979ba8366144_45 (e : Evidence) (c : Claim) :
    review check_979ba8366144_45 e c = .supported ↔ supported check_979ba8366144_45 e c :=
  supported_iff check_979ba8366144_45 e c
example : tests check_979ba8366144_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_979ba8366144_46 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_979ba8366144_46 (e : Evidence) (c : Claim) :
    review check_979ba8366144_46 e c = .supported ↔ supported check_979ba8366144_46 e c :=
  supported_iff check_979ba8366144_46 e c
example : tests check_979ba8366144_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十八条（节选）　对污染大运河生态环境、破坏大运河文化遗产等损害社会公共利益的行为，法律规定的机关和有关社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_6d9eb4f7537e_38 : Rule := ⟨"对污染大运河生态环境、破坏大运河文化遗产等损害社会公共利益的行为，法律规定的机关和有关社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_6d9eb4f7537e_38 (e : Evidence) (c : Claim) :
    review check_6d9eb4f7537e_38 e c = .supported ↔ supported check_6d9eb4f7537e_38 e c :=
  supported_iff check_6d9eb4f7537e_38 e c
example : tests check_6d9eb4f7537e_38 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十二条（节选）　因自然灾害、城乡建设等原因造成一般不可移动文物本体不存或者损毁殆尽无法修复，有关单位或者个人可以提出拟撤销登记文物申请，
可选申请及提议
-/
def check_0cf3cf18efbb_32 : Rule := ⟨"因自然灾害、城乡建设等原因造成一般不可移动文物本体不存或者损毁殆尽无法修复，有关单位或者个人", none, none, .request, "提出", "拟撤销登记文物申请"⟩
theorem rule_0cf3cf18efbb_32 (e : Evidence) (c : Claim) :
    review check_0cf3cf18efbb_32 e c = .supported ↔ supported check_0cf3cf18efbb_32 e c :=
  supported_iff check_0cf3cf18efbb_32 e c
example : tests check_0cf3cf18efbb_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十八条（节选）　对古淮河、白马湖等生态特征典型、自然景观独特，适宜开展生态展示、科普教育、生态旅游等活动的湿地，可以根据保护需要申请设立自然公园。
可选申请及提议
-/
def check_bfc91567ae57_18 : Rule := ⟨"对古淮河、白马湖等生态特征典型、自然景观独特，适宜开展生态展示、科普教育、生态旅游等活动的湿地，", none, some "根据保护需要", .request, "申请", "设立自然公园"⟩
theorem rule_bfc91567ae57_18 (e : Evidence) (c : Claim) :
    review check_bfc91567ae57_18 e c = .supported ↔ supported check_bfc91567ae57_18 e c :=
  supported_iff check_bfc91567ae57_18 e c
example : tests check_bfc91567ae57_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
