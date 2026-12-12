import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第十八条（节选）　不得虐待、遗弃犬只。
直接禁止行为
-/
def check_9526c430861e_18 : Rule := ⟨.direct, "", "", "虐待、遗弃犬只"⟩
theorem rule_9526c430861e_18 (e : Evidence) :
    review check_9526c430861e_18 e = .conflict ↔ conflictFacts check_9526c430861e_18 e :=
  conflict_iff check_9526c430861e_18 e
example : tests check_9526c430861e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四十条（节选）　不动产登记机构不得办理不动产权属登记。
直接禁止行为
-/
def check_4c38efe96492_40 : Rule := ⟨.direct, "不动产登记机构", "", "办理不动产权属登记"⟩
theorem rule_4c38efe96492_40 (e : Evidence) :
    review check_4c38efe96492_40 e = .conflict ↔ conflictFacts check_4c38efe96492_40 e :=
  conflict_iff check_4c38efe96492_40 e
example : tests check_4c38efe96492_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三十五条（节选）　城市公共消火栓限于扑救火灾、消防实战演练时使用，任何单位和个人不得擅自启用消火栓。
擅自行为限制
-/
def check_59caad0b5898_35 : Rule := ⟨.unilateral, "城市公共消火栓限于扑救火灾、消防实战演练时使用，任何单位和个人", "擅自", "启用消火栓"⟩
theorem rule_59caad0b5898_35 (e : Evidence) :
    review check_59caad0b5898_35 e = .conflict ↔ conflictFacts check_59caad0b5898_35 e :=
  conflict_iff check_59caad0b5898_35 e
example : tests check_59caad0b5898_35 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第四十四条（节选）　自建设施供水管网系统不得擅自与城市公共供水管网系统连接。
擅自行为限制
-/
def check_59caad0b5898_44 : Rule := ⟨.unilateral, "自建设施供水管网系统", "擅自", "与城市公共供水管网系统连接"⟩
theorem rule_59caad0b5898_44 (e : Evidence) :
    review check_59caad0b5898_44 e = .conflict ↔ conflictFacts check_59caad0b5898_44 e :=
  conflict_iff check_59caad0b5898_44 e
example : tests check_59caad0b5898_44 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第四十六条（节选）　禁止生产或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接。
直接禁止行为
-/
def check_59caad0b5898_46 : Rule := ⟨.direct, "", "", "生产或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接"⟩
theorem rule_59caad0b5898_46 (e : Evidence) :
    review check_59caad0b5898_46 e = .conflict ↔ conflictFacts check_59caad0b5898_46 e :=
  conflict_iff check_59caad0b5898_46 e
example : tests check_59caad0b5898_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第六条（节选）　一切单位和个人应尊重市容环境卫生工作人员的劳动，不得妨碍、阻挠市容环境卫生工作人员履行职责。
直接禁止行为
-/
def check_c566d4a0ec6d_6 : Rule := ⟨.direct, "一切单位和个人应尊重市容环境卫生工作人员的劳动，", "", "妨碍、阻挠市容环境卫生工作人员履行职责"⟩
theorem rule_c566d4a0ec6d_6 (e : Evidence) :
    review check_c566d4a0ec6d_6 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_6 e :=
  conflict_iff check_c566d4a0ec6d_6 e
example : tests check_c566d4a0ec6d_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十条（节选）　在主要街道的临街建筑物的阳台和窗外，禁止吊挂、堆放有碍市容的物品。
直接禁止行为
-/
def check_c566d4a0ec6d_10 : Rule := ⟨.direct, "在主要街道的临街建筑物的阳台和窗外，", "", "吊挂、堆放有碍市容的物品"⟩
theorem rule_c566d4a0ec6d_10 (e : Evidence) :
    review check_c566d4a0ec6d_10 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_10 e :=
  conflict_iff check_c566d4a0ec6d_10 e
