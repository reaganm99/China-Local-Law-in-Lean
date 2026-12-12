import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十二条（节选）　补选的乡镇人民代表大会代表依照本条规定进行代表资格审查后，由主席团公布代表名单。
明示承办与办理环节
-/
def check_771f7932214d_32 : Rule :=
  ⟨"补选的乡镇人民代表大会代表依照本条规定进行代表资格审查后，", false, .presidium, "主席团", .publication, "公布代表名单"⟩
theorem rule_771f7932214d_32 (e : Evidence) :
    review check_771f7932214d_32 e = .matched ↔ confirmed check_771f7932214d_32 e :=
  matched_iff check_771f7932214d_32 e
example : tests check_771f7932214d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十三条（节选）　代表资格审查委员会对代表辞职被接受、代表职务被罢免、代表迁出或者调离本行政区域等终止代表资格的情形以及暂停、恢复执行代表职务的情况，向主席团提出报告，并由乡镇人民代表大会予以公告。
明示承办与办理环节
-/
def check_771f7932214d_33 : Rule :=
  ⟨"代表资格审查委员会对代表辞职被接受、代表职务被罢免、代表迁出或者调离本行政区域等终止代表资格的情形以及暂停、恢复执行代表职务的情况，向主席团提出报告，并", false, .assembly, "乡镇人民代表大会", .publication, "予以公告"⟩
theorem rule_771f7932214d_33 (e : Evidence) :
    review check_771f7932214d_33 e = .matched ↔ confirmed check_771f7932214d_33 e :=
  matched_iff check_771f7932214d_33 e
example : tests check_771f7932214d_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第四十一条（节选）　行政执法人员在封存、扣押产品时滥用职权，使生产者或销售者的合法权益受到损害的，由其所在单位承担赔偿责任并对责任人给予行政处分。
明示承办与办理环节
-/
def check_8eac5d407c67_41 : Rule :=
  ⟨"行政执法人员在封存、扣押产品时滥用职权，使生产者或销售者的合法权益受到损害的，", false, .unit, "其所在单位", .operation, "承担赔偿责任并对责任人给予行政处分"⟩
theorem rule_8eac5d407c67_41 (e : Evidence) :
    review check_8eac5d407c67_41 e = .matched ↔ confirmed check_8eac5d407c67_41 e :=
  matched_iff check_8eac5d407c67_41 e
example : tests check_8eac5d407c67_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_716516e12e56_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_716516e12e56_5 (e : Evidence) :
    review check_716516e12e56_5 e = .matched ↔ confirmed check_716516e12e56_5 e :=
  matched_iff check_716516e12e56_5 e
example : tests check_716516e12e56_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_716516e12e56_10 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_716516e12e56_10 (e : Evidence) :
    review check_716516e12e56_10 e = .matched ↔ confirmed check_716516e12e56_10 e :=
  matched_iff check_716516e12e56_10 e
example : tests check_716516e12e56_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十条（节选）　对不列入会议议程的议案，由主席团决定，
明示承办与办理环节
-/
def check_716516e12e56_30 : Rule :=
  ⟨"对不列入会议议程的议案，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_716516e12e56_30 (e : Evidence) :
    review check_716516e12e56_30 e = .matched ↔ confirmed check_716516e12e56_30 e :=
  matched_iff check_716516e12e56_30 e
example : tests check_716516e12e56_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十二条（节选）　省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，由主席团决定提请大会全体会议作出相应的决议。
明示承办与办理环节
-/
def check_716516e12e56_32 : Rule :=
  ⟨"省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，", false, .presidium, "主席团", .decision, "决定提请大会全体会议作出相应的决议"⟩
theorem rule_716516e12e56_32 (e : Evidence) :
    review check_716516e12e56_32 e = .matched ↔ confirmed check_716516e12e56_32 e :=
  matched_iff check_716516e12e56_32 e
example : tests check_716516e12e56_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十七条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_716516e12e56_47 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_716516e12e56_47 (e : Evidence) :
    review check_716516e12e56_47 e = .matched ↔ confirmed check_716516e12e56_47 e :=
  matched_iff check_716516e12e56_47 e
example : tests check_716516e12e56_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十条（节选）　表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_716516e12e56_60 : Rule :=
  ⟨"表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_716516e12e56_60 (e : Evidence) :
    review check_716516e12e56_60 e = .matched ↔ confirmed check_716516e12e56_60 e :=
  matched_iff check_716516e12e56_60 e
