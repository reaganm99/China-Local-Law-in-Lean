import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十八条（节选）　青海湖景区的建设项目应当依法进行环境影响评价，并按照有关法律、法规办理审批手续。
并列行为核对
-/
def check_ca7e241896f9_18 : Rule := ⟨"青海湖景区的建设项目", "依法进行环境影响评价", .none, "按照有关法律、法规办理审批手续"⟩
theorem rule_ca7e241896f9_18 (e : Evidence) :
    review check_ca7e241896f9_18 e = .met ↔ fulfilled check_ca7e241896f9_18 e :=
  met_iff check_ca7e241896f9_18 e
example : tests check_ca7e241896f9_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十一条（节选）　立法所需经费，应当列入本级财政预算并予以保障。
并列行为核对
-/
def check_e847b4816944_11 : Rule := ⟨"立法所需经费，", "列入本级财政预算", .none, "予以保障"⟩
theorem rule_e847b4816944_11 (e : Evidence) :
    review check_e847b4816944_11 e = .met ↔ fulfilled check_e847b4816944_11 e :=
  met_iff check_e847b4816944_11 e
example : tests check_e847b4816944_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十五条（节选）　列入立法计划的立法项目，提案人应当做好法规草案起草工作，并在年内提请常务委员会会议审议，
并列行为核对
-/
def check_e847b4816944_15 : Rule := ⟨"列入立法计划的立法项目，提案人", "做好法规草案起草工作", .none, "在年内提请常务委员会会议审议"⟩
theorem rule_e847b4816944_15 (e : Evidence) :
    review check_e847b4816944_15 e = .met ↔ fulfilled check_e847b4816944_15 e :=
  met_iff check_e847b4816944_15 e
example : tests check_e847b4816944_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第七条（节选）　地方总工会、产业工会应当指导、帮助企业开展民主管理活动并依法进行监督。
并列依据核对
-/
def check_33061315807e_7 : Rule := ⟨"地方总工会、产业工会", "指导、帮助企业开展民主管理活动", .legalBasis "依法", "进行监督"⟩
theorem rule_33061315807e_7 (e : Evidence) :
    review check_33061315807e_7 e = .met ↔ fulfilled check_33061315807e_7 e :=
  met_iff check_33061315807e_7 e
example : tests check_33061315807e_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十三条（节选）　提高建筑物与公路路肩边缘之间原地面标高的，应当经交通运输主管部门批准，并负责修建排水设施，
并列行为核对
-/
def check_15f3f914075c_13 : Rule := ⟨"提高建筑物与公路路肩边缘之间原地面标高的，", "经交通运输主管部门批准", .none, "负责修建排水设施"⟩
theorem rule_15f3f914075c_13 (e : Evidence) :
    review check_15f3f914075c_13 e = .met ↔ fulfilled check_15f3f914075c_13 e :=
  met_iff check_15f3f914075c_13 e
example : tests check_15f3f914075c_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十条（节选）　开办农业机械维修点，应当具备相应的维修场所、设备、检测仪器和具有农业机械维修技术资格证书的技术人员，并向县级以上人民政府农业机械管理部门申领《农业机械维修技术合格证》，
并列行为核对
-/
def check_1da674b2f354_20 : Rule := ⟨"开办农业机械维修点，", "具备相应的维修场所、设备、检测仪器和具有农业机械维修技术资格证书的技术人员", .none, "向县级以上人民政府农业机械管理部门申领《农业机械维修技术合格证》"⟩
theorem rule_1da674b2f354_20 (e : Evidence) :
    review check_1da674b2f354_20 e = .met ↔ fulfilled check_1da674b2f354_20 e :=
  met_iff check_1da674b2f354_20 e
example : tests check_1da674b2f354_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第十六条（节选）　批发、零售出版物，应当从依法设立的出版发行单位进货，并将进货、发货清单等票据至少保存两年。
并列行为核对
-/
def check_4a241f85d914_16 : Rule := ⟨"批发、零售出版物，", "从依法设立的出版发行单位进货", .none, "将进货、发货清单等票据至少保存两年"⟩
theorem rule_4a241f85d914_16 (e : Evidence) :
    review check_4a241f85d914_16 e = .met ↔ fulfilled check_4a241f85d914_16 e :=
  met_iff check_4a241f85d914_16 e
