import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十六条（节选）　城市绿地养护管理责任人按照下列规定确定：（一）公园绿地、道路绿地等，建设养护期内由建设单位负责；建设养护期届满，经验收合格后交由城市绿化行政主管部门或者其委托的单位负责；（二）生产绿地、防护绿地、单位土地使用权范围内的绿地，由权属单位或者个人负责；（三）公路、铁路、河道、湖泊、水库等用地范围内的绿地，由权属单位或者其委托的单位负责；（四）居住区绿地，实行物业管理的，由物业服务企业负责；（五）临街建筑退红线区域自建的绿地，由权属单位或者个人负责；（六）闲置土地和逾期三个月未开工建设的建设项目用地临时绿化的绿地，由土地使用权人或者建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_ff61b9dc1ac9_26 : Rule :=
  ⟨"城市绿地养护管理责任人按照下列规定确定：", .candidate, ["公园绿地、道路绿地等，建设养护期内由建设单位负责；建设养护期届满，经验收合格后交由城市绿化行政主管部门或者其委托的单位负责", "生产绿地、防护绿地、单位土地使用权范围内的绿地，由权属单位或者个人负责", "公路、铁路、河道、湖泊、水库等用地范围内的绿地，由权属单位或者其委托的单位负责", "居住区绿地，实行物业管理的，由物业服务企业负责", "临街建筑退红线区域自建的绿地，由权属单位或者个人负责", "闲置土地和逾期三个月未开工建设的建设项目用地临时绿化的绿地，由土地使用权人或者建设单位负责"]⟩
theorem rule_ff61b9dc1ac9_26 (e : Evidence) :
    confirmed check_ff61b9dc1ac9_26 e = true ↔ e.sameCase = true ∧ e.common check_ff61b9dc1ac9_26.head = .yes ∧
      (∃ s ∈ check_ff61b9dc1ac9_26.items, matched check_ff61b9dc1ac9_26 e s = true) ∧
      (requiresAll check_ff61b9dc1ac9_26.mode = true → ∀ s ∈ check_ff61b9dc1ac9_26.items, accounted check_ff61b9dc1ac9_26 e s = true) :=
  confirmed_iff check_ff61b9dc1ac9_26 e
set_option maxRecDepth 4096 in
example : tests check_ff61b9dc1ac9_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十六条（节选）　城镇容貌和环境卫生责任区管理包括下列内容：（一）保持容貌整洁，无乱摆卖、乱停放、乱张贴、乱涂画、乱开挖、乱搭建、乱堆放、乱挂晒等行为，保持责任区内地面、建筑物外立面整洁、完好；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水及引发病媒生物孳生的其他污染源；（三）按照规定设置垃圾容器，保持整洁、完好；（四）按照规定扫雪除冰、清排积水；（五）法律、法规规定的其他责任。
连续编号分项核对·列举事项的分项归属
-/
def check_4142b0dcd456_16 : Rule :=
  ⟨"城镇容貌和环境卫生责任区管理包括下列内容：", .candidate, ["保持容貌整洁，无乱摆卖、乱停放、乱张贴、乱涂画、乱开挖、乱搭建、乱堆放、乱挂晒等行为，保持责任区内地面、建筑物外立面整洁、完好", "保持环境卫生整洁，无暴露垃圾、粪便、污水及引发病媒生物孳生的其他污染源", "按照规定设置垃圾容器，保持整洁、完好", "按照规定扫雪除冰、清排积水", "法律、法规规定的其他责任"]⟩
theorem rule_4142b0dcd456_16 (e : Evidence) :
    confirmed check_4142b0dcd456_16 e = true ↔ e.sameCase = true ∧ e.common check_4142b0dcd456_16.head = .yes ∧
      (∃ s ∈ check_4142b0dcd456_16.items, matched check_4142b0dcd456_16 e s = true) ∧
      (requiresAll check_4142b0dcd456_16.mode = true → ∀ s ∈ check_4142b0dcd456_16.items, accounted check_4142b0dcd456_16 e s = true) :=
  confirmed_iff check_4142b0dcd456_16 e
set_option maxRecDepth 4096 in
example : tests check_4142b0dcd456_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十一条（节选）　生态环境主管部门和其他负有水环境保护监督管理职责的部门，应当通过网站或者其他便于公众知晓的方式，根据各自职责及时公开下列信息：（一）水环境质量状况、重点河湖断面达标情况、黑臭水体治理情况；（二）水环境保护目标和年度计划、限期达标方案，及其完成情况、考核结果；（三）各级河湖长名单、职责和联系方式，河湖长制落实情况；（四）重污染项目市场准入负面清单、重点排污单位名录；（五）重点水污染物的种类、排放控制和削减情况，重点污染源监测信息；（六）饮用水水源保护区、水环境功能区、畜禽养殖禁养区；（七）重大水环境案件和突出水环境问题挂牌督办情况、突发水环境事件应对处理情况；（八）水环境行政许可、行政处罚情况；（九）其他依法应当公开的水环境信息。
连续编号分项核对·列举事项的分项归属
-/
def check_037a28b8c8f0_21 : Rule :=
  ⟨"生态环境主管部门和其他负有水环境保护监督管理职责的部门，应当通过网站或者其他便于公众知晓的方式，根据各自职责及时公开下列信息：", .candidate, ["水环境质量状况、重点河湖断面达标情况、黑臭水体治理情况", "水环境保护目标和年度计划、限期达标方案，及其完成情况、考核结果", "各级河湖长名单、职责和联系方式，河湖长制落实情况", "重污染项目市场准入负面清单、重点排污单位名录", "重点水污染物的种类、排放控制和削减情况，重点污染源监测信息", "饮用水水源保护区、水环境功能区、畜禽养殖禁养区", "重大水环境案件和突出水环境问题挂牌督办情况、突发水环境事件应对处理情况", "水环境行政许可、行政处罚情况", "其他依法应当公开的水环境信息"]⟩
