import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十条（节选）　区人民政府、江北新区管理机构可以根据历史文化保护和传承的实际需要，制定历史文化名城传承利用正负面清单，
可选组织及规划
-/
def check_9c6f3c48c5e0_40 : Rule := ⟨"区人民政府、江北新区管理机构", none, some "根据历史文化保护和传承的实际需要", .organization, "制定", "历史文化名城传承利用正负面清单"⟩
theorem rule_9c6f3c48c5e0_40 (e : Evidence) (c : Claim) :
    review check_9c6f3c48c5e0_40 e c = .supported ↔ supported check_9c6f3c48c5e0_40 e c :=
  supported_iff check_9c6f3c48c5e0_40 e c
example : tests check_9c6f3c48c5e0_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十三条（节选）　对不可移动文物、历史文化街区、名镇、名村、传统村落、古镇、古村、历史地段、历史建筑、农业文化遗产等的传承利用项目，市、区人民政府和江北新区管理机构可以给予适当补贴。
可选办理方式
-/
def check_9c6f3c48c5e0_43 : Rule := ⟨"对不可移动文物、历史文化街区、名镇、名村、传统村落、古镇、古村、历史地段、历史建筑、农业文化遗产等的传承利用项目，市、区人民政府和江北新区管理机构", none, none, .method, "给予", "适当补贴"⟩
theorem rule_9c6f3c48c5e0_43 (e : Evidence) (c : Claim) :
    review check_9c6f3c48c5e0_43 e c = .supported ↔ supported check_9c6f3c48c5e0_43 e c :=
  supported_iff check_9c6f3c48c5e0_43 e c
example : tests check_9c6f3c48c5e0_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十条（节选）　市人大常委会讨论、决定重大事项前，可以依法组织调查委员会，
可选组织及规划
-/
def check_e6828a162da1_10 : Rule := ⟨"市人大常委会讨论、决定重大事项前，", none, some "依法", .organization, "组织", "调查委员会"⟩
theorem rule_e6828a162da1_10 (e : Evidence) (c : Claim) :
    review check_e6828a162da1_10 e c = .supported ↔ supported check_e6828a162da1_10 e c :=
  supported_iff check_e6828a162da1_10 e c
example : tests check_e6828a162da1_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十七条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，可以采用网络视频等方式为代表履职提供便利和服务。
可选办理方式
-/
def check_7790d977aa8b_27 : Rule := ⟨"市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，", none, none, .method, "采用", "网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_7790d977aa8b_27 (e : Evidence) (c : Claim) :
    review check_7790d977aa8b_27 e c = .supported ↔ supported check_7790d977aa8b_27 e c :=
  supported_iff check_7790d977aa8b_27 e c
example : tests check_7790d977aa8b_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十条（节选）　列入会议议程的议案，由各代表团进行审议，主席团可以一并交由有关的专门委员会进行审议、提出报告，
可选委托、授权及邀请
-/
def check_7790d977aa8b_30 : Rule := ⟨"列入会议议程的议案，由各代表团进行审议，主席团", none, some "一并", .entrust, "交由", "有关的专门委员会进行审议、提出报告"⟩
theorem rule_7790d977aa8b_30 (e : Evidence) (c : Claim) :
    review check_7790d977aa8b_30 e c = .supported ↔ supported check_7790d977aa8b_30 e c :=
  supported_iff check_7790d977aa8b_30 e c
example : tests check_7790d977aa8b_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第四条（节选）　市人民政府根据需要，可以授权其他部门或者机构对文化类企业国有资产实施监督管理。
可选委托、授权及邀请
-/
def check_7eb19cb50f17_4 : Rule := ⟨"市人民政府根据需要，", none, none, .entrust, "授权", "其他部门或者机构对文化类企业国有资产实施监督管理"⟩
theorem rule_7eb19cb50f17_4 (e : Evidence) (c : Claim) :
    review check_7eb19cb50f17_4 e c = .supported ↔ supported check_7eb19cb50f17_4 e c :=
  supported_iff check_7eb19cb50f17_4 e c
example : tests check_7eb19cb50f17_4 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十一条（节选）　国有及国有控股企业高级管理人员可以采取组织选拔、公开招聘等方式择优选用，
可选办理方式
-/
def check_7eb19cb50f17_11 : Rule := ⟨"国有及国有控股企业高级管理人员", none, none, .method, "采取", "组织选拔、公开招聘等方式择优选用"⟩
theorem rule_7eb19cb50f17_11 (e : Evidence) (c : Claim) :
    review check_7eb19cb50f17_11 e c = .supported ↔ supported check_7eb19cb50f17_11 e c :=
  supported_iff check_7eb19cb50f17_11 e c
