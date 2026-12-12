import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第五条（节选）　县级以上地方人民政府财政、市场监督管理、公安等有关部门应当依照各自职责做好专利促进与保护工作。
县级以上职责
-/
def check_cb3d125c8f0f_5 : Rule := ⟨.countyUp, "县级以上地方人民政府财政、市场监督管理、公安等有关部门", "依照各自职责做好专利促进与保护工作", false⟩
theorem rule_cb3d125c8f0f_5 (xs : List Entry) :
    review check_cb3d125c8f0f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb3d125c8f0f_5 x :=
  witness _ _
example : tests check_cb3d125c8f0f_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十三条（节选）　县级以上地方人民政府应当建立健全学校校舍安全保障机制，组织相关部门定期对学校的校舍、场地、教育教学设施设备，以及消防、安防等设施安全状况进行监督检查，及时消除安全隐患。
县级以上职责
-/
def check_6d460a97e7f6_23 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全学校校舍安全保障机制，组织相关部门定期对学校的校舍、场地、教育教学设施设备，以及消防、安防等设施安全状况进行监督检查，及时消除安全隐患", false⟩
theorem rule_6d460a97e7f6_23 (xs : List Entry) :
    review check_6d460a97e7f6_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d460a97e7f6_23 x :=
  witness _ _
example : tests check_6d460a97e7f6_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十七条（节选）　地方各级人民政府应当维护教师的合法权益，改善教师工作和生活条件，提高教师社会地位。
各级职责
-/
def check_6d460a97e7f6_27 : Rule := ⟨.localLevels, "地方各级人民政府", "维护教师的合法权益，改善教师工作和生活条件，提高教师社会地位", false⟩
theorem rule_6d460a97e7f6_27 (xs : List Entry) :
    review check_6d460a97e7f6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d460a97e7f6_27 x :=
  witness _ _
example : tests check_6d460a97e7f6_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第五十三条（节选）　县级以上地方人民政府应当制定措施，鼓励优秀高校毕业生到农村地区、少数民族地区、边远地区和经济欠发达地区从事义务教育工作。
县级以上职责
-/
def check_6d460a97e7f6_53 : Rule := ⟨.countyUp, "县级以上地方人民政府", "制定措施，鼓励优秀高校毕业生到农村地区、少数民族地区、边远地区和经济欠发达地区从事义务教育工作", false⟩
theorem rule_6d460a97e7f6_53 (xs : List Entry) :
    review check_6d460a97e7f6_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d460a97e7f6_53 x :=
  witness _ _
example : tests check_6d460a97e7f6_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第五十七条（节选）　县级以上地方人民政府应当按照不低于国家和本省规定的标准，核拨特殊教育学校（班）公用经费。
县级以上职责
-/
def check_6d460a97e7f6_57 : Rule := ⟨.countyUp, "县级以上地方人民政府", "按照不低于国家和本省规定的标准，核拨特殊教育学校（班）公用经费", false⟩
theorem rule_6d460a97e7f6_57 (xs : List Entry) :
    review check_6d460a97e7f6_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d460a97e7f6_57 x :=
  witness _ _
example : tests check_6d460a97e7f6_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第四条（节选）　县级以上地方人民政府应当加强对乡村振兴促进工作的领导，将乡村振兴促进工作纳入国民经济和社会发展规划，建立统筹协调机制，组织推进乡村振兴战略的实施。
县级以上职责
-/
def check_08a28d5b3716_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对乡村振兴促进工作的领导，将乡村振兴促进工作纳入国民经济和社会发展规划，建立统筹协调机制，组织推进乡村振兴战略的实施", false⟩
theorem rule_08a28d5b3716_4 (xs : List Entry) :
    review check_08a28d5b3716_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08a28d5b3716_4 x :=
  witness _ _
example : tests check_08a28d5b3716_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第二十八条（节选）　地方各级人民政府应当严守乡村建设历史文化保护线，保护传承八闽乡村优秀特色传统文化、红色文化、优秀农业文化，加强历史文化名镇名村、传统村落、民族村寨、文物古迹、历史建筑、传统风貌建筑和农业遗迹的保护管理与合理开发利用，加大对非物质文化遗产传承人和传统工匠的保护和支持，促进乡村文化遗产保护传承发展。
各级职责
-/
def check_08a28d5b3716_28 : Rule := ⟨.localLevels, "地方各级人民政府", "严守乡村建设历史文化保护线，保护传承八闽乡村优秀特色传统文化、红色文化、优秀农业文化，加强历史文化名镇名村、传统村落、民族村寨、文物古迹、历史建筑、传统风貌建筑和农业遗迹的保护管理与合理开发利用，加大对非物质文化遗产传承人和传统工匠的保护和支持，促进乡村文化遗产保护传承发展", false⟩
theorem rule_08a28d5b3716_28 (xs : List Entry) :
    review check_08a28d5b3716_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08a28d5b3716_28 x :=
  witness _ _
example : tests check_08a28d5b3716_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第六十五条（节选）　县级以上地方人民政府应当向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况。
县级以上职责
-/
def check_08a28d5b3716_65 : Rule := ⟨.countyUp, "县级以上地方人民政府", "向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况", false⟩
theorem rule_08a28d5b3716_65 (xs : List Entry) :
    review check_08a28d5b3716_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08a28d5b3716_65 x :=
  witness _ _
example : tests check_08a28d5b3716_65 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第三条（节选）　任何单位和个人不得违反法律法规和技术标准，要求交通建设工程的建设、勘察、设计、施工单位压缩合同约定的勘察设计周期和施工工期。
普遍禁止
-/
def check_88fe87251209_3 : Rule := ⟨.publicActors, "任何单位和个人", "违反法律法规和技术标准，要求交通建设工程的建设、勘察、设计、施工单位压缩合同约定的勘察设计周期和施工工期", true⟩
theorem rule_88fe87251209_3 (xs : List Entry) :
    review check_88fe87251209_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88fe87251209_3 x :=
  witness _ _
example : tests check_88fe87251209_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当协助做好人力资源市场相关工作。
乡镇和街道职责
-/
def check_863a85107256_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好人力资源市场相关工作", false⟩
theorem rule_863a85107256_6 (xs : List Entry) :
    review check_863a85107256_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_863a85107256_6 x :=
  witness _ _
example : tests check_863a85107256_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第二十二条（节选）　县级以上地方人民政府人力资源社会保障行政部门应当积极探索深化海峡两岸融合发展机制，将在闽就业创业的台湾同胞纳入公共就业创业服务体系，同等享受政策咨询、职业介绍、创业孵化、职业培训等人力资源服务。
县级以上职责
-/
def check_863a85107256_22 : Rule := ⟨.countyUp, "县级以上地方人民政府人力资源社会保障行政部门", "积极探索深化海峡两岸融合发展机制，将在闽就业创业的台湾同胞纳入公共就业创业服务体系，同等享受政策咨询、职业介绍、创业孵化、职业培训等人力资源服务", false⟩
theorem rule_863a85107256_22 (xs : List Entry) :
    review check_863a85107256_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_863a85107256_22 x :=
  witness _ _
example : tests check_863a85107256_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第四十七条（节选）　县级以上地方人民政府人力资源社会保障行政部门应当指导人力资源服务机构对从业人员开展职业道德、职业技能、诚信服务和相关法律、法规培训，提高从业人员专业化、职业化水平。
县级以上职责
-/
def check_863a85107256_47 : Rule := ⟨.countyUp, "县级以上地方人民政府人力资源社会保障行政部门", "指导人力资源服务机构对从业人员开展职业道德、职业技能、诚信服务和相关法律、法规培训，提高从业人员专业化、职业化水平", false⟩
theorem rule_863a85107256_47 (xs : List Entry) :
    review check_863a85107256_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_863a85107256_47 x :=
  witness _ _
example : tests check_863a85107256_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第五十三条（节选）　县级以上地方人民政府人力资源社会保障行政部门应当畅通举报投诉渠道，为举报投诉人保密，并依法及时处理。
县级以上职责
-/
def check_863a85107256_53 : Rule := ⟨.countyUp, "县级以上地方人民政府人力资源社会保障行政部门", "畅通举报投诉渠道，为举报投诉人保密，并依法及时处理", false⟩
theorem rule_863a85107256_53 (xs : List Entry) :
    review check_863a85107256_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_863a85107256_53 x :=
  witness _ _
example : tests check_863a85107256_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十一条（节选）　县级以上地方人民政府人民防空主管部门应当加强对重要防护目标规划和建设的指导、监督。
县级以上职责
-/
def check_2dcc2e042df1_11 : Rule := ⟨.countyUp, "县级以上地方人民政府人民防空主管部门", "加强对重要防护目标规划和建设的指导、监督", false⟩
theorem rule_2dcc2e042df1_11 (xs : List Entry) :
    review check_2dcc2e042df1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2dcc2e042df1_11 x :=
  witness _ _
example : tests check_2dcc2e042df1_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十二条（节选）　任何单位和个人不得排除、限制具备相应等级资质的设计、施工、监理和防护设备生产单位参加投标。
普遍禁止
-/
def check_2dcc2e042df1_12 : Rule := ⟨.publicActors, "任何单位和个人", "排除、限制具备相应等级资质的设计、施工、监理和防护设备生产单位参加投标", true⟩
theorem rule_2dcc2e042df1_12 (xs : List Entry) :
    review check_2dcc2e042df1_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2dcc2e042df1_12 x :=
  witness _ _
example : tests check_2dcc2e042df1_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第三十七条（节选）　县级以上地方人民政府财政部门或者国有资产管理部门应当加强对人民防空国有资产的监督管理。
县级以上职责
-/
def check_2dcc2e042df1_37 : Rule := ⟨.countyUp, "县级以上地方人民政府财政部门或者国有资产管理部门", "加强对人民防空国有资产的监督管理", false⟩
theorem rule_2dcc2e042df1_37 (xs : List Entry) :
    review check_2dcc2e042df1_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2dcc2e042df1_37 x :=
  witness _ _
example : tests check_2dcc2e042df1_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二十七条（节选）　县级以上地方人民政府及其有关部门应当在财政、金融、产业政策等方面对企业申请专利和创立品牌给予扶持。
县级以上职责
-/
def check_88be323fca16_27 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "在财政、金融、产业政策等方面对企业申请专利和创立品牌给予扶持", false⟩
theorem rule_88be323fca16_27 (xs : List Entry) :
    review check_88be323fca16_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88be323fca16_27 x :=
  witness _ _