theorem rule_037a28b8c8f0_21 (e : Evidence) :
    confirmed check_037a28b8c8f0_21 e = true ↔ e.sameCase = true ∧ e.common check_037a28b8c8f0_21.head = .yes ∧
      (∃ s ∈ check_037a28b8c8f0_21.items, matched check_037a28b8c8f0_21 e s = true) ∧
      (requiresAll check_037a28b8c8f0_21.mode = true → ∀ s ∈ check_037a28b8c8f0_21.items, accounted check_037a28b8c8f0_21 e s = true) :=
  confirmed_iff check_037a28b8c8f0_21 e
set_option maxRecDepth 4096 in
example : tests check_037a28b8c8f0_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十九条（节选）　市、县（市、区）人民政府应当采取以下措施减少农田退水污染：（一）推广水稻节水灌溉技术和生态养殖、种养结合循环农业模式，减少灌溉用水量和化肥、农药使用量；（二）加强对沿湖沿河排灌站等水利设施的检修维护，推进生态沟渠建设，合理规划连通相关沟渠涵闸，实现稻田回水内循环；（三）加强沿湖沿河区域种植业结构调整，建设沿湖沿河生态农业带。
连续编号分项核对·逐项要求的履行记录
-/
def check_037a28b8c8f0_59 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取以下措施减少农田退水污染：", .duty, ["推广水稻节水灌溉技术和生态养殖、种养结合循环农业模式，减少灌溉用水量和化肥、农药使用量", "加强对沿湖沿河排灌站等水利设施的检修维护，推进生态沟渠建设，合理规划连通相关沟渠涵闸，实现稻田回水内循环", "加强沿湖沿河区域种植业结构调整，建设沿湖沿河生态农业带"]⟩
theorem rule_037a28b8c8f0_59 (e : Evidence) :
    confirmed check_037a28b8c8f0_59 e = true ↔ e.sameCase = true ∧ e.common check_037a28b8c8f0_59.head = .yes ∧
      (∃ s ∈ check_037a28b8c8f0_59.items, matched check_037a28b8c8f0_59 e s = true) ∧
      (requiresAll check_037a28b8c8f0_59.mode = true → ∀ s ∈ check_037a28b8c8f0_59.items, accounted check_037a28b8c8f0_59 e s = true) :=
  confirmed_iff check_037a28b8c8f0_59 e
set_option maxRecDepth 4096 in
example : tests check_037a28b8c8f0_59 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第十七条（节选）　电梯维护保养单位发现有下列情形的，应当立即告知电梯使用单位停用电梯，配合电梯使用单位采取有效安全措施，并有权向特种设备安全监督管理部门举报：（一）电梯存在严重事故隐患的；（二）违法进行电梯改造、修理的；（三）使用未经检验、检测或者检验、检测不合格电梯的；（四）其他危及电梯使用安全的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_a42c22527636_17 : Rule :=
  ⟨"电梯维护保养单位发现有下列情形的，应当立即告知电梯使用单位停用电梯，配合电梯使用单位采取有效安全措施，并有权向特种设备安全监督管理部门举报：", .candidate, ["电梯存在严重事故隐患的", "违法进行电梯改造、修理的", "使用未经检验、检测或者检验、检测不合格电梯的", "其他危及电梯使用安全的情形"]⟩
theorem rule_a42c22527636_17 (e : Evidence) :
    confirmed check_a42c22527636_17 e = true ↔ e.sameCase = true ∧ e.common check_a42c22527636_17.head = .yes ∧
      (∃ s ∈ check_a42c22527636_17.items, matched check_a42c22527636_17 e s = true) ∧
      (requiresAll check_a42c22527636_17.mode = true → ∀ s ∈ check_a42c22527636_17.items, accounted check_a42c22527636_17 e s = true) :=
  confirmed_iff check_a42c22527636_17 e
set_option maxRecDepth 4096 in
example : tests check_a42c22527636_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二十一条（节选）　电梯检验、检测机构发现有下列情形的，应当立即报告电梯所在地的县（市、区）特种设备安全监督管理部门：（一）对检验、检测中发现的问题未在规定期限内整改的；（二）超过电梯检验、检测有效期仍继续使用的；（三）电梯修理、维护保养人员无相应资格的。
连续编号分项核对·列举事项的分项归属
-/
def check_a42c22527636_21 : Rule :=
  ⟨"电梯检验、检测机构发现有下列情形的，应当立即报告电梯所在地的县（市、区）特种设备安全监督管理部门：", .candidate, ["对检验、检测中发现的问题未在规定期限内整改的", "超过电梯检验、检测有效期仍继续使用的", "电梯修理、维护保养人员无相应资格的"]⟩
theorem rule_a42c22527636_21 (e : Evidence) :
    confirmed check_a42c22527636_21 e = true ↔ e.sameCase = true ∧ e.common check_a42c22527636_21.head = .yes ∧
      (∃ s ∈ check_a42c22527636_21.items, matched check_a42c22527636_21 e s = true) ∧
      (requiresAll check_a42c22527636_21.mode = true → ∀ s ∈ check_a42c22527636_21.items, accounted check_a42c22527636_21 e s = true) :=
  confirmed_iff check_a42c22527636_21 e
set_option maxRecDepth 4096 in
example : tests check_a42c22527636_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