example : tests check_716516e12e56_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第五十七条（节选）　本条例规定的公路养护和收费公路等事项，需要制定具体办法的，由省人民政府另行制定。
明示承办与办理环节
-/
def check_98c9515980b5_57 : Rule :=
  ⟨"本条例规定的公路养护和收费公路等事项，需要制定具体办法的，", false, .government, "省人民政府", .drafting, "另行制定"⟩
theorem rule_98c9515980b5_57 (e : Evidence) :
    review check_98c9515980b5_57 e = .matched ↔ confirmed check_98c9515980b5_57 e :=
  matched_iff check_98c9515980b5_57 e
example : tests check_98c9515980b5_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十四条（节选）　涉嫌犯罪的，由司法机关依法处理。
明示承办与办理环节
-/
def check_104061040fa4_34 : Rule :=
  ⟨"涉嫌犯罪的，", false, .body, "司法机关", .response, "依法处理"⟩
theorem rule_104061040fa4_34 (e : Evidence) :
    review check_104061040fa4_34 e = .matched ↔ confirmed check_104061040fa4_34 e :=
  matched_iff check_104061040fa4_34 e
example : tests check_104061040fa4_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十五条（节选）　违反本条例第六条规定预售商品房的，由主管部门责令停止预售，
明示承办与办理环节
-/
def check_104061040fa4_35 : Rule :=
  ⟨"违反本条例第六条规定预售商品房的，", false, .department, "主管部门", .order, "责令停止预售"⟩
theorem rule_104061040fa4_35 (e : Evidence) :
    review check_104061040fa4_35 e = .matched ↔ confirmed check_104061040fa4_35 e :=
  matched_iff check_104061040fa4_35 e
example : tests check_104061040fa4_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第四十三条（节选）　涉嫌犯罪的，由司法机关依法处理。
明示承办与办理环节
-/
def check_104061040fa4_43 : Rule :=
  ⟨"涉嫌犯罪的，", false, .body, "司法机关", .response, "依法处理"⟩
theorem rule_104061040fa4_43 (e : Evidence) :
    review check_104061040fa4_43 e = .matched ↔ confirmed check_104061040fa4_43 e :=
  matched_iff check_104061040fa4_43 e
example : tests check_104061040fa4_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十五条（节选）　建设占用未利用地的，应当办理未利用地转用审批手续，由地级以上市人民政府批准；
明示承办与办理环节
-/
def check_1495b88b4382_25 : Rule :=
  ⟨"建设占用未利用地的，应当办理未利用地转用审批手续，", false, .government, "地级以上市人民政府", .approval, "批准"⟩
theorem rule_1495b88b4382_25 (e : Evidence) :
    review check_1495b88b4382_25 e = .matched ↔ confirmed check_1495b88b4382_25 e :=
  matched_iff check_1495b88b4382_25 e
example : tests check_1495b88b4382_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十五条（节选）　被征收土地的所有权人、使用权人未按照征地补偿安置协议交出土地，经催告后仍不履行的，或者在征地补偿安置决定规定的期限内不交出土地的，由县级以上人民政府作出责令交出土地的决定；
明示承办与办理环节
-/
def check_1495b88b4382_35 : Rule :=
  ⟨"被征收土地的所有权人、使用权人未按照征地补偿安置协议交出土地，经催告后仍不履行的，或者在征地补偿安置决定规定的期限内不交出土地的，", false, .government, "县级以上人民政府", .decision, "作出责令交出土地的决定"⟩
theorem rule_1495b88b4382_35 (e : Evidence) :
    review check_1495b88b4382_35 e = .matched ↔ confirmed check_1495b88b4382_35 e :=
  matched_iff check_1495b88b4382_35 e
example : tests check_1495b88b4382_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十二条（节选）　市政交通设施名称的命名、更名，由规划部门提出申请，
明示承办与办理环节
-/
def check_de589094c9ee_22 : Rule :=
  ⟨"市政交通设施名称的命名、更名，", false, .department, "规划部门", .drafting, "提出申请"⟩
theorem rule_de589094c9ee_22 (e : Evidence) :
    review check_de589094c9ee_22 e = .matched ↔ confirmed check_de589094c9ee_22 e :=
  matched_iff check_de589094c9ee_22 e
