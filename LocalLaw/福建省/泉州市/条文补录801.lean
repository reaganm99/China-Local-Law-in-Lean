import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十二条（节选）　市文物主管部门负责组织制定泉州世界遗产考古研究计划；
直接负责事项
-/
def check_706626cb4662_22 : Rule := ⟨.direct, "市文物主管部门", "组织制定泉州世界遗产考古研究计划"⟩
theorem rule_706626cb4662_22 (x : Record) :
    assess check_706626cb4662_22 x = .missing ↔
      x.inScope check_706626cb4662_22.office check_706626cb4662_22.matter = .yes ∧
      allocation check_706626cb4662_22 x = .yes ∧ x.performed check_706626cb4662_22.office check_706626cb4662_22.matter = .no :=
  missing_iff _ _
example : tests check_706626cb4662_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第五十四条（节选）　常务委员会法制工作委员会负责备案规章的接收、登记、分送和存档等日常工作。
直接负责事项
-/
def check_b81f696610d8_54 : Rule := ⟨.direct, "常务委员会法制工作委员会", "备案规章的接收、登记、分送和存档等日常工作"⟩
theorem rule_b81f696610d8_54 (x : Record) :
    assess check_b81f696610d8_54 x = .missing ↔
      x.inScope check_b81f696610d8_54.office check_b81f696610d8_54.matter = .yes ∧
      allocation check_b81f696610d8_54 x = .yes ∧ x.performed check_b81f696610d8_54.office check_b81f696610d8_54.matter = .no :=
  missing_iff _ _
example : tests check_b81f696610d8_54 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第六条（节选）　文物主管部门负责涉侨文物保护的监督管理。
直接负责事项
-/
def check_498a603c3610_6 : Rule := ⟨.direct, "文物主管部门", "涉侨文物保护的监督管理"⟩
theorem rule_498a603c3610_6 (x : Record) :
    assess check_498a603c3610_6 x = .missing ↔
      x.inScope check_498a603c3610_6.office check_498a603c3610_6.matter = .yes ∧
      allocation check_498a603c3610_6 x = .yes ∧ x.performed check_498a603c3610_6.office check_498a603c3610_6.matter = .no :=
  missing_iff _ _
example : tests check_498a603c3610_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第五条（节选）　自然资源和规划主管部门负责历史文化名城保护的建设规划管理工作。
直接负责事项
-/
def check_5233eeaf1b03_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "历史文化名城保护的建设规划管理工作"⟩
theorem rule_5233eeaf1b03_5 (x : Record) :
    assess check_5233eeaf1b03_5 x = .missing ↔
      x.inScope check_5233eeaf1b03_5.office check_5233eeaf1b03_5.matter = .yes ∧
      allocation check_5233eeaf1b03_5 x = .yes ∧ x.performed check_5233eeaf1b03_5.office check_5233eeaf1b03_5.matter = .no :=
  missing_iff _ _
example : tests check_5233eeaf1b03_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第五条（节选）　卫生健康部门负责统筹孤独症儿童的筛查诊断、医疗康复服务以及信息管理等工作；
直接负责事项
-/
def check_1cb202aeb7f6_5 : Rule := ⟨.direct, "卫生健康部门", "统筹孤独症儿童的筛查诊断、医疗康复服务以及信息管理等工作"⟩
theorem rule_1cb202aeb7f6_5 (x : Record) :
    assess check_1cb202aeb7f6_5 x = .missing ↔
      x.inScope check_1cb202aeb7f6_5.office check_1cb202aeb7f6_5.matter = .yes ∧
      allocation check_1cb202aeb7f6_5 x = .yes ∧ x.performed check_1cb202aeb7f6_5.office check_1cb202aeb7f6_5.matter = .no :=
  missing_iff _ _
example : tests check_1cb202aeb7f6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第五条（节选）　市、区内沟河行政主管部门负责本行政区域内沟河的保护、统一管理和监督工作。
直接负责事项
-/
def check_e0bd56d29013_5 : Rule := ⟨.direct, "市、区内沟河行政主管部门", "本行政区域内沟河的保护、统一管理和监督工作"⟩
theorem rule_e0bd56d29013_5 (x : Record) :
    assess check_e0bd56d29013_5 x = .missing ↔
      x.inScope check_e0bd56d29013_5.office check_e0bd56d29013_5.matter = .yes ∧
      allocation check_e0bd56d29013_5 x = .yes ∧ x.performed check_e0bd56d29013_5.office check_e0bd56d29013_5.matter = .no :=
  missing_iff _ _
example : tests check_e0bd56d29013_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十九条（节选）　市、区内沟河行政主管部门负责组织实施内沟河清淤疏浚、沿河截污、驳岸修砌、绿化建设、景观改造等整治工程。
直接负责事项
-/
def check_e0bd56d29013_19 : Rule := ⟨.direct, "市、区内沟河行政主管部门", "组织实施内沟河清淤疏浚、沿河截污、驳岸修砌、绿化建设、景观改造等整治工程"⟩
theorem rule_e0bd56d29013_19 (x : Record) :
    assess check_e0bd56d29013_19 x = .missing ↔
      x.inScope check_e0bd56d29013_19.office check_e0bd56d29013_19.matter = .yes ∧
      allocation check_e0bd56d29013_19 x = .yes ∧ x.performed check_e0bd56d29013_19.office check_e0bd56d29013_19.matter = .no :=
  missing_iff _ _
