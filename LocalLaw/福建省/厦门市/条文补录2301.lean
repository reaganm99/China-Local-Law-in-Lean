import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十九条（节选）　向市人民代表大会提出法规案，应当同时提交法规草案文本及其说明，并提交必要的资料。
并列行为核对
-/
def check_1da5582e4105_19 : Rule := ⟨"向市人民代表大会提出法规案，", "同时提交法规草案文本及其说明", .none, "提交必要的资料"⟩
theorem rule_1da5582e4105_19 (e : Evidence) :
    review check_1da5582e4105_19 e = .met ↔ fulfilled check_1da5582e4105_19 e :=
  met_iff check_1da5582e4105_19 e
example : tests check_1da5582e4105_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十一条（节选）　用人单位实行计件工资制的，应当合理确定并向劳动者公布计件定额和计件单价，
并列行为核对
-/
def check_6a04c9e59538_11 : Rule := ⟨"用人单位实行计件工资制的，", "合理确定", .none, "向劳动者公布计件定额和计件单价"⟩
theorem rule_6a04c9e59538_11 (e : Evidence) :
    review check_6a04c9e59538_11 e = .met ↔ fulfilled check_6a04c9e59538_11 e :=
  met_iff check_6a04c9e59538_11 e
example : tests check_6a04c9e59538_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十五条（节选）　审计结果应当报受赠单位主管部门和侨务行政主管部门，并告知捐赠人。
并列行为核对
-/
def check_0d49b7259674_25 : Rule := ⟨"审计结果", "报受赠单位主管部门和侨务行政主管部门", .none, "告知捐赠人"⟩
theorem rule_0d49b7259674_25 (e : Evidence) :
    review check_0d49b7259674_25 e = .met ↔ fulfilled check_0d49b7259674_25 e :=
  met_iff check_0d49b7259674_25 e
example : tests check_0d49b7259674_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十九条（节选）　城乡规划的修改，应当按照规定的权限、条件和程序进行，并按照原程序报批、备案。
并列行为核对
-/
def check_480b70ef33e5_19 : Rule := ⟨"城乡规划的修改，", "按照规定的权限、条件和程序进行", .none, "按照原程序报批、备案"⟩
theorem rule_480b70ef33e5_19 (e : Evidence) :
    review check_480b70ef33e5_19 e = .met ↔ fulfilled check_480b70ef33e5_19 e :=
  met_iff check_480b70ef33e5_19 e
example : tests check_480b70ef33e5_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十三条（节选）　镇人民政府、街道办事处应当组织签订市容环境卫生责任区的责任书，并对责任书的履行情况进行检查。
并列行为核对
-/
def check_d60bbb56fa37_13 : Rule := ⟨"镇人民政府、街道办事处", "组织签订市容环境卫生责任区的责任书", .none, "对责任书的履行情况进行检查"⟩
theorem rule_d60bbb56fa37_13 (e : Evidence) :
    review check_d60bbb56fa37_13 e = .met ↔ fulfilled check_d60bbb56fa37_13 e :=
  met_iff check_d60bbb56fa37_13 e
example : tests check_d60bbb56fa37_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十二条（节选）　建设施工单位和市政公用工程设施的养护、维修单位应当在批准范围内作业，并按照规定设置临时围墙、围栏，
并列行为核对
-/
def check_d60bbb56fa37_22 : Rule := ⟨"建设施工单位和市政公用工程设施的养护、维修单位", "在批准范围内作业", .none, "按照规定设置临时围墙、围栏"⟩
theorem rule_d60bbb56fa37_22 (e : Evidence) :
    review check_d60bbb56fa37_22 e = .met ↔ fulfilled check_d60bbb56fa37_22 e :=
  met_iff check_d60bbb56fa37_22 e
example : tests check_d60bbb56fa37_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十九条（节选）　建筑施工工地和临时搭建用房单位，应当自行设置符合规定要求的生活垃圾和粪便的临时收集容器，并保持完好、整洁。
并列行为核对
-/
def check_d60bbb56fa37_39 : Rule := ⟨"建筑施工工地和临时搭建用房单位，", "自行设置符合规定要求的生活垃圾和粪便的临时收集容器", .none, "保持完好、整洁"⟩
theorem rule_d60bbb56fa37_39 (e : Evidence) :
    review check_d60bbb56fa37_39 e = .met ↔ fulfilled check_d60bbb56fa37_39 e :=
  met_iff check_d60bbb56fa37_39 e
example : tests check_d60bbb56fa37_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十条（节选）　环境卫生设施的管理单位，应当加强对设施的管理并定期保洁、维修、更新，
并列时效核对
-/
def check_d60bbb56fa37_40 : Rule := ⟨"环境卫生设施的管理单位，", "加强对设施的管理", .timing "定期", "保洁、维修、更新"⟩
theorem rule_d60bbb56fa37_40 (e : Evidence) :
    review check_d60bbb56fa37_40 e = .met ↔ fulfilled check_d60bbb56fa37_40 e :=
  met_iff check_d60bbb56fa37_40 e