example : tests check_88be323fca16_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三十条（节选）　县级以上地方人民政府应当健全政务服务体系，推动政务服务向基层延伸，规范推进基层实体服务大厅建设，实现受理、审批、办结一站式服务。
县级以上职责
-/
def check_4cd3ec951b68_30 : Rule := ⟨.countyUp, "县级以上地方人民政府", "健全政务服务体系，推动政务服务向基层延伸，规范推进基层实体服务大厅建设，实现受理、审批、办结一站式服务", false⟩
theorem rule_4cd3ec951b68_30 (xs : List Entry) :
    review check_4cd3ec951b68_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_30 x :=
  witness _ _
example : tests check_4cd3ec951b68_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三十五条（节选）　县级以上地方人民政府及其有关部门应当制定并动态调整本行政区域实行告知承诺制的政务服务事项目录，制作告知承诺制办事指南和告知承诺书格式文本，向社会公布。
县级以上职责
-/
def check_4cd3ec951b68_35 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "制定并动态调整本行政区域实行告知承诺制的政务服务事项目录，制作告知承诺制办事指南和告知承诺书格式文本，向社会公布", false⟩
theorem rule_4cd3ec951b68_35 (xs : List Entry) :
    review check_4cd3ec951b68_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_35 x :=
  witness _ _
example : tests check_4cd3ec951b68_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第四十四条（节选）　县级以上地方人民政府有关部门应当根据法定职责，依照国家相关规定和权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等。
县级以上职责
-/
def check_4cd3ec951b68_44 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "根据法定职责，依照国家相关规定和权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等", false⟩
theorem rule_4cd3ec951b68_44 (xs : List Entry) :
    review check_4cd3ec951b68_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_44 x :=
  witness _ _
example : tests check_4cd3ec951b68_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第四十九条（节选）　县级以上地方人民政府有关部门应当依法对不同信用状况的检查对象采取差异化分级分类监管措施，合理确定、动态调整检查比例、频次，并依法公示。
县级以上职责
-/
def check_4cd3ec951b68_49 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "依法对不同信用状况的检查对象采取差异化分级分类监管措施，合理确定、动态调整检查比例、频次，并依法公示", false⟩
theorem rule_4cd3ec951b68_49 (xs : List Entry) :
    review check_4cd3ec951b68_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_49 x :=
  witness _ _
example : tests check_4cd3ec951b68_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十条（节选）　县级以上地方人民政府有关部门应当加强安全生产过程监管执法，严格落实生产、经营、使用、检验、检测、监管等各环节质量和安全责任。
县级以上职责
-/
def check_4cd3ec951b68_50 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "加强安全生产过程监管执法，严格落实生产、经营、使用、检验、检测、监管等各环节质量和安全责任", false⟩
theorem rule_4cd3ec951b68_50 (xs : List Entry) :
    review check_4cd3ec951b68_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_50 x :=
  witness _ _
example : tests check_4cd3ec951b68_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十七条（节选）　县级以上地方人民政府及其有关部门、司法机关、仲裁机构应当建立健全调解、仲裁、行政裁决、行政复议、诉讼相衔接的多元化纠纷解决机制，畅通纠纷解决渠道，依法公正处理涉及市场主体的各类民商事案件，有效解决生效裁判决定执行难问题，保障各类市场主体的合法权益。
县级以上职责
-/
def check_4cd3ec951b68_57 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门、司法机关、仲裁机构", "建立健全调解、仲裁、行政裁决、行政复议、诉讼相衔接的多元化纠纷解决机制，畅通纠纷解决渠道，依法公正处理涉及市场主体的各类民商事案件，有效解决生效裁判决定执行难问题，保障各类市场主体的合法权益", false⟩
theorem rule_4cd3ec951b68_57 (xs : List Entry) :
    review check_4cd3ec951b68_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_57 x :=
  witness _ _
example : tests check_4cd3ec951b68_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十九条（节选）　县级以上地方人民政府与人民法院应当建立常态化、规范化的破产工作协调联动机制，统筹推进企业破产过程中的企业注销、各类财产的接管与处置、职工安置与社保转移、税费办理、信用修复、风险防范和融资支持等各项工作，建立健全破产费用多元化保障机制，提高企业破产的办理效率和社会效益。
县级以上职责
-/
def check_4cd3ec951b68_59 : Rule := ⟨.countyUp, "县级以上地方人民政府与人民法院", "建立常态化、规范化的破产工作协调联动机制，统筹推进企业破产过程中的企业注销、各类财产的接管与处置、职工安置与社保转移、税费办理、信用修复、风险防范和融资支持等各项工作，建立健全破产费用多元化保障机制，提高企业破产的办理效率和社会效益", false⟩
theorem rule_4cd3ec951b68_59 (xs : List Entry) :
    review check_4cd3ec951b68_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd3ec951b68_59 x :=
  witness _ _
example : tests check_4cd3ec951b68_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十六条（节选）　任何组织或者个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_541ff0189d65_16 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_541ff0189d65_16 (xs : List Entry) :
    review check_541ff0189d65_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_541ff0189d65_16 x :=
  witness _ _
example : tests check_541ff0189d65_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第六条（节选）　县级以上地方人民政府标准化主管部门、台湾事务部门以及有关部门应当支持企业、科研机构、高等院校、社会团体等开展两岸标准化交流与合作，建立和完善标准共通工作机制，推动台湾地区先进标准在本省采用、本省先进标准在台湾地区采用、空白领域标准共同研制采用。
县级以上职责
-/
def check_2447ad7fab9c_6 : Rule := ⟨.countyUp, "县级以上地方人民政府标准化主管部门、台湾事务部门以及有关部门", "支持企业、科研机构、高等院校、社会团体等开展两岸标准化交流与合作，建立和完善标准共通工作机制，推动台湾地区先进标准在本省采用、本省先进标准在台湾地区采用、空白领域标准共同研制采用", false⟩
theorem rule_2447ad7fab9c_6 (xs : List Entry) :
    review check_2447ad7fab9c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2447ad7fab9c_6 x :=
  witness _ _
example : tests check_2447ad7fab9c_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第十四条（节选）　县级以上地方人民政府人力资源和社会保障部门、台湾事务部门以及有关部门应当将符合条件的两岸标准共通相关领域专家纳入人才政策支持范围，建立健全两岸标准共通人才职业能力评价和激励机制。
县级以上职责
-/
def check_2447ad7fab9c_14 : Rule := ⟨.countyUp, "县级以上地方人民政府人力资源和社会保障部门、台湾事务部门以及有关部门", "将符合条件的两岸标准共通相关领域专家纳入人才政策支持范围，建立健全两岸标准共通人才职业能力评价和激励机制", false⟩
theorem rule_2447ad7fab9c_14 (xs : List Entry) :
    review check_2447ad7fab9c_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2447ad7fab9c_14 x :=
  witness _ _
example : tests check_2447ad7fab9c_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第十六条（节选）　县级以上地方人民政府标准化主管部门、知识产权管理部门应当加强相关指导和服务。
县级以上职责
-/
def check_2447ad7fab9c_16 : Rule := ⟨.countyUp, "县级以上地方人民政府标准化主管部门、知识产权管理部门", "加强相关指导和服务", false⟩
theorem rule_2447ad7fab9c_16 (xs : List Entry) :
    review check_2447ad7fab9c_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2447ad7fab9c_16 x :=
  witness _ _
example : tests check_2447ad7fab9c_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十条（节选）　县级以上地方人民政府及有关行政管理部门应当向社会公布促进中小企业发展的相关税费优惠政策，指导和帮助中小企业申办减免税费。
县级以上职责
-/
def check_26a4d8af53d9_10 : Rule := ⟨.countyUp, "县级以上地方人民政府及有关行政管理部门", "向社会公布促进中小企业发展的相关税费优惠政策，指导和帮助中小企业申办减免税费", false⟩
theorem rule_26a4d8af53d9_10 (xs : List Entry) :
    review check_26a4d8af53d9_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26a4d8af53d9_10 x :=
  witness _ _
example : tests check_26a4d8af53d9_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十四条（节选）　县级以上地方人民政府应当在工商注册、财税政策、金融服务等方面给予扶持。
县级以上职责
-/
def check_26a4d8af53d9_24 : Rule := ⟨.countyUp, "县级以上地方人民政府", "在工商注册、财税政策、金融服务等方面给予扶持", false⟩
theorem rule_26a4d8af53d9_24 (xs : List Entry) :
    review check_26a4d8af53d9_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26a4d8af53d9_24 x :=
  witness _ _
example : tests check_26a4d8af53d9_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第三十九条（节选）　县级以上地方人民政府应当保护中小企业自主品牌，完善品牌建设激励机制，鼓励创建名牌产品。
县级以上职责
-/
def check_26a4d8af53d9_39 : Rule := ⟨.countyUp, "县级以上地方人民政府", "保护中小企业自主品牌，完善品牌建设激励机制，鼓励创建名牌产品", false⟩
theorem rule_26a4d8af53d9_39 (xs : List Entry) :
    review check_26a4d8af53d9_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26a4d8af53d9_39 x :=
  witness _ _
example : tests check_26a4d8af53d9_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四条（节选）　县级以上地方人民政府科学技术行政部门应当按照政府规定的职责，做好科技成果转化的促进、管理、协调和服务工作。
县级以上职责
-/
def check_36b1793e431f_4 : Rule := ⟨.countyUp, "县级以上地方人民政府科学技术行政部门", "按照政府规定的职责，做好科技成果转化的促进、管理、协调和服务工作", false⟩
theorem rule_36b1793e431f_4 (xs : List Entry) :
    review check_36b1793e431f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36b1793e431f_4 x :=
  witness _ _
example : tests check_36b1793e431f_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第二十七条（节选）　县级以上地方人民政府及其有关部门应当综合运用平台建设、政府购买服务、人才培养等措施，加强对科技成果转化专业服务机构的扶持。
县级以上职责
-/
def check_36b1793e431f_27 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "综合运用平台建设、政府购买服务、人才培养等措施，加强对科技成果转化专业服务机构的扶持", false⟩
theorem rule_36b1793e431f_27 (xs : List Entry) :
    review check_36b1793e431f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36b1793e431f_27 x :=
  witness _ _
