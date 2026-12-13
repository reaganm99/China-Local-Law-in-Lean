import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第六条（节选）　主任会议处理常务委员会的下列重要日常工作：(一)决定常务委员会会议举行的日期，拟定常务委员会会议议程草案和日程草案，决定常务委员会会议列席人员；(二)提出常务委员会向省人民代表大会的工作报告草案和举行省人民代表大会有关的准备事项，决定提请常务委员会会议审议；(三)拟定常务委员会年度工作要点草案，决定提请常务委员会会议审议，并组织实施；(四)研究省人民代表大会代表视察工作，并组织实施；(五)听取省人民代表大会专门委员会提出的关于代表议案的审议结果报告，决定提请常务委员会会议审议；(六)对省人民政府、省高级人民法院、省人民检察院、省人民代表大会专门委员会向常务委员会提出的议案，决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再提请常务委员会会议审议；(七)对常务委员会组成人员依法提出的议案，决定是否提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再决定是否提请常务委员会会议审议；(八)对常务委员会组成人员依法提出的对省人民政府、省高级人民法院、省人民检察院的质询案，决定交受质询机关答复；(九)研究地方性法规草案和决议、决定草案，决定提请常务委员会会议审议；(十)讨论应由常务委员会任免的人选，决定提请常务委员会会议审议；(十一)听取省人民代表大会法制委员会提出的关于下一级人民代表大会及其常务委员会不适当的决议和决定、省人民政府不适当的决定和命令等规范性文件的审查意见，决定是否提请常务委员会会议审议；(十二)讨论省人民检察院检察长提出的重大案件和其他重大问题，决定提请常务委员会会议审议；(十三)讨论人民群众对省人民政府、省高级人民法院、省人民检察院和国家工作人员的重要申诉和意见；(十四)听取省人民政府及其所属部门、省高级人民法院、省人民检察院的专项工作报告，提出处理意见；(十五)指导和协调省人民代表大会专门委员会的工作，听取专门委员会提出的视察报告、调查报告和其他工作汇报，提出处理意见；(十六)听取常务委员会工作机构的工作汇报，提出处理意见；(十七)讨论市、县、市辖区人民代表大会常务委员会提出的有关事项，提出处理意见；(十八)向常务委员会提出属于常务委员会职权范围内的议案；(十九)讨论全国人民代表大会常务委员会交办的有关事项，提出办理意见；(二十)处理常务委员会授权的事项和法律、法规规定的其他重要日常工作。
列举事项的分项归属
-/
def check_cd2936a0c4cb_6 : Rule :=
  ⟨"主任会议处理常务委员会的下列重要日常工作：", .candidate, ["决定常务委员会会议举行的日期，拟定常务委员会会议议程草案和日程草案，决定常务委员会会议列席人员", "提出常务委员会向省人民代表大会的工作报告草案和举行省人民代表大会有关的准备事项，决定提请常务委员会会议审议", "拟定常务委员会年度工作要点草案，决定提请常务委员会会议审议，并组织实施", "研究省人民代表大会代表视察工作，并组织实施", "听取省人民代表大会专门委员会提出的关于代表议案的审议结果报告，决定提请常务委员会会议审议", "对省人民政府、省高级人民法院、省人民检察院、省人民代表大会专门委员会向常务委员会提出的议案，决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再提请常务委员会会议审议", "对常务委员会组成人员依法提出的议案，决定是否提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再决定是否提请常务委员会会议审议", "对常务委员会组成人员依法提出的对省人民政府、省高级人民法院、省人民检察院的质询案，决定交受质询机关答复", "研究地方性法规草案和决议、决定草案，决定提请常务委员会会议审议", "讨论应由常务委员会任免的人选，决定提请常务委员会会议审议", "听取省人民代表大会法制委员会提出的关于下一级人民代表大会及其常务委员会不适当的决议和决定、省人民政府不适当的决定和命令等规范性文件的审查意见，决定是否提请常务委员会会议审议", "讨论省人民检察院检察长提出的重大案件和其他重大问题，决定提请常务委员会会议审议", "讨论人民群众对省人民政府、省高级人民法院、省人民检察院和国家工作人员的重要申诉和意见", "听取省人民政府及其所属部门、省高级人民法院、省人民检察院的专项工作报告，提出处理意见", "指导和协调省人民代表大会专门委员会的工作，听取专门委员会提出的视察报告、调查报告和其他工作汇报，提出处理意见", "听取常务委员会工作机构的工作汇报，提出处理意见", "讨论市、县、市辖区人民代表大会常务委员会提出的有关事项，提出处理意见", "向常务委员会提出属于常务委员会职权范围内的议案", "讨论全国人民代表大会常务委员会交办的有关事项，提出办理意见", "处理常务委员会授权的事项和法律、法规规定的其他重要日常工作"]⟩
