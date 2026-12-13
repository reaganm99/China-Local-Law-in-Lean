import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三十七条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_85032ca7f8cb_37 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_85032ca7f8cb_37 (e : Evidence) :
    review check_85032ca7f8cb_37 e = .fulfilled ∨ review check_85032ca7f8cb_37 e = .exercised ∨
      review check_85032ca7f8cb_37 e = .prohibited ↔ occurred check_85032ca7f8cb_37 e :=
  event_iff check_85032ca7f8cb_37 e
example : tests check_85032ca7f8cb_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第九条（节选）　市、县（市）区人民政府及其有关部门，不得限制其他地区的企业或者个人到本地区从事生产经营活动或者提供服务，
禁止行为与对象同案核对
-/
def check_ff2f8f34ec24_9 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门，", .ban, none, "限制", "其他地区的企业或者个人到本地区从事生产经营活动或者提供服务"⟩
theorem rule_ff2f8f34ec24_9 (e : Evidence) :
    review check_ff2f8f34ec24_9 e = .fulfilled ∨ review check_ff2f8f34ec24_9 e = .exercised ∨
      review check_ff2f8f34ec24_9 e = .prohibited ↔ occurred check_ff2f8f34ec24_9 e :=
  event_iff check_ff2f8f34ec24_9 e
example : tests check_ff2f8f34ec24_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十一条（节选）　市场监督管理、人力资源和社会保障、税务等部门应当优化企业注销办理流程。
正向行为及其限定核对
-/
def check_b99e924cb398_11 : Rule :=
  ⟨"市场监督管理、人力资源和社会保障、税务等部门", .duty, none, "优化", "企业注销办理流程"⟩
theorem rule_b99e924cb398_11 (e : Evidence) :
    review check_b99e924cb398_11 e = .fulfilled ∨ review check_b99e924cb398_11 e = .exercised ∨
      review check_b99e924cb398_11 e = .prohibited ↔ occurred check_b99e924cb398_11 e :=
  event_iff check_b99e924cb398_11 e
example : tests check_b99e924cb398_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十四条（节选）　市、县（市）区人民政府有关部门应当鼓励创新和发展，
正向行为及其限定核对
-/
def check_b99e924cb398_44 : Rule :=
  ⟨"市、县（市）区人民政府有关部门", .duty, none, "鼓励", "创新和发展"⟩
theorem rule_b99e924cb398_44 (e : Evidence) :
    review check_b99e924cb398_44 e = .fulfilled ∨ review check_b99e924cb398_44 e = .exercised ∨
      review check_b99e924cb398_44 e = .prohibited ↔ occurred check_b99e924cb398_44 e :=
  event_iff check_b99e924cb398_44 e
example : tests check_b99e924cb398_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十二条（节选）　市、县（市）区物业管理部门，街道办事处、乡镇人民政府，以及业主委员会应当组织业主或者第三方开展物业服务质量评价。
正向行为及其限定核对
-/
def check_acefd529c497_42 : Rule :=
  ⟨"市、县（市）区物业管理部门，街道办事处、乡镇人民政府，以及业主委员会", .duty, none, "组织", "业主或者第三方开展物业服务质量评价"⟩
theorem rule_acefd529c497_42 (e : Evidence) :
    review check_acefd529c497_42 e = .fulfilled ∨ review check_acefd529c497_42 e = .exercised ∨
      review check_acefd529c497_42 e = .prohibited ↔ occurred check_acefd529c497_42 e :=
  event_iff check_acefd529c497_42 e
example : tests check_acefd529c497_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十四条（节选）　市、县（市）区人民政府有关部门应当提高对重点事项的审批效率，
正向行为及其限定核对
-/
def check_a9054735f30c_34 : Rule :=
  ⟨"市、县（市）区人民政府有关部门", .duty, none, "提高", "对重点事项的审批效率"⟩
theorem rule_a9054735f30c_34 (e : Evidence) :
    review check_a9054735f30c_34 e = .fulfilled ∨ review check_a9054735f30c_34 e = .exercised ∨
      review check_a9054735f30c_34 e = .prohibited ↔ occurred check_a9054735f30c_34 e :=
  event_iff check_a9054735f30c_34 e
example : tests check_a9054735f30c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十条（节选）　在噪声敏感建筑物集中区域内不得使用蒸汽桩机、锤击桩机等高噪声设备，
禁止行为与对象同案核对
-/
def check_c18dfeedc321_20 : Rule :=
  ⟨"在噪声敏感建筑物集中区域内", .ban, none, "使用", "蒸汽桩机、锤击桩机等高噪声设备"⟩
