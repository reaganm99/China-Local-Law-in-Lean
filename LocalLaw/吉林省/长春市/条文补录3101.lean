import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十七条（节选）　高等学校、科研院所科研人员离岗在本市创业或者在职创业、兼职从业可以享受本市相关创业政策、成果转化政策、人才支持政策。
可选办理方式
-/
def check_fd0676113048_17 : Rule := ⟨"高等学校、科研院所科研人员离岗在本市创业或者在职创业、兼职从业", none, none, .method, "享受", "本市相关创业政策、成果转化政策、人才支持政策"⟩
theorem rule_fd0676113048_17 (e : Evidence) (c : Claim) :
    review check_fd0676113048_17 e c = .supported ↔ supported check_fd0676113048_17 e c :=
  supported_iff check_fd0676113048_17 e c
example : tests check_fd0676113048_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三十四条（节选）　专门委员会根据工作需要，可以邀请市人民代表大会代表或者有关专家、学者参与同本委员会工作有关的问题进行调查研究和论证。
可选委托、授权及邀请
-/
def check_0aaffe2a5415_34 : Rule := ⟨"专门委员会根据工作需要，", none, none, .entrust, "邀请", "市人民代表大会代表或者有关专家、学者参与同本委员会工作有关的问题进行调查研究和论证"⟩
theorem rule_0aaffe2a5415_34 (e : Evidence) (c : Claim) :
    review check_0aaffe2a5415_34 e c = .supported ↔ supported check_0aaffe2a5415_34 e c :=
  supported_iff check_0aaffe2a5415_34 e c
example : tests check_0aaffe2a5415_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三十五条（节选）　专门委员会根据需要，可以要求市人民政府有关部门、市监察委员会、市中级人民法院、市人民检察院陪同视察或者进行专题调查研究。
可选申请及提议
-/
def check_0aaffe2a5415_35 : Rule := ⟨"专门委员会根据需要，", none, none, .request, "要求", "市人民政府有关部门、市监察委员会、市中级人民法院、市人民检察院陪同视察或者进行专题调查研究"⟩
theorem rule_0aaffe2a5415_35 (e : Evidence) (c : Claim) :
    review check_0aaffe2a5415_35 e c = .supported ↔ supported check_0aaffe2a5415_35 e c :=
  supported_iff check_0aaffe2a5415_35 e c
example : tests check_0aaffe2a5415_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第六条（节选）　主任可以委托一位副主任召集并主持会议。
可选委托、授权及邀请
-/
def check_9cd8f479527a_6 : Rule := ⟨"主任", none, none, .entrust, "委托", "一位副主任召集并主持会议"⟩
theorem rule_9cd8f479527a_6 (e : Evidence) (c : Claim) :
    review check_9cd8f479527a_6 e c = .supported ↔ supported check_9cd8f479527a_6 e c :=
  supported_iff check_9cd8f479527a_6 e c
example : tests check_9cd8f479527a_6 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十三条（节选）　被撤销职务的人员，被罢免的代表，被撤销的不适当规章、决议、决定和命令的机关负责人，可以提出申辩意见。
可选申请及提议
-/
def check_9873515ea450_23 : Rule := ⟨"被撤销职务的人员，被罢免的代表，被撤销的不适当规章、决议、决定和命令的机关负责人，", none, none, .request, "提出", "申辩意见"⟩
theorem rule_9873515ea450_23 (e : Evidence) (c : Claim) :
    review check_9873515ea450_23 e c = .supported ↔ supported check_9873515ea450_23 e c :=
  supported_iff check_9873515ea450_23 e c
example : tests check_9873515ea450_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_9873515ea450_24 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_9873515ea450_24 (e : Evidence) (c : Claim) :
    review check_9873515ea450_24 e c = .supported ↔ supported check_9873515ea450_24 e c :=
  supported_iff check_9873515ea450_24 e c
example : tests check_9873515ea450_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十七条（节选）　常务委员会审议议案和有关工作报告时可以开展询问。
可选组织及规划
-/
def check_9873515ea450_37 : Rule := ⟨"常务委员会审议议案和有关工作报告时", none, none, .organization, "开展", "询问"⟩
theorem rule_9873515ea450_37 (e : Evidence) (c : Claim) :
    review check_9873515ea450_37 e c = .supported ↔ supported check_9873515ea450_37 e c :=
  supported_iff check_9873515ea450_37 e c
example : tests check_9873515ea450_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第五十一条（节选）　常务委员会会议通过的决议、决定和审议意见的落实情况，有关专门委员会和常务委员会委托的常务委员会办事机构可以进行督促检查，
可选办理方式
-/
def check_9873515ea450_51 : Rule := ⟨"常务委员会会议通过的决议、决定和审议意见的落实情况，有关专门委员会和常务委员会委托的常务委员会办事机构", none, none, .method, "进行", "督促检查"⟩
theorem rule_9873515ea450_51 (e : Evidence) (c : Claim) :
    review check_9873515ea450_51 e c = .supported ↔ supported check_9873515ea450_51 e c :=
  supported_iff check_9873515ea450_51 e c