example : tests check_4a241f85d914_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十六条（节选）　申请司法鉴定执业的人员，应当由司法鉴定机构通过所在地设区的市、自治州人民政府司法行政部门向省人民政府司法行政部门申请登记，并提交相关材料。
并列行为核对
-/
def check_10e746c3e530_16 : Rule := ⟨"申请司法鉴定执业的人员，", "由司法鉴定机构通过所在地设区的市、自治州人民政府司法行政部门向省人民政府司法行政部门申请登记", .none, "提交相关材料"⟩
theorem rule_10e746c3e530_16 (e : Evidence) :
    review check_10e746c3e530_16 e = .met ↔ fulfilled check_10e746c3e530_16 e :=
  met_iff check_10e746c3e530_16 e
example : tests check_10e746c3e530_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十三条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_b29b9a103b77_43 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_b29b9a103b77_43 (e : Evidence) :
    review check_b29b9a103b77_43 e = .met ↔ fulfilled check_b29b9a103b77_43 e :=
  met_iff check_b29b9a103b77_43 e
example : tests check_b29b9a103b77_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十五条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、相关专工委应当做好相关资料的整理工作，并移交人民代表大会常务委员会办公厅（室）存档。
并列行为核对
-/
def check_b29b9a103b77_45 : Rule := ⟨"规范性文件备案审查工作结束后，备案审查工作机构、相关专工委", "做好相关资料的整理工作", .none, "移交人民代表大会常务委员会办公厅（室）存档"⟩
theorem rule_b29b9a103b77_45 (e : Evidence) :
    review check_b29b9a103b77_45 e = .met ↔ fulfilled check_b29b9a103b77_45 e :=
  met_iff check_b29b9a103b77_45 e
example : tests check_b29b9a103b77_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第四十五条（节选）　省人民政府应当科学编制并组织落实碳达峰实施方案，
并列行为核对
-/
def check_725980c6b219_45 : Rule := ⟨"省人民政府", "科学编制", .none, "组织落实碳达峰实施方案"⟩
theorem rule_725980c6b219_45 (e : Evidence) :
    review check_725980c6b219_45 e = .met ↔ fulfilled check_725980c6b219_45 e :=
  met_iff check_725980c6b219_45 e
example : tests check_725980c6b219_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十二条（节选）　未达到国家大气环境质量标准城市的人民政府，应当依法及时编制大气环境质量限期达标规划，并采取措施，
并列行为核对
-/
def check_938f4dc14bcd_12 : Rule := ⟨"未达到国家大气环境质量标准城市的人民政府，", "依法及时编制大气环境质量限期达标规划", .none, "采取措施"⟩
theorem rule_938f4dc14bcd_12 (e : Evidence) :
    review check_938f4dc14bcd_12 e = .met ↔ fulfilled check_938f4dc14bcd_12 e :=
  met_iff check_938f4dc14bcd_12 e
example : tests check_938f4dc14bcd_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第二十八条（节选）　生产经营单位应当建立健全并落实安全风险分级管控制度，
并列行为核对
-/
def check_4a0c77326696_28 : Rule := ⟨"生产经营单位", "建立健全", .none, "落实安全风险分级管控制度"⟩
theorem rule_4a0c77326696_28 (e : Evidence) :
    review check_4a0c77326696_28 e = .met ↔ fulfilled check_4a0c77326696_28 e :=
  met_iff check_4a0c77326696_28 e
example : tests check_4a0c77326696_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三十九条（节选）　平台经济等新兴行业、领域的生产经营单位应当建立健全并实施全员安全生产责任制，
并列行为核对
-/
def check_4a0c77326696_39 : Rule := ⟨"平台经济等新兴行业、领域的生产经营单位", "建立健全", .none, "实施全员安全生产责任制"⟩
theorem rule_4a0c77326696_39 (e : Evidence) :
    review check_4a0c77326696_39 e = .met ↔ fulfilled check_4a0c77326696_39 e :=
  met_iff check_4a0c77326696_39 e
