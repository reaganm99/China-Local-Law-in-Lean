import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十一条（节选）　管委会应当加强与金融监管部门、金融机构和企业的沟通协调，建立金融业务风险防范联动机制。
并列行动分别核对
-/
def check_db4bbb9103b7_31 : Rule :=
  ⟨"管委会应当", "加强与金融监管部门、金融机构和企业的沟通协调", "", "建立金融业务风险防范联动机制", .must⟩
theorem rule_db4bbb9103b7_31 (e : Evidence) :
    review check_db4bbb9103b7_31 e = .met ↔ complete check_db4bbb9103b7_31 e :=
  met_iff check_db4bbb9103b7_31 e
example : tests check_db4bbb9103b7_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第四十二条（节选）　经济技术开发区、保税区、自由贸易试验区等各类园区应当开展知识产权综合管理改革，建立健全知识产权综合管理体制和知识产权公共服务体系,探索建立重点产业专利导航制度和快速协同保护机制。
并列行动分别核对
-/
def check_5516b293877e_42 : Rule :=
  ⟨"经济技术开发区、保税区、自由贸易试验区等各类园区应当", "开展知识产权综合管理改革", "", "建立健全知识产权综合管理体制和知识产权公共服务体系,探索建立重点产业专利导航制度和快速协同保护机制", .must⟩
theorem rule_5516b293877e_42 (e : Evidence) :
    review check_5516b293877e_42 e = .met ↔ complete check_5516b293877e_42 e :=
  met_iff check_5516b293877e_42 e
example : tests check_5516b293877e_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十四条（节选）　代表联名提出的议案应当有领衔人，并在本次会议代表议案截止时间之前提出。
同案两步履行核对
-/
def check_84590a6880d3_24 : Rule :=
  ⟨"代表联名提出的议案应当", "有领衔人", "并", "在本次会议代表议案截止时间之前提出", .must⟩
theorem rule_84590a6880d3_24 (e : Evidence) :
    review check_84590a6880d3_24 e = .met ↔ complete check_84590a6880d3_24 e :=
  met_iff check_84590a6880d3_24 e
example : tests check_84590a6880d3_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十五条（节选）　省级国家机关领导人员候选人的提名人，应当以书面或者其他形式向代表介绍候选人的基本情况和提名理由，并对代表提出的问题作口头或者书面说明。
同案两步履行核对
-/
def check_84590a6880d3_45 : Rule :=
  ⟨"省级国家机关领导人员候选人的提名人，应当", "以书面或者其他形式向代表介绍候选人的基本情况和提名理由", "并", "对代表提出的问题作口头或者书面说明", .must⟩
theorem rule_84590a6880d3_45 (e : Evidence) :
    review check_84590a6880d3_45 e = .met ↔ complete check_84590a6880d3_45 e :=
  met_iff check_84590a6880d3_45 e
example : tests check_84590a6880d3_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第二十九条（节选）　价格调控专项资金使用情况应当接受财政、审计监督，并向同级人民代表大会或者其常务委员会报告。
同案两步履行核对
-/
def check_6de1381e0511_29 : Rule :=
  ⟨"价格调控专项资金使用情况应当", "接受财政、审计监督", "并", "向同级人民代表大会或者其常务委员会报告", .must⟩
theorem rule_6de1381e0511_29 (e : Evidence) :
    review check_6de1381e0511_29 e = .met ↔ complete check_6de1381e0511_29 e :=
  met_iff check_6de1381e0511_29 e
example : tests check_6de1381e0511_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第八条（节选）　上级工会应当帮助和指导企业职工组建工会，并为企业工会提供必要的服务。
同案两步履行核对
-/
def check_a5e0560f81e7_8 : Rule :=
  ⟨"上级工会应当", "帮助和指导企业职工组建工会", "并", "为企业工会提供必要的服务", .must⟩
theorem rule_a5e0560f81e7_8 (e : Evidence) :
    review check_a5e0560f81e7_8 e = .met ↔ complete check_a5e0560f81e7_8 e :=
  met_iff check_a5e0560f81e7_8 e