example : tests check_c566d4a0ec6d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十三条（节选）　禁止在城市建筑物、设施以及树木上涂写、刻画或者乱贴、乱挂。
直接禁止行为
-/
def check_c566d4a0ec6d_13 : Rule := ⟨.direct, "", "", "在城市建筑物、设施以及树木上涂写、刻画或者乱贴、乱挂"⟩
theorem rule_c566d4a0ec6d_13 (e : Evidence) :
    review check_c566d4a0ec6d_13 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_13 e :=
  conflict_iff check_c566d4a0ec6d_13 e
example : tests check_c566d4a0ec6d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十四条（节选）　火车进入市区，不得向铁路两侧倾倒废弃物。
直接禁止行为
-/
def check_c566d4a0ec6d_14 : Rule := ⟨.direct, "火车进入市区，", "", "向铁路两侧倾倒废弃物"⟩
theorem rule_c566d4a0ec6d_14 (e : Evidence) :
    review check_c566d4a0ec6d_14 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_14 e :=
  conflict_iff check_c566d4a0ec6d_14 e
example : tests check_c566d4a0ec6d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十八条（节选）　开挖道路或进行其他工程建设，不得妨碍居民生活垃圾、粪便清运工作正常进行。
直接禁止行为
-/
def check_c566d4a0ec6d_18 : Rule := ⟨.direct, "开挖道路或进行其他工程建设，", "", "妨碍居民生活垃圾、粪便清运工作正常进行"⟩
theorem rule_c566d4a0ec6d_18 (e : Evidence) :
    review check_c566d4a0ec6d_18 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_18 e :=
  conflict_iff check_c566d4a0ec6d_18 e
example : tests check_c566d4a0ec6d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十条（节选）　禁止随意焚烧垃圾。
直接禁止行为
-/
def check_c566d4a0ec6d_20 : Rule := ⟨.direct, "", "", "随意焚烧垃圾"⟩
theorem rule_c566d4a0ec6d_20 (e : Evidence) :
    review check_c566d4a0ec6d_20 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_20 e :=
  conflict_iff check_c566d4a0ec6d_20 e
example : tests check_c566d4a0ec6d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十七条（节选）　严禁乱倒污水。
直接禁止行为
-/
def check_c566d4a0ec6d_27 : Rule := ⟨.direct, "", "", "乱倒污水"⟩
theorem rule_c566d4a0ec6d_27 (e : Evidence) :
    review check_c566d4a0ec6d_27 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_27 e :=
  conflict_iff check_c566d4a0ec6d_27 e
example : tests check_c566d4a0ec6d_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十九条（节选）　主干道两侧的堆雪中，严禁倒入砖、石、混凝土、陶瓷、金属等废弃物品。
直接禁止行为
-/
def check_c566d4a0ec6d_29 : Rule := ⟨.direct, "主干道两侧的堆雪中，", "", "倒入砖、石、混凝土、陶瓷、金属等废弃物品"⟩
theorem rule_c566d4a0ec6d_29 (e : Evidence) :
    review check_c566d4a0ec6d_29 e = .conflict ↔ conflictFacts check_c566d4a0ec6d_29 e :=
  conflict_iff check_c566d4a0ec6d_29 e
example : tests check_c566d4a0ec6d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第二十五条（节选）　本市供热期为当年十月十日至次年四月十日，供热企业不得擅自推迟供热或者提前停热。
擅自行为限制
-/
def check_b5316fb27c78_25 : Rule := ⟨.unilateral, "本市供热期为当年十月十日至次年四月十日，供热企业", "擅自", "推迟供热或者提前停热"⟩
theorem rule_b5316fb27c78_25 (e : Evidence) :
    review check_b5316fb27c78_25 e = .conflict ↔ conflictFacts check_b5316fb27c78_25 e :=
  conflict_iff check_b5316fb27c78_25 e
