import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十六条（节选）　用人单位的专职工会工作人员的工资、奖金、补贴，由所在单位支付，社会保险和其他福利待遇等与本单位其他职工相同。
指定主体实际经办的核对
-/
def check_14a8966173ab_36 : Rule :=
  ⟨"用人单位的专职工会工作人员的工资、奖金、补贴，由", "所在单位", "支付，社会保险和其他福利待遇等与本单位其他职工相同", .routine⟩
theorem rule_14a8966173ab_36 (e : Evidence) :
    completed check_14a8966173ab_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_14a8966173ab_36.scope = .yes ∧
    e.identity check_14a8966173ab_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14a8966173ab_36.office check_14a8966173ab_36.task = .yes ∧
    e.recorded check_14a8966173ab_36.office check_14a8966173ab_36.task = .yes ∧ routeCheck check_14a8966173ab_36.route e = .yes :=
  completed_iff check_14a8966173ab_36 e
example : tests check_14a8966173ab_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十九条（节选）　工会经费使用办法由自治区总工会制定。
指定主体实际经办的核对
-/
def check_14a8966173ab_39 : Rule :=
  ⟨"工会经费使用办法由", "自治区总工会", "制定", .routine⟩
theorem rule_14a8966173ab_39 (e : Evidence) :
    completed check_14a8966173ab_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_14a8966173ab_39.scope = .yes ∧
    e.identity check_14a8966173ab_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14a8966173ab_39.office check_14a8966173ab_39.task = .yes ∧
    e.recorded check_14a8966173ab_39.office check_14a8966173ab_39.task = .yes ∧ routeCheck check_14a8966173ab_39.route e = .yes :=
  completed_iff check_14a8966173ab_39 e
example : tests check_14a8966173ab_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十五条（节选）　县级以上地方总工会、产业工会及其所属的事业单位和乡镇、街道工会的离、退休人员的经费，由本级人民政府财政负担。
指定主体实际经办的核对
-/
def check_14a8966173ab_45 : Rule :=
  ⟨"县级以上地方总工会、产业工会及其所属的事业单位和乡镇、街道工会的离、退休人员的经费，由", "本级人民政府财政", "负担", .routine⟩
theorem rule_14a8966173ab_45 (e : Evidence) :
    completed check_14a8966173ab_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_14a8966173ab_45.scope = .yes ∧
    e.identity check_14a8966173ab_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14a8966173ab_45.office check_14a8966173ab_45.task = .yes ∧
    e.recorded check_14a8966173ab_45.office check_14a8966173ab_45.task = .yes ∧ routeCheck check_14a8966173ab_45.route e = .yes :=
  completed_iff check_14a8966173ab_45 e
example : tests check_14a8966173ab_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作。
指定主体实际经办的核对
-/
def check_c16c85cf3155_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "负责本行政区域内的文物保护工作", .routine⟩
theorem rule_c16c85cf3155_3 (e : Evidence) :
    completed check_c16c85cf3155_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c16c85cf3155_3.scope = .yes ∧
    e.identity check_c16c85cf3155_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c16c85cf3155_3.office check_c16c85cf3155_3.task = .yes ∧
    e.recorded check_c16c85cf3155_3.office check_c16c85cf3155_3.task = .yes ∧ routeCheck check_c16c85cf3155_3.route e = .yes :=
  completed_iff check_c16c85cf3155_3 e
example : tests check_c16c85cf3155_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二条（节选）　村民委员会向村民会议、村民代表会议负责并报告工作。
指定主体实际经办的核对
-/
def check_9726ff218fbc_2 : Rule :=
  ⟨"村民委员会", "村民委员会", "向村民会议、村民代表会议负责并报告工作", .routine⟩
theorem rule_9726ff218fbc_2 (e : Evidence) :
    completed check_9726ff218fbc_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_9726ff218fbc_2.scope = .yes ∧
    e.identity check_9726ff218fbc_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9726ff218fbc_2.office check_9726ff218fbc_2.task = .yes ∧
    e.recorded check_9726ff218fbc_2.office check_9726ff218fbc_2.task = .yes ∧ routeCheck check_9726ff218fbc_2.route e = .yes :=
  completed_iff check_9726ff218fbc_2 e
example : tests check_9726ff218fbc_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十一条（节选）　村民会议由村民委员会召集。
指定主体实际经办的核对
-/
def check_9726ff218fbc_11 : Rule :=
  ⟨"村民会议由", "村民委员会", "召集", .routine⟩
theorem rule_9726ff218fbc_11 (e : Evidence) :
    completed check_9726ff218fbc_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_9726ff218fbc_11.scope = .yes ∧
    e.identity check_9726ff218fbc_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9726ff218fbc_11.office check_9726ff218fbc_11.task = .yes ∧
    e.recorded check_9726ff218fbc_11.office check_9726ff218fbc_11.task = .yes ∧ routeCheck check_9726ff218fbc_11.route e = .yes :=
  completed_iff check_9726ff218fbc_11 e
example : tests check_9726ff218fbc_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十三条（节选）　村务监督委员会成员由村民会议或者村民代表会议在村民中推选产生，任期与村民委员会相同。
指定主体实际经办的核对
-/
def check_9726ff218fbc_23 : Rule :=
  ⟨"村务监督委员会成员由", "村民会议或者村民代表会议", "在村民中推选产生，任期与村民委员会相同", .routine⟩
theorem rule_9726ff218fbc_23 (e : Evidence) :
    completed check_9726ff218fbc_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_9726ff218fbc_23.scope = .yes ∧
    e.identity check_9726ff218fbc_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9726ff218fbc_23.office check_9726ff218fbc_23.task = .yes ∧
    e.recorded check_9726ff218fbc_23.office check_9726ff218fbc_23.task = .yes ∧ routeCheck check_9726ff218fbc_23.route e = .yes :=
  completed_iff check_9726ff218fbc_23 e
example : tests check_9726ff218fbc_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十六条（节选）　民主评议由村务监督委员会主持。
指定主体实际经办的核对
-/
def check_9726ff218fbc_26 : Rule :=
  ⟨"民主评议由", "村务监督委员会", "主持", .routine⟩
theorem rule_9726ff218fbc_26 (e : Evidence) :
    completed check_9726ff218fbc_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_9726ff218fbc_26.scope = .yes ∧
    e.identity check_9726ff218fbc_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9726ff218fbc_26.office check_9726ff218fbc_26.task = .yes ∧
    e.recorded check_9726ff218fbc_26.office check_9726ff218fbc_26.task = .yes ∧ routeCheck check_9726ff218fbc_26.route e = .yes :=
  completed_iff check_9726ff218fbc_26 e
example : tests check_9726ff218fbc_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第三十条（节选）　自治区基层群众自治指导监督部门按照国家和自治区有关规定组织编制村工作事项指导目录，明确依法自治事项、依法协助事项，进行动态调整并向社会公布。
指定主体实际经办的核对
-/
def check_9726ff218fbc_30 : Rule :=
  ⟨"自治区基层群众自治指导监督部门", "自治区基层群众自治指导监督部门", "按照国家和自治区有关规定组织编制村工作事项指导目录，明确依法自治事项、依法协助事项，进行动态调整并向社会公布", .routine⟩
theorem rule_9726ff218fbc_30 (e : Evidence) :
    completed check_9726ff218fbc_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_9726ff218fbc_30.scope = .yes ∧
    e.identity check_9726ff218fbc_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9726ff218fbc_30.office check_9726ff218fbc_30.task = .yes ∧
    e.recorded check_9726ff218fbc_30.office check_9726ff218fbc_30.task = .yes ∧ routeCheck check_9726ff218fbc_30.route e = .yes :=
  completed_iff check_9726ff218fbc_30 e
example : tests check_9726ff218fbc_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十八条（节选）　通过自学考试，完成中等教育、成人高等教育并取得学历证书的残疾人，由户籍所在地县（市、区）人民政府报销学费。
指定主体实际经办的核对
-/
def check_fba39083c630_18 : Rule :=
  ⟨"通过自学考试，完成中等教育、成人高等教育并取得学历证书的残疾人，由", "户籍所在地县（市、区）人民政府", "报销学费", .routine⟩
theorem rule_fba39083c630_18 (e : Evidence) :
    completed check_fba39083c630_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_fba39083c630_18.scope = .yes ∧
    e.identity check_fba39083c630_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fba39083c630_18.office check_fba39083c630_18.task = .yes ∧
    e.recorded check_fba39083c630_18.office check_fba39083c630_18.task = .yes ∧ routeCheck check_fba39083c630_18.route e = .yes :=
  completed_iff check_fba39083c630_18 e
example : tests check_fba39083c630_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十五条（节选）　鼓励特殊教育学校、职业学校及其他教育培训机构开展多层次残疾人职业技能培训。
指定主体实际经办的核对
-/
def check_fba39083c630_25 : Rule :=
  ⟨"鼓励特殊教育学校、职业学校及其他教育培训机构", "鼓励特殊教育学校、职业学校及其他教育培训机构", "开展多层次残疾人职业技能培训", .routine⟩
theorem rule_fba39083c630_25 (e : Evidence) :
    completed check_fba39083c630_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_fba39083c630_25.scope = .yes ∧
    e.identity check_fba39083c630_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fba39083c630_25.office check_fba39083c630_25.task = .yes ∧
    e.recorded check_fba39083c630_25.office check_fba39083c630_25.task = .yes ∧ routeCheck check_fba39083c630_25.route e = .yes :=
  completed_iff check_fba39083c630_25 e
example : tests check_fba39083c630_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十五条（节选）　鼓励电信、有线电视、供暖、供气、物业、卫生等社会服务机构对贫困残疾人减免相关费用。
指定主体实际经办的核对
-/
def check_fba39083c630_35 : Rule :=
  ⟨"鼓励电信、有线电视、供暖、供气、物业、卫生等社会服务机构", "鼓励电信、有线电视、供暖、供气、物业、卫生等社会服务机构", "对贫困残疾人减免相关费用", .routine⟩
theorem rule_fba39083c630_35 (e : Evidence) :
    completed check_fba39083c630_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_fba39083c630_35.scope = .yes ∧
    e.identity check_fba39083c630_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fba39083c630_35.office check_fba39083c630_35.task = .yes ∧
    e.recorded check_fba39083c630_35.office check_fba39083c630_35.task = .yes ∧ routeCheck check_fba39083c630_35.route e = .yes :=
  completed_iff check_fba39083c630_35 e
example : tests check_fba39083c630_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第九条（节选）　自治区人民政府水行政主管部门负责全区水资源的统一管理和监督工作。
指定主体实际经办的核对
-/
def check_0422c44dafe8_9 : Rule :=
  ⟨"自治区人民政府水行政主管部门", "自治区人民政府水行政主管部门", "负责全区水资源的统一管理和监督工作", .routine⟩
theorem rule_0422c44dafe8_9 (e : Evidence) :
    completed check_0422c44dafe8_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_0422c44dafe8_9.scope = .yes ∧
    e.identity check_0422c44dafe8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0422c44dafe8_9.office check_0422c44dafe8_9.task = .yes ∧
    e.recorded check_0422c44dafe8_9.office check_0422c44dafe8_9.task = .yes ∧ routeCheck check_0422c44dafe8_9.route e = .yes :=
  completed_iff check_0422c44dafe8_9 e