theorem rule_cd2936a0c4cb_6 (e : Evidence) :
    confirmed check_cd2936a0c4cb_6 e = true ↔ e.sameCase = true ∧ e.common check_cd2936a0c4cb_6.head = .yes ∧
      (∃ s ∈ check_cd2936a0c4cb_6.items, matched check_cd2936a0c4cb_6 e s = true) ∧
      (requiresAll check_cd2936a0c4cb_6.mode = true → ∀ s ∈ check_cd2936a0c4cb_6.items, accounted check_cd2936a0c4cb_6 e s = true) :=
  confirmed_iff check_cd2936a0c4cb_6 e
set_option maxRecDepth 4096 in
example : tests check_cd2936a0c4cb_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第九条（节选）　交通运输主管部门及其所属的交通运输综合执法机构依法行使下列公路路政管理职责：（一）宣传、贯彻执行公路路政管理的法律、法规和规章；（二）管理和保护公路、公路用地及公路附属设施；（三）实施公路路政监督检查，维护公路安全、畅通；（四）管理公路两侧建筑控制区；（五）法律、法规、规章规定的其他职责。
职责清单中适用项目的记录
-/
def check_ce5dd1c93fb7_9 : Rule :=
  ⟨"交通运输主管部门及其所属的交通运输综合执法机构依法行使下列公路路政管理职责：", .role, ["宣传、贯彻执行公路路政管理的法律、法规和规章", "管理和保护公路、公路用地及公路附属设施", "实施公路路政监督检查，维护公路安全、畅通", "管理公路两侧建筑控制区", "法律、法规、规章规定的其他职责"]⟩
theorem rule_ce5dd1c93fb7_9 (e : Evidence) :
    confirmed check_ce5dd1c93fb7_9 e = true ↔ e.sameCase = true ∧ e.common check_ce5dd1c93fb7_9.head = .yes ∧
      (∃ s ∈ check_ce5dd1c93fb7_9.items, matched check_ce5dd1c93fb7_9 e s = true) ∧
      (requiresAll check_ce5dd1c93fb7_9.mode = true → ∀ s ∈ check_ce5dd1c93fb7_9.items, accounted check_ce5dd1c93fb7_9 e s = true) :=
  confirmed_iff check_ce5dd1c93fb7_9 e
set_option maxRecDepth 4096 in
example : tests check_ce5dd1c93fb7_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第十一条（节选）　具备下列条件之一的人员，可以申请从事司法鉴定业务：(一)具有与所申请从事的司法鉴定业务相关的高级专业技术职称；(二)具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；(三)具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。
择一事由的触发
-/
def check_f31bf9506cb9_11 : Rule :=
  ⟨"具备下列条件之一的人员，可以申请从事司法鉴定业务：", .reason, ["具有与所申请从事的司法鉴定业务相关的高级专业技术职称", "具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上", "具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能"]⟩
theorem rule_f31bf9506cb9_11 (e : Evidence) :
    confirmed check_f31bf9506cb9_11 e = true ↔ e.sameCase = true ∧ e.common check_f31bf9506cb9_11.head = .yes ∧
      (∃ s ∈ check_f31bf9506cb9_11.items, matched check_f31bf9506cb9_11 e s = true) ∧
      (requiresAll check_f31bf9506cb9_11.mode = true → ∀ s ∈ check_f31bf9506cb9_11.items, accounted check_f31bf9506cb9_11 e s = true) :=
  confirmed_iff check_f31bf9506cb9_11 e
