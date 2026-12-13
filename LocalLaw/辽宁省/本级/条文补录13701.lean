import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，依照其规定。
处理依据转引核对
-/
def check_16a55e2d1ea0_32 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "依照其规定", .refer⟩
theorem rule_16a55e2d1ea0_32 (e : Evidence) :
    inspectCase check_16a55e2d1ea0_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16a55e2d1ea0_32.situation = .yes ∧ e.responseScope check_16a55e2d1ea0_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16a55e2d1ea0_32.branch e = .yes ∧
    e.record check_16a55e2d1ea0_32.branch check_16a55e2d1ea0_32.response = .yes :=
  documented_iff check_16a55e2d1ea0_32 e
example : tests check_16a55e2d1ea0_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第四十一条（节选）　学校、教师违反本条例规定的，由教育行政部门或者学校责令改正，给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；其中，违反本条例第六条、第二十六条、第三十一条规定的，视情节对校长或者教师给予行政处分或者予以解聘。
责令事项及前提核对
-/
def check_97cce4475a5f_41 : Rule :=
  ⟨"学校、教师违反本条例规定的", "由教育行政部门或者学校责令改正，给予通报批评", .rectify⟩
theorem rule_97cce4475a5f_41 (e : Evidence) :
    inspectCase check_97cce4475a5f_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97cce4475a5f_41.situation = .yes ∧ e.responseScope check_97cce4475a5f_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97cce4475a5f_41.branch e = .yes ∧
    e.record check_97cce4475a5f_41.branch check_97cce4475a5f_41.response = .yes :=
  documented_iff check_97cce4475a5f_41 e
example : tests check_97cce4475a5f_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二十四条（节选）　对阻碍适龄公民应征和无正当理由拒绝接收安置退伍义务兵的单位，由县以上人民政府按未完成任务的人数，每人处以5000元至1万元的罚款，对单位负责人处以500元至1000元罚款。
处罚条件及认定核对
-/
def check_766e483c27e4_24 : Rule :=
  ⟨"对阻碍适龄公民应征和无正当理由拒绝接收安置退伍义务兵的单位", "由县以上人民政府按未完成任务的人数，每人处以5000元至1万元的罚款，对单位负责人处以500元至1000元罚款", .impose⟩
theorem rule_766e483c27e4_24 (e : Evidence) :
    inspectCase check_766e483c27e4_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_766e483c27e4_24.situation = .yes ∧ e.responseScope check_766e483c27e4_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_766e483c27e4_24.branch e = .yes ∧
    e.record check_766e483c27e4_24.branch check_766e483c27e4_24.response = .yes :=
  documented_iff check_766e483c27e4_24 e
example : tests check_766e483c27e4_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二十五条（节选）　情节严重构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_766e483c27e4_25 : Rule :=
  ⟨"情节严重构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_766e483c27e4_25 (e : Evidence) :
    inspectCase check_766e483c27e4_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_766e483c27e4_25.situation = .yes ∧ e.responseScope check_766e483c27e4_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_766e483c27e4_25.branch e = .yes ∧
    e.record check_766e483c27e4_25.branch check_766e483c27e4_25.response = .yes :=
  documented_iff check_766e483c27e4_25 e
example : tests check_766e483c27e4_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第二十九条（节选）　情节严重构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_766e483c27e4_29 : Rule :=
  ⟨"情节严重构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_766e483c27e4_29 (e : Evidence) :
    inspectCase check_766e483c27e4_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_766e483c27e4_29.situation = .yes ∧ e.responseScope check_766e483c27e4_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_766e483c27e4_29.branch e = .yes ∧
    e.record check_766e483c27e4_29.branch check_766e483c27e4_29.response = .yes :=
  documented_iff check_766e483c27e4_29 e
example : tests check_766e483c27e4_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三十五条（节选）　违反本条例规定，构成犯罪的，由司法机关追究刑事责任。
追责前提及认定核对
-/
def check_fab2807a45f4_35 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "由司法机关追究刑事责任", .liability⟩
theorem rule_fab2807a45f4_35 (e : Evidence) :
    inspectCase check_fab2807a45f4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fab2807a45f4_35.situation = .yes ∧ e.responseScope check_fab2807a45f4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fab2807a45f4_35.branch e = .yes ∧
    e.record check_fab2807a45f4_35.branch check_fab2807a45f4_35.response = .yes :=
  documented_iff check_fab2807a45f4_35 e
