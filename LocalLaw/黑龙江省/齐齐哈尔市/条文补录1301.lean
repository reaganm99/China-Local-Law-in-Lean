import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第四条（节选）　中小学校用地受法律保护，任何单位和个人不得侵占和破坏。
直接禁止行为
-/
def check_926f2a0c6d85_4 : Rule := ⟨.direct, "中小学校用地受法律保护，任何单位和个人", "", "侵占和破坏"⟩
theorem rule_926f2a0c6d85_4 (e : Evidence) :
    review check_926f2a0c6d85_4 e = .conflict ↔ conflictFacts check_926f2a0c6d85_4 e :=
  conflict_iff check_926f2a0c6d85_4 e
example : tests check_926f2a0c6d85_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第八条（节选）　邻近校园的高层建筑的外装修，不得影响中小学校正常教学和危及师生安全。
直接禁止行为
-/
def check_926f2a0c6d85_8 : Rule := ⟨.direct, "邻近校园的高层建筑的外装修，", "", "影响中小学校正常教学和危及师生安全"⟩
theorem rule_926f2a0c6d85_8 (e : Evidence) :
    review check_926f2a0c6d85_8 e = .conflict ↔ conflictFacts check_926f2a0c6d85_8 e :=
  conflict_iff check_926f2a0c6d85_8 e
example : tests check_926f2a0c6d85_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第九条（节选）　不得新建、扩建职工住宅。
直接禁止行为
-/
def check_926f2a0c6d85_9 : Rule := ⟨.direct, "", "", "新建、扩建职工住宅"⟩
theorem rule_926f2a0c6d85_9 (e : Evidence) :
    review check_926f2a0c6d85_9 e = .conflict ↔ conflictFacts check_926f2a0c6d85_9 e :=
  conflict_iff check_926f2a0c6d85_9 e
example : tests check_926f2a0c6d85_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十三条（节选）　争议解决前，任何一方不得擅自改变现状。
擅自行为限制
-/
def check_926f2a0c6d85_13 : Rule := ⟨.unilateral, "争议解决前，任何一方", "擅自", "改变现状"⟩
theorem rule_926f2a0c6d85_13 (e : Evidence) :
    review check_926f2a0c6d85_13 e = .conflict ↔ conflictFacts check_926f2a0c6d85_13 e :=
  conflict_iff check_926f2a0c6d85_13 e
example : tests check_926f2a0c6d85_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第二十五条（节选）　维修资金用于房屋共用部位、共用设施设备保修期满后的维修和更新、改造，不得挪作他用。
直接禁止行为
-/
def check_03e880ae9453_25 : Rule := ⟨.direct, "维修资金用于房屋共用部位、共用设施设备保修期满后的维修和更新、改造，", "", "挪作他用"⟩
theorem rule_03e880ae9453_25 (e : Evidence) :
    review check_03e880ae9453_25 e = .conflict ↔ conflictFacts check_03e880ae9453_25 e :=
  conflict_iff check_03e880ae9453_25 e
example : tests check_03e880ae9453_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十六条（节选）　从事有偿服务的法人和其他组织名称中不得冠以农业技术推广中心字样。
直接禁止行为
-/
def check_d819d76c342a_26 : Rule := ⟨.direct, "从事有偿服务的法人和其他组织名称中", "", "冠以农业技术推广中心字样"⟩
theorem rule_d819d76c342a_26 (e : Evidence) :
    review check_d819d76c342a_26 e = .conflict ↔ conflictFacts check_d819d76c342a_26 e :=
  conflict_iff check_d819d76c342a_26 e
example : tests check_d819d76c342a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十三条（节选）　禁止任何单位向农业技术推广机构、科研单位和有关学校出资设立的从事农业服务的法人及其他组织收取管理费或者收缴利润。
直接禁止行为
-/
def check_d819d76c342a_33 : Rule := ⟨.direct, "", "", "任何单位向农业技术推广机构、科研单位和有关学校出资设立的从事农业服务的法人及其他组织收取管理费或者收缴利润"⟩
theorem rule_d819d76c342a_33 (e : Evidence) :
    review check_d819d76c342a_33 e = .conflict ↔ conflictFacts check_d819d76c342a_33 e :=
  conflict_iff check_d819d76c342a_33 e
example : tests check_d819d76c342a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十四条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_50564963874a_34 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_50564963874a_34 (e : Evidence) :
    review check_50564963874a_34 e = .conflict ↔ conflictFacts check_50564963874a_34 e :=
  conflict_iff check_50564963874a_34 e
example : tests check_50564963874a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第八条（节选）　城市公共供水管网覆盖范围内，不得新建自备水源井。
直接禁止行为
-/
def check_1245f874bc44_8 : Rule := ⟨.direct, "城市公共供水管网覆盖范围内，", "", "新建自备水源井"⟩
theorem rule_1245f874bc44_8 (e : Evidence) :
    review check_1245f874bc44_8 e = .conflict ↔ conflictFacts check_1245f874bc44_8 e :=
  conflict_iff check_1245f874bc44_8 e
example : tests check_1245f874bc44_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第二十三条（节选）　禁止在用水计量器具周围设置障碍物或者占压物。
直接禁止行为
-/
def check_1245f874bc44_23 : Rule := ⟨.direct, "", "", "在用水计量器具周围设置障碍物或者占压物"⟩
theorem rule_1245f874bc44_23 (e : Evidence) :
    review check_1245f874bc44_23 e = .conflict ↔ conflictFacts check_1245f874bc44_23 e :=
  conflict_iff check_1245f874bc44_23 e
