import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第九条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_d12bfe2853d5_9 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_d12bfe2853d5_9 (e : Evidence) :
    review check_d12bfe2853d5_9 e = .missing ↔ gap check_d12bfe2853d5_9 e :=
  gap_iff check_d12bfe2853d5_9 e
example : tests check_d12bfe2853d5_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十九条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_d12bfe2853d5_39 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_d12bfe2853d5_39 (e : Evidence) :
    review check_d12bfe2853d5_39 e = .missing ↔ gap check_d12bfe2853d5_39 e :=
  gap_iff check_d12bfe2853d5_39 e
example : tests check_d12bfe2853d5_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第六条（节选）　因涉密、场所限制等原因，不能在政务服务机构集中办理的，由有关行政审批机关报本级人民政府决定，
决定审批主体
-/
def check_0e9bc235eedd_6 : Rule := ⟨"因涉密、场所限制等原因，不能在政务服务机构集中办理的，", "有关行政审批机关报本级人民政府", .decide, "决定", false, false⟩
theorem rule_0e9bc235eedd_6 (e : Evidence) :
    review check_0e9bc235eedd_6 e = .missing ↔ gap check_0e9bc235eedd_6 e :=
  gap_iff check_0e9bc235eedd_6 e
example : tests check_0e9bc235eedd_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第十一条（节选）　老旧小区成立首次业主大会所需资料，由街道办事处、乡镇人民政府负责调取，
办理管理主体
-/
def check_07db8bafcc31_11 : Rule := ⟨"老旧小区成立首次业主大会所需资料，", "街道办事处、乡镇人民政府", .administer, "负责调取", false, false⟩
theorem rule_07db8bafcc31_11 (e : Evidence) :
    review check_07db8bafcc31_11 e = .missing ↔ gap check_07db8bafcc31_11 e :=
  gap_iff check_07db8bafcc31_11 e
example : tests check_07db8bafcc31_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十六条（节选）　对不依法履行保护和奖励见义勇为人员责任的单位和个人，由见义勇为工作机构责令改正；
责令改正主体
-/
def check_9043f43d9c55_26 : Rule := ⟨"对不依法履行保护和奖励见义勇为人员责任的单位和个人，", "见义勇为工作机构", .orderCorrection, "责令改正", false, false⟩
theorem rule_9043f43d9c55_26 (e : Evidence) :
    review check_9043f43d9c55_26 e = .missing ↔ gap check_9043f43d9c55_26 e :=
  gap_iff check_9043f43d9c55_26 e
example : tests check_9043f43d9c55_26 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第八条（节选）　隶属于区的，由区人民政府报市人民政府审批；
决定审批主体
-/
def check_52f23aa4c87d_8 : Rule := ⟨"隶属于区的，", "区人民政府报市人民政府", .decide, "审批", false, false⟩
theorem rule_52f23aa4c87d_8 (e : Evidence) :
    review check_52f23aa4c87d_8 e = .missing ↔ gap check_52f23aa4c87d_8 e :=
  gap_iff check_52f23aa4c87d_8 e
example : tests check_52f23aa4c87d_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第四十七条（节选）　建设单位未在施工现场设立公告牌的，由城市管理行政执法部门责令限期改正。
责令改正主体
-/
def check_52f23aa4c87d_47 : Rule := ⟨"建设单位未在施工现场设立公告牌的，", "城市管理行政执法部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_52f23aa4c87d_47 (e : Evidence) :
    review check_52f23aa4c87d_47 e = .missing ↔ gap check_52f23aa4c87d_47 e :=
  gap_iff check_52f23aa4c87d_47 e
example : tests check_52f23aa4c87d_47 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第十一条（节选）　市容环境卫生责任制的具体内容由市人民政府规定。
制定编制主体
-/
def check_8c9f6a70c9f2_11 : Rule := ⟨"市容环境卫生责任制的具体内容", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_8c9f6a70c9f2_11 (e : Evidence) :
    review check_8c9f6a70c9f2_11 e = .missing ↔ gap check_8c9f6a70c9f2_11 e :=
  gap_iff check_8c9f6a70c9f2_11 e