example : tests check_4a0c77326696_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第十八条（节选）　宗教院校招生应当由信教公民自愿报名，经当地宗教团体推荐，通过考试择优录取，并报省人民政府宗教事务部门备案。
并列行为核对
-/
def check_f3c20823b84a_18 : Rule := ⟨"宗教院校招生", "由信教公民自愿报名，经当地宗教团体推荐，通过考试择优录取", .none, "报省人民政府宗教事务部门备案"⟩
theorem rule_f3c20823b84a_18 (e : Evidence) :
    review check_f3c20823b84a_18 e = .met ↔ fulfilled check_f3c20823b84a_18 e :=
  met_iff check_f3c20823b84a_18 e
example : tests check_f3c20823b84a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十条（节选）　特殊情况下，需要兼任一个宗教活动场所主要教职的，应当经双方所在地宗教团体同意，并报省人民政府宗教事务部门备案。
并列行为核对
-/
def check_f3c20823b84a_40 : Rule := ⟨"特殊情况下，需要兼任一个宗教活动场所主要教职的，", "经双方所在地宗教团体同意", .none, "报省人民政府宗教事务部门备案"⟩
theorem rule_f3c20823b84a_40 (e : Evidence) :
    review check_f3c20823b84a_40 e = .met ↔ fulfilled check_f3c20823b84a_40 e :=
  met_iff check_f3c20823b84a_40 e
example : tests check_f3c20823b84a_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十三条（节选）　城市新区开发和旧城区改建，应当妥善保护具有历史意义、纪念意义、文化艺术和科学价值的建筑物和文物古迹，并划定保护范围。
并列行为核对
-/
def check_06da40a84176_23 : Rule := ⟨"城市新区开发和旧城区改建，", "妥善保护具有历史意义、纪念意义、文化艺术和科学价值的建筑物和文物古迹", .none, "划定保护范围"⟩
theorem rule_06da40a84176_23 (e : Evidence) :
    review check_06da40a84176_23 e = .met ↔ fulfilled check_06da40a84176_23 e :=
  met_iff check_06da40a84176_23 e
example : tests check_06da40a84176_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十七条（节选）　工会社会工作者薪酬应当根据当地经济社会发展总体情况合理确定，并建立薪酬标准动态增长机制。
并列行为核对
-/
def check_caa763980188_17 : Rule := ⟨"工会社会工作者薪酬", "根据当地经济社会发展总体情况合理确定", .none, "建立薪酬标准动态增长机制"⟩
theorem rule_caa763980188_17 (e : Evidence) :
    review check_caa763980188_17 e = .met ↔ fulfilled check_caa763980188_17 e :=
  met_iff check_caa763980188_17 e
example : tests check_caa763980188_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三十二条（节选）　使用国有资金的招标项目，招标人收取招标文件费、资料费等应当列收列支，并接受财政、审计部门的监督。
并列行为核对
-/
def check_d9776e78a871_32 : Rule := ⟨"使用国有资金的招标项目，招标人收取招标文件费、资料费等", "列收列支", .none, "接受财政、审计部门的监督"⟩
theorem rule_d9776e78a871_32 (e : Evidence) :
    review check_d9776e78a871_32 e = .met ↔ fulfilled check_d9776e78a871_32 e :=
  met_iff check_d9776e78a871_32 e
example : tests check_d9776e78a871_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十三条（节选）　博物馆、图书馆、核定为文物保护单位的宗教活动场所和其他文物收藏单位对收藏的文物，必须区分文物等级，设置藏品档案，建立严格的管理制度，并报主管的文物行政部门备案。
并列行为核对
-/
def check_b050fcd417b2_33 : Rule := ⟨"博物馆、图书馆、核定为文物保护单位的宗教活动场所和其他文物收藏单位对收藏的文物，", "区分文物等级，设置藏品档案，建立严格的管理制度", .none, "报主管的文物行政部门备案"⟩
theorem rule_b050fcd417b2_33 (e : Evidence) :
    review check_b050fcd417b2_33 e = .met ↔ fulfilled check_b050fcd417b2_33 e :=
  met_iff check_b050fcd417b2_33 e
