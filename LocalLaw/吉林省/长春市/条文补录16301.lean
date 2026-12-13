import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十五条（节选）　对违反本条例、侵犯老年人合法权益的公民，应当给予下列处理：（一）情节轻微的，由当地村（居）民委员会或者行为人所在单位给予批评教育；经教育仍不悔改的，职工由所在单位给予行政处分；情节严重的，由司法机关依法追究，给予法律制裁；（二）赡养人有能力而拒不赡养老年人，经教育不改的，由职工所在单位和非职工所在村（居）民委员会责成其与被赡养的老年人签订赡养协议并监督执行。
按引导语核对前两项的归属
-/
def check_80470668d3a0_25 : Rule :=
  ⟨"对违反本条例、侵犯老年人合法权益的公民，应当给予下列处理", .member, "情节轻微的，由当地村（居）民委员会或者行为人所在单位给予批评教育；经教育仍不悔改的，职工由所在单位给予行政处分；情节严重的，由司法机关依法追究，给予法律制裁", "赡养人有能力而拒不赡养老年人，经教育不改的，由职工所在单位和非职工所在村（居）民委员会责成其与被赡养的老年人签订赡养协议并监督执行"⟩
theorem rule_80470668d3a0_25 (e : Evidence) (i : Position) :
    review check_80470668d3a0_25 e i = .listed ↔
    e.applies check_80470668d3a0_25 i (words check_80470668d3a0_25 i) = .yes ∧
    e.fact check_80470668d3a0_25 i (words check_80470668d3a0_25 i) = .yes :=
  positive_iff check_80470668d3a0_25 e i
example : tests check_80470668d3a0_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十五条（节选）　违反本条例规定，有下列行为之一的，由体育行政部门会同相关部门责令限期改正；逾期未改正造成严重后果的，对负有责任的主管人员和其他直接责任人员，由有关部门依法给予行政处分：（一）未执行公布的开放时间、服务项目和收费标准的；（二）无依法制定的管理和安全制度的；
按引导语核对前两项的归属
-/
def check_a12901c45cbf_35 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由体育行政部门会同相关部门责令限期改正；逾期未改正造成严重后果的，对负有责任的主管人员和其他直接责任人员，由有关部门依法给予行政处分", .member, "未执行公布的开放时间、服务项目和收费标准的", "无依法制定的管理和安全制度的"⟩
theorem rule_a12901c45cbf_35 (e : Evidence) (i : Position) :
    review check_a12901c45cbf_35 e i = .listed ↔
    e.applies check_a12901c45cbf_35 i (words check_a12901c45cbf_35 i) = .yes ∧
    e.fact check_a12901c45cbf_35 i (words check_a12901c45cbf_35 i) = .yes :=
  positive_iff check_a12901c45cbf_35 e i
example : tests check_a12901c45cbf_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十条（节选）　市、县、乡三级农业技术推广机构的职责是：（一）参与制订农业技术推广规划、计划并组织实施；（二）组织农业技术的专业培训和技术交流；
按引导语核对前两项义务
-/
def check_f2cfa542b52f_10 : Rule :=
  ⟨"市、县、乡三级农业技术推广机构的职责是", .must, "参与制订农业技术推广规划、计划并组织实施", "组织农业技术的专业培训和技术交流"⟩
theorem rule_f2cfa542b52f_10 (e : Evidence) (i : Position) :
    review check_f2cfa542b52f_10 e i = .fulfilled ↔
    e.applies check_f2cfa542b52f_10 i (words check_f2cfa542b52f_10 i) = .yes ∧
    e.fact check_f2cfa542b52f_10 i (words check_f2cfa542b52f_10 i) = .yes :=
  positive_iff check_f2cfa542b52f_10 e i
