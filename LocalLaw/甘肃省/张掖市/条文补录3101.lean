import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十三条（节选）　政府投资建设的公共停车场（库），可以通过招标、拍卖等方式确定经营管理权。
可选办理方式
-/
def check_36941edfa4e5_33 : Rule := ⟨"政府投资建设的公共停车场（库），", none, none, .method, "通过", "招标、拍卖等方式确定经营管理权"⟩
theorem rule_36941edfa4e5_33 (e : Evidence) (c : Claim) :
    review check_36941edfa4e5_33 e c = .supported ↔ supported check_36941edfa4e5_33 e c :=
  supported_iff check_36941edfa4e5_33 e c
example : tests check_36941edfa4e5_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十四条（节选）　机关、企业事业单位和住宅区的停车场（库）可以采取错时停放、有偿停车服务等方式向社会开放。
可选办理方式
-/
def check_36941edfa4e5_34 : Rule := ⟨"机关、企业事业单位和住宅区的停车场（库）", none, none, .method, "采取", "错时停放、有偿停车服务等方式向社会开放"⟩
theorem rule_36941edfa4e5_34 (e : Evidence) (c : Claim) :
    review check_36941edfa4e5_34 e c = .supported ↔ supported check_36941edfa4e5_34 e c :=
  supported_iff check_36941edfa4e5_34 e c
example : tests check_36941edfa4e5_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十四条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织在公共资源交易、市场准入、资质审核、公务员录用及调任、表彰评优以及其他需要依照法律、法规和国家有关规定查询社会信用信息的工作事项中可以进行信用信息查询。
可选办理方式
-/
def check_409d5a319aa2_34 : Rule := ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织在公共资源交易、市场准入、资质审核、公务员录用及调任、表彰评优以及其他需要依照法律、法规和国家有关规定查询社会信用信息的工作事项中", none, none, .method, "进行", "信用信息查询"⟩
theorem rule_409d5a319aa2_34 (e : Evidence) (c : Claim) :
    review check_409d5a319aa2_34 e c = .supported ↔ supported check_409d5a319aa2_34 e c :=
  supported_iff check_409d5a319aa2_34 e c
example : tests check_409d5a319aa2_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十九条（节选）　市发展改革部门会同行业主管部门，依据法律、法规和国家规定，可以编制市失信惩戒措施补充清单，
可选组织及规划
-/
def check_409d5a319aa2_39 : Rule := ⟨"市发展改革部门会同行业主管部门，依据法律、法规和国家规定，", none, none, .organization, "编制", "市失信惩戒措施补充清单"⟩
theorem rule_409d5a319aa2_39 (e : Evidence) (c : Claim) :
    review check_409d5a319aa2_39 e c = .supported ↔ supported check_409d5a319aa2_39 e c :=
  supported_iff check_409d5a319aa2_39 e c
example : tests check_409d5a319aa2_39 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0c81645cd16c_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由市人民代表大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_0c81645cd16c_28 (e : Evidence) (c : Claim) :
    review check_0c81645cd16c_28 e c = .supported ↔ supported check_0c81645cd16c_28 e c :=
  supported_iff check_0c81645cd16c_28 e c
example : tests check_0c81645cd16c_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十六条（节选）　法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_0c81645cd16c_36 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_0c81645cd16c_36 (e : Evidence) (c : Claim) :
    review check_0c81645cd16c_36 e c = .supported ↔ supported check_0c81645cd16c_36 e c :=
  supported_iff check_0c81645cd16c_36 e c
example : tests check_0c81645cd16c_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