example : tests check_b050fcd417b2_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第六条（节选）　县级以上人民政府有关部门委托村民委员会开展工作，应当提供所需的工作经费，并对委托事项依法承担相应的责任。
并列行为核对
-/
def check_655de84c6799_6 : Rule := ⟨"县级以上人民政府有关部门委托村民委员会开展工作，", "提供所需的工作经费", .none, "对委托事项依法承担相应的责任"⟩
theorem rule_655de84c6799_6 (e : Evidence) :
    review check_655de84c6799_6 e = .met ↔ fulfilled check_655de84c6799_6 e :=
  met_iff check_655de84c6799_6 e
example : tests check_655de84c6799_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第十二条（节选）　村民会议制定和修改村民自治章程、村规民约，应当广泛征求村民的意见建议，经村民会议讨论通过后公布实施，并报乡、民族乡、镇人民政府备案。
并列行为核对
-/
def check_655de84c6799_12 : Rule := ⟨"村民会议制定和修改村民自治章程、村规民约，", "广泛征求村民的意见建议，经村民会议讨论通过后公布实施", .none, "报乡、民族乡、镇人民政府备案"⟩
theorem rule_655de84c6799_12 (e : Evidence) :
    review check_655de84c6799_12 e = .met ↔ fulfilled check_655de84c6799_12 e :=
  met_iff check_655de84c6799_12 e
example : tests check_655de84c6799_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十一条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、旅游开发、水利水电开发等规划，在实施过程中可能造成水土流失的，规划编制单位应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
并列行为核对
-/
def check_c2d07e3a94ca_11 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、旅游开发、水利水电开发等规划，在实施过程中可能造成水土流失的，规划编制单位", "在规划中提出水土流失预防和治理的对策和措施", .none, "在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_c2d07e3a94ca_11 (e : Evidence) :
    review check_c2d07e3a94ca_11 e = .met ↔ fulfilled check_c2d07e3a94ca_11 e :=
  met_iff check_c2d07e3a94ca_11 e
example : tests check_c2d07e3a94ca_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第二十一条（节选）　技术工人应当按照国家有关规定接受岗位培训，并依法取得相应的执业资格证书。
并列依据核对
-/
def check_21a7bf31c675_21 : Rule := ⟨"技术工人", "按照国家有关规定接受岗位培训", .legalBasis "依法", "取得相应的执业资格证书"⟩
theorem rule_21a7bf31c675_21 (e : Evidence) :
    review check_21a7bf31c675_21 e = .met ↔ fulfilled check_21a7bf31c675_21 e :=
  met_iff check_21a7bf31c675_21 e
example : tests check_21a7bf31c675_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第九条（节选）　矿山开采应当具备安全生产条件，执行本行业矿山安全规程和技术规范，并取得安全生产监督管理部门核发的《安全认可证》。
并列行为核对
-/
def check_92ee84967417_9 : Rule := ⟨"矿山开采", "具备安全生产条件，执行本行业矿山安全规程和技术规范", .none, "取得安全生产监督管理部门核发的《安全认可证》"⟩
theorem rule_92ee84967417_9 (e : Evidence) :
    review check_92ee84967417_9 e = .met ↔ fulfilled check_92ee84967417_9 e :=
  met_iff check_92ee84967417_9 e
example : tests check_92ee84967417_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十八条（节选）　矿山闭坑时，矿山企业和其他采矿权人应当对闭坑后的不安全隐患采取预防措施，提出闭坑报告，履行审批手续，并报安全生产监督管理部门备案。
并列行为核对
-/
def check_92ee84967417_18 : Rule := ⟨"矿山闭坑时，矿山企业和其他采矿权人", "对闭坑后的不安全隐患采取预防措施，提出闭坑报告，履行审批手续", .none, "报安全生产监督管理部门备案"⟩
theorem rule_92ee84967417_18 (e : Evidence) :
    review check_92ee84967417_18 e = .met ↔ fulfilled check_92ee84967417_18 e :=
  met_iff check_92ee84967417_18 e
example : tests check_92ee84967417_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六条（节选）　县级以上人民政府及其有关部门，应当经常进行道路交通安全教育，开展道路交通安全宣传，提高公民的道路交通安全意识，并对在道路交通安全工作中做出突出贡献的单位和个人，
并列行为核对
-/
def check_066e86fbdc3a_6 : Rule := ⟨"县级以上人民政府及其有关部门，", "经常进行道路交通安全教育，开展道路交通安全宣传，提高公民的道路交通安全意识", .none, "对在道路交通安全工作中做出突出贡献的单位和个人"⟩
theorem rule_066e86fbdc3a_6 (e : Evidence) :
    review check_066e86fbdc3a_6 e = .met ↔ fulfilled check_066e86fbdc3a_6 e :=
  met_iff check_066e86fbdc3a_6 e