example : tests check_de589094c9ee_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十八条（节选）　以乡镇、街道以上行政区域名称冠名的地方志书、地方综合年鉴，以及列入地方志工作规划的志书、年鉴、地方史，应当在出版后三个月内，由组织编纂单位将公开出版物和电子文本分别报送同级和上一级人民政府地方志工作机构备案。
明示承办与办理环节
-/
def check_86e00acbdc40_18 : Rule :=
  ⟨"以乡镇、街道以上行政区域名称冠名的地方志书、地方综合年鉴，以及列入地方志工作规划的志书、年鉴、地方史，应当在出版后三个月内，", false, .organization, "组织", .drafting, "编纂单位将公开出版物和电子文本分别报送同级和上一级人民政府地方志工作机构备案"⟩
theorem rule_86e00acbdc40_18 (e : Evidence) :
    review check_86e00acbdc40_18 e = .matched ↔ confirmed check_86e00acbdc40_18 e :=
  matched_iff check_86e00acbdc40_18 e
example : tests check_86e00acbdc40_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二十八条（节选）　单位和个人违反本条例第九条规定，擅自编纂出版以县级以上行政区域名称冠名和以乡镇、街道名称冠名的地方志书、地方综合年鉴的，由县级以上人民政府地方志工作机构提请本级人民政府出版行政主管部门依法查处。
明示承办与办理环节
-/
def check_86e00acbdc40_28 : Rule :=
  ⟨"单位和个人违反本条例第九条规定，擅自编纂出版以县级以上行政区域名称冠名和以乡镇、街道名称冠名的地方志书、地方综合年鉴的，", false, .agency, "县级以上人民政府地方志工作机构", .submission, "提请本级人民政府出版行政主管部门依法查处"⟩
theorem rule_86e00acbdc40_28 (e : Evidence) :
    review check_86e00acbdc40_28 e = .matched ↔ confirmed check_86e00acbdc40_28 e :=
  matched_iff check_86e00acbdc40_28 e
example : tests check_86e00acbdc40_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十八条（节选）　设区的市的人民代表大会及其常务委员会制定的地方性法规报经批准后，由设区的市的人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_a9ef6a47ad76_88 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的地方性法规报经批准后，", false, .standing, "设区的市的人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_a9ef6a47ad76_88 (e : Evidence) :
    review check_a9ef6a47ad76_88 e = .matched ↔ confirmed check_a9ef6a47ad76_88 e :=
  matched_iff check_a9ef6a47ad76_88 e
example : tests check_a9ef6a47ad76_88 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十条（节选）　省人民代表大会及其常务委员会制定的地方性法规，由省人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_a9ef6a47ad76_90 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "省人民代表大会常务委员会", .response, "解释"⟩
theorem rule_a9ef6a47ad76_90 (e : Evidence) :
    review check_a9ef6a47ad76_90 e = .matched ↔ confirmed check_a9ef6a47ad76_90 e :=
  matched_iff check_a9ef6a47ad76_90 e
example : tests check_a9ef6a47ad76_90 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十六条（节选）　设区的市的人民代表大会及其常务委员会制定的地方性法规，由设区的市的人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_a9ef6a47ad76_96 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "设区的市的人民代表大会常务委员会", .response, "解释"⟩
theorem rule_a9ef6a47ad76_96 (e : Evidence) :
    review check_a9ef6a47ad76_96 e = .matched ↔ confirmed check_a9ef6a47ad76_96 e :=
  matched_iff check_a9ef6a47ad76_96 e
example : tests check_a9ef6a47ad76_96 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十七条（节选）　自治县的人民代表大会制定的自治条例和单行条例，由自治县的人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_a9ef6a47ad76_97 : Rule :=
  ⟨"自治县的人民代表大会制定的自治条例和单行条例，", false, .standing, "自治县的人民代表大会常务委员会", .response, "解释"⟩
theorem rule_a9ef6a47ad76_97 (e : Evidence) :
    review check_a9ef6a47ad76_97 e = .matched ↔ confirmed check_a9ef6a47ad76_97 e :=
  matched_iff check_a9ef6a47ad76_97 e