example : tests check_fab2807a45f4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第三十一条（节选）　单位和个人造成地下水资源污染的，由生态环境主管部门依照水污染防治的有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_696461d51eb4_31 : Rule :=
  ⟨"单位和个人造成地下水资源污染的", "由生态环境主管部门依照水污染防治的有关法律法规予以处罚", .impose⟩
theorem rule_696461d51eb4_31 (e : Evidence) :
    inspectCase check_696461d51eb4_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_696461d51eb4_31.situation = .yes ∧ e.responseScope check_696461d51eb4_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_696461d51eb4_31.branch e = .yes ∧
    e.record check_696461d51eb4_31.branch check_696461d51eb4_31.response = .yes :=
  documented_iff check_696461d51eb4_31 e
example : tests check_696461d51eb4_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十九条（节选）　对损毁地名标志造成经济损失的，由直接责任者赔偿。
赔偿和致损归属核对
-/
def check_30a7c90e68c7_29 : Rule :=
  ⟨"对损毁地名标志造成经济损失的", "由直接责任者赔偿", .compensate⟩
theorem rule_30a7c90e68c7_29 (e : Evidence) :
    inspectCase check_30a7c90e68c7_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30a7c90e68c7_29.situation = .yes ∧ e.responseScope check_30a7c90e68c7_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30a7c90e68c7_29.branch e = .yes ∧
    e.record check_30a7c90e68c7_29.branch check_30a7c90e68c7_29.response = .yes :=
  documented_iff check_30a7c90e68c7_29 e
example : tests check_30a7c90e68c7_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第三十一条（节选）　违反本条例，调水、受水地区拒不执行调度运行规程或者年度调水、供水方案的，由上级主管部门对负有责任的主管人员和其他直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_f03923fd2e64_31 : Rule :=
  ⟨"违反本条例，调水、受水地区拒不执行调度运行规程或者年度调水、供水方案的", "由上级主管部门对负有责任的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_f03923fd2e64_31 (e : Evidence) :
    inspectCase check_f03923fd2e64_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f03923fd2e64_31.situation = .yes ∧ e.responseScope check_f03923fd2e64_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f03923fd2e64_31.branch e = .yes ∧
    e.record check_f03923fd2e64_31.branch check_f03923fd2e64_31.response = .yes :=
  documented_iff check_f03923fd2e64_31 e
example : tests check_f03923fd2e64_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第三十条（节选）　违反本条例规定的其他行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0d76753d5ac8_30 : Rule :=
  ⟨"违反本条例规定的其他行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_0d76753d5ac8_30 (e : Evidence) :
    inspectCase check_0d76753d5ac8_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d76753d5ac8_30.situation = .yes ∧ e.responseScope check_0d76753d5ac8_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d76753d5ac8_30.branch e = .yes ∧
    e.record check_0d76753d5ac8_30.branch check_0d76753d5ac8_30.response = .yes :=
  documented_iff check_0d76753d5ac8_30 e
example : tests check_0d76753d5ac8_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第五十二条（节选）　数据处理市场主体违反本条例规定，未履行数据安全保护责任的，依照数据安全有关法律、法规规定处罚。
处理依据转引核对
-/
def check_7cf02a14d973_52 : Rule :=
  ⟨"数据处理市场主体违反本条例规定，未履行数据安全保护责任的", "依照数据安全有关法律、法规规定处罚", .refer⟩
theorem rule_7cf02a14d973_52 (e : Evidence) :
    inspectCase check_7cf02a14d973_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cf02a14d973_52.situation = .yes ∧ e.responseScope check_7cf02a14d973_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cf02a14d973_52.branch e = .yes ∧
    e.record check_7cf02a14d973_52.branch check_7cf02a14d973_52.response = .yes :=
  documented_iff check_7cf02a14d973_52 e
example : tests check_7cf02a14d973_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十九条（节选）　违反国家和省失业保险法律法规有关规定，按照国务院《失业保险条例》和《社会保险费征缴暂行条例》的规定进行处罚。
处理依据转引核对
-/
def check_3aadb7c6210c_29 : Rule :=
  ⟨"违反国家和省失业保险法律法规有关规定", "按照国务院《失业保险条例》和《社会保险费征缴暂行条例》的规定进行处罚", .refer⟩
