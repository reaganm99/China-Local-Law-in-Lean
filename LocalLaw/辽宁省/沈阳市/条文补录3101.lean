import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十九条（节选）　社会投资简易低风险工程建设项目可以实行建筑师负责制。
可选办理方式
-/
def check_1374f146715e_39 : Rule := ⟨"社会投资简易低风险工程建设项目", none, none, .method, "实行", "建筑师负责制"⟩
theorem rule_1374f146715e_39 (e : Evidence) (c : Claim) :
    review check_1374f146715e_39 e c = .supported ↔ supported check_1374f146715e_39 e c :=
  supported_iff check_1374f146715e_39 e c
example : tests check_1374f146715e_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_cbc36c1f145c_23 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_cbc36c1f145c_23 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_23 e c = .supported ↔ supported check_cbc36c1f145c_23 e c :=
  supported_iff check_cbc36c1f145c_23 e c
example : tests check_cbc36c1f145c_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_cbc36c1f145c_29 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "代表团团长会议"⟩
theorem rule_cbc36c1f145c_29 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_29 e c = .supported ↔ supported check_cbc36c1f145c_29 e c :=
  supported_iff check_cbc36c1f145c_29 e c
example : tests check_cbc36c1f145c_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_cbc36c1f145c_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_cbc36c1f145c_31 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_31 e c = .supported ↔ supported check_cbc36c1f145c_31 e c :=
  supported_iff check_cbc36c1f145c_31 e c
example : tests check_cbc36c1f145c_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十六条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_cbc36c1f145c_46 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_cbc36c1f145c_46 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_46 e c = .supported ↔ supported check_cbc36c1f145c_46 e c :=
  supported_iff check_cbc36c1f145c_46 e c
example : tests check_cbc36c1f145c_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_cbc36c1f145c_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_cbc36c1f145c_53 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_53 e c = .supported ↔ supported check_cbc36c1f145c_53 e c :=
  supported_iff check_cbc36c1f145c_53 e c
example : tests check_cbc36c1f145c_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六十九条（节选）　地方性法规可以采用条例、规定、规则、办法、决定等名称。
可选办理方式
-/
def check_cbc36c1f145c_69 : Rule := ⟨"地方性法规", none, none, .method, "采用", "条例、规定、规则、办法、决定等名称"⟩
theorem rule_cbc36c1f145c_69 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_69 e c = .supported ↔ supported check_cbc36c1f145c_69 e c :=
  supported_iff check_cbc36c1f145c_69 e c
example : tests check_cbc36c1f145c_69 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十九条（节选）　发生劳动争议的劳动者一方在十人以上，并有共同请求的，可以书面委托适当数量的代表申请并参加调解。
可选委托、授权及邀请
-/
def check_e4657d5ccd5d_19 : Rule := ⟨"发生劳动争议的劳动者一方在十人以上，并有共同请求的，", none, some "书面", .entrust, "委托", "适当数量的代表申请并参加调解"⟩
theorem rule_e4657d5ccd5d_19 (e : Evidence) (c : Claim) :
    review check_e4657d5ccd5d_19 e c = .supported ↔ supported check_e4657d5ccd5d_19 e c :=
  supported_iff check_e4657d5ccd5d_19 e c
example : tests check_e4657d5ccd5d_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二十二条（节选）　调解组织根据调解劳动争议的需要，在征求当事人同意后，可以邀请当事人的亲属、同事等参与调解，
可选委托、授权及邀请
-/
def check_e4657d5ccd5d_22 : Rule := ⟨"调解组织根据调解劳动争议的需要，在征求当事人同意后，", none, none, .entrust, "邀请", "当事人的亲属、同事等参与调解"⟩
theorem rule_e4657d5ccd5d_22 (e : Evidence) (c : Claim) :
    review check_e4657d5ccd5d_22 e c = .supported ↔ supported check_e4657d5ccd5d_22 e c :=
  supported_iff check_e4657d5ccd5d_22 e c
example : tests check_e4657d5ccd5d_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十三条（节选）　依法批准的公共汽车客运设施用地范围内的地上地下空间，在不改变其用途和影响其使用功能的前提下，可以按照市场化原则实施土地综合开发。
可选办理方式
-/
def check_d2495461dbe2_13 : Rule := ⟨"依法批准的公共汽车客运设施用地范围内的地上地下空间，在不改变其用途和影响其使用功能的前提下，", none, some "按照市场化原则", .method, "实施", "土地综合开发"⟩
theorem rule_d2495461dbe2_13 (e : Evidence) (c : Claim) :
    review check_d2495461dbe2_13 e c = .supported ↔ supported check_d2495461dbe2_13 e c :=
  supported_iff check_d2495461dbe2_13 e c