example : tests check_f2cfa542b52f_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第三十三条（节选）　本条例中下列用语的含义：（一）农村供水，是指在城市供水管网覆盖范围以外，利用农村供水工程向农村居民和单位等用水户供应生活用水和生产用水（不包括灌溉用水）的活动。（二）供水单位，是指负责供水工程日常运行、管理的单位，可以是乡（镇）人民政府、街道办事处、村民委员会，也可以是企事业单位、集体合作组织、用水户协会或者个人。
按引导语核对前两项的归属
-/
def check_6c3174938729_33 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "农村供水，是指在城市供水管网覆盖范围以外，利用农村供水工程向农村居民和单位等用水户供应生活用水和生产用水（不包括灌溉用水）的活动", "供水单位，是指负责供水工程日常运行、管理的单位，可以是乡（镇）人民政府、街道办事处、村民委员会，也可以是企事业单位、集体合作组织、用水户协会或者个人"⟩
theorem rule_6c3174938729_33 (e : Evidence) (i : Position) :
    review check_6c3174938729_33 e i = .listed ↔
    e.applies check_6c3174938729_33 i (words check_6c3174938729_33 i) = .yes ∧
    e.fact check_6c3174938729_33 i (words check_6c3174938729_33 i) = .yes :=
  positive_iff check_6c3174938729_33 e i
example : tests check_6c3174938729_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十七条（节选）　在历史文化名城、历史文化名镇、历史文化名村的保护范围内，禁止从事下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_f7ea3c4dc2b8_27 : Rule :=
  ⟨"在历史文化名城、历史文化名镇、历史文化名村的保护范围内，禁止从事下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_f7ea3c4dc2b8_27 (e : Evidence) (i : Position) :
    review check_f7ea3c4dc2b8_27 e i = .prohibited ↔
    e.applies check_f7ea3c4dc2b8_27 i (words check_f7ea3c4dc2b8_27 i) = .yes ∧
    e.fact check_f7ea3c4dc2b8_27 i (words check_f7ea3c4dc2b8_27 i) = .yes :=
  positive_iff check_f7ea3c4dc2b8_27 e i
example : tests check_f7ea3c4dc2b8_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第五十二条（节选）　供热经营企业有下列情形之一的，由城市供热主管部门责令限期改正；逾期未改正的，可以相应调减其供热区域直至依法吊销供热经营许可证：（一）擅自转让、出租供热经营项目的；（二）擅自将运行的主要供热设施变卖的；
按引导语核对前两项的归属
-/
def check_50454684dd2d_52 : Rule :=
  ⟨"供热经营企业有下列情形之一的，由城市供热主管部门责令限期改正；逾期未改正的，可以相应调减其供热区域直至依法吊销供热经营许可证", .member, "擅自转让、出租供热经营项目的", "擅自将运行的主要供热设施变卖的"⟩
theorem rule_50454684dd2d_52 (e : Evidence) (i : Position) :
    review check_50454684dd2d_52 e i = .listed ↔
    e.applies check_50454684dd2d_52 i (words check_50454684dd2d_52 i) = .yes ∧
    e.fact check_50454684dd2d_52 i (words check_50454684dd2d_52 i) = .yes :=
  positive_iff check_50454684dd2d_52 e i
example : tests check_50454684dd2d_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三十二条（节选）　城市公共汽电车驾驶员（以下简称驾驶员）应当取得相应准驾车型机动车驾驶证，并符合下列条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病；
按引导语核对前两项的归属
-/
def check_73c706626289_32 : Rule :=
  ⟨"城市公共汽电车驾驶员（以下简称驾驶员）应当取得相应准驾车型机动车驾驶证，并符合下列条件", .member, "具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病"⟩
theorem rule_73c706626289_32 (e : Evidence) (i : Position) :
    review check_73c706626289_32 e i = .listed ↔
    e.applies check_73c706626289_32 i (words check_73c706626289_32 i) = .yes ∧
    e.fact check_73c706626289_32 i (words check_73c706626289_32 i) = .yes :=
  positive_iff check_73c706626289_32 e i
example : tests check_73c706626289_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第十九条（节选）　从事客运服务的出租汽车驾驶员应当遵守下列规定：（一）携带营运证件，做到人、车、证相符；（二）严格遵守交通规则和职业道德；
按引导语核对前两项义务
-/
def check_8fad988accee_19 : Rule :=
  ⟨"从事客运服务的出租汽车驾驶员应当遵守下列规定", .must, "携带营运证件，做到人、车、证相符", "严格遵守交通规则和职业道德"⟩
