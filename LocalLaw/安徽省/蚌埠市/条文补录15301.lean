import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第十六条（节选）　公共资源交易综合监督管理部门、有关行业主管部门和交易平台运行服务机构，应当运用信息技术等手段，对投诉集中、中标率异常、经常抱团投标的竞争主体，开展在线监测、分析，自动预警围标串标、弄虚作假、恶意报价等违法违规行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_394f4cc1c28f_16 : Rule :=
  ⟨"公共资源交易综合监督管理部门、有关行业主管部门和交易平台运行服务机构，", "本分句依上下文确定的适用主体", "", "运用信息技术等手段，对投诉集中、中标率异常、经常抱团投标的竞争主体，开展在线监测、分析，自动预警围标串标、弄虚作假、恶意报价等违法违规行为", .duty⟩
theorem rule_394f4cc1c28f_16 (e : Evidence) :
    review check_394f4cc1c28f_16 e = outcome check_394f4cc1c28f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_394f4cc1c28f_16.context = .yes ∧ e.party check_394f4cc1c28f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_394f4cc1c28f_16.action = .yes ∧ qualification check_394f4cc1c28f_16 e = .yes :=
  review_iff check_394f4cc1c28f_16 e
example : tests check_394f4cc1c28f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十一条（节选）　市、县（区）人民政府应当健全、完善本辖区基层医疗卫生服务网络，加快推进医疗卫生健康服务进入社区（村）和居民家庭。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bc60f43a4a2_21 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "健全、完善本辖区基层医疗卫生服务网络，加快推进医疗卫生健康服务进入社区（村）和居民家庭", .duty⟩
theorem rule_6bc60f43a4a2_21 (e : Evidence) :
    review check_6bc60f43a4a2_21 e = outcome check_6bc60f43a4a2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bc60f43a4a2_21.context = .yes ∧ e.party check_6bc60f43a4a2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bc60f43a4a2_21.action = .yes ∧ qualification check_6bc60f43a4a2_21 e = .yes :=
  review_iff check_6bc60f43a4a2_21 e
example : tests check_6bc60f43a4a2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第十七条（节选）　国家机关及其工作人员，事业单位、国有企业、基层群众自治组织及其从事管理的人员，以及其他依法履行公职的人员，在依法履职过程中应当文明执法、文明办事、文明服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_21fdee3ac3dc_17 : Rule :=
  ⟨"国家机关及其工作人员，事业单位、国有企业、基层群众自治组织及其从事管理的人员，以及其他依法履行公职的人员，在依法履职过程中", "本分句依上下文确定的适用主体", "", "文明执法、文明办事、文明服务", .duty⟩
theorem rule_21fdee3ac3dc_17 (e : Evidence) :
    review check_21fdee3ac3dc_17 e = outcome check_21fdee3ac3dc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_21fdee3ac3dc_17.context = .yes ∧ e.party check_21fdee3ac3dc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21fdee3ac3dc_17.action = .yes ∧ qualification check_21fdee3ac3dc_17 e = .yes :=
  review_iff check_21fdee3ac3dc_17 e
example : tests check_21fdee3ac3dc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第十条（节选）　建设单位、电梯使用单位应当在电梯机房内安装满足电梯安全运行需要的温度调节器；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec22b26bd359_10 : Rule :=
  ⟨"建设单位、电梯使用单位", "建设单位、电梯使用单位", "", "在电梯机房内安装满足电梯安全运行需要的温度调节器", .duty⟩
theorem rule_ec22b26bd359_10 (e : Evidence) :
    review check_ec22b26bd359_10 e = outcome check_ec22b26bd359_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec22b26bd359_10.context = .yes ∧ e.party check_ec22b26bd359_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec22b26bd359_10.action = .yes ∧ qualification check_ec22b26bd359_10 e = .yes :=
  review_iff check_ec22b26bd359_10 e
example : tests check_ec22b26bd359_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第十九条（节选）　电梯使用单位、维护保养单位应当根据实际需要，对公众聚集场所的电梯、使用十五年以上的电梯、多次发生故障或者困人事故的电梯，增加维护保养频次和保养项目，加强检验检测，确保使用安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec22b26bd359_19 : Rule :=
  ⟨"电梯使用单位、维护保养单位", "电梯使用单位、维护保养单位", "", "根据实际需要，对公众聚集场所的电梯、使用十五年以上的电梯、多次发生故障或者困人事故的电梯，增加维护保养频次和保养项目，加强检验检测，确保使用安全", .duty⟩
theorem rule_ec22b26bd359_19 (e : Evidence) :
    review check_ec22b26bd359_19 e = outcome check_ec22b26bd359_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec22b26bd359_19.context = .yes ∧ e.party check_ec22b26bd359_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec22b26bd359_19.action = .yes ∧ qualification check_ec22b26bd359_19 e = .yes :=
  review_iff check_ec22b26bd359_19 e
example : tests check_ec22b26bd359_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十一条（节选）　市场监督管理部门应当责令电梯使用单位停止使用电梯，限期办理定期检验或者修理、改造。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec22b26bd359_21 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "责令电梯使用单位停止使用电梯，限期办理定期检验或者修理、改造", .duty⟩
theorem rule_ec22b26bd359_21 (e : Evidence) :
    review check_ec22b26bd359_21 e = outcome check_ec22b26bd359_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec22b26bd359_21.context = .yes ∧ e.party check_ec22b26bd359_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec22b26bd359_21.action = .yes ∧ qualification check_ec22b26bd359_21 e = .yes :=
  review_iff check_ec22b26bd359_21 e
example : tests check_ec22b26bd359_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