example : tests check_36b1793e431f_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第十八条（节选）　县级以上地方人民政府有关行政管理部门、教学科研机构和茶叶技术推广机构应当加强茶叶种植、加工等方面人才的培训，开展评茶、茶艺、茶叶加工等职业技能鉴定工作，促进茶产业高技能人才队伍建设。
县级以上职责
-/
def check_f3dcf22360fa_18 : Rule := ⟨.countyUp, "县级以上地方人民政府有关行政管理部门、教学科研机构和茶叶技术推广机构", "加强茶叶种植、加工等方面人才的培训，开展评茶、茶艺、茶叶加工等职业技能鉴定工作，促进茶产业高技能人才队伍建设", false⟩
theorem rule_f3dcf22360fa_18 (xs : List Entry) :
    review check_f3dcf22360fa_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3dcf22360fa_18 x :=
  witness _ _
example : tests check_f3dcf22360fa_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十一条（节选）　县级以上地方人民政府应当支持符合条件的茶叶企业上市融资。
县级以上职责
-/
def check_f3dcf22360fa_21 : Rule := ⟨.countyUp, "县级以上地方人民政府", "支持符合条件的茶叶企业上市融资", false⟩
theorem rule_f3dcf22360fa_21 (xs : List Entry) :
    review check_f3dcf22360fa_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3dcf22360fa_21 x :=
  witness _ _
example : tests check_f3dcf22360fa_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十九条（节选）　县级以上地方人民政府市场监管等有关行政管理部门应当加强对茶叶产品包装和标识标注的监督管理。
县级以上职责
-/
def check_f3dcf22360fa_29 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监管等有关行政管理部门", "加强对茶叶产品包装和标识标注的监督管理", false⟩
theorem rule_f3dcf22360fa_29 (xs : List Entry) :
    review check_f3dcf22360fa_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3dcf22360fa_29 x :=
  witness _ _
example : tests check_f3dcf22360fa_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三十条（节选）　县级以上地方人民政府及有关部门应当加强对茶叶名优产品评定工作的监督管理，维护茶叶企业和消费者的合法权益。
县级以上职责
-/
def check_f3dcf22360fa_30 : Rule := ⟨.countyUp, "县级以上地方人民政府及有关部门", "加强对茶叶名优产品评定工作的监督管理，维护茶叶企业和消费者的合法权益", false⟩
theorem rule_f3dcf22360fa_30 (xs : List Entry) :
    review check_f3dcf22360fa_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3dcf22360fa_30 x :=
  witness _ _
example : tests check_f3dcf22360fa_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第八条（节选）　县级以上地方人民政府工业和信息化部门应当组织首台（套）技术装备研制和推广应用的信息交流、统计和宣传教育，协调解决首台（套）技术装备研制和推广应用中的问题。
县级以上职责
-/
def check_adacbab48a8b_8 : Rule := ⟨.countyUp, "县级以上地方人民政府工业和信息化部门", "组织首台（套）技术装备研制和推广应用的信息交流、统计和宣传教育，协调解决首台（套）技术装备研制和推广应用中的问题", false⟩
theorem rule_adacbab48a8b_8 (xs : List Entry) :
    review check_adacbab48a8b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_adacbab48a8b_8 x :=
  witness _ _
example : tests check_adacbab48a8b_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第四条（节选）　地方各级人民政府应当依法保障公民参加全民健身活动的权利。
各级职责
-/
def check_5c63d7728e3c_4 : Rule := ⟨.localLevels, "地方各级人民政府", "依法保障公民参加全民健身活动的权利", false⟩
theorem rule_5c63d7728e3c_4 (xs : List Entry) :
    review check_5c63d7728e3c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c63d7728e3c_4 x :=
  witness _ _
example : tests check_5c63d7728e3c_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处应当对备案的健身团队开展健身活动依法给予场地等方面的支持。
乡镇和街道职责
-/
def check_5c63d7728e3c_25 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对备案的健身团队开展健身活动依法给予场地等方面的支持", false⟩
theorem rule_5c63d7728e3c_25 (xs : List Entry) :
    review check_5c63d7728e3c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c63d7728e3c_25 x :=
  witness _ _
example : tests check_5c63d7728e3c_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十七条（节选）　任何组织或者个人不得挪用或者侵占居住小区体育设施。
普遍禁止
-/
def check_5c63d7728e3c_27 : Rule := ⟨.publicActors, "任何组织或者个人", "挪用或者侵占居住小区体育设施", true⟩
theorem rule_5c63d7728e3c_27 (xs : List Entry) :
    review check_5c63d7728e3c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c63d7728e3c_27 x :=
  witness _ _
example : tests check_5c63d7728e3c_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第三十二条（节选）　任何组织或者个人不得侵占、破坏公共体育设施或者擅自改变公共体育设施的功能、用途。
普遍禁止
-/
def check_5c63d7728e3c_32 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占、破坏公共体育设施或者擅自改变公共体育设施的功能、用途", true⟩
theorem rule_5c63d7728e3c_32 (xs : List Entry) :
    review check_5c63d7728e3c_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c63d7728e3c_32 x :=
  witness _ _
example : tests check_5c63d7728e3c_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第四十六条（节选）　县级以上地方人民政府文化和旅游主管部门应当会同有关部门加强对公共文化服务领域志愿服务的指导，建立志愿者招募、管理评价、教育培训和激励保障机制，规范和促进志愿服务活动。
县级以上职责
-/
def check_21e41f5ac9d3_46 : Rule := ⟨.countyUp, "县级以上地方人民政府文化和旅游主管部门", "会同有关部门加强对公共文化服务领域志愿服务的指导，建立志愿者招募、管理评价、教育培训和激励保障机制，规范和促进志愿服务活动", false⟩
theorem rule_21e41f5ac9d3_46 (xs : List Entry) :
    review check_21e41f5ac9d3_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21e41f5ac9d3_46 x :=
  witness _ _
example : tests check_21e41f5ac9d3_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第六条（节选）　地方各级人民政府应当鼓励和支持境内外企业、其他组织和个人投资农业生态环境的建设和保护，进行农业生态环境保护科学技术的研究、开发，推广先进适用技术。
各级职责
-/
def check_c793095b1b84_6 : Rule := ⟨.localLevels, "地方各级人民政府", "鼓励和支持境内外企业、其他组织和个人投资农业生态环境的建设和保护，进行农业生态环境保护科学技术的研究、开发，推广先进适用技术", false⟩
theorem rule_c793095b1b84_6 (xs : List Entry) :
    review check_c793095b1b84_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c793095b1b84_6 x :=
  witness _ _
example : tests check_c793095b1b84_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十九条（节选）　县级以上地方人民政府农业行政主管部门应当推广沼气综合利用技术，完善服务体系，鼓励单位和个人开发、利用沼气。
县级以上职责
-/
def check_c793095b1b84_19 : Rule := ⟨.countyUp, "县级以上地方人民政府农业行政主管部门", "推广沼气综合利用技术，完善服务体系，鼓励单位和个人开发、利用沼气", false⟩
theorem rule_c793095b1b84_19 (xs : List Entry) :
    review check_c793095b1b84_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c793095b1b84_19 x :=
  witness _ _
example : tests check_c793095b1b84_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三条（节选）　县级以上地方人民政府应当建立健全农产品质量安全网格化监督管理体系，加强网格监管员、协管员队伍建设。
县级以上职责
-/
def check_7638779670e2_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全农产品质量安全网格化监督管理体系，加强网格监管员、协管员队伍建设", false⟩
theorem rule_7638779670e2_3 (xs : List Entry) :
    review check_7638779670e2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7638779670e2_3 x :=
  witness _ _
example : tests check_7638779670e2_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当落实农产品质量安全监督管理责任，明确监管工作人员负责农产品质量安全宣传教育、日常巡查、快速检测、技术指导等工作，配合有关部门做好农产品质量安全监督管理工作，发现违法行为及时制止并向有关部门报告。
乡镇和街道职责
-/
def check_7638779670e2_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "落实农产品质量安全监督管理责任，明确监管工作人员负责农产品质量安全宣传教育、日常巡查、快速检测、技术指导等工作，配合有关部门做好农产品质量安全监督管理工作，发现违法行为及时制止并向有关部门报告", false⟩
theorem rule_7638779670e2_5 (xs : List Entry) :
    review check_7638779670e2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7638779670e2_5 x :=
  witness _ _
example : tests check_7638779670e2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十二条（节选）　县级以上地方人民政府应当根据本地实际，组织建立布局合理的农用薄膜、农药包装等废弃物回收网络，并按照国家和省有关规定，在本行政区域内全面推进资源化、无害化处理。
县级以上职责
-/
def check_7638779670e2_12 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据本地实际，组织建立布局合理的农用薄膜、农药包装等废弃物回收网络，并按照国家和省有关规定，在本行政区域内全面推进资源化、无害化处理", false⟩
theorem rule_7638779670e2_12 (xs : List Entry) :
    review check_7638779670e2_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7638779670e2_12 x :=
  witness _ _
example : tests check_7638779670e2_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三十四条（节选）　县级以上地方人民政府农业农村、海洋与渔业、林业主管部门和市场监督管理部门应当建立食用农产品承诺达标合格证、追溯凭证问题通报协查机制。
县级以上职责
-/
def check_7638779670e2_34 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、海洋与渔业、林业主管部门和市场监督管理部门", "建立食用农产品承诺达标合格证、追溯凭证问题通报协查机制", false⟩
theorem rule_7638779670e2_34 (xs : List Entry) :
    review check_7638779670e2_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7638779670e2_34 x :=
  witness _ _
example : tests check_7638779670e2_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三十五条（节选）　县级以上地方人民政府农业农村、海洋与渔业等主管部门和市场监督管理部门应当采取随机抽查和重点监管相结合的方式，按照职责对农产品生产经营者落实农产品质量安全主体责任和风险防控等情况进行监督管理。
县级以上职责
-/
def check_7638779670e2_35 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、海洋与渔业等主管部门和市场监督管理部门", "采取随机抽查和重点监管相结合的方式，按照职责对农产品生产经营者落实农产品质量安全主体责任和风险防控等情况进行监督管理", false⟩
theorem rule_7638779670e2_35 (xs : List Entry) :
    review check_7638779670e2_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7638779670e2_35 x :=
  witness _ _