example : tests check_066e86fbdc3a_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第四十一条（节选）　承担旅游运输的车辆、船舶，应当配备具有相应资质的驾驶员、船员和具有行驶记录功能的卫星定位装置、座位安全带、消防、救生等安全设施设备，并保持安全设施设备正常使用。
并列行为核对
-/
def check_6b7d01b36648_41 : Rule := ⟨"承担旅游运输的车辆、船舶，", "配备具有相应资质的驾驶员、船员和具有行驶记录功能的卫星定位装置、座位安全带、消防、救生等安全设施设备", .none, "保持安全设施设备正常使用"⟩
theorem rule_6b7d01b36648_41 (e : Evidence) :
    review check_6b7d01b36648_41 e = .met ↔ fulfilled check_6b7d01b36648_41 e :=
  met_iff check_6b7d01b36648_41 e
example : tests check_6b7d01b36648_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十五条（节选）　选举结束后，村民选举委员会应当封存选票，建立包括本村选举办法、封存的选票、选民名单和选举结果报告单等选举资料在内的选举档案，交村民委员会保存，并将选举结果报乡（镇）人民政府和县级人民政府民政部门备案。
并列行为核对
-/
def check_a93a589f7836_35 : Rule := ⟨"选举结束后，村民选举委员会", "封存选票，建立包括本村选举办法、封存的选票、选民名单和选举结果报告单等选举资料在内的选举档案，交村民委员会保存", .none, "将选举结果报乡（镇）人民政府和县级人民政府民政部门备案"⟩
theorem rule_a93a589f7836_35 (e : Evidence) :
    review check_a93a589f7836_35 e = .met ↔ fulfilled check_a93a589f7836_35 e :=
  met_iff check_a93a589f7836_35 e
example : tests check_a93a589f7836_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第八条（节选）　开发区、工业园区、国家公园、地质公园、森林公园、风景名胜区等各类功能区管理机构和宗教活动场所管理组织应当履行档案管理职责，并按照规定向有关档案馆移交档案。
并列行为核对
-/
def check_fe9300b3a859_8 : Rule := ⟨"开发区、工业园区、国家公园、地质公园、森林公园、风景名胜区等各类功能区管理机构和宗教活动场所管理组织", "履行档案管理职责", .none, "按照规定向有关档案馆移交档案"⟩
theorem rule_fe9300b3a859_8 (e : Evidence) :
    review check_fe9300b3a859_8 e = .met ↔ fulfilled check_fe9300b3a859_8 e :=
  met_iff check_fe9300b3a859_8 e
example : tests check_fe9300b3a859_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十二条（节选）　广播、电视、报纸、网络等媒体及通信运营单位应当建立气象灾害信息发布绿色通道，及时、准确、无偿向社会实时传播当地气象台站发布的气象灾害预警信息，并标明发布时间和气象台站的名称；
并列行为核对
-/
def check_6da46b3c6fbf_32 : Rule := ⟨"广播、电视、报纸、网络等媒体及通信运营单位", "建立气象灾害信息发布绿色通道，及时、准确、无偿向社会实时传播当地气象台站发布的气象灾害预警信息", .none, "标明发布时间和气象台站的名称"⟩
theorem rule_6da46b3c6fbf_32 (e : Evidence) :
    review check_6da46b3c6fbf_32 e = .met ↔ fulfilled check_6da46b3c6fbf_32 e :=
  met_iff check_6da46b3c6fbf_32 e