example : tests check_0422c44dafe8_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十六条（节选）　自治区人民政府发展改革主管部门和水行政主管部门负责全区水资源的宏观调配。
指定主体实际经办的核对
-/
def check_0422c44dafe8_36 : Rule :=
  ⟨"自治区人民政府发展改革主管部门和水行政主管部门", "自治区人民政府发展改革主管部门和水行政主管部门", "负责全区水资源的宏观调配", .routine⟩
theorem rule_0422c44dafe8_36 (e : Evidence) :
    completed check_0422c44dafe8_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_0422c44dafe8_36.scope = .yes ∧
    e.identity check_0422c44dafe8_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0422c44dafe8_36.office check_0422c44dafe8_36.task = .yes ∧
    e.recorded check_0422c44dafe8_36.office check_0422c44dafe8_36.task = .yes ∧ routeCheck check_0422c44dafe8_36.route e = .yes :=
  completed_iff check_0422c44dafe8_36 e
example : tests check_0422c44dafe8_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十九条（节选）　取水许可实行分级管理，水资源费按照分级管理权限由水行政主管部门组织征收，纳入财政专户管理。
指定主体实际经办的核对
-/
def check_0422c44dafe8_39 : Rule :=
  ⟨"取水许可实行分级管理，水资源费按照分级管理权限由", "水行政主管部门", "组织征收，纳入财政专户管理", .routine⟩
theorem rule_0422c44dafe8_39 (e : Evidence) :
    completed check_0422c44dafe8_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_0422c44dafe8_39.scope = .yes ∧
    e.identity check_0422c44dafe8_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0422c44dafe8_39.office check_0422c44dafe8_39.task = .yes ∧
    e.recorded check_0422c44dafe8_39.office check_0422c44dafe8_39.task = .yes ∧ routeCheck check_0422c44dafe8_39.route e = .yes :=
  completed_iff check_0422c44dafe8_39 e
example : tests check_0422c44dafe8_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十一条（节选）　自治区支持金融机构对节能领域的直接融资，通过联合贷款、转贷款等方式，为节能项目提供金融服务和信贷。
指定主体实际经办的核对
-/
def check_cc38368cd389_41 : Rule :=
  ⟨"自治区支持金融机构", "自治区支持金融机构", "对节能领域的直接融资，通过联合贷款、转贷款等方式，为节能项目提供金融服务和信贷", .routine⟩
theorem rule_cc38368cd389_41 (e : Evidence) :
    completed check_cc38368cd389_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_cc38368cd389_41.scope = .yes ∧
    e.identity check_cc38368cd389_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cc38368cd389_41.office check_cc38368cd389_41.task = .yes ∧
    e.recorded check_cc38368cd389_41.office check_cc38368cd389_41.task = .yes ∧ routeCheck check_cc38368cd389_41.route e = .yes :=
  completed_iff check_cc38368cd389_41 e
example : tests check_cc38368cd389_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第二十二条（节选）　本办法具体应用中的问题，由自治区人民政府负责解释。
指定主体实际经办的核对
-/
def check_a9b58b671801_22 : Rule :=
  ⟨"本办法具体应用中的问题，由", "自治区人民政府", "负责解释", .routine⟩
theorem rule_a9b58b671801_22 (e : Evidence) :
    completed check_a9b58b671801_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_a9b58b671801_22.scope = .yes ∧
    e.identity check_a9b58b671801_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a9b58b671801_22.office check_a9b58b671801_22.task = .yes ∧
    e.recorded check_a9b58b671801_22.office check_a9b58b671801_22.task = .yes ∧ routeCheck check_a9b58b671801_22.route e = .yes :=
  completed_iff check_a9b58b671801_22 e
example : tests check_a9b58b671801_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第五条（节选）　宣誓仪式由本级人民代表大会常务委员会主任会议组织。
指定主体实际经办的核对
-/
def check_8d5af8915134_5 : Rule :=
  ⟨"宣誓仪式由", "本级人民代表大会常务委员会主任会议", "组织", .routine⟩
theorem rule_8d5af8915134_5 (e : Evidence) :
    completed check_8d5af8915134_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d5af8915134_5.scope = .yes ∧
    e.identity check_8d5af8915134_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d5af8915134_5.office check_8d5af8915134_5.task = .yes ∧
    e.recorded check_8d5af8915134_5.office check_8d5af8915134_5.task = .yes ∧ routeCheck check_8d5af8915134_5.route e = .yes :=
  completed_iff check_8d5af8915134_5 e
example : tests check_8d5af8915134_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第六条（节选）　宣誓仪式由提请任命的人民法院、人民检察院分别组织。
指定主体实际经办的核对
-/
def check_8d5af8915134_6 : Rule :=
  ⟨"宣誓仪式由", "提请任命的人民法院、人民检察院", "分别组织", .routine⟩
theorem rule_8d5af8915134_6 (e : Evidence) :
    completed check_8d5af8915134_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d5af8915134_6.scope = .yes ∧
    e.identity check_8d5af8915134_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d5af8915134_6.office check_8d5af8915134_6.task = .yes ∧
    e.recorded check_8d5af8915134_6.office check_8d5af8915134_6.task = .yes ∧ routeCheck check_8d5af8915134_6.route e = .yes :=
  completed_iff check_8d5af8915134_6 e
example : tests check_8d5af8915134_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第七条（节选）　宣誓仪式由任命机关组织。
指定主体实际经办的核对
-/
def check_8d5af8915134_7 : Rule :=
  ⟨"宣誓仪式由", "任命机关", "组织", .routine⟩
theorem rule_8d5af8915134_7 (e : Evidence) :
    completed check_8d5af8915134_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d5af8915134_7.scope = .yes ∧
    e.identity check_8d5af8915134_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d5af8915134_7.office check_8d5af8915134_7.task = .yes ∧
    e.recorded check_8d5af8915134_7.office check_8d5af8915134_7.task = .yes ∧ routeCheck check_8d5af8915134_7.route e = .yes :=
  completed_iff check_8d5af8915134_7 e
example : tests check_8d5af8915134_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三条（节选）　审计机关根据被审计单位的财政、财务隶属关系或者国有资源、国有资产监督管理关系，确定审计管辖范围。
指定主体实际经办的核对
-/
def check_4fb2fbdb2a09_3 : Rule :=
  ⟨"审计机关", "审计机关", "根据被审计单位的财政、财务隶属关系或者国有资源、国有资产监督管理关系，确定审计管辖范围", .routine⟩
theorem rule_4fb2fbdb2a09_3 (e : Evidence) :
    completed check_4fb2fbdb2a09_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_4fb2fbdb2a09_3.scope = .yes ∧
    e.identity check_4fb2fbdb2a09_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4fb2fbdb2a09_3.office check_4fb2fbdb2a09_3.task = .yes ∧
    e.recorded check_4fb2fbdb2a09_3.office check_4fb2fbdb2a09_3.task = .yes ∧ routeCheck check_4fb2fbdb2a09_3.route e = .yes :=
  completed_iff check_4fb2fbdb2a09_3 e
example : tests check_4fb2fbdb2a09_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十八条（节选）　审计机关对国有企业、国有金融机构和国有资本占控股地位或者主导地位的企业、金融机构的资产、负债、损益以及其他财务收支情况，进行审计监督。
指定主体实际经办的核对
-/
def check_4fb2fbdb2a09_18 : Rule :=
  ⟨"审计机关", "审计机关", "对国有企业、国有金融机构和国有资本占控股地位或者主导地位的企业、金融机构的资产、负债、损益以及其他财务收支情况，进行审计监督", .routine⟩
theorem rule_4fb2fbdb2a09_18 (e : Evidence) :
    completed check_4fb2fbdb2a09_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_4fb2fbdb2a09_18.scope = .yes ∧
    e.identity check_4fb2fbdb2a09_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4fb2fbdb2a09_18.office check_4fb2fbdb2a09_18.task = .yes ∧
    e.recorded check_4fb2fbdb2a09_18.office check_4fb2fbdb2a09_18.task = .yes ∧ routeCheck check_4fb2fbdb2a09_18.route e = .yes :=
  completed_iff check_4fb2fbdb2a09_18 e
example : tests check_4fb2fbdb2a09_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十九条（节选）　审计机关对国有资源、国有资产，进行审计监督。
指定主体实际经办的核对
-/
def check_4fb2fbdb2a09_19 : Rule :=
  ⟨"审计机关", "审计机关", "对国有资源、国有资产，进行审计监督", .routine⟩
theorem rule_4fb2fbdb2a09_19 (e : Evidence) :
    completed check_4fb2fbdb2a09_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_4fb2fbdb2a09_19.scope = .yes ∧
    e.identity check_4fb2fbdb2a09_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4fb2fbdb2a09_19.office check_4fb2fbdb2a09_19.task = .yes ∧
    e.recorded check_4fb2fbdb2a09_19.office check_4fb2fbdb2a09_19.task = .yes ∧ routeCheck check_4fb2fbdb2a09_19.route e = .yes :=
  completed_iff check_4fb2fbdb2a09_19 e
example : tests check_4fb2fbdb2a09_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十二条（节选）　审计机关对国际组织和外国政府提供的援助、贷款项目的财务收支情况，进行审计监督。
指定主体实际经办的核对
-/
def check_4fb2fbdb2a09_22 : Rule :=
  ⟨"审计机关", "审计机关", "对国际组织和外国政府提供的援助、贷款项目的财务收支情况，进行审计监督", .routine⟩
theorem rule_4fb2fbdb2a09_22 (e : Evidence) :
    completed check_4fb2fbdb2a09_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_4fb2fbdb2a09_22.scope = .yes ∧
    e.identity check_4fb2fbdb2a09_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4fb2fbdb2a09_22.office check_4fb2fbdb2a09_22.task = .yes ∧
    e.recorded check_4fb2fbdb2a09_22.office check_4fb2fbdb2a09_22.task = .yes ∧ routeCheck check_4fb2fbdb2a09_22.route e = .yes :=
  completed_iff check_4fb2fbdb2a09_22 e
example : tests check_4fb2fbdb2a09_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第五条（节选）　岩画所在地人民政府负责本行政区域内的岩画保护工作。
指定主体实际经办的核对
-/
def check_67b64eb1b442_5 : Rule :=
  ⟨"岩画所在地人民政府", "岩画所在地人民政府", "负责本行政区域内的岩画保护工作", .routine⟩
theorem rule_67b64eb1b442_5 (e : Evidence) :
    completed check_67b64eb1b442_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_67b64eb1b442_5.scope = .yes ∧
    e.identity check_67b64eb1b442_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67b64eb1b442_5.office check_67b64eb1b442_5.task = .yes ∧
    e.recorded check_67b64eb1b442_5.office check_67b64eb1b442_5.task = .yes ∧ routeCheck check_67b64eb1b442_5.route e = .yes :=
  completed_iff check_67b64eb1b442_5 e
example : tests check_67b64eb1b442_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十六条（节选）　自治区鼓励科研机构开展岩画及防止岩画自然风化研究，并给予经费支持。
指定主体实际经办的核对
-/
def check_67b64eb1b442_26 : Rule :=
  ⟨"自治区鼓励科研机构", "自治区鼓励科研机构", "开展岩画及防止岩画自然风化研究，并给予经费支持", .routine⟩
theorem rule_67b64eb1b442_26 (e : Evidence) :
    completed check_67b64eb1b442_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_67b64eb1b442_26.scope = .yes ∧
    e.identity check_67b64eb1b442_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67b64eb1b442_26.office check_67b64eb1b442_26.task = .yes ∧
    e.recorded check_67b64eb1b442_26.office check_67b64eb1b442_26.task = .yes ∧ routeCheck check_67b64eb1b442_26.route e = .yes :=
  completed_iff check_67b64eb1b442_26 e
