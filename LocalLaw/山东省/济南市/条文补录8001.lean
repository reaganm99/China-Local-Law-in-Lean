import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十一条（节选）　已经实施区域评估的，有关部门在审批工程建设项目时，不得要求市场主体重复开展相关评估评价，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3f81740941e3_31 : Rule :=
  ⟨"已经实施区域评估的，有关部门在审批工程建设项目时，不得要求市场主体重复开展相关评估评价，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3f81740941e3_31 (e : Evidence) :
    review check_3f81740941e3_31 e = branch check_3f81740941e3_31 ↔ matched check_3f81740941e3_31 e :=
  branch_iff check_3f81740941e3_31 e
example : tests check_3f81740941e3_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二条（节选）　法律、法规对公共交通、道路客货运输等车辆停车规划、建设、管理等活动另有规定的，适用其规定。
另有规定援引核对
-/
def check_097c51d32d21_2 : Rule :=
  ⟨"", "法律、法规对公共交通、道路客货运输等车辆停车规划、建设、管理等活动另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_097c51d32d21_2 (e : Evidence) :
    review check_097c51d32d21_2 e = branch check_097c51d32d21_2 ↔ matched check_097c51d32d21_2 e :=
  branch_iff check_097c51d32d21_2 e
example : tests check_097c51d32d21_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十二条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_c6e29f0666d5_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_c6e29f0666d5_12 (e : Evidence) :
    review check_c6e29f0666d5_12 e = branch check_c6e29f0666d5_12 ↔ matched check_c6e29f0666d5_12 e :=
  branch_iff check_c6e29f0666d5_12 e
example : tests check_c6e29f0666d5_12 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，按照其规定执行；
另有规定援引核对
-/
def check_62465ef20e47_56 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已作出处罚规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_62465ef20e47_56 (e : Evidence) :
    review check_62465ef20e47_56 e = branch check_62465ef20e47_56 ↔ matched check_62465ef20e47_56 e :=
  branch_iff check_62465ef20e47_56 e
example : tests check_62465ef20e47_56 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十四条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_579dbfe4c4c3_24 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_579dbfe4c4c3_24 (e : Evidence) :
    review check_579dbfe4c4c3_24 e = branch check_579dbfe4c4c3_24 ↔ matched check_579dbfe4c4c3_24 e :=
  branch_iff check_579dbfe4c4c3_24 e
example : tests check_579dbfe4c4c3_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十六条（节选）　法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_65a54c721f6f_16 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_65a54c721f6f_16 (e : Evidence) :
    review check_65a54c721f6f_16 e = branch check_65a54c721f6f_16 ↔ matched check_65a54c721f6f_16 e :=
  branch_iff check_65a54c721f6f_16 e
example : tests check_65a54c721f6f_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十九条（节选）　对违反本条例的其他行为，法律、法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_6130f85cc416_49 : Rule :=
  ⟨"对违反本条例的其他行为，", "法律、法规已有处理规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_6130f85cc416_49 (e : Evidence) :
    review check_6130f85cc416_49 e = branch check_6130f85cc416_49 ↔ matched check_6130f85cc416_49 e :=
  branch_iff check_6130f85cc416_49 e
example : tests check_6130f85cc416_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第二条（节选）　法律、法规对本市行政区域内其他流域水资源节约集约利用另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_52433873a7c3_2 : Rule :=
  ⟨"", "法律、法规对本市行政区域内其他流域水资源节约集约利用另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_52433873a7c3_2 (e : Evidence) :
    review check_52433873a7c3_2 e = branch check_52433873a7c3_2 ↔ matched check_52433873a7c3_2 e :=
  branch_iff check_52433873a7c3_2 e
example : tests check_52433873a7c3_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
