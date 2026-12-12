import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第十八条（节选）　社会资本投资建设的非营利性医疗设施可以享受与公立医疗设施相同的土地使用政策。
可选办理方式
-/
def check_2313719bf8cc_18 : Rule := ⟨"社会资本投资建设的非营利性医疗设施", none, none, .method, "享受", "与公立医疗设施相同的土地使用政策"⟩
theorem rule_2313719bf8cc_18 (e : Evidence) (c : Claim) :
    review check_2313719bf8cc_18 e c = .supported ↔ supported check_2313719bf8cc_18 e c :=
  supported_iff check_2313719bf8cc_18 e c
example : tests check_2313719bf8cc_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定，
可选决策程序
-/
def check_c00845561029_10 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定"⟩
theorem rule_c00845561029_10 (e : Evidence) (c : Claim) :
    review check_c00845561029_10 e c = .supported ↔ supported check_c00845561029_10 e c :=
  supported_iff check_c00845561029_10 e c
example : tests check_c00845561029_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构、办事机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_c00845561029_21 : Rule := ⟨"专门委员会和常务委员会工作机构、办事机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_c00845561029_21 (e : Evidence) (c : Claim) :
    review check_c00845561029_21 e c = .supported ↔ supported check_c00845561029_21 e c :=
  supported_iff check_c00845561029_21 e c
example : tests check_c00845561029_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c00845561029_27 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c00845561029_27 (e : Evidence) (c : Claim) :
    review check_c00845561029_27 e c = .supported ↔ supported check_c00845561029_27 e c :=
  supported_iff check_c00845561029_27 e c
example : tests check_c00845561029_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十九条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c00845561029_29 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_c00845561029_29 (e : Evidence) (c : Claim) :
    review check_c00845561029_29 e c = .supported ↔ supported check_c00845561029_29 e c :=
  supported_iff check_c00845561029_29 e c
example : tests check_c00845561029_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四十五条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_c00845561029_45 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_c00845561029_45 (e : Evidence) (c : Claim) :
    review check_c00845561029_45 e c = .supported ↔ supported check_c00845561029_45 e c :=
  supported_iff check_c00845561029_45 e c
example : tests check_c00845561029_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十九条（节选）　使用城市公共供水的非住宅物业区域内供水设施按照权属划定管理维护责任，用户可以委托城市公共供水企业管理维护。
可选委托、授权及邀请
-/
def check_9ce0e58db64b_19 : Rule := ⟨"使用城市公共供水的非住宅物业区域内供水设施按照权属划定管理维护责任，用户", none, none, .entrust, "委托", "城市公共供水企业管理维护"⟩
theorem rule_9ce0e58db64b_19 (e : Evidence) (c : Claim) :
    review check_9ce0e58db64b_19 e c = .supported ↔ supported check_9ce0e58db64b_19 e c :=
  supported_iff check_9ce0e58db64b_19 e c
example : tests check_9ce0e58db64b_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第五十三条（节选）　市人民政府可以根据本条例有关规定制定实施办法。
可选组织及规划
-/
def check_1f60d6f30c91_53 : Rule := ⟨"市人民政府", none, some "根据本条例有关规定", .organization, "制定", "实施办法"⟩
theorem rule_1f60d6f30c91_53 (e : Evidence) (c : Claim) :
    review check_1f60d6f30c91_53 e c = .supported ↔ supported check_1f60d6f30c91_53 e c :=
  supported_iff check_1f60d6f30c91_53 e c
example : tests check_1f60d6f30c91_53 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十一条（节选）　在不改变用地主体的条件下，城市更新项目符合城市更新专项规划、控制性详细规划以及国家、省和本市支持的产业政策，在五年内可以实行按照原用途和土地权利类型使用土地的过渡期政策。
可选办理方式
-/
def check_acfc08276f16_31 : Rule := ⟨"在不改变用地主体的条件下，城市更新项目符合城市更新专项规划、控制性详细规划以及国家、省和本市支持的产业政策，在五年内", none, none, .method, "实行", "按照原用途和土地权利类型使用土地的过渡期政策"⟩
theorem rule_acfc08276f16_31 (e : Evidence) (c : Claim) :
    review check_acfc08276f16_31 e c = .supported ↔ supported check_acfc08276f16_31 e c :=
  supported_iff check_acfc08276f16_31 e c
example : tests check_acfc08276f16_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十条（节选）　危险房屋治理可以按照规定使用房屋专项维修资金、住房公积金，
可选办理方式
-/
def check_46296775661d_30 : Rule := ⟨"危险房屋治理", none, some "按照规定", .method, "使用", "房屋专项维修资金、住房公积金"⟩
theorem rule_46296775661d_30 (e : Evidence) (c : Claim) :
    review check_46296775661d_30 e c = .supported ↔ supported check_46296775661d_30 e c :=
  supported_iff check_46296775661d_30 e c
example : tests check_46296775661d_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十二条（节选）　少数民族比较集中的地区，可以建立少数民族公墓。
可选组织及规划
-/
def check_4793a41b5594_22 : Rule := ⟨"少数民族比较集中的地区，", none, none, .organization, "建立", "少数民族公墓"⟩
theorem rule_4793a41b5594_22 (e : Evidence) (c : Claim) :
    review check_4793a41b5594_22 e c = .supported ↔ supported check_4793a41b5594_22 e c :=
  supported_iff check_4793a41b5594_22 e c
example : tests check_4793a41b5594_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四十四条（节选）　因抢修管道燃气设施，确需损坏市政设施或者其他设施以及中断电力、通讯的，燃气企业可以采取必要的应急措施，
可选办理方式
-/
def check_c436ee3d9097_44 : Rule := ⟨"因抢修管道燃气设施，确需损坏市政设施或者其他设施以及中断电力、通讯的，燃气企业", none, none, .method, "采取", "必要的应急措施"⟩
theorem rule_c436ee3d9097_44 (e : Evidence) (c : Claim) :
    review check_c436ee3d9097_44 e c = .supported ↔ supported check_c436ee3d9097_44 e c :=
  supported_iff check_c436ee3d9097_44 e c
example : tests check_c436ee3d9097_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第三十六条（节选）　科学、教育方面的基金可以设立科普专项资金，
可选组织及规划
-/
def check_0ed205d25778_36 : Rule := ⟨"科学、教育方面的基金", none, none, .organization, "设立", "科普专项资金"⟩
theorem rule_0ed205d25778_36 (e : Evidence) (c : Claim) :
    review check_0ed205d25778_36 e c = .supported ↔ supported check_0ed205d25778_36 e c :=
  supported_iff check_0ed205d25778_36 e c
example : tests check_0ed205d25778_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二十二条（节选）　对集会地点和游行经过的个别地段，必要时主管机关可以决定实行交通管制。
可选决策程序
-/
def check_7acf1d803c0b_22 : Rule := ⟨"对集会地点和游行经过的个别地段，必要时主管机关", none, none, .decision, "决定", "实行交通管制"⟩
theorem rule_7acf1d803c0b_22 (e : Evidence) (c : Claim) :
    review check_7acf1d803c0b_22 e c = .supported ↔ supported check_7acf1d803c0b_22 e c :=
  supported_iff check_7acf1d803c0b_22 e c
example : tests check_7acf1d803c0b_22 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
