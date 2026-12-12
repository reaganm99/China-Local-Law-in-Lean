import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第八条（节选）　单位和个人进行发明创造，引进、实施专利技术符合条件的，可以申请专利扶持资金。
可选申请及提议
-/
def check_511dfeb2afa4_8 : Rule := ⟨"单位和个人进行发明创造，引进、实施专利技术符合条件的，", none, none, .request, "申请", "专利扶持资金"⟩
theorem rule_511dfeb2afa4_8 (e : Evidence) (c : Claim) :
    review check_511dfeb2afa4_8 e c = .supported ↔ supported check_511dfeb2afa4_8 e c :=
  supported_iff check_511dfeb2afa4_8 e c
example : tests check_511dfeb2afa4_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十一条（节选）　市人民代表大会专门委员会或者常务委员会有关工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_3cb1c0258161_21 : Rule := ⟨"市人民代表大会专门委员会或者常务委员会有关工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_3cb1c0258161_21 (e : Evidence) (c : Claim) :
    review check_3cb1c0258161_21 e c = .supported ↔ supported check_3cb1c0258161_21 e c :=
  supported_iff check_3cb1c0258161_21 e c
example : tests check_3cb1c0258161_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3cb1c0258161_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3cb1c0258161_25 (e : Evidence) (c : Claim) :
    review check_3cb1c0258161_25 e c = .supported ↔ supported check_3cb1c0258161_25 e c :=
  supported_iff check_3cb1c0258161_25 e c
example : tests check_3cb1c0258161_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_3cb1c0258161_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_3cb1c0258161_27 (e : Evidence) (c : Claim) :
    review check_3cb1c0258161_27 e c = .supported ↔ supported check_3cb1c0258161_27 e c :=
  supported_iff check_3cb1c0258161_27 e c
example : tests check_3cb1c0258161_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十一条（节选）　有关专门委员会或者常务委员会有关工作机构审查地方性法规案时，可以邀请法制委员会及其他专门委员会的成员列席会议，
可选委托、授权及邀请
-/
def check_3cb1c0258161_31 : Rule := ⟨"有关专门委员会或者常务委员会有关工作机构审查地方性法规案时，", none, none, .entrust, "邀请", "法制委员会及其他专门委员会的成员列席会议"⟩
theorem rule_3cb1c0258161_31 (e : Evidence) (c : Claim) :
    review check_3cb1c0258161_31 e c = .supported ↔ supported check_3cb1c0258161_31 e c :=
  supported_iff check_3cb1c0258161_31 e c
example : tests check_3cb1c0258161_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等有关重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_3cb1c0258161_46 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等有关重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_3cb1c0258161_46 (e : Evidence) (c : Claim) :
    review check_3cb1c0258161_46 e c = .supported ↔ supported check_3cb1c0258161_46 e c :=
  supported_iff check_3cb1c0258161_46 e c
example : tests check_3cb1c0258161_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_3cb1c0258161_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3cb1c0258161_48 (e : Evidence) (c : Claim) :
    review check_3cb1c0258161_48 e c = .supported ↔ supported check_3cb1c0258161_48 e c :=
  supported_iff check_3cb1c0258161_48 e c
example : tests check_3cb1c0258161_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十五条（节选）　本市的全国人民代表大会代表、自治区人民代表大会代表，可以列席市人民代表大会会议；
可选议事与提交程序
-/
def check_d46332588422_25 : Rule := ⟨"本市的全国人民代表大会代表、自治区人民代表大会代表，", none, none, .convene, "列席", "市人民代表大会会议"⟩
theorem rule_d46332588422_25 (e : Evidence) (c : Claim) :
    review check_d46332588422_25 e c = .supported ↔ supported check_d46332588422_25 e c :=
  supported_iff check_d46332588422_25 e c
example : tests check_d46332588422_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十一条（节选）　市人民代表大会运用现代信息技术，推进会议文件资料电子化，可以采用网络视频等方式为代表履职提供便利和服务。
可选办理方式
-/
def check_d46332588422_31 : Rule := ⟨"市人民代表大会运用现代信息技术，推进会议文件资料电子化，", none, none, .method, "采用", "网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_d46332588422_31 (e : Evidence) (c : Claim) :
    review check_d46332588422_31 e c = .supported ↔ supported check_d46332588422_31 e c :=
  supported_iff check_d46332588422_31 e c
example : tests check_d46332588422_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十四条（节选）　对涉及重大问题的质询案，由主席团决定，可以授权市人民代表大会常务委员会进一步调查研究，
可选委托、授权及邀请
-/
def check_d46332588422_64 : Rule := ⟨"对涉及重大问题的质询案，由主席团决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会进一步调查研究"⟩
theorem rule_d46332588422_64 (e : Evidence) (c : Claim) :
    review check_d46332588422_64 e c = .supported ↔ supported check_d46332588422_64 e c :=
  supported_iff check_d46332588422_64 e c