example : tests check_1245f874bc44_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第三十四条（节选）　禁止将供热、工业生产用水等管道系统与城市供水管网连接。
直接禁止行为
-/
def check_1245f874bc44_34 : Rule := ⟨.direct, "", "", "将供热、工业生产用水等管道系统与城市供水管网连接"⟩
theorem rule_1245f874bc44_34 (e : Evidence) :
    review check_1245f874bc44_34 e = .conflict ↔ conflictFacts check_1245f874bc44_34 e :=
  conflict_iff check_1245f874bc44_34 e
example : tests check_1245f874bc44_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十四条（节选）　其他单位和个人不得设置瓶装燃气分销站点。
直接禁止行为
-/
def check_4cbf957d3e1e_14 : Rule := ⟨.direct, "其他单位和个人", "", "设置瓶装燃气分销站点"⟩
theorem rule_4cbf957d3e1e_14 (e : Evidence) :
    review check_4cbf957d3e1e_14 e = .conflict ↔ conflictFacts check_4cbf957d3e1e_14 e :=
  conflict_iff check_4cbf957d3e1e_14 e
example : tests check_4cbf957d3e1e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第九条（节选）　主要街道两侧建筑物屋顶不得堆放杂物；
直接禁止行为
-/
def check_6677b34f8a8a_9 : Rule := ⟨.direct, "主要街道两侧建筑物屋顶", "", "堆放杂物"⟩
theorem rule_6677b34f8a8a_9 (e : Evidence) :
    review check_6677b34f8a8a_9 e = .conflict ↔ conflictFacts check_6677b34f8a8a_9 e :=
  conflict_iff check_6677b34f8a8a_9 e
example : tests check_6677b34f8a8a_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第十七条（节选）　导游人员进行导游活动，不得以明示或者暗示的方式向旅游者索要小费。
直接禁止行为
-/
def check_ce9593fa4c29_17 : Rule := ⟨.direct, "导游人员进行导游活动，", "", "以明示或者暗示的方式向旅游者索要小费"⟩
theorem rule_ce9593fa4c29_17 (e : Evidence) :
    review check_ce9593fa4c29_17 e = .conflict ↔ conflictFacts check_ce9593fa4c29_17 e :=
  conflict_iff check_ce9593fa4c29_17 e
example : tests check_ce9593fa4c29_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第七条（节选）　任何人不得利用宗教进行违法活动。
直接禁止行为
-/
def check_9ebc8a4e6165_7 : Rule := ⟨.direct, "任何人", "", "利用宗教进行违法活动"⟩
theorem rule_9ebc8a4e6165_7 (e : Evidence) :
    review check_9ebc8a4e6165_7 e = .conflict ↔ conflictFacts check_9ebc8a4e6165_7 e :=
  conflict_iff check_9ebc8a4e6165_7 e
example : tests check_9ebc8a4e6165_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十四条（节选）　国家和省有关部门给梅里斯达斡尔族区的各类专项资金，市有关部门不得随意扣减、截留、挪用。
直接禁止行为
-/
def check_9ebc8a4e6165_24 : Rule := ⟨.direct, "国家和省有关部门给梅里斯达斡尔族区的各类专项资金，市有关部门", "", "随意扣减、截留、挪用"⟩
theorem rule_9ebc8a4e6165_24 (e : Evidence) :
    review check_9ebc8a4e6165_24 e = .conflict ↔ conflictFacts check_9ebc8a4e6165_24 e :=
  conflict_iff check_9ebc8a4e6165_24 e
example : tests check_9ebc8a4e6165_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三十条（节选）　不得制作、传播含有歧视残疾人内容的节目和作品。
直接禁止行为
-/
def check_c2108b97db0c_30 : Rule := ⟨.direct, "", "", "制作、传播含有歧视残疾人内容的节目和作品"⟩
theorem rule_c2108b97db0c_30 (e : Evidence) :
    review check_c2108b97db0c_30 e = .conflict ↔ conflictFacts check_c2108b97db0c_30 e :=
  conflict_iff check_c2108b97db0c_30 e
example : tests check_c2108b97db0c_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十三条（节选）　禁止在火葬场以外的公共场所搭设灵棚、焚烧遗物和冥币、抛撒纸钱等行为。
直接禁止行为
-/
def check_4c6156388635_13 : Rule := ⟨.direct, "", "", "在火葬场以外的公共场所搭设灵棚、焚烧遗物和冥币、抛撒纸钱等行为"⟩
theorem rule_4c6156388635_13 (e : Evidence) :
    review check_4c6156388635_13 e = .conflict ↔ conflictFacts check_4c6156388635_13 e :=
  conflict_iff check_4c6156388635_13 e
example : tests check_4c6156388635_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第二十条（节选）　禁止任何单位和个人生产、经营冥币、纸人、纸马等迷信殡葬用品。
直接禁止行为
-/
def check_4c6156388635_20 : Rule := ⟨.direct, "", "", "任何单位和个人生产、经营冥币、纸人、纸马等迷信殡葬用品"⟩
theorem rule_4c6156388635_20 (e : Evidence) :
    review check_4c6156388635_20 e = .conflict ↔ conflictFacts check_4c6156388635_20 e :=
  conflict_iff check_4c6156388635_20 e
example : tests check_4c6156388635_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第十一条（节选）　建设工程施工、监理等单位不得承揽明知是违法建设项目相关业务。
直接禁止行为
-/
def check_8245e507c89a_11 : Rule := ⟨.direct, "建设工程施工、监理等单位", "", "承揽明知是违法建设项目相关业务"⟩
theorem rule_8245e507c89a_11 (e : Evidence) :
    review check_8245e507c89a_11 e = .conflict ↔ conflictFacts check_8245e507c89a_11 e :=
  conflict_iff check_8245e507c89a_11 e
example : tests check_8245e507c89a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