set_option maxRecDepth 4096 in
example : tests check_f31bf9506cb9_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十二条（节选）　普及推广的农业技术必须具备下列条件之一：（一）经农业技术推广行政部门和科学技术行政部门鉴定、发布的农业科研成果或者确认的实用农业技术；（二）经试验示范证明在当地具有先进性、适用性和经济合理性。
择一事由的触发
-/
def check_87477599c5d5_22 : Rule :=
  ⟨"普及推广的农业技术必须具备下列条件之一：", .reason, ["经农业技术推广行政部门和科学技术行政部门鉴定、发布的农业科研成果或者确认的实用农业技术", "经试验示范证明在当地具有先进性、适用性和经济合理性"]⟩
theorem rule_87477599c5d5_22 (e : Evidence) :
    confirmed check_87477599c5d5_22 e = true ↔ e.sameCase = true ∧ e.common check_87477599c5d5_22.head = .yes ∧
      (∃ s ∈ check_87477599c5d5_22.items, matched check_87477599c5d5_22 e s = true) ∧
      (requiresAll check_87477599c5d5_22.mode = true → ∀ s ∈ check_87477599c5d5_22.items, accounted check_87477599c5d5_22 e s = true) :=
  confirmed_iff check_87477599c5d5_22 e
set_option maxRecDepth 4096 in
example : tests check_87477599c5d5_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十七条（节选）　承包方享有下列权利，任何单位、组织和个人不得侵犯：（一）依法享有承包地使用、收益的权利，有权自主组织生产经营和处置产品；（二）依法互换、转让土地承包经营权；（三）依法流转土地经营权；（四）承包地被依法征收、征用、占用的，有权依法获得相应的补偿；（五）法律、行政法规规定的其他权利。
列举禁令的行为命中
-/
def check_e091b4510f99_17 : Rule :=
  ⟨"承包方享有下列权利，任何单位、组织和个人不得侵犯：", .prohibited, ["依法享有承包地使用、收益的权利，有权自主组织生产经营和处置产品", "依法互换、转让土地承包经营权", "依法流转土地经营权", "承包地被依法征收、征用、占用的，有权依法获得相应的补偿", "法律、行政法规规定的其他权利"]⟩
theorem rule_e091b4510f99_17 (e : Evidence) :
    confirmed check_e091b4510f99_17 e = true ↔ e.sameCase = true ∧ e.common check_e091b4510f99_17.head = .yes ∧
      (∃ s ∈ check_e091b4510f99_17.items, matched check_e091b4510f99_17 e s = true) ∧
      (requiresAll check_e091b4510f99_17.mode = true → ∀ s ∈ check_e091b4510f99_17.items, accounted check_e091b4510f99_17 e s = true) :=
  confirmed_iff check_e091b4510f99_17 e
set_option maxRecDepth 4096 in
example : tests check_e091b4510f99_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十五条（节选）　常务委员会依法对下列财政经济工作事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准规划纲要、国民经济和社会发展计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）地方政府债务管理情况；（八）地方金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_269aa5382a83_25 : Rule :=
  ⟨"常务委员会依法对下列财政经济工作事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准规划纲要、国民经济和社会发展计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "地方政府债务管理情况", "地方金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_269aa5382a83_25 (e : Evidence) :
    confirmed check_269aa5382a83_25 e = true ↔ e.sameCase = true ∧ e.common check_269aa5382a83_25.head = .yes ∧
      (∃ s ∈ check_269aa5382a83_25.items, matched check_269aa5382a83_25 e s = true) ∧
      (requiresAll check_269aa5382a83_25.mode = true → ∀ s ∈ check_269aa5382a83_25.items, accounted check_269aa5382a83_25 e s = true) :=
  confirmed_iff check_269aa5382a83_25 e