example : tests check_a5e0560f81e7_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十六条（节选）　集体合同、专项集体合同草案应当提交职工代表大会或者职工大会讨论通过，并报人力资源和社会保障部门审查。
同案两步履行核对
-/
def check_a5e0560f81e7_26 : Rule :=
  ⟨"集体合同、专项集体合同草案应当", "提交职工代表大会或者职工大会讨论通过", "并", "报人力资源和社会保障部门审查", .must⟩
theorem rule_a5e0560f81e7_26 (e : Evidence) :
    review check_a5e0560f81e7_26 e = .met ↔ complete check_a5e0560f81e7_26 e :=
  met_iff check_a5e0560f81e7_26 e
example : tests check_a5e0560f81e7_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第十七条（节选）　职工代表大会与公司股东大会应当依法分别行使职权，不得相互替代。
同案履行及禁止核对
-/
def check_b9e68fa0a43b_17 : Rule :=
  ⟨"职工代表大会与公司股东大会应当", "依法分别行使职权", "不得", "相互替代", .mustNot⟩
theorem rule_b9e68fa0a43b_17 (e : Evidence) :
    review check_b9e68fa0a43b_17 e = .met ↔ complete check_b9e68fa0a43b_17 e :=
  met_iff check_b9e68fa0a43b_17 e
example : tests check_b9e68fa0a43b_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三十二条（节选）　信息资源开发利用应当保守国家秘密，保护知识产权和个人隐私。
并列行动分别核对
-/
def check_fc111b2819ed_32 : Rule :=
  ⟨"信息资源开发利用应当", "保守国家秘密", "", "保护知识产权和个人隐私", .must⟩
theorem rule_fc111b2819ed_32 (e : Evidence) :
    review check_fc111b2819ed_32 e = .met ↔ complete check_fc111b2819ed_32 e :=
  met_iff check_fc111b2819ed_32 e
example : tests check_fc111b2819ed_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第六条（节选）　本省行政区域内的广播、电视、报刊、网络等媒体应当开展公共法律服务的宣传，引导公民、法人和其他组织依法维护其合法权益。
并列行动分别核对
-/
def check_bd33d7233293_6 : Rule :=
  ⟨"本省行政区域内的广播、电视、报刊、网络等媒体应当", "开展公共法律服务的宣传", "", "引导公民、法人和其他组织依法维护其合法权益", .must⟩
theorem rule_bd33d7233293_6 (e : Evidence) :
    review check_bd33d7233293_6 e = .met ↔ complete check_bd33d7233293_6 e :=
  met_iff check_bd33d7233293_6 e
example : tests check_bd33d7233293_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十条（节选）　承包方案应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，并报乡级土地承包经营管理机构备案。
同案两步履行核对
-/
def check_5f82e110aae9_10 : Rule :=
  ⟨"承包方案应当", "经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意", "并", "报乡级土地承包经营管理机构备案", .must⟩
theorem rule_5f82e110aae9_10 (e : Evidence) :
    review check_5f82e110aae9_10 e = .met ↔ complete check_5f82e110aae9_10 e :=
  met_iff check_5f82e110aae9_10 e
example : tests check_5f82e110aae9_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十三条（节选）　以招标、拍卖、公开协商等方式发包荒山、荒沟、荒丘、荒滩等农村土地，应当事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，并制定发包方案。
同案两步履行核对
-/
def check_5f82e110aae9_13 : Rule :=
  ⟨"以招标、拍卖、公开协商等方式发包荒山、荒沟、荒丘、荒滩等农村土地，应当", "事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意", "并", "制定发包方案", .must⟩
theorem rule_5f82e110aae9_13 (e : Evidence) :
    review check_5f82e110aae9_13 e = .met ↔ complete check_5f82e110aae9_13 e :=
  met_iff check_5f82e110aae9_13 e
example : tests check_5f82e110aae9_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十四条（节选）　集体资产评估结果，应当经农村经济组织成员大会或者成员代表大会确认，并报乡（镇）农村经济经营管理机构备案。
同案两步履行核对
-/
def check_bf2ee9bb75b2_14 : Rule :=
  ⟨"集体资产评估结果，应当", "经农村经济组织成员大会或者成员代表大会确认", "并", "报乡（镇）农村经济经营管理机构备案", .must⟩
theorem rule_bf2ee9bb75b2_14 (e : Evidence) :
    review check_bf2ee9bb75b2_14 e = .met ↔ complete check_bf2ee9bb75b2_14 e :=
  met_iff check_bf2ee9bb75b2_14 e