theorem rule_3aadb7c6210c_29 (e : Evidence) :
    inspectCase check_3aadb7c6210c_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3aadb7c6210c_29.situation = .yes ∧ e.responseScope check_3aadb7c6210c_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3aadb7c6210c_29.branch e = .yes ∧
    e.record check_3aadb7c6210c_29.branch check_3aadb7c6210c_29.response = .yes :=
  documented_iff check_3aadb7c6210c_29 e
example : tests check_3aadb7c6210c_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第二十五条（节选）　违反本规定有关条款的，依照《中华人民共和国体育法》及有关法律的规定予以处罚。
处理依据转引核对
-/
def check_2b8f86fdb8d7_25 : Rule :=
  ⟨"违反本规定有关条款的", "依照《中华人民共和国体育法》及有关法律的规定予以处罚", .refer⟩
theorem rule_2b8f86fdb8d7_25 (e : Evidence) :
    inspectCase check_2b8f86fdb8d7_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b8f86fdb8d7_25.situation = .yes ∧ e.responseScope check_2b8f86fdb8d7_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b8f86fdb8d7_25.branch e = .yes ∧
    e.record check_2b8f86fdb8d7_25.branch check_2b8f86fdb8d7_25.response = .yes :=
  documented_iff check_2b8f86fdb8d7_25 e
example : tests check_2b8f86fdb8d7_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第三十条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_fb49ccef8641_30 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_fb49ccef8641_30 (e : Evidence) :
    inspectCase check_fb49ccef8641_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb49ccef8641_30.situation = .yes ∧ e.responseScope check_fb49ccef8641_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb49ccef8641_30.branch e = .yes ∧
    e.record check_fb49ccef8641_30.branch check_fb49ccef8641_30.response = .yes :=
  documented_iff check_fb49ccef8641_30 e
example : tests check_fb49ccef8641_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十八条（节选）　违反《城乡规划法》和本办法规定，未按法定程序编制、审批、修改和实施城乡规划的，由上级人民政府责令改正，通报批评；对有关人民政府负责人和其他直接责任人员依法给予处分；构成犯罪的依法追究刑事责任。
责令事项及前提核对
-/
def check_13dc0411ae5a_48 : Rule :=
  ⟨"违反《城乡规划法》和本办法规定，未按法定程序编制、审批、修改和实施城乡规划的", "由上级人民政府责令改正，通报批评", .rectify⟩
theorem rule_13dc0411ae5a_48 (e : Evidence) :
    inspectCase check_13dc0411ae5a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13dc0411ae5a_48.situation = .yes ∧ e.responseScope check_13dc0411ae5a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13dc0411ae5a_48.branch e = .yes ∧
    e.record check_13dc0411ae5a_48.branch check_13dc0411ae5a_48.response = .yes :=
  documented_iff check_13dc0411ae5a_48 e
example : tests check_13dc0411ae5a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第五十三条（节选）　违反本办法规定，应当给予处罚的其他行为，依照《城乡规划法》等有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_13dc0411ae5a_53 : Rule :=
  ⟨"违反本办法规定", "应当给予处罚的其他行为，依照《城乡规划法》等有关法律、法规的规定处罚", .impose⟩
theorem rule_13dc0411ae5a_53 (e : Evidence) :
    inspectCase check_13dc0411ae5a_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13dc0411ae5a_53.situation = .yes ∧ e.responseScope check_13dc0411ae5a_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13dc0411ae5a_53.branch e = .yes ∧
    e.record check_13dc0411ae5a_53.branch check_13dc0411ae5a_53.response = .yes :=
  documented_iff check_13dc0411ae5a_53 e
example : tests check_13dc0411ae5a_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十五条（节选）　违反本办法其他规定的，按照《水法》、《河道管理条例》、《水污染防治法》及其实施细则等有关法律、法规处罚。
处理依据转引核对
-/
def check_4f3523a4c652_35 : Rule :=
  ⟨"违反本办法其他规定的", "按照《水法》、《河道管理条例》、《水污染防治法》及其实施细则等有关法律、法规处罚", .refer⟩
theorem rule_4f3523a4c652_35 (e : Evidence) :
    inspectCase check_4f3523a4c652_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f3523a4c652_35.situation = .yes ∧ e.responseScope check_4f3523a4c652_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f3523a4c652_35.branch e = .yes ∧
    e.record check_4f3523a4c652_35.branch check_4f3523a4c652_35.response = .yes :=
  documented_iff check_4f3523a4c652_35 e