example : tests check_6da46b3c6fbf_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第九条（节选）　湟水流域市（州）、县（区）人民政府生态环境主管部门应当依据湟水流域水生态环境保护规划，会同同级水行政等部门编制本行政区域内的水生态环境保护规划，报本级人民政府批准，并报上一级人民政府生态环境主管部门备案。
并列行为核对
-/
def check_886bc59cec07_9 : Rule := ⟨"湟水流域市（州）、县（区）人民政府生态环境主管部门", "依据湟水流域水生态环境保护规划，会同同级水行政等部门编制本行政区域内的水生态环境保护规划，报本级人民政府批准", .none, "报上一级人民政府生态环境主管部门备案"⟩
theorem rule_886bc59cec07_9 (e : Evidence) :
    review check_886bc59cec07_9 e = .met ↔ fulfilled check_886bc59cec07_9 e :=
  met_iff check_886bc59cec07_9 e
example : tests check_886bc59cec07_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第十六条（节选）　房屋销售单位销售商品房，应当向买受人明示电梯品牌、数量、额定速度、额定载重量等配置信息，并在商品房买卖合同、住宅使用说明书中载明。
并列行为核对
-/
def check_f59bb485620d_16 : Rule := ⟨"房屋销售单位销售商品房，", "向买受人明示电梯品牌、数量、额定速度、额定载重量等配置信息", .none, "在商品房买卖合同、住宅使用说明书中载明"⟩
theorem rule_f59bb485620d_16 (e : Evidence) :
    review check_f59bb485620d_16 e = .met ↔ fulfilled check_f59bb485620d_16 e :=
  met_iff check_f59bb485620d_16 e
example : tests check_f59bb485620d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第三十条（节选）　电梯维护保养单位跨市（州）从事电梯维护保养业务的，应当在业务所在地设置固定的办公场所，配备与电梯维护保养业务相适应的专业人员和仪器设备，并书面告知所在地市（州）人民政府市场监督管理部门。
并列方式核对
-/
def check_f59bb485620d_30 : Rule := ⟨"电梯维护保养单位跨市（州）从事电梯维护保养业务的，", "在业务所在地设置固定的办公场所，配备与电梯维护保养业务相适应的专业人员和仪器设备", .form "书面", "告知所在地市（州）人民政府市场监督管理部门"⟩
theorem rule_f59bb485620d_30 (e : Evidence) :
    review check_f59bb485620d_30 e = .met ↔ fulfilled check_f59bb485620d_30 e :=
  met_iff check_f59bb485620d_30 e
example : tests check_f59bb485620d_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第十三条（节选）　勘查、开采盐湖资源，应当依法取得相关许可证书，并按照许可证书载明的内容从事相关活动，
并列行为核对
-/
def check_39a728ffefc6_13 : Rule := ⟨"勘查、开采盐湖资源，", "依法取得相关许可证书", .none, "按照许可证书载明的内容从事相关活动"⟩
theorem rule_39a728ffefc6_13 (e : Evidence) :
    review check_39a728ffefc6_13 e = .met ↔ fulfilled check_39a728ffefc6_13 e :=
  met_iff check_39a728ffefc6_13 e
example : tests check_39a728ffefc6_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十二条（节选）　绿化工程应当按绿化规划设计方案，按设计方案组织施工，并严格遵守技术规程。
并列行为核对
-/
def check_485e4db4bdc5_12 : Rule := ⟨"绿化工程", "按绿化规划设计方案，按设计方案组织施工", .none, "严格遵守技术规程"⟩
theorem rule_485e4db4bdc5_12 (e : Evidence) :
    review check_485e4db4bdc5_12 e = .met ↔ fulfilled check_485e4db4bdc5_12 e :=
  met_iff check_485e4db4bdc5_12 e
example : tests check_485e4db4bdc5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三十四条（节选）　县级以上人民政府根据本行政区域绿化规划和年度绿化计划，每年应当安排一定数额的资金用于绿化事业，并保证逐年有所增加。
并列行为核对
-/
def check_485e4db4bdc5_34 : Rule := ⟨"县级以上人民政府根据本行政区域绿化规划和年度绿化计划，每年", "安排一定数额的资金用于绿化事业", .none, "保证逐年有所增加"⟩
theorem rule_485e4db4bdc5_34 (e : Evidence) :
    review check_485e4db4bdc5_34 e = .met ↔ fulfilled check_485e4db4bdc5_34 e :=
  met_iff check_485e4db4bdc5_34 e