example : tests check_67b64eb1b442_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三条（节选）　自治区人民政府住房城乡建设主管部门负责全区建筑活动的监督管理。
指定主体实际经办的核对
-/
def check_270a545e5fe5_3 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", "自治区人民政府住房城乡建设主管部门", "负责全区建筑活动的监督管理", .routine⟩
theorem rule_270a545e5fe5_3 (e : Evidence) :
    completed check_270a545e5fe5_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_270a545e5fe5_3.scope = .yes ∧
    e.identity check_270a545e5fe5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_270a545e5fe5_3.office check_270a545e5fe5_3.task = .yes ∧
    e.recorded check_270a545e5fe5_3.office check_270a545e5fe5_3.task = .yes ∧ routeCheck check_270a545e5fe5_3.route e = .yes :=
  completed_iff check_270a545e5fe5_3 e
example : tests check_270a545e5fe5_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十条（节选）　建筑业企业事业单位在自治区行政区域内从事建筑活动，登录自治区建筑市场监管信息系统上传相关信息，接受住房城乡建设主管部门的监督管理。
指定主体实际经办的核对
-/
def check_270a545e5fe5_10 : Rule :=
  ⟨"建筑业企业事业单位", "建筑业企业事业单位", "在自治区行政区域内从事建筑活动，登录自治区建筑市场监管信息系统上传相关信息，接受住房城乡建设主管部门的监督管理", .routine⟩
theorem rule_270a545e5fe5_10 (e : Evidence) :
    completed check_270a545e5fe5_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_270a545e5fe5_10.scope = .yes ∧
    e.identity check_270a545e5fe5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_270a545e5fe5_10.office check_270a545e5fe5_10.task = .yes ∧
    e.recorded check_270a545e5fe5_10.office check_270a545e5fe5_10.task = .yes ∧ routeCheck check_270a545e5fe5_10.route e = .yes :=
  completed_iff check_270a545e5fe5_10 e
example : tests check_270a545e5fe5_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十二条（节选）　建筑工程概算、预算、费用和工期的定额以及计价办法，由自治区人民政府住房城乡建设主管部门统一制定。
指定主体实际经办的核对
-/
def check_270a545e5fe5_32 : Rule :=
  ⟨"建筑工程概算、预算、费用和工期的定额以及计价办法，由", "自治区人民政府住房城乡建设主管部门", "统一制定", .routine⟩
theorem rule_270a545e5fe5_32 (e : Evidence) :
    completed check_270a545e5fe5_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_270a545e5fe5_32.scope = .yes ∧
    e.identity check_270a545e5fe5_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_270a545e5fe5_32.office check_270a545e5fe5_32.task = .yes ∧
    e.recorded check_270a545e5fe5_32.office check_270a545e5fe5_32.task = .yes ∧ routeCheck check_270a545e5fe5_32.route e = .yes :=
  completed_iff check_270a545e5fe5_32 e
example : tests check_270a545e5fe5_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十二条（节选）　分包单位向总承包单位负责，服从总承包单位对施工现场的安全生产管理。
指定主体实际经办的核对
-/
def check_270a545e5fe5_42 : Rule :=
  ⟨"分包单位", "分包单位", "向总承包单位负责，服从总承包单位对施工现场的安全生产管理", .routine⟩
theorem rule_270a545e5fe5_42 (e : Evidence) :
    completed check_270a545e5fe5_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_270a545e5fe5_42.scope = .yes ∧
    e.identity check_270a545e5fe5_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_270a545e5fe5_42.office check_270a545e5fe5_42.task = .yes ∧
    e.recorded check_270a545e5fe5_42.office check_270a545e5fe5_42.task = .yes ∧ routeCheck check_270a545e5fe5_42.route e = .yes :=
  completed_iff check_270a545e5fe5_42 e
example : tests check_270a545e5fe5_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第九条（节选）　自治区建设行政主管部门对建设工程勘察、设计单位资质及注册执业人员资格实施动态监管，并对企业及从业人员信用信息实施监督管理。
指定主体实际经办的核对
-/
def check_6ee58cbdb214_9 : Rule :=
  ⟨"自治区建设行政主管部门", "自治区建设行政主管部门", "对建设工程勘察、设计单位资质及注册执业人员资格实施动态监管，并对企业及从业人员信用信息实施监督管理", .routine⟩
theorem rule_6ee58cbdb214_9 (e : Evidence) :
    completed check_6ee58cbdb214_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ee58cbdb214_9.scope = .yes ∧
    e.identity check_6ee58cbdb214_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ee58cbdb214_9.office check_6ee58cbdb214_9.task = .yes ∧
    e.recorded check_6ee58cbdb214_9.office check_6ee58cbdb214_9.task = .yes ∧ routeCheck check_6ee58cbdb214_9.route e = .yes :=
  completed_iff check_6ee58cbdb214_9 e
example : tests check_6ee58cbdb214_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十九条（节选）　退回人员返回原征集地后，由原征集地人民政府按照有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_2e6d9f9fe35d_29 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_2e6d9f9fe35d_29 (e : Evidence) :
    completed check_2e6d9f9fe35d_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e6d9f9fe35d_29.scope = .yes ∧
    e.identity check_2e6d9f9fe35d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e6d9f9fe35d_29.office check_2e6d9f9fe35d_29.task = .yes ∧
    e.recorded check_2e6d9f9fe35d_29.office check_2e6d9f9fe35d_29.task = .yes ∧ routeCheck check_2e6d9f9fe35d_29.route e = .yes :=
  completed_iff check_2e6d9f9fe35d_29 e
example : tests check_2e6d9f9fe35d_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十一条（节选）　义务兵家庭优待金标准由自治区人民政府依据全区居民年人均消费支出水平等因素合理确定。
指定主体实际经办的核对
-/
def check_2e6d9f9fe35d_31 : Rule :=
  ⟨"义务兵家庭优待金标准由", "自治区人民政府", "依据全区居民年人均消费支出水平等因素合理确定", .routine⟩
theorem rule_2e6d9f9fe35d_31 (e : Evidence) :
    completed check_2e6d9f9fe35d_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e6d9f9fe35d_31.scope = .yes ∧
    e.identity check_2e6d9f9fe35d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e6d9f9fe35d_31.office check_2e6d9f9fe35d_31.task = .yes ∧
    e.recorded check_2e6d9f9fe35d_31.office check_2e6d9f9fe35d_31.task = .yes ∧ routeCheck check_2e6d9f9fe35d_31.route e = .yes :=
  completed_iff check_2e6d9f9fe35d_31 e
example : tests check_2e6d9f9fe35d_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
指定主体实际经办的核对
-/
def check_2ee503995010_30 : Rule :=
  ⟨"鼓励企业和其他组织", "鼓励企业和其他组织", "在同等条件下优先招用有良好志愿服务记录的志愿者", .routine⟩
theorem rule_2ee503995010_30 (e : Evidence) :
    completed check_2ee503995010_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ee503995010_30.scope = .yes ∧
    e.identity check_2ee503995010_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ee503995010_30.office check_2ee503995010_30.task = .yes ∧
    e.recorded check_2ee503995010_30.office check_2ee503995010_30.task = .yes ∧ routeCheck check_2ee503995010_30.route e = .yes :=
  completed_iff check_2ee503995010_30 e
example : tests check_2ee503995010_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十六条（节选）　对以志愿服务组织、志愿服务活动、志愿者的名义进行营利性活动的组织和个人，由民政、市场监督管理等部门依法查处。
指定主体实际经办的核对
-/
def check_2ee503995010_36 : Rule :=
  ⟨"对以志愿服务组织、志愿服务活动、志愿者的名义进行营利性活动的组织和个人，由", "民政、市场监督管理等部门", "依法查处", .routine⟩
theorem rule_2ee503995010_36 (e : Evidence) :
    completed check_2ee503995010_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ee503995010_36.scope = .yes ∧
    e.identity check_2ee503995010_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ee503995010_36.office check_2ee503995010_36.task = .yes ∧
    e.recorded check_2ee503995010_36.office check_2ee503995010_36.task = .yes ∧ routeCheck check_2ee503995010_36.route e = .yes :=
  completed_iff check_2ee503995010_36 e
example : tests check_2ee503995010_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十条（节选）　自治区人民政府设立“宁夏慈善奖”。
指定主体实际经办的核对
-/
def check_7d1cdf90eea6_50 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "设立“宁夏慈善奖”", .routine⟩
theorem rule_7d1cdf90eea6_50 (e : Evidence) :
    completed check_7d1cdf90eea6_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d1cdf90eea6_50.scope = .yes ∧
    e.identity check_7d1cdf90eea6_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d1cdf90eea6_50.office check_7d1cdf90eea6_50.task = .yes ∧
    e.recorded check_7d1cdf90eea6_50.office check_7d1cdf90eea6_50.task = .yes ∧ routeCheck check_7d1cdf90eea6_50.route e = .yes :=
  completed_iff check_7d1cdf90eea6_50 e
example : tests check_7d1cdf90eea6_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十二条（节选）　河道、水库、水电站、闸坝等工程管理单位或者经营者负责所管辖的承担抗旱防汛功能的工程的维修和养护，加强巡查和监测，保障工程正常运行。
指定主体实际经办的核对
-/
def check_d4cfe08f06ad_12 : Rule :=
  ⟨"河道、水库、水电站、闸坝等工程管理单位或者经营者", "河道、水库、水电站、闸坝等工程管理单位或者经营者", "负责所管辖的承担抗旱防汛功能的工程的维修和养护，加强巡查和监测，保障工程正常运行", .routine⟩
theorem rule_d4cfe08f06ad_12 (e : Evidence) :
    completed check_d4cfe08f06ad_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4cfe08f06ad_12.scope = .yes ∧
    e.identity check_d4cfe08f06ad_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4cfe08f06ad_12.office check_d4cfe08f06ad_12.task = .yes ∧
    e.recorded check_d4cfe08f06ad_12.office check_d4cfe08f06ad_12.task = .yes ∧ routeCheck check_d4cfe08f06ad_12.route e = .yes :=
  completed_iff check_d4cfe08f06ad_12 e
example : tests check_d4cfe08f06ad_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十三条（节选）　自治区人民政府抗旱防汛指挥机构负责实施黄河干流宁夏段和青铜峡、沙坡头水电站的洪水调度。
指定主体实际经办的核对
-/
def check_d4cfe08f06ad_23 : Rule :=
  ⟨"自治区人民政府抗旱防汛指挥机构", "自治区人民政府抗旱防汛指挥机构", "负责实施黄河干流宁夏段和青铜峡、沙坡头水电站的洪水调度", .routine⟩
theorem rule_d4cfe08f06ad_23 (e : Evidence) :
    completed check_d4cfe08f06ad_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4cfe08f06ad_23.scope = .yes ∧
    e.identity check_d4cfe08f06ad_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4cfe08f06ad_23.office check_d4cfe08f06ad_23.task = .yes ∧
    e.recorded check_d4cfe08f06ad_23.office check_d4cfe08f06ad_23.task = .yes ∧ routeCheck check_d4cfe08f06ad_23.route e = .yes :=
  completed_iff check_d4cfe08f06ad_23 e