example : tests check_7638779670e2_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十条（节选）　县级以上地方人民政府商务部门、农业行政主管部门及其他有关部门应当支持、引导农民专业合作社的农产品进入市场销售，鼓励和扶持农民专业合作社建立电子商务平台、设立农产品专营店和在大型连锁超市设立专营柜台，扶持超市、基地、农民专业合作社产供销一体化的经营模式，支持农民专业合作社从事农资连锁经营和农产品连锁销售。
县级以上职责
-/
def check_a8884e08eb54_30 : Rule := ⟨.countyUp, "县级以上地方人民政府商务部门、农业行政主管部门及其他有关部门", "支持、引导农民专业合作社的农产品进入市场销售，鼓励和扶持农民专业合作社建立电子商务平台、设立农产品专营店和在大型连锁超市设立专营柜台，扶持超市、基地、农民专业合作社产供销一体化的经营模式，支持农民专业合作社从事农资连锁经营和农产品连锁销售", false⟩
theorem rule_a8884e08eb54_30 (xs : List Entry) :
    review check_a8884e08eb54_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8884e08eb54_30 x :=
  witness _ _
example : tests check_a8884e08eb54_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十条（节选）　县级以上地方人民政府文化和旅游主管部门应当利用华侨历史名人故（旧）居、华侨博物馆、侨史馆、侨文化馆等公共文化资源，通过组织公开课、专家讲座、主题展览等形式宣传展示华侨历史文化遗存。
县级以上职责
-/
def check_b7c73e090ffa_30 : Rule := ⟨.countyUp, "县级以上地方人民政府文化和旅游主管部门", "利用华侨历史名人故（旧）居、华侨博物馆、侨史馆、侨文化馆等公共文化资源，通过组织公开课、专家讲座、主题展览等形式宣传展示华侨历史文化遗存", false⟩
theorem rule_b7c73e090ffa_30 (xs : List Entry) :
    review check_b7c73e090ffa_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7c73e090ffa_30 x :=
  witness _ _
example : tests check_b7c73e090ffa_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四条（节选）　县级以上地方人民政府发展和改革、财政、国土资源、旅游、消防等其他有关部门应当按照各自职责，做好历史文化名城、街区、名镇、名村，传统村落和历史建筑的有关保护工作。
县级以上职责
-/
def check_87beb5c038b7_4 : Rule := ⟨.countyUp, "县级以上地方人民政府发展和改革、财政、国土资源、旅游、消防等其他有关部门", "按照各自职责，做好历史文化名城、街区、名镇、名村，传统村落和历史建筑的有关保护工作", false⟩
theorem rule_87beb5c038b7_4 (xs : List Entry) :
    review check_87beb5c038b7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87beb5c038b7_4 x :=
  witness _ _
example : tests check_87beb5c038b7_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十六条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_27c48bbf3fdd_36 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_27c48bbf3fdd_36 (xs : List Entry) :
    review check_27c48bbf3fdd_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27c48bbf3fdd_36 x :=
  witness _ _
example : tests check_27c48bbf3fdd_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府部署和国家安全机关的要求做好本辖区内的反间谍安全防范工作。
乡镇和街道职责
-/
def check_d97fede34703_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府部署和国家安全机关的要求做好本辖区内的反间谍安全防范工作", false⟩
theorem rule_d97fede34703_4 (xs : List Entry) :
    review check_d97fede34703_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d97fede34703_4 x :=
  witness _ _
example : tests check_d97fede34703_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文节选
第八条（节选）　县级以上地方人民政府应当培育文明乡风、良好家风、淳朴民风，将村规民约的制定和执行情况作为评估基层治理工作成效的重要内容。
县级以上职责
-/
def check_afb6a2c5458e_8 : Rule := ⟨.countyUp, "县级以上地方人民政府", "培育文明乡风、良好家风、淳朴民风，将村规民约的制定和执行情况作为评估基层治理工作成效的重要内容", false⟩
theorem rule_afb6a2c5458e_8 (xs : List Entry) :
    review check_afb6a2c5458e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afb6a2c5458e_8 x :=
  witness _ _
example : tests check_afb6a2c5458e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当督促本行政区域内单位和个人做好固体废物污染环境防治工作，按照有关规定定期组织排查巡查、及时查处固体废物污染环境违法行为。
乡镇和街道职责
-/
def check_6ab292aad60d_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促本行政区域内单位和个人做好固体废物污染环境防治工作，按照有关规定定期组织排查巡查、及时查处固体废物污染环境违法行为", false⟩
theorem rule_6ab292aad60d_4 (xs : List Entry) :
    review check_6ab292aad60d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ab292aad60d_4 x :=
  witness _ _
example : tests check_6ab292aad60d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第二十四条（节选）　县级以上地方人民政府农业农村、林业主管部门应当指导农业生产者采用循环农业技术，开展农林废弃物肥料化、饲料化、基料化等综合利用，减少农林废弃物的产生量。
县级以上职责
-/
def check_6ab292aad60d_24 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、林业主管部门", "指导农业生产者采用循环农业技术，开展农林废弃物肥料化、饲料化、基料化等综合利用，减少农林废弃物的产生量", false⟩
theorem rule_6ab292aad60d_24 (xs : List Entry) :
    review check_6ab292aad60d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ab292aad60d_24 x :=
  witness _ _
example : tests check_6ab292aad60d_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十五条（节选）　县级以上地方人民政府应当采取措施逐步实现原生生活垃圾零填埋。
县级以上职责
-/
def check_6ab292aad60d_45 : Rule := ⟨.countyUp, "县级以上地方人民政府", "采取措施逐步实现原生生活垃圾零填埋", false⟩
theorem rule_6ab292aad60d_45 (xs : List Entry) :
    review check_6ab292aad60d_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ab292aad60d_45 x :=
  witness _ _
example : tests check_6ab292aad60d_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第五十七条（节选）　县级以上地方人民政府应当建立低值可回收物目录，采取财政补贴、政府购买服务、特许经营等措施支持低值可回收物回收利用工作，逐步提高废旧玻璃瓶、废塑料制品等低值可回收物分类回收利用效率。
县级以上职责
-/
def check_6ab292aad60d_57 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立低值可回收物目录，采取财政补贴、政府购买服务、特许经营等措施支持低值可回收物回收利用工作，逐步提高废旧玻璃瓶、废塑料制品等低值可回收物分类回收利用效率", false⟩
theorem rule_6ab292aad60d_57 (xs : List Entry) :
    review check_6ab292aad60d_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ab292aad60d_57 x :=
  witness _ _
example : tests check_6ab292aad60d_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十三条（节选）　任何组织和个人不得破坏、危害与国防密切相关的设施。
普遍禁止
-/
def check_d3a595e3c30e_23 : Rule := ⟨.publicActors, "任何组织和个人", "破坏、危害与国防密切相关的设施", true⟩
theorem rule_d3a595e3c30e_23 (xs : List Entry) :
    review check_d3a595e3c30e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3a595e3c30e_23 x :=
  witness _ _
example : tests check_d3a595e3c30e_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十条（节选）　乡(镇)人民政府、街道办事处应当根据县(市、区)国防教育联席会议制定的国防教育计划，组织开展国防教育。
乡镇和街道职责
-/
def check_05f9d2d1a38a_10 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "根据县(市、区)国防教育联席会议制定的国防教育计划，组织开展国防教育", false⟩
theorem rule_05f9d2d1a38a_10 (xs : List Entry) :
    review check_05f9d2d1a38a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05f9d2d1a38a_10 x :=
  witness _ _
example : tests check_05f9d2d1a38a_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十二条（节选）　居民委员会、村民委员会应当将国防教育纳入社会主义精神文明建设的内容，结合征兵工作、拥军优属以及重大节日、纪念日活动开展国防教育。
村居委员会职责
-/
def check_05f9d2d1a38a_12 : Rule := ⟨.committees, "居民委员会、村民委员会", "将国防教育纳入社会主义精神文明建设的内容，结合征兵工作、拥军优属以及重大节日、纪念日活动开展国防教育", false⟩
theorem rule_05f9d2d1a38a_12 (xs : List Entry) :
    review check_05f9d2d1a38a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05f9d2d1a38a_12 x :=
  witness _ _
example : tests check_05f9d2d1a38a_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第八条（节选）　县级以上地方人民政府自然资源主管部门应当会同有关部门开展土地变更调查。
县级以上职责
-/
def check_a6764ba02342_8 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源主管部门", "会同有关部门开展土地变更调查", false⟩
theorem rule_a6764ba02342_8 (xs : List Entry) :
    review check_a6764ba02342_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6764ba02342_8 x :=
  witness _ _
example : tests check_a6764ba02342_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十条（节选）　县级以上地方人民政府应当建立补充耕地指标储备库，确保本行政区域内耕地占补平衡。
县级以上职责
-/
def check_a6764ba02342_10 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立补充耕地指标储备库，确保本行政区域内耕地占补平衡", false⟩
theorem rule_a6764ba02342_10 (xs : List Entry) :
    review check_a6764ba02342_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6764ba02342_10 x :=
  witness _ _
example : tests check_a6764ba02342_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十条（节选）　乡（镇）人民政府、街道办事处应当加强对宅基地申请、审批、使用的全程监管，开展农村宅基地动态巡查，及时发现和处置涉及宅基地的各类违法行为。
乡镇和街道职责
-/
def check_a6764ba02342_40 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对宅基地申请、审批、使用的全程监管，开展农村宅基地动态巡查，及时发现和处置涉及宅基地的各类违法行为", false⟩
theorem rule_a6764ba02342_40 (xs : List Entry) :
    review check_a6764ba02342_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6764ba02342_40 x :=
  witness _ _
example : tests check_a6764ba02342_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十五条（节选）　地方各级人民政府应当支持农村集体经济组织及其成员采取自营、出租、入股等多种方式，依法盘活利用农村闲置宅基地和闲置住宅。
各级职责
-/
def check_a6764ba02342_45 : Rule := ⟨.localLevels, "地方各级人民政府", "支持农村集体经济组织及其成员采取自营、出租、入股等多种方式，依法盘活利用农村闲置宅基地和闲置住宅", false⟩
theorem rule_a6764ba02342_45 (xs : List Entry) :
    review check_a6764ba02342_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6764ba02342_45 x :=
  witness _ _