theorem rule_c18dfeedc321_20 (e : Evidence) :
    review check_c18dfeedc321_20 e = .fulfilled ∨ review check_c18dfeedc321_20 e = .exercised ∨
      review check_c18dfeedc321_20 e = .prohibited ↔ occurred check_c18dfeedc321_20 e :=
  event_iff check_c18dfeedc321_20 e
example : tests check_c18dfeedc321_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对地下管线建设和管理工作的领导，
正向行为及其限定核对
-/
def check_7e4dea7042cf_4 : Rule :=
  ⟨"市、县（市）区人民政府", .duty, none, "加强", "对地下管线建设和管理工作的领导"⟩
theorem rule_7e4dea7042cf_4 (e : Evidence) :
    review check_7e4dea7042cf_4 e = .fulfilled ∨ review check_7e4dea7042cf_4 e = .exercised ∨
      review check_7e4dea7042cf_4 e = .prohibited ↔ occurred check_7e4dea7042cf_4 e :=
  event_iff check_7e4dea7042cf_4 e
example : tests check_7e4dea7042cf_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十九条（节选）　地下管线行业管理部门应当加强对地下管线的监督管理，
正向行为及其限定核对
-/
def check_7e4dea7042cf_29 : Rule :=
  ⟨"地下管线行业管理部门", .duty, none, "加强", "对地下管线的监督管理"⟩
theorem rule_7e4dea7042cf_29 (e : Evidence) :
    review check_7e4dea7042cf_29 e = .fulfilled ∨ review check_7e4dea7042cf_29 e = .exercised ∨
      review check_7e4dea7042cf_29 e = .prohibited ↔ occurred check_7e4dea7042cf_29 e :=
  event_iff check_7e4dea7042cf_29 e
example : tests check_7e4dea7042cf_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第七条（节选）　工会、共青团、妇联等人民团体，应当发挥自身优势协同做好网格化服务管理工作。
正向行为及其限定核对
-/
def check_82f0cc302c97_7 : Rule :=
  ⟨"工会、共青团、妇联等人民团体，", .duty, none, "发挥", "自身优势协同做好网格化服务管理工作"⟩
theorem rule_82f0cc302c97_7 (e : Evidence) :
    review check_82f0cc302c97_7 e = .fulfilled ∨ review check_82f0cc302c97_7 e = .exercised ∨
      review check_82f0cc302c97_7 e = .prohibited ↔ occurred check_82f0cc302c97_7 e :=
  event_iff check_82f0cc302c97_7 e
example : tests check_82f0cc302c97_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十五条（节选）　在城市规划和建设中应当体现绿化优先，
正向行为及其限定核对
-/
def check_b01603cd0151_15 : Rule :=
  ⟨"在城市规划和建设中", .duty, none, "体现", "绿化优先"⟩
theorem rule_b01603cd0151_15 (e : Evidence) :
    review check_b01603cd0151_15 e = .fulfilled ∨ review check_b01603cd0151_15 e = .exercised ∨
      review check_b01603cd0151_15 e = .prohibited ↔ occurred check_b01603cd0151_15 e :=
  event_iff check_b01603cd0151_15 e
example : tests check_b01603cd0151_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第十三条（节选）　工业用水应当采用先进技术、工艺和设备，
正向行为及其限定核对
-/
def check_218386b4a27e_13 : Rule :=
  ⟨"工业用水", .duty, none, "采用", "先进技术、工艺和设备"⟩
theorem rule_218386b4a27e_13 (e : Evidence) :
    review check_218386b4a27e_13 e = .fulfilled ∨ review check_218386b4a27e_13 e = .exercised ∨
      review check_218386b4a27e_13 e = .prohibited ↔ occurred check_218386b4a27e_13 e :=
  event_iff check_218386b4a27e_13 e
example : tests check_218386b4a27e_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第十六条（节选）　单位和个人使用城市公共供水从事农业、林业浇灌和水产养殖，应当采用节水技术，
正向行为及其限定核对
-/
def check_218386b4a27e_16 : Rule :=
  ⟨"单位和个人使用城市公共供水从事农业、林业浇灌和水产养殖，", .duty, none, "采用", "节水技术"⟩