example : tests check_bf2ee9bb75b2_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十一条（节选）　用于分洪区安全建设与管理的各项资金必须专款专用，不得挪用、截留、挤占。
同案履行及禁止核对
-/
def check_65e679f0a48d_31 : Rule :=
  ⟨"用于分洪区安全建设与管理的各项资金必须", "专款专用", "不得", "挪用、截留、挤占", .mustNot⟩
theorem rule_65e679f0a48d_31 (e : Evidence) :
    review check_65e679f0a48d_31 e = .met ↔ complete check_65e679f0a48d_31 e :=
  met_iff check_65e679f0a48d_31 e
example : tests check_65e679f0a48d_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三十六条（节选）　专家提供咨询意见应当签名，并存入鉴定档案。
同案两步履行核对
-/
def check_8d9affa2c75a_36 : Rule :=
  ⟨"专家提供咨询意见应当", "签名", "并", "存入鉴定档案", .must⟩
theorem rule_8d9affa2c75a_36 (e : Evidence) :
    review check_8d9affa2c75a_36 e = .met ↔ complete check_8d9affa2c75a_36 e :=
  met_iff check_8d9affa2c75a_36 e
example : tests check_8d9affa2c75a_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第五十七条（节选）　对任期内不依法履行职责，使辖区内土壤环境质量恶化，造成严重后果的，政府负责人应当引咎辞职，并依照规定追责。
同案两步履行核对
-/
def check_b306c911ce54_57 : Rule :=
  ⟨"对任期内不依法履行职责，使辖区内土壤环境质量恶化，造成严重后果的，政府负责人应当", "引咎辞职", "并", "依照规定追责", .must⟩
theorem rule_b306c911ce54_57 (e : Evidence) :
    review check_b306c911ce54_57 e = .met ↔ complete check_b306c911ce54_57 e :=
  met_iff check_b306c911ce54_57 e
example : tests check_b306c911ce54_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第六条（节选）　开采矿产资源的单位或者个人，必须对矿山地质环境进行监测，并将监测资料定期报送当地自然资源主管部门。
同案两步履行核对
-/
def check_0c3a3bae48f9_6 : Rule :=
  ⟨"开采矿产资源的单位或者个人，必须", "对矿山地质环境进行监测", "并", "将监测资料定期报送当地自然资源主管部门", .must⟩
theorem rule_0c3a3bae48f9_6 (e : Evidence) :
    review check_0c3a3bae48f9_6 e = .met ↔ complete check_0c3a3bae48f9_6 e :=
  met_iff check_0c3a3bae48f9_6 e
example : tests check_0c3a3bae48f9_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第七条（节选）　任何单位和个人都应当尊重市容环境卫生工人的劳动，不得妨碍、阻挠其正常工作。
同案履行及禁止核对
-/
def check_9cd7a1ce2d4c_7 : Rule :=
  ⟨"任何单位和个人都应当", "尊重市容环境卫生工人的劳动", "不得", "妨碍、阻挠其正常工作", .mustNot⟩
theorem rule_9cd7a1ce2d4c_7 (e : Evidence) :
    review check_9cd7a1ce2d4c_7 e = .met ↔ complete check_9cd7a1ce2d4c_7 e :=
  met_iff check_9cd7a1ce2d4c_7 e
example : tests check_9cd7a1ce2d4c_7 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第二十二条（节选）　对重大大气污染案件或者重大大气污染事故，省人民政府生态环境主管部门应当实行挂牌督办，并向社会公布挂牌督办情况。
同案两步履行核对
-/
def check_5be3f7717b57_22 : Rule :=
  ⟨"对重大大气污染案件或者重大大气污染事故，省人民政府生态环境主管部门应当", "实行挂牌督办", "并", "向社会公布挂牌督办情况", .must⟩
theorem rule_5be3f7717b57_22 (e : Evidence) :
    review check_5be3f7717b57_22 e = .met ↔ complete check_5be3f7717b57_22 e :=
  met_iff check_5be3f7717b57_22 e
example : tests check_5be3f7717b57_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第二十五条（节选）　小学低年级和幼儿园应当建立学生接送交接制度，不得将学生交给其监护人或者受委托人以外的其他人员。
同案履行及禁止核对
-/
def check_baff3bd55a11_25 : Rule :=
  ⟨"小学低年级和幼儿园应当", "建立学生接送交接制度", "不得", "将学生交给其监护人或者受委托人以外的其他人员", .mustNot⟩