example : tests check_8c9f6a70c9f2_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十八条（节选）　保修期内出现工程质量问题，由责任单位负责保修。
办理管理主体
-/
def check_060a05c4725d_18 : Rule := ⟨"保修期内出现工程质量问题，", "责任单位", .administer, "负责保修", false, false⟩
theorem rule_060a05c4725d_18 (e : Evidence) :
    review check_060a05c4725d_18 e = .missing ↔ gap check_060a05c4725d_18 e :=
  gap_iff check_060a05c4725d_18 e
example : tests check_060a05c4725d_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十九条（节选）　在建和未移交市政设施管理机构的市政设施，由建设单位负责管理和维护。
办理管理主体
-/
def check_060a05c4725d_19 : Rule := ⟨"在建和未移交市政设施管理机构的市政设施，", "建设单位", .administer, "负责管理和维护", false, false⟩
theorem rule_060a05c4725d_19 (e : Evidence) :
    review check_060a05c4725d_19 e = .missing ↔ gap check_060a05c4725d_19 e :=
  gap_iff check_060a05c4725d_19 e
example : tests check_060a05c4725d_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第十二条（节选）　对荣获军区以上单位授予荣誉称号的现役军人和荣立三等功以上的义务兵，由服役前户籍所在地县、区民政部门发放奖励金。
办理管理主体
-/
def check_1733519e77a0_12 : Rule := ⟨"对荣获军区以上单位授予荣誉称号的现役军人和荣立三等功以上的义务兵，", "服役前户籍所在地县、区民政部门", .administer, "发放奖励金", false, false⟩
theorem rule_1733519e77a0_12 (e : Evidence) :
    review check_1733519e77a0_12 e = .missing ↔ gap check_1733519e77a0_12 e :=
  gap_iff check_1733519e77a0_12 e
example : tests check_1733519e77a0_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第九条（节选）　使用城市公共供水的城区非居民用水单位的用水计划，由住房和城乡建设部门制定。
制定编制主体
-/
def check_7faa80535d7c_9 : Rule := ⟨"使用城市公共供水的城区非居民用水单位的用水计划，", "住房和城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_7faa80535d7c_9 (e : Evidence) :
    review check_7faa80535d7c_9 e = .missing ↔ gap check_7faa80535d7c_9 e :=
  gap_iff check_7faa80535d7c_9 e
example : tests check_7faa80535d7c_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十二条（节选）　发生一定社会影响火灾事故的，由事故发生地县、区人民政府负责组织调查处理；
办理管理主体
-/
def check_27fbc8545fb0_22 : Rule := ⟨"发生一定社会影响火灾事故的，", "事故发生地县、区人民政府", .administer, "负责组织调查处理", false, false⟩
theorem rule_27fbc8545fb0_22 (e : Evidence) :
    review check_27fbc8545fb0_22 e = .missing ↔ gap check_27fbc8545fb0_22 e :=
  gap_iff check_27fbc8545fb0_22 e
example : tests check_27fbc8545fb0_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十三条（节选）　消防安全约谈具体办法由市人民政府规定。
制定编制主体
-/
def check_27fbc8545fb0_23 : Rule := ⟨"消防安全约谈具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_27fbc8545fb0_23 (e : Evidence) :
    review check_27fbc8545fb0_23 e = .missing ↔ gap check_27fbc8545fb0_23 e :=
  gap_iff check_27fbc8545fb0_23 e
example : tests check_27fbc8545fb0_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第三十条（节选）　既有多层建筑加装电梯的具体办法由市人民政府制定。
制定编制主体
-/
def check_36bb9d6bc32e_30 : Rule := ⟨"既有多层建筑加装电梯的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_36bb9d6bc32e_30 (e : Evidence) :
    review check_36bb9d6bc32e_30 e = .missing ↔ gap check_36bb9d6bc32e_30 e :=
  gap_iff check_36bb9d6bc32e_30 e
example : tests check_36bb9d6bc32e_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
