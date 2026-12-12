import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第九条（节选）　编制停车场专项规划，应当统筹地上地下空间，综合城市功能分区的区位特征、用地属性和公共交通发展等状况，科学测算车辆停放及新能源充电设施等需求，并充分听取公众意见，
并列行为核对
-/
def check_e272a4ac54cd_9 : Rule := ⟨"编制停车场专项规划，", "统筹地上地下空间，综合城市功能分区的区位特征、用地属性和公共交通发展等状况，科学测算车辆停放及新能源充电设施等需求", .none, "充分听取公众意见"⟩
theorem rule_e272a4ac54cd_9 (e : Evidence) :
    review check_e272a4ac54cd_9 e = .met ↔ fulfilled check_e272a4ac54cd_9 e :=
  met_iff check_e272a4ac54cd_9 e
example : tests check_e272a4ac54cd_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第十七条（节选）　利用道路、广场、绿地等场地的地下空间资源建设公共停车场的，建设单位应当进行安全论证后，提出建设方案，并依法办理规划、土地、人防和消防等手续。
并列依据核对
-/
def check_e272a4ac54cd_17 : Rule := ⟨"利用道路、广场、绿地等场地的地下空间资源建设公共停车场的，建设单位", "进行安全论证后，提出建设方案", .legalBasis "依法", "办理规划、土地、人防和消防等手续"⟩
theorem rule_e272a4ac54cd_17 (e : Evidence) :
    review check_e272a4ac54cd_17 e = .met ↔ fulfilled check_e272a4ac54cd_17 e :=
  met_iff check_e272a4ac54cd_17 e
example : tests check_e272a4ac54cd_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第六条（节选）　市、县（市、区）人民政府文化行政主管部门、体育行政主管部门应当建立投诉、举报受理机制，接到投诉、举报后及时作出处理，并予以答复。
并列行为核对
-/
def check_95eacf9f6f5d_6 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门、体育行政主管部门", "建立投诉、举报受理机制，接到投诉、举报后及时作出处理", .none, "予以答复"⟩
theorem rule_95eacf9f6f5d_6 (e : Evidence) :
    review check_95eacf9f6f5d_6 e = .met ↔ fulfilled check_95eacf9f6f5d_6 e :=
  met_iff check_95eacf9f6f5d_6 e
example : tests check_95eacf9f6f5d_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十九条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对所排放的水污染物自行监测，保存原始监测记录，并对监测数据的真实性和准确性负责。
并列行为核对
-/
def check_657404751534_19 : Rule := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，对所排放的水污染物自行监测，保存原始监测记录", .none, "对监测数据的真实性和准确性负责"⟩
theorem rule_657404751534_19 (e : Evidence) :
    review check_657404751534_19 e = .met ↔ fulfilled check_657404751534_19 e :=
  met_iff check_657404751534_19 e
example : tests check_657404751534_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第十一条（节选）　城市二次供水设施的设计、施工、监理，应当委托具备相应资质的单位承担，并严格执行国家和地方有关法律法规、技术标准和规范。
并列行为核对
-/
def check_e378c312b932_11 : Rule := ⟨"城市二次供水设施的设计、施工、监理，", "委托具备相应资质的单位承担", .none, "严格执行国家和地方有关法律法规、技术标准和规范"⟩
theorem rule_e378c312b932_11 (e : Evidence) :
    review check_e378c312b932_11 e = .met ↔ fulfilled check_e378c312b932_11 e :=
  met_iff check_e378c312b932_11 e
example : tests check_e378c312b932_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十五条（节选）　县（市、区）人民政府应当组织乡（镇）人民政府、街道办事处，以村（居）民委员会为单位分区域、分时段、有序进行秸秆烧除，并做好布控巡查，
并列行为核对
-/
def check_cc5b01ca839c_15 : Rule := ⟨"县（市、区）人民政府", "组织乡（镇）人民政府、街道办事处，以村（居）民委员会为单位分区域、分时段、有序进行秸秆烧除", .none, "做好布控巡查"⟩
theorem rule_cc5b01ca839c_15 (e : Evidence) :
    review check_cc5b01ca839c_15 e = .met ↔ fulfilled check_cc5b01ca839c_15 e :=
  met_iff check_cc5b01ca839c_15 e
example : tests check_cc5b01ca839c_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