theorem rule_218386b4a27e_16 (e : Evidence) :
    review check_218386b4a27e_16 e = .fulfilled ∨ review check_218386b4a27e_16 e = .exercised ∨
      review check_218386b4a27e_16 e = .prohibited ↔ occurred check_218386b4a27e_16 e :=
  event_iff check_218386b4a27e_16 e
example : tests check_218386b4a27e_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十条（节选）　城市轨道交通线网规划应当确定线网布局、规模和用地控制要求，
正向行为及其限定核对
-/
def check_e1d4b77b5a38_10 : Rule :=
  ⟨"城市轨道交通线网规划", .duty, none, "确定", "线网布局、规模和用地控制要求"⟩
theorem rule_e1d4b77b5a38_10 (e : Evidence) :
    review check_e1d4b77b5a38_10 e = .fulfilled ∨ review check_e1d4b77b5a38_10 e = .exercised ∨
      review check_e1d4b77b5a38_10 e = .prohibited ↔ occurred check_e1d4b77b5a38_10 e :=
  event_iff check_e1d4b77b5a38_10 e
example : tests check_e1d4b77b5a38_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十六条（节选）　运输生活垃圾、建筑垃圾、砂石、灰浆等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒。
正向行为及其限定核对
-/
def check_de04d8fbddfd_36 : Rule :=
  ⟨"运输生活垃圾、建筑垃圾、砂石、灰浆等散装、流体物料的车辆，", .duty, none, "采取", "密闭或者其他措施防止物料遗撒"⟩
theorem rule_de04d8fbddfd_36 (e : Evidence) :
    review check_de04d8fbddfd_36 e = .fulfilled ∨ review check_de04d8fbddfd_36 e = .exercised ∨
      review check_de04d8fbddfd_36 e = .prohibited ↔ occurred check_de04d8fbddfd_36 e :=
  event_iff check_de04d8fbddfd_36 e
example : tests check_de04d8fbddfd_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十四条（节选）　承担市政工程规划、设计、施工、监理的单位，必须具备建设行政主管部门颁发的市政资质，
正向行为及其限定核对
-/
def check_bf2c6b460b4e_14 : Rule :=
  ⟨"承担市政工程规划、设计、施工、监理的单位，", .duty, none, "具备", "建设行政主管部门颁发的市政资质"⟩
theorem rule_bf2c6b460b4e_14 (e : Evidence) :
    review check_bf2c6b460b4e_14 e = .fulfilled ∨ review check_bf2c6b460b4e_14 e = .exercised ∨
      review check_bf2c6b460b4e_14 e = .prohibited ↔ occurred check_bf2c6b460b4e_14 e :=
  event_iff check_bf2c6b460b4e_14 e
example : tests check_bf2c6b460b4e_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十一条（节选）　市政设施养护、维修专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_bf2c6b460b4e_21 : Rule :=
  ⟨"市政设施养护、维修专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_bf2c6b460b4e_21 (e : Evidence) :
    review check_bf2c6b460b4e_21 e = .fulfilled ∨ review check_bf2c6b460b4e_21 e = .exercised ∨
      review check_bf2c6b460b4e_21 e = .prohibited ↔ occurred check_bf2c6b460b4e_21 e :=
  event_iff check_bf2c6b460b4e_21 e
example : tests check_bf2c6b460b4e_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十五条（节选）　在雨污分流区域内的排水单位的排水，应当实行雨污分流。
正向行为及其限定核对
-/
def check_bf2c6b460b4e_35 : Rule :=
  ⟨"在雨污分流区域内的排水单位的排水，", .duty, none, "实行", "雨污分流"⟩
theorem rule_bf2c6b460b4e_35 (e : Evidence) :
    review check_bf2c6b460b4e_35 e = .fulfilled ∨ review check_bf2c6b460b4e_35 e = .exercised ∨
      review check_bf2c6b460b4e_35 e = .prohibited ↔ occurred check_bf2c6b460b4e_35 e :=
  event_iff check_bf2c6b460b4e_35 e
example : tests check_bf2c6b460b4e_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第九条（节选）　志愿者应当具备相应的民事行为能力和志愿服务能力。
正向行为及其限定核对
-/
def check_badc40058ed6_9 : Rule :=
  ⟨"志愿者", .duty, none, "具备", "相应的民事行为能力和志愿服务能力"⟩