example : tests check_7eb19cb50f17_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第二十六条（节选）　业主大会可以根据工作需要设立业主监事会，
可选组织及规划
-/
def check_0d36b2fd5de1_26 : Rule := ⟨"业主大会", none, some "根据工作需要", .organization, "设立", "业主监事会"⟩
theorem rule_0d36b2fd5de1_26 (e : Evidence) (c : Claim) :
    review check_0d36b2fd5de1_26 e c = .supported ↔ supported check_0d36b2fd5de1_26 e c :=
  supported_iff check_0d36b2fd5de1_26 e c
example : tests check_0d36b2fd5de1_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三十一条（节选）　划定为一个物业管理区域的分期开发建设的住宅小区项目，先期开发部分符合业主大会成立法定条件的，可以成立业主大会、选举产生业主委员会，
可选组织及规划
-/
def check_0d36b2fd5de1_31 : Rule := ⟨"划定为一个物业管理区域的分期开发建设的住宅小区项目，先期开发部分符合业主大会成立法定条件的，", none, none, .organization, "成立", "业主大会、选举产生业主委员会"⟩
theorem rule_0d36b2fd5de1_31 (e : Evidence) (c : Claim) :
    review check_0d36b2fd5de1_31 e c = .supported ↔ supported check_0d36b2fd5de1_31 e c :=
  supported_iff check_0d36b2fd5de1_31 e c
example : tests check_0d36b2fd5de1_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第十八条（节选）　缴存住房公积金的职工在本市行政区域内购买、建造、翻建、大修自住住房，可以申请住房公积金贷款。
可选申请及提议
-/
def check_3bb4f3e4859a_18 : Rule := ⟨"缴存住房公积金的职工在本市行政区域内购买、建造、翻建、大修自住住房，", none, none, .request, "申请", "住房公积金贷款"⟩
theorem rule_3bb4f3e4859a_18 (e : Evidence) (c : Claim) :
    review check_3bb4f3e4859a_18 e c = .supported ↔ supported check_3bb4f3e4859a_18 e c :=
  supported_iff check_3bb4f3e4859a_18 e c
example : tests check_3bb4f3e4859a_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十八条（节选）　办理工商登记的城镇个体工商户、具有执业资格的自由职业者，与单位签订劳动合同且有工资收入的进城务工人员，可以申请缴存住房公积金，
可选申请及提议
-/
def check_3bb4f3e4859a_48 : Rule := ⟨"办理工商登记的城镇个体工商户、具有执业资格的自由职业者，与单位签订劳动合同且有工资收入的进城务工人员，", none, none, .request, "申请", "缴存住房公积金"⟩
theorem rule_3bb4f3e4859a_48 (e : Evidence) (c : Claim) :
    review check_3bb4f3e4859a_48 e c = .supported ↔ supported check_3bb4f3e4859a_48 e c :=
  supported_iff check_3bb4f3e4859a_48 e c
example : tests check_3bb4f3e4859a_48 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十二条（节选）　在本市从事技术转移活动的海外留学人员，可以按照市人民政府规定申请南京海外留学人才居住证，
可选申请及提议
-/
def check_69fd8b4c0f87_32 : Rule := ⟨"在本市从事技术转移活动的海外留学人员，", none, some "按照市人民政府规定", .request, "申请", "南京海外留学人才居住证"⟩
theorem rule_69fd8b4c0f87_32 (e : Evidence) (c : Claim) :
    review check_69fd8b4c0f87_32 e c = .supported ↔ supported check_69fd8b4c0f87_32 e c :=
  supported_iff check_69fd8b4c0f87_32 e c
example : tests check_69fd8b4c0f87_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十七条（节选）　对在技术成果研发和产业化中作出突出贡献的人员，企业可以按照国家规定采用股权奖励、股票期权授予、股权出售、股权分红等形式进行奖励。
可选办理方式
-/
def check_69fd8b4c0f87_37 : Rule := ⟨"对在技术成果研发和产业化中作出突出贡献的人员，企业", none, some "按照国家规定", .method, "采用", "股权奖励、股票期权授予、股权出售、股权分红等形式进行奖励"⟩
theorem rule_69fd8b4c0f87_37 (e : Evidence) (c : Claim) :
    review check_69fd8b4c0f87_37 e c = .supported ↔ supported check_69fd8b4c0f87_37 e c :=
  supported_iff check_69fd8b4c0f87_37 e c