example : tests check_a6764ba02342_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十四条（节选）　县级以上地方人民政府农业农村主管部门应当会同生态环境等有关部门加强对农药、肥料等农业投入品的包装废弃物和农用薄膜回收、贮运、综合利用与处理的监督管理，引导、支持单位和个人回收农业投入品包装废弃物和农用薄膜。
县级以上职责
-/
def check_6460a94dc013_24 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村主管部门", "会同生态环境等有关部门加强对农药、肥料等农业投入品的包装废弃物和农用薄膜回收、贮运、综合利用与处理的监督管理，引导、支持单位和个人回收农业投入品包装废弃物和农用薄膜", false⟩
theorem rule_6460a94dc013_24 (xs : List Entry) :
    review check_6460a94dc013_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6460a94dc013_24 x :=
  witness _ _
example : tests check_6460a94dc013_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第九条（节选）　县级以上地方人民政府应当支持地方金融发展，加强政策扶持，做好机构培育、市场建设、人才引进、环境营造等工作。
县级以上职责
-/
def check_1559be5bd051_9 : Rule := ⟨.countyUp, "县级以上地方人民政府", "支持地方金融发展，加强政策扶持，做好机构培育、市场建设、人才引进、环境营造等工作", false⟩
theorem rule_1559be5bd051_9 (xs : List Entry) :
    review check_1559be5bd051_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1559be5bd051_9 x :=
  witness _ _
example : tests check_1559be5bd051_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十条（节选）　县级以上地方人民政府有关部门应当为地方金融组织办理抵（质）押物登记等有关事项提供便利，落实税收优惠政策，推动建立与区域性股权市场股权登记对接机制。
县级以上职责
-/
def check_1559be5bd051_10 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "为地方金融组织办理抵（质）押物登记等有关事项提供便利，落实税收优惠政策，推动建立与区域性股权市场股权登记对接机制", false⟩
theorem rule_1559be5bd051_10 (xs : List Entry) :
    review check_1559be5bd051_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1559be5bd051_10 x :=
  witness _ _
example : tests check_1559be5bd051_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十七条（节选）　县级以上地方人民政府发展改革部门应当依法对城市供水价格成本开展定调价监审或者定期监审，按照有关规定组织听证，制定或者调整城市供水价格。
县级以上职责
-/
def check_0188c5294eeb_37 : Rule := ⟨.countyUp, "县级以上地方人民政府发展改革部门", "依法对城市供水价格成本开展定调价监审或者定期监审，按照有关规定组织听证，制定或者调整城市供水价格", false⟩
theorem rule_0188c5294eeb_37 (xs : List Entry) :
    review check_0188c5294eeb_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0188c5294eeb_37 x :=
  witness _ _
example : tests check_0188c5294eeb_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十三条（节选）　任何单位和个人不得阻挠。
普遍禁止
-/
def check_0188c5294eeb_53 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠", true⟩
theorem rule_0188c5294eeb_53 (xs : List Entry) :
    review check_0188c5294eeb_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0188c5294eeb_53 x :=
  witness _ _
example : tests check_0188c5294eeb_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十四条（节选）　任何单位和个人不得干扰、阻碍城乡生活垃圾处理设施的建设。
普遍禁止
-/
def check_d29a035b8004_14 : Rule := ⟨.publicActors, "任何单位和个人", "干扰、阻碍城乡生活垃圾处理设施的建设", true⟩
theorem rule_d29a035b8004_14 (xs : List Entry) :
    review check_d29a035b8004_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d29a035b8004_14 x :=
  witness _ _
example : tests check_d29a035b8004_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十一条（节选）　乡（镇）人民政府和街道办事处应当对所辖区域内管理责任人履行管理责任的情况进行监督。
乡镇和街道职责
-/
def check_d29a035b8004_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "对所辖区域内管理责任人履行管理责任的情况进行监督", false⟩
theorem rule_d29a035b8004_31 (xs : List Entry) :
    review check_d29a035b8004_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d29a035b8004_31 x :=
  witness _ _
example : tests check_d29a035b8004_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十三条（节选）　县级以上地方人民政府应当对农村生活垃圾的转运给予财政补助和支持。
县级以上职责
-/
def check_d29a035b8004_43 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对农村生活垃圾的转运给予财政补助和支持", false⟩
theorem rule_d29a035b8004_43 (xs : List Entry) :
    review check_d29a035b8004_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d29a035b8004_43 x :=
  witness _ _
example : tests check_d29a035b8004_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第七条（节选）　任何单位和个人都应当保持建筑物、构筑物及其他设施的完好、整洁、美观。
普遍义务
-/
def check_a67a2579b4a4_7 : Rule := ⟨.publicActors, "任何单位和个人都", "保持建筑物、构筑物及其他设施的完好、整洁、美观", false⟩
theorem rule_a67a2579b4a4_7 (xs : List Entry) :
    review check_a67a2579b4a4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a67a2579b4a4_7 x :=
  witness _ _
example : tests check_a67a2579b4a4_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十六条（节选）　任何单位和个人不得将未经化粪处理的粪便直接排入下水道。
普遍禁止
-/
def check_a67a2579b4a4_16 : Rule := ⟨.publicActors, "任何单位和个人", "将未经化粪处理的粪便直接排入下水道", true⟩
theorem rule_a67a2579b4a4_16 (xs : List Entry) :
    review check_a67a2579b4a4_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a67a2579b4a4_16 x :=
  witness _ _
example : tests check_a67a2579b4a4_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十五条（节选）　任何单位和个人不得侵占、损毁、拆迁、封闭现有的环境卫生设施。
普遍禁止
-/
def check_a67a2579b4a4_25 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、拆迁、封闭现有的环境卫生设施", true⟩
theorem rule_a67a2579b4a4_25 (xs : List Entry) :
    review check_a67a2579b4a4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a67a2579b4a4_25 x :=
  witness _ _
example : tests check_a67a2579b4a4_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当制止大气污染违法行为，并及时向上一级人民政府有关部门报告。
乡镇和街道职责
-/
def check_451fcd34a361_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "制止大气污染违法行为，并及时向上一级人民政府有关部门报告", false⟩
theorem rule_451fcd34a361_18 (xs : List Entry) :
    review check_451fcd34a361_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_451fcd34a361_18 x :=
  witness _ _
example : tests check_451fcd34a361_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十五条（节选）　地方各级人民政府应当引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少燃放烟花爆竹和祭祀烧纸产生的污染。
各级职责
-/
def check_451fcd34a361_65 : Rule := ⟨.localLevels, "地方各级人民政府", "引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，减少燃放烟花爆竹和祭祀烧纸产生的污染", false⟩
theorem rule_451fcd34a361_65 (xs : List Entry) :
    review check_451fcd34a361_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_451fcd34a361_65 x :=
  witness _ _
example : tests check_451fcd34a361_65 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十九条（节选）　县级以上地方各级人民政府应当依法建立失业保险基金财务、会计、审计制度。
县级以上职责
-/
def check_0bf2f3cfdc27_29 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "依法建立失业保险基金财务、会计、审计制度", false⟩
theorem rule_0bf2f3cfdc27_29 (xs : List Entry) :
    review check_0bf2f3cfdc27_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bf2f3cfdc27_29 x :=
  witness _ _
example : tests check_0bf2f3cfdc27_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十七条（节选）　县级以上地方人民政府应当在每年的财政预算中安排见义勇为专项经费，用于对见义勇为人员的奖励和保护。
县级以上职责
-/
def check_0f8ef197873c_27 : Rule := ⟨.countyUp, "县级以上地方人民政府", "在每年的财政预算中安排见义勇为专项经费，用于对见义勇为人员的奖励和保护", false⟩
theorem rule_0f8ef197873c_27 (xs : List Entry) :
    review check_0f8ef197873c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f8ef197873c_27 x :=
  witness _ _
example : tests check_0f8ef197873c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第十五条（节选）　县级以上地方人民政府工作部门应当有适当数量的妇女担任正职领导。
县级以上职责
-/
def check_6b6067f62677_15 : Rule := ⟨.countyUp, "县级以上地方人民政府工作部门", "有适当数量的妇女担任正职领导", false⟩
theorem rule_6b6067f62677_15 (xs : List Entry) :
    review check_6b6067f62677_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b6067f62677_15 x :=
  witness _ _
example : tests check_6b6067f62677_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第三十四条（节选）　地方各级人民政府和有关部门应当完善就业政策与就业保障措施，为妇女创造公平的就业创业环境，依法保障妇女就业创业、职业发展等方面的合法权益。
各级职责
-/
def check_6b6067f62677_34 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门", "完善就业政策与就业保障措施，为妇女创造公平的就业创业环境，依法保障妇女就业创业、职业发展等方面的合法权益", false⟩
theorem rule_6b6067f62677_34 (xs : List Entry) :
    review check_6b6067f62677_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b6067f62677_34 x :=
  witness _ _
example : tests check_6b6067f62677_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十二条（节选）　任何组织和个人不得以未婚、结婚、离婚、丧偶、户无男性等为由，阻挠或者强迫农村妇女迁移户籍，侵害妇女在农村集体经济组织中的各项权益。
普遍禁止
-/
def check_6b6067f62677_42 : Rule := ⟨.publicActors, "任何组织和个人", "以未婚、结婚、离婚、丧偶、户无男性等为由，阻挠或者强迫农村妇女迁移户籍，侵害妇女在农村集体经济组织中的各项权益", true⟩
theorem rule_6b6067f62677_42 (xs : List Entry) :
    review check_6b6067f62677_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b6067f62677_42 x :=
  witness _ _
example : tests check_6b6067f62677_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十九条（节选）　地方各级人民政府和有关部门应当把妇女权益保障作为家庭教育工作的重要内容，为家庭提供婚姻家庭教育指导服务，引导建立平等、和睦、文明的婚姻家庭关系。
各级职责
-/
def check_6b6067f62677_49 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门", "把妇女权益保障作为家庭教育工作的重要内容，为家庭提供婚姻家庭教育指导服务，引导建立平等、和睦、文明的婚姻家庭关系", false⟩
theorem rule_6b6067f62677_49 (xs : List Entry) :
    review check_6b6067f62677_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b6067f62677_49 x :=
  witness _ _