example : tests check_a9ef6a47ad76_97 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十六条（节选）　村庄规划由镇人民政府组织编制，
明示承办与办理环节
-/
def check_af315c3996bd_16 : Rule :=
  ⟨"村庄规划", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_af315c3996bd_16 (e : Evidence) :
    review check_af315c3996bd_16 e = .matched ↔ confirmed check_af315c3996bd_16 e :=
  matched_iff check_af315c3996bd_16 e
example : tests check_af315c3996bd_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十八条（节选）　特定地区总体规划由所在地城市人民政府组织编制，
明示承办与办理环节
-/
def check_af315c3996bd_18 : Rule :=
  ⟨"特定地区总体规划", false, .government, "所在地城市人民政府", .operation, "组织编制"⟩
theorem rule_af315c3996bd_18 (e : Evidence) :
    review check_af315c3996bd_18 e = .matched ↔ confirmed check_af315c3996bd_18 e :=
  matched_iff check_af315c3996bd_18 e
example : tests check_af315c3996bd_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第三条（节选）　城市规划委员会的产生、任期、议事规则等有关事项由地级以上市人民政府作出规定，
明示承办与办理环节
-/
def check_dca7ece526e2_3 : Rule :=
  ⟨"城市规划委员会的产生、任期、议事规则等有关事项", false, .government, "地级以上市人民政府", .decision, "作出规定"⟩
theorem rule_dca7ece526e2_3 (e : Evidence) :
    review check_dca7ece526e2_3 e = .matched ↔ confirmed check_dca7ece526e2_3 e :=
  matched_iff check_dca7ece526e2_3 e
example : tests check_dca7ece526e2_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第二十五条（节选）　市、县人民政府违反本条例规定批准、调整的控制性详细规划无效，由其上一级人民政府责令纠正，
明示承办与办理环节
-/
def check_dca7ece526e2_25 : Rule :=
  ⟨"市、县人民政府违反本条例规定批准、调整的控制性详细规划无效，", false, .government, "其上一级人民政府", .order, "责令纠正"⟩
theorem rule_dca7ece526e2_25 (e : Evidence) :
    review check_dca7ece526e2_25 e = .matched ↔ confirmed check_dca7ece526e2_25 e :=
  matched_iff check_dca7ece526e2_25 e
example : tests check_dca7ece526e2_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第二十八条（节选）　严重违反控制性详细规划的建筑物、构筑物，由城市规划行政主管部门责令拆除，
明示承办与办理环节
-/
def check_dca7ece526e2_28 : Rule :=
  ⟨"严重违反控制性详细规划的建筑物、构筑物，", false, .department, "城市规划行政主管部门", .order, "责令拆除"⟩
theorem rule_dca7ece526e2_28 (e : Evidence) :
    review check_dca7ece526e2_28 e = .matched ↔ confirmed check_dca7ece526e2_28 e :=
  matched_iff check_dca7ece526e2_28 e
example : tests check_dca7ece526e2_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十九条（节选）　宗教团体、宗教院校、宗教活动场所违反本条例第三十三条规定，举办或者参与举办宗教文化学术报告会、研讨会、论坛及其他交流活动未向县级以上人民政府宗教事务部门备案的，或者宗教团体和宗教界人士违反本条例第三十六条规定，开展对外交流活动未办理相应手续的，由宗教事务部门责令停止活动；
明示承办与办理环节
-/
def check_64a6d65d61f0_49 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所违反本条例第三十三条规定，举办或者参与举办宗教文化学术报告会、研讨会、论坛及其他交流活动未向县级以上人民政府宗教事务部门备案的，或者宗教团体和宗教界人士违反本条例第三十六条规定，开展对外交流活动未办理相应手续的，", false, .department, "宗教事务部门", .order, "责令停止活动"⟩
theorem rule_64a6d65d61f0_49 (e : Evidence) :
    review check_64a6d65d61f0_49 e = .matched ↔ confirmed check_64a6d65d61f0_49 e :=
  matched_iff check_64a6d65d61f0_49 e
example : tests check_64a6d65d61f0_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十三条（节选）　区域性、行业性、专业性人民调解委员会委员由设立单位组织推选或者聘任。
明示承办与办理环节
-/
def check_7bba3c8420ee_13 : Rule :=
  ⟨"区域性、行业性、专业性人民调解委员会委员", false, .unit, "设立单位", .operation, "组织推选或者聘任"⟩
theorem rule_7bba3c8420ee_13 (e : Evidence) :
    review check_7bba3c8420ee_13 e = .matched ↔ confirmed check_7bba3c8420ee_13 e :=
  matched_iff check_7bba3c8420ee_13 e