example : tests check_69fd8b4c0f87_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十二条（节选）　对农村集体经济组织、新型农业经营主体、农民等投资建设的水利工程，可以按照有关规定采取项目补助、以奖代补等方式予以支持。
可选办理方式
-/
def check_48671c1c494c_12 : Rule := ⟨"对农村集体经济组织、新型农业经营主体、农民等投资建设的水利工程，", none, some "按照有关规定", .method, "采取", "项目补助、以奖代补等方式予以支持"⟩
theorem rule_48671c1c494c_12 (e : Evidence) (c : Claim) :
    review check_48671c1c494c_12 e c = .supported ↔ supported check_48671c1c494c_12 e c :=
  supported_iff check_48671c1c494c_12 e c
example : tests check_48671c1c494c_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第二十九条（节选）　当事人不愿协商或者协商不成的，可以依法申请有管辖权的人民政府或者水行政主管部门调解处理，
可选申请及提议
-/
def check_48671c1c494c_29 : Rule := ⟨"当事人不愿协商或者协商不成的，", none, some "依法", .request, "申请", "有管辖权的人民政府或者水行政主管部门调解处理"⟩
theorem rule_48671c1c494c_29 (e : Evidence) (c : Claim) :
    review check_48671c1c494c_29 e c = .supported ↔ supported check_48671c1c494c_29 e c :=
  supported_iff check_48671c1c494c_29 e c
example : tests check_48671c1c494c_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十一条（节选）　专门委员会审议地方性法规案时，根据需要，可以要求有关机关、组织派有关负责人说明情况。
可选申请及提议
-/
def check_6e31a4b6b7a9_31 : Rule := ⟨"专门委员会审议地方性法规案时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、组织派有关负责人说明情况"⟩
theorem rule_6e31a4b6b7a9_31 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_31 e c = .supported ↔ supported check_6e31a4b6b7a9_31 e c :=
  supported_iff check_6e31a4b6b7a9_31 e c
example : tests check_6e31a4b6b7a9_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6e31a4b6b7a9_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6e31a4b6b7a9_32 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_32 e c = .supported ↔ supported check_6e31a4b6b7a9_32 e c :=
  supported_iff check_6e31a4b6b7a9_32 e c
example : tests check_6e31a4b6b7a9_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6e31a4b6b7a9_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6e31a4b6b7a9_34 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_34 e c = .supported ↔ supported check_6e31a4b6b7a9_34 e c :=
  supported_iff check_6e31a4b6b7a9_34 e c
example : tests check_6e31a4b6b7a9_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十六条（节选）　有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_6e31a4b6b7a9_46 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议"⟩
theorem rule_6e31a4b6b7a9_46 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_46 e c = .supported ↔ supported check_6e31a4b6b7a9_46 e c :=
  supported_iff check_6e31a4b6b7a9_46 e c
example : tests check_6e31a4b6b7a9_46 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第五十六条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_6e31a4b6b7a9_56 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_6e31a4b6b7a9_56 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_56 e c = .supported ↔ supported check_6e31a4b6b7a9_56 e c :=
  supported_iff check_6e31a4b6b7a9_56 e c
example : tests check_6e31a4b6b7a9_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第五十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_6e31a4b6b7a9_57 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6e31a4b6b7a9_57 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_57 e c = .supported ↔ supported check_6e31a4b6b7a9_57 e c :=
  supported_iff check_6e31a4b6b7a9_57 e c
example : tests check_6e31a4b6b7a9_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十条（节选）　其未成年子女可以按照规定参加本市居民医疗保险。
可选议事与提交程序
-/
def check_1e1b99f27bb0_10 : Rule := ⟨"其未成年子女", none, some "按照规定", .convene, "参加", "本市居民医疗保险"⟩
theorem rule_1e1b99f27bb0_10 (e : Evidence) (c : Claim) :
    review check_1e1b99f27bb0_10 e c = .supported ↔ supported check_1e1b99f27bb0_10 e c :=
  supported_iff check_1e1b99f27bb0_10 e c
example : tests check_1e1b99f27bb0_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十八条（节选）　以出让方式提供国有建设用地使用权的，规划和自然资源行政主管部门一并核发规划条件和建设用地规划许可证，土地出让后受让人可以直接领取建设用地规划许可证。
可选办理方式
-/
def check_569a40208a01_38 : Rule := ⟨"以出让方式提供国有建设用地使用权的，规划和自然资源行政主管部门一并核发规划条件和建设用地规划许可证，土地出让后受让人", none, some "直接", .method, "领取", "建设用地规划许可证"⟩
theorem rule_569a40208a01_38 (e : Evidence) (c : Claim) :
    review check_569a40208a01_38 e c = .supported ↔ supported check_569a40208a01_38 e c :=
  supported_iff check_569a40208a01_38 e c
