import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_4fb05441b184_16 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_4fb05441b184_16 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_16 e c = .supported ↔ supported check_4fb05441b184_16 e c :=
  supported_iff check_4fb05441b184_16 e c
example : tests check_4fb05441b184_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_4fb05441b184_20 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_4fb05441b184_20 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_20 e c = .supported ↔ supported check_4fb05441b184_20 e c :=
  supported_iff check_4fb05441b184_20 e c
example : tests check_4fb05441b184_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_4fb05441b184_22 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_4fb05441b184_22 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_22 e c = .supported ↔ supported check_4fb05441b184_22 e c :=
  supported_iff check_4fb05441b184_22 e c
example : tests check_4fb05441b184_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十七条（节选）　必要时，常务委员会可以组织相关市人民代表大会代表跨原选举单位开展专题立法调研。
可选组织及规划
-/
def check_4fb05441b184_37 : Rule := ⟨"必要时，常务委员会", some "必要时", none, .organization, "组织", "相关市人民代表大会代表跨原选举单位开展专题立法调研"⟩
theorem rule_4fb05441b184_37 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_37 e c = .supported ↔ supported check_4fb05441b184_37 e c :=
  supported_iff check_4fb05441b184_37 e c
example : tests check_4fb05441b184_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_4fb05441b184_40 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_4fb05441b184_40 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_40 e c = .supported ↔ supported check_4fb05441b184_40 e c :=
  supported_iff check_4fb05441b184_40 e c
example : tests check_4fb05441b184_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十一条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_4fb05441b184_41 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_4fb05441b184_41 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_41 e c = .supported ↔ supported check_4fb05441b184_41 e c :=
  supported_iff check_4fb05441b184_41 e c
example : tests check_4fb05441b184_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十二条（节选）　对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_4fb05441b184_42 : Rule := ⟨"对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_4fb05441b184_42 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_42 e c = .supported ↔ supported check_4fb05441b184_42 e c :=
  supported_iff check_4fb05441b184_42 e c
example : tests check_4fb05441b184_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e
原文节选
第十四条（节选）　开展国防教育可以利用爱国主义教育基地和民兵、预备役训练中心（基地）、民兵活动室和职工之家等场所进行。
可选办理方式
-/
def check_2d0e696a0b54_14 : Rule := ⟨"开展国防教育", none, none, .method, "利用", "爱国主义教育基地和民兵、预备役训练中心（基地）、民兵活动室和职工之家等场所进行"⟩
theorem rule_2d0e696a0b54_14 (e : Evidence) (c : Claim) :
    review check_2d0e696a0b54_14 e c = .supported ↔ supported check_2d0e696a0b54_14 e c :=
  supported_iff check_2d0e696a0b54_14 e c
example : tests check_2d0e696a0b54_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十三条（节选）　供用热双方发生供热争议的，可以申请城市热力行政主管部门调解，
可选申请及提议
-/
def check_b5316fb27c78_33 : Rule := ⟨"供用热双方发生供热争议的，", none, none, .request, "申请", "城市热力行政主管部门调解"⟩
theorem rule_b5316fb27c78_33 (e : Evidence) (c : Claim) :
    review check_b5316fb27c78_33 e c = .supported ↔ supported check_b5316fb27c78_33 e c :=
  supported_iff check_b5316fb27c78_33 e c
example : tests check_b5316fb27c78_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十四条（节选）　业主大会决定收取机动车辆场地占用费的，场地占用费所得收益属于全体业主共有，业主委员会可以委托物业服务企业代为收取。
可选委托、授权及邀请
-/
def check_5a700e25ed78_44 : Rule := ⟨"业主大会决定收取机动车辆场地占用费的，场地占用费所得收益属于全体业主共有，业主委员会", none, none, .entrust, "委托", "物业服务企业代为收取"⟩
theorem rule_5a700e25ed78_44 (e : Evidence) (c : Claim) :
    review check_5a700e25ed78_44 e c = .supported ↔ supported check_5a700e25ed78_44 e c :=
  supported_iff check_5a700e25ed78_44 e c
example : tests check_5a700e25ed78_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十六条（节选）　旧住宅区可以实行专业管理、自行管理和社区管理等模式。
可选办理方式
-/
def check_5a700e25ed78_56 : Rule := ⟨"旧住宅区", none, none, .method, "实行", "专业管理、自行管理和社区管理等模式"⟩
theorem rule_5a700e25ed78_56 (e : Evidence) (c : Claim) :
    review check_5a700e25ed78_56 e c = .supported ↔ supported check_5a700e25ed78_56 e c :=
  supported_iff check_5a700e25ed78_56 e c
example : tests check_5a700e25ed78_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十五条（节选）　因自然灾害、突发事件等原因影响正常供水时，市人民政府可以采取限制用水措施，
可选办理方式
-/
def check_6ecc7719b904_25 : Rule := ⟨"因自然灾害、突发事件等原因影响正常供水时，市人民政府", none, none, .method, "采取", "限制用水措施"⟩
theorem rule_6ecc7719b904_25 (e : Evidence) (c : Claim) :
    review check_6ecc7719b904_25 e c = .supported ↔ supported check_6ecc7719b904_25 e c :=
  supported_iff check_6ecc7719b904_25 e c
example : tests check_6ecc7719b904_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