theorem rule_8fad988accee_19 (e : Evidence) (i : Position) :
    review check_8fad988accee_19 e i = .fulfilled ↔
    e.applies check_8fad988accee_19 i (words check_8fad988accee_19 i) = .yes ∧
    e.fact check_8fad988accee_19 i (words check_8fad988accee_19 i) = .yes :=
  positive_iff check_8fad988accee_19 e i
example : tests check_8fad988accee_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十九条（节选）　城市绿化养护管理，应当达到下列要求：（一）绿地内单处裸露地面不超过一平方米；（二）树池内应采用地被植物、有机材料、碎石等覆盖，无泥土裸露；
按引导语核对前两项义务
-/
def check_0b4d06f02c98_29 : Rule :=
  ⟨"城市绿化养护管理，应当达到下列要求", .must, "绿地内单处裸露地面不超过一平方米", "树池内应采用地被植物、有机材料、碎石等覆盖，无泥土裸露"⟩
theorem rule_0b4d06f02c98_29 (e : Evidence) (i : Position) :
    review check_0b4d06f02c98_29 e i = .fulfilled ↔
    e.applies check_0b4d06f02c98_29 i (words check_0b4d06f02c98_29 i) = .yes ∧
    e.fact check_0b4d06f02c98_29 i (words check_0b4d06f02c98_29 i) = .yes :=
  positive_iff check_0b4d06f02c98_29 e i
example : tests check_0b4d06f02c98_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第三十九条（节选）　生产经营单位是安全生产风险管控与隐患治理的责任主体，应当建立事故隐患排查治理制度，主要包含以下内容：（一）建立辨识部位、存在风险、风险分级、事故类型、主要管控措施、责任部门和责任人等内容的风险管控信息台账；（二）根据生产组织、工艺等行业特点，逐级编制并发布风险分布图；
按引导语核对前两项的归属
-/
def check_df78ac8642fc_39 : Rule :=
  ⟨"生产经营单位是安全生产风险管控与隐患治理的责任主体，应当建立事故隐患排查治理制度，主要包含以下内容", .member, "建立辨识部位、存在风险、风险分级、事故类型、主要管控措施、责任部门和责任人等内容的风险管控信息台账", "根据生产组织、工艺等行业特点，逐级编制并发布风险分布图"⟩
theorem rule_df78ac8642fc_39 (e : Evidence) (i : Position) :
    review check_df78ac8642fc_39 e i = .listed ↔
    e.applies check_df78ac8642fc_39 i (words check_df78ac8642fc_39 i) = .yes ∧
    e.fact check_df78ac8642fc_39 i (words check_df78ac8642fc_39 i) = .yes :=
  positive_iff check_df78ac8642fc_39 e i
example : tests check_df78ac8642fc_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十三条（节选）　对城市排水设施，禁止下列行为：（一）擅自拆除、改动城市排水设施；（二）损毁、盗窃城市排水设施及其配件；
按引导语核对前两项禁止事项
-/
def check_232aed0c9b24_63 : Rule :=
  ⟨"对城市排水设施，禁止下列行为", .ban, "擅自拆除、改动城市排水设施", "损毁、盗窃城市排水设施及其配件"⟩
theorem rule_232aed0c9b24_63 (e : Evidence) (i : Position) :
    review check_232aed0c9b24_63 e i = .prohibited ↔
    e.applies check_232aed0c9b24_63 i (words check_232aed0c9b24_63 i) = .yes ∧
    e.fact check_232aed0c9b24_63 i (words check_232aed0c9b24_63 i) = .yes :=
  positive_iff check_232aed0c9b24_63 e i