example : tests check_569a40208a01_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十七条（节选）　向见义勇为基金会捐赠的单位和个人，其捐赠额可以按照有关规定享受税前扣除等税收优惠。
可选办理方式
-/
def check_7f7dfbdd987e_37 : Rule := ⟨"向见义勇为基金会捐赠的单位和个人，其捐赠额", none, some "按照有关规定", .method, "享受", "税前扣除等税收优惠"⟩
theorem rule_7f7dfbdd987e_37 (e : Evidence) (c : Claim) :
    review check_7f7dfbdd987e_37 e c = .supported ↔ supported check_7f7dfbdd987e_37 e c :=
  supported_iff check_7f7dfbdd987e_37 e c
example : tests check_7f7dfbdd987e_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第五十条（节选）　因遭受家庭暴力，暂时无法得到家庭支持，基本生活陷入困境的妇女，可以申请临时救助。
可选申请及提议
-/
def check_b4f23f7b5c93_50 : Rule := ⟨"因遭受家庭暴力，暂时无法得到家庭支持，基本生活陷入困境的妇女，", none, none, .request, "申请", "临时救助"⟩
theorem rule_b4f23f7b5c93_50 (e : Evidence) (c : Claim) :
    review check_b4f23f7b5c93_50 e c = .supported ↔ supported check_b4f23f7b5c93_50 e c :=
  supported_iff check_b4f23f7b5c93_50 e c
example : tests check_b4f23f7b5c93_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十九条（节选）　志愿者、志愿者组织与志愿服务对象之间，可以根据需要订立志愿服务协议。
可选办理方式
-/
def check_da3237635d9a_19 : Rule := ⟨"志愿者、志愿者组织与志愿服务对象之间，", none, some "根据需要", .method, "订立", "志愿服务协议"⟩
theorem rule_da3237635d9a_19 (e : Evidence) (c : Claim) :
    review check_da3237635d9a_19 e c = .supported ↔ supported check_da3237635d9a_19 e c :=
  supported_iff check_da3237635d9a_19 e c
example : tests check_da3237635d9a_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十六条（节选）　生态特征典型、自然景观独特、历史和人文价值显著、具有科普宣传教育意义并可开展生态旅游等活动的湿地，可以设立湿地公园。
可选组织及规划
-/
def check_917950f65257_26 : Rule := ⟨"生态特征典型、自然景观独特、历史和人文价值显著、具有科普宣传教育意义并可开展生态旅游等活动的湿地，", none, none, .organization, "设立", "湿地公园"⟩
theorem rule_917950f65257_26 (e : Evidence) (c : Claim) :
    review check_917950f65257_26 e c = .supported ↔ supported check_917950f65257_26 e c :=
  supported_iff check_917950f65257_26 e c
example : tests check_917950f65257_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二十条（节选）　供气、用气任何一方对燃气计量表准确度有异议的，可以申请法定计量检定机构检定，
可选申请及提议
-/
def check_13a148e8e314_20 : Rule := ⟨"供气、用气任何一方对燃气计量表准确度有异议的，", none, none, .request, "申请", "法定计量检定机构检定"⟩
theorem rule_13a148e8e314_20 (e : Evidence) (c : Claim) :
    review check_13a148e8e314_20 e c = .supported ↔ supported check_13a148e8e314_20 e c :=
  supported_iff check_13a148e8e314_20 e c
example : tests check_13a148e8e314_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七十五条（节选）　市人民政府可以根据本条例有关规定制定具体实施办法。
可选组织及规划
-/
def check_515e0fb155dc_75 : Rule := ⟨"市人民政府", none, some "根据本条例有关规定", .organization, "制定", "具体实施办法"⟩
theorem rule_515e0fb155dc_75 (e : Evidence) (c : Claim) :
    review check_515e0fb155dc_75 e c = .supported ↔ supported check_515e0fb155dc_75 e c :=
  supported_iff check_515e0fb155dc_75 e c
example : tests check_515e0fb155dc_75 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十五条（节选）　生前未表示不同意捐献器官的自然人身故后，其配偶、成年子女、父母可以以书面形式共同表示同意捐献其器官。
可选办理方式
-/
def check_54df3155a453_25 : Rule := ⟨"生前未表示不同意捐献器官的自然人身故后，其配偶、成年子女、父母", none, none, .method, "以书面形式", "共同表示同意捐献其器官"⟩
theorem rule_54df3155a453_25 (e : Evidence) (c : Claim) :
    review check_54df3155a453_25 e c = .supported ↔ supported check_54df3155a453_25 e c :=
  supported_iff check_54df3155a453_25 e c