set_option maxRecDepth 4096 in
example : tests check_269aa5382a83_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第三十三条（节选）　遇有下列特殊情况，经本级人民政府批准，审计机关可以直接持审计通知书实施审计：（一）办理本级人民政府交办，协助查证，以及信访、举报等重大、紧急事项的；（二）被审计单位或者有关人员涉嫌转移、隐匿、篡改、毁弃有关财政收支、财务收支资料，转移、隐匿有关资产或者串通提供伪证等严重违法违规行为的；（三）其他特殊情况。
列举事项的分项归属
-/
def check_b27ad4300a79_33 : Rule :=
  ⟨"遇有下列特殊情况，经本级人民政府批准，审计机关可以直接持审计通知书实施审计：", .candidate, ["办理本级人民政府交办，协助查证，以及信访、举报等重大、紧急事项的", "被审计单位或者有关人员涉嫌转移、隐匿、篡改、毁弃有关财政收支、财务收支资料，转移、隐匿有关资产或者串通提供伪证等严重违法违规行为的", "其他特殊情况"]⟩
theorem rule_b27ad4300a79_33 (e : Evidence) :
    confirmed check_b27ad4300a79_33 e = true ↔ e.sameCase = true ∧ e.common check_b27ad4300a79_33.head = .yes ∧
      (∃ s ∈ check_b27ad4300a79_33.items, matched check_b27ad4300a79_33 e s = true) ∧
      (requiresAll check_b27ad4300a79_33.mode = true → ∀ s ∈ check_b27ad4300a79_33.items, accounted check_b27ad4300a79_33 e s = true) :=
  confirmed_iff check_b27ad4300a79_33 e
set_option maxRecDepth 4096 in
example : tests check_b27ad4300a79_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十一条（节选）　县级以上人民政府教育行政主管部门在招收少数民族考生时，应当执行下列规定：(一)一般普通高中、中师、普通中专招生时，对户籍在农村的少数民族考生在考试总分基础上适当加分；对户籍在城市的少数民族考生，在与汉族考生同等条件下优先录取。(二)高等院校招生时，对民族乡、民族村、少数民族人口较多的村民小组的少数民族考生在全国文化统一考试总分基础上适当加分；对散居在汉族地区的少数民族考生，在与汉族考生同等条件下优先录取。(三)民族院校在规定的文化分数线录取不满时，对少数民族考生，可适当降分，由学校择优录取。(四)民族院校招收少数民族考生的统招预科班，根据国家教育行政主管部门有关降分规定执行，按少数民族考生志愿从高分到低分投档，由学校择优录取。
逐项要求的履行记录
-/
def check_6cb481994a2c_21 : Rule :=
  ⟨"县级以上人民政府教育行政主管部门在招收少数民族考生时，应当执行下列规定：", .duty, ["一般普通高中、中师、普通中专招生时，对户籍在农村的少数民族考生在考试总分基础上适当加分；对户籍在城市的少数民族考生，在与汉族考生同等条件下优先录取", "高等院校招生时，对民族乡、民族村、少数民族人口较多的村民小组的少数民族考生在全国文化统一考试总分基础上适当加分；对散居在汉族地区的少数民族考生，在与汉族考生同等条件下优先录取", "民族院校在规定的文化分数线录取不满时，对少数民族考生，可适当降分，由学校择优录取", "民族院校招收少数民族考生的统招预科班，根据国家教育行政主管部门有关降分规定执行，按少数民族考生志愿从高分到低分投档，由学校择优录取"]⟩
theorem rule_6cb481994a2c_21 (e : Evidence) :
    confirmed check_6cb481994a2c_21 e = true ↔ e.sameCase = true ∧ e.common check_6cb481994a2c_21.head = .yes ∧
      (∃ s ∈ check_6cb481994a2c_21.items, matched check_6cb481994a2c_21 e s = true) ∧
      (requiresAll check_6cb481994a2c_21.mode = true → ∀ s ∈ check_6cb481994a2c_21.items, accounted check_6cb481994a2c_21 e s = true) :=
  confirmed_iff check_6cb481994a2c_21 e