example : tests check_232aed0c9b24_63 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第二十九条（节选）　申请房屋所有权转移登记的，除提交申请书、申请人身份证明、房屋所有权证书外，还应当按照下列规定提交证明房屋所有权发生转移的材料：（一）因买卖、互换、分割、合并、抵债、以房屋出资入股等原因致使房屋所有权发生转移的，提交相关的合同。因拍卖致使房屋所有权发生转移的，还应当提交拍卖成交确认书；（二）因继承和遗赠等原因致使房屋所有权发生转移的，提交公证机构出具的公证书；
按引导语核对前两项的归属
-/
def check_d00e61dcbfa1_29 : Rule :=
  ⟨"申请房屋所有权转移登记的，除提交申请书、申请人身份证明、房屋所有权证书外，还应当按照下列规定提交证明房屋所有权发生转移的材料", .member, "因买卖、互换、分割、合并、抵债、以房屋出资入股等原因致使房屋所有权发生转移的，提交相关的合同。因拍卖致使房屋所有权发生转移的，还应当提交拍卖成交确认书", "因继承和遗赠等原因致使房屋所有权发生转移的，提交公证机构出具的公证书"⟩
theorem rule_d00e61dcbfa1_29 (e : Evidence) (i : Position) :
    review check_d00e61dcbfa1_29 e i = .listed ↔
    e.applies check_d00e61dcbfa1_29 i (words check_d00e61dcbfa1_29 i) = .yes ∧
    e.fact check_d00e61dcbfa1_29 i (words check_d00e61dcbfa1_29 i) = .yes :=
  positive_iff check_d00e61dcbfa1_29 e i
example : tests check_d00e61dcbfa1_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第二十七条（节选）　公民、法人和其他组织不得买卖下列文物：（一）国有文物，但是国家允许的除外；（二）非国有馆藏珍贵文物；
按引导语核对前两项禁止事项
-/
def check_5308d29a92f2_27 : Rule :=
  ⟨"公民、法人和其他组织不得买卖下列文物", .ban, "国有文物，但是国家允许的除外", "非国有馆藏珍贵文物"⟩
theorem rule_5308d29a92f2_27 (e : Evidence) (i : Position) :
    review check_5308d29a92f2_27 e i = .prohibited ↔
    e.applies check_5308d29a92f2_27 i (words check_5308d29a92f2_27 i) = .yes ∧
    e.fact check_5308d29a92f2_27 i (words check_5308d29a92f2_27 i) = .yes :=
  positive_iff check_5308d29a92f2_27 e i
example : tests check_5308d29a92f2_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十六条（节选）　档案库房必须具备下列设施：（一）金属柜架；（二）除尘设备；
按引导语核对前两项义务
-/
def check_9ee2f44c6a15_16 : Rule :=
  ⟨"档案库房必须具备下列设施", .must, "金属柜架", "除尘设备"⟩
theorem rule_9ee2f44c6a15_16 (e : Evidence) (i : Position) :
    review check_9ee2f44c6a15_16 e i = .fulfilled ↔
    e.applies check_9ee2f44c6a15_16 i (words check_9ee2f44c6a15_16 i) = .yes ∧
    e.fact check_9ee2f44c6a15_16 i (words check_9ee2f44c6a15_16 i) = .yes :=
  positive_iff check_9ee2f44c6a15_16 e i
example : tests check_9ee2f44c6a15_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十四条（节选）　水土保持方案实施过程中，水土保持措施发生下列重大变更之一的，生产建设单位应当将水土保持方案报原审批机关批准：（一）植物措施总面积变化超过40%的；（二）工程措施工程量变化超过30%的；
按引导语核对前两项的归属
-/
def check_1bdda1a1df97_14 : Rule :=
  ⟨"水土保持方案实施过程中，水土保持措施发生下列重大变更之一的，生产建设单位应当将水土保持方案报原审批机关批准", .member, "植物措施总面积变化超过40%的", "工程措施工程量变化超过30%的"⟩
theorem rule_1bdda1a1df97_14 (e : Evidence) (i : Position) :
    review check_1bdda1a1df97_14 e i = .listed ↔
    e.applies check_1bdda1a1df97_14 i (words check_1bdda1a1df97_14 i) = .yes ∧
    e.fact check_1bdda1a1df97_14 i (words check_1bdda1a1df97_14 i) = .yes :=
  positive_iff check_1bdda1a1df97_14 e i