example : tests check_4f3523a4c652_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三十四条（节选）　建筑材料、构配件及设备生产销售单位违反本条例规定，按照《中华人民共和国产品质量法》和《辽宁省商品质量监督条例》处罚。
处理依据转引核对
-/
def check_9b8b0c46fd08_34 : Rule :=
  ⟨"建筑材料、构配件及设备生产销售单位违反本条例规定", "按照《中华人民共和国产品质量法》和《辽宁省商品质量监督条例》处罚", .refer⟩
theorem rule_9b8b0c46fd08_34 (e : Evidence) :
    inspectCase check_9b8b0c46fd08_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b8b0c46fd08_34.situation = .yes ∧ e.responseScope check_9b8b0c46fd08_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b8b0c46fd08_34.branch e = .yes ∧
    e.record check_9b8b0c46fd08_34.branch check_9b8b0c46fd08_34.response = .yes :=
  documented_iff check_9b8b0c46fd08_34 e
example : tests check_9b8b0c46fd08_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三十六条（节选）　违反市场监督管理规定的，由市场监督管理部门依据有关法律、法规规定处罚。
处罚条件及认定核对
-/
def check_9b8b0c46fd08_36 : Rule :=
  ⟨"违反市场监督管理规定的", "由市场监督管理部门依据有关法律、法规规定处罚", .impose⟩
theorem rule_9b8b0c46fd08_36 (e : Evidence) :
    inspectCase check_9b8b0c46fd08_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b8b0c46fd08_36.situation = .yes ∧ e.responseScope check_9b8b0c46fd08_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b8b0c46fd08_36.branch e = .yes ∧
    e.record check_9b8b0c46fd08_36.branch check_9b8b0c46fd08_36.response = .yes :=
  documented_iff check_9b8b0c46fd08_36 e
example : tests check_9b8b0c46fd08_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十三条（节选）　未取得国家颁发的有关合格证书，施行终止妊娠手术或者采取其他方法终止妊娠，致人死亡、残疾、丧失或者基本丧失劳动能力的，依法追究刑事责任。
追责前提及认定核对
-/
def check_e4c371b8f299_43 : Rule :=
  ⟨"未取得国家颁发的有关合格证书，施行终止妊娠手术或者采取其他方法终止妊娠，致人死亡、残疾、丧失或者基本丧失劳动能力的", "依法追究刑事责任", .liability⟩
theorem rule_e4c371b8f299_43 (e : Evidence) :
    inspectCase check_e4c371b8f299_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c371b8f299_43.situation = .yes ∧ e.responseScope check_e4c371b8f299_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c371b8f299_43.branch e = .yes ∧
    e.record check_e4c371b8f299_43.branch check_e4c371b8f299_43.response = .yes :=
  documented_iff check_e4c371b8f299_43 e
example : tests check_e4c371b8f299_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第二十三条（节选）　违反本条例第六条规定，未按照国家技术规则、设计图纸和技术文件修造船舶的，责令停止违法行为，限期改正，没收违法所得；逾期不改正的，没收修造的船舶及其设备、部件和材料，并处船舶价值一倍以下的罚款。
责令事项及前提核对
-/
def check_5b40b9fb44f8_23 : Rule :=
  ⟨"违反本条例第六条规定，未按照国家技术规则、设计图纸和技术文件修造船舶的", "责令停止违法行为，限期改正，没收违法所得", .rectify⟩
theorem rule_5b40b9fb44f8_23 (e : Evidence) :
    inspectCase check_5b40b9fb44f8_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b40b9fb44f8_23.situation = .yes ∧ e.responseScope check_5b40b9fb44f8_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b40b9fb44f8_23.branch e = .yes ∧
    e.record check_5b40b9fb44f8_23.branch check_5b40b9fb44f8_23.response = .yes :=
  documented_iff check_5b40b9fb44f8_23 e
example : tests check_5b40b9fb44f8_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第二十八条（节选）　违反本条例第十三条、第十四条规定，渔业船员未遵守在船工作要求、船长未履行安全职责的，按照《中华人民共和国渔业船员管理办法》有关规定予以处罚。
处理依据转引核对
-/
def check_5b40b9fb44f8_28 : Rule :=
  ⟨"违反本条例第十三条、第十四条规定，渔业船员未遵守在船工作要求、船长未履行安全职责的", "按照《中华人民共和国渔业船员管理办法》有关规定予以处罚", .refer⟩