theorem rule_badc40058ed6_9 (e : Evidence) :
    review check_badc40058ed6_9 e = .fulfilled ∨ review check_badc40058ed6_9 e = .exercised ∨
      review check_badc40058ed6_9 e = .prohibited ↔ occurred check_badc40058ed6_9 e :=
  event_iff check_badc40058ed6_9 e
example : tests check_badc40058ed6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第九条（节选）　实施义务教育的学校应当全面贯彻教育方针，
正向行为及其限定核对
-/
def check_0ae5cfdd4786_9 : Rule :=
  ⟨"实施义务教育的学校", .duty, (some "全面"), "贯彻", "教育方针"⟩
theorem rule_0ae5cfdd4786_9 (e : Evidence) :
    review check_0ae5cfdd4786_9 e = .fulfilled ∨ review check_0ae5cfdd4786_9 e = .exercised ∨
      review check_0ae5cfdd4786_9 e = .prohibited ↔ occurred check_0ae5cfdd4786_9 e :=
  event_iff check_0ae5cfdd4786_9 e
example : tests check_0ae5cfdd4786_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十三条（节选）　父母或者其他监护人应当尊重子女或者被监护人接受义务教育的权利，
正向行为及其限定核对
-/
def check_0ae5cfdd4786_13 : Rule :=
  ⟨"父母或者其他监护人", .duty, none, "尊重", "子女或者被监护人接受义务教育的权利"⟩
theorem rule_0ae5cfdd4786_13 (e : Evidence) :
    review check_0ae5cfdd4786_13 e = .fulfilled ∨ review check_0ae5cfdd4786_13 e = .exercised ∨
      review check_0ae5cfdd4786_13 e = .prohibited ↔ occurred check_0ae5cfdd4786_13 e :=
  event_iff check_0ae5cfdd4786_13 e
example : tests check_0ae5cfdd4786_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十二条（节选）　县（市）区城市管理主管部门对申请备案的停车场，应当进行实地勘验。
正向行为及其限定核对
-/
def check_f48c7f0b6012_22 : Rule :=
  ⟨"县（市）区城市管理主管部门对申请备案的停车场，", .duty, none, "进行", "实地勘验"⟩
theorem rule_f48c7f0b6012_22 (e : Evidence) :
    review check_f48c7f0b6012_22 e = .fulfilled ∨ review check_f48c7f0b6012_22 e = .exercised ∨
      review check_f48c7f0b6012_22 e = .prohibited ↔ occurred check_f48c7f0b6012_22 e :=
  event_iff check_f48c7f0b6012_22 e
example : tests check_f48c7f0b6012_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十条（节选）　市、县（市）区水行政主管部门应当做好渠系配套改造和建设，
正向行为及其限定核对
-/
def check_c6737056e579_30 : Rule :=
  ⟨"市、县（市）区水行政主管部门", .duty, none, "做好", "渠系配套改造和建设"⟩
theorem rule_c6737056e579_30 (e : Evidence) :
    review check_c6737056e579_30 e = .fulfilled ∨ review check_c6737056e579_30 e = .exercised ∨
      review check_c6737056e579_30 e = .prohibited ↔ occurred check_c6737056e579_30 e :=
  event_iff check_c6737056e579_30 e
example : tests check_c6737056e579_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十九条（节选）　乡镇、街道河长应当做好责任河道治理和保护具体工作；
正向行为及其限定核对
-/
def check_537a7c9d3a5a_29 : Rule :=
  ⟨"乡镇、街道河长", .duty, none, "做好", "责任河道治理和保护具体工作"⟩
theorem rule_537a7c9d3a5a_29 (e : Evidence) :
    review check_537a7c9d3a5a_29 e = .fulfilled ∨ review check_537a7c9d3a5a_29 e = .exercised ∨
      review check_537a7c9d3a5a_29 e = .prohibited ↔ occurred check_537a7c9d3a5a_29 e :=
  event_iff check_537a7c9d3a5a_29 e
example : tests check_537a7c9d3a5a_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第七条（节选）　报刊、广播、电视、互联网等媒体应当进行普及生活垃圾分类知识的公益宣传，
正向行为及其限定核对
-/
def check_e29b95f24a95_7 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体", .duty, none, "进行", "普及生活垃圾分类知识的公益宣传"⟩
theorem rule_e29b95f24a95_7 (e : Evidence) :
    review check_e29b95f24a95_7 e = .fulfilled ∨ review check_e29b95f24a95_7 e = .exercised ∨
      review check_e29b95f24a95_7 e = .prohibited ↔ occurred check_e29b95f24a95_7 e :=
  event_iff check_e29b95f24a95_7 e