example : tests check_d4cfe08f06ad_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十八条（节选）　每年的汛期起止时间由自治区人民政府抗旱防汛指挥机构确定并公布。
指定主体实际经办的核对
-/
def check_d4cfe08f06ad_28 : Rule :=
  ⟨"每年的汛期起止时间由", "自治区人民政府抗旱防汛指挥机构", "确定并公布", .routine⟩
theorem rule_d4cfe08f06ad_28 (e : Evidence) :
    completed check_d4cfe08f06ad_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4cfe08f06ad_28.scope = .yes ∧
    e.identity check_d4cfe08f06ad_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4cfe08f06ad_28.office check_d4cfe08f06ad_28.task = .yes ∧
    e.recorded check_d4cfe08f06ad_28.office check_d4cfe08f06ad_28.task = .yes ∧ routeCheck check_d4cfe08f06ad_28.route e = .yes :=
  completed_iff check_d4cfe08f06ad_28 e
example : tests check_d4cfe08f06ad_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第四条（节选）　非税收入的项目目录，由自治区财政部门定期向社会公布。
指定主体实际经办的核对
-/
def check_fbc7bc9088fc_4 : Rule :=
  ⟨"非税收入的项目目录，由", "自治区财政部门", "定期向社会公布", .routine⟩
theorem rule_fbc7bc9088fc_4 (e : Evidence) :
    completed check_fbc7bc9088fc_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_fbc7bc9088fc_4.scope = .yes ∧
    e.identity check_fbc7bc9088fc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fbc7bc9088fc_4.office check_fbc7bc9088fc_4.task = .yes ∧
    e.recorded check_fbc7bc9088fc_4.office check_fbc7bc9088fc_4.task = .yes ∧ routeCheck check_fbc7bc9088fc_4.route e = .yes :=
  completed_iff check_fbc7bc9088fc_4 e
example : tests check_fbc7bc9088fc_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第九条（节选）　鼓励预拌混凝土和预拌砂浆生产企业在生产过程中使用粉煤灰等工业固体废弃物。
指定主体实际经办的核对
-/
def check_d29709da019b_9 : Rule :=
  ⟨"鼓励预拌混凝土和预拌砂浆生产企业", "鼓励预拌混凝土和预拌砂浆生产企业", "在生产过程中使用粉煤灰等工业固体废弃物", .routine⟩
theorem rule_d29709da019b_9 (e : Evidence) :
    completed check_d29709da019b_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_d29709da019b_9.scope = .yes ∧
    e.identity check_d29709da019b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d29709da019b_9.office check_d29709da019b_9.task = .yes ∧
    e.recorded check_d29709da019b_9.office check_d29709da019b_9.task = .yes ∧ routeCheck check_d29709da019b_9.route e = .yes :=
  completed_iff check_d29709da019b_9 e
example : tests check_d29709da019b_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第九条（节选）　公共数据资源平台由自治区人民政府数据主管部门建设和管理。
指定主体实际经办的核对
-/
def check_a517d136b85e_9 : Rule :=
  ⟨"公共数据资源平台由", "自治区人民政府数据主管部门", "建设和管理", .routine⟩
theorem rule_a517d136b85e_9 (e : Evidence) :
    completed check_a517d136b85e_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_a517d136b85e_9.scope = .yes ∧
    e.identity check_a517d136b85e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a517d136b85e_9.office check_a517d136b85e_9.task = .yes ∧
    e.recorded check_a517d136b85e_9.office check_a517d136b85e_9.task = .yes ∧ routeCheck check_a517d136b85e_9.route e = .yes :=
  completed_iff check_a517d136b85e_9 e
example : tests check_a517d136b85e_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十六条（节选）　鼓励企业建立首席数据官制度，推动数据资源合规利用、产品开发、价值挖掘和应用创新。
指定主体实际经办的核对
-/
def check_a517d136b85e_16 : Rule :=
  ⟨"鼓励企业", "鼓励企业", "建立首席数据官制度，推动数据资源合规利用、产品开发、价值挖掘和应用创新", .routine⟩
theorem rule_a517d136b85e_16 (e : Evidence) :
    completed check_a517d136b85e_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_a517d136b85e_16.scope = .yes ∧
    e.identity check_a517d136b85e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a517d136b85e_16.office check_a517d136b85e_16.task = .yes ∧
    e.recorded check_a517d136b85e_16.office check_a517d136b85e_16.task = .yes ∧ routeCheck check_a517d136b85e_16.route e = .yes :=
  completed_iff check_a517d136b85e_16 e
example : tests check_a517d136b85e_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十八条（节选）　鼓励企业按照国家会计制度对数据资源进行会计处理。
指定主体实际经办的核对
-/
def check_a517d136b85e_18 : Rule :=
  ⟨"鼓励企业", "鼓励企业", "按照国家会计制度对数据资源进行会计处理", .routine⟩
theorem rule_a517d136b85e_18 (e : Evidence) :
    completed check_a517d136b85e_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_a517d136b85e_18.scope = .yes ∧
    e.identity check_a517d136b85e_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a517d136b85e_18.office check_a517d136b85e_18.task = .yes ∧
    e.recorded check_a517d136b85e_18.office check_a517d136b85e_18.task = .yes ∧ routeCheck check_a517d136b85e_18.route e = .yes :=
  completed_iff check_a517d136b85e_18 e
example : tests check_a517d136b85e_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十四条（节选）　自然人、法人和非法人组织对合法持有的公共数据以外的数据以及通过数据处理等形成的数据产品和服务，实行市场自主定价。
指定主体实际经办的核对
-/
def check_a517d136b85e_24 : Rule :=
  ⟨"自然人、法人和非法人", "自然人、法人和非法人", "组织对合法持有的公共数据以外的数据以及通过数据处理等形成的数据产品和服务，实行市场自主定价", .routine⟩
theorem rule_a517d136b85e_24 (e : Evidence) :
    completed check_a517d136b85e_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_a517d136b85e_24.scope = .yes ∧
    e.identity check_a517d136b85e_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a517d136b85e_24.office check_a517d136b85e_24.task = .yes ∧
    e.recorded check_a517d136b85e_24.office check_a517d136b85e_24.task = .yes ∧ routeCheck check_a517d136b85e_24.route e = .yes :=
  completed_iff check_a517d136b85e_24 e
example : tests check_a517d136b85e_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十四条（节选）　自治区网信部门按照规定对数据处理者数据出境活动开展指导监督，健全数据出境安全管理制度，会同数据主管部门、国家安全机关等开展数据出境全过程安全评估和监督管理，规范数据出境活动。
指定主体实际经办的核对
-/
def check_a517d136b85e_54 : Rule :=
  ⟨"自治区网信部门", "自治区网信部门", "按照规定对数据处理者数据出境活动开展指导监督，健全数据出境安全管理制度，会同数据主管部门、国家安全机关等开展数据出境全过程安全评估和监督管理，规范数据出境活动", .routine⟩
theorem rule_a517d136b85e_54 (e : Evidence) :
    completed check_a517d136b85e_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_a517d136b85e_54.scope = .yes ∧
    e.identity check_a517d136b85e_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a517d136b85e_54.office check_a517d136b85e_54.task = .yes ∧
    e.recorded check_a517d136b85e_54.office check_a517d136b85e_54.task = .yes ∧ routeCheck check_a517d136b85e_54.route e = .yes :=
  completed_iff check_a517d136b85e_54 e
example : tests check_a517d136b85e_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第六条（节选）　生态环境主管部门对本行政区域内机动车和非道路移动机械排放污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_5131b4984288_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内机动车和非道路移动机械排放污染防治工作实施统一监督管理", .routine⟩
theorem rule_5131b4984288_6 (e : Evidence) :
    completed check_5131b4984288_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5131b4984288_6.scope = .yes ∧
    e.identity check_5131b4984288_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5131b4984288_6.office check_5131b4984288_6.task = .yes ∧
    e.recorded check_5131b4984288_6.office check_5131b4984288_6.task = .yes ∧ routeCheck check_5131b4984288_6.route e = .yes :=
  completed_iff check_5131b4984288_6 e
example : tests check_5131b4984288_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十条（节选）　重点用车单位名录由生态环境主管部门会同有关部门确定并向社会公布。
指定主体共同办理的核对
-/
def check_5131b4984288_10 : Rule :=
  ⟨"重点用车单位名录由", "生态环境主管部门", "会同有关部门确定并向社会公布", .coordination⟩
theorem rule_5131b4984288_10 (e : Evidence) :
    completed check_5131b4984288_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_5131b4984288_10.scope = .yes ∧
    e.identity check_5131b4984288_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5131b4984288_10.office check_5131b4984288_10.task = .yes ∧
    e.recorded check_5131b4984288_10.office check_5131b4984288_10.task = .yes ∧ routeCheck check_5131b4984288_10.route e = .yes :=
  completed_iff check_5131b4984288_10 e
example : tests check_5131b4984288_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第五条（节选）　各级人民政府组织实施、指导村民委员会选举工作所需经费，由本级财政予以保障。
指定主体实际经办的核对
-/
def check_03e8974e4416_5 : Rule :=
  ⟨"各级人民政府组织实施、指导村民委员会选举工作所需经费，由", "本级财政", "予以保障", .routine⟩
theorem rule_03e8974e4416_5 (e : Evidence) :
    completed check_03e8974e4416_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_03e8974e4416_5.scope = .yes ∧
    e.identity check_03e8974e4416_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03e8974e4416_5.office check_03e8974e4416_5.task = .yes ∧
    e.recorded check_03e8974e4416_5.office check_03e8974e4416_5.task = .yes ∧ routeCheck check_03e8974e4416_5.route e = .yes :=
  completed_iff check_03e8974e4416_5 e
example : tests check_03e8974e4416_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十四条（节选）　村民委员会选举结果由村民选举委员会报乡、镇人民政府备案。
指定主体实际经办的核对
-/
def check_03e8974e4416_34 : Rule :=
  ⟨"村民委员会选举结果由", "村民选举委员会", "报乡、镇人民政府备案", .routine⟩
theorem rule_03e8974e4416_34 (e : Evidence) :
    completed check_03e8974e4416_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_03e8974e4416_34.scope = .yes ∧
    e.identity check_03e8974e4416_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03e8974e4416_34.office check_03e8974e4416_34.task = .yes ∧
    e.recorded check_03e8974e4416_34.office check_03e8974e4416_34.task = .yes ∧ routeCheck check_03e8974e4416_34.route e = .yes :=
  completed_iff check_03e8974e4416_34 e
example : tests check_03e8974e4416_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十一条（节选）　表决结果由乡、镇人民政府报县（市、区）人民政府民政部门备案。
指定主体实际经办的核对
-/
def check_03e8974e4416_41 : Rule :=
  ⟨"表决结果由", "乡、镇人民政府", "报县（市、区）人民政府民政部门备案", .routine⟩
theorem rule_03e8974e4416_41 (e : Evidence) :
    completed check_03e8974e4416_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_03e8974e4416_41.scope = .yes ∧
    e.identity check_03e8974e4416_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03e8974e4416_41.office check_03e8974e4416_41.task = .yes ∧
    e.recorded check_03e8974e4416_41.office check_03e8974e4416_41.task = .yes ∧ routeCheck check_03e8974e4416_41.route e = .yes :=
  completed_iff check_03e8974e4416_41 e