set_option maxRecDepth 4096 in
example : tests check_6cb481994a2c_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十一条（节选）　调处申请均应书面提出，并载明下列事项：（一）申请人的名称，法定代表人或委托代理人的姓名、职务；（二）对方当事人的名称，法定代表人的姓名、职务；（三）请求调处的理由、具体要求和调处方案，并附地形示意图；（四）有关证据材料及其来源，证人的姓名、工作单位或住址。
列举事项的分项归属
-/
def check_a044e6e804ab_11 : Rule :=
  ⟨"调处申请均应书面提出，并载明下列事项：", .candidate, ["申请人的名称，法定代表人或委托代理人的姓名、职务", "对方当事人的名称，法定代表人的姓名、职务", "请求调处的理由、具体要求和调处方案，并附地形示意图", "有关证据材料及其来源，证人的姓名、工作单位或住址"]⟩
theorem rule_a044e6e804ab_11 (e : Evidence) :
    confirmed check_a044e6e804ab_11 e = true ↔ e.sameCase = true ∧ e.common check_a044e6e804ab_11.head = .yes ∧
      (∃ s ∈ check_a044e6e804ab_11.items, matched check_a044e6e804ab_11 e s = true) ∧
      (requiresAll check_a044e6e804ab_11.mode = true → ∀ s ∈ check_a044e6e804ab_11.items, accounted check_a044e6e804ab_11 e s = true) :=
  confirmed_iff check_a044e6e804ab_11 e
set_option maxRecDepth 4096 in
example : tests check_a044e6e804ab_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第五条（节选）　县级以上人民政府广播电视行政部门的主要职责为：（一）根据全省统一规划，制定本行政区域内的广播电视发展规划；（二）负责组织有关广播电视法律、法规的实施；（三）实施广播电视行业管理，对各类广播电视机构进行业务指导和行业监管；（四）管理本级人民政府和上级主管部门授权管理的有关事项。
职责清单中适用项目的记录
-/
def check_3c7c0a43d31e_5 : Rule :=
  ⟨"县级以上人民政府广播电视行政部门的主要职责为：", .role, ["根据全省统一规划，制定本行政区域内的广播电视发展规划", "负责组织有关广播电视法律、法规的实施", "实施广播电视行业管理，对各类广播电视机构进行业务指导和行业监管", "管理本级人民政府和上级主管部门授权管理的有关事项"]⟩
theorem rule_3c7c0a43d31e_5 (e : Evidence) :
    confirmed check_3c7c0a43d31e_5 e = true ↔ e.sameCase = true ∧ e.common check_3c7c0a43d31e_5.head = .yes ∧
      (∃ s ∈ check_3c7c0a43d31e_5.items, matched check_3c7c0a43d31e_5 e s = true) ∧
      (requiresAll check_3c7c0a43d31e_5.mode = true → ∀ s ∈ check_3c7c0a43d31e_5.items, accounted check_3c7c0a43d31e_5 e s = true) :=
  confirmed_iff check_3c7c0a43d31e_5 e
set_option maxRecDepth 4096 in
example : tests check_3c7c0a43d31e_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十条（节选）　下列森林、林木、林地使用权可以依法转让：（一）用材林、经济林、薪炭林的所有权和使用权；（二）用材林、经济林、薪炭林的林地使用权；（三）用材林、经济林、薪炭林的采伐迹地、火烧迹地的林地使用权；（四）国务院规定的其他森林、林木和其他林地使用权。
列举事项的分项归属
-/
def check_9b197cccc512_10 : Rule :=
  ⟨"下列森林、林木、林地使用权可以依法转让：", .candidate, ["用材林、经济林、薪炭林的所有权和使用权", "用材林、经济林、薪炭林的林地使用权", "用材林、经济林、薪炭林的采伐迹地、火烧迹地的林地使用权", "国务院规定的其他森林、林木和其他林地使用权"]⟩
theorem rule_9b197cccc512_10 (e : Evidence) :
    confirmed check_9b197cccc512_10 e = true ↔ e.sameCase = true ∧ e.common check_9b197cccc512_10.head = .yes ∧
      (∃ s ∈ check_9b197cccc512_10.items, matched check_9b197cccc512_10 e s = true) ∧
      (requiresAll check_9b197cccc512_10.mode = true → ∀ s ∈ check_9b197cccc512_10.items, accounted check_9b197cccc512_10 e s = true) :=
  confirmed_iff check_9b197cccc512_10 e