theorem rule_5b40b9fb44f8_28 (e : Evidence) :
    inspectCase check_5b40b9fb44f8_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b40b9fb44f8_28.situation = .yes ∧ e.responseScope check_5b40b9fb44f8_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b40b9fb44f8_28.branch e = .yes ∧
    e.record check_5b40b9fb44f8_28.branch check_5b40b9fb44f8_28.response = .yes :=
  documented_iff check_5b40b9fb44f8_28 e
example : tests check_5b40b9fb44f8_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第二十二条（节选）　违反本条例规定构成犯罪的，依法追究其刑事责任。
追责前提及认定核对
-/
def check_31a9e93aeb2b_22 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究其刑事责任", .liability⟩
theorem rule_31a9e93aeb2b_22 (e : Evidence) :
    inspectCase check_31a9e93aeb2b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a9e93aeb2b_22.situation = .yes ∧ e.responseScope check_31a9e93aeb2b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a9e93aeb2b_22.branch e = .yes ∧
    e.record check_31a9e93aeb2b_22.branch check_31a9e93aeb2b_22.response = .yes :=
  documented_iff check_31a9e93aeb2b_22 e
example : tests check_31a9e93aeb2b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十一条（节选）　违反本条例第五条第二款和第八条第二款规定的，由省电信管理机构依照《国家电信条例》第六十九条的规定处罚。
处罚条件及认定核对
-/
def check_d7c453eee350_41 : Rule :=
  ⟨"违反本条例第五条第二款和第八条第二款规定的", "由省电信管理机构依照《国家电信条例》第六十九条的规定处罚", .impose⟩
theorem rule_d7c453eee350_41 (e : Evidence) :
    inspectCase check_d7c453eee350_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d7c453eee350_41.situation = .yes ∧ e.responseScope check_d7c453eee350_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d7c453eee350_41.branch e = .yes ∧
    e.record check_d7c453eee350_41.branch check_d7c453eee350_41.response = .yes :=
  documented_iff check_d7c453eee350_41 e
example : tests check_d7c453eee350_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四十四条（节选）　采取破坏性开采方法开采矿产资源，造成矿产资源严重破坏的，由县以上自然资源主管部门处以相当于矿产资源损失价值50％以下的罚款，并可吊销采矿许可证；对造成矿产资源严重破坏的直接责任人员依法追究刑事责任。
处罚条件及认定核对
-/
def check_4d35f96b8c0c_44 : Rule :=
  ⟨"采取破坏性开采方法开采矿产资源，造成矿产资源严重破坏的", "由县以上自然资源主管部门处以相当于矿产资源损失价值50％以下的罚款，并可吊销采矿许可证", .impose⟩
theorem rule_4d35f96b8c0c_44 (e : Evidence) :
    inspectCase check_4d35f96b8c0c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d35f96b8c0c_44.situation = .yes ∧ e.responseScope check_4d35f96b8c0c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d35f96b8c0c_44.branch e = .yes ∧
    e.record check_4d35f96b8c0c_44.branch check_4d35f96b8c0c_44.response = .yes :=
  documented_iff check_4d35f96b8c0c_44 e
example : tests check_4d35f96b8c0c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第三十六条（节选）　违反本条例第十一条、第十九条第三款规定，未保持原考核、认证条件或者对申请单位提供的样机、资料失密的，责令改正；拒不改正的，由原发证机关吊销其资格证书，处500元至1000元罚款。
责令事项及前提核对
-/
def check_f7b27afeea21_36 : Rule :=
  ⟨"违反本条例第十一条、第十九条第三款规定，未保持原考核、认证条件或者对申请单位提供的样机、资料失密的", "责令改正", .rectify⟩
theorem rule_f7b27afeea21_36 (e : Evidence) :
    inspectCase check_f7b27afeea21_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7b27afeea21_36.situation = .yes ∧ e.responseScope check_f7b27afeea21_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7b27afeea21_36.branch e = .yes ∧
    e.record check_f7b27afeea21_36.branch check_f7b27afeea21_36.response = .yes :=
  documented_iff check_f7b27afeea21_36 e
example : tests check_f7b27afeea21_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十六条（节选）　未取得机动车驾驶证或者驾驶车辆与驾驶证载明的准驾车型不符，驾驶摩托车的，处500元罚款。
处罚条件及认定核对
-/
def check_f9cae2df8ec3_36 : Rule :=
  ⟨"未取得机动车驾驶证或者驾驶车辆与驾驶证载明的准驾车型不符，驾驶摩托车的", "处500元罚款", .impose⟩