theorem rule_baff3bd55a11_25 (e : Evidence) :
    review check_baff3bd55a11_25 e = .met ↔ complete check_baff3bd55a11_25 e :=
  met_iff check_baff3bd55a11_25 e
example : tests check_baff3bd55a11_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十条（节选）　县级以上人民政府及其相关部门和学校所在地乡镇（街道）应当建立与学校联动的突发事件应急处置机制，加强对学校应急处置工作的指导。
并列行动分别核对
-/
def check_baff3bd55a11_40 : Rule :=
  ⟨"县级以上人民政府及其相关部门和学校所在地乡镇（街道）应当", "建立与学校联动的突发事件应急处置机制", "", "加强对学校应急处置工作的指导", .must⟩
theorem rule_baff3bd55a11_40 (e : Evidence) :
    review check_baff3bd55a11_40 e = .met ↔ complete check_baff3bd55a11_40 e :=
  met_iff check_baff3bd55a11_40 e
example : tests check_baff3bd55a11_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第十八条（节选）　宗教活动场所的建设应当严格按照审批规定进行，不得擅自变更建设规划、扩大建设规模、超过筹备设立期限。
同案履行及禁止核对
-/
def check_eb60720ae008_18 : Rule :=
  ⟨"宗教活动场所的建设应当", "严格按照审批规定进行", "不得", "擅自变更建设规划、扩大建设规模、超过筹备设立期限", .mustNot⟩
theorem rule_eb60720ae008_18 (e : Evidence) :
    review check_eb60720ae008_18 e = .met ↔ complete check_eb60720ae008_18 e :=
  met_iff check_eb60720ae008_18 e
example : tests check_eb60720ae008_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十条（节选）　临时活动地点应当布局合理，不得妨碍周边单位、学校和居民的正常生产、学习、生活等。
同案履行及禁止核对
-/
def check_eb60720ae008_30 : Rule :=
  ⟨"临时活动地点应当", "布局合理", "不得", "妨碍周边单位、学校和居民的正常生产、学习、生活等", .mustNot⟩
theorem rule_eb60720ae008_30 (e : Evidence) :
    review check_eb60720ae008_30 e = .met ↔ complete check_eb60720ae008_30 e :=
  met_iff check_eb60720ae008_30 e
example : tests check_eb60720ae008_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十条（节选）　各级人民政府投入的农业综合开发、扶贫开发、农业产业化等建设项目，应当予以公布，并优先安排和委托符合条件的农民专业合作社实施。
同案两步履行核对
-/
def check_a62a4bae143c_10 : Rule :=
  ⟨"各级人民政府投入的农业综合开发、扶贫开发、农业产业化等建设项目，应当", "予以公布", "并", "优先安排和委托符合条件的农民专业合作社实施", .must⟩
theorem rule_a62a4bae143c_10 (e : Evidence) :
    review check_a62a4bae143c_10 e = .met ↔ complete check_a62a4bae143c_10 e :=
  met_iff check_a62a4bae143c_10 e
example : tests check_a62a4bae143c_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十六条（节选）　征收补偿安置或者征用补偿协议应当将享有相关权益的妇女列入，并记载权益内容。
同案两步履行核对
-/
def check_404c86af48be_46 : Rule :=
  ⟨"征收补偿安置或者征用补偿协议应当", "将享有相关权益的妇女列入", "并", "记载权益内容", .must⟩
theorem rule_404c86af48be_46 (e : Evidence) :
    review check_404c86af48be_46 e = .met ↔ complete check_404c86af48be_46 e :=
  met_iff check_404c86af48be_46 e
example : tests check_404c86af48be_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十一条（节选）　展览馆、博物馆、纪念馆、科技馆、文化馆、图书馆、体育场馆、公园等公共文化、体育场所应当对残疾人免费或者优惠开放，并设置明显标识；
同案两步履行核对
-/
def check_b335d74bc9ca_41 : Rule :=
  ⟨"展览馆、博物馆、纪念馆、科技馆、文化馆、图书馆、体育场馆、公园等公共文化、体育场所应当", "对残疾人免费或者优惠开放", "并", "设置明显标识", .must⟩