example : tests check_1bdda1a1df97_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十三条（节选）　永久基本农田内的耕地划分为两级：（一）生产条件好，熟土层深厚、土壤质地良好、地力上等，产量高和作为蔬菜生产基地保护设施、基础设施好，无污染，长期不得占用的耕地，划为一级永久基本农田；（二）生产条件较好，熟土层较厚、地力中等，产量较高和作为蔬菜生产基地保护设施、基础设施较好，规划期内不得占用的耕地，划为二级永久基本农田。
按引导语核对前两项的归属
-/
def check_ed6aa9107147_13 : Rule :=
  ⟨"永久基本农田内的耕地划分为两级", .member, "生产条件好，熟土层深厚、土壤质地良好、地力上等，产量高和作为蔬菜生产基地保护设施、基础设施好，无污染，长期不得占用的耕地，划为一级永久基本农田", "生产条件较好，熟土层较厚、地力中等，产量较高和作为蔬菜生产基地保护设施、基础设施较好，规划期内不得占用的耕地，划为二级永久基本农田"⟩
theorem rule_ed6aa9107147_13 (e : Evidence) (i : Position) :
    review check_ed6aa9107147_13 e i = .listed ↔
    e.applies check_ed6aa9107147_13 i (words check_ed6aa9107147_13 i) = .yes ∧
    e.fact check_ed6aa9107147_13 i (words check_ed6aa9107147_13 i) = .yes :=
  positive_iff check_ed6aa9107147_13 e i
example : tests check_ed6aa9107147_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二十条（节选）　燃气经营企业应当建立健全用户服务制度，规范服务行为，并遵守下列规定：（一）向燃气用户持续、稳定、安全供应符合国家质量标准的燃气；（二）向燃气用户发放安全用气手册，提供安全、节约用气指导和咨询；
按引导语核对前两项义务
-/
def check_efdbfeede6b7_20 : Rule :=
  ⟨"燃气经营企业应当建立健全用户服务制度，规范服务行为，并遵守下列规定", .must, "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气", "向燃气用户发放安全用气手册，提供安全、节约用气指导和咨询"⟩
theorem rule_efdbfeede6b7_20 (e : Evidence) (i : Position) :
    review check_efdbfeede6b7_20 e i = .fulfilled ↔
    e.applies check_efdbfeede6b7_20 i (words check_efdbfeede6b7_20 i) = .yes ∧
    e.fact check_efdbfeede6b7_20 i (words check_efdbfeede6b7_20 i) = .yes :=
  positive_iff check_efdbfeede6b7_20 e i
example : tests check_efdbfeede6b7_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十二条（节选）　有关部门在各自的职责范围内，负责下列燃气安全监管工作：（一）应急管理部门负责燃气安全生产工作的综合监管，按照法定职责调查处理相应的燃气生产安全事故；（二）交通运输部门负责对燃气运输及运输车辆的监督检查，发现违法运输燃气的，依法予以查处；
按引导语核对前两项的归属
-/
def check_efdbfeede6b7_52 : Rule :=
  ⟨"有关部门在各自的职责范围内，负责下列燃气安全监管工作", .member, "应急管理部门负责燃气安全生产工作的综合监管，按照法定职责调查处理相应的燃气生产安全事故", "交通运输部门负责对燃气运输及运输车辆的监督检查，发现违法运输燃气的，依法予以查处"⟩
theorem rule_efdbfeede6b7_52 (e : Evidence) (i : Position) :
    review check_efdbfeede6b7_52 e i = .listed ↔
    e.applies check_efdbfeede6b7_52 i (words check_efdbfeede6b7_52 i) = .yes ∧
    e.fact check_efdbfeede6b7_52 i (words check_efdbfeede6b7_52 i) = .yes :=
  positive_iff check_efdbfeede6b7_52 e i
