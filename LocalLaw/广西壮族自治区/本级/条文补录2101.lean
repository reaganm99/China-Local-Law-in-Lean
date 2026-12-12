import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十条（节选）　自治区人民代表大会会议举行前，自治区人民代表大会常务委员会可以组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论主要事项的有关情况。
许可条件与完整事项
-/
def check_b0c84ee8f95e_10 : Rule := ⟨.may, some "自治区人民代表大会会议举行前", some "自治区人民代表大会常务委员会", .none, "组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论主要事项的有关情况"⟩
theorem rule_b0c84ee8f95e_10 (e : Evidence) :
    review check_b0c84ee8f95e_10 e = .allowed ↔ established check_b0c84ee8f95e_10 e :=
  established_iff check_b0c84ee8f95e_10 e
example : tests check_b0c84ee8f95e_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十一条（节选）　代表团可以分设若干代表小组，小组召集人由代表小组会议推选。
许可条件与完整事项
-/
def check_b0c84ee8f95e_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，小组召集人由代表小组会议推选"⟩
theorem rule_b0c84ee8f95e_11 (e : Evidence) :
    review check_b0c84ee8f95e_11 e = .allowed ↔ established check_b0c84ee8f95e_11 e :=
  established_iff check_b0c84ee8f95e_11 e
example : tests check_b0c84ee8f95e_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十八条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_b0c84ee8f95e_18 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_b0c84ee8f95e_18 (e : Evidence) :
    review check_b0c84ee8f95e_18 e = .allowed ↔ established check_b0c84ee8f95e_18 e :=
  established_iff check_b0c84ee8f95e_18 e
example : tests check_b0c84ee8f95e_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十九条（节选）　大会秘书处根据工作需要，可以设立若干办事机构。
许可条件与完整事项
-/
def check_b0c84ee8f95e_19 : Rule := ⟨.may, some "大会秘书处根据工作需要", none, .none, "设立若干办事机构"⟩
theorem rule_b0c84ee8f95e_19 (e : Evidence) :
    review check_b0c84ee8f95e_19 e = .allowed ↔ established check_b0c84ee8f95e_19 e :=
  established_iff check_b0c84ee8f95e_19 e
example : tests check_b0c84ee8f95e_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十三条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_b0c84ee8f95e_23 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_b0c84ee8f95e_23 (e : Evidence) :
    review check_b0c84ee8f95e_23 e = .allowed ↔ established check_b0c84ee8f95e_23 e :=
  established_iff check_b0c84ee8f95e_23 e
example : tests check_b0c84ee8f95e_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十条（节选）　自治区人民政府可以根据自治区水环境质量改善目标以及经济、技术条件，对国家水环境质量标准和水污染物排放标准中未作规定的项目，制定自治区水环境质量标准和水污染物排放标准，报国务院生态环境主管部门备案；
许可条件与依据
-/
def check_3d2ad24e5d8b_10 : Rule := ⟨.may, none, some "自治区人民政府", .basis "根据自治区水环境质量改善目标以及经济、技术条件", "对国家水环境质量标准和水污染物排放标准中未作规定的项目，制定自治区水环境质量标准和水污染物排放标准，报国务院生态环境主管部门备案"⟩
theorem rule_3d2ad24e5d8b_10 (e : Evidence) :
    review check_3d2ad24e5d8b_10 e = .allowed ↔ established check_3d2ad24e5d8b_10 e :=
  established_iff check_3d2ad24e5d8b_10 e
example : tests check_3d2ad24e5d8b_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十五条（节选）　县级以上人民政府以及生态环境主管部门和其他有关部门可以通过招标、委托等方式，引导各类市场主体开展水污染治理和水环境修复、水污染防治设施建设与运营、水污染防治技术评估等服务业务，以市场化方式推进水污染防治。
许可条件与方式
-/
def check_3d2ad24e5d8b_25 : Rule := ⟨.may, none, some "县级以上人民政府以及生态环境主管部门和其他有关部门", .method "通过招标、委托等方式", "引导各类市场主体开展水污染治理和水环境修复、水污染防治设施建设与运营、水污染防治技术评估等服务业务，以市场化方式推进水污染防治"⟩
theorem rule_3d2ad24e5d8b_25 (e : Evidence) :
    review check_3d2ad24e5d8b_25 e = .allowed ↔ established check_3d2ad24e5d8b_25 e :=
  established_iff check_3d2ad24e5d8b_25 e
