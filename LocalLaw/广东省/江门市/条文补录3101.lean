import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3fd52927ae36_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3fd52927ae36_32 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_32 e c = .supported ↔ supported check_3fd52927ae36_32 e c :=
  supported_iff check_3fd52927ae36_32 e c
example : tests check_3fd52927ae36_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_3fd52927ae36_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_3fd52927ae36_34 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_34 e c = .supported ↔ supported check_3fd52927ae36_34 e c :=
  supported_iff check_3fd52927ae36_34 e c
example : tests check_3fd52927ae36_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三十九条（节选）　有关的专门委员会审议或者常务委员会有关工作机构初步审查的时候，可以邀请其他专门委员会或者常务委员会其他工作机构的成员列席会议，
可选委托、授权及邀请
-/
def check_3fd52927ae36_39 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关工作机构初步审查的时候，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会其他工作机构的成员列席会议"⟩
theorem rule_3fd52927ae36_39 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_39 e c = .supported ↔ supported check_3fd52927ae36_39 e c :=
  supported_iff check_3fd52927ae36_39 e c
example : tests check_3fd52927ae36_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十八条（节选）　法制委员会审议地方性法规案时，可以邀请有关的专门委员会或者常务委员会工作机构的成员列席会议，
可选委托、授权及邀请
-/
def check_3fd52927ae36_48 : Rule := ⟨"法制委员会审议地方性法规案时，", none, none, .entrust, "邀请", "有关的专门委员会或者常务委员会工作机构的成员列席会议"⟩
theorem rule_3fd52927ae36_48 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_48 e c = .supported ↔ supported check_3fd52927ae36_48 e c :=
  supported_iff check_3fd52927ae36_48 e c
example : tests check_3fd52927ae36_48 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第五十八条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_3fd52927ae36_58 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_3fd52927ae36_58 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_58 e c = .supported ↔ supported check_3fd52927ae36_58 e c :=
  supported_iff check_3fd52927ae36_58 e c
example : tests check_3fd52927ae36_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第五十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_3fd52927ae36_59 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3fd52927ae36_59 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_59 e c = .supported ↔ supported check_3fd52927ae36_59 e c :=
  supported_iff check_3fd52927ae36_59 e c
example : tests check_3fd52927ae36_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_3fd52927ae36_60 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_3fd52927ae36_60 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_60 e c = .supported ↔ supported check_3fd52927ae36_60 e c :=
  supported_iff check_3fd52927ae36_60 e c
example : tests check_3fd52927ae36_60 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十四条（节选）　未实行物业管理的居民住宅区建筑外立面共有部位维护的费用，可以依法使用住宅专项维修资金；
可选办理方式
-/
def check_46c3ea00d35f_24 : Rule := ⟨"未实行物业管理的居民住宅区建筑外立面共有部位维护的费用，", none, some "依法", .method, "使用", "住宅专项维修资金"⟩
theorem rule_46c3ea00d35f_24 (e : Evidence) (c : Claim) :
    review check_46c3ea00d35f_24 e c = .supported ↔ supported check_46c3ea00d35f_24 e c :=
  supported_iff check_46c3ea00d35f_24 e c
example : tests check_46c3ea00d35f_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第十条（节选）　负有生态环境保护监督管理职责的部门及其他机关、社会组织、企业事业单位，可以通过提供法律咨询、提交书面意见、协助调查取证等方式支持有关组织依法提起环境公益诉讼。
可选办理方式
-/
def check_ed93aaefa81e_10 : Rule := ⟨"负有生态环境保护监督管理职责的部门及其他机关、社会组织、企业事业单位，", none, none, .method, "通过", "提供法律咨询、提交书面意见、协助调查取证等方式支持有关组织依法提起环境公益诉讼"⟩
theorem rule_ed93aaefa81e_10 (e : Evidence) (c : Claim) :
    review check_ed93aaefa81e_10 e c = .supported ↔ supported check_ed93aaefa81e_10 e c :=
  supported_iff check_ed93aaefa81e_10 e c
example : tests check_ed93aaefa81e_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第十七条（节选）　文物建筑、历史建筑、历史文化街区和历史风貌区内的建筑物或者其他经有关部门核定的有历史文化传承需要的建筑物，可以设置与其建筑风貌、历史文化特点相协调的特殊样式门楼牌。
可选组织及规划
-/
def check_27c11633c76a_17 : Rule := ⟨"文物建筑、历史建筑、历史文化街区和历史风貌区内的建筑物或者其他经有关部门核定的有历史文化传承需要的建筑物，", none, none, .organization, "设置", "与其建筑风貌、历史文化特点相协调的特殊样式门楼牌"⟩
theorem rule_27c11633c76a_17 (e : Evidence) (c : Claim) :
    review check_27c11633c76a_17 e c = .supported ↔ supported check_27c11633c76a_17 e c :=
  supported_iff check_27c11633c76a_17 e c
example : tests check_27c11633c76a_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