example : tests check_d46332588422_64 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第三十三条（节选）　劳动者与用人单位因工资支付发生争议的，可以协商解决，
可选办理方式
-/
def check_14d503fd401a_33 : Rule := ⟨"劳动者与用人单位因工资支付发生争议的，", none, none, .method, "协商", "解决"⟩
theorem rule_14d503fd401a_33 (e : Evidence) (c : Claim) :
    review check_14d503fd401a_33 e c = .supported ↔ supported check_14d503fd401a_33 e c :=
  supported_iff check_14d503fd401a_33 e c
example : tests check_14d503fd401a_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十二条（节选）　经科学论证，在确保主要保护对象安全和不损害生态功能的前提下，可以实行季节性差别管控措施。
可选办理方式
-/
def check_f60b14a063bb_12 : Rule := ⟨"经科学论证，在确保主要保护对象安全和不损害生态功能的前提下，", none, none, .method, "实行", "季节性差别管控措施"⟩
theorem rule_f60b14a063bb_12 (e : Evidence) (c : Claim) :
    review check_f60b14a063bb_12 e c = .supported ↔ supported check_f60b14a063bb_12 e c :=
  supported_iff check_f60b14a063bb_12 e c
example : tests check_f60b14a063bb_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十四条（节选）　纳入城市更新项目库的项目，可以依照相关规定申请享受行政事业性收费减免和审批、规划、土地、资金等方面的支持保障政策。
可选申请及提议
-/
def check_ece0151f5db6_14 : Rule := ⟨"纳入城市更新项目库的项目，", none, some "依照相关规定", .request, "申请", "享受行政事业性收费减免和审批、规划、土地、资金等方面的支持保障政策"⟩
theorem rule_ece0151f5db6_14 (e : Evidence) (c : Claim) :
    review check_ece0151f5db6_14 e c = .supported ↔ supported check_ece0151f5db6_14 e c :=
  supported_iff check_ece0151f5db6_14 e c
example : tests check_ece0151f5db6_14 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十四条（节选）　无法通过保护利用、改造提升方式满足更新需求的建筑，可以通过自主更新、不动产权益转让归集、征收补偿等方式拆除新建。
可选办理方式
-/
def check_ece0151f5db6_24 : Rule := ⟨"无法通过保护利用、改造提升方式满足更新需求的建筑，", none, none, .method, "通过", "自主更新、不动产权益转让归集、征收补偿等方式拆除新建"⟩
theorem rule_ece0151f5db6_24 (e : Evidence) (c : Claim) :
    review check_ece0151f5db6_24 e c = .supported ↔ supported check_ece0151f5db6_24 e c :=
  supported_iff check_ece0151f5db6_24 e c
example : tests check_ece0151f5db6_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十七条（节选）　志愿者参加志愿服务活动所支出的交通、食宿等费用，志愿服务组织可以给予适当的补贴。
可选办理方式
-/
def check_194f17f0e88d_27 : Rule := ⟨"志愿者参加志愿服务活动所支出的交通、食宿等费用，志愿服务组织", none, none, .method, "给予", "适当的补贴"⟩
theorem rule_194f17f0e88d_27 (e : Evidence) (c : Claim) :
    review check_194f17f0e88d_27 e c = .supported ↔ supported check_194f17f0e88d_27 e c :=
  supported_iff check_194f17f0e88d_27 e c
example : tests check_194f17f0e88d_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十八条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以协商解决，
可选办理方式
-/
def check_194f17f0e88d_38 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", none, none, .method, "协商", "解决"⟩
theorem rule_194f17f0e88d_38 (e : Evidence) (c : Claim) :
    review check_194f17f0e88d_38 e c = .supported ↔ supported check_194f17f0e88d_38 e c :=
  supported_iff check_194f17f0e88d_38 e c
example : tests check_194f17f0e88d_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十条（节选）　地处偏远、没有利用单位的长城段落，长城所在地旗县区人民政府文物主管部门可以按照长城保护需要，聘请一定数量的长城保护员对长城进行巡查、看护。
可选委托、授权及邀请
-/
def check_ba4ec63e8bdc_20 : Rule := ⟨"地处偏远、没有利用单位的长城段落，长城所在地旗县区人民政府文物主管部门", none, some "按照长城保护需要", .entrust, "聘请", "一定数量的长城保护员对长城进行巡查、看护"⟩
theorem rule_ba4ec63e8bdc_20 (e : Evidence) (c : Claim) :
    review check_ba4ec63e8bdc_20 e c = .supported ↔ supported check_ba4ec63e8bdc_20 e c :=
  supported_iff check_ba4ec63e8bdc_20 e c
example : tests check_ba4ec63e8bdc_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