example : tests check_e0bd56d29013_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第五条（节选）　城市管理主管部门负责本行政区域内市容和环境卫生监督管理工作。
直接负责事项
-/
def check_b6387b71898a_5 : Rule := ⟨.direct, "城市管理主管部门", "本行政区域内市容和环境卫生监督管理工作"⟩
theorem rule_b6387b71898a_5 (x : Record) :
    assess check_b6387b71898a_5 x = .missing ↔
      x.inScope check_b6387b71898a_5.office check_b6387b71898a_5.matter = .yes ∧
      allocation check_b6387b71898a_5 x = .yes ∧ x.performed check_b6387b71898a_5.office check_b6387b71898a_5.matter = .no :=
  missing_iff _ _
example : tests check_b6387b71898a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第二十八条（节选）　园林绿化主管部门负责指导、检查和监督。
直接负责事项
-/
def check_b6387b71898a_28 : Rule := ⟨.direct, "园林绿化主管部门", "指导、检查和监督"⟩
theorem rule_b6387b71898a_28 (x : Record) :
    assess check_b6387b71898a_28 x = .missing ↔
      x.inScope check_b6387b71898a_28.office check_b6387b71898a_28.matter = .yes ∧
      allocation check_b6387b71898a_28 x = .yes ∧ x.performed check_b6387b71898a_28.office check_b6387b71898a_28.matter = .no :=
  missing_iff _ _
example : tests check_b6387b71898a_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第五条（节选）　文化旅游主管部门负责文化旅游发展的行业指导、公共服务、宣传推广和监督管理等工作。
直接负责事项
-/
def check_046eb2027b2f_5 : Rule := ⟨.direct, "文化旅游主管部门", "文化旅游发展的行业指导、公共服务、宣传推广和监督管理等工作"⟩
theorem rule_046eb2027b2f_5 (x : Record) :
    assess check_046eb2027b2f_5 x = .missing ↔
      x.inScope check_046eb2027b2f_5.office check_046eb2027b2f_5.matter = .yes ∧
      allocation check_046eb2027b2f_5 x = .yes ∧ x.performed check_046eb2027b2f_5.office check_046eb2027b2f_5.matter = .no :=
  missing_iff _ _
example : tests check_046eb2027b2f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第六条（节选）　自然资源和规划主管部门负责机动车停车场建设的规划管理等工作。
直接负责事项
-/
def check_e27151783690_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "机动车停车场建设的规划管理等工作"⟩
theorem rule_e27151783690_6 (x : Record) :
    assess check_e27151783690_6 x = .missing ↔
      x.inScope check_e27151783690_6.office check_e27151783690_6.matter = .yes ∧
      allocation check_e27151783690_6 x = .yes ∧ x.performed check_e27151783690_6.office check_e27151783690_6.matter = .no :=
  missing_iff _ _
example : tests check_e27151783690_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第二十八条（节选）　市场监督管理主管部门负责对机动车停车服务收费行为进行监督检查。
直接负责事项
-/
def check_e27151783690_28 : Rule := ⟨.direct, "市场监督管理主管部门", "对机动车停车服务收费行为进行监督检查"⟩
theorem rule_e27151783690_28 (x : Record) :
    assess check_e27151783690_28 x = .missing ↔
      x.inScope check_e27151783690_28.office check_e27151783690_28.matter = .yes ∧
      allocation check_e27151783690_28 x = .yes ∧ x.performed check_e27151783690_28.office check_e27151783690_28.matter = .no :=
  missing_iff _ _
example : tests check_e27151783690_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第九条（节选）　县（市、区）人民政府负责本行政区域内海丝史迹的普查和申报工作。
直接负责事项
-/
def check_65606d3832da_9 : Rule := ⟨.direct, "县（市、区）人民政府", "本行政区域内海丝史迹的普查和申报工作"⟩
theorem rule_65606d3832da_9 (x : Record) :
    assess check_65606d3832da_9 x = .missing ↔
      x.inScope check_65606d3832da_9.office check_65606d3832da_9.matter = .yes ∧
      allocation check_65606d3832da_9 x = .yes ∧ x.performed check_65606d3832da_9.office check_65606d3832da_9.matter = .no :=
  missing_iff _ _
example : tests check_65606d3832da_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第五条（节选）　其他有关部门按照各自职责做好本行业、本领域社会信用体系建设相关工作。
职责分工事项
-/
def check_c3f7e276aea0_5 : Rule := ⟨.allocated, "其他有关部门", "做好本行业、本领域社会信用体系建设相关工作"⟩
theorem rule_c3f7e276aea0_5 (x : Record) :
    assess check_c3f7e276aea0_5 x = .missing ↔
      x.inScope check_c3f7e276aea0_5.office check_c3f7e276aea0_5.matter = .yes ∧
      allocation check_c3f7e276aea0_5 x = .yes ∧ x.performed check_c3f7e276aea0_5.office check_c3f7e276aea0_5.matter = .no :=
  missing_iff _ _
example : tests check_c3f7e276aea0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