example : tests check_e29b95f24a95_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第七条（节选）　工会、共青团、妇联等人民团体应当结合各自工作对象的特点组织开展科普活动。
正向行为及其限定核对
-/
def check_b98b59b26b32_7 : Rule :=
  ⟨"工会、共青团、妇联等人民团体", .duty, none, "结合", "各自工作对象的特点组织开展科普活动"⟩
theorem rule_b98b59b26b32_7 (e : Evidence) :
    review check_b98b59b26b32_7 e = .fulfilled ∨ review check_b98b59b26b32_7 e = .exercised ∨
      review check_b98b59b26b32_7 e = .prohibited ↔ occurred check_b98b59b26b32_7 e :=
  event_iff check_b98b59b26b32_7 e
example : tests check_b98b59b26b32_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第七条（节选）　市、县（市）区人民政府应当加强对科技创新工作的领导，
正向行为及其限定核对
-/
def check_9f4cb42d018c_7 : Rule :=
  ⟨"市、县（市）区人民政府", .duty, none, "加强", "对科技创新工作的领导"⟩
theorem rule_9f4cb42d018c_7 (e : Evidence) :
    review check_9f4cb42d018c_7 e = .fulfilled ∨ review check_9f4cb42d018c_7 e = .exercised ∨
      review check_9f4cb42d018c_7 e = .prohibited ↔ occurred check_9f4cb42d018c_7 e :=
  event_iff check_9f4cb42d018c_7 e
example : tests check_9f4cb42d018c_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十八条（节选）　其他民用建筑的节能改造应当征得业主同意，
正向行为及其限定核对
-/
def check_70211215ceab_28 : Rule :=
  ⟨"其他民用建筑的节能改造", .duty, none, "征得", "业主同意"⟩
theorem rule_70211215ceab_28 (e : Evidence) :
    review check_70211215ceab_28 e = .fulfilled ∨ review check_70211215ceab_28 e = .exercised ∨
      review check_70211215ceab_28 e = .prohibited ↔ occurred check_70211215ceab_28 e :=
  event_iff check_70211215ceab_28 e
example : tests check_70211215ceab_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十五条（节选）　绿色建筑应当使用预拌砂浆、预拌混凝土、高强钢筋、新型墙体材料，
正向行为及其限定核对
-/
def check_70211215ceab_35 : Rule :=
  ⟨"绿色建筑", .duty, none, "使用", "预拌砂浆、预拌混凝土、高强钢筋、新型墙体材料"⟩
theorem rule_70211215ceab_35 (e : Evidence) :
    review check_70211215ceab_35 e = .fulfilled ∨ review check_70211215ceab_35 e = .exercised ∨
      review check_70211215ceab_35 e = .prohibited ↔ occurred check_70211215ceab_35 e :=
  event_iff check_70211215ceab_35 e
example : tests check_70211215ceab_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十条（节选）　道路两侧及隔离带上设置的管线、照明、广告牌等设施以及种植的植物不得影响道路交通安全，
禁止行为与对象同案核对
-/
def check_c8b59d605363_20 : Rule :=
  ⟨"道路两侧及隔离带上设置的管线、照明、广告牌等设施以及种植的植物", .ban, none, "影响", "道路交通安全"⟩
theorem rule_c8b59d605363_20 (e : Evidence) :
    review check_c8b59d605363_20 e = .fulfilled ∨ review check_c8b59d605363_20 e = .exercised ∨
      review check_c8b59d605363_20 e = .prohibited ↔ occurred check_c8b59d605363_20 e :=
  event_iff check_c8b59d605363_20 e
example : tests check_c8b59d605363_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十七条（节选）　市、县（市）区、乡镇人民政府应当依法加强农村饮用水水源保护，
正向行为及其限定核对
-/
def check_a377b3df02c0_17 : Rule :=
  ⟨"市、县（市）区、乡镇人民政府", .duty, (some "依法"), "加强", "农村饮用水水源保护"⟩
theorem rule_a377b3df02c0_17 (e : Evidence) :
    review check_a377b3df02c0_17 e = .fulfilled ∨ review check_a377b3df02c0_17 e = .exercised ∨
      review check_a377b3df02c0_17 e = .prohibited ↔ occurred check_a377b3df02c0_17 e :=
  event_iff check_a377b3df02c0_17 e
example : tests check_a377b3df02c0_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
