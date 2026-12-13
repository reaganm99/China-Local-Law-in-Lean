import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十七条（节选）　违反本条例第三十三条规定，占用公共道路和公共场所从事车辆维修、清洗、装饰和再生资源回收的，责令改正，恢复原状，并处五百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_5fbb5c80a713_57 : Rule :=
  ⟨"违反本条例第三十三条规定，占用公共道路和公共场所从事车辆维修、清洗、装饰和再生资源回收的", "责令改正，恢复原状，并处五百元以上二千元以下罚款", .rectify⟩
theorem rule_5fbb5c80a713_57 (e : Evidence) :
    inspectCase check_5fbb5c80a713_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5fbb5c80a713_57.situation = .yes ∧ e.responseScope check_5fbb5c80a713_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5fbb5c80a713_57.branch e = .yes ∧
    e.record check_5fbb5c80a713_57.branch check_5fbb5c80a713_57.response = .yes :=
  documented_iff check_5fbb5c80a713_57 e
example : tests check_5fbb5c80a713_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十八条（节选）　违反本条例第四十三条第四款规定，单位随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧城市生活垃圾的，由县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
责令事项及前提核对
-/
def check_5fbb5c80a713_58 : Rule :=
  ⟨"违反本条例第四十三条第四款规定，单位随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧城市生活垃圾的", "由县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款", .rectify⟩
theorem rule_5fbb5c80a713_58 (e : Evidence) :
    inspectCase check_5fbb5c80a713_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5fbb5c80a713_58.situation = .yes ∧ e.responseScope check_5fbb5c80a713_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5fbb5c80a713_58.branch e = .yes ∧
    e.record check_5fbb5c80a713_58.branch check_5fbb5c80a713_58.response = .yes :=
  documented_iff check_5fbb5c80a713_58 e
example : tests check_5fbb5c80a713_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十七条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_25d18bb74d44_67 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_25d18bb74d44_67 (e : Evidence) :
    inspectCase check_25d18bb74d44_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25d18bb74d44_67.situation = .yes ∧ e.responseScope check_25d18bb74d44_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25d18bb74d44_67.branch e = .yes ∧
    e.record check_25d18bb74d44_67.branch check_25d18bb74d44_67.response = .yes :=
  documented_iff check_25d18bb74d44_67 e
example : tests check_25d18bb74d44_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十八条（节选）　国家机关及其工作人员未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_25d18bb74d44_68 : Rule :=
  ⟨"国家机关及其工作人员未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的", "由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_25d18bb74d44_68 (e : Evidence) :
    inspectCase check_25d18bb74d44_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25d18bb74d44_68.situation = .yes ∧ e.responseScope check_25d18bb74d44_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25d18bb74d44_68.branch e = .yes ∧
    e.record check_25d18bb74d44_68.branch check_25d18bb74d44_68.response = .yes :=
  documented_iff check_25d18bb74d44_68 e
example : tests check_25d18bb74d44_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十九条（节选）　违反本条例第十八条第一款规定，在安宁河干流和珍稀特有鱼类洄游的主要支流进行水电开发等影响河流自然流淌的工程建设活动的，由安宁河流域县级以上地方人民政府水行政主管部门责令停止违法行为，限期拆除相关设施，恢复原状，处十万元以上一百万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由建设单位承担。
责令事项及前提核对
-/
def check_25d18bb74d44_69 : Rule :=
  ⟨"违反本条例第十八条第一款规定，在安宁河干流和珍稀特有鱼类洄游的主要支流进行水电开发等影响河流自然流淌的工程建设活动的", "由安宁河流域县级以上地方人民政府水行政主管部门责令停止违法行为，限期拆除相关设施，恢复原状，处十万元以上一百万元以下罚款", .rectify⟩
theorem rule_25d18bb74d44_69 (e : Evidence) :
    inspectCase check_25d18bb74d44_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25d18bb74d44_69.situation = .yes ∧ e.responseScope check_25d18bb74d44_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25d18bb74d44_69.branch e = .yes ∧
    e.record check_25d18bb74d44_69.branch check_25d18bb74d44_69.response = .yes :=
  documented_iff check_25d18bb74d44_69 e
example : tests check_25d18bb74d44_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十五条（节选）　违反本条例规定实施不文明行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_73fb3fb68f61_35 : Rule :=
  ⟨"违反本条例规定实施不文明行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_73fb3fb68f61_35 (e : Evidence) :
    inspectCase check_73fb3fb68f61_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73fb3fb68f61_35.situation = .yes ∧ e.responseScope check_73fb3fb68f61_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73fb3fb68f61_35.branch e = .yes ∧
    e.record check_73fb3fb68f61_35.branch check_73fb3fb68f61_35.response = .yes :=
  documented_iff check_73fb3fb68f61_35 e
example : tests check_73fb3fb68f61_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_023a6a3a325c_26 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_023a6a3a325c_26 (e : Evidence) :
    inspectCase check_023a6a3a325c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_023a6a3a325c_26.situation = .yes ∧ e.responseScope check_023a6a3a325c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_023a6a3a325c_26.branch e = .yes ∧
    e.record check_023a6a3a325c_26.branch check_023a6a3a325c_26.response = .yes :=
  documented_iff check_023a6a3a325c_26 e
example : tests check_023a6a3a325c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十七条（节选）　违反本条例第九条规定，非法从事加装、改装、拼装电动自行车经营性活动的，由市场监督管理部门处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
处罚条件及认定核对
-/
def check_023a6a3a325c_27 : Rule :=
  ⟨"违反本条例第九条规定，非法从事加装、改装、拼装电动自行车经营性活动的", "由市场监督管理部门处二千元以上一万元以下罚款", .impose⟩
theorem rule_023a6a3a325c_27 (e : Evidence) :
    inspectCase check_023a6a3a325c_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_023a6a3a325c_27.situation = .yes ∧ e.responseScope check_023a6a3a325c_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_023a6a3a325c_27.branch e = .yes ∧
    e.record check_023a6a3a325c_27.branch check_023a6a3a325c_27.response = .yes :=
  documented_iff check_023a6a3a325c_27 e
example : tests check_023a6a3a325c_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
