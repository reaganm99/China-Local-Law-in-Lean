import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第八条（节选）　专门委员会和常务委员会立法工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_d3f3ca786257_8 : Rule := ⟨"专门委员会和常务委员会立法工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_d3f3ca786257_8 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_8 e c = .supported ↔ supported check_d3f3ca786257_8 e c :=
  supported_iff check_d3f3ca786257_8 e c
example : tests check_d3f3ca786257_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d3f3ca786257_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d3f3ca786257_13 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_13 e c = .supported ↔ supported check_d3f3ca786257_13 e c :=
  supported_iff check_d3f3ca786257_13 e c
example : tests check_d3f3ca786257_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d3f3ca786257_15 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d3f3ca786257_15 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_15 e c = .supported ↔ supported check_d3f3ca786257_15 e c :=
  supported_iff check_d3f3ca786257_15 e c
example : tests check_d3f3ca786257_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十一条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_d3f3ca786257_21 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_d3f3ca786257_21 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_21 e c = .supported ↔ supported check_d3f3ca786257_21 e c :=
  supported_iff check_d3f3ca786257_21 e c
example : tests check_d3f3ca786257_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_d3f3ca786257_32 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d3f3ca786257_32 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_32 e c = .supported ↔ supported check_d3f3ca786257_32 e c :=
  supported_iff check_d3f3ca786257_32 e c
example : tests check_d3f3ca786257_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十四条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d3f3ca786257_34 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d3f3ca786257_34 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_34 e c = .supported ↔ supported check_d3f3ca786257_34 e c :=
  supported_iff check_d3f3ca786257_34 e c
example : tests check_d3f3ca786257_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十二条（节选）　听证机构根据需要可以邀请法规案提出单位的代表、有利害关系的单位的代表或者有关专家、学者作为听证陈述人参加听证会。
可选委托、授权及邀请
-/
def check_159bd244cdb1_12 : Rule := ⟨"听证机构根据需要", none, none, .entrust, "邀请", "法规案提出单位的代表、有利害关系的单位的代表或者有关专家、学者作为听证陈述人参加听证会"⟩
theorem rule_159bd244cdb1_12 (e : Evidence) (c : Claim) :
    review check_159bd244cdb1_12 e c = .supported ↔ supported check_159bd244cdb1_12 e c :=
  supported_iff check_159bd244cdb1_12 e c
example : tests check_159bd244cdb1_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十五条（节选）　听证会可以设立说明席。
可选组织及规划
-/
def check_159bd244cdb1_15 : Rule := ⟨"听证会", none, none, .organization, "设立", "说明席"⟩
theorem rule_159bd244cdb1_15 (e : Evidence) (c : Claim) :
    review check_159bd244cdb1_15 e c = .supported ↔ supported check_159bd244cdb1_15 e c :=
  supported_iff check_159bd244cdb1_15 e c
example : tests check_159bd244cdb1_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第三十二条（节选）　离本市市区较近的院校、较大医院、大中型企业及本市居民主要的休闲旅游点等往返市区人员集中的地方，市人民政府可以决定开通城市公共汽车。
可选决策程序
-/
def check_186f49e2f736_32 : Rule := ⟨"离本市市区较近的院校、较大医院、大中型企业及本市居民主要的休闲旅游点等往返市区人员集中的地方，市人民政府", none, none, .decision, "决定", "开通城市公共汽车"⟩
theorem rule_186f49e2f736_32 (e : Evidence) (c : Claim) :
    review check_186f49e2f736_32 e c = .supported ↔ supported check_186f49e2f736_32 e c :=
  supported_iff check_186f49e2f736_32 e c
example : tests check_186f49e2f736_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十八条（节选）　大围山区域内居民及其他主体可以依法利用农村民居、景观村镇、田园及民俗风情等生态、人文资源开展旅游经营活动。
可选办理方式
-/
def check_23dc8af0ed94_38 : Rule := ⟨"大围山区域内居民及其他主体", none, some "依法", .method, "利用", "农村民居、景观村镇、田园及民俗风情等生态、人文资源开展旅游经营活动"⟩
theorem rule_23dc8af0ed94_38 (e : Evidence) (c : Claim) :
    review check_23dc8af0ed94_38 e c = .supported ↔ supported check_23dc8af0ed94_38 e c :=
  supported_iff check_23dc8af0ed94_38 e c
example : tests check_23dc8af0ed94_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十四条（节选）　长沙市湘江库区内饮用水水源一级保护区以外可以开展旅游、水上体育运动等活动的水域，
可选组织及规划
-/
def check_4f541893adba_34 : Rule := ⟨"长沙市湘江库区内饮用水水源一级保护区以外", none, none, .organization, "开展", "旅游、水上体育运动等活动的水域"⟩
theorem rule_4f541893adba_34 (e : Evidence) (c : Claim) :
    review check_4f541893adba_34 e c = .supported ↔ supported check_4f541893adba_34 e c :=
  supported_iff check_4f541893adba_34 e c
example : tests check_4f541893adba_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十五条（节选）　市人民政府为了保障公共安全的需要，可以根据燃气发展和燃气管网建设情况，制定瓶装燃气的替代措施，
可选组织及规划
-/
def check_a17f0c8551a5_35 : Rule := ⟨"市人民政府为了保障公共安全的需要，", none, some "根据燃气发展和燃气管网建设情况", .organization, "制定", "瓶装燃气的替代措施"⟩
theorem rule_a17f0c8551a5_35 (e : Evidence) (c : Claim) :
    review check_a17f0c8551a5_35 e c = .supported ↔ supported check_a17f0c8551a5_35 e c :=
  supported_iff check_a17f0c8551a5_35 e c
example : tests check_a17f0c8551a5_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第五十一条（节选）　因发生重大故障或者不可抗力等原因导致本市生活垃圾处理设备设施停止作业的，三市可以开展生活垃圾处理协作。
可选组织及规划
-/
def check_9a13eacbc090_51 : Rule := ⟨"因发生重大故障或者不可抗力等原因导致本市生活垃圾处理设备设施停止作业的，三市", none, none, .organization, "开展", "生活垃圾处理协作"⟩
theorem rule_9a13eacbc090_51 (e : Evidence) (c : Claim) :
    review check_9a13eacbc090_51 e c = .supported ↔ supported check_9a13eacbc090_51 e c :=
  supported_iff check_9a13eacbc090_51 e c
example : tests check_9a13eacbc090_51 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