set_option maxRecDepth 4096 in
example : tests check_9b197cccc512_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第九条（节选）　集体企业职工代表大会行使下列职权：（一）制定、修改企业章程，职工奖惩办法和其他重要规章制度。（二）听取和审议企业职工各项社会保险费缴纳情况，业务招待费使用情况，实行厂务公开、履行集体合同和劳动合同情况的报告。（三）审议通过企业经营方针和发展规划，年度经营计划和投资方案，企业改革、改制方案，财务预决算报告，职工培训计划，集体合同草案，厂务公开实施细则，经济责任制方案，劳动用工方案，劳动安全卫生和女职工特殊保护措施；审议决定职工工资调整、奖金分配方案，职工福利基金、公益金使用方案及有关职工生活福利的重大事项。（四）依法选举、罢免、聘用、解聘企业高级管理人员；依照企业章程选举、罢免、更换参加集体协商的职工代表。（五）向政府和有关部门推荐劳动模范和先进工作者。（六）法律、法规和企业章程规定的其他职权。
列举事项的分项归属
-/
def check_e4717c4274ad_9 : Rule :=
  ⟨"集体企业职工代表大会行使下列职权：", .candidate, ["制定、修改企业章程，职工奖惩办法和其他重要规章制度", "听取和审议企业职工各项社会保险费缴纳情况，业务招待费使用情况，实行厂务公开、履行集体合同和劳动合同情况的报告", "审议通过企业经营方针和发展规划，年度经营计划和投资方案，企业改革、改制方案，财务预决算报告，职工培训计划，集体合同草案，厂务公开实施细则，经济责任制方案，劳动用工方案，劳动安全卫生和女职工特殊保护措施；审议决定职工工资调整、奖金分配方案，职工福利基金、公益金使用方案及有关职工生活福利的重大事项", "依法选举、罢免、聘用、解聘企业高级管理人员；依照企业章程选举、罢免、更换参加集体协商的职工代表", "向政府和有关部门推荐劳动模范和先进工作者", "法律、法规和企业章程规定的其他职权"]⟩
theorem rule_e4717c4274ad_9 (e : Evidence) :
    confirmed check_e4717c4274ad_9 e = true ↔ e.sameCase = true ∧ e.common check_e4717c4274ad_9.head = .yes ∧
      (∃ s ∈ check_e4717c4274ad_9.items, matched check_e4717c4274ad_9 e s = true) ∧
      (requiresAll check_e4717c4274ad_9.mode = true → ∀ s ∈ check_e4717c4274ad_9.items, accounted check_e4717c4274ad_9 e s = true) :=
  confirmed_iff check_e4717c4274ad_9 e