example : tests check_03e8974e4416_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十七条（节选）　鼓励和支持枸杞生产经营者开展商业模式创新，构建线上线下相结合的枸杞及其制品现代营销体系。
指定主体实际经办的核对
-/
def check_acb9fa39af93_17 : Rule :=
  ⟨"鼓励和支持枸杞生产经营者", "鼓励和支持枸杞生产经营者", "开展商业模式创新，构建线上线下相结合的枸杞及其制品现代营销体系", .routine⟩
theorem rule_acb9fa39af93_17 (e : Evidence) :
    completed check_acb9fa39af93_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_acb9fa39af93_17.scope = .yes ∧
    e.identity check_acb9fa39af93_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_acb9fa39af93_17.office check_acb9fa39af93_17.task = .yes ∧
    e.recorded check_acb9fa39af93_17.office check_acb9fa39af93_17.task = .yes ∧ routeCheck check_acb9fa39af93_17.route e = .yes :=
  completed_iff check_acb9fa39af93_17 e
example : tests check_acb9fa39af93_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十五条（节选）　鼓励枸杞生产经营者在枸杞及其制品包装上使用防伪查询技术。
指定主体实际经办的核对
-/
def check_acb9fa39af93_35 : Rule :=
  ⟨"鼓励枸杞生产经营者", "鼓励枸杞生产经营者", "在枸杞及其制品包装上使用防伪查询技术", .routine⟩
theorem rule_acb9fa39af93_35 (e : Evidence) :
    completed check_acb9fa39af93_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_acb9fa39af93_35.scope = .yes ∧
    e.identity check_acb9fa39af93_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_acb9fa39af93_35.office check_acb9fa39af93_35.task = .yes ∧
    e.recorded check_acb9fa39af93_35.office check_acb9fa39af93_35.task = .yes ∧ routeCheck check_acb9fa39af93_35.route e = .yes :=
  completed_iff check_acb9fa39af93_35 e
example : tests check_acb9fa39af93_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十五条（节选）　尚未移交进馆档案的开放审核，由档案形成单位或者保管单位负责，并在移交进馆时将档案到期开放建议、密级变更和解除、政府信息公开等情况，书面告知档案馆。
指定主体实际经办的核对
-/
def check_ebb54f093d10_25 : Rule :=
  ⟨"尚未移交进馆档案的开放审核，由", "档案形成单位或者保管单位", "负责，并在移交进馆时将档案到期开放建议、密级变更和解除、政府信息公开等情况，书面告知档案馆", .routine⟩
theorem rule_ebb54f093d10_25 (e : Evidence) :
    completed check_ebb54f093d10_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_ebb54f093d10_25.scope = .yes ∧
    e.identity check_ebb54f093d10_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ebb54f093d10_25.office check_ebb54f093d10_25.task = .yes ∧
    e.recorded check_ebb54f093d10_25.office check_ebb54f093d10_25.task = .yes ∧ routeCheck check_ebb54f093d10_25.route e = .yes :=
  completed_iff check_ebb54f093d10_25 e
example : tests check_ebb54f093d10_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十条（节选）　自治区组织开展中国共产党史、新中国史、改革开放史、社会主义发展史、中华民族发展史宣传教育，引导各族群众牢固树立正确的国家观、历史观、民族观、文化观、宗教观。
指定主体实际经办的核对
-/
def check_486237c3273b_10 : Rule :=
  ⟨"自治区组织", "自治区组织", "开展中国共产党史、新中国史、改革开放史、社会主义发展史、中华民族发展史宣传教育，引导各族群众牢固树立正确的国家观、历史观、民族观、文化观、宗教观", .routine⟩
theorem rule_486237c3273b_10 (e : Evidence) :
    completed check_486237c3273b_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_486237c3273b_10.scope = .yes ∧
    e.identity check_486237c3273b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_486237c3273b_10.office check_486237c3273b_10.task = .yes ∧
    e.recorded check_486237c3273b_10.office check_486237c3273b_10.task = .yes ∧ routeCheck check_486237c3273b_10.route e = .yes :=
  completed_iff check_486237c3273b_10 e
example : tests check_486237c3273b_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十九条（节选）　自治区鼓励民营经济组织依法参与数据要素市场建设，利用数据进行科技研发、咨询服务、产品开发等活动，充分挖掘数据要素价值。
指定主体实际经办的核对
-/
def check_dd13725a4479_29 : Rule :=
  ⟨"自治区鼓励民营经济组织", "自治区鼓励民营经济组织", "依法参与数据要素市场建设，利用数据进行科技研发、咨询服务、产品开发等活动，充分挖掘数据要素价值", .routine⟩
theorem rule_dd13725a4479_29 (e : Evidence) :
    completed check_dd13725a4479_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd13725a4479_29.scope = .yes ∧
    e.identity check_dd13725a4479_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd13725a4479_29.office check_dd13725a4479_29.task = .yes ∧
    e.recorded check_dd13725a4479_29.office check_dd13725a4479_29.task = .yes ∧ routeCheck check_dd13725a4479_29.route e = .yes :=
  completed_iff check_dd13725a4479_29 e
example : tests check_dd13725a4479_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十条（节选）　支持民营经济组织牵头或者参与实施国家、自治区重大科技攻关任务，平等参与实施各类科技计划项目。
指定主体实际经办的核对
-/
def check_dd13725a4479_30 : Rule :=
  ⟨"支持民营经济组织", "支持民营经济组织", "牵头或者参与实施国家、自治区重大科技攻关任务，平等参与实施各类科技计划项目", .routine⟩
theorem rule_dd13725a4479_30 (e : Evidence) :
    completed check_dd13725a4479_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd13725a4479_30.scope = .yes ∧
    e.identity check_dd13725a4479_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd13725a4479_30.office check_dd13725a4479_30.task = .yes ∧
    e.recorded check_dd13725a4479_30.office check_dd13725a4479_30.task = .yes ∧ routeCheck check_dd13725a4479_30.route e = .yes :=
  completed_iff check_dd13725a4479_30 e
example : tests check_dd13725a4479_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十六条（节选）　鼓励民营经济组织制定高于推荐性标准相关技术要求的企业标准、参与国际标准化活动，推动民营经济组织的技术、产品和服务获得国际认证。
指定主体实际经办的核对
-/
def check_dd13725a4479_36 : Rule :=
  ⟨"鼓励民营经济组织", "鼓励民营经济组织", "制定高于推荐性标准相关技术要求的企业标准、参与国际标准化活动，推动民营经济组织的技术、产品和服务获得国际认证", .routine⟩
theorem rule_dd13725a4479_36 (e : Evidence) :
    completed check_dd13725a4479_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd13725a4479_36.scope = .yes ∧
    e.identity check_dd13725a4479_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd13725a4479_36.office check_dd13725a4479_36.task = .yes ∧
    e.recorded check_dd13725a4479_36.office check_dd13725a4479_36.task = .yes ∧ routeCheck check_dd13725a4479_36.route e = .yes :=
  completed_iff check_dd13725a4479_36 e
example : tests check_dd13725a4479_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十七条（节选）　自治区鼓励、支持民营经济组织实施品牌发展战略，引导民营经济组织在重点领域和行业打造区域品牌、特色品牌，支持民营经济组织通过合并、收购、联合等方式进行品牌整合，提升核心竞争力。
指定主体实际经办的核对
-/
def check_dd13725a4479_37 : Rule :=
  ⟨"自治区鼓励、支持民营经济组织", "自治区鼓励、支持民营经济组织", "实施品牌发展战略，引导民营经济组织在重点领域和行业打造区域品牌、特色品牌，支持民营经济组织通过合并、收购、联合等方式进行品牌整合，提升核心竞争力", .routine⟩
theorem rule_dd13725a4479_37 (e : Evidence) :
    completed check_dd13725a4479_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd13725a4479_37.scope = .yes ∧
    e.identity check_dd13725a4479_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd13725a4479_37.office check_dd13725a4479_37.task = .yes ∧
    e.recorded check_dd13725a4479_37.office check_dd13725a4479_37.task = .yes ∧ routeCheck check_dd13725a4479_37.route e = .yes :=
  completed_iff check_dd13725a4479_37 e
example : tests check_dd13725a4479_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十条（节选）　迁移和重建气象台站及其设施所需的费用，由建设单位承担。
指定主体实际经办的核对
-/
def check_4f0ce48c8e81_10 : Rule :=
  ⟨"迁移和重建气象台站及其设施所需的费用，由", "建设单位", "承担", .routine⟩
theorem rule_4f0ce48c8e81_10 (e : Evidence) :
    completed check_4f0ce48c8e81_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_4f0ce48c8e81_10.scope = .yes ∧
    e.identity check_4f0ce48c8e81_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4f0ce48c8e81_10.office check_4f0ce48c8e81_10.task = .yes ∧
    e.recorded check_4f0ce48c8e81_10.office check_4f0ce48c8e81_10.task = .yes ∧ routeCheck check_4f0ce48c8e81_10.route e = .yes :=
  completed_iff check_4f0ce48c8e81_10 e
example : tests check_4f0ce48c8e81_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十七条（节选）　自治区气象主管机构负责组织管理气候可行性论证活动。
指定主体实际经办的核对
-/
def check_3041c040a94d_17 : Rule :=
  ⟨"自治区气象主管机构", "自治区气象主管机构", "负责组织管理气候可行性论证活动", .routine⟩
theorem rule_3041c040a94d_17 (e : Evidence) :
    completed check_3041c040a94d_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_3041c040a94d_17.scope = .yes ∧
    e.identity check_3041c040a94d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3041c040a94d_17.office check_3041c040a94d_17.task = .yes ∧
    e.recorded check_3041c040a94d_17.office check_3041c040a94d_17.task = .yes ∧ routeCheck check_3041c040a94d_17.route e = .yes :=
  completed_iff check_3041c040a94d_17 e
example : tests check_3041c040a94d_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第五条（节选）　生态环境主管部门对本行政区域内水污染防治实施监督管理。
指定主体实际经办的核对
-/
def check_5481e0afd7a1_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内水污染防治实施监督管理", .routine⟩
theorem rule_5481e0afd7a1_5 (e : Evidence) :
    completed check_5481e0afd7a1_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5481e0afd7a1_5.scope = .yes ∧
    e.identity check_5481e0afd7a1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5481e0afd7a1_5.office check_5481e0afd7a1_5.task = .yes ∧
    e.recorded check_5481e0afd7a1_5.office check_5481e0afd7a1_5.task = .yes ∧ routeCheck check_5481e0afd7a1_5.route e = .yes :=
  completed_iff check_5481e0afd7a1_5 e
example : tests check_5481e0afd7a1_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十七条（节选）　跨行政区域界河、沟道断面水资源、水生态环境监测，由上一级人民政府水行政和生态环境主管部门实施，监测结果定期向本级人民政府汇报，并向下一级人民政府通报。
指定主体实际经办的核对
-/
def check_6c459d7cdb52_27 : Rule :=
  ⟨"跨行政区域界河、沟道断面水资源、水生态环境监测，由", "上一级人民政府水行政和生态环境主管部门", "实施，监测结果定期向本级人民政府汇报，并向下一级人民政府通报", .routine⟩
theorem rule_6c459d7cdb52_27 (e : Evidence) :
    completed check_6c459d7cdb52_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_6c459d7cdb52_27.scope = .yes ∧
    e.identity check_6c459d7cdb52_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6c459d7cdb52_27.office check_6c459d7cdb52_27.task = .yes ∧
    e.recorded check_6c459d7cdb52_27.office check_6c459d7cdb52_27.task = .yes ∧ routeCheck check_6c459d7cdb52_27.route e = .yes :=
  completed_iff check_6c459d7cdb52_27 e