example : tests check_9873515ea450_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十九条（节选）　主席团认为必要时，或者由代表团提议经主席团同意，可以召开大会全体会议进行大会发言，
可选议事与提交程序
-/
def check_ba56b5dabdff_19 : Rule := ⟨"主席团认为必要时，或者由代表团提议经主席团同意，", none, none, .convene, "召开", "大会全体会议进行大会发言"⟩
theorem rule_ba56b5dabdff_19 (e : Evidence) (c : Claim) :
    review check_ba56b5dabdff_19 e c = .supported ↔ supported check_ba56b5dabdff_19 e c :=
  supported_iff check_ba56b5dabdff_19 e c
example : tests check_ba56b5dabdff_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十条（节选）　在会议期间，秘书处可以设立若干临时工作机构。
可选组织及规划
-/
def check_ba56b5dabdff_20 : Rule := ⟨"在会议期间，秘书处", none, none, .organization, "设立", "若干临时工作机构"⟩
theorem rule_ba56b5dabdff_20 (e : Evidence) (c : Claim) :
    review check_ba56b5dabdff_20 e c = .supported ↔ supported check_ba56b5dabdff_20 e c :=
  supported_iff check_ba56b5dabdff_20 e c
example : tests check_ba56b5dabdff_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十二条（节选）　其他有关机关、团体负责人，经市人民代表大会常务委员会决定，可以列席市人民代表大会会议。
可选议事与提交程序
-/
def check_ba56b5dabdff_22 : Rule := ⟨"其他有关机关、团体负责人，经市人民代表大会常务委员会决定，", some "经市人民代表大会常务委员会决定", none, .convene, "列席", "市人民代表大会会议"⟩
theorem rule_ba56b5dabdff_22 (e : Evidence) (c : Claim) :
    review check_ba56b5dabdff_22 e c = .supported ↔ supported check_ba56b5dabdff_22 e c :=
  supported_iff check_ba56b5dabdff_22 e c
example : tests check_ba56b5dabdff_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十一条（节选）　专门委员会审议议案，涉及专门性问题的，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_ba56b5dabdff_31 : Rule := ⟨"专门委员会审议议案，涉及专门性问题的，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_ba56b5dabdff_31 (e : Evidence) (c : Claim) :
    review check_ba56b5dabdff_31 e c = .supported ↔ supported check_ba56b5dabdff_31 e c :=
  supported_iff check_ba56b5dabdff_31 e c
example : tests check_ba56b5dabdff_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第十九条（节选）　在符合有关政策的情况下，职工和单位可以选择适当提高缴存比例。
可选办理方式
-/
def check_d5befb561a8b_19 : Rule := ⟨"在符合有关政策的情况下，职工和单位", none, none, .method, "选择", "适当提高缴存比例"⟩
theorem rule_d5befb561a8b_19 (e : Evidence) (c : Claim) :
    review check_d5befb561a8b_19 e c = .supported ↔ supported check_d5befb561a8b_19 e c :=
  supported_iff check_d5befb561a8b_19 e c
example : tests check_d5befb561a8b_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十条（节选）　因销售、维修农业机械发生纠纷，需要对农业机械质量进行鉴定的，可以委托法定的农业机械质量检验机构鉴定。
可选委托、授权及邀请
-/
def check_9a302beea501_20 : Rule := ⟨"因销售、维修农业机械发生纠纷，需要对农业机械质量进行鉴定的，", none, none, .entrust, "委托", "法定的农业机械质量检验机构鉴定"⟩
theorem rule_9a302beea501_20 (e : Evidence) (c : Claim) :
    review check_9a302beea501_20 e c = .supported ↔ supported check_9a302beea501_20 e c :=
  supported_iff check_9a302beea501_20 e c
example : tests check_9a302beea501_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十七条（节选）　列入代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3808b0159140_17 : Rule := ⟨"列入代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3808b0159140_17 (e : Evidence) (c : Claim) :
    review check_3808b0159140_17 e c = .supported ↔ supported check_3808b0159140_17 e c :=
  supported_iff check_3808b0159140_17 e c
example : tests check_3808b0159140_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_3808b0159140_19 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_3808b0159140_19 (e : Evidence) (c : Claim) :
    review check_3808b0159140_19 e c = .supported ↔ supported check_3808b0159140_19 e c :=
  supported_iff check_3808b0159140_19 e c