example : tests check_7bba3c8420ee_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十四条（节选）　乡镇、街道人民调解委员会和区域性、行业性、专业性人民调解委员会委员每届任期三至五年，由其所在的人民调解委员会的设立单位决定，
明示承办与办理环节
-/
def check_7bba3c8420ee_14 : Rule :=
  ⟨"乡镇、街道人民调解委员会和区域性、行业性、专业性人民调解委员会委员每届任期三至五年，", false, .unit, "其所在的人民调解委员会的设立单位", .decision, "决定"⟩
theorem rule_7bba3c8420ee_14 (e : Evidence) :
    review check_7bba3c8420ee_14 e = .matched ↔ confirmed check_7bba3c8420ee_14 e :=
  matched_iff check_7bba3c8420ee_14 e
example : tests check_7bba3c8420ee_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第十二条（节选）　村民小组的设立、撤销、更名、范围调整，由村民委员会召集相关村民小组会议讨论后提出，
明示承办与办理环节
-/
def check_232e4e643036_12 : Rule :=
  ⟨"村民小组的设立、撤销、更名、范围调整，", false, .committee, "村民委员会", .operation, "召集相关村民小组会议讨论后提出"⟩
theorem rule_232e4e643036_12 (e : Evidence) :
    review check_232e4e643036_12 e = .matched ↔ confirmed check_232e4e643036_12 e :=
  matched_iff check_232e4e643036_12 e
example : tests check_232e4e643036_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十七条（节选）　残疾人参加县级以上人民政府有关部门举办的文化、体育活动的，其经费由当地人民政府解决。
明示承办与办理环节
-/
def check_effc2d126e0f_47 : Rule :=
  ⟨"残疾人参加县级以上人民政府有关部门举办的文化、体育活动的，其经费", false, .government, "当地人民政府", .response, "解决"⟩
theorem rule_effc2d126e0f_47 (e : Evidence) :
    review check_effc2d126e0f_47 e = .matched ↔ confirmed check_effc2d126e0f_47 e :=
  matched_iff check_effc2d126e0f_47 e
example : tests check_effc2d126e0f_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十二条（节选）　享受政府扶持政策的残疾人社会组织违反本办法第六条第三款规定，未按照规定为残疾人提供优惠服务的，由有关部门依法处理。
明示承办与办理环节
-/
def check_effc2d126e0f_72 : Rule :=
  ⟨"享受政府扶持政策的残疾人社会组织违反本办法第六条第三款规定，未按照规定为残疾人提供优惠服务的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_effc2d126e0f_72 (e : Evidence) :
    review check_effc2d126e0f_72 e = .matched ↔ confirmed check_effc2d126e0f_72 e :=
  matched_iff check_effc2d126e0f_72 e
example : tests check_effc2d126e0f_72 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十二条（节选）　主要负责人工作有严重失误、失职造成重大损失或者恶劣社会影响的，应当引咎辞去领导职务，本人不提出辞职的，由有权机关责令其辞去领导职务。
明示承办与办理环节
-/
def check_7ac62ae1d96d_32 : Rule :=
  ⟨"主要负责人工作有严重失误、失职造成重大损失或者恶劣社会影响的，应当引咎辞去领导职务，本人不提出辞职的，", false, .body, "有权机关", .order, "责令其辞去领导职务"⟩
theorem rule_7ac62ae1d96d_32 (e : Evidence) :
    review check_7ac62ae1d96d_32 e = .matched ↔ confirmed check_7ac62ae1d96d_32 e :=
  matched_iff check_7ac62ae1d96d_32 e
example : tests check_7ac62ae1d96d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第四十九条（节选）　在用人单位与劳动者约定的工资支付日期前，有证据证明用人单位法定代表人、实际经营者或者主要负责人采取逃匿、转移财产等方式逃避支付工资义务的，由人力资源社会保障部门责令其限期支付。
明示承办与办理环节
-/
def check_f9550d03b971_49 : Rule :=
  ⟨"在用人单位与劳动者约定的工资支付日期前，有证据证明用人单位法定代表人、实际经营者或者主要负责人采取逃匿、转移财产等方式逃避支付工资义务的，", false, .department, "人力资源社会保障部门", .order, "责令其限期支付"⟩
