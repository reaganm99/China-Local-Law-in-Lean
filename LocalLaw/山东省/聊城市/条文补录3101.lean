import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第十二条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_8cc1596624e5_12 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_8cc1596624e5_12 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_12 e c = .supported ↔ supported check_8cc1596624e5_12 e c :=
  supported_iff check_8cc1596624e5_12 e c
example : tests check_8cc1596624e5_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_8cc1596624e5_13 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_8cc1596624e5_13 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_13 e c = .supported ↔ supported check_8cc1596624e5_13 e c :=
  supported_iff check_8cc1596624e5_13 e c
example : tests check_8cc1596624e5_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8cc1596624e5_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8cc1596624e5_18 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_18 e c = .supported ↔ supported check_8cc1596624e5_18 e c :=
  supported_iff check_8cc1596624e5_18 e c
example : tests check_8cc1596624e5_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8cc1596624e5_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8cc1596624e5_20 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_20 e c = .supported ↔ supported check_8cc1596624e5_20 e c :=
  supported_iff check_8cc1596624e5_20 e c
example : tests check_8cc1596624e5_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十六条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_8cc1596624e5_26 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_8cc1596624e5_26 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_26 e c = .supported ↔ supported check_8cc1596624e5_26 e c :=
  supported_iff check_8cc1596624e5_26 e c
example : tests check_8cc1596624e5_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8cc1596624e5_40 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8cc1596624e5_40 (e : Evidence) (c : Claim) :
    review check_8cc1596624e5_40 e c = .supported ↔ supported check_8cc1596624e5_40 e c :=
  supported_iff check_8cc1596624e5_40 e c
example : tests check_8cc1596624e5_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第八条（节选）　城乡社区常住人口一千人左右或者住户三百户至五百户设置一个网格，行政村可以设置一个或者多个网格。
可选组织及规划
-/
def check_2e5a840703cc_8 : Rule := ⟨"城乡社区常住人口一千人左右或者住户三百户至五百户设置一个网格，行政村", none, none, .organization, "设置", "一个或者多个网格"⟩
theorem rule_2e5a840703cc_8 (e : Evidence) (c : Claim) :
    review check_2e5a840703cc_8 e c = .supported ↔ supported check_2e5a840703cc_8 e c :=
  supported_iff check_2e5a840703cc_8 e c
example : tests check_2e5a840703cc_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十七条（节选）　对破坏大运河文化遗产本体及周边生态环境、损害国家或者社会公共利益的行为，市、县（市、区）人民检察院以及法律规定的有关组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_3f97e241c666_27 : Rule := ⟨"对破坏大运河文化遗产本体及周边生态环境、损害国家或者社会公共利益的行为，市、县（市、区）人民检察院以及法律规定的有关组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_3f97e241c666_27 (e : Evidence) (c : Claim) :
    review check_3f97e241c666_27 e c = .supported ↔ supported check_3f97e241c666_27 e c :=
  supported_iff check_3f97e241c666_27 e c
example : tests check_3f97e241c666_27 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十五条（节选）　旧住宅区可以采取招标的方式选聘物业服务人，
可选办理方式
-/
def check_1d5ed61d42c6_55 : Rule := ⟨"旧住宅区", none, none, .method, "采取", "招标的方式选聘物业服务人"⟩
theorem rule_1d5ed61d42c6_55 (e : Evidence) (c : Claim) :
    review check_1d5ed61d42c6_55 e c = .supported ↔ supported check_1d5ed61d42c6_55 e c :=
  supported_iff check_1d5ed61d42c6_55 e c
example : tests check_1d5ed61d42c6_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