example : tests check_d60bbb56fa37_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十四条（节选）　由财政性资金支付费用的城市生活垃圾经营性清扫、收集、运输服务项目，应当由市容环境卫生专业管理部门通过招标方式确定已经取得城市生活垃圾经营性清扫、收集、运输服务许可证的市容环境卫生作业单位，并报同级市容环境卫生行政主管部门备案。
并列行为核对
-/
def check_d60bbb56fa37_44 : Rule := ⟨"由财政性资金支付费用的城市生活垃圾经营性清扫、收集、运输服务项目，", "由市容环境卫生专业管理部门通过招标方式确定已经取得城市生活垃圾经营性清扫、收集、运输服务许可证的市容环境卫生作业单位", .none, "报同级市容环境卫生行政主管部门备案"⟩
theorem rule_d60bbb56fa37_44 (e : Evidence) :
    review check_d60bbb56fa37_44 e = .met ↔ fulfilled check_d60bbb56fa37_44 e :=
  met_iff check_d60bbb56fa37_44 e
example : tests check_d60bbb56fa37_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第十二条（节选）　被督导单位应当根据督导要求按期整改，并报告督导机构；
并列行为核对
-/
def check_1a50c49f72fd_12 : Rule := ⟨"被督导单位", "根据督导要求按期整改", .none, "报告督导机构"⟩
theorem rule_1a50c49f72fd_12 (e : Evidence) :
    review check_1a50c49f72fd_12 e = .met ↔ fulfilled check_1a50c49f72fd_12 e :=
  met_iff check_1a50c49f72fd_12 e
example : tests check_1a50c49f72fd_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第八条（节选）　无居民海岛保护与利用规划应当纳入本市国民经济和社会发展规划、城市总体规划，并符合全国海岛保护规划、省域海岛保护规划和本市海洋功能区划要求。
并列行为核对
-/
def check_43da844c8fe7_8 : Rule := ⟨"无居民海岛保护与利用规划", "纳入本市国民经济和社会发展规划、城市总体规划", .none, "符合全国海岛保护规划、省域海岛保护规划和本市海洋功能区划要求"⟩
theorem rule_43da844c8fe7_8 (e : Evidence) :
    review check_43da844c8fe7_8 e = .met ↔ fulfilled check_43da844c8fe7_8 e :=
  met_iff check_43da844c8fe7_8 e
example : tests check_43da844c8fe7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第二十三条（节选）　市、区人民政府及其有关部门，应当对保障对象在就业、就学、就医、住房、从事个体经营等方面给予必要的照顾和帮助，并对保障对象给予交通、电费、水费补助。
并列行为核对
-/
def check_1ae0a8d58382_23 : Rule := ⟨"市、区人民政府及其有关部门，", "对保障对象在就业、就学、就医、住房、从事个体经营等方面给予必要的照顾和帮助", .none, "对保障对象给予交通、电费、水费补助"⟩
theorem rule_1ae0a8d58382_23 (e : Evidence) :
    review check_1ae0a8d58382_23 e = .met ↔ fulfilled check_1ae0a8d58382_23 e :=
  met_iff check_1ae0a8d58382_23 e
example : tests check_1ae0a8d58382_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第九条（节选）　在港内以及鹭江水道等特定区域航行的船舶，应当遵守海事机构制定并公布的航速规定。
并列行为核对
-/
def check_476dde04e2fc_9 : Rule := ⟨"在港内以及鹭江水道等特定区域航行的船舶，", "遵守海事机构制定", .none, "公布的航速规定"⟩
theorem rule_476dde04e2fc_9 (e : Evidence) :
    review check_476dde04e2fc_9 e = .met ↔ fulfilled check_476dde04e2fc_9 e :=
  met_iff check_476dde04e2fc_9 e
example : tests check_476dde04e2fc_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十八条（节选）　依法获得船舶油料供受作业资质的单位，应当向海事机构备案，并做好加油作业记录，
并列行为核对
-/
def check_476dde04e2fc_18 : Rule := ⟨"依法获得船舶油料供受作业资质的单位，", "向海事机构备案", .none, "做好加油作业记录"⟩
theorem rule_476dde04e2fc_18 (e : Evidence) :
    review check_476dde04e2fc_18 e = .met ↔ fulfilled check_476dde04e2fc_18 e :=
  met_iff check_476dde04e2fc_18 e
example : tests check_476dde04e2fc_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十二条（节选）　船舶、设施、航空器和人员遇险时应当发出呼救信号，积极组织自救互救，并立即报告海上搜救机构，
并列时效核对
-/
def check_476dde04e2fc_42 : Rule := ⟨"船舶、设施、航空器和人员遇险时", "发出呼救信号，积极组织自救互救", .timing "立即", "报告海上搜救机构"⟩
theorem rule_476dde04e2fc_42 (e : Evidence) :
    review check_476dde04e2fc_42 e = .met ↔ fulfilled check_476dde04e2fc_42 e :=
  met_iff check_476dde04e2fc_42 e
example : tests check_476dde04e2fc_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第十条（节选）　采矿权人转让、出租采矿权，应当经市资源规划管理部门批准并办理权属登记。
并列行为核对
-/
def check_ec0c86a69adf_10 : Rule := ⟨"采矿权人转让、出租采矿权，", "经市资源规划管理部门批准", .none, "办理权属登记"⟩
theorem rule_ec0c86a69adf_10 (e : Evidence) :
    review check_ec0c86a69adf_10 e = .met ↔ fulfilled check_ec0c86a69adf_10 e :=
  met_iff check_ec0c86a69adf_10 e
example : tests check_ec0c86a69adf_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