theorem rule_f9550d03b971_49 (e : Evidence) :
    review check_f9550d03b971_49 e = .matched ↔ confirmed check_f9550d03b971_49 e :=
  matched_iff check_f9550d03b971_49 e
example : tests check_f9550d03b971_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十一条（节选）　不同层级的监管部门对同一市场主体及其生产经营行为均有监管职权的，原则上由最低一级监管部门实施监管。
明示承办与办理环节
-/
def check_4dc9ee201108_11 : Rule :=
  ⟨"不同层级的监管部门对同一市场主体及其生产经营行为均有监管职权的，原则上", false, .department, "最低一级监管部门", .operation, "实施监管"⟩
theorem rule_4dc9ee201108_11 (e : Evidence) :
    review check_4dc9ee201108_11 e = .matched ↔ confirmed check_4dc9ee201108_11 e :=
  matched_iff check_4dc9ee201108_11 e
example : tests check_4dc9ee201108_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十三条（节选）　本条例规定的降低资质等级和吊销资质证书的行政处罚，由颁发资质证书的机关决定；
明示承办与办理环节
-/
def check_fd2496bc8ea2_53 : Rule :=
  ⟨"本条例规定的降低资质等级和吊销资质证书的行政处罚，", false, .body, "颁发资质证书的机关", .decision, "决定"⟩
theorem rule_fd2496bc8ea2_53 (e : Evidence) :
    review check_fd2496bc8ea2_53 e = .matched ↔ confirmed check_fd2496bc8ea2_53 e :=
  matched_iff check_fd2496bc8ea2_53 e
example : tests check_fd2496bc8ea2_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第三十六条（节选）　经车辆停放地抽检不符合注册登记时国家规定的机动车污染物排放标准规定的机动车，由生态环境主管部门责令限期维修。
明示承办与办理环节
-/
def check_648788fd1c7e_36 : Rule :=
  ⟨"经车辆停放地抽检不符合注册登记时国家规定的机动车污染物排放标准规定的机动车，", false, .department, "生态环境主管部门", .order, "责令限期维修"⟩
theorem rule_648788fd1c7e_36 (e : Evidence) :
    review check_648788fd1c7e_36 e = .matched ↔ confirmed check_648788fd1c7e_36 e :=
  matched_iff check_648788fd1c7e_36 e
example : tests check_648788fd1c7e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十六条（节选）　同一宗权属争议既有林权争议，又有其他土地权属争议，存在管辖争议的，由县级以上人民政府指定受理机构。
明示承办与办理环节
-/
def check_49b213a3db02_26 : Rule :=
  ⟨"同一宗权属争议既有林权争议，又有其他土地权属争议，存在管辖争议的，", false, .government, "县级以上人民政府", .decision, "指定受理机构"⟩
theorem rule_49b213a3db02_26 (e : Evidence) :
    review check_49b213a3db02_26 e = .matched ↔ confirmed check_49b213a3db02_26 e :=
  matched_iff check_49b213a3db02_26 e
example : tests check_49b213a3db02_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第六十一条（节选）　违反本条例第三十条规定，用地单位或者个人在临时使用林地期满后一年内未恢复植被和林业生产条件的，由县级以上人民政府林业主管部门责令限期恢复植被和林业生产条件，
明示承办与办理环节
-/
def check_3dc273cf44ae_61 : Rule :=
  ⟨"违反本条例第三十条规定，用地单位或者个人在临时使用林地期满后一年内未恢复植被和林业生产条件的，", false, .department, "县级以上人民政府林业主管部门", .order, "责令限期恢复植被和林业生产条件"⟩
theorem rule_3dc273cf44ae_61 (e : Evidence) :
    review check_3dc273cf44ae_61 e = .matched ↔ confirmed check_3dc273cf44ae_61 e :=
  matched_iff check_3dc273cf44ae_61 e
example : tests check_3dc273cf44ae_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十七条（节选）　因工程建设影响水文测站功能而导致水文测站需要改建、改造、资料比测等发生的费用，由工程建设单位承担。
明示承办与办理环节
-/
def check_a1b48d54ba55_27 : Rule :=
  ⟨"因工程建设影响水文测站功能而导致水文测站需要改建、改造、资料比测等发生的费用，", false, .unit, "工程建设单位", .operation, "承担"⟩