example : tests check_6c459d7cdb52_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第九条（节选）　自治区实行排污权有偿使用与交易制度，具体办法由自治区人民政府按照公平、公正、有利于环境质量改善和优化环境资源配置的原则制定。
指定主体实际经办的核对
-/
def check_bed5e5192b3f_9 : Rule :=
  ⟨"自治区实行排污权有偿使用与交易制度，具体办法由", "自治区人民政府", "按照公平、公正、有利于环境质量改善和优化环境资源配置的原则制定", .routine⟩
theorem rule_bed5e5192b3f_9 (e : Evidence) :
    completed check_bed5e5192b3f_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_bed5e5192b3f_9.scope = .yes ∧
    e.identity check_bed5e5192b3f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bed5e5192b3f_9.office check_bed5e5192b3f_9.task = .yes ∧
    e.recorded check_bed5e5192b3f_9.office check_bed5e5192b3f_9.task = .yes ∧ routeCheck check_bed5e5192b3f_9.route e = .yes :=
  completed_iff check_bed5e5192b3f_9 e
example : tests check_bed5e5192b3f_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第七条（节选）　各级河长湖长组织领导本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
指定主体实际经办的核对
-/
def check_2bc87f90eaa3_7 : Rule :=
  ⟨"各级河长湖长组织", "各级河长湖长组织", "领导本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作", .routine⟩
theorem rule_2bc87f90eaa3_7 (e : Evidence) :
    completed check_2bc87f90eaa3_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_2bc87f90eaa3_7.scope = .yes ∧
    e.identity check_2bc87f90eaa3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2bc87f90eaa3_7.office check_2bc87f90eaa3_7.task = .yes ∧
    e.recorded check_2bc87f90eaa3_7.office check_2bc87f90eaa3_7.task = .yes ∧ routeCheck check_2bc87f90eaa3_7.route e = .yes :=
  completed_iff check_2bc87f90eaa3_7 e
example : tests check_2bc87f90eaa3_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十条（节选）　经济困难的标准不低于自治区城乡居民最低生活保障标准的二倍，具体标准由自治区人民政府确定，并实行动态调整。
指定主体实际经办的核对
-/
def check_35eb53f3edd1_10 : Rule :=
  ⟨"经济困难的标准不低于自治区城乡居民最低生活保障标准的二倍，具体标准由", "自治区人民政府", "确定，并实行动态调整", .routine⟩
theorem rule_35eb53f3edd1_10 (e : Evidence) :
    completed check_35eb53f3edd1_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_35eb53f3edd1_10.scope = .yes ∧
    e.identity check_35eb53f3edd1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_35eb53f3edd1_10.office check_35eb53f3edd1_10.task = .yes ∧
    e.recorded check_35eb53f3edd1_10.office check_35eb53f3edd1_10.task = .yes ∧ routeCheck check_35eb53f3edd1_10.route e = .yes :=
  completed_iff check_35eb53f3edd1_10 e
example : tests check_35eb53f3edd1_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十一条（节选）　自治区人民政府司法行政部门会同同级财政部门，根据自治区经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等因素，制定法律援助补贴标准，并实行动态调整。
指定主体共同办理的核对
-/
def check_35eb53f3edd1_31 : Rule :=
  ⟨"自治区人民政府司法行政部门", "自治区人民政府司法行政部门", "会同同级财政部门，根据自治区经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等因素，制定法律援助补贴标准，并实行动态调整", .coordination⟩
theorem rule_35eb53f3edd1_31 (e : Evidence) :
    completed check_35eb53f3edd1_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_35eb53f3edd1_31.scope = .yes ∧
    e.identity check_35eb53f3edd1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_35eb53f3edd1_31.office check_35eb53f3edd1_31.task = .yes ∧
    e.recorded check_35eb53f3edd1_31.office check_35eb53f3edd1_31.task = .yes ∧ routeCheck check_35eb53f3edd1_31.route e = .yes :=
  completed_iff check_35eb53f3edd1_31 e
example : tests check_35eb53f3edd1_31 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第八条（节选）　自治区人民政府自然资源主管部门在法定职责范围内负责审查、审批测绘资质，并发放《测绘资质证书》。
指定主体实际经办的核对
-/
def check_2ddb56b6a1aa_8 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", "自治区人民政府自然资源主管部门", "在法定职责范围内负责审查、审批测绘资质，并发放《测绘资质证书》", .routine⟩
theorem rule_2ddb56b6a1aa_8 (e : Evidence) :
    completed check_2ddb56b6a1aa_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ddb56b6a1aa_8.scope = .yes ∧
    e.identity check_2ddb56b6a1aa_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ddb56b6a1aa_8.office check_2ddb56b6a1aa_8.task = .yes ∧
    e.recorded check_2ddb56b6a1aa_8.office check_2ddb56b6a1aa_8.task = .yes ∧ routeCheck check_2ddb56b6a1aa_8.route e = .yes :=
  completed_iff check_2ddb56b6a1aa_8 e
example : tests check_2ddb56b6a1aa_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十六条（节选）　自治区林业草原主管部门会同有关部门制定自治区级重要湿地认定标准。
指定主体共同办理的核对
-/
def check_d54ad78be947_16 : Rule :=
  ⟨"自治区林业草原主管部门", "自治区林业草原主管部门", "会同有关部门制定自治区级重要湿地认定标准", .coordination⟩
theorem rule_d54ad78be947_16 (e : Evidence) :
    completed check_d54ad78be947_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_d54ad78be947_16.scope = .yes ∧
    e.identity check_d54ad78be947_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d54ad78be947_16.office check_d54ad78be947_16.task = .yes ∧
    e.recorded check_d54ad78be947_16.office check_d54ad78be947_16.task = .yes ∧ routeCheck check_d54ad78be947_16.route e = .yes :=
  completed_iff check_d54ad78be947_16 e
example : tests check_d54ad78be947_16 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十一条（节选）　瓶装燃气实行统一配送服务制度，由瓶装燃气经营企业及时、安全地向燃气用户配送并现场进行接装。
指定主体实际经办的核对
-/
def check_31dd8a21a374_21 : Rule :=
  ⟨"瓶装燃气实行统一配送服务制度，由", "瓶装燃气经营企业", "及时、安全地向燃气用户配送并现场进行接装", .routine⟩
theorem rule_31dd8a21a374_21 (e : Evidence) :
    completed check_31dd8a21a374_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_31dd8a21a374_21.scope = .yes ∧
    e.identity check_31dd8a21a374_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_31dd8a21a374_21.office check_31dd8a21a374_21.task = .yes ∧
    e.recorded check_31dd8a21a374_21.office check_31dd8a21a374_21.task = .yes ∧ routeCheck check_31dd8a21a374_21.route e = .yes :=
  completed_iff check_31dd8a21a374_21 e
example : tests check_31dd8a21a374_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十五条（节选）　安全保护措施所需费用由建设单位或者施工单位承担。
指定主体实际经办的核对
-/
def check_31dd8a21a374_35 : Rule :=
  ⟨"安全保护措施所需费用由", "建设单位或者施工单位", "承担", .routine⟩
theorem rule_31dd8a21a374_35 (e : Evidence) :
    completed check_31dd8a21a374_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_31dd8a21a374_35.scope = .yes ∧
    e.identity check_31dd8a21a374_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_31dd8a21a374_35.office check_31dd8a21a374_35.task = .yes ∧
    e.recorded check_31dd8a21a374_35.office check_31dd8a21a374_35.task = .yes ∧ routeCheck check_31dd8a21a374_35.route e = .yes :=
  completed_iff check_31dd8a21a374_35 e
example : tests check_31dd8a21a374_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三条（节选）　街道办事处、乡（镇）人民政府在房地产行政主管部门的指导下，具体负责组织、指导业主大会成立和业主委员会换届工作，监督业主大会和业主委员会依法履行职责，调解业主、业主委员会与物业服务企业之间的管理纠纷，协调物业管理工作。
指定主体实际经办的核对
-/
def check_165598f092ac_3 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "街道办事处、乡（镇）人民政府", "在房地产行政主管部门的指导下，具体负责组织、指导业主大会成立和业主委员会换届工作，监督业主大会和业主委员会依法履行职责，调解业主、业主委员会与物业服务企业之间的管理纠纷，协调物业管理工作", .routine⟩
theorem rule_165598f092ac_3 (e : Evidence) :
    completed check_165598f092ac_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_165598f092ac_3.scope = .yes ∧
    e.identity check_165598f092ac_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_165598f092ac_3.office check_165598f092ac_3.task = .yes ∧
    e.recorded check_165598f092ac_3.office check_165598f092ac_3.task = .yes ∧ routeCheck check_165598f092ac_3.route e = .yes :=
  completed_iff check_165598f092ac_3 e
example : tests check_165598f092ac_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第七条（节选）　建设单位承担前期物业服务责任。
指定主体实际经办的核对
-/
def check_165598f092ac_7 : Rule :=
  ⟨"建设单位", "建设单位", "承担前期物业服务责任", .routine⟩
theorem rule_165598f092ac_7 (e : Evidence) :
    completed check_165598f092ac_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_165598f092ac_7.scope = .yes ∧
    e.identity check_165598f092ac_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_165598f092ac_7.office check_165598f092ac_7.task = .yes ∧
    e.recorded check_165598f092ac_7.office check_165598f092ac_7.task = .yes ∧ routeCheck check_165598f092ac_7.route e = .yes :=
  completed_iff check_165598f092ac_7 e
example : tests check_165598f092ac_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十一条（节选）　业主对物业管理区域共有部分实施共同管理，监督物业服务企业履行物业服务合同。
指定主体实际经办的核对
-/
def check_165598f092ac_11 : Rule :=
  ⟨"业主", "业主", "对物业管理区域共有部分实施共同管理，监督物业服务企业履行物业服务合同", .routine⟩
theorem rule_165598f092ac_11 (e : Evidence) :
    completed check_165598f092ac_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_165598f092ac_11.scope = .yes ∧
    e.identity check_165598f092ac_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_165598f092ac_11.office check_165598f092ac_11.task = .yes ∧
    e.recorded check_165598f092ac_11.office check_165598f092ac_11.task = .yes ∧ routeCheck check_165598f092ac_11.route e = .yes :=
  completed_iff check_165598f092ac_11 e
example : tests check_165598f092ac_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十八条（节选）　旧住宅区、分散小区物业服务事项、服务标准、服务费用等，根据物业的具体情况，由过半数业主或者业主代表、承包人和街道办事处、乡（镇）人民政府共同商定。
指定主体共同办理的核对
-/
def check_165598f092ac_28 : Rule :=
  ⟨"旧住宅区、分散小区物业服务事项、服务标准、服务费用等，根据物业的具体情况，由", "过半数业主或者业主代表、承包人和街道办事处、乡（镇）人民政府", "共同商定", .coordination⟩
theorem rule_165598f092ac_28 (e : Evidence) :
    completed check_165598f092ac_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_165598f092ac_28.scope = .yes ∧
    e.identity check_165598f092ac_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_165598f092ac_28.office check_165598f092ac_28.task = .yes ∧
    e.recorded check_165598f092ac_28.office check_165598f092ac_28.task = .yes ∧ routeCheck check_165598f092ac_28.route e = .yes :=
  completed_iff check_165598f092ac_28 e