example : tests check_54df3155a453_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十一条（节选）　非国有公司、非国有控股公司、非国有企业事业单位、社会团体根据需要可以成立相应的预防组织，
可选组织及规划
-/
def check_05ec6cf29c2d_11 : Rule := ⟨"非国有公司、非国有控股公司、非国有企业事业单位、社会团体根据需要", none, none, .organization, "成立", "相应的预防组织"⟩
theorem rule_05ec6cf29c2d_11 (e : Evidence) (c : Claim) :
    review check_05ec6cf29c2d_11 e c = .supported ↔ supported check_05ec6cf29c2d_11 e c :=
  supported_iff check_05ec6cf29c2d_11 e c
example : tests check_05ec6cf29c2d_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十二条（节选）　市、区（县）可以成立单位自愿参加的预防职务犯罪协会，
可选组织及规划
-/
def check_05ec6cf29c2d_12 : Rule := ⟨"市、区（县）", none, none, .organization, "成立", "单位自愿参加的预防职务犯罪协会"⟩
theorem rule_05ec6cf29c2d_12 (e : Evidence) (c : Claim) :
    review check_05ec6cf29c2d_12 e c = .supported ↔ supported check_05ec6cf29c2d_12 e c :=
  supported_iff check_05ec6cf29c2d_12 e c
example : tests check_05ec6cf29c2d_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第六条（节选）　台湾同胞投资者可以委托亲友作为其投资代理人，
可选委托、授权及邀请
-/
def check_d2c817345546_6 : Rule := ⟨"台湾同胞投资者", none, none, .entrust, "委托", "亲友作为其投资代理人"⟩
theorem rule_d2c817345546_6 (e : Evidence) (c : Claim) :
    review check_d2c817345546_6 e c = .supported ↔ supported check_d2c817345546_6 e c :=
  supported_iff check_d2c817345546_6 e c
example : tests check_d2c817345546_6 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十四条（节选）　台湾同胞投资企业所需的流动资金及其他借贷资金，在同等条件下可以享受银行优先贷款。
可选办理方式
-/
def check_d2c817345546_24 : Rule := ⟨"台湾同胞投资企业所需的流动资金及其他借贷资金，在同等条件下", none, none, .method, "享受", "银行优先贷款"⟩
theorem rule_d2c817345546_24 (e : Evidence) (c : Claim) :
    review check_d2c817345546_24 e c = .supported ↔ supported check_d2c817345546_24 e c :=
  supported_iff check_d2c817345546_24 e c
example : tests check_d2c817345546_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十六条（节选）　台湾同胞来本市洽谈投资，需要延长停留期限的，可以按照有关规定申请办理延期手续。
可选申请及提议
-/
def check_d2c817345546_36 : Rule := ⟨"台湾同胞来本市洽谈投资，需要延长停留期限的，", none, some "按照有关规定", .request, "申请", "办理延期手续"⟩
theorem rule_d2c817345546_36 (e : Evidence) (c : Claim) :
    review check_d2c817345546_36 e c = .supported ↔ supported check_d2c817345546_36 e c :=
  supported_iff check_d2c817345546_36 e c
example : tests check_d2c817345546_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十八条（节选）　台湾同胞投资企业的台方人员及其直系亲属取得暂住证的，在本市游览、住宿、医疗、邮电等费用，可以享受与本市居民同等待遇。
可选办理方式
-/
def check_d2c817345546_38 : Rule := ⟨"台湾同胞投资企业的台方人员及其直系亲属取得暂住证的，在本市游览、住宿、医疗、邮电等费用，", none, none, .method, "享受", "与本市居民同等待遇"⟩
theorem rule_d2c817345546_38 (e : Evidence) (c : Claim) :
    review check_d2c817345546_38 e c = .supported ↔ supported check_d2c817345546_38 e c :=
  supported_iff check_d2c817345546_38 e c
example : tests check_d2c817345546_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十九条（节选）　台湾同胞投资者按照有关规定购买商品房或者建造自用房屋，可以申请房屋产权。
可选申请及提议
-/
def check_d2c817345546_39 : Rule := ⟨"台湾同胞投资者按照有关规定购买商品房或者建造自用房屋，", none, none, .request, "申请", "房屋产权"⟩
theorem rule_d2c817345546_39 (e : Evidence) (c : Claim) :
    review check_d2c817345546_39 e c = .supported ↔ supported check_d2c817345546_39 e c :=
  supported_iff check_d2c817345546_39 e c
example : tests check_d2c817345546_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