example : tests check_3d2ad24e5d8b_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第三十三条（节选）　设区的市、县级人民政府根据水环境保护的实际需要，可以确定在本行政区域污染严重的江河、湖泊、水库流域实行限制含磷洗涤用品生产、销售、使用的措施。
许可条件与完整事项
-/
def check_3d2ad24e5d8b_33 : Rule := ⟨.may, some "设区的市、县级人民政府根据水环境保护的实际需要", none, .none, "确定在本行政区域污染严重的江河、湖泊、水库流域实行限制含磷洗涤用品生产、销售、使用的措施"⟩
theorem rule_3d2ad24e5d8b_33 (e : Evidence) :
    review check_3d2ad24e5d8b_33 e = .allowed ↔ established check_3d2ad24e5d8b_33 e :=
  established_iff check_3d2ad24e5d8b_33 e
example : tests check_3d2ad24e5d8b_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十四条（节选）　自治区、自治县人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_0c4bde179be1_14 : Rule := ⟨.right, none, some "自治区、自治县人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_0c4bde179be1_14 (e : Evidence) :
    review check_0c4bde179be1_14 e = .entitled ↔ established check_0c4bde179be1_14 e :=
  established_iff check_0c4bde179be1_14 e
example : tests check_0c4bde179be1_14 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十六条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_0c4bde179be1_36 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_0c4bde179be1_36 (e : Evidence) :
    review check_0c4bde179be1_36 e = .allowed ↔ established check_0c4bde179be1_36 e :=
  established_iff check_0c4bde179be1_36 e
example : tests check_0c4bde179be1_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七十三条（节选）　对地方性法规、自治条例、单行条例适用中的具体问题进行询问的，可以由制定该地方性法规、自治条例、单行条例的人民代表大会常务委员会工作机构研究答复。
许可条件与完整事项
-/
def check_0c4bde179be1_73 : Rule := ⟨.may, some "对地方性法规、自治条例、单行条例适用中的具体问题进行询问的", none, .none, "由制定该地方性法规、自治条例、单行条例的人民代表大会常务委员会工作机构研究答复"⟩
theorem rule_0c4bde179be1_73 (e : Evidence) :
    review check_0c4bde179be1_73 e = .allowed ↔ established check_0c4bde179be1_73 e :=
  established_iff check_0c4bde179be1_73 e
example : tests check_0c4bde179be1_73 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十四条（节选）　地方性法规、自治条例、单行条例根据内容需要，可以分章、条、款、项、目。
许可条件与完整事项
-/
def check_0c4bde179be1_84 : Rule := ⟨.may, some "地方性法规、自治条例、单行条例根据内容需要", none, .none, "分章、条、款、项、目"⟩
theorem rule_0c4bde179be1_84 (e : Evidence) :
    review check_0c4bde179be1_84 e = .allowed ↔ established check_0c4bde179be1_84 e :=
  established_iff check_0c4bde179be1_84 e
example : tests check_0c4bde179be1_84 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十八条（节选）　自治区、设区的市人民代表大会常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_0c4bde179be1_88 : Rule := ⟨.may, some "自治区、设区的市人民代表大会常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_0c4bde179be1_88 (e : Evidence) :
    review check_0c4bde179be1_88 e = .allowed ↔ established check_0c4bde179be1_88 e :=
  established_iff check_0c4bde179be1_88 e
example : tests check_0c4bde179be1_88 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第二十一条（节选）　县级以上人民政府根据本行政区域实际情况，可以采取财政补助等鼓励措施，支持规模以上粮食加工企业建立企业社会责任储备。
许可条件与方式
-/
def check_81ffe1dcd294_21 : Rule := ⟨.may, some "县级以上人民政府根据本行政区域实际情况", none, .method "采取财政补助等鼓励措施", "支持规模以上粮食加工企业建立企业社会责任储备"⟩
theorem rule_81ffe1dcd294_21 (e : Evidence) :
    review check_81ffe1dcd294_21 e = .allowed ↔ established check_81ffe1dcd294_21 e :=
  established_iff check_81ffe1dcd294_21 e
example : tests check_81ffe1dcd294_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