example : tests check_b5316fb27c78_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二十四条（节选）　城市管理行政处罚权由城市管理行政综合执法机关行使后，相关行政机关不得再行使。
直接禁止行为
-/
def check_bc659efdb77f_24 : Rule := ⟨.direct, "城市管理行政处罚权由城市管理行政综合执法机关行使后，相关行政机关", "", "再行使"⟩
theorem rule_bc659efdb77f_24 (e : Evidence) :
    review check_bc659efdb77f_24 e = .conflict ↔ conflictFacts check_bc659efdb77f_24 e :=
  conflict_iff check_bc659efdb77f_24 e
example : tests check_bc659efdb77f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二十条（节选）　禁止使用城市公共供水从事农业、林业灌溉和水产养殖。
直接禁止行为
-/
def check_e2be91c522d3_20 : Rule := ⟨.direct, "", "", "使用城市公共供水从事农业、林业灌溉和水产养殖"⟩
theorem rule_e2be91c522d3_20 (e : Evidence) :
    review check_e2be91c522d3_20 e = .conflict ↔ conflictFacts check_e2be91c522d3_20 e :=
  conflict_iff check_e2be91c522d3_20 e
example : tests check_e2be91c522d3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十五条（节选）　禁止生产、使用实心粘土砖；
直接禁止行为
-/
def check_fcff33f0bec0_25 : Rule := ⟨.direct, "", "", "生产、使用实心粘土砖"⟩
theorem rule_fcff33f0bec0_25 (e : Evidence) :
    review check_fcff33f0bec0_25 e = .conflict ↔ conflictFacts check_fcff33f0bec0_25 e :=
  conflict_iff check_fcff33f0bec0_25 e
example : tests check_fcff33f0bec0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六条（节选）　政务信息公开的内容不得涉及国家秘密、商业秘密。
直接禁止行为
-/
def check_55bb1cc815a9_6 : Rule := ⟨.direct, "政务信息公开的内容", "", "涉及国家秘密、商业秘密"⟩
theorem rule_55bb1cc815a9_6 (e : Evidence) :
    review check_55bb1cc815a9_6 e = .conflict ↔ conflictFacts check_55bb1cc815a9_6 e :=
  conflict_iff check_55bb1cc815a9_6 e
example : tests check_55bb1cc815a9_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二十三条（节选）　上级行政管理部门不得要求申请人重复提供申请材料。
直接禁止行为
-/
def check_55bb1cc815a9_23 : Rule := ⟨.direct, "上级行政管理部门", "", "要求申请人重复提供申请材料"⟩
theorem rule_55bb1cc815a9_23 (e : Evidence) :
    review check_55bb1cc815a9_23 e = .conflict ↔ conflictFacts check_55bb1cc815a9_23 e :=
  conflict_iff check_55bb1cc815a9_23 e
example : tests check_55bb1cc815a9_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十一条（节选）　不得因企业申辩而加重处罚。
直接禁止行为
-/
def check_55bb1cc815a9_41 : Rule := ⟨.direct, "", "", "因企业申辩而加重处罚"⟩
theorem rule_55bb1cc815a9_41 (e : Evidence) :
    review check_55bb1cc815a9_41 e = .conflict ↔ conflictFacts check_55bb1cc815a9_41 e :=
  conflict_iff check_55bb1cc815a9_41 e
example : tests check_55bb1cc815a9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十二条（节选）　行政管理部门不得对所属执法机构或者执法人员下达罚款指标。
直接禁止行为
-/
def check_55bb1cc815a9_42 : Rule := ⟨.direct, "行政管理部门", "", "对所属执法机构或者执法人员下达罚款指标"⟩
theorem rule_55bb1cc815a9_42 (e : Evidence) :
    review check_55bb1cc815a9_42 e = .conflict ↔ conflictFacts check_55bb1cc815a9_42 e :=
  conflict_iff check_55bb1cc815a9_42 e
