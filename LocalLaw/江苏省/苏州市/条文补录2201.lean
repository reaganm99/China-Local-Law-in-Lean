import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第十三条（节选）　常务委员会会议就执法检查报告作出的决议、决定由常务委员会办事机构交法律、法规实施机关执行。
组织实施主体
-/
def check_b3983d5759e7_13 : Rule := ⟨"常务委员会会议就执法检查报告作出的决议、决定", "常务委员会办事机构交法律、法规实施机关", .organize, "执行", false, false⟩
theorem rule_b3983d5759e7_13 (e : Evidence) :
    review check_b3983d5759e7_13 e = .missing ↔ gap check_b3983d5759e7_13 e :=
  gap_iff check_b3983d5759e7_13 e
example : tests check_b3983d5759e7_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十二条（节选）　不同部门的日常监督检查能够合并进行的，由属地政府组织有关部门实施联合检查。
组织实施主体
-/
def check_2395f509a9ed_52 : Rule := ⟨"不同部门的日常监督检查能够合并进行的，", "属地政府", .organize, "组织有关部门实施联合检查", false, false⟩
theorem rule_2395f509a9ed_52 (e : Evidence) :
    review check_2395f509a9ed_52 e = .missing ↔ gap check_2395f509a9ed_52 e :=
  gap_iff check_2395f509a9ed_52 e
example : tests check_2395f509a9ed_52 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第十四条（节选）　筹备召开首次业主大会会议所需费用由建设单位承担。
办理管理主体
-/
def check_fe2ad679a073_14 : Rule := ⟨"筹备召开首次业主大会会议所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_fe2ad679a073_14 (e : Evidence) :
    review check_fe2ad679a073_14 e = .missing ↔ gap check_fe2ad679a073_14 e :=
  gap_iff check_fe2ad679a073_14 e
example : tests check_fe2ad679a073_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第二十一条（节选）　业主委员会参与社会治理、文明建设等活动表现突出的，由市、县级市（区）人民政府给予奖励。
办理管理主体
-/
def check_fe2ad679a073_21 : Rule := ⟨"业主委员会参与社会治理、文明建设等活动表现突出的，", "市、县级市（区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_fe2ad679a073_21 (e : Evidence) :
    review check_fe2ad679a073_21 e = .missing ↔ gap check_fe2ad679a073_21 e :=
  gap_iff check_fe2ad679a073_21 e
example : tests check_fe2ad679a073_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十一条（节选）　物业管理委员会工作规则，由市物业管理行政主管部门制定。
制定编制主体
-/
def check_fe2ad679a073_31 : Rule := ⟨"物业管理委员会工作规则，", "市物业管理行政主管部门", .prepare, "制定", false, false⟩
theorem rule_fe2ad679a073_31 (e : Evidence) :
    review check_fe2ad679a073_31 e = .missing ↔ gap check_fe2ad679a073_31 e :=
  gap_iff check_fe2ad679a073_31 e
example : tests check_fe2ad679a073_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十一条（节选）　实施基本物业服务的具体条件、收费标准、服务内容等由县级市（区）人民政府制定。
制定编制主体
-/
def check_fe2ad679a073_61 : Rule := ⟨"实施基本物业服务的具体条件、收费标准、服务内容等", "县级市（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_fe2ad679a073_61 (e : Evidence) :
    review check_fe2ad679a073_61 e = .missing ↔ gap check_fe2ad679a073_61 e :=
  gap_iff check_fe2ad679a073_61 e
example : tests check_fe2ad679a073_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第八条（节选）　本市建立绿色出行碳积分激励机制，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_b348a4d7de94_8 : Rule := ⟨"本市建立绿色出行碳积分激励机制，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_b348a4d7de94_8 (e : Evidence) :
    review check_b348a4d7de94_8 e = .missing ↔ gap check_b348a4d7de94_8 e :=
  gap_iff check_b348a4d7de94_8 e
example : tests check_b348a4d7de94_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十七条（节选）　鼓励经营者根据公众出行便利等需求，提供定制公交、夜间公交、假日公交、旅游公交以及微循环线路等多样化服务，具体规定由交通运输主管部门另行制定。
制定编制主体
-/
def check_b348a4d7de94_37 : Rule := ⟨"鼓励经营者根据公众出行便利等需求，提供定制公交、夜间公交、假日公交、旅游公交以及微循环线路等多样化服务，具体规定", "交通运输主管部门", .prepare, "制定", false, true⟩
theorem rule_b348a4d7de94_37 (e : Evidence) :
    review check_b348a4d7de94_37 e = .missing ↔ gap check_b348a4d7de94_37 e :=
  gap_iff check_b348a4d7de94_37 e
example : tests check_b348a4d7de94_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十八条（节选）　高速公路主线、互通立交桥、匝道以及收费站区域的路政管理工作由高速公路路政管理机构负责。
办理管理主体
-/
def check_730129860432_18 : Rule := ⟨"高速公路主线、互通立交桥、匝道以及收费站区域的路政管理工作", "高速公路路政管理机构", .administer, "负责", false, false⟩
theorem rule_730129860432_18 (e : Evidence) :
    review check_730129860432_18 e = .missing ↔ gap check_730129860432_18 e :=
  gap_iff check_730129860432_18 e