theorem rule_b335d74bc9ca_41 (e : Evidence) :
    review check_b335d74bc9ca_41 e = .met ↔ complete check_b335d74bc9ca_41 e :=
  met_iff check_b335d74bc9ca_41 e
example : tests check_b335d74bc9ca_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十条（节选）　家庭应当倡导尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助的家庭美德，维护平等、和睦、文明的家庭关系。
并列行动分别核对
-/
def check_ab603a8d45d2_30 : Rule :=
  ⟨"家庭应当", "倡导尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助的家庭美德", "", "维护平等、和睦、文明的家庭关系", .must⟩
theorem rule_ab603a8d45d2_30 (e : Evidence) :
    review check_ab603a8d45d2_30 e = .met ↔ complete check_ab603a8d45d2_30 e :=
  met_iff check_ab603a8d45d2_30 e
example : tests check_ab603a8d45d2_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十一条（节选）　未成年人的父母或者其他监护人应当尊重未成年人的人格尊严和个人隐私，不得以暴力、羞辱等方式进行家庭教育。
同案履行及禁止核对
-/
def check_ab603a8d45d2_31 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "尊重未成年人的人格尊严和个人隐私", "不得", "以暴力、羞辱等方式进行家庭教育", .mustNot⟩
theorem rule_ab603a8d45d2_31 (e : Evidence) :
    review check_ab603a8d45d2_31 e = .met ↔ complete check_ab603a8d45d2_31 e :=
  met_iff check_ab603a8d45d2_31 e
example : tests check_ab603a8d45d2_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十七条（节选）　开展慈善服务，应当尊重和保护捐赠人、志愿者、受益人的人格尊严、个人隐私和个人信息，不得侵害捐赠人、志愿者、受益人的合法权益。
同案履行及禁止核对
-/
def check_43035e93b678_27 : Rule :=
  ⟨"开展慈善服务，应当", "尊重和保护捐赠人、志愿者、受益人的人格尊严、个人隐私和个人信息", "不得", "侵害捐赠人、志愿者、受益人的合法权益", .mustNot⟩
theorem rule_43035e93b678_27 (e : Evidence) :
    review check_43035e93b678_27 e = .met ↔ complete check_43035e93b678_27 e :=
  met_iff check_43035e93b678_27 e
example : tests check_43035e93b678_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十二条（节选）　辐射无线电波的非无线电设备产生的无线电波辐射，应当符合国家标准和无线电管理的有关规定，不得对无线电业务或者依法设置、使用的无线电台（站）产生有害干扰；
同案履行及禁止核对
-/
def check_f4f7a9a06d81_32 : Rule :=
  ⟨"辐射无线电波的非无线电设备产生的无线电波辐射，应当", "符合国家标准和无线电管理的有关规定", "不得", "对无线电业务或者依法设置、使用的无线电台（站）产生有害干扰", .mustNot⟩
theorem rule_f4f7a9a06d81_32 (e : Evidence) :
    review check_f4f7a9a06d81_32 e = .met ↔ complete check_f4f7a9a06d81_32 e :=
  met_iff check_f4f7a9a06d81_32 e
example : tests check_f4f7a9a06d81_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十五条（节选）　气候可行性论证应当委托国家气象主管机构确认的具备气象可行性论证能力的单位进行，并使用符合国家气象技术标准的气象资料。
同案两步履行核对
-/
def check_8d472559ef07_15 : Rule :=
  ⟨"气候可行性论证应当", "委托国家气象主管机构确认的具备气象可行性论证能力的单位进行", "并", "使用符合国家气象技术标准的气象资料", .must⟩
theorem rule_8d472559ef07_15 (e : Evidence) :
    review check_8d472559ef07_15 e = .met ↔ complete check_8d472559ef07_15 e :=
  met_iff check_8d472559ef07_15 e
example : tests check_8d472559ef07_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第十二条（节选）　新建、改建或者扩建水利工程，其勘察、设计、施工、监理应当按照规定由具有相应资质等级或者技术能力的单位承担，并接受有管辖权的水行政主管部门和有关部门对水利工程质量和安全等的监督。
同案两步履行核对
-/
def check_8fea2cc63fca_12 : Rule :=
  ⟨"新建、改建或者扩建水利工程，其勘察、设计、施工、监理应当", "按照规定由具有相应资质等级或者技术能力的单位承担", "并", "接受有管辖权的水行政主管部门和有关部门对水利工程质量和安全等的监督", .must⟩