example : tests check_d2495461dbe2_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十一条（节选）　向市城建档案馆或者区、县（市）城建档案馆（室）移交、捐献、寄存城建档案的单位和个人，可以优先利用该城建档案，
可选办理方式
-/
def check_0567c9cbefc0_31 : Rule := ⟨"向市城建档案馆或者区、县（市）城建档案馆（室）移交、捐献、寄存城建档案的单位和个人，", none, some "优先", .method, "利用", "该城建档案"⟩
theorem rule_0567c9cbefc0_31 (e : Evidence) (c : Claim) :
    review check_0567c9cbefc0_31 e c = .supported ↔ supported check_0567c9cbefc0_31 e c :=
  supported_iff check_0567c9cbefc0_31 e c
example : tests check_0567c9cbefc0_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十五条（节选）　市和区、县（市）人民政府及其有关部门可以依法通过购买服务等方式支持志愿服务运营管理，
可选办理方式
-/
def check_f4a13763b3db_35 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", none, some "依法", .method, "通过", "购买服务等方式支持志愿服务运营管理"⟩
theorem rule_f4a13763b3db_35 (e : Evidence) (c : Claim) :
    review check_f4a13763b3db_35 e c = .supported ↔ supported check_f4a13763b3db_35 e c :=
  supported_iff check_f4a13763b3db_35 e c
example : tests check_f4a13763b3db_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第十三条（节选）　技术合同登记可以收取技术合同登记工本费，
可选办理方式
-/
def check_9eb3f11d76c3_13 : Rule := ⟨"技术合同登记", none, none, .method, "收取", "技术合同登记工本费"⟩
theorem rule_9eb3f11d76c3_13 (e : Evidence) (c : Claim) :
    review check_9eb3f11d76c3_13 e c = .supported ↔ supported check_9eb3f11d76c3_13 e c :=
  supported_iff check_9eb3f11d76c3_13 e c
example : tests check_9eb3f11d76c3_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第十九条（节选）　经认定登记的技术合同，当事人可以享受国家有关税收方面的优惠政策，
可选办理方式
-/
def check_9eb3f11d76c3_19 : Rule := ⟨"经认定登记的技术合同，当事人", none, none, .method, "享受", "国家有关税收方面的优惠政策"⟩
theorem rule_9eb3f11d76c3_19 (e : Evidence) (c : Claim) :
    review check_9eb3f11d76c3_19 e c = .supported ↔ supported check_9eb3f11d76c3_19 e c :=
  supported_iff check_9eb3f11d76c3_19 e c
example : tests check_9eb3f11d76c3_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十八条（节选）　无条件共享类政务数据资源，是可以提供给所有政务部门共享使用的政务数据资源。
可选办理方式
-/
def check_b0fc2a046ba2_18 : Rule := ⟨"无条件共享类政务数据资源，是", none, none, .method, "提供", "给所有政务部门共享使用的政务数据资源"⟩
theorem rule_b0fc2a046ba2_18 (e : Evidence) (c : Claim) :
    review check_b0fc2a046ba2_18 e c = .supported ↔ supported check_b0fc2a046ba2_18 e c :=
  supported_iff check_b0fc2a046ba2_18 e c
example : tests check_b0fc2a046ba2_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织以及个人持有合法证明，可以利用已开放的档案；
可选办理方式
-/
def check_f70145dd7620_23 : Rule := ⟨"机关、团体、企业事业单位和其他组织以及个人持有合法证明，", none, none, .method, "利用", "已开放的档案"⟩
theorem rule_f70145dd7620_23 (e : Evidence) (c : Claim) :
    review check_f70145dd7620_23 e c = .supported ↔ supported check_f70145dd7620_23 e c :=
  supported_iff check_f70145dd7620_23 e c
example : tests check_f70145dd7620_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十一条（节选）　管理服务区内可以开展管理和服务活动。
可选组织及规划
-/
def check_72b2a6ac4a80_21 : Rule := ⟨"管理服务区内", none, none, .organization, "开展", "管理和服务活动"⟩
theorem rule_72b2a6ac4a80_21 (e : Evidence) (c : Claim) :
    review check_72b2a6ac4a80_21 e c = .supported ↔ supported check_72b2a6ac4a80_21 e c :=
  supported_iff check_72b2a6ac4a80_21 e c
example : tests check_72b2a6ac4a80_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第三条（节选）　既往无献血反应、符合健康检查要求的多次献血者，自愿献血的年龄可以延长至六十周岁。
可选决策程序
-/
def check_ba83d0091929_3 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者，自愿献血的年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_ba83d0091929_3 (e : Evidence) (c : Claim) :
    review check_ba83d0091929_3 e c = .supported ↔ supported check_ba83d0091929_3 e c :=
  supported_iff check_ba83d0091929_3 e c
example : tests check_ba83d0091929_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十三条（节选）　区、县（市）人民政府可以建立农村地区生活垃圾收集运输队伍，
可选组织及规划
-/
def check_06c0477e609c_23 : Rule := ⟨"区、县（市）人民政府", none, none, .organization, "建立", "农村地区生活垃圾收集运输队伍"⟩
theorem rule_06c0477e609c_23 (e : Evidence) (c : Claim) :
    review check_06c0477e609c_23 e c = .supported ↔ supported check_06c0477e609c_23 e c :=
  supported_iff check_06c0477e609c_23 e c
example : tests check_06c0477e609c_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