example : tests check_730129860432_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二十一条（节选）　住家船、拾荒船等非运输无证船舶，由县级市、区人民政府组织有关部门和镇人民政府（街道办事处）实施整治。
组织实施主体
-/
def check_633b3e8c3d07_21 : Rule := ⟨"住家船、拾荒船等非运输无证船舶，", "县级市、区人民政府", .organize, "组织有关部门和镇人民政府（街道办事处）实施整治", false, false⟩
theorem rule_633b3e8c3d07_21 (e : Evidence) :
    review check_633b3e8c3d07_21 e = .missing ↔ gap check_633b3e8c3d07_21 e :=
  gap_iff check_633b3e8c3d07_21 e
example : tests check_633b3e8c3d07_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十七条（节选）　经法制委员会进一步论证，各方面对制定该地方性法规的必要性、可行性以及规定的重大问题的意见协商一致的，由法制委员会审议并提出地方性法规有关重大问题的说明和表决稿，
决定审批主体
-/
def check_7b2fa61a8f39_47 : Rule := ⟨"经法制委员会进一步论证，各方面对制定该地方性法规的必要性、可行性以及规定的重大问题的意见协商一致的，", "法制委员会", .decide, "审议并提出地方性法规有关重大问题的说明和表决稿", false, false⟩
theorem rule_7b2fa61a8f39_47 (e : Evidence) :
    review check_7b2fa61a8f39_47 e = .missing ↔ gap check_7b2fa61a8f39_47 e :=
  gap_iff check_7b2fa61a8f39_47 e
example : tests check_7b2fa61a8f39_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第十八条（节选）　古树名木损伤鉴定办法由市人民政府制定。
制定编制主体
-/
def check_1df5fb211bee_18 : Rule := ⟨"古树名木损伤鉴定办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_1df5fb211bee_18 (e : Evidence) :
    review check_1df5fb211bee_18 e = .missing ↔ gap check_1df5fb211bee_18 e :=
  gap_iff check_1df5fb211bee_18 e
example : tests check_1df5fb211bee_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第五条（节选）　地名委员会成员单位及其工作职责，由同级人民政府确定。
决定审批主体
-/
def check_6990b51241d3_5 : Rule := ⟨"地名委员会成员单位及其工作职责，", "同级人民政府", .decide, "确定", false, false⟩
theorem rule_6990b51241d3_5 (e : Evidence) :
    review check_6990b51241d3_5 e = .missing ↔ gap check_6990b51241d3_5 e :=
  gap_iff check_6990b51241d3_5 e
example : tests check_6990b51241d3_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二条（节选）　具体范围由市、县级市（区）人民政府向社会公布。
公告发布主体
-/
def check_de15729894bf_2 : Rule := ⟨"具体范围", "市、县级市（区）人民政府", .publish, "向社会公布", false, false⟩
theorem rule_de15729894bf_2 (e : Evidence) :
    review check_de15729894bf_2 e = .missing ↔ gap check_de15729894bf_2 e :=
  gap_iff check_de15729894bf_2 e
example : tests check_de15729894bf_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第四十三条（节选）　协管人员从事辅助性事务产生的相应法律后果由城市管理行政主管部门承担。
办理管理主体
-/
def check_de15729894bf_43 : Rule := ⟨"协管人员从事辅助性事务产生的相应法律后果", "城市管理行政主管部门", .administer, "承担", false, false⟩
theorem rule_de15729894bf_43 (e : Evidence) :
    review check_de15729894bf_43 e = .missing ↔ gap check_de15729894bf_43 e :=
  gap_iff check_de15729894bf_43 e
example : tests check_de15729894bf_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十七条（节选）　未实行物业管理且业主未自行管理的，由镇人民政府、街道办事处负责。
办理管理主体
-/
def check_9df9532956e3_27 : Rule := ⟨"未实行物业管理且业主未自行管理的，", "镇人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_9df9532956e3_27 (e : Evidence) :
    review check_9df9532956e3_27 e = .missing ↔ gap check_9df9532956e3_27 e :=
  gap_iff check_9df9532956e3_27 e
example : tests check_9df9532956e3_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第十七条（节选）　河道管理名录由水行政主管部门制定并定期调整。
制定编制主体
-/
def check_11feb2690c8f_17 : Rule := ⟨"河道管理名录", "水行政主管部门", .prepare, "制定并定期调整", false, false⟩
theorem rule_11feb2690c8f_17 (e : Evidence) :
    review check_11feb2690c8f_17 e = .missing ↔ gap check_11feb2690c8f_17 e :=
  gap_iff check_11feb2690c8f_17 e
example : tests check_11feb2690c8f_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第十一条（节选）　具体收费办法由市、县级市人民政府另行制定。
制定编制主体
-/
def check_bf401be61809_11 : Rule := ⟨"具体收费办法", "市、县级市人民政府", .prepare, "制定", false, true⟩
theorem rule_bf401be61809_11 (e : Evidence) :
    review check_bf401be61809_11 e = .missing ↔ gap check_bf401be61809_11 e :=
  gap_iff check_bf401be61809_11 e
example : tests check_bf401be61809_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十三条（节选）　使用公共供水的，累进加价水费由节约用水管理机构负责收取；
办理管理主体
-/
def check_768ada05973f_13 : Rule := ⟨"使用公共供水的，累进加价水费", "节约用水管理机构", .administer, "负责收取", false, false⟩
theorem rule_768ada05973f_13 (e : Evidence) :
    review check_768ada05973f_13 e = .missing ↔ gap check_768ada05973f_13 e :=
  gap_iff check_768ada05973f_13 e
example : tests check_768ada05973f_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