theorem rule_8fea2cc63fca_12 (e : Evidence) :
    review check_8fea2cc63fca_12 e = .met ↔ complete check_8fea2cc63fca_12 e :=
  met_iff check_8fea2cc63fca_12 e
example : tests check_8fea2cc63fca_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第二十六条（节选）　对新建、改建或者扩建的水利工程，县级以上人民政府应当在竣工前完成工程管理范围和保护范围的划界，并对管理范围内的土地予以确权、颁证。
同案两步履行核对
-/
def check_8fea2cc63fca_26 : Rule :=
  ⟨"对新建、改建或者扩建的水利工程，县级以上人民政府应当", "在竣工前完成工程管理范围和保护范围的划界", "并", "对管理范围内的土地予以确权、颁证", .must⟩
theorem rule_8fea2cc63fca_26 (e : Evidence) :
    review check_8fea2cc63fca_26 e = .met ↔ complete check_8fea2cc63fca_26 e :=
  met_iff check_8fea2cc63fca_26 e
example : tests check_8fea2cc63fca_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第二十九条（节选）　水利工程管理范围内的建设项目和保护范围内可能影响水利工程安全的建设项目，其工程建设方案应当在开工前征得有管辖权的水行政主管部门或者有关行业主管部门同意，并在建设过程中接受其监督管理。
同案两步履行核对
-/
def check_8fea2cc63fca_29 : Rule :=
  ⟨"水利工程管理范围内的建设项目和保护范围内可能影响水利工程安全的建设项目，其工程建设方案应当", "在开工前征得有管辖权的水行政主管部门或者有关行业主管部门同意", "并", "在建设过程中接受其监督管理", .must⟩
theorem rule_8fea2cc63fca_29 (e : Evidence) :
    review check_8fea2cc63fca_29 e = .met ↔ complete check_8fea2cc63fca_29 e :=
  met_iff check_8fea2cc63fca_29 e
example : tests check_8fea2cc63fca_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十七条（节选）　重点水污染物排放总量控制指标应当按照规定分解落实到排污单位，并向社会公布。
同案两步履行核对
-/
def check_c29499afb362_17 : Rule :=
  ⟨"重点水污染物排放总量控制指标应当", "按照规定分解落实到排污单位", "并", "向社会公布", .must⟩
theorem rule_c29499afb362_17 (e : Evidence) :
    review check_c29499afb362_17 e = .met ↔ complete check_c29499afb362_17 e :=
  met_iff check_c29499afb362_17 e
example : tests check_c29499afb362_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第二十条（节选）　建设项目经批准确需临时占用耕地或者其田间基础设施的，建设单位在使用时应当采取保护措施，并自临时用地期满之日起一年内恢复种植条件。
同案两步履行核对
-/
def check_bfd734c6c040_20 : Rule :=
  ⟨"建设项目经批准确需临时占用耕地或者其田间基础设施的，建设单位在使用时应当", "采取保护措施", "并", "自临时用地期满之日起一年内恢复种植条件", .must⟩
theorem rule_bfd734c6c040_20 (e : Evidence) :
    review check_bfd734c6c040_20 e = .met ↔ complete check_bfd734c6c040_20 e :=
  met_iff check_bfd734c6c040_20 e
example : tests check_bfd734c6c040_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十一条（节选）　对扣留财物应当妥善保管，不得擅自使用或者处理。
同案履行及禁止核对
-/
def check_5c25e84629db_21 : Rule :=
  ⟨"对扣留财物应当", "妥善保管", "不得", "擅自使用或者处理", .mustNot⟩
theorem rule_5c25e84629db_21 (e : Evidence) :
    review check_5c25e84629db_21 e = .met ↔ complete check_5c25e84629db_21 e :=
  met_iff check_5c25e84629db_21 e
example : tests check_5c25e84629db_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四十一条（节选）　行政执法机关对人民法院受理的行政诉讼案件应当依法出庭应诉，并履行人民法院的生效判决或者裁定。
同案两步履行核对
-/
def check_5c25e84629db_41 : Rule :=
  ⟨"行政执法机关对人民法院受理的行政诉讼案件应当", "依法出庭应诉", "并", "履行人民法院的生效判决或者裁定", .must⟩