theorem rule_a1b48d54ba55_27 (e : Evidence) :
    review check_a1b48d54ba55_27 e = .matched ↔ confirmed check_a1b48d54ba55_27 e :=
  matched_iff check_a1b48d54ba55_27 e
example : tests check_a1b48d54ba55_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第九条（节选）　其中珠江河口滩涂的开发利用规划在报省人民政府批准前，应当由水利部珠江水利委员会审查并出具书面意见。
明示承办与办理环节
-/
def check_1097b28602ee_9 : Rule :=
  ⟨"其中珠江河口滩涂的开发利用规划在报省人民政府批准前，应当", false, .committee, "水利部珠江水利委员会", .approval, "审查并出具书面意见"⟩
theorem rule_1097b28602ee_9 (e : Evidence) :
    review check_1097b28602ee_9 e = .matched ↔ confirmed check_1097b28602ee_9 e :=
  matched_iff check_1097b28602ee_9 e
example : tests check_1097b28602ee_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十六条（节选）　护堤护岸林木，由河道管理单位组织营造和管理，
明示承办与办理环节
-/
def check_0a4d2fb00dff_26 : Rule :=
  ⟨"护堤护岸林木，", false, .unit, "河道管理单位", .operation, "组织营造和管理"⟩
theorem rule_0a4d2fb00dff_26 (e : Evidence) :
    review check_0a4d2fb00dff_26 e = .matched ↔ confirmed check_0a4d2fb00dff_26 e :=
  matched_iff check_0a4d2fb00dff_26 e
example : tests check_0a4d2fb00dff_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第十四条（节选）　以下河道采砂由河道所在地的地级以上市人民政府水行政主管部门编制年度采砂计划，
明示承办与办理环节
-/
def check_bdb86caab565_14 : Rule :=
  ⟨"以下河道采砂", false, .department, "河道所在地的地级以上市人民政府水行政主管部门", .drafting, "编制年度采砂计划"⟩
theorem rule_bdb86caab565_14 (e : Evidence) :
    review check_bdb86caab565_14 e = .matched ↔ confirmed check_bdb86caab565_14 e :=
  matched_iff check_bdb86caab565_14 e
example : tests check_bdb86caab565_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第九条（节选）　国家尚未制定统一的测绘技术规范和标准，或者需要省作出具体规定的，由省人民政府测绘行政主管部门制定统一的测绘技术规范和标准；
明示承办与办理环节
-/
def check_ba3a17fc959b_9 : Rule :=
  ⟨"国家尚未制定统一的测绘技术规范和标准，或者需要省作出具体规定的，", false, .department, "省人民政府测绘行政主管部门", .drafting, "制定统一的测绘技术规范和标准"⟩
theorem rule_ba3a17fc959b_9 (e : Evidence) :
    review check_ba3a17fc959b_9 e = .matched ↔ confirmed check_ba3a17fc959b_9 e :=
  matched_iff check_ba3a17fc959b_9 e
example : tests check_ba3a17fc959b_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十五条（节选）　基础测绘成果的检查验收，由同级人民政府测绘行政主管部门组织实施；
明示承办与办理环节
-/
def check_ba3a17fc959b_35 : Rule :=
  ⟨"基础测绘成果的检查验收，", false, .department, "同级人民政府测绘行政主管部门", .operation, "组织实施"⟩
theorem rule_ba3a17fc959b_35 (e : Evidence) :
    review check_ba3a17fc959b_35 e = .matched ↔ confirmed check_ba3a17fc959b_35 e :=
  matched_iff check_ba3a17fc959b_35 e
example : tests check_ba3a17fc959b_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第四十一条（节选）　违反本条例第三十一条规定，渔业船舶未按规定配备和使用渔业安全生产通信指挥系统终端设备，由渔政监督管理机构责令限期改正。
明示承办与办理环节
-/
def check_1f04223f90c3_41 : Rule :=
  ⟨"违反本条例第三十一条规定，渔业船舶未按规定配备和使用渔业安全生产通信指挥系统终端设备，", false, .agency, "渔政监督管理机构", .order, "责令限期改正"⟩
theorem rule_1f04223f90c3_41 (e : Evidence) :
    review check_1f04223f90c3_41 e = .matched ↔ confirmed check_1f04223f90c3_41 e :=
  matched_iff check_1f04223f90c3_41 e
