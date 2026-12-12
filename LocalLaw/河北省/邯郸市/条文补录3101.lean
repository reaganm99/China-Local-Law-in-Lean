import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_578ea3df8164_21 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_578ea3df8164_21 (e : Evidence) (c : Claim) :
    review check_578ea3df8164_21 e c = .supported ↔ supported check_578ea3df8164_21 e c :=
  supported_iff check_578ea3df8164_21 e c
example : tests check_578ea3df8164_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_578ea3df8164_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_578ea3df8164_26 (e : Evidence) (c : Claim) :
    review check_578ea3df8164_26 e c = .supported ↔ supported check_578ea3df8164_26 e c :=
  supported_iff check_578ea3df8164_26 e c
example : tests check_578ea3df8164_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_578ea3df8164_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_578ea3df8164_27 (e : Evidence) (c : Claim) :
    review check_578ea3df8164_27 e c = .supported ↔ supported check_578ea3df8164_27 e c :=
  supported_iff check_578ea3df8164_27 e c
example : tests check_578ea3df8164_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四十一条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_578ea3df8164_41 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_578ea3df8164_41 (e : Evidence) (c : Claim) :
    review check_578ea3df8164_41 e c = .supported ↔ supported check_578ea3df8164_41 e c :=
  supported_iff check_578ea3df8164_41 e c
example : tests check_578ea3df8164_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十三条（节选）　经法定审批程序，新建城市公共汽车客运设施用地的地上地下空间，可以按照市场化原则实施土地综合开发；
可选办理方式
-/
def check_ff77a28c0f33_13 : Rule := ⟨"经法定审批程序，新建城市公共汽车客运设施用地的地上地下空间，", none, some "按照市场化原则", .method, "实施", "土地综合开发"⟩
theorem rule_ff77a28c0f33_13 (e : Evidence) (c : Claim) :
    review check_ff77a28c0f33_13 e c = .supported ↔ supported check_ff77a28c0f33_13 e c :=
  supported_iff check_ff77a28c0f33_13 e c
example : tests check_ff77a28c0f33_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十条（节选）　鼓励和支持农民调整农业结构发展城郊绿化，可以采取政府补助的办法建设经济林、生态林、公园、苗圃等公共绿地。
可选办理方式
-/
def check_1639ddf492bc_10 : Rule := ⟨"鼓励和支持农民调整农业结构发展城郊绿化，", none, none, .method, "采取", "政府补助的办法建设经济林、生态林、公园、苗圃等公共绿地"⟩
theorem rule_1639ddf492bc_10 (e : Evidence) (c : Claim) :
    review check_1639ddf492bc_10 e c = .supported ↔ supported check_1639ddf492bc_10 e c :=
  supported_iff check_1639ddf492bc_10 e c
example : tests check_1639ddf492bc_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第三十二条（节选）　市人民政府可以依据本条例的有关规定制定具体实施办法。
可选组织及规划
-/
def check_6a37607592b5_32 : Rule := ⟨"市人民政府", none, some "依据本条例的有关规定", .organization, "制定", "具体实施办法"⟩
theorem rule_6a37607592b5_32 (e : Evidence) (c : Claim) :
    review check_6a37607592b5_32 e c = .supported ↔ supported check_6a37607592b5_32 e c :=
  supported_iff check_6a37607592b5_32 e c
example : tests check_6a37607592b5_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二十五条（节选）　市、县级人民政府有关部门可以通过产业政策、资金扶持、土地要素保障以及特许经营、购买服务等多种方式鼓励、培育、扶持社会资本积极投入建筑垃圾利用项目，
可选办理方式
-/
def check_72e9a35c3025_25 : Rule := ⟨"市、县级人民政府有关部门", none, none, .method, "通过", "产业政策、资金扶持、土地要素保障以及特许经营、购买服务等多种方式鼓励、培育、扶持社会资本积极投入建筑垃圾利用项目"⟩
theorem rule_72e9a35c3025_25 (e : Evidence) (c : Claim) :
    review check_72e9a35c3025_25 e c = .supported ↔ supported check_72e9a35c3025_25 e c :=
  supported_iff check_72e9a35c3025_25 e c
example : tests check_72e9a35c3025_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第三条（节选）　各级人民政府设立的文物保管所、研究所、博物馆等文物事业单位，由同级文物行政管理部门管理，负责文物的保护、研究、宣传等业务工作，根据文物行政管理部门的委托可以进行文物行政管理工作。
可选办理方式
-/
def check_57bc783eebab_3 : Rule := ⟨"各级人民政府设立的文物保管所、研究所、博物馆等文物事业单位，由同级文物行政管理部门管理，负责文物的保护、研究、宣传等业务工作，根据文物行政管理部门的委托", none, none, .method, "进行", "文物行政管理工作"⟩
theorem rule_57bc783eebab_3 (e : Evidence) (c : Claim) :
    review check_57bc783eebab_3 e c = .supported ↔ supported check_57bc783eebab_3 e c :=
  supported_iff check_57bc783eebab_3 e c
example : tests check_57bc783eebab_3 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第六条（节选）　为适应企业的需求，可以采取工学结合、校企合作、校企一体等形式的人才培养模式。
可选办理方式
-/
def check_68c7473b2872_6 : Rule := ⟨"为适应企业的需求，", none, none, .method, "采取", "工学结合、校企合作、校企一体等形式的人才培养模式"⟩
theorem rule_68c7473b2872_6 (e : Evidence) (c : Claim) :
    review check_68c7473b2872_6 e c = .supported ↔ supported check_68c7473b2872_6 e c :=
  supported_iff check_68c7473b2872_6 e c
example : tests check_68c7473b2872_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