example : tests check_165598f092ac_28 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十四条（节选）　自治区人民政府按照国家规定对设区的市、县（市、区）人民政府生态保护红线保护成效进行考核。
指定主体实际经办的核对
-/
def check_b3316b2921b1_24 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "按照国家规定对设区的市、县（市、区）人民政府生态保护红线保护成效进行考核", .routine⟩
theorem rule_b3316b2921b1_24 (e : Evidence) :
    completed check_b3316b2921b1_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3316b2921b1_24.scope = .yes ∧
    e.identity check_b3316b2921b1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3316b2921b1_24.office check_b3316b2921b1_24.task = .yes ∧
    e.recorded check_b3316b2921b1_24.office check_b3316b2921b1_24.task = .yes ∧ routeCheck check_b3316b2921b1_24.route e = .yes :=
  completed_iff check_b3316b2921b1_24 e
example : tests check_b3316b2921b1_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第六条（节选）　生态环境主管部门对本行政区域内生态环境保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_9caedf8acae3_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内生态环境保护工作实施统一监督管理", .routine⟩
theorem rule_9caedf8acae3_6 (e : Evidence) :
    completed check_9caedf8acae3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9caedf8acae3_6.scope = .yes ∧
    e.identity check_9caedf8acae3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9caedf8acae3_6.office check_9caedf8acae3_6.task = .yes ∧
    e.recorded check_9caedf8acae3_6.office check_9caedf8acae3_6.task = .yes ∧ routeCheck check_9caedf8acae3_6.route e = .yes :=
  completed_iff check_9caedf8acae3_6 e
example : tests check_9caedf8acae3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十条（节选）　生态环境监测机构、实行排污许可管理和其他负有法定监测义务的企业事业单位及其负责人对监测数据的真实性、准确性和完整性负责。
指定主体实际经办的核对
-/
def check_9caedf8acae3_20 : Rule :=
  ⟨"生态环境监测机构、实行排污许可管理和其他负有法定监测义务的企业事业单位及其负责人", "生态环境监测机构、实行排污许可管理和其他负有法定监测义务的企业事业单位及其负责人", "对监测数据的真实性、准确性和完整性负责", .routine⟩
theorem rule_9caedf8acae3_20 (e : Evidence) :
    completed check_9caedf8acae3_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_9caedf8acae3_20.scope = .yes ∧
    e.identity check_9caedf8acae3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9caedf8acae3_20.office check_9caedf8acae3_20.task = .yes ∧
    e.recorded check_9caedf8acae3_20.office check_9caedf8acae3_20.task = .yes ∧ routeCheck check_9caedf8acae3_20.route e = .yes :=
  completed_iff check_9caedf8acae3_20 e
example : tests check_9caedf8acae3_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十六条（节选）　环境信息依法披露企业名单，由设区的市人民政府生态环境主管部门会同有关部门按照国家和自治区有关规定确定，实行动态调整，并向社会公开。
指定主体共同办理的核对
-/
def check_9caedf8acae3_46 : Rule :=
  ⟨"环境信息依法披露企业名单，由", "设区的市人民政府生态环境主管部门", "会同有关部门按照国家和自治区有关规定确定，实行动态调整，并向社会公开", .coordination⟩
theorem rule_9caedf8acae3_46 (e : Evidence) :
    completed check_9caedf8acae3_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_9caedf8acae3_46.scope = .yes ∧
    e.identity check_9caedf8acae3_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9caedf8acae3_46.office check_9caedf8acae3_46.task = .yes ∧
    e.recorded check_9caedf8acae3_46.office check_9caedf8acae3_46.task = .yes ∧ routeCheck check_9caedf8acae3_46.route e = .yes :=
  completed_iff check_9caedf8acae3_46 e
example : tests check_9caedf8acae3_46 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十六条（节选）　无害化处理的费用和损失，由政府财政按照相关规定予以适当补贴。
指定主体实际经办的核对
-/
def check_1c587638c036_26 : Rule :=
  ⟨"无害化处理的费用和损失，由", "政府财政", "按照相关规定予以适当补贴", .routine⟩
theorem rule_1c587638c036_26 (e : Evidence) :
    completed check_1c587638c036_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c587638c036_26.scope = .yes ∧
    e.identity check_1c587638c036_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c587638c036_26.office check_1c587638c036_26.task = .yes ∧
    e.recorded check_1c587638c036_26.office check_1c587638c036_26.task = .yes ∧ routeCheck check_1c587638c036_26.route e = .yes :=
  completed_iff check_1c587638c036_26 e
example : tests check_1c587638c036_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十条（节选）　技术调查官选聘和管理的具体办法，由自治区负有知识产权管理职责的部门与司法机关另行制定。
指定主体实际经办的核对
-/
def check_34823ee79c50_20 : Rule :=
  ⟨"技术调查官选聘和管理的具体办法，由", "自治区负有知识产权管理职责的部门与司法机关", "另行制定", .routine⟩
theorem rule_34823ee79c50_20 (e : Evidence) :
    completed check_34823ee79c50_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_34823ee79c50_20.scope = .yes ∧
    e.identity check_34823ee79c50_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34823ee79c50_20.office check_34823ee79c50_20.task = .yes ∧
    e.recorded check_34823ee79c50_20.office check_34823ee79c50_20.task = .yes ∧ routeCheck check_34823ee79c50_20.route e = .yes :=
  completed_iff check_34823ee79c50_20 e
example : tests check_34823ee79c50_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十七条（节选）　鼓励、支持仲裁机构开展知识产权仲裁业务，引导当事人运用仲裁方式解决知识产权纠纷。
指定主体实际经办的核对
-/
def check_34823ee79c50_27 : Rule :=
  ⟨"鼓励、支持仲裁机构", "鼓励、支持仲裁机构", "开展知识产权仲裁业务，引导当事人运用仲裁方式解决知识产权纠纷", .routine⟩
theorem rule_34823ee79c50_27 (e : Evidence) :
    completed check_34823ee79c50_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_34823ee79c50_27.scope = .yes ∧
    e.identity check_34823ee79c50_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34823ee79c50_27.office check_34823ee79c50_27.task = .yes ∧
    e.recorded check_34823ee79c50_27.office check_34823ee79c50_27.task = .yes ∧ routeCheck check_34823ee79c50_27.route e = .yes :=
  completed_iff check_34823ee79c50_27 e
example : tests check_34823ee79c50_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十四条（节选）　鼓励自然人、法人和非法人组织在交易、投资、合作等活动中，约定知识产权承诺内容以及相应的违约责任。
指定主体实际经办的核对
-/
def check_34823ee79c50_34 : Rule :=
  ⟨"鼓励自然人、法人和非法人组织", "鼓励自然人、法人和非法人组织", "在交易、投资、合作等活动中，约定知识产权承诺内容以及相应的违约责任", .routine⟩
theorem rule_34823ee79c50_34 (e : Evidence) :
    completed check_34823ee79c50_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_34823ee79c50_34.scope = .yes ∧
    e.identity check_34823ee79c50_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34823ee79c50_34.office check_34823ee79c50_34.task = .yes ∧
    e.recorded check_34823ee79c50_34.office check_34823ee79c50_34.task = .yes ∧ routeCheck check_34823ee79c50_34.route e = .yes :=
  completed_iff check_34823ee79c50_34 e
example : tests check_34823ee79c50_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十四条（节选）　鼓励自然人、法人和非法人组织申请集成电路布图设计专用权登记，支持布图设计权利人加强权利运用，推动集成电路技术创新。
指定主体实际经办的核对
-/
def check_34823ee79c50_44 : Rule :=
  ⟨"鼓励自然人、法人和非法人", "鼓励自然人、法人和非法人", "组织申请集成电路布图设计专用权登记，支持布图设计权利人加强权利运用，推动集成电路技术创新", .routine⟩
theorem rule_34823ee79c50_44 (e : Evidence) :
    completed check_34823ee79c50_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_34823ee79c50_44.scope = .yes ∧
    e.identity check_34823ee79c50_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34823ee79c50_44.office check_34823ee79c50_44.task = .yes ∧
    e.recorded check_34823ee79c50_44.office check_34823ee79c50_44.task = .yes ∧ routeCheck check_34823ee79c50_44.route e = .yes :=
  completed_iff check_34823ee79c50_44 e
example : tests check_34823ee79c50_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第八条（节选）　自治区人民政府自然资源主管部门负责全区矿产资源勘查、开采和矿区生态修复等活动的监督管理工作。
指定主体实际经办的核对
-/
def check_c3bf56cf6a9a_8 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", "自治区人民政府自然资源主管部门", "负责全区矿产资源勘查、开采和矿区生态修复等活动的监督管理工作", .routine⟩
theorem rule_c3bf56cf6a9a_8 (e : Evidence) :
    completed check_c3bf56cf6a9a_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3bf56cf6a9a_8.scope = .yes ∧
    e.identity check_c3bf56cf6a9a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3bf56cf6a9a_8.office check_c3bf56cf6a9a_8.task = .yes ∧
    e.recorded check_c3bf56cf6a9a_8.office check_c3bf56cf6a9a_8.task = .yes ∧ routeCheck check_c3bf56cf6a9a_8.route e = .yes :=
  completed_iff check_c3bf56cf6a9a_8 e
example : tests check_c3bf56cf6a9a_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十五条（节选）　自治区人民政府建立统一社会信用代码制度，将统一社会信用代码作为关联匹配市场主体信用信息的唯一标识。
指定主体实际经办的核对
-/
def check_54615066a49c_25 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立统一社会信用代码制度，将统一社会信用代码作为关联匹配市场主体信用信息的唯一标识", .routine⟩
theorem rule_54615066a49c_25 (e : Evidence) :
    completed check_54615066a49c_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_54615066a49c_25.scope = .yes ∧
    e.identity check_54615066a49c_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54615066a49c_25.office check_54615066a49c_25.task = .yes ∧
    e.recorded check_54615066a49c_25.office check_54615066a49c_25.task = .yes ∧ routeCheck check_54615066a49c_25.route e = .yes :=
  completed_iff check_54615066a49c_25 e
example : tests check_54615066a49c_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十条（节选）　鼓励金融机构对守信激励对象在融资授信、利率费率、还款方式等方面给予优惠或者便利。
指定主体实际经办的核对
-/
def check_54615066a49c_40 : Rule :=
  ⟨"鼓励金融机构", "鼓励金融机构", "对守信激励对象在融资授信、利率费率、还款方式等方面给予优惠或者便利", .routine⟩
theorem rule_54615066a49c_40 (e : Evidence) :
    completed check_54615066a49c_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_54615066a49c_40.scope = .yes ∧
    e.identity check_54615066a49c_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54615066a49c_40.office check_54615066a49c_40.task = .yes ∧
    e.recorded check_54615066a49c_40.office check_54615066a49c_40.task = .yes ∧ routeCheck check_54615066a49c_40.route e = .yes :=
  completed_iff check_54615066a49c_40 e
example : tests check_54615066a49c_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第八条（节选）　具体禁牧的时间、范围及其解除办法由自治区人民政府决定。
指定主体作出决定的核对
-/
def check_bc0cb4762cbd_8 : Rule :=
  ⟨"具体禁牧的时间、范围及其解除办法由", "自治区人民政府", "决定", .decision⟩