example : tests check_6b6067f62677_49 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十四条（节选）　县级以上地方人民政府教育行政部门应当会同市场监督管理、卫生健康等部门，建立健全学校供餐安全管理制度和退出机制。
县级以上职责
-/
def check_b5496b09eb24_34 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政部门", "会同市场监督管理、卫生健康等部门，建立健全学校供餐安全管理制度和退出机制", false⟩
theorem rule_b5496b09eb24_34 (xs : List Entry) :
    review check_b5496b09eb24_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5496b09eb24_34 x :=
  witness _ _
example : tests check_b5496b09eb24_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十六条（节选）　县级以上地方人民政府文化和旅游、新闻出版行政部门应当会同公安、市场监督管理等行政部门对学校周边出版物市场定期检查，依法制止或者查处制售非法出版物或者含有危害未成年人身心健康内容的出版物的行为。
县级以上职责
-/
def check_b5496b09eb24_36 : Rule := ⟨.countyUp, "县级以上地方人民政府文化和旅游、新闻出版行政部门", "会同公安、市场监督管理等行政部门对学校周边出版物市场定期检查，依法制止或者查处制售非法出版物或者含有危害未成年人身心健康内容的出版物的行为", false⟩
theorem rule_b5496b09eb24_36 (xs : List Entry) :
    review check_b5496b09eb24_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5496b09eb24_36 x :=
  witness _ _
example : tests check_b5496b09eb24_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十六条（节选）　县级以上地方人民政府应当加强渔船动态监控管理系统建设，建立渔业灾害监测预警信息共享机制，加强对安全求助终端设备安装和使用情况的监管。
县级以上职责
-/
def check_9fd29a9da5cc_36 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强渔船动态监控管理系统建设，建立渔业灾害监测预警信息共享机制，加强对安全求助终端设备安装和使用情况的监管", false⟩
theorem rule_9fd29a9da5cc_36 (xs : List Entry) :
    review check_9fd29a9da5cc_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fd29a9da5cc_36 x :=
  witness _ _
example : tests check_9fd29a9da5cc_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第四十八条（节选）　县级以上地方人民政府负有安全生产监督管理职责的部门、功能区管理机构应当按照职责在危险化学品的生产、储存、装卸、使用、经营、运输单位比较集中的区域，根据区域特点和安全生产需要，组织开展风险辨识和安全评估，落实风险应对措施，降低公共安全风险。
县级以上职责
-/
def check_9fd29a9da5cc_48 : Rule := ⟨.countyUp, "县级以上地方人民政府负有安全生产监督管理职责的部门、功能区管理机构", "按照职责在危险化学品的生产、储存、装卸、使用、经营、运输单位比较集中的区域，根据区域特点和安全生产需要，组织开展风险辨识和安全评估，落实风险应对措施，降低公共安全风险", false⟩
theorem rule_9fd29a9da5cc_48 (xs : List Entry) :
    review check_9fd29a9da5cc_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fd29a9da5cc_48 x :=
  witness _ _
example : tests check_9fd29a9da5cc_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第五十条（节选）　县级以上地方人民政府负有安全生产监督管理职责的部门应当依法加强对本行业、领域安全生产有关技术服务机构的监督管理。
县级以上职责
-/
def check_9fd29a9da5cc_50 : Rule := ⟨.countyUp, "县级以上地方人民政府负有安全生产监督管理职责的部门", "依法加强对本行业、领域安全生产有关技术服务机构的监督管理", false⟩
theorem rule_9fd29a9da5cc_50 (xs : List Entry) :
    review check_9fd29a9da5cc_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fd29a9da5cc_50 x :=
  witness _ _
example : tests check_9fd29a9da5cc_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第五十九条（节选）　任何单位和个人都应当支持、配合事故抢救，并提供一切便利条件。
普遍义务
-/
def check_9fd29a9da5cc_59 : Rule := ⟨.publicActors, "任何单位和个人都", "支持、配合事故抢救，并提供一切便利条件", false⟩
theorem rule_9fd29a9da5cc_59 (xs : List Entry) :
    review check_9fd29a9da5cc_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fd29a9da5cc_59 x :=
  witness _ _
example : tests check_9fd29a9da5cc_59 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十三条（节选）　任何组织或者个人不得在宗教活动场所、宗教院校、指定的临时宗教活动地点以外的公共场所传教。
普遍禁止
-/
def check_ac423f2b220e_43 : Rule := ⟨.publicActors, "任何组织或者个人", "在宗教活动场所、宗教院校、指定的临时宗教活动地点以外的公共场所传教", true⟩
theorem rule_ac423f2b220e_43 (xs : List Entry) :
    review check_ac423f2b220e_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac423f2b220e_43 x :=
  witness _ _
example : tests check_ac423f2b220e_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十四条（节选）　任何组织或者个人不得在宗教院校以外的学校、托幼机构、校外培训机构等教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
普遍禁止
-/
def check_ac423f2b220e_44 : Rule := ⟨.publicActors, "任何组织或者个人", "在宗教院校以外的学校、托幼机构、校外培训机构等教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所", true⟩
theorem rule_ac423f2b220e_44 (xs : List Entry) :
    review check_ac423f2b220e_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac423f2b220e_44 x :=
  witness _ _
example : tests check_ac423f2b220e_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十五条（节选）　任何组织或者个人不得运送、销售、复制、散发、摆放和张贴非法制作或者非法入境的宗教类出版物、印刷品、音像制品等宣传品。
普遍禁止
-/
def check_ac423f2b220e_45 : Rule := ⟨.publicActors, "任何组织或者个人", "运送、销售、复制、散发、摆放和张贴非法制作或者非法入境的宗教类出版物、印刷品、音像制品等宣传品", true⟩
theorem rule_ac423f2b220e_45 (xs : List Entry) :
    review check_ac423f2b220e_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac423f2b220e_45 x :=
  witness _ _
example : tests check_ac423f2b220e_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十一条（节选）　任何组织或者个人不得将捐赠给宗教团体、宗教院校和宗教活动场所的财物据为己有。
普遍禁止
-/
def check_ac423f2b220e_51 : Rule := ⟨.publicActors, "任何组织或者个人", "将捐赠给宗教团体、宗教院校和宗教活动场所的财物据为己有", true⟩
theorem rule_ac423f2b220e_51 (xs : List Entry) :
    review check_ac423f2b220e_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac423f2b220e_51 x :=
  witness _ _
example : tests check_ac423f2b220e_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十二条（节选）　县级以上地方人民政府应当依法妥善处理宗教团体、宗教院校、宗教活动场所的土地确权、房产登记等历史遗留问题。
县级以上职责
-/
def check_ac423f2b220e_52 : Rule := ⟨.countyUp, "县级以上地方人民政府", "依法妥善处理宗教团体、宗教院校、宗教活动场所的土地确权、房产登记等历史遗留问题", false⟩
theorem rule_ac423f2b220e_52 (xs : List Entry) :
    review check_ac423f2b220e_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac423f2b220e_52 x :=
  witness _ _
example : tests check_ac423f2b220e_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第十六条（节选）　任何单位和个人不得以任何方式授意、指使、强令会计机构及会计人员违法办理会计事项。
普遍禁止
-/
def check_f07590512103_16 : Rule := ⟨.publicActors, "任何单位和个人", "以任何方式授意、指使、强令会计机构及会计人员违法办理会计事项", true⟩
theorem rule_f07590512103_16 (xs : List Entry) :
    review check_f07590512103_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f07590512103_16 x :=
  witness _ _
example : tests check_f07590512103_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第九条（节选）　地方各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的建议、意见，加强和改进各方面工作。
各级职责
-/
def check_79188b42c64e_9 : Rule := ⟨.localLevels, "地方各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的建议、意见，加强和改进各方面工作", false⟩
theorem rule_79188b42c64e_9 (xs : List Entry) :
    review check_79188b42c64e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_79188b42c64e_9 x :=
  witness _ _
example : tests check_79188b42c64e_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第九条（节选）　各级人民政府和农业技术推广行政部门、农业技术推广机构应当鼓励、指导、支持民营科技组织开展农业科研和技术推广，并为其提供信息，搞好服务。
各级职责
-/
def check_80597f834cfb_9 : Rule := ⟨.localLevels, "各级人民政府和农业技术推广行政部门、农业技术推广机构", "鼓励、指导、支持民营科技组织开展农业科研和技术推广，并为其提供信息，搞好服务", false⟩
theorem rule_80597f834cfb_9 (xs : List Entry) :
    review check_80597f834cfb_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80597f834cfb_9 x :=
  witness _ _
example : tests check_80597f834cfb_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十一条（节选）　任何单位和个人不得侵占和挪用。
普遍禁止
-/
def check_80597f834cfb_11 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和挪用", true⟩
theorem rule_80597f834cfb_11 (xs : List Entry) :
    review check_80597f834cfb_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80597f834cfb_11 x :=
  witness _ _
example : tests check_80597f834cfb_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第十条（节选）　县级以上地方人民政府国土资源行政主管部门应当把已依法批准征收土地的用途、面积、位置、补偿标准、安置途径等事项书面通知到被征收土地的发包方和承包方。
县级以上职责
-/
def check_7391ba17d580_10 : Rule := ⟨.countyUp, "县级以上地方人民政府国土资源行政主管部门", "把已依法批准征收土地的用途、面积、位置、补偿标准、安置途径等事项书面通知到被征收土地的发包方和承包方", false⟩
theorem rule_7391ba17d580_10 (xs : List Entry) :
    review check_7391ba17d580_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7391ba17d580_10 x :=
  witness _ _
example : tests check_7391ba17d580_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四条（节选）　县级以上地方各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
县级以上职责
-/
def check_0b08bedcdc43_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_0b08bedcdc43_4 (xs : List Entry) :
    review check_0b08bedcdc43_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b08bedcdc43_4 x :=
  witness _ _