example : tests check_485e4db4bdc5_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第二十八条（节选）　被加盟人与加盟人应当签订书面协议约定双方权利义务，明确用户合法权益发生损害后的赔偿责任，并向邮政管理部门备案。
并列行为核对
-/
def check_66dc5d6ff3a0_28 : Rule := ⟨"被加盟人与加盟人", "签订书面协议约定双方权利义务，明确用户合法权益发生损害后的赔偿责任", .none, "向邮政管理部门备案"⟩
theorem rule_66dc5d6ff3a0_28 (e : Evidence) :
    review check_66dc5d6ff3a0_28 e = .met ↔ fulfilled check_66dc5d6ff3a0_28 e :=
  met_iff check_66dc5d6ff3a0_28 e
example : tests check_66dc5d6ff3a0_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十条（节选）　收到书面报告的部门应当进行登记并出具接收凭证。
并列行为核对
-/
def check_53400582515a_20 : Rule := ⟨"收到书面报告的部门", "进行登记", .none, "出具接收凭证"⟩
theorem rule_53400582515a_20 (e : Evidence) :
    review check_53400582515a_20 e = .met ↔ fulfilled check_53400582515a_20 e :=
  met_iff check_53400582515a_20 e
example : tests check_53400582515a_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十六条（节选）　新建、扩建、改建建设工程，应当达到国家和本省规定的抗震设防要求，并纳入基本建设管理程序。
并列行为核对
-/
def check_53400582515a_26 : Rule := ⟨"新建、扩建、改建建设工程，", "达到国家和本省规定的抗震设防要求", .none, "纳入基本建设管理程序"⟩
theorem rule_53400582515a_26 (e : Evidence) :
    review check_53400582515a_26 e = .met ↔ fulfilled check_53400582515a_26 e :=
  met_iff check_53400582515a_26 e
example : tests check_53400582515a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十九条（节选）　市（州）和地震重点监视防御区所在地的县级地震工作主管部门，应当委托有资质的单位开展地震断层活动性探测工作，并将探测结果书面报同级自然资源和当地乡镇人民政府，
并列行为核对
-/
def check_53400582515a_29 : Rule := ⟨"市（州）和地震重点监视防御区所在地的县级地震工作主管部门，", "委托有资质的单位开展地震断层活动性探测工作", .none, "将探测结果书面报同级自然资源和当地乡镇人民政府"⟩
theorem rule_53400582515a_29 (e : Evidence) :
    review check_53400582515a_29 e = .met ↔ fulfilled check_53400582515a_29 e :=
  met_iff check_53400582515a_29 e
example : tests check_53400582515a_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十二条（节选）　县级以上人民政府文化和旅游主管部门、其他有关部门进行非物质文化遗产调查，应当运用图片、文字、录音、录像、数字化多媒体等方式，对非物质文化遗产进行真实、全面和系统的认定、记录、建档，建立非物质文化遗产数据库，并妥善保存相关实物和资料。
并列行为核对
-/
def check_5c83bb455641_12 : Rule := ⟨"县级以上人民政府文化和旅游主管部门、其他有关部门进行非物质文化遗产调查，", "运用图片、文字、录音、录像、数字化多媒体等方式，对非物质文化遗产进行真实、全面和系统的认定、记录、建档，建立非物质文化遗产数据库", .none, "妥善保存相关实物和资料"⟩
theorem rule_5c83bb455641_12 (e : Evidence) :
    review check_5c83bb455641_12 e = .met ↔ fulfilled check_5c83bb455641_12 e :=
  met_iff check_5c83bb455641_12 e
example : tests check_5c83bb455641_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十三条（节选）　高速公路经营者根据养护要求，需要建立养护专用料场的，应当向料场所在地县级以上人民政府提出申请，依法办理有关手续，并做好生态环境修复工作。
并列行为核对
-/
def check_32250ed8d37c_23 : Rule := ⟨"高速公路经营者根据养护要求，需要建立养护专用料场的，", "向料场所在地县级以上人民政府提出申请，依法办理有关手续", .none, "做好生态环境修复工作"⟩
theorem rule_32250ed8d37c_23 (e : Evidence) :
    review check_32250ed8d37c_23 e = .met ↔ fulfilled check_32250ed8d37c_23 e :=
  met_iff check_32250ed8d37c_23 e
example : tests check_32250ed8d37c_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