set_option maxRecDepth 4096 in
example : tests check_e4717c4274ad_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十条（节选）　非公有制企业职工代表大会行使下列职权：（一）根据企业经营者的要求，听取业主或者经营者关于企业生产经营管理情况和重大技术改造方案，提出意见和建议。（二）协商工资协议、裁减人员方案、劳动安全卫生方案、女职工特殊保护措施、职工奖惩办法、职工福利基金和公益金的使用方案等与职工切身利益密切相关的其他事项。（三）审议通过集体合同草案以及涉及职工权益的重要规章制度。（四）监督企业贯彻实施劳动法及其他有关法律、法规情况，职工各项社会保险费缴纳情况，实行厂务公开情况，签订和履行劳动合同、集体合同的情况。（五）根据企业经营者的要求，民主评议企业经营管理人员，并提出奖惩的建议；选举或者罢免职工一方平等协商的代表以及公司制企业的董事会、监事会中的职工代表。（六）向政府和有关部门推荐劳动模范和先进工作者。（七）依照法律、法规规定，或者经企业与工会协商确定需要由职工代表大会行使的其他职权。
列举事项的分项归属
-/
def check_e4717c4274ad_10 : Rule :=
  ⟨"非公有制企业职工代表大会行使下列职权：", .candidate, ["根据企业经营者的要求，听取业主或者经营者关于企业生产经营管理情况和重大技术改造方案，提出意见和建议", "协商工资协议、裁减人员方案、劳动安全卫生方案、女职工特殊保护措施、职工奖惩办法、职工福利基金和公益金的使用方案等与职工切身利益密切相关的其他事项", "审议通过集体合同草案以及涉及职工权益的重要规章制度", "监督企业贯彻实施劳动法及其他有关法律、法规情况，职工各项社会保险费缴纳情况，实行厂务公开情况，签订和履行劳动合同、集体合同的情况", "根据企业经营者的要求，民主评议企业经营管理人员，并提出奖惩的建议；选举或者罢免职工一方平等协商的代表以及公司制企业的董事会、监事会中的职工代表", "向政府和有关部门推荐劳动模范和先进工作者", "依照法律、法规规定，或者经企业与工会协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_e4717c4274ad_10 (e : Evidence) :
    confirmed check_e4717c4274ad_10 e = true ↔ e.sameCase = true ∧ e.common check_e4717c4274ad_10.head = .yes ∧
      (∃ s ∈ check_e4717c4274ad_10.items, matched check_e4717c4274ad_10 e s = true) ∧
      (requiresAll check_e4717c4274ad_10.mode = true → ∀ s ∈ check_e4717c4274ad_10.items, accounted check_e4717c4274ad_10 e s = true) :=
  confirmed_iff check_e4717c4274ad_10 e
set_option maxRecDepth 4096 in
example : tests check_e4717c4274ad_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十条（节选）　企业、事业单位以及其他组织工会委员会承担职工代表大会的日常工作，履行如下职责：（一）组织职工选举职工代表。（二）提出职工代表大会议题的建议，主持职工代表大会的筹备工作和会议的组织工作。（三）提出职工代表大会主席团、专门委员会或者专门小组的设立方案；组织专门小组或者职工代表开展日常的监督和调查研究，向职工代表大会提出建议。（四）检查督促对职工代表大会决议的执行情况和闭会期间的提案落实情况；动员职工落实职工代表大会决议。（五）向职工进行民主管理的宣传教育，组织职工代表学习政策、业务和管理知识，提高职工代表素质。（六）建立与职工代表的联系制度，受理职工代表的申诉和提案，维护职工代表的合法权益。（七）提名董事会、监事会中的职工代表候选人。（八）组织企业、事业单位以及其他组织民主管理的其他工作。
职责清单中适用项目的记录
-/
def check_e4717c4274ad_30 : Rule :=
  ⟨"企业、事业单位以及其他组织工会委员会承担职工代表大会的日常工作，履行如下职责：", .role, ["组织职工选举职工代表", "提出职工代表大会议题的建议，主持职工代表大会的筹备工作和会议的组织工作", "提出职工代表大会主席团、专门委员会或者专门小组的设立方案；组织专门小组或者职工代表开展日常的监督和调查研究，向职工代表大会提出建议", "检查督促对职工代表大会决议的执行情况和闭会期间的提案落实情况；动员职工落实职工代表大会决议", "向职工进行民主管理的宣传教育，组织职工代表学习政策、业务和管理知识，提高职工代表素质", "建立与职工代表的联系制度，受理职工代表的申诉和提案，维护职工代表的合法权益", "提名董事会、监事会中的职工代表候选人", "组织企业、事业单位以及其他组织民主管理的其他工作"]⟩
theorem rule_e4717c4274ad_30 (e : Evidence) :
    confirmed check_e4717c4274ad_30 e = true ↔ e.sameCase = true ∧ e.common check_e4717c4274ad_30.head = .yes ∧
      (∃ s ∈ check_e4717c4274ad_30.items, matched check_e4717c4274ad_30 e s = true) ∧
      (requiresAll check_e4717c4274ad_30.mode = true → ∀ s ∈ check_e4717c4274ad_30.items, accounted check_e4717c4274ad_30 e s = true) :=
  confirmed_iff check_e4717c4274ad_30 e
set_option maxRecDepth 4096 in
example : tests check_e4717c4274ad_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