example : tests check_0b08bedcdc43_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第三条（节选）　地方各级人民政府应当采取措施加强对国家通用语言文字工作的领导，为国家通用语言文字工作的开展提供必要的经费保障。
各级职责
-/
def check_7c0a4edf3beb_3 : Rule := ⟨.localLevels, "地方各级人民政府", "采取措施加强对国家通用语言文字工作的领导，为国家通用语言文字工作的开展提供必要的经费保障", false⟩
theorem rule_7c0a4edf3beb_3 (xs : List Entry) :
    review check_7c0a4edf3beb_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c0a4edf3beb_3 x :=
  witness _ _
example : tests check_7c0a4edf3beb_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十条（节选）　县级以上地方人民政府应当加强城乡规划测绘工作及自然资源、地理空间数据库建设，提高城乡规划管理信息化水平，促进有关行政主管部门之间的信息共享，保障城乡规划的科学制定、有效实施。
县级以上职责
-/
def check_8bb9819fece5_10 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强城乡规划测绘工作及自然资源、地理空间数据库建设，提高城乡规划管理信息化水平，促进有关行政主管部门之间的信息共享，保障城乡规划的科学制定、有效实施", false⟩
theorem rule_8bb9819fece5_10 (xs : List Entry) :
    review check_8bb9819fece5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bb9819fece5_10 x :=
  witness _ _
example : tests check_8bb9819fece5_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十八条（节选）　县级以上地方人民政府城乡规划主管部门和其他有关部门应当建立违反城乡规划行为的举报、控告受理制度。
县级以上职责
-/
def check_8bb9819fece5_58 : Rule := ⟨.countyUp, "县级以上地方人民政府城乡规划主管部门和其他有关部门", "建立违反城乡规划行为的举报、控告受理制度", false⟩
theorem rule_8bb9819fece5_58 (xs : List Entry) :
    review check_8bb9819fece5_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bb9819fece5_58 x :=
  witness _ _
example : tests check_8bb9819fece5_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_e6a3cf3b0c02_4 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_e6a3cf3b0c02_4 (xs : List Entry) :
    review check_e6a3cf3b0c02_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6a3cf3b0c02_4 x :=
  witness _ _
example : tests check_e6a3cf3b0c02_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第七条（节选）　县级以上地方人民政府有关部门应当落实国家和省的各项优惠政策。
县级以上职责
-/
def check_1d876f5b6e0a_7 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "落实国家和省的各项优惠政策", false⟩
theorem rule_1d876f5b6e0a_7 (xs : List Entry) :
    review check_1d876f5b6e0a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d876f5b6e0a_7 x :=
  witness _ _
example : tests check_1d876f5b6e0a_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十四条（节选）　地方各级人民政府及其有关部门应当在政策、资金、师资、教材等方面扶持海外华文教育。
各级职责
-/
def check_1d876f5b6e0a_24 : Rule := ⟨.localLevels, "地方各级人民政府及其有关部门", "在政策、资金、师资、教材等方面扶持海外华文教育", false⟩
theorem rule_1d876f5b6e0a_24 (xs : List Entry) :
    review check_1d876f5b6e0a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d876f5b6e0a_24 x :=
  witness _ _
example : tests check_1d876f5b6e0a_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第三条（节选）　各级人民政府应当认真组织每年的教师节活动。
各级职责
-/
def check_cff8c7c62e58_3 : Rule := ⟨.localLevels, "各级人民政府", "认真组织每年的教师节活动", false⟩
theorem rule_cff8c7c62e58_3 (xs : List Entry) :
    review check_cff8c7c62e58_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cff8c7c62e58_3 x :=
  witness _ _
example : tests check_cff8c7c62e58_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十五条（节选）　县级以上地方人民政府及其有关部门应当完善政策措施，支持外出务工经商人员、高校毕业生、退役军人等参与乡村治理。
县级以上职责
-/
def check_e013f4ca8f2e_35 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "完善政策措施，支持外出务工经商人员、高校毕业生、退役军人等参与乡村治理", false⟩
theorem rule_e013f4ca8f2e_35 (xs : List Entry) :
    review check_e013f4ca8f2e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e013f4ca8f2e_35 x :=
  witness _ _
example : tests check_e013f4ca8f2e_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十六条（节选）　县级以上地方各级人民政府应当及时将换届选举和村民自治的其他重大问题向同级人民代表大会常务委员会报告。
县级以上职责
-/
def check_e013f4ca8f2e_36 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "及时将换届选举和村民自治的其他重大问题向同级人民代表大会常务委员会报告", false⟩
theorem rule_e013f4ca8f2e_36 (xs : List Entry) :
    review check_e013f4ca8f2e_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e013f4ca8f2e_36 x :=
  witness _ _
example : tests check_e013f4ca8f2e_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三条（节选）　县级以上地方人民政府有关部门应当按照各自职责，做好残疾人工作。
县级以上职责
-/
def check_1b7ae0a399a8_3 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照各自职责，做好残疾人工作", false⟩
theorem rule_1b7ae0a399a8_3 (xs : List Entry) :
    review check_1b7ae0a399a8_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b7ae0a399a8_3 x :=
  witness _ _
example : tests check_1b7ae0a399a8_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第二十条（节选）　县级以上地方各级人民政府应当将残疾人教育纳入全民教育发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利。
县级以上职责
-/
def check_1b7ae0a399a8_20 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将残疾人教育纳入全民教育发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利", false⟩
theorem rule_1b7ae0a399a8_20 (xs : List Entry) :
    review check_1b7ae0a399a8_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b7ae0a399a8_20 x :=
  witness _ _
example : tests check_1b7ae0a399a8_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第十三条（节选）　县级以上地方人民政府渔业行政主管部门应当加强对签订承包合同的指导和服务工作。
县级以上职责
-/
def check_8324ad2d5752_13 : Rule := ⟨.countyUp, "县级以上地方人民政府渔业行政主管部门", "加强对签订承包合同的指导和服务工作", false⟩
theorem rule_8324ad2d5752_13 (xs : List Entry) :
    review check_8324ad2d5752_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8324ad2d5752_13 x :=
  witness _ _
example : tests check_8324ad2d5752_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第十七条（节选）　县级以上地方人民政府渔业行政主管部门应当加强水产苗种质量管理，定期组织开展水产苗种质量检测，并向社会公布检测结果。
县级以上职责
-/
def check_8324ad2d5752_17 : Rule := ⟨.countyUp, "县级以上地方人民政府渔业行政主管部门", "加强水产苗种质量管理，定期组织开展水产苗种质量检测，并向社会公布检测结果", false⟩
theorem rule_8324ad2d5752_17 (xs : List Entry) :
    review check_8324ad2d5752_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8324ad2d5752_17 x :=
  witness _ _
example : tests check_8324ad2d5752_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第十九条（节选）　县级以上地方人民政府渔业行政主管部门应当加强对水产品生产的指导和监督检查。
县级以上职责
-/
def check_8324ad2d5752_19 : Rule := ⟨.countyUp, "县级以上地方人民政府渔业行政主管部门", "加强对水产品生产的指导和监督检查", false⟩
theorem rule_8324ad2d5752_19 (xs : List Entry) :
    review check_8324ad2d5752_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8324ad2d5752_19 x :=
  witness _ _
example : tests check_8324ad2d5752_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十三条（节选）　任何单位和个人不得擅自设置、移动、占用、损毁交通信号灯、交通标志、交通标线、交通隔离设施和交通技术监控设备。
普遍禁止
-/
def check_cfc84faa2a5f_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、占用、损毁交通信号灯、交通标志、交通标线、交通隔离设施和交通技术监控设备", true⟩
theorem rule_cfc84faa2a5f_23 (xs : List Entry) :
    review check_cfc84faa2a5f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfc84faa2a5f_23 x :=
  witness _ _
example : tests check_cfc84faa2a5f_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十七条（节选）　任何单位和个人不得在道路上擅自设置停车泊位、出租汽车临时停靠站（点）或者设置障碍影响车辆在停车泊位内停放。
普遍禁止
-/
def check_cfc84faa2a5f_27 : Rule := ⟨.publicActors, "任何单位和个人", "在道路上擅自设置停车泊位、出租汽车临时停靠站（点）或者设置障碍影响车辆在停车泊位内停放", true⟩
theorem rule_cfc84faa2a5f_27 (xs : List Entry) :
    review check_cfc84faa2a5f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfc84faa2a5f_27 x :=
  witness _ _
example : tests check_cfc84faa2a5f_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第二十二条（节选）　县级以上地方人民政府教育行政部门应当做好学校家庭教育指导的管理工作，将其纳入教育督导范围。
县级以上职责
-/
def check_a6192947366f_22 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政部门", "做好学校家庭教育指导的管理工作，将其纳入教育督导范围", false⟩
theorem rule_a6192947366f_22 (xs : List Entry) :
    review check_a6192947366f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6192947366f_22 x :=
  witness _ _
example : tests check_a6192947366f_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第二十三条（节选）　乡（镇）人民政府、街道办事处应当将家庭教育指导服务纳入社区服务，指导居民委员会、村民委员会依托社区家长学校、社区少先队工作委员会等平台开展家庭教育活动。
乡镇和街道职责
-/
def check_a6192947366f_23 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将家庭教育指导服务纳入社区服务，指导居民委员会、村民委员会依托社区家长学校、社区少先队工作委员会等平台开展家庭教育活动", false⟩
theorem rule_a6192947366f_23 (xs : List Entry) :
    review check_a6192947366f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6192947366f_23 x :=
  witness _ _
example : tests check_a6192947366f_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第六条（节选）　县级以上地方人民政府人力资源和社会保障部门应当将劳动法律监督信息纳入政府网络平台，与地方总工会实现劳动争议调解、仲裁、劳动保障行政处罚等信息的互联互通。
县级以上职责
-/
def check_65c6174df4a3_6 : Rule := ⟨.countyUp, "县级以上地方人民政府人力资源和社会保障部门", "将劳动法律监督信息纳入政府网络平台，与地方总工会实现劳动争议调解、仲裁、劳动保障行政处罚等信息的互联互通", false⟩
theorem rule_65c6174df4a3_6 (xs : List Entry) :
    review check_65c6174df4a3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65c6174df4a3_6 x :=
  witness _ _