example : tests check_efdbfeede6b7_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第五十五条（节选）　本条例下列用语的含义：（一）餐厨垃圾，是指除居民日常生活以外的食品加工、饮食服务、单位供餐等活动中产生并废弃的食品、食品残余、食品原材料和食用油脂等。（二）厨余垃圾，是指家庭中产生的菜帮菜叶、瓜果皮核、剩菜剩饭、废弃食物等易腐性垃圾。
按引导语核对前两项的归属
-/
def check_37a5d2476fb6_55 : Rule :=
  ⟨"本条例下列用语的含义", .member, "餐厨垃圾，是指除居民日常生活以外的食品加工、饮食服务、单位供餐等活动中产生并废弃的食品、食品残余、食品原材料和食用油脂等", "厨余垃圾，是指家庭中产生的菜帮菜叶、瓜果皮核、剩菜剩饭、废弃食物等易腐性垃圾"⟩
theorem rule_37a5d2476fb6_55 (e : Evidence) (i : Position) :
    review check_37a5d2476fb6_55 e i = .listed ↔
    e.applies check_37a5d2476fb6_55 i (words check_37a5d2476fb6_55 i) = .yes ∧
    e.fact check_37a5d2476fb6_55 i (words check_37a5d2476fb6_55 i) = .yes :=
  positive_iff check_37a5d2476fb6_55 e i
example : tests check_37a5d2476fb6_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十七条（节选）　统计机构、统计人员应当依法履行职责，如实搜集、报送统计资料，不得有下列行为：（一）伪造、篡改统计资料；（二）以任何方式要求任何单位和个人提供不真实的统计资料；
按引导语核对前两项的归属
-/
def check_b878de13e74a_17 : Rule :=
  ⟨"统计机构、统计人员应当依法履行职责，如实搜集、报送统计资料，不得有下列行为", .member, "伪造、篡改统计资料", "以任何方式要求任何单位和个人提供不真实的统计资料"⟩
theorem rule_b878de13e74a_17 (e : Evidence) (i : Position) :
    review check_b878de13e74a_17 e i = .listed ↔
    e.applies check_b878de13e74a_17 i (words check_b878de13e74a_17 i) = .yes ∧
    e.fact check_b878de13e74a_17 i (words check_b878de13e74a_17 i) = .yes :=
  positive_iff check_b878de13e74a_17 e i
example : tests check_b878de13e74a_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第十六条（节选）　肉品品质检验，包括下列内容：（一）检验规程规定的动物疾病;（二）有害腺体;
按引导语核对前两项的归属
-/
def check_d77b6c85b624_16 : Rule :=
  ⟨"肉品品质检验，包括下列内容", .member, "检验规程规定的动物疾病", "有害腺体"⟩
theorem rule_d77b6c85b624_16 (e : Evidence) (i : Position) :
    review check_d77b6c85b624_16 e i = .listed ↔
    e.applies check_d77b6c85b624_16 i (words check_d77b6c85b624_16 i) = .yes ∧
    e.fact check_d77b6c85b624_16 i (words check_d77b6c85b624_16 i) = .yes :=
  positive_iff check_d77b6c85b624_16 e i
example : tests check_d77b6c85b624_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十五条（节选）　市场开办者应当做好下列肉品质量安全工作：（一）建立和落实肉品质量安全管理制度；（二）配备专职或者兼职肉品质量安全管理人员；
按引导语核对前两项义务
-/
def check_d77b6c85b624_25 : Rule :=
  ⟨"市场开办者应当做好下列肉品质量安全工作", .must, "建立和落实肉品质量安全管理制度", "配备专职或者兼职肉品质量安全管理人员"⟩
theorem rule_d77b6c85b624_25 (e : Evidence) (i : Position) :
    review check_d77b6c85b624_25 e i = .fulfilled ↔
    e.applies check_d77b6c85b624_25 i (words check_d77b6c85b624_25 i) = .yes ∧
    e.fact check_d77b6c85b624_25 i (words check_d77b6c85b624_25 i) = .yes :=
  positive_iff check_d77b6c85b624_25 e i
example : tests check_d77b6c85b624_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