example : tests check_1f04223f90c3_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十一条（节选）　物业保修期内发生的维修费用，由建设单位承担，
明示承办与办理环节
-/
def check_ed8512bba398_61 : Rule :=
  ⟨"物业保修期内发生的维修费用，", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_ed8512bba398_61 (e : Evidence) :
    review check_ed8512bba398_61 e = .matched ↔ confirmed check_ed8512bba398_61 e :=
  matched_iff check_ed8512bba398_61 e
example : tests check_ed8512bba398_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第十七条（节选）　行业协会违反法律、法规被依法责令撤销的，由登记管理机关组织有关专业人员成立清算组，
明示承办与办理环节
-/
def check_1ed78d4841c5_17 : Rule :=
  ⟨"行业协会违反法律、法规被依法责令撤销的，", false, .body, "登记管理机关", .operation, "组织有关专业人员成立清算组"⟩
theorem rule_1ed78d4841c5_17 (e : Evidence) :
    review check_1ed78d4841c5_17 e = .matched ↔ confirmed check_1ed78d4841c5_17 e :=
  matched_iff check_1ed78d4841c5_17 e
example : tests check_1ed78d4841c5_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十一条（节选）　行政机构的设立、撤销、合并或者变更规格、名称，由本级人民政府提出方案，
明示承办与办理环节
-/
def check_1606ed57b61b_11 : Rule :=
  ⟨"行政机构的设立、撤销、合并或者变更规格、名称，", false, .government, "本级人民政府", .drafting, "提出方案"⟩
theorem rule_1606ed57b61b_11 (e : Evidence) :
    review check_1606ed57b61b_11 e = .matched ↔ confirmed check_1606ed57b61b_11 e :=
  matched_iff check_1606ed57b61b_11 e
example : tests check_1606ed57b61b_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十五条（节选）　行政机构需要调整职责的，由该行政机构提出方案，
明示承办与办理环节
-/
def check_1606ed57b61b_15 : Rule :=
  ⟨"行政机构需要调整职责的，", false, .agency, "该行政机构", .drafting, "提出方案"⟩
theorem rule_1606ed57b61b_15 (e : Evidence) :
    review check_1606ed57b61b_15 e = .matched ↔ confirmed check_1606ed57b61b_15 e :=
  matched_iff check_1606ed57b61b_15 e
example : tests check_1606ed57b61b_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十八条（节选）　各级人民政府议事协调机构不单独确定编制，所需要的编制由承担具体工作的行政机构解决。
明示承办与办理环节
-/
def check_1606ed57b61b_28 : Rule :=
  ⟨"各级人民政府议事协调机构不单独确定编制，所需要的编制", false, .agency, "承担具体工作的行政机构", .response, "解决"⟩
theorem rule_1606ed57b61b_28 (e : Evidence) :
    review check_1606ed57b61b_28 e = .matched ↔ confirmed check_1606ed57b61b_28 e :=
  matched_iff check_1606ed57b61b_28 e
example : tests check_1606ed57b61b_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第八条（节选）　国家机关、国有和国有控股企业、财政拨款的事业单位和社会团体应当按照在职职工的一定比例接收学生实习，具体比例由地级以上市人民政府确定。
明示承办与办理环节
-/
def check_ba9d2c273243_8 : Rule :=
  ⟨"国家机关、国有和国有控股企业、财政拨款的事业单位和社会团体应当按照在职职工的一定比例接收学生实习，具体比例", false, .government, "地级以上市人民政府", .decision, "确定"⟩
theorem rule_ba9d2c273243_8 (e : Evidence) :
    review check_ba9d2c273243_8 e = .matched ↔ confirmed check_ba9d2c273243_8 e :=
  matched_iff check_ba9d2c273243_8 e
example : tests check_ba9d2c273243_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第十五条（节选）　见习单位未依法履行见习管理职责的，由县级以上人民政府取消其作为见习基地的资格。
明示承办与办理环节
-/
def check_ba9d2c273243_15 : Rule :=
  ⟨"见习单位未依法履行见习管理职责的，", false, .government, "县级以上人民政府", .response, "取消其作为见习基地的资格"⟩
theorem rule_ba9d2c273243_15 (e : Evidence) :
    review check_ba9d2c273243_15 e = .matched ↔ confirmed check_ba9d2c273243_15 e :=
  matched_iff check_ba9d2c273243_15 e
example : tests check_ba9d2c273243_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