theorem rule_f9cae2df8ec3_36 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_36.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_36.branch e = .yes ∧
    e.record check_f9cae2df8ec3_36.branch check_f9cae2df8ec3_36.response = .yes :=
  documented_iff check_f9cae2df8ec3_36 e
example : tests check_f9cae2df8ec3_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十八条（节选）　机动车驾驶人违反交通管制规定强行通行，不听劝阻的，处2000元罚款。
处罚条件及认定核对
-/
def check_f9cae2df8ec3_38 : Rule :=
  ⟨"机动车驾驶人违反交通管制规定强行通行，不听劝阻的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_38 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_38.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_38.branch e = .yes ∧
    e.record check_f9cae2df8ec3_38.branch check_f9cae2df8ec3_38.response = .yes :=
  documented_iff check_f9cae2df8ec3_38 e
example : tests check_f9cae2df8ec3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十五条（节选）　非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的，处2000元罚款。
处罚条件及认定核对
-/
def check_f9cae2df8ec3_45 : Rule :=
  ⟨"非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_45 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_45.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_45.branch e = .yes ∧
    e.record check_f9cae2df8ec3_45.branch check_f9cae2df8ec3_45.response = .yes :=
  documented_iff check_f9cae2df8ec3_45 e
example : tests check_f9cae2df8ec3_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十六条（节选）　故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的，处2000元罚款。
处罚条件及认定核对
-/
def check_f9cae2df8ec3_46 : Rule :=
  ⟨"故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_46 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_46.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_46.branch e = .yes ∧
    e.record check_f9cae2df8ec3_46.branch check_f9cae2df8ec3_46.response = .yes :=
  documented_iff check_f9cae2df8ec3_46 e
example : tests check_f9cae2df8ec3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十九条（节选）　机动车所有人、管理人未按国家规定投保机动车第三者责任强制保险的，处依照规定投保最低责任限额应缴保险费的2倍罚款。
处罚条件及认定核对
-/
def check_f9cae2df8ec3_49 : Rule :=
  ⟨"机动车所有人、管理人未按国家规定投保机动车第三者责任强制保险的", "处依照规定投保最低责任限额应缴保险费的2倍罚款", .impose⟩
theorem rule_f9cae2df8ec3_49 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_49.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_49.branch e = .yes ∧
    e.record check_f9cae2df8ec3_49.branch check_f9cae2df8ec3_49.response = .yes :=
  documented_iff check_f9cae2df8ec3_49 e
example : tests check_f9cae2df8ec3_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第五十一条（节选）　对道路交通安全违法行为依法给予罚款以外的其他行政处罚或者采取行政强制措施的，按照《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等有关法律、法规执行。
处理依据转引核对
-/
def check_f9cae2df8ec3_51 : Rule :=
  ⟨"对道路交通安全违法行为依法给予罚款以外的其他行政处罚或者采取行政强制措施的", "按照《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等有关法律、法规执行", .refer⟩
theorem rule_f9cae2df8ec3_51 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_51.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_51.branch e = .yes ∧
    e.record check_f9cae2df8ec3_51.branch check_f9cae2df8ec3_51.response = .yes :=
  documented_iff check_f9cae2df8ec3_51 e
example : tests check_f9cae2df8ec3_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第四十二条（节选）　邮政管理部门工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_d654b16c1caf_42 : Rule :=
  ⟨"邮政管理部门工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d654b16c1caf_42 (e : Evidence) :
    inspectCase check_d654b16c1caf_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d654b16c1caf_42.situation = .yes ∧ e.responseScope check_d654b16c1caf_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d654b16c1caf_42.branch e = .yes ∧
    e.record check_d654b16c1caf_42.branch check_d654b16c1caf_42.response = .yes :=
  documented_iff check_d654b16c1caf_42 e
example : tests check_d654b16c1caf_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第二十条（节选）　违反本条例规定，按照有关法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_0fb4fa168b77_20 : Rule :=
  ⟨"违反本条例规定", "按照有关法律、行政法规的规定处罚", .refer⟩
theorem rule_0fb4fa168b77_20 (e : Evidence) :
    inspectCase check_0fb4fa168b77_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fb4fa168b77_20.situation = .yes ∧ e.responseScope check_0fb4fa168b77_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fb4fa168b77_20.branch e = .yes ∧
    e.record check_0fb4fa168b77_20.branch check_0fb4fa168b77_20.response = .yes :=
  documented_iff check_0fb4fa168b77_20 e
example : tests check_0fb4fa168b77_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