theorem rule_5c25e84629db_41 (e : Evidence) :
    review check_5c25e84629db_41 e = .met ↔ complete check_5c25e84629db_41 e :=
  met_iff check_5c25e84629db_41 e
example : tests check_5c25e84629db_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十条（节选）　企业获取的减免税款，必须用于资源综合利用，不得挪作他用。
同案履行及禁止核对
-/
def check_1e422418cc69_20 : Rule :=
  ⟨"企业获取的减免税款，必须", "用于资源综合利用", "不得", "挪作他用", .mustNot⟩
theorem rule_1e422418cc69_20 (e : Evidence) :
    review check_1e422418cc69_20 e = .met ↔ complete check_1e422418cc69_20 e :=
  met_iff check_1e422418cc69_20 e
example : tests check_1e422418cc69_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第二十三条（节选）　县级以上人民政府文化主管部门对通过调查或者其他途径发现濒临消失的非物质文化遗产，应当建立本级非物质文化遗产濒危项目目录，并将该目录报上一级人民政府文化主管部门备案。
同案两步履行核对
-/
def check_2bdfbe7f95fd_23 : Rule :=
  ⟨"县级以上人民政府文化主管部门对通过调查或者其他途径发现濒临消失的非物质文化遗产，应当", "建立本级非物质文化遗产濒危项目目录", "并", "将该目录报上一级人民政府文化主管部门备案", .must⟩
theorem rule_2bdfbe7f95fd_23 (e : Evidence) :
    review check_2bdfbe7f95fd_23 e = .met ↔ complete check_2bdfbe7f95fd_23 e :=
  met_iff check_2bdfbe7f95fd_23 e
example : tests check_2bdfbe7f95fd_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第五十一条（节选）　利用非物质文化遗产代表性项目进行艺术创作、出版、产品开发、旅游活动等，应当尊重其原真形式和文化内涵，不得歪曲、贬损、滥用和过度开发。
同案履行及禁止核对
-/
def check_2bdfbe7f95fd_51 : Rule :=
  ⟨"利用非物质文化遗产代表性项目进行艺术创作、出版、产品开发、旅游活动等，应当", "尊重其原真形式和文化内涵", "不得", "歪曲、贬损、滥用和过度开发", .mustNot⟩
theorem rule_2bdfbe7f95fd_51 (e : Evidence) :
    review check_2bdfbe7f95fd_51 e = .met ↔ complete check_2bdfbe7f95fd_51 e :=
  met_iff check_2bdfbe7f95fd_51 e
example : tests check_2bdfbe7f95fd_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第十七条（节选）　电力行政主管部门对涉嫌窃电行为的举报、投诉和电力企业及其用电检查人员的报告，以及其他有关行政主管部门移送和上级电力行政主管部门交办的案件应当及时受理，并指派电力监督检查人员调查。
同案两步履行核对
-/
def check_a86c08691218_17 : Rule :=
  ⟨"电力行政主管部门对涉嫌窃电行为的举报、投诉和电力企业及其用电检查人员的报告，以及其他有关行政主管部门移送和上级电力行政主管部门交办的案件应当", "及时受理", "并", "指派电力监督检查人员调查", .must⟩
theorem rule_a86c08691218_17 (e : Evidence) :
    review check_a86c08691218_17 e = .met ↔ complete check_a86c08691218_17 e :=
  met_iff check_a86c08691218_17 e
example : tests check_a86c08691218_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三条（节选）　开展预防未成年人犯罪工作，应当尊重未成年人人格尊严，保护未成年人的名誉权、隐私权和个人信息等合法权益。
并列行动分别核对
-/
def check_cfc90dae5a2f_3 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", "尊重未成年人人格尊严", "", "保护未成年人的名誉权、隐私权和个人信息等合法权益", .must⟩
theorem rule_cfc90dae5a2f_3 (e : Evidence) :
    review check_cfc90dae5a2f_3 e = .met ↔ complete check_cfc90dae5a2f_3 e :=
  met_iff check_cfc90dae5a2f_3 e
example : tests check_cfc90dae5a2f_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