example : tests check_65c6174df4a3_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第十四条（节选）　县级以上地方人民政府应当完善公共法律服务体系，统筹发挥调解组织、仲裁机构、律师事务所、基层法律服务所和公证机构等组织力量，提供多元化解纠纷服务。
县级以上职责
-/
def check_55dd285e32aa_14 : Rule := ⟨.countyUp, "县级以上地方人民政府", "完善公共法律服务体系，统筹发挥调解组织、仲裁机构、律师事务所、基层法律服务所和公证机构等组织力量，提供多元化解纠纷服务", false⟩
theorem rule_55dd285e32aa_14 (xs : List Entry) :
    review check_55dd285e32aa_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55dd285e32aa_14 x :=
  witness _ _
example : tests check_55dd285e32aa_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第十六条（节选）　地方各级人民政府及有关部门、平安建设主管机构应当建立健全社会风险防控运行制度，形成监测、预警、处置和反馈的风险闭环管控机制。
各级职责
-/
def check_55dd285e32aa_16 : Rule := ⟨.localLevels, "地方各级人民政府及有关部门、平安建设主管机构", "建立健全社会风险防控运行制度，形成监测、预警、处置和反馈的风险闭环管控机制", false⟩
theorem rule_55dd285e32aa_16 (xs : List Entry) :
    review check_55dd285e32aa_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55dd285e32aa_16 x :=
  witness _ _
example : tests check_55dd285e32aa_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十一条（节选）　地方各级人民政府应当依法开展见义勇为人员奖励和保护等相关工作，支持、帮助见义勇为人员维护其合法权益。
各级职责
-/
def check_55dd285e32aa_41 : Rule := ⟨.localLevels, "地方各级人民政府", "依法开展见义勇为人员奖励和保护等相关工作，支持、帮助见义勇为人员维护其合法权益", false⟩
theorem rule_55dd285e32aa_41 (xs : List Entry) :
    review check_55dd285e32aa_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55dd285e32aa_41 x :=
  witness _ _
example : tests check_55dd285e32aa_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十三条（节选）　地方各级人民政府及有关部门应当严格落实平安建设属地主体责任和行业主管责任，全面负责本地区、本行业、本部门维护国家安全和社会稳定工作。
各级职责
-/
def check_55dd285e32aa_43 : Rule := ⟨.localLevels, "地方各级人民政府及有关部门", "严格落实平安建设属地主体责任和行业主管责任，全面负责本地区、本行业、本部门维护国家安全和社会稳定工作", false⟩
theorem rule_55dd285e32aa_43 (xs : List Entry) :
    review check_55dd285e32aa_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55dd285e32aa_43 x :=
  witness _ _
example : tests check_55dd285e32aa_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十六条（节选）　地方各级人民政府应当将平安建设工作情况列入向同级人民代表大会及其常务委员会、乡镇人民代表大会及其主席团报告工作的重要内容。
各级职责
-/
def check_55dd285e32aa_46 : Rule := ⟨.localLevels, "地方各级人民政府", "将平安建设工作情况列入向同级人民代表大会及其常务委员会、乡镇人民代表大会及其主席团报告工作的重要内容", false⟩
theorem rule_55dd285e32aa_46 (xs : List Entry) :
    review check_55dd285e32aa_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55dd285e32aa_46 x :=
  witness _ _
example : tests check_55dd285e32aa_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三十八条（节选）　县级以上地方人民政府建设行政主管部门和交通、水利等有关行政主管部门应当加强对建设工程质量的监督管理，及时查处建设工程质量问题。
县级以上职责
-/
def check_e9cdd2da3691_38 : Rule := ⟨.countyUp, "县级以上地方人民政府建设行政主管部门和交通、水利等有关行政主管部门", "加强对建设工程质量的监督管理，及时查处建设工程质量问题", false⟩
theorem rule_e9cdd2da3691_38 (xs : List Entry) :
    review check_e9cdd2da3691_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9cdd2da3691_38 x :=
  witness _ _
example : tests check_e9cdd2da3691_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当按照县（市、区）人民政府兵役机关的要求，设立兵役登记站，并告示和书面通知户籍在本辖区的适龄公民按时履行兵役登记手续。
乡镇和街道职责
-/
def check_39a786f2b6fd_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照县（市、区）人民政府兵役机关的要求，设立兵役登记站，并告示和书面通知户籍在本辖区的适龄公民按时履行兵役登记手续", false⟩
theorem rule_39a786f2b6fd_8 (xs : List Entry) :
    review check_39a786f2b6fd_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a786f2b6fd_8 x :=
  witness _ _
example : tests check_39a786f2b6fd_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当根据县（市、区）人民政府征兵办公室确定的送检的应征公民人数，从预定征集的应征公民中择优确定送检人员，并组织送检人员到体检站参加体格检查。
乡镇和街道职责
-/
def check_39a786f2b6fd_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据县（市、区）人民政府征兵办公室确定的送检的应征公民人数，从预定征集的应征公民中择优确定送检人员，并组织送检人员到体检站参加体格检查", false⟩
theorem rule_39a786f2b6fd_13 (xs : List Entry) :
    review check_39a786f2b6fd_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a786f2b6fd_13 x :=
  witness _ _
example : tests check_39a786f2b6fd_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十七条（节选）　县级以上地方人民政府应当根据实际给予适当的经费支持。
县级以上职责
-/
def check_6a930fcade2b_37 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据实际给予适当的经费支持", false⟩
theorem rule_6a930fcade2b_37 (xs : List Entry) :
    review check_6a930fcade2b_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a930fcade2b_37 x :=
  witness _ _
example : tests check_6a930fcade2b_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十九条（节选）　县级以上地方人民政府住房和城乡建设、发展改革、市场监督管理等有关部门应当依据各自职责，加强对房屋安全鉴定服务质量、收费行为等的监督管理，引导房屋安全鉴定机构依法诚信开展鉴定活动，促进房屋安全鉴定行业健康发展。
县级以上职责
-/
def check_acc8978a5a84_29 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设、发展改革、市场监督管理等有关部门", "依据各自职责，加强对房屋安全鉴定服务质量、收费行为等的监督管理，引导房屋安全鉴定机构依法诚信开展鉴定活动，促进房屋安全鉴定行业健康发展", false⟩
theorem rule_acc8978a5a84_29 (xs : List Entry) :
    review check_acc8978a5a84_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acc8978a5a84_29 x :=
  witness _ _
example : tests check_acc8978a5a84_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第四条（节选）　地方各级人民政府建设、房地产行政主管部门、工商行政管理部门和其他有关行政管理部门应当在各自的职责范围内，维护房屋消费者的合法权益。
各级职责
-/
def check_63ac0f9702a5_4 : Rule := ⟨.localLevels, "地方各级人民政府建设、房地产行政主管部门、工商行政管理部门和其他有关行政管理部门", "在各自的职责范围内，维护房屋消费者的合法权益", false⟩
theorem rule_63ac0f9702a5_4 (xs : List Entry) :
    review check_63ac0f9702a5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63ac0f9702a5_4 x :=
  witness _ _
example : tests check_63ac0f9702a5_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十五条（节选）　地方各级人民政府应当每年安排一定数量的公益性岗位，用于招（聘）符合条件的军属。
各级职责
-/
def check_e28281b09d7b_35 : Rule := ⟨.localLevels, "地方各级人民政府", "每年安排一定数量的公益性岗位，用于招（聘）符合条件的军属", false⟩
theorem rule_e28281b09d7b_35 (xs : List Entry) :
    review check_e28281b09d7b_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e28281b09d7b_35 x :=
  witness _ _
example : tests check_e28281b09d7b_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第三条（节选）　任何单位和个人不得违背台湾同胞意愿索取捐赠。
普遍禁止
-/
def check_7cdcbcab7822_3 : Rule := ⟨.publicActors, "任何单位和个人", "违背台湾同胞意愿索取捐赠", true⟩
theorem rule_7cdcbcab7822_3 (xs : List Entry) :
    review check_7cdcbcab7822_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cdcbcab7822_3 x :=
  witness _ _
example : tests check_7cdcbcab7822_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第九条（节选）　县级以上地方人民政府应当根据教育督导工作的性质与需要，配备专职督学。
县级以上职责
-/
def check_96bc2f7f8a28_9 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据教育督导工作的性质与需要，配备专职督学", false⟩
theorem rule_96bc2f7f8a28_9 (xs : List Entry) :
    review check_96bc2f7f8a28_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96bc2f7f8a28_9 x :=
  witness _ _
example : tests check_96bc2f7f8a28_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三十九条（节选）　县级以上地方人民政府应当将博物馆、纪念馆免费开放相关经费纳入同级财政预算，切实予以保障。
县级以上职责
-/
def check_a0463a945a8f_39 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将博物馆、纪念馆免费开放相关经费纳入同级财政预算，切实予以保障", false⟩
theorem rule_a0463a945a8f_39 (xs : List Entry) :
    review check_a0463a945a8f_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0463a945a8f_39 x :=
  witness _ _
example : tests check_a0463a945a8f_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第二十四条（节选）　县级以上地方人民政府应当组织有关部门编制本行政区域民宿业发展规划，制定相应的政策措施，及时协调解决民宿发展中的问题。
县级以上职责
-/
def check_50df47bf24e8_24 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织有关部门编制本行政区域民宿业发展规划，制定相应的政策措施，及时协调解决民宿发展中的问题", false⟩
theorem rule_50df47bf24e8_24 (xs : List Entry) :
    review check_50df47bf24e8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50df47bf24e8_24 x :=
  witness _ _
example : tests check_50df47bf24e8_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十二条（节选）　任何单位或者个人不得为他人擅自设置、使用无线电台提供场所、设备等便利条件。
普遍禁止
-/
def check_e46d7b36361b_12 : Rule := ⟨.publicActors, "任何单位或者个人", "为他人擅自设置、使用无线电台提供场所、设备等便利条件", true⟩
theorem rule_e46d7b36361b_12 (xs : List Entry) :
    review check_e46d7b36361b_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e46d7b36361b_12 x :=
  witness _ _
example : tests check_e46d7b36361b_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第四十二条（节选）　任何组织或者个人不得以任何形式向未成年人提供网络游戏账号租售交易服务。
普遍禁止
-/
def check_db4030f7699c_42 : Rule := ⟨.publicActors, "任何组织或者个人", "以任何形式向未成年人提供网络游戏账号租售交易服务", true⟩
theorem rule_db4030f7699c_42 (xs : List Entry) :
    review check_db4030f7699c_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db4030f7699c_42 x :=
  witness _ _
example : tests check_db4030f7699c_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