example : tests check_55bb1cc815a9_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十九条（节选）　禁止机动车所有人以临时更换机动车污染控制装置等弄虚作假的方式通过机动车排放检验。
直接禁止行为
-/
def check_bb0aee8de5a2_19 : Rule := ⟨.direct, "", "", "机动车所有人以临时更换机动车污染控制装置等弄虚作假的方式通过机动车排放检验"⟩
theorem rule_bb0aee8de5a2_19 (e : Evidence) :
    review check_bb0aee8de5a2_19 e = .conflict ↔ conflictFacts check_bb0aee8de5a2_19 e :=
  conflict_iff check_bb0aee8de5a2_19 e
example : tests check_bb0aee8de5a2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第九条（节选）　开发利用河流、湖泊、水库、渠道，不得污染水体。
直接禁止行为
-/
def check_d381e2ed950a_9 : Rule := ⟨.direct, "开发利用河流、湖泊、水库、渠道，", "", "污染水体"⟩
theorem rule_d381e2ed950a_9 (e : Evidence) :
    review check_d381e2ed950a_9 e = .conflict ↔ conflictFacts check_d381e2ed950a_9 e :=
  conflict_iff check_d381e2ed950a_9 e
example : tests check_d381e2ed950a_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十条（节选）　禁止向河流、湖泊、水库、河道、渠道倾倒垃圾、污水、积雪和其他废弃物。
直接禁止行为
-/
def check_d381e2ed950a_10 : Rule := ⟨.direct, "", "", "向河流、湖泊、水库、河道、渠道倾倒垃圾、污水、积雪和其他废弃物"⟩
theorem rule_d381e2ed950a_10 (e : Evidence) :
    review check_d381e2ed950a_10 e = .conflict ↔ conflictFacts check_d381e2ed950a_10 e :=
  conflict_iff check_d381e2ed950a_10 e
example : tests check_d381e2ed950a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十六条（节选）　不得设置影响登高消防车扑救作业的障碍物。
直接禁止行为
-/
def check_1750f1c76530_16 : Rule := ⟨.direct, "", "", "设置影响登高消防车扑救作业的障碍物"⟩
theorem rule_1750f1c76530_16 (e : Evidence) :
    review check_1750f1c76530_16 e = .conflict ↔ conflictFacts check_1750f1c76530_16 e :=
  conflict_iff check_1750f1c76530_16 e
example : tests check_1750f1c76530_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十三条（节选）　禁止在公共门厅、疏散通道、楼梯间、安全出口、消防车通道等公共区域停放电动摩托车、电动自行车、放置蓄电池或者为电动摩托车、电动自行车、蓄电池充电。
直接禁止行为
-/
def check_1750f1c76530_23 : Rule := ⟨.direct, "", "", "在公共门厅、疏散通道、楼梯间、安全出口、消防车通道等公共区域停放电动摩托车、电动自行车、放置蓄电池或者为电动摩托车、电动自行车、蓄电池充电"⟩
theorem rule_1750f1c76530_23 (e : Evidence) :
    review check_1750f1c76530_23 e = .conflict ↔ conflictFacts check_1750f1c76530_23 e :=
  conflict_iff check_1750f1c76530_23 e
example : tests check_1750f1c76530_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十四条（节选）　禁止使用国家明令淘汰或者不符合强制性用水效率标准的用水产品、设备；
直接禁止行为
-/
def check_6ecc7719b904_24 : Rule := ⟨.direct, "", "", "使用国家明令淘汰或者不符合强制性用水效率标准的用水产品、设备"⟩
theorem rule_6ecc7719b904_24 (e : Evidence) :
    review check_6ecc7719b904_24 e = .conflict ↔ conflictFacts check_6ecc7719b904_24 e :=
  conflict_iff check_6ecc7719b904_24 e
example : tests check_6ecc7719b904_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第八条（节选）　其他组织和个人不得向社会发布雷电灾害预警信号。
直接禁止行为
-/
def check_4dbf274a3075_8 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布雷电灾害预警信号"⟩
theorem rule_4dbf274a3075_8 (e : Evidence) :
    review check_4dbf274a3075_8 e = .conflict ↔ conflictFacts check_4dbf274a3075_8 e :=
  conflict_iff check_4dbf274a3075_8 e
example : tests check_4dbf274a3075_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