theorem rule_bc0cb4762cbd_8 (e : Evidence) :
    completed check_bc0cb4762cbd_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc0cb4762cbd_8.scope = .yes ∧
    e.identity check_bc0cb4762cbd_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc0cb4762cbd_8.office check_bc0cb4762cbd_8.task = .yes ∧
    e.recorded check_bc0cb4762cbd_8.office check_bc0cb4762cbd_8.task = .yes ∧ routeCheck check_bc0cb4762cbd_8.route e = .yes :=
  completed_iff check_bc0cb4762cbd_8 e
example : tests check_bc0cb4762cbd_8 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十八条（节选）　具体办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_bc0cb4762cbd_18 : Rule :=
  ⟨"具体办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_bc0cb4762cbd_18 (e : Evidence) :
    completed check_bc0cb4762cbd_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc0cb4762cbd_18.scope = .yes ∧
    e.identity check_bc0cb4762cbd_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc0cb4762cbd_18.office check_bc0cb4762cbd_18.task = .yes ∧
    e.recorded check_bc0cb4762cbd_18.office check_bc0cb4762cbd_18.task = .yes ∧ routeCheck check_bc0cb4762cbd_18.route e = .yes :=
  completed_iff check_bc0cb4762cbd_18 e
example : tests check_bc0cb4762cbd_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十三条（节选）　自治区财政建立稳定支持基础研究的投入机制。
指定主体实际经办的核对
-/
def check_898d4aa30c8c_13 : Rule :=
  ⟨"自治区财政", "自治区财政", "建立稳定支持基础研究的投入机制", .routine⟩
theorem rule_898d4aa30c8c_13 (e : Evidence) :
    completed check_898d4aa30c8c_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_898d4aa30c8c_13.scope = .yes ∧
    e.identity check_898d4aa30c8c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_898d4aa30c8c_13.office check_898d4aa30c8c_13.task = .yes ∧
    e.recorded check_898d4aa30c8c_13.office check_898d4aa30c8c_13.task = .yes ∧ routeCheck check_898d4aa30c8c_13.route e = .yes :=
  completed_iff check_898d4aa30c8c_13 e
example : tests check_898d4aa30c8c_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十五条（节选）　探索赋予科学技术研究开发机构、高等学校、企业事业单位在基础研究方向选择、课题设置、项目实施、经费使用等方面享有自主权。
指定主体实际经办的核对
-/
def check_898d4aa30c8c_15 : Rule :=
  ⟨"探索赋予科学技术研究开发机构、高等学校、企业事业单位", "探索赋予科学技术研究开发机构、高等学校、企业事业单位", "在基础研究方向选择、课题设置、项目实施、经费使用等方面享有自主权", .routine⟩
theorem rule_898d4aa30c8c_15 (e : Evidence) :
    completed check_898d4aa30c8c_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_898d4aa30c8c_15.scope = .yes ∧
    e.identity check_898d4aa30c8c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_898d4aa30c8c_15.office check_898d4aa30c8c_15.task = .yes ∧
    e.recorded check_898d4aa30c8c_15.office check_898d4aa30c8c_15.task = .yes ∧ routeCheck check_898d4aa30c8c_15.route e = .yes :=
  completed_iff check_898d4aa30c8c_15 e
example : tests check_898d4aa30c8c_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十八条（节选）　自治区支持各类科技园区和企业在创新要素集聚地区建设“飞地”研发中心、科技成果育成平台和离岸孵化器，建立区外研发、区内转化科技成果落地机制，并根据成果产出和转化成效给予奖励。
指定主体实际经办的核对
-/
def check_898d4aa30c8c_48 : Rule :=
  ⟨"自治区支持各类科技园区和企业", "自治区支持各类科技园区和企业", "在创新要素集聚地区建设“飞地”研发中心、科技成果育成平台和离岸孵化器，建立区外研发、区内转化科技成果落地机制，并根据成果产出和转化成效给予奖励", .routine⟩
theorem rule_898d4aa30c8c_48 (e : Evidence) :
    completed check_898d4aa30c8c_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_898d4aa30c8c_48.scope = .yes ∧
    e.identity check_898d4aa30c8c_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_898d4aa30c8c_48.office check_898d4aa30c8c_48.task = .yes ∧
    e.recorded check_898d4aa30c8c_48.office check_898d4aa30c8c_48.task = .yes ∧ routeCheck check_898d4aa30c8c_48.route e = .yes :=
  completed_iff check_898d4aa30c8c_48 e
example : tests check_898d4aa30c8c_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十二条（节选）　自治区人民政府根据实际情况建立健全对产粮大县的利益补偿机制，提高粮食安全保障相关指标在产粮大县经济社会发展综合考核中的比重，调动粮食生产积极性。
指定主体实际经办的核对
-/
def check_35c773aaf66f_12 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据实际情况建立健全对产粮大县的利益补偿机制，提高粮食安全保障相关指标在产粮大县经济社会发展综合考核中的比重，调动粮食生产积极性", .routine⟩
theorem rule_35c773aaf66f_12 (e : Evidence) :
    completed check_35c773aaf66f_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_35c773aaf66f_12.scope = .yes ∧
    e.identity check_35c773aaf66f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_35c773aaf66f_12.office check_35c773aaf66f_12.task = .yes ∧
    e.recorded check_35c773aaf66f_12.office check_35c773aaf66f_12.task = .yes ∧ routeCheck check_35c773aaf66f_12.route e = .yes :=
  completed_iff check_35c773aaf66f_12 e
example : tests check_35c773aaf66f_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第五条（节选）　民政部门负责对符合条件的精神障碍患者开展救助，组织开展精神障碍社区康复服务工作。
指定主体实际经办的核对
-/
def check_375cf2a653a3_5 : Rule :=
  ⟨"民政部门", "民政部门", "负责对符合条件的精神障碍患者开展救助，组织开展精神障碍社区康复服务工作", .routine⟩
theorem rule_375cf2a653a3_5 (e : Evidence) :
    completed check_375cf2a653a3_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_375cf2a653a3_5.scope = .yes ∧
    e.identity check_375cf2a653a3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_375cf2a653a3_5.office check_375cf2a653a3_5.task = .yes ∧
    e.recorded check_375cf2a653a3_5.office check_375cf2a653a3_5.task = .yes ∧ routeCheck check_375cf2a653a3_5.route e = .yes :=
  completed_iff check_375cf2a653a3_5 e
example : tests check_375cf2a653a3_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十四条（节选）　行政复议案件具体办理程序由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_df8f935d28cb_44 : Rule :=
  ⟨"行政复议案件具体办理程序由", "自治区人民政府", "制定", .routine⟩
theorem rule_df8f935d28cb_44 (e : Evidence) :
    completed check_df8f935d28cb_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_df8f935d28cb_44.scope = .yes ∧
    e.identity check_df8f935d28cb_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_df8f935d28cb_44.office check_df8f935d28cb_44.task = .yes ∧
    e.recorded check_df8f935d28cb_44.office check_df8f935d28cb_44.task = .yes ∧ routeCheck check_df8f935d28cb_44.route e = .yes :=
  completed_iff check_df8f935d28cb_44 e
example : tests check_df8f935d28cb_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十四条（节选）　尽职免责和容错制度由自治区人民政府组织制定。
指定主体实际经办的核对
-/
def check_df8f935d28cb_54 : Rule :=
  ⟨"尽职免责和容错制度由", "自治区人民政府", "组织制定", .routine⟩
theorem rule_df8f935d28cb_54 (e : Evidence) :
    completed check_df8f935d28cb_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_df8f935d28cb_54.scope = .yes ∧
    e.identity check_df8f935d28cb_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_df8f935d28cb_54.office check_df8f935d28cb_54.task = .yes ∧
    e.recorded check_df8f935d28cb_54.office check_df8f935d28cb_54.task = .yes ∧ routeCheck check_df8f935d28cb_54.route e = .yes :=
  completed_iff check_df8f935d28cb_54 e
example : tests check_df8f935d28cb_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十六条（节选）　见义勇为人员的表彰奖励由见义勇为工作机构向本级人民政府申报。
指定主体实际经办的核对
-/
def check_d13b2347e786_16 : Rule :=
  ⟨"见义勇为人员的表彰奖励由", "见义勇为工作机构", "向本级人民政府申报", .routine⟩
theorem rule_d13b2347e786_16 (e : Evidence) :
    completed check_d13b2347e786_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_d13b2347e786_16.scope = .yes ∧
    e.identity check_d13b2347e786_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d13b2347e786_16.office check_d13b2347e786_16.task = .yes ∧
    e.recorded check_d13b2347e786_16.office check_d13b2347e786_16.task = .yes ∧ routeCheck check_d13b2347e786_16.route e = .yes :=
  completed_iff check_d13b2347e786_16 e
example : tests check_d13b2347e786_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第八条（节选）　自治区人民政府财政部门依法对会计师事务所和资产评估机构的设立、执业情况实施监督。
指定主体实际经办的核对
-/
def check_19302e142b0f_8 : Rule :=
  ⟨"自治区人民政府财政部门", "自治区人民政府财政部门", "依法对会计师事务所和资产评估机构的设立、执业情况实施监督", .routine⟩
theorem rule_19302e142b0f_8 (e : Evidence) :
    completed check_19302e142b0f_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_19302e142b0f_8.scope = .yes ∧
    e.identity check_19302e142b0f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_19302e142b0f_8.office check_19302e142b0f_8.task = .yes ∧
    e.recorded check_19302e142b0f_8.office check_19302e142b0f_8.task = .yes ∧ routeCheck check_19302e142b0f_8.route e = .yes :=
  completed_iff check_19302e142b0f_8 e
example : tests check_19302e142b0f_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十一条（节选）　鼓励和支持金融机构开展葡萄酒产业相关金融业务，创新金融产品和服务模式。
指定主体实际经办的核对
-/
def check_c53e3c463fea_41 : Rule :=
  ⟨"鼓励和支持金融机构", "鼓励和支持金融机构", "开展葡萄酒产业相关金融业务，创新金融产品和服务模式", .routine⟩
theorem rule_c53e3c463fea_41 (e : Evidence) :
    completed check_c53e3c463fea_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_c53e3c463fea_41.scope = .yes ∧
    e.identity check_c53e3c463fea_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c53e3c463fea_41.office check_c53e3c463fea_41.task = .yes ∧
    e.recorded check_c53e3c463fea_41.office check_c53e3c463fea_41.task = .yes ∧ routeCheck check_c53e3c463fea_41.route e = .yes :=
  completed_iff check_c53e3c463fea_41 e
example : tests check_c53e3c463fea_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十七条（节选）　鼓励葡萄酒生产经营者对标国际贸易规则和标准从事生产经营活动，支持产区葡萄酒出口。
指定主体实际经办的核对
-/
def check_c53e3c463fea_47 : Rule :=
  ⟨"鼓励葡萄酒生产经营者", "鼓励葡萄酒生产经营者", "对标国际贸易规则和标准从事生产经营活动，支持产区葡萄酒出口", .routine⟩
theorem rule_c53e3c463fea_47 (e : Evidence) :
    completed check_c53e3c463fea_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_c53e3c463fea_47.scope = .yes ∧
    e.identity check_c53e3c463fea_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c53e3c463fea_47.office check_c53e3c463fea_47.task = .yes ∧
    e.recorded check_c53e3c463fea_47.office check_c53e3c463fea_47.task = .yes ∧ routeCheck check_c53e3c463fea_47.route e = .yes :=
  completed_iff check_c53e3c463fea_47 e
example : tests check_c53e3c463fea_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