example : tests check_3808b0159140_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十四条（节选）　经营企业在保障公众基本出行的前提下，可以开展定制化出行服务业务。
可选组织及规划
-/
def check_73c706626289_24 : Rule := ⟨"经营企业在保障公众基本出行的前提下，", none, none, .organization, "开展", "定制化出行服务业务"⟩
theorem rule_73c706626289_24 (e : Evidence) (c : Claim) :
    review check_73c706626289_24 e c = .supported ↔ supported check_73c706626289_24 e c :=
  supported_iff check_73c706626289_24 e c
example : tests check_73c706626289_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第二十九条（节选）　向城建档案管理机构移交、捐献、寄存档案的单位和个人，可以优先利用该档案，
可选办理方式
-/
def check_36271675561a_29 : Rule := ⟨"向城建档案管理机构移交、捐献、寄存档案的单位和个人，", none, some "优先", .method, "利用", "该档案"⟩
theorem rule_36271675561a_29 (e : Evidence) (c : Claim) :
    review check_36271675561a_29 e c = .supported ↔ supported check_36271675561a_29 e c :=
  supported_iff check_36271675561a_29 e c
example : tests check_36271675561a_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十九条（节选）　财政收入比较稳定的民族乡，可以实行财政体制一定几年不变。
可选办理方式
-/
def check_0f14257b68c7_19 : Rule := ⟨"财政收入比较稳定的民族乡，", none, none, .method, "实行", "财政体制一定几年不变"⟩
theorem rule_0f14257b68c7_19 (e : Evidence) (c : Claim) :
    review check_0f14257b68c7_19 e c = .supported ↔ supported check_0f14257b68c7_19 e c :=
  supported_iff check_0f14257b68c7_19 e c
example : tests check_0f14257b68c7_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第十五条（节选）　在不影响使用功能的前提下，可以依法利用符合条件的城市广场、公园绿地、学校操场、公交场站等场所的地下空间建设公共停车场或者安装机械式停车设备。
可选办理方式
-/
def check_a13915b9f595_15 : Rule := ⟨"在不影响使用功能的前提下，", none, some "依法", .method, "利用", "符合条件的城市广场、公园绿地、学校操场、公交场站等场所的地下空间建设公共停车场或者安装机械式停车设备"⟩
theorem rule_a13915b9f595_15 (e : Evidence) (c : Claim) :
    review check_a13915b9f595_15 e c = .supported ↔ supported check_a13915b9f595_15 e c :=
  supported_iff check_a13915b9f595_15 e c
example : tests check_a13915b9f595_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十七条（节选）　市、县（市）区人民政府统计机构可以根据有关部门职责和调查需要，签订部门间协议，
可选办理方式
-/
def check_b878de13e74a_27 : Rule := ⟨"市、县（市）区人民政府统计机构", none, some "根据有关部门职责和调查需要", .method, "签订", "部门间协议"⟩
theorem rule_b878de13e74a_27 (e : Evidence) (c : Claim) :
    review check_b878de13e74a_27 e c = .supported ↔ supported check_b878de13e74a_27 e c :=
  supported_iff check_b878de13e74a_27 e c
example : tests check_b878de13e74a_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十二条（节选）　鼓励开展水权交易，计划用水户采取节水措施节约的水量可以按照国家有关规定进行有偿转让。
可选办理方式
-/
def check_3cc866b87cd9_32 : Rule := ⟨"鼓励开展水权交易，计划用水户采取节水措施节约的水量", none, some "按照国家有关规定", .method, "进行", "有偿转让"⟩
theorem rule_3cc866b87cd9_32 (e : Evidence) (c : Claim) :
    review check_3cc866b87cd9_32 e c = .supported ↔ supported check_3cc866b87cd9_32 e c :=
  supported_iff check_3cc866b87cd9_32 e c
example : tests check_3cc866b87cd9_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十五条（节选）　各级人民政府有关部门对高新区的企业和其他市场主体，可以实行信誉免检。
可选办理方式
-/
def check_4604e8b75234_15 : Rule := ⟨"各级人民政府有关部门对高新区的企业和其他市场主体，", none, none, .method, "实行", "信誉免检"⟩
theorem rule_4604e8b75234_15 (e : Evidence) (c : Claim) :
    review check_4604e8b75234_15 e c = .supported ↔ supported check_4604e8b75234_15 e c :=
  supported_iff check_4604e8b75234_15 e c
example : tests check_4604e8b75234_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十条（节选）　经高新区认定的、为高新技术企业服务的中介服务机构可以享受高新区的优惠政策。
可选办理方式
-/
def check_4604e8b75234_20 : Rule := ⟨"经高新区认定的、为高新技术企业服务的中介服务机构", none, none, .method, "享受", "高新区的优惠政策"⟩
theorem rule_4604e8b75234_20 (e : Evidence) (c : Claim) :
    review check_4604e8b75234_20 e c = .supported ↔ supported check_4604e8b75234_20 e c :=
  supported_iff check_4604e8b75234_20 e c
example : tests check_4604e8b75234_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
